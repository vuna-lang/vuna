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

# 83 "Vuna/Target/Native/Module.vuna"
let v_calleeArity = (fun (mc0 : t_KnownCallee) -> (match mc0 with
  | C_KnownCallee_KClosure (dtb__0) -> dtb__0
  | C_KnownCallee_KDirect (dtb__1, dtb__2) -> dtb__2
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Target/Native/Module.vuna"
let v_nbind = (fun mc0 mc1 -> (match mc0 with
  | C_NRes_NFail (dtb__3) -> (C_NRes_NFail (dtb__3))
  | C_NRes_NOk (dtb__4) -> (mc1 dtb__4)
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Target/Native/Module.vuna"
let v_unsupported = (fun (msg : string) -> (C_NRes_NFail ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (msg)))))

# 94 "Vuna/Target/Native/Module.vuna"
let v_internal = (fun (msg : string) -> (C_NRes_NFail ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeInternal (msg)))))

# 109 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dropLast = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (match dtb__6 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> (Core.C_List__x58__x58_ (dtb__5, (v_dropLast dtb__6)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Target/Native/Module.vuna"
let v_modulePathOf = (fun (name : string) -> (let parts = ((B_dData_dString.v_split ".") name) in (match (v_dropLast parts) with
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ("Main", Core.C_List_Nil))
  | dtb__7 -> dtb__7
)))

# 117 "Vuna/Target/Native/Module.vuna"
let v_allocNameLabel = (fun (i : int) -> ("rt_alloc_name_" ^ (string_of_int i)))

# 123 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_mapIdxGo = (fun (mc0 : int) mc1 mc2 -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (Core.C_List__x58__x58_ (((mc1 mc0) dtb__8), (((v_mapIdxGo (mc0 + 1)) mc1) dtb__9)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Target/Native/Module.vuna"
let v_mapIdx = (fun f xs -> (((v_mapIdxGo 0) f) xs))

# 187 "Vuna/Target/Native/Module.vuna"
let v_freshSlot = (fun (st : t_FGen) -> (let slot = (st).f_FGen_fgNextSlot in (let st1 = { st with f_FGen_fgNextSlot = ((st).f_FGen_fgNextSlot + 1) } in { B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))

# 200 "Vuna/Target/Native/Module.vuna"
let v_freshLabel = (fun (st : t_FGen) -> (let label = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel (st).f_FGen_fgNextLabel) in (let st1 = { st with f_FGen_fgNextLabel = ((st).f_FGen_fgNextLabel + 1) } in { B_dData_dTuple.f_Tuple2_t2_u0 = label; B_dData_dTuple.f_Tuple2_t2_u1 = st1 })))

# 207 "Vuna/Target/Native/Module.vuna"
let v_storeSlot = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))

# 210 "Vuna/Target/Native/Module.vuna"
let v_loadSlot = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 213 "Vuna/Target/Native/Module.vuna"
let v_loadReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (r)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 219 "Vuna/Target/Native/Module.vuna"
let v_binderEq = (fun (a : Vuna_dIr_dModel.t_IrBinder) (b : Vuna_dIr_dModel.t_IrBinder) -> ((Vuna_dIr_dModel.v_sameBinderId a) b))

# 222 "Vuna/Target/Native/Module.vuna"
let rec v_lookupBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if ((v_binderEq mc0) (B_dData_dTuple_dOps.v_firstOf dtb__10)) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__10))) else ((v_lookupBinder mc0) dtb__11))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Target/Native/Module.vuna"
let v_pushBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) (slot : int) (st : t_FGen) -> { st with f_FGen_fgSlots = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = b; B_dData_dTuple.f_Tuple2_t2_u1 = slot }, (st).f_FGen_fgSlots)) })

# 236 "Vuna/Target/Native/Module.vuna"
let v_setSlotCls = (fun (slot : int) (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> { st with f_FGen_fgSlotCls = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = cls }, (st).f_FGen_fgSlotCls)) })

# 194 "Vuna/Target/Native/Module.vuna"
let v_freshSlotCls = (fun (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> (let p = (v_freshSlot st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_setSlotCls (B_dData_dTuple_dOps.v_firstOf p)) cls) (B_dData_dTuple_dOps.v_secondOf p)) }))

# 239 "Vuna/Target/Native/Module.vuna"
let v_pushBinderCls = (fun (b : Vuna_dIr_dModel.t_IrBinder) (slot : int) (cls : Vuna_dTarget_dNative_dRepr.t_NCls) (st : t_FGen) -> (((v_setSlotCls slot) cls) (((v_pushBinder b) slot) st)))

# 242 "Vuna/Target/Native/Module.vuna"
let rec v_slotClsAt = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__12) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__12) else ((v_slotClsAt mc0) dtb__13))
  | Core.C_List_Nil -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Target/Native/Module.vuna"
let v_isScalarCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> true
  | _ -> false
))

# 251 "Vuna/Target/Native/Module.vuna"
let v_isFloatTy = (fun (st : t_FGen) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match ((Vuna_dIr_dKinds.v_irKindOfTy (st).f_FGen_fgFams) mty) with
  | Vuna_dIr_dKinds.C_IrKind_KFloat -> true
  | _ -> false
))

# 269 "Vuna/Target/Native/Module.vuna"
let rec v_lookupIntPair = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__14) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__14))) else ((v_lookupIntPair mc0) dtb__15))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Target/Native/Module.vuna"
let v_floatSlotRegOf = (fun (st : t_FGen) (slot : int) -> ((v_lookupIntPair slot) (st).f_FGen_fgFloatSlotRegs))

# 284 "Vuna/Target/Native/Module.vuna"
let v_isFloatParamBinder = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_isFloatTy st) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy))

# 287 "Vuna/Target/Native/Module.vuna"
let v_clsOfTy = (fun (st : t_FGen) (mty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> ((Vuna_dTarget_dNative_dRepr.v_nKindOfTy (st).f_FGen_fgFams) mty))

# 291 "Vuna/Target/Native/Module.vuna"
let v_binderCls = (fun (st : t_FGen) (fallback : Vuna_dTarget_dNative_dRepr.t_NCls B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((Vuna_dTarget_dNative_dRepr.v_nKindOfTy (st).f_FGen_fgFams) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing -> (match fallback with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> dtb__16
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
  | dtb__17 -> dtb__17
))

# 302 "Vuna/Target/Native/Module.vuna"
let v_valueCls = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__18, dtb__19, dtb__20) -> (if (if (v_isScalarCls ((v_clsOfTy mc0) dtb__18)) then (v_isScalarCls ((v_clsOfTy mc0) dtb__19)) else false) then Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar else Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__21) -> (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__21)
  | _ -> (match ((((Vuna_dTarget_dNative_dRepr.v_nValueCls (mc0).f_FGen_fgFams) (mc0).f_FGen_fgDefs) Core.C_List_Nil) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> dtb__22
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dTarget_dNative_dRepr.C_NCls_NClsMissing
  | _ -> failwith "DT: impossible branch"
)
))

# 311 "Vuna/Target/Native/Module.vuna"
let v_isErasedBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 315 "Vuna/Target/Native/Module.vuna"
let v_restoreBinderScope = (fun (st : t_FGen) (slots : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> { st with f_FGen_fgSlots = slots })

# 318 "Vuna/Target/Native/Module.vuna"
let v_runtimeBinders = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (v_isErasedBinder b)))) bs))

# 324 "Vuna/Target/Native/Module.vuna"
let rec v_findDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__23) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__23)) else ((v_findDef mc0) dtb__24))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Target/Native/Module.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (mc0 = dtb__25) then true else ((v_memStr mc0) dtb__26))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Target/Native/Module.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (mc0 = dtb__27) then true else ((v_memInt mc0) dtb__28))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vuna/Target/Native/Module.vuna"
let v_binderIdOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderId)

# 258 "Vuna/Target/Native/Module.vuna"
let v_isFloatBindBinder = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_memInt (v_binderIdOf b)) (st).f_FGen_fgFloatBinds))

# 262 "Vuna/Target/Native/Module.vuna"
let v_floatRegOf = (fun (st : t_FGen) (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_lookupIntPair (v_binderIdOf b)) (st).f_FGen_fgFloatRegs))

# 278 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_assignFloatRegs = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (mc0 > 15) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderIdOf dtb__29); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, ((v_assignFloatRegs (mc0 + 1)) dtb__30))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Target/Native/Module.vuna"
let v_floatParamRegs = (fun (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((v_assignFloatRegs 8) ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_isFloatParamBinder st) b))) bs)))

# 342 "Vuna/Target/Native/Module.vuna"
let v_addLit = (fun (pool : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (labelOf : (int) -> string) (s : string) -> (if ((v_memStr s) ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) pool)) then pool else ((B_dData_dList.v_append pool) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = s; B_dData_dTuple.f_Tuple2_t2_u1 = (labelOf (B_dData_dList.v_length pool)) }, Core.C_List_Nil)))))

# 347 "Vuna/Target/Native/Module.vuna"
let v_moduleKeyOf = (fun (name : string) -> ((B_dData_dString.v_join ".") (v_modulePathOf name)))

# 368 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_putPool = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__31) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__32)) else (Core.C_List__x58__x58_ (dtb__31, (((v_putPool mc0) mc1) dtb__32))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Target/Native/Module.vuna"
let rec v_modulePoolOf = (fun (mc0 : string) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__33) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__33) else ((v_modulePoolOf mc0) dtb__34))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Target/Native/Module.vuna"
let v_addDefToPools = (fun (litsOf : (Vuna_dIr_dModel.t_IrDef) -> string Core.t_List) (labelOf : (int) -> string) (pools : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (d : Vuna_dIr_dModel.t_IrDef) -> (let k = (v_moduleKeyOf (Vuna_dIr_dModel.v_irDefName d)) in (let pool = (((B_dData_dList.v_foldl (fun (p0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (s : string) -> (((v_addLit p0) labelOf) s))) ((v_modulePoolOf k) pools)) (litsOf d)) in (((v_putPool k) pool) pools))))

# 358 "Vuna/Target/Native/Module.vuna"
let v_modulePoolsOf = (fun (litsOf : (Vuna_dIr_dModel.t_IrDef) -> string Core.t_List) (labelOf : (int) -> string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl ((v_addDefToPools litsOf) labelOf)) Core.C_List_Nil) defs))

# 352 "Vuna/Target/Native/Module.vuna"
let v_modulePools = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_modulePoolsOf Vuna_dIr_dAnalysis.v_irStringsOfDef) Vuna_dTarget_dNative_dAbi.v_nativeStrLitLabel) defs))

# 355 "Vuna/Target/Native/Module.vuna"
let v_moduleFloatPools = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_modulePoolsOf Vuna_dIr_dAnalysis.v_irFloatLitsOfDef) Vuna_dTarget_dNative_dAbi.v_nativeFloatLitLabel) defs))

# 377 "Vuna/Target/Native/Module.vuna"
let rec v_poolLabelOf = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__35) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__35))) else ((v_poolLabelOf mc0) dtb__36))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_poolItems = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__39; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__40 } -> (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsLabel = dtb__40; Vuna_dTarget_dNative_dModel.f_NativeStrLit_nsText = dtb__39 }, (v_poolItems dtb__38)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_floatPoolItems = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__41 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__43; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__44 } -> (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflLabel = dtb__44; Vuna_dTarget_dNative_dModel.f_NativeFloatLit_nflText = (Vuna_dIr_dFloatLiteral.v_irFloatLitText dtb__43) }, (v_floatPoolItems dtb__42)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Target/Native/Module.vuna"
let rec v_loadArgRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> ((B_dData_dList.v_append ((v_loadReg dtb__45) dtb__47)) ((v_loadArgRegs dtb__46) dtb__48))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Target/Native/Module.vuna"
let rec v_argRegAtIn = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (mc0 = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__49)) else ((v_argRegAtIn (mc0 - 1)) dtb__50))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Target/Native/Module.vuna"
let v_argRegAt = (fun (i : int) -> ((v_argRegAtIn i) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs))

# 523 "Vuna/Target/Native/Module.vuna"
let v_pushOne = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)))))

# 515 "Vuna/Target/Native/Module.vuna"
let v_pushStackArgs = (fun (slots : int Core.t_List) -> (let k = (B_dData_dList.v_length slots) in (let pad = (if ((Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil))) in (let pushes = ((B_dData_dList.v_concatMap v_pushOne) (B_dData_dList.v_reverse slots)) in ((B_dData_dList.v_append pad) pushes)))))

# 501 "Vuna/Target/Native/Module.vuna"
let v_callSlotsInstrs = (fun (label : string) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let stackSlots = ((B_dData_dList.v_drop Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let k = (B_dData_dList.v_length stackSlots) in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let popped = ((bi_natMul 8 k) + pad) in ((B_dData_dList.v_append (v_pushStackArgs stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) regSlots)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (label)), Core.C_List_Nil))) (if (popped = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (popped)))), Core.C_List_Nil))))))))))))

# 531 "Vuna/Target/Native/Module.vuna"
let v_tailCallFits = (fun (st : t_FGen) (kOut : int) -> ((8 * kOut) <= (st).f_FGen_fgTailRoom))

# 536 "Vuna/Target/Native/Module.vuna"
let rec v_tailStackArgMoves = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__51, dtb__52) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__51))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (16 + (8 * (mc1 - mc0))))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) (((v_tailStackArgMoves mc0) (mc1 + 1)) dtb__52))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 546 "Vuna/Target/Native/Module.vuna"
let v_tailCallSlotsInstrs = (fun (label : string) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in (let stackSlots = ((B_dData_dList.v_drop Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) slots) in ((B_dData_dList.v_append (((v_tailStackArgMoves Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) regSlots)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (label)), Core.C_List_Nil)))))))))))

# 558 "Vuna/Target/Native/Module.vuna"
let v_nativeFuncLabelOf = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel)

# 561 "Vuna/Target/Native/Module.vuna"
let v_hasFuncLabel = (fun (label : string) (fs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if ((v_nativeFuncLabelOf f) = label) then true else acc))) false) fs))

# 566 "Vuna/Target/Native/Module.vuna"
let v_closureArgLoad = (fun (i : int) -> (match (v_argRegAt (i + 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__53)))), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeStackArgOff (i + 1)))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vuna/Target/Native/Module.vuna"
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

# 599 "Vuna/Target/Native/Module.vuna"
let v_nativeStaticClosureLabel = (fun (label : string) (arity : int) -> (String.concat "" ["vuna_static_"; (Vuna_dTarget_dNative_dAbi.v_nativeName label); "_"; (string_of_int arity)]))

# 602 "Vuna/Target/Native/Module.vuna"
let rec v_hasNativeClosure = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (if ((dtb__58).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = mc0) then true else ((v_hasNativeClosure mc0) dtb__59))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Target/Native/Module.vuna"
let v_isCafDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> ((Vuna_dIr_dModel.v_irDefArity d) = 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Target/Native/Module.vuna"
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

# 452 "Vuna/Target/Native/Module.vuna"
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

# 615 "Vuna/Target/Native/Module.vuna"
let v_cafCellOf = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if (v_isCafDef d) then (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = (Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel (Vuna_dIr_dModel.v_irDefName d)); Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 8; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)) else Core.C_List_Nil))

# 609 "Vuna/Target/Native/Module.vuna"
let v_cafBssOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_nativeCafBeginLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 0; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil))) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap v_cafCellOf) defs)) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_nativeCafEndLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = 0; Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)))))

# 626 "Vuna/Target/Native/Module.vuna"
let v_cafNamesOf = (fun (mainName : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_concatMap (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if (if (v_isCafDef d) then ((Vuna_dIr_dModel.v_irDefName d) <> mainName) else false) then (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.v_irDefName d), Core.C_List_Nil)) else Core.C_List_Nil))) defs))

# 649 "Vuna/Target/Native/Module.vuna"
let rec v_cafCount = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (1 + (v_cafCount dtb__78))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 677 "Vuna/Target/Native/Module.vuna"
let v_refsOfBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (Vuna_dIr_dAnalysis.v_irGlobalsOf dtb__79)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Target/Native/Module.vuna"
let v_cafBudget = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((8 + (v_cafCount defs)) + (((B_dData_dList.v_foldl (fun (acc : int) (d : Vuna_dIr_dModel.t_IrDef) -> (acc + (v_cafCount (v_refsOfBody (Vuna_dIr_dModel.v_irDefBody d)))))) 0) defs)))

# 660 "Vuna/Target/Native/Module.vuna"
let rec v_cafReach = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (work : string Core.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then seen else (match work with
  | Core.C_List_Nil -> seen
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__80) seen) then ((((v_cafReach (fuel - 1)) tbl) dtb__81) seen) else (let seen1 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__80) true) seen) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__80) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_cafReach (fuel - 1)) tbl) dtb__81) seen1)
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> ((((v_cafReach (fuel - 1)) tbl) ((B_dData_dList.v_append (v_refsOfBody (Vuna_dIr_dModel.v_irDefBody dtb__82))) dtb__81)) seen1)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))

# 654 "Vuna/Target/Native/Module.vuna"
let v_cafDepsOf = (fun (fuel : int) (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (nameSet : (string, bool) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((B_dData_dList.v_filter (fun (m : string) -> (if (m <> name) then ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) m) nameSet) else false))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (B_dContainer_dHashMap.v_toList ((((v_cafReach fuel) tbl) (Core.C_List__x58__x58_ (name, Core.C_List_Nil))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))))

# 702 "Vuna/Target/Native/Module.vuna"
let rec v_depsPlaced = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__83) mc0) then ((v_depsPlaced mc0) dtb__84) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Target/Native/Module.vuna"
let rec v_cafOrderRounds = (fun (fuel : int) (deps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (placed : string Core.t_List) (placedSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then ((B_dData_dList.v_append placed) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) deps)) else (match deps with
  | Core.C_List_Nil -> placed
  | _ -> (let ready = ((B_dData_dList.v_filter (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((v_depsPlaced placedSet) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) deps) in (let rest = ((B_dData_dList.v_filter (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_depsPlaced placedSet) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)))))) deps) in (match ready with
  | Core.C_List_Nil -> ((B_dData_dList.v_append placed) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) deps))
  | _ -> (let readyNames = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ready) in (let placedSet1 = (((B_dData_dList.v_foldl (fun (s : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Obj.magic n)) true) (Obj.magic s)))) placedSet) readyNames) in ((((v_cafOrderRounds (fuel - 1)) rest) ((B_dData_dList.v_append placed) readyNames)) placedSet1)))
)))
)))

# 633 "Vuna/Target/Native/Module.vuna"
let v_cafOrderOf = (fun (mainName : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let names = ((v_cafNamesOf mainName) defs) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let tbl = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) in (let budget = (v_cafBudget defs) in (let deps = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_cafDepsOf budget) tbl) nameSet) n) })) names) in ((((v_cafOrderRounds (1 + (v_cafCount deps))) deps) Core.C_List_Nil) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil))))))))

# 726 "Vuna/Target/Native/Module.vuna"
let v_rtValueArityOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (if ((Vuna_dTarget_dNative_dRuntime.v_nativeRtValueArity sym) > 0) then (Vuna_dTarget_dNative_dRuntime.v_nativeRtValueArity sym) else (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))))

# 798 "Vuna/Target/Native/Module.vuna"
let rec v_selfSlotMoves = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__85))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__87))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) ((v_selfSlotMoves dtb__86) dtb__88))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 826 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_floatParamSlots = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : t_FGen) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (if ((v_isFloatBindBinder mc2) dtb__91) then (Core.C_List__x58__x58_ (dtb__89, (((v_floatParamSlots dtb__90) dtb__92) mc2))) else (((v_floatParamSlots dtb__90) dtb__92) mc2))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 859 "Vuna/Target/Native/Module.vuna"
let v_dirtyArgState = (fun (st : t_FGen) (dst : int) (a : Vuna_dIr_dModel.t_Ir) -> (if (if ((v_memInt dst) (st).f_FGen_fgDirtySlots) then (Vuna_dTarget_dNative_dDirty.v_dirtySafeArg a) else false) then { st with f_FGen_fgAllowDirty = true } else st))

# 863 "Vuna/Target/Native/Module.vuna"
let v_restoreDirty = (fun (st : t_FGen) (base : t_FGen) -> { st with f_FGen_fgAllowDirty = (base).f_FGen_fgAllowDirty })

# 901 "Vuna/Target/Native/Module.vuna"
let v_irFindDefLocal = Vuna_dIr_dAlias.v_irFindDef

# 887 "Vuna/Target/Native/Module.vuna"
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

# 946 "Vuna/Target/Native/Module.vuna"
let rec v_lookupKnown = (fun (mc0 : int) (mc1 : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__97, dtb__98) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__97) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__97))) else ((v_lookupKnown mc0) dtb__98))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 950 "Vuna/Target/Native/Module.vuna"
let v_rtLeafCallee = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (let a = (v_rtValueArityOf sym) in (if (a > 0) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KDirect (dtb__99, a)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vuna/Target/Native/Module.vuna"
let v_partialCallee = (fun (mc0 : t_KnownCallee B_dData_dMaybe.t_Maybe) (mc1 : int) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__100) -> (let a = (v_calleeArity dtb__100) in (if (mc1 < a) then (B_dData_dMaybe.C_Maybe_Just ((C_KnownCallee_KClosure ((a - mc1))))) else B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 913 "Vuna/Target/Native/Module.vuna"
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
# 959 "Vuna/Target/Native/Module.vuna"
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

# 910 "Vuna/Target/Native/Module.vuna"
let v_knownCalleeOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_knownCalleeFuel 256) defs) known) ir))

# 1018 "Vuna/Target/Native/Module.vuna"
let rec v_anyCap = (fun (mc0 : int) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> (if ((dtb__213).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then true else ((v_anyCap mc0) dtb__212))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1015 "Vuna/Target/Native/Module.vuna"
let v_knownKept = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__215; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__216 } -> ((v_anyCap dtb__215) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 1012 "Vuna/Target/Native/Module.vuna"
let v_filterKnown = (fun (caps : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (known : (int, t_KnownCallee) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (v_knownKept caps)) known))

# 1111 "Vuna/Target/Native/Module.vuna"
let rec v_staticImmValue = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__217, dtb__218, dtb__219) -> (v_staticImmValue dtb__219)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__220) -> (B_dData_dMaybe.C_Maybe_Just ((if dtb__220 then 1 else 0)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__221) -> (B_dData_dMaybe.C_Maybe_Just (dtb__221))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1100 "Vuna/Target/Native/Module.vuna"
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

# 1118 "Vuna/Target/Native/Module.vuna"
let rec v_immKey = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__226, dtb__227) -> (String.concat "" [(string_of_int dtb__226); "_"; (v_immKey dtb__227)])
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1128 "Vuna/Target/Native/Module.vuna"
let v_receivedMove = (fun (k : int) (i : int) -> (match (v_argRegAt (k + i)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (match (v_argRegAt (i + 1)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__228) dtb__229) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__228)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__229)))), Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1124 "Vuna/Target/Native/Module.vuna"
let v_receivedMoves = (fun (k : int) (r : int) -> ((B_dData_dList.v_concatMap (v_receivedMove k)) (B_dData_dList.v_reverse ((B_dData_dList.v_range 0) r))))

# 1138 "Vuna/Target/Native/Module.vuna"
let rec v_capturedMoves = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__230, dtb__231) -> (match (v_argRegAt mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__232)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__230)))), Core.C_List_Nil))) ((v_capturedMoves (mc0 + 1)) dtb__231))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1082 "Vuna/Target/Native/Module.vuna"
let v_staticPartialApply = (fun (st : t_FGen) (keyBase : string) (target : string) (arity : int) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (if (if ((B_dData_dList.v_length args) > 0) then ((B_dData_dList.v_length args) < arity) else false) then (arity <= Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs) else false) then (match (v_staticImmArgs args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (let key = (Vuna_dTarget_dNative_dAbi.v_nativeName (String.concat "" [keyBase; "_"; (string_of_int arity); "_"; (string_of_int (B_dData_dList.v_length args)); "_"; (v_immKey dtb__233)])) in (let codeLabel = ("vuna_partial_shim_" ^ key) in (let cloLabel = ("vuna_static_partial_" ^ key) in (let body = ((B_dData_dList.v_append ((v_receivedMoves (B_dData_dList.v_length args)) (arity - (B_dData_dList.v_length args)))) ((B_dData_dList.v_append ((v_capturedMoves 0) dtb__233)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (target)), Core.C_List_Nil)))) in (let st1 = (if ((v_hasFuncLabel codeLabel) (st).f_FGen_fgLams) then st else { st with f_FGen_fgLams = ((B_dData_dList.v_append (st).f_FGen_fgLams) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = codeLabel; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = body; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (st).f_FGen_fgModule }, Core.C_List_Nil))) }) in (let st2 = (if ((v_hasNativeClosure cloLabel) (st1).f_FGen_fgStatics) then st1 else { st1 with f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = cloLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = codeLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = (arity - (B_dData_dList.v_length args)) }, Core.C_List_Nil))) }) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, cloLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))

# 1159 "Vuna/Target/Native/Module.vuna"
let rec v_memReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__234, dtb__235) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__234) then true else ((v_memReg mc0) dtb__235))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1163 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dropReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__236, dtb__237) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__236) then dtb__237 else (Core.C_List__x58__x58_ (dtb__236, ((v_dropReg mc0) dtb__237))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Target/Native/Module.vuna"
let v_scalarRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))

# 1183 "Vuna/Target/Native/Module.vuna"
let rec v_nonRaxIn = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__238, dtb__239) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__238) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_nonRaxIn dtb__239) else (B_dData_dMaybe.C_Maybe_Just (dtb__238)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1174 "Vuna/Target/Native/Module.vuna"
let v_pickFirst = (fun (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (avoidRax : bool) -> (if (Core.v_not avoidRax) then pool else (match (v_nonRaxIn pool) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (Core.C_List__x58__x58_ (dtb__240, ((v_dropReg dtb__240) pool)))
  | B_dData_dMaybe.C_Maybe_Nothing -> pool
  | _ -> failwith "DT: impossible branch"
)))

# 1188 "Vuna/Target/Native/Module.vuna"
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

# 1205 "Vuna/Target/Native/Module.vuna"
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

# 1224 "Vuna/Target/Native/Module.vuna"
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

# 1274 "Vuna/Target/Native/Module.vuna"
let v_floatBinOf = (fun (mc0 : string) -> (if (mc0 = "bi_add_float") then "add" else (if (mc0 = "bi_sub_float") then "sub" else (if (mc0 = "bi_mul_float") then "mul" else "div"))))

# 1341 "Vuna/Target/Native/Module.vuna"
let rec v_floatLitLabel = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__273) -> ((v_poolLabelOf dtb__273) (mc0).f_FGen_fgFloats)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__274, dtb__275, dtb__276) -> ((v_floatLitLabel mc0) dtb__276)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1355 "Vuna/Target/Native/Module.vuna"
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

# 1411 "Vuna/Target/Native/Module.vuna"
let v_allocLeafToR11 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_leaf"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))))

# 1417 "Vuna/Target/Native/Module.vuna"
let v_floatSlotRead = (fun (st : t_FGen) (x : int) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (x, dtb__281)), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (x, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1425 "Vuna/Target/Native/Module.vuna"
let v_boxFloatSlot = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> ((B_dData_dList.v_append v_allocLeafToR11) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), dtb__282)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append v_allocLeafToR11) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
))

# 1435 "Vuna/Target/Native/Module.vuna"
let v_storeFloatSlot = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__283, 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1442 "Vuna/Target/Native/Module.vuna"
let v_storeFloatSlotFromRax = (fun (st : t_FGen) (slot : int) -> (match ((v_floatSlotRegOf st) slot) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__284, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), dtb__284)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
))

# 869 "Vuna/Target/Native/Module.vuna"
let rec v_copyBacks = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__285, dtb__286) -> (let from = (B_dData_dTuple_dOps.v_firstOf dtb__285) in (let to_ = (B_dData_dTuple_dOps.v_secondOf dtb__285) in (let moves = (if ((v_memInt to_) mc1) then ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff from))))), Core.C_List_Nil))) ((v_storeFloatSlotFromRax mc0) to_)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff from))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff to_))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) in ((B_dData_dList.v_append moves) (((v_copyBacks mc0) mc1) dtb__286)))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1463 "Vuna/Target/Native/Module.vuna"
let v_isCallInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__287) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__288) -> true
  | _ -> false
))

# 1454 "Vuna/Target/Native/Module.vuna"
let v_spillReloadOne = (fun (pairs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (v_isCallInstr i) then ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)))), (B_dData_dTuple_dOps.v_secondOf p))))) pairs)) (Core.C_List__x58__x58_ (i, ((B_dData_dList.v_map (fun (p : (int, int) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad ((B_dData_dTuple_dOps.v_secondOf p), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)))))))) pairs)))) else (Core.C_List__x58__x58_ (i, Core.C_List_Nil))))

# 1451 "Vuna/Target/Native/Module.vuna"
let v_spillReloadFloatRegs = (fun (pairs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_concatMap (v_spillReloadOne pairs)) instrs))

# 1483 "Vuna/Target/Native/Module.vuna"
let v_isFloatBin = (fun (sym : string) -> (if (if (if (sym = "bi_add_float") then true else (sym = "bi_sub_float")) then true else (sym = "bi_mul_float")) then true else (sym = "bi_div_float")))

# 1531 "Vuna/Target/Native/Module.vuna"
let v_catInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (Obj.magic x))) xs))

# 1534 "Vuna/Target/Native/Module.vuna"
let v_allocLeafToR10 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_leaf"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))))

# 1546 "Vuna/Target/Native/Module.vuna"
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

# 1390 "Vuna/Target/Native/Module.vuna"
let v_floatNonNegLeaf = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (sym = "floatFromInt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__317, dtb__318) -> (match dtb__318 with
  | Core.C_List_Nil -> (if (Vuna_dTarget_dNative_dRange.v_nonNegative ((Vuna_dTarget_dNative_dRange.v_rangeOf (st).f_FGen_fgRanges) dtb__317)) then ((v_normOf st) dtb__317) else false)
  | _ -> false
)
  | _ -> false
)) else false))

# 1380 "Vuna/Target/Native/Module.vuna"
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

# 1580 "Vuna/Target/Native/Module.vuna"
let rec v_lastInstrOf = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__329, dtb__330) -> (match dtb__330 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__329))
  | _ -> (v_lastInstrOf dtb__330)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1585 "Vuna/Target/Native/Module.vuna"
let v_flagSetterOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")) then true else (op = "inc")) then true else (op = "dec")))

# 1600 "Vuna/Target/Native/Module.vuna"
let v_setsSignOf = (fun (ins : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let nd_uscrut2 = (v_lastInstrOf ins) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match dtb__331 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__332, dtb__333) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__332) r)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__334, dtb__335) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_flagSetterOp dtb__334) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__336, dtb__337, dtb__338) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__337) r) then (v_flagSetterOp dtb__336) else false)
  | _ -> false
)
  | _ -> false
)))

# 1683 "Vuna/Target/Native/Module.vuna"
let rec v_ipow2 = (fun (k : int) -> (if (k <= 0) then 1 else (2 * (v_ipow2 (k - 1)))))

# 1610 "Vuna/Target/Native/Module.vuna"
let v_normSignInstrs = (fun (ins : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (s : Vuna_dTarget_dNative_dModel.t_Reg) (r : Vuna_dTarget_dNative_dModel.t_Reg) (k : int) -> (let fix = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (s, r, ((v_ipow2 k) - 1))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovns", s, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (r)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", s, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), Core.C_List_Nil)))))) in (if ((v_setsSignOf ins) r) then fix else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (r, r)), fix)))))

# 1688 "Vuna/Target/Native/Module.vuna"
let v_scalarRetryDepth = 5

# 1693 "Vuna/Target/Native/Module.vuna"
let v_scalarDepthBudget = 24

# 1862 "Vuna/Target/Native/Module.vuna"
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

# 1969 "Vuna/Target/Native/Module.vuna"
let rec v_firstNotSame = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__346) then ((v_firstNotSame mc0) dtb__347) else (B_dData_dMaybe.C_Maybe_Just (dtb__346)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1976 "Vuna/Target/Native/Module.vuna"
let v_childWrap = (fun (mc0 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) -> (match mc0 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitNot -> false
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__348) -> false
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarWrap (dtb__349) -> false
  | _ -> true
))

# 1982 "Vuna/Target/Native/Module.vuna"
let v_resOf = (fun (mc0 : bool) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg) -> (if mc0 then (((Vuna_dTarget_dNative_dSelect.v_scalarInstrsNormalized mc1) mc2) mc3) else (((Vuna_dTarget_dNative_dSelect.v_scalarInstrsNoWrap mc1) mc2) mc3)))

# 2002 "Vuna/Target/Native/Module.vuna"
let v_unarySkips = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitNot -> ((v_normOf mc0) mc2)
  | _ -> false
))

# 2006 "Vuna/Target/Native/Module.vuna"
let v_wrapSym = (fun (mc0 : string) -> (if (mc0 = "add") then (B_dData_dMaybe.C_Maybe_Just ("+")) else (if (mc0 = "sub") then (B_dData_dMaybe.C_Maybe_Just ("-")) else (if (mc0 = "imul") then (B_dData_dMaybe.C_Maybe_Just ("*")) else B_dData_dMaybe.C_Maybe_Nothing))))

# 1992 "Vuna/Target/Native/Module.vuna"
let v_rangeSkips = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__350) -> (if ((v_normOf mc0) mc2) then ((v_normOf mc0) mc3) else false)
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarWrap (dtb__351) -> (match (v_wrapSym dtb__351) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (if (if (((Vuna_dTarget_dNative_dRange.v_overflowFree dtb__352) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) mc2)) ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) mc3)) then ((v_normOf mc0) mc2) else false) then ((v_normOf mc0) mc3) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 2013 "Vuna/Target/Native/Module.vuna"
let v_withThen = (fun (st : t_FGen) (c : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsThen (st).f_FGen_fgRanges) c)) (st).f_FGen_fgRanges) })

# 2017 "Vuna/Target/Native/Module.vuna"
let v_withElse = (fun (stAfter : t_FGen) (outer : t_FGen) (c : Vuna_dIr_dModel.t_Ir) -> { stAfter with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsElse (outer).f_FGen_fgRanges) c)) (outer).f_FGen_fgRanges) })

# 2022 "Vuna/Target/Native/Module.vuna"
let v_withNatZero = (fun (st : t_FGen) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsNatZero (st).f_FGen_fgRanges) scrut)) (st).f_FGen_fgRanges) })

# 2026 "Vuna/Target/Native/Module.vuna"
let v_withNatSucc = (fun (st : t_FGen) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsNatSucc (st).f_FGen_fgRanges) scrut)) (st).f_FGen_fgRanges) })

# 2030 "Vuna/Target/Native/Module.vuna"
let v_withLetFacts = (fun (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> { st with f_FGen_fgRanges = ((B_dData_dList.v_append (((Vuna_dTarget_dNative_dRange.v_factsLet (st).f_FGen_fgRanges) bs) scrut)) (st).f_FGen_fgRanges) })

# 2101 "Vuna/Target/Native/Module.vuna"
let v_isEraseSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__353) -> (match dtb__353 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimFromObj -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimToObj -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> true
  | _ -> false
)
  | _ -> false
))

# 2108 "Vuna/Target/Native/Module.vuna"
let v_scalarConstOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__354) with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarConst (dtb__355) -> (B_dData_dMaybe.C_Maybe_Just (dtb__355))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 2119 "Vuna/Target/Native/Module.vuna"
let v_inlineArityOf = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (let a = (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym)) in (if (a > 0) then a else (v_rtValueArityOf sym))))

# 2227 "Vuna/Target/Native/Module.vuna"
let rec v_listHasStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (if (mc0 = dtb__356) then true else ((v_listHasStr mc0) dtb__357))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 2232 "Vuna/Target/Native/Module.vuna"
let v_floatRenderName = "Base.Data.Float.floatRender"

# 2246 "Vuna/Target/Native/Module.vuna"
let v_genFloatLit = (fun (st : t_FGen) (raw : string) -> (match ((v_poolLabelOf raw) (st).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__358) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__358)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("float literal missing from native pool: " ^ raw))
  | _ -> failwith "DT: impossible branch"
))

# 2257 "Vuna/Target/Native/Module.vuna"
let v_nativeArityOf = (fun (st : t_FGen) (name : string) -> (match ((v_findDef name) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.v_irDefArity dtb__359)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2272 "Vuna/Target/Native/Module.vuna"
let v_nativeFuelOfBody = (fun (body : Vuna_dIr_dModel.t_Ir) -> (64 + (16 * (Vuna_dIr_dModel.v_irSize body))))

# 2290 "Vuna/Target/Native/Module.vuna"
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

# 2298 "Vuna/Target/Native/Module.vuna"
let v_boolSelectInstrs = (fun (mc0 : t_BoolSelect) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | C_BoolSelect_BoolStep (dtb__367) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__367)))), Core.C_List_Nil))))
  | C_BoolSelect_BoolInvert -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))
  | C_BoolSelect_BoolAsIs -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1618 "Vuna/Target/Native/Module.vuna"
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
# 1705 "Vuna/Target/Native/Module.vuna"
and v_genScalarIntoW = (fun (fuel : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (((((v_genScalarIntoCore fuel) wrap) st) pool) ir)))
# 1709 "Vuna/Target/Native/Module.vuna"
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
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__403, dtb__404, dtb__405) -> (if (mc0 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut8 = (Vuna_dIr_dAnalysis.v_flattenApp mc4) in (match nd_uscrut8 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__406; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__407 } -> (match dtb__406 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__408) -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__408) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> (if ((B_dData_dList.v_length dtb__407) <> (v_inlineArityOf dtb__408)) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW (mc0 - 1)) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__409)) dtb__407))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__410, dtb__411) -> (if ((B_dData_dList.v_length mc3) < (B_dData_dList.v_length dtb__411)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut7 = dtb__410 in (match nd_uscrut7 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__412) -> (match dtb__412 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (let nd_uscrut9 = dtb__411 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__413, dtb__414) -> (match dtb__414 with
  | Core.C_List__x58__x58_ (dtb__415, dtb__416) -> (match dtb__415 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__417) -> (match dtb__416 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__417) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (((((v_genDivInto mc0) mc2) mc3) dtb__413) dtb__418)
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
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__410) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> (if ((B_dData_dList.v_length dtb__411) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__410))) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__419)) dtb__411))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_scalarPlanOf dtb__410) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__420) -> (if ((B_dData_dList.v_length dtb__411) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__410))) then B_dData_dMaybe.C_Maybe_Nothing else ((((((v_genScalarOpW mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_firstOf dtb__420)) dtb__411))
  | _ -> failwith "DT: impossible branch"
)
)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__421, dtb__422, dtb__423) -> (if (if (v_isScalarCls ((v_clsOfTy mc2) dtb__421)) then (v_isScalarCls ((v_clsOfTy mc2) dtb__422)) else false) then (((((v_genScalarIntoCore mc0) mc1) mc2) mc3) dtb__423) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__424) -> (match ((v_findDef dtb__424) (mc2).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__425) -> (if (v_isCafDef dtb__425) then (match mc3 with
  | Core.C_List__x58__x58_ (dtb__426, dtb__427) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__426; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__426)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel dtb__424))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__427 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__428) -> (match ((v_lookupBinder dtb__428) (mc2).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__429) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__430, dtb__431) -> (let base = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__430)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__429))))), Core.C_List_Nil)) in (let instrs = (if (if mc1 then ((v_memInt dtb__429) (mc2).f_FGen_fgDirtySlots) else false) then ((B_dData_dList.v_append base) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__430, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__430, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))))) else base) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__430; B_dData_dTuple.f_Tuple3_t3_u1 = instrs; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__431 }))))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__432) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__433, dtb__434) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__433; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__433)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__432)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__434 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1788 "Vuna/Target/Native/Module.vuna"
and v_genScalarOpW = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc5 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc4 with
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp (dtb__435) -> (if (dtb__435 = "and") then (match mc5 with
  | Core.C_List__x58__x58_ (dtb__436, dtb__437) -> (match dtb__437 with
  | Core.C_List__x58__x58_ (dtb__438, dtb__439) -> (match dtb__438 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__440) -> (match dtb__439 with
  | Core.C_List_Nil -> (if (if (dtb__440 >= 0) then (dtb__440 <= Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else false) then ((((((((v_genScalarBinInto mc0) false) true) mc2) mc3) dtb__436) (Vuna_dIr_dModel.C_Ir_IrInt (dtb__440))) (fun (rA : Vuna_dTarget_dNative_dModel.t_Reg) (rB : Vuna_dTarget_dNative_dModel.t_Reg) -> { B_dData_dTuple.f_Tuple2_t2_u0 = rA; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", rA, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (rB)))), Core.C_List_Nil)) })) else ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) (Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarBitOp ("and"))) (Core.C_List__x58__x58_ (dtb__436, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (dtb__440)), Core.C_List_Nil))))))
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
) else ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5))
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__441, dtb__442) -> (match dtb__442 with
  | Core.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__444 with
  | Core.C_List_Nil -> (match (v_natConstOf dtb__441) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (match (((((v_natMulSmall mc0) mc2) mc3) dtb__445) dtb__443) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__446) -> (B_dData_dMaybe.C_Maybe_Just (dtb__446))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__441, (Core.C_List__x58__x58_ (dtb__443, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_natConstOf dtb__443) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__447) -> (match (((((v_natMulSmall mc0) mc2) mc3) dtb__447) dtb__441) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__448) -> (B_dData_dMaybe.C_Maybe_Just (dtb__448))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__441, (Core.C_List__x58__x58_ (dtb__443, Core.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatMul) (Core.C_List__x58__x58_ (dtb__441, (Core.C_List__x58__x58_ (dtb__443, Core.C_List_Nil)))))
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
  | Core.C_List__x58__x58_ (dtb__449, dtb__450) -> (match dtb__449 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__451) -> (match dtb__450 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__452, dtb__453) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__452; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__452)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((if (dtb__451 < 0) then 0 else dtb__451))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__453 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let nd_uscrut10 = mc5 in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__454, dtb__455) -> (match dtb__455 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__456, dtb__457) -> (let nd_uscrut18 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__456, dtb__457))) dtb__454) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__458) -> (match dtb__458 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__459; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__460; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__461 } -> (match dtb__461 with
  | Core.C_List__x58__x58_ (dtb__462, dtb__463) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__459) dtb__462) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__460) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__462, dtb__463)) })))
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
  | Core.C_List__x58__x58_ (dtb__464, dtb__465) -> (match dtb__465 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__466, dtb__467) -> (let nd_uscrut17 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__466, dtb__467))) dtb__464) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__468) -> (match dtb__468 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__469; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__470; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__471 } -> (match dtb__471 with
  | Core.C_List__x58__x58_ (dtb__472, dtb__473) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__469) dtb__472) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__470) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__472, dtb__473)) })))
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
  | Core.C_List__x58__x58_ (dtb__474, dtb__475) -> (match dtb__475 with
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__476, dtb__477) -> (let nd_uscrut14 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) (Core.C_List__x58__x58_ (dtb__476, dtb__477))) dtb__474) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (match dtb__478 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__479; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__480; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__481 } -> (match dtb__481 with
  | Core.C_List__x58__x58_ (dtb__482, dtb__483) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarNatFromInt) dtb__479) dtb__482) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__480) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__482, dtb__483)) })))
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
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarCmp (dtb__484) -> (if (Core.v_not ((v_memReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut7 = mc5 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__487, dtb__488) -> (match dtb__488 with
  | Core.C_List_Nil -> (let nd_uscrut15 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) ((v_dropReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3)) dtb__485) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (match dtb__489 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__490; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__491; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__492 } -> (let nd_uscrut24 = (((((v_genScalarIntoW (mc0 - 1)) true) mc2) dtb__492) dtb__487) in (match nd_uscrut24 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> (match dtb__493 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__494; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__495; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__496 } -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs (Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarCmp (dtb__484))) dtb__490) dtb__494) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))) ((B_dData_dList.v_append dtb__491) ((B_dData_dList.v_append dtb__495) (B_dData_dTuple_dOps.v_secondOf res)))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__490, (Core.C_List__x58__x58_ (dtb__494, dtb__496)))) })))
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
  | Vuna_dTarget_dNative_dSelect.C_ScalarOp_ScalarConst (dtb__497) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__498, dtb__499) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__498; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__498)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__497)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__499 }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((((v_genScalarOpGeneric mc0) mc1) mc2) mc3) mc4) mc5)
))
# 1867 "Vuna/Target/Native/Module.vuna"
and v_natMulSmall = (fun (bud : int) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (c : int) (a : Vuna_dIr_dModel.t_Ir) -> (if (if (c < 0) then true else (c > 4)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = (((((v_genScalarIntoW (bud - 1)) true) st) pool) a) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__500) -> (match dtb__500 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__501; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__502; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__503 } -> (if (c = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__501; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__502) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__501)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__503 })) else (if (c = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__501; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__502; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__503 })) else (match dtb__503 with
  | Core.C_List__x58__x58_ (dtb__504, dtb__505) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__501; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__502) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", dtb__501, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (c)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__504)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__501)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__504)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmova", dtb__501, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__504)))), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__504, dtb__505)) }))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 1884 "Vuna/Target/Native/Module.vuna"
and v_genScalarOpGeneric = (fun (mc0 : int) (mc1 : bool) (mc2 : t_FGen) (mc3 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc4 : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (mc5 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__506, dtb__507) -> (match dtb__507 with
  | Core.C_List__x58__x58_ (dtb__508, dtb__509) -> (match dtb__509 with
  | Core.C_List_Nil -> (match (((((((v_genScalarBinOrdered mc0) mc1) mc2) mc3) mc4) dtb__506) dtb__508) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__510) -> (B_dData_dMaybe.C_Maybe_Just (dtb__510))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core.C_List_Nil -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__511, dtb__512) -> (let nd_uscrut13 = (((((v_genScalarIntoW (mc0 - 1)) (v_childWrap mc4)) mc2) (Core.C_List__x58__x58_ (dtb__511, dtb__512))) dtb__506) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__513) -> (match dtb__513 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__514; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__515; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__516 } -> (let res = ((((v_resOf (if mc1 then (Core.v_not (((v_unarySkips mc2) mc4) dtb__506)) else false)) mc4) dtb__514) dtb__514) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__515) (B_dData_dTuple_dOps.v_secondOf res)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__516 })))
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
  | Core.C_List__x58__x58_ (dtb__517, dtb__518) -> (let res = (((Vuna_dTarget_dNative_dSelect.v_scalarInstrs mc4) dtb__517) dtb__517) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_secondOf res); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__517, dtb__518)) })))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1911 "Vuna/Target/Native/Module.vuna"
and v_genScalarBinOrdered = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (match (((((((v_genScalarBinLeftFirst bud) wrap) st) pool) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__519) -> (B_dData_dMaybe.C_Maybe_Just (dtb__519))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if (if (bud <= 0) then true else ((v_scalarDepthBudget - bud) >= v_scalarRetryDepth)) then true else (Core.v_not (v_needsRax b))) then B_dData_dMaybe.C_Maybe_Nothing else (match (((((((v_genScalarBinRightFirst bud) wrap) st) pool) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (B_dData_dMaybe.C_Maybe_Just (dtb__520))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_genScalarBinSpill bud) wrap) st) pool) op) a) b)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 1924 "Vuna/Target/Native/Module.vuna"
and v_genScalarBinLeftFirst = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__521) -> (match dtb__521 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__522; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__523; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__524 } -> (let nd_uscrut16 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) dtb__524) b) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__525) -> (match dtb__525 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__526; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__527; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__528 } -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__522) dtb__526) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__523) ((B_dData_dList.v_append dtb__527) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__526, dtb__528)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1936 "Vuna/Target/Native/Module.vuna"
and v_genScalarBinRightFirst = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax a))) b) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__529) -> (match dtb__529 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__530; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__531; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__532 } -> (let nd_uscrut16 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) dtb__532) a) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__533) -> (match dtb__533 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__534; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__535; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__536 } -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__534) dtb__530) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__531) ((B_dData_dList.v_append dtb__535) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__530, dtb__536)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1951 "Vuna/Target/Native/Module.vuna"
and v_genScalarBinSpill = (fun (bud : int) (wrap : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (op : Vuna_dTarget_dNative_dSelect.t_ScalarOp) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut7 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__537) -> (match dtb__537 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__538; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__539; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__540 } -> (let poolRight = ((v_pickFirst (Core.C_List__x58__x58_ (dtb__538, dtb__540))) (v_needsRax a)) in (let nd_uscrut17 = (((((v_genScalarIntoW (bud - 1)) (v_childWrap op)) st) poolRight) b) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__541) -> (match dtb__541 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__542; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__543; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__544 } -> (match ((v_firstNotSame dtb__542) dtb__544) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__545) -> (let res = ((((v_resOf (if wrap then (Core.v_not ((((v_rangeSkips st) op) a) b)) else false)) op) dtb__545) dtb__542) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__539) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__538)), Core.C_List_Nil))) ((B_dData_dList.v_append dtb__543) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__545)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_secondOf res))))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__542, dtb__544)) })))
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
# 2034 "Vuna/Target/Native/Module.vuna"
and v_genScalarBinInto = (fun (bud : int) (wrapA : bool) (wrapB : bool) (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (mk : (Vuna_dTarget_dNative_dModel.t_Reg) -> (Vuna_dTarget_dNative_dModel.t_Reg) -> (Vuna_dTarget_dNative_dModel.t_Reg, Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut8 = (((((v_genScalarIntoW (bud - 1)) wrapA) st) ((v_pickFirst pool) (v_needsRax b))) a) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__546) -> (match dtb__546 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__547; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__548; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__549 } -> (let nd_uscrut17 = (((((v_genScalarIntoW (bud - 1)) wrapB) st) dtb__549) b) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> (match dtb__550 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__551; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__552; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__553 } -> (let res = ((mk dtb__547) dtb__551) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dTuple_dOps.v_firstOf res); B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__548) ((B_dData_dList.v_append dtb__552) (B_dData_dTuple_dOps.v_secondOf res))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__551, dtb__553)) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1701 "Vuna/Target/Native/Module.vuna"
let v_genScalarInto = (fun (st : t_FGen) (pool : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (((((v_genScalarIntoW v_scalarDepthBudget) true) st) pool) ir))

# 2075 "Vuna/Target/Native/Module.vuna"
let v_natAddBranch = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__554, dtb__555) -> (match dtb__555 with
  | Core.C_List__x58__x58_ (dtb__556, dtb__557) -> (match dtb__557 with
  | Core.C_List_Nil -> (let nd_uscrut9 = (((((v_genScalarIntoW v_scalarDepthBudget) true) mc0) ((v_pickFirst v_scalarRegs) (v_needsRax dtb__556))) dtb__554) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__558) -> (match dtb__558 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__559; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__560; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__561 } -> (let nd_uscrut18 = (((((v_genScalarIntoW v_scalarDepthBudget) true) mc0) dtb__561) dtb__556) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__562) -> (match dtb__562 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__563; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__564; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__565 } -> (let lP = (v_freshLabel mc0) in (let l = (B_dData_dTuple_dOps.v_firstOf lP) in (let hot = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", dtb__559, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__559)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", l)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__559)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (l)), Core.C_List_Nil)))))))))))) in (let tail = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__559) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__559)))), Core.C_List_Nil))) in (let instrs = ((B_dData_dList.v_append dtb__560) ((B_dData_dList.v_append dtb__564) ((B_dData_dList.v_append hot) tail))) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = instrs; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf lP) })))))))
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

# 2047 "Vuna/Target/Native/Module.vuna"
let v_genInlineRt = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dSym.t_IrRtSym) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__566) -> (match dtb__566 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (let nd_uscrut4 = mc2 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__567, dtb__568) -> (match dtb__568 with
  | Core.C_List__x58__x58_ (dtb__569, dtb__570) -> (match dtb__569 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__571) -> (match dtb__570 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_divPlanOf dtb__571) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__572) -> (let nd_uscrut15 = (((((v_genDivInto v_scalarDepthBudget) mc0) v_scalarRegs) dtb__567) dtb__572) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__573) -> (match dtb__573 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__574; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__575; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__576 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__574) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__575 else ((B_dData_dList.v_append dtb__575) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__574)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__577) -> (if ((B_dData_dList.v_length mc2) <> (v_inlineArityOf mc1)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = ((((((v_genScalarOpW v_scalarDepthBudget) (Core.v_not (mc0).f_FGen_fgAllowDirty)) mc0) v_scalarRegs) (B_dData_dTuple_dOps.v_firstOf dtb__577)) mc2) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__578) -> (match dtb__578 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__579; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__580; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__581 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__579) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__580 else ((B_dData_dList.v_append dtb__580) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__579)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (if ((B_dData_dList.v_length mc2) <> (v_inlineArityOf mc1)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((((((v_genScalarOpW v_scalarDepthBudget) (Core.v_not (mc0).f_FGen_fgAllowDirty)) mc0) v_scalarRegs) (B_dData_dTuple_dOps.v_firstOf dtb__582)) mc2) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__583) -> (match dtb__583 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__584; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__585; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__586 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__584) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then dtb__585 else ((B_dData_dList.v_append dtb__585) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__584)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
))

# 2338 "Vuna/Target/Native/Module.vuna"
let v_fitsImm32 = (fun (n : int) -> (if (n >= (-2147483648)) then (n <= 2147483647) else false))

# 2343 "Vuna/Target/Native/Module.vuna"
let v_atomOperand = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__587) -> (if ((v_isFloatBindBinder mc0) dtb__587) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__587) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__588) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__588)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__589) -> (if (v_fitsImm32 dtb__589) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__589)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2355 "Vuna/Target/Native/Module.vuna"
let rec v_floatAtomToXmm = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__590) -> (match ((v_poolLabelOf dtb__590) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__591) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__591)))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__592) -> (match ((v_lookupBinder dtb__592) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__593) -> (if ((v_isFloatBindBinder mc0) dtb__592) then (B_dData_dMaybe.C_Maybe_Just ((((v_floatSlotRead mc0) mc1) dtb__593))) else (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__593))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__594, dtb__595, dtb__596) -> (((v_floatAtomToXmm mc0) mc1) dtb__596)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1522 "Vuna/Target/Native/Module.vuna"
let v_floatBinInline = (fun (mc0 : t_FGen) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__597, dtb__598) -> (match dtb__598 with
  | Core.C_List__x58__x58_ (dtb__599, dtb__600) -> (match dtb__600 with
  | Core.C_List_Nil -> (let nd_uscrut10 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm mc0) 0) dtb__597); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm mc0) 1) dtb__599) } in (match nd_uscrut10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__601; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__602 } -> (match dtb__601 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__603) -> (match dtb__602 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__604) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__603, (Core.C_List__x58__x58_ (dtb__604, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin ((v_floatBinOf mc1), 0, 1)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))))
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

# 1487 "Vuna/Target/Native/Module.vuna"
let v_floatInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBin sym) then (((v_floatBinInline st) sym) args) else (if (sym = "floatSqrt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__605, dtb__606) -> (match dtb__606 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__605) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__607, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop ("sqrt", 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "floatAbs") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__608, dtb__609) -> (match dtb__609 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__608) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__610) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__610, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (0, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))))))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "floatFromInt") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__611, dtb__612) -> (match dtb__612 with
  | Core.C_List_Nil -> (match (((v_atomToReg st) Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__611) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR10, (Core.C_List__x58__x58_ (dtb__613, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (0, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), Core.C_List_Nil)))))), Core.C_List_Nil)))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (sym = "intFromFloat") then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__614, dtb__615) -> (match dtb__615 with
  | Core.C_List_Nil -> (match (((v_floatAtomToXmm st) 0) dtb__614) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (dtb__616, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), Core.C_List_Nil)), Core.C_List_Nil)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2388 "Vuna/Target/Native/Module.vuna"
let rec v_floatAtomToPtr = (fun (mc0 : t_FGen) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__617) -> (match ((v_poolLabelOf dtb__617) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (mc1, dtb__618)), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__619) -> (if ((v_isFloatBindBinder mc0) dtb__619) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__619) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__620) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__620))))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__621, dtb__622, dtb__623) -> (((v_floatAtomToPtr mc0) mc1) dtb__623)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2470 "Vuna/Target/Native/Module.vuna"
let v_cmpMaskOp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpltsd")) else (if (mc0 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ("cmplesd")) else (if (mc0 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpgtsd")) else (if (mc0 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpgesd")) else (if (mc0 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpeqsd")) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2480 "Vuna/Target/Native/Module.vuna"
let v_cmpFalseMaskOp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpnltsd")) else (if (mc0 = "bi_le_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpnlesd")) else (if (mc0 = "bi_gt_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpngtsd")) else (if (mc0 = "bi_ge_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpngesd")) else (if (mc0 = "bi_eq_float") then (B_dData_dMaybe.C_Maybe_Just ("cmpneqsd")) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 2489 "Vuna/Target/Native/Module.vuna"
let v_maskInstrs = (fun (st : t_FGen) (x : int) (op : string) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (match (((v_floatAtomToXmm st) x) a) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__624) -> (match ((v_floatLitLabel st) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__625) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__624) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (op, x, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__625)))), Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatAtomToXmm st) 5) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__626) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__624) ((B_dData_dList.v_append dtb__626) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (op, x, 5)), Core.C_List_Nil))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 2463 "Vuna/Target/Native/Module.vuna"
let v_maskAnd = (fun (st : t_FGen) (x : int) (op : string) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (lit : string) -> (match (((((v_maskInstrs st) x) op) a) b) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__627) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__627) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (6, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (lit)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andpd", x, 6)), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
))

# 2509 "Vuna/Target/Native/Module.vuna"
let rec v_onlyZeroDigits = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__628, dtb__629) -> (if (if (dtb__628 = 48) then true else (dtb__628 = 46)) then (v_onlyZeroDigits dtb__629) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 2503 "Vuna/Target/Native/Module.vuna"
let rec v_floatLitIsPlusZero = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__630) -> (if (Vuna_dIr_dFloatLiteral.v_irFloatLitNegative dtb__630) then false else (v_onlyZeroDigits (Core.dtp_unpack dtb__630)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__631, dtb__632, dtb__633) -> (v_floatLitIsPlusZero dtb__633)
  | _ -> false
))

# 2438 "Vuna/Target/Native/Module.vuna"
let v_floatCondMasked = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir) (mc5 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__634, dtb__635) -> (match dtb__635 with
  | Core.C_List__x58__x58_ (dtb__636, dtb__637) -> (match dtb__637 with
  | Core.C_List_Nil -> (let nd_uscrut13 = { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_floatLitLabel mc0) mc4); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_floatLitLabel mc0) mc5) } in (match nd_uscrut13 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__638; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__639 } -> (match dtb__638 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__640) -> (match dtb__639 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__641) -> (if (if (v_floatLitIsPlusZero mc4) then (v_floatLitIsPlusZero mc5) else false) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (mc1, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__640)))), Core.C_List_Nil)))) else (if (v_floatLitIsPlusZero mc5) then (match (v_cmpMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__642) -> ((((((v_maskAnd mc0) mc1) dtb__642) dtb__634) dtb__636) dtb__640)
  | _ -> failwith "DT: impossible branch"
) else (if (v_floatLitIsPlusZero mc4) then (match (v_cmpFalseMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__643) -> ((((((v_maskAnd mc0) mc1) dtb__643) dtb__634) dtb__636) dtb__641)
  | _ -> failwith "DT: impossible branch"
) else (match (v_cmpMaskOp mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__644) -> (match (((((v_maskInstrs mc0) mc1) dtb__644) dtb__634) dtb__636) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__645) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append dtb__645) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (6, mc1)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (7, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__640)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andpd", mc1, 7)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (7, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__641)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("andnpd", 6, 7)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin ("orpd", mc1, 6)), Core.C_List_Nil)))))))))))))))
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

# 2695 "Vuna/Target/Native/Module.vuna"
let v_rememberCallee = (fun (b : Vuna_dIr_dModel.t_IrBinder) (value : Vuna_dIr_dModel.t_Ir) (st : t_FGen) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) value) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__646) -> { st with f_FGen_fgKnown = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__646 }, (st).f_FGen_fgKnown)) }
  | B_dData_dMaybe.C_Maybe_Nothing -> st
  | _ -> failwith "DT: impossible branch"
))

# 2684 "Vuna/Target/Native/Module.vuna"
let rec v_bindLamArgs = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__647, dtb__648) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__649, dtb__650) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__651, dtb__652) -> (let st1 = ((((v_pushBinderCls dtb__647) dtb__651) (((v_binderCls mc0) (B_dData_dMaybe.C_Maybe_Just (((v_valueCls mc0) dtb__649)))) dtb__647)) mc0) in (let st2 = (((v_rememberCallee dtb__647) dtb__649) st1) in ((((v_bindLamArgs st2) dtb__648) dtb__650) dtb__652)))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 2809 "Vuna/Target/Native/Module.vuna"
let v_closureArgRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, Core.C_List_Nil))))))))))

# 574 "Vuna/Target/Native/Module.vuna"
let v_valueWrapperFunc = (fun (modPath : string Core.t_List) (label : string) (arity : int) (target : string) -> (if (arity <= (B_dData_dList.v_length v_closureArgRegs)) then { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = label; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (v_wrapperShifts arity)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (target)), Core.C_List_Nil))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } else (let slots = ((B_dData_dList.v_range 0) arity) in (let loads = ((B_dData_dList.v_concatMap (fun (i : int) -> ((B_dData_dList.v_append (v_closureArgLoad i)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff i))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) slots) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes arity) in (let body = ((B_dData_dList.v_append loads) ((v_tailCallSlotsInstrs target) slots)) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = label; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) body))) body); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath }))))))

# 708 "Vuna/Target/Native/Module.vuna"
let v_genValueClosure = (fun (st : t_FGen) (modPath : string Core.t_List) (label : string) (arity : int) (target : string) -> (let staticLabel = ((v_nativeStaticClosureLabel label) arity) in (let st1 = (if ((v_hasFuncLabel label) (st).f_FGen_fgLams) then st else { st with f_FGen_fgLams = ((B_dData_dList.v_append (st).f_FGen_fgLams) (Core.C_List__x58__x58_ (((((v_valueWrapperFunc modPath) label) arity) target), Core.C_List_Nil))) }) in (let st2 = (if ((v_hasNativeClosure staticLabel) (st1).f_FGen_fgStatics) then st1 else { st1 with f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = staticLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = label; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = arity }, Core.C_List_Nil))) }) in (let body = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, staticLabel)), Core.C_List_Nil)) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))

# 731 "Vuna/Target/Native/Module.vuna"
let v_closureCallSlotsInstrs = (fun (clo : int) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take (B_dData_dList.v_length v_closureArgRegs)) slots) in (let stackSlots = ((B_dData_dList.v_drop (B_dData_dList.v_length v_closureArgRegs)) slots) in (let k = (B_dData_dList.v_length stackSlots) in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let popped = ((bi_natMul 8 k) + pad) in ((B_dData_dList.v_append (v_pushStackArgs stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs v_closureArgRegs) regSlots)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), Core.C_List_Nil))))) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), Core.C_List_Nil))) (if (popped = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (popped)))), Core.C_List_Nil)))))))))))))

# 744 "Vuna/Target/Native/Module.vuna"
let v_closureTailCallSlotsInstrs = (fun (clo : int) (slots : int Core.t_List) -> (let regSlots = ((B_dData_dList.v_take (B_dData_dList.v_length v_closureArgRegs)) slots) in (let stackSlots = ((B_dData_dList.v_drop (B_dData_dList.v_length v_closureArgRegs)) slots) in ((B_dData_dList.v_append (((v_tailStackArgMoves (B_dData_dList.v_length v_closureArgRegs)) (B_dData_dList.v_length v_closureArgRegs)) stackSlots)) ((B_dData_dList.v_append ((v_loadArgRegs v_closureArgRegs) regSlots)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)), Core.C_List_Nil)))))))))))))))

# 755 "Vuna/Target/Native/Module.vuna"
let v_genApplyCall = (fun (st : t_FGen) (isTail : bool) (clo : int) (args : int Core.t_List) -> (let k = (B_dData_dList.v_length args) in (let idx = (st).f_FGen_fgNextLabel in (let lSlow = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel idx) in (let lEnd = (Vuna_dTarget_dNative_dAbi.v_nativeJumpLabel (idx + 1)) in (let st1 = { st with f_FGen_fgNextLabel = (idx + 2) } in (let pad = (Vuna_dTarget_dNative_dAbi.v_nativeStackPadBytes k) in (let pushes = ((B_dData_dList.v_concatMap v_pushOne) (B_dData_dList.v_reverse args)) in (let head = (if (pad = 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil))) in (let slowPart = ((B_dData_dList.v_append head) ((B_dData_dList.v_append pushes) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), Core.C_List_Nil))))))) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "apply"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (((8 * k) + pad))))), Core.C_List_Nil))))))) in (let tailFits = (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount k) (B_dData_dList.v_length v_closureArgRegs))) else false) in (let fastPart = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff clo))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", lSlow)), Core.C_List_Nil))))))))) (if tailFits then ((v_closureTailCallSlotsInstrs clo) args) else ((B_dData_dList.v_append ((v_closureCallSlotsInstrs clo) args)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), Core.C_List_Nil))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append fastPart) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lSlow)), Core.C_List_Nil))) ((B_dData_dList.v_append slowPart) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 }))))))))))))))

# 2814 "Vuna/Target/Native/Module.vuna"
let rec v_binderRefsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__653) -> (v_binderRefsOf dtb__653)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__654) -> (Core.C_List__x58__x58_ ((dtb__654).Vuna_dIr_dModel.f_IrBinder_irBinderId, Core.C_List_Nil))
  | _ -> (v_binderRefsChildren mc0)
))
# 2956 "Vuna/Target/Native/Module.vuna"
and v_binderRefsChildren = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__655, dtb__656, dtb__657, dtb__658, dtb__659) -> (v_binderRefsOf dtb__659)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__660) -> (v_binderRefsList dtb__660)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__661, dtb__662, dtb__663, dtb__664, dtb__665) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__661)) ((B_dData_dList.v_append (v_binderRefsAlt dtb__663)) ((B_dData_dList.v_append (v_binderRefsAlt dtb__664)) (v_binderRefsAlt dtb__665))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__666, dtb__667, dtb__668, dtb__669) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__668)) (v_binderRefsAlts dtb__669))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__670, dtb__671, dtb__672) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__670)) ((B_dData_dList.v_append (v_binderRefsOf dtb__671)) (v_binderRefsOf dtb__672)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__673, dtb__674, dtb__675) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__674)) (v_binderRefsOf dtb__675))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__676, dtb__677, dtb__678) -> (v_binderRefsOf dtb__678)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__679, dtb__680, dtb__681) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__680)) (v_binderRefsOf dtb__681))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__682, dtb__683, dtb__684) -> (v_binderRefsOf dtb__684)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__685, dtb__686) -> (v_binderRefsList dtb__686)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__687, dtb__688, dtb__689, dtb__690) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__687)) (v_binderRefsFields dtb__689))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__691, dtb__692, dtb__693, dtb__694) -> (v_binderRefsOf dtb__691)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__695, dtb__696, dtb__697, dtb__698) -> (v_binderRefsList dtb__698)
  | _ -> Core.C_List_Nil
))
# 2975 "Vuna/Target/Native/Module.vuna"
and v_binderRefsList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__699, dtb__700) -> ((B_dData_dList.v_append (v_binderRefsOf dtb__699)) (v_binderRefsList dtb__700))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2979 "Vuna/Target/Native/Module.vuna"
and v_binderRefsFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__701, dtb__702) -> ((B_dData_dList.v_append (v_binderRefsOf (B_dData_dTuple_dOps.v_secondOf dtb__701))) (v_binderRefsFields dtb__702))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2983 "Vuna/Target/Native/Module.vuna"
and v_binderRefsAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__703, dtb__704) -> ((B_dData_dList.v_append (v_binderRefsOf (Vuna_dIr_dModel.v_irAltBodyOf dtb__703))) (v_binderRefsAlts dtb__704))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 2987 "Vuna/Target/Native/Module.vuna"
and v_binderRefsAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (v_binderRefsOf (Vuna_dIr_dModel.v_irAltBodyOf dtb__705))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2835 "Vuna/Target/Native/Module.vuna"
let v_eqTag = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__706, dtb__707) -> (match dtb__706 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__708) -> (match dtb__708 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEqInt -> (match dtb__707 with
  | Core.C_List__x58__x58_ (dtb__709, dtb__710) -> (match dtb__709 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__711) -> (match dtb__710 with
  | Core.C_List__x58__x58_ (dtb__712, dtb__713) -> (match dtb__712 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__714) -> (match dtb__713 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__714; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__711 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__715) -> (match dtb__710 with
  | Core.C_List__x58__x58_ (dtb__716, dtb__717) -> (match dtb__716 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__718) -> (match dtb__717 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__715; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__718 }))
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

# 2840 "Vuna/Target/Native/Module.vuna"
let rec v_switchCollect = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__719, dtb__720, dtb__721) -> (let nd_uscrut6 = (v_eqTag dtb__719) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__722) -> (match dtb__722 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__723; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__724 } -> (if (if ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__723) then (Core.v_not ((v_memInt dtb__724) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) mc1))) else false) then (((v_switchCollect mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__724; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__720 }, mc1))) dtb__721) else { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }
))

# 2925 "Vuna/Target/Native/Module.vuna"
let rec v_lookupTagLabel = (fun (mc0 : int) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__725, dtb__726) -> (match dtb__725 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__727; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__728 } -> (if (mc0 = dtb__727) then (B_dData_dMaybe.C_Maybe_Just (dtb__728)) else ((v_lookupTagLabel mc0) dtb__726))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 2915 "Vuna/Target/Native/Module.vuna"
let rec v_tableEntriesList = (fun (mc0 : int Core.t_List) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) (mc3 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__729, dtb__730) -> (let l = (match ((v_lookupTagLabel dtb__729) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__731) -> dtb__731
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
) in (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (l)), ((((v_tableEntriesList dtb__730) mc1) mc2) mc3))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2912 "Vuna/Target/Native/Module.vuna"
let v_tableEntries = (fun (span : int) (tagLabels : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fbL : string) (tableL : string) -> ((((v_tableEntriesList ((B_dData_dList.v_range 0) (span + 1))) tagLabels) fbL) tableL))

# 2929 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_zipTags = (fun (mc0 : int Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__732, dtb__733) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__734, dtb__735) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__732; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__734 }, ((v_zipTags dtb__733) dtb__735)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 2937 "Vuna/Target/Native/Module.vuna"
let rec v_allocLabelsGo = (fun (n : int) (st : t_FGen) (acc : string Core.t_List) -> (if (n <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = st } else (let p = (v_freshLabel st) in (((v_allocLabelsGo (n - 1)) (B_dData_dTuple_dOps.v_secondOf p)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), acc))))))

# 2934 "Vuna/Target/Native/Module.vuna"
let v_allocLabels = (fun (n : int) (st : t_FGen) -> (((v_allocLabelsGo n) st) Core.C_List_Nil))

# 2946 "Vuna/Target/Native/Module.vuna"
let rec v_nth = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__736, dtb__737) -> (if (mc0 = 0) then dtb__736 else ((v_nth (mc0 - 1)) dtb__737))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 2950 "Vuna/Target/Native/Module.vuna"
let v_minInt2 = (fun (a : int) (b : int) -> (if (a <= b) then a else b))

# 2861 "Vuna/Target/Native/Module.vuna"
let rec v_minList = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__738, dtb__739) -> ((v_minInt2 dtb__738) (v_minList dtb__739))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 2953 "Vuna/Target/Native/Module.vuna"
let v_maxInt2 = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 2865 "Vuna/Target/Native/Module.vuna"
let rec v_maxList = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__740, dtb__741) -> ((v_maxInt2 dtb__740) (v_maxList dtb__741))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 2851 "Vuna/Target/Native/Module.vuna"
let v_switchDense = (fun (alts : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let ks = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) alts) in (if ((B_dData_dList.v_length alts) < 4) then false else (if (Core.v_not ((v_memInt 0) ks)) then false else (if ((v_minList ks) < 0) then false else ((v_maxList ks) <= (bi_natAdd (bi_natMul 2 (B_dData_dList.v_length alts)) 2)))))))

# 2824 "Vuna/Target/Native/Module.vuna"
let v_switchOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__742, dtb__743, dtb__744) -> (let nd_uscrut4 = (v_eqTag dtb__742) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__745) -> (match dtb__745 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__746; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__747 } -> (let p = (((v_switchCollect dtb__746) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__747; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__743 }, Core.C_List_Nil))) dtb__744) in (let alts = (B_dData_dTuple_dOps.v_firstOf p) in (if (v_switchDense alts) then (B_dData_dMaybe.C_Maybe_Just ({ f_SwitchPlan_swScrut = dtb__746; f_SwitchPlan_swAlts = (B_dData_dList.v_reverse alts); f_SwitchPlan_swFallback = (B_dData_dTuple_dOps.v_secondOf p) })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3002 "Vuna/Target/Native/Module.vuna"
let rec v_memBinderId = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__748, dtb__749) -> (if (mc0 = dtb__748) then true else ((v_memBinderId mc0) dtb__749))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 866 "Vuna/Target/Native/Module.vuna"
let v_anyArgRefs = (fun (b : Vuna_dIr_dModel.t_IrBinder) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_Ir) -> (if acc then true else ((v_memBinderId (b).Vuna_dIr_dModel.f_IrBinder_irBinderId) (v_binderRefsOf a))))) false) args))

# 2999 "Vuna/Target/Native/Module.vuna"
let v_capUsed = (fun (mc0 : int Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__750; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__751 } -> ((v_memBinderId (dtb__750).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 2993 "Vuna/Target/Native/Module.vuna"
let v_captureList = (fun (caps : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (let refs = (v_binderRefsOf body) in ((B_dData_dList.v_filter (v_capUsed refs)) caps)))

# 3008 "Vuna/Target/Native/Module.vuna"
let rec v_bindCaptures = (fun (mc0 : t_FGen) (mc1 : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__752, dtb__753) -> (match dtb__752 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__754; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__755 } -> (let slotP = (v_freshSlot mc0) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = ((((v_pushBinderCls dtb__754) slot) ((v_slotClsAt dtb__755) mc1)) (B_dData_dTuple_dOps.v_secondOf slotP)) in (let ins = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (16 + (8 * mc3)))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in ((v_nbind ((((v_bindCaptures st1) mc1) dtb__753) (mc3 + 1))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append ins) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3021 "Vuna/Target/Native/Module.vuna"
let v_storeCloCode = (fun (obj : int) (label : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, label)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))

# 3025 "Vuna/Target/Native/Module.vuna"
let v_storeCloArity = (fun (obj : int) (n : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (n)))), Core.C_List_Nil)))))

# 3097 "Vuna/Target/Native/Module.vuna"
let v_cat = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (Obj.magic x))) xs))

# 2373 "Vuna/Target/Native/Module.vuna"
let v_floatCmpInline = (fun (st : t_FGen) (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (Vuna_dTarget_dNative_dSelect.v_floatCompareInstrs sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__756) -> (let nd_uscrut5 = args in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__757, dtb__758) -> (match dtb__758 with
  | Core.C_List__x58__x58_ (dtb__759, dtb__760) -> (match dtb__760 with
  | Core.C_List_Nil -> (let nd_uscrut13 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm st) 0) dtb__757); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm st) 1) dtb__759) } in (match nd_uscrut13 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__761; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__762 } -> (match dtb__761 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__763) -> (match dtb__762 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__764) -> (B_dData_dMaybe.C_Maybe_Just ((v_cat (Core.C_List__x58__x58_ (dtb__763, (Core.C_List__x58__x58_ (dtb__764, (Core.C_List__x58__x58_ (dtb__756, Core.C_List_Nil)))))))))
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

# 2306 "Vuna/Target/Native/Module.vuna"
let v_condBranch = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__765, dtb__766) -> (match dtb__766 with
  | Core.C_List__x58__x58_ (dtb__767, dtb__768) -> (match dtb__767 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__769, dtb__770) -> (match dtb__769 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__771) -> (match dtb__771 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__770 with
  | Core.C_List__x58__x58_ (dtb__772, dtb__773) -> (match dtb__773 with
  | Core.C_List__x58__x58_ (dtb__774, dtb__775) -> (match dtb__774 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__776) -> (match dtb__775 with
  | Core.C_List_Nil -> (match dtb__768 with
  | Core.C_List__x58__x58_ (dtb__777, dtb__778) -> (match dtb__777 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__779) -> (if (dtb__779 = 0) then (match dtb__778 with
  | Core.C_List_Nil -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__780) -> (if (if (if (dtb__776 >= 0) then (v_fitsImm32 dtb__776) else false) then ((B_dData_dTuple_dOps.v_firstOf ((Vuna_dTarget_dNative_dRange.v_rangeOf (mc0).f_FGen_fgRanges) dtb__772)) >= dtb__776) else false) then (match ((v_atomOperand mc0) dtb__772) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__781) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__781, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__776)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__780 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__782) -> (let nd_uscrut24 = dtb__766 in (match nd_uscrut24 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__792) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__792) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
) else (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (let nd_uscrut24 = dtb__766 in (match nd_uscrut24 with
  | Core.C_List__x58__x58_ (dtb__794, dtb__795) -> (match dtb__795 with
  | Core.C_List__x58__x58_ (dtb__796, dtb__797) -> (match dtb__797 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__796) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__798) -> (let nd_uscrut34 = (((v_genScalarInto mc0) v_scalarRegs) dtb__794) in (match nd_uscrut34 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__803) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__803) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__804) -> (let nd_uscrut23 = dtb__766 in (match nd_uscrut23 with
  | Core.C_List__x58__x58_ (dtb__805, dtb__806) -> (match dtb__806 with
  | Core.C_List__x58__x58_ (dtb__807, dtb__808) -> (match dtb__808 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__807) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__809) -> (let nd_uscrut33 = (((v_genScalarInto mc0) v_scalarRegs) dtb__805) in (match nd_uscrut33 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__814) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__814) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__815) -> (let nd_uscrut20 = dtb__766 in (match nd_uscrut20 with
  | Core.C_List__x58__x58_ (dtb__816, dtb__817) -> (match dtb__817 with
  | Core.C_List__x58__x58_ (dtb__818, dtb__819) -> (match dtb__819 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__818) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__820) -> (let nd_uscrut30 = (((v_genScalarInto mc0) v_scalarRegs) dtb__816) in (match nd_uscrut30 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__825) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__825) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__826) -> (let nd_uscrut19 = dtb__766 in (match nd_uscrut19 with
  | Core.C_List__x58__x58_ (dtb__827, dtb__828) -> (match dtb__828 with
  | Core.C_List__x58__x58_ (dtb__829, dtb__830) -> (match dtb__830 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__829) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__831) -> (let nd_uscrut29 = (((v_genScalarInto mc0) v_scalarRegs) dtb__827) in (match nd_uscrut29 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__836) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__836) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__837) -> (let nd_uscrut18 = dtb__766 in (match nd_uscrut18 with
  | Core.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__839 with
  | Core.C_List__x58__x58_ (dtb__840, dtb__841) -> (match dtb__841 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__840) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__842) -> (let nd_uscrut28 = (((v_genScalarInto mc0) v_scalarRegs) dtb__838) in (match nd_uscrut28 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__847) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__847) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__848) -> (let nd_uscrut15 = dtb__766 in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__849, dtb__850) -> (match dtb__850 with
  | Core.C_List__x58__x58_ (dtb__851, dtb__852) -> (match dtb__852 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__851) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__853) -> (let nd_uscrut25 = (((v_genScalarInto mc0) v_scalarRegs) dtb__849) in (match nd_uscrut25 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__858) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__858) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__859) -> (let nd_uscrut12 = dtb__766 in (match nd_uscrut12 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__869) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__869) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__870) -> (let nd_uscrut12 = dtb__766 in (match nd_uscrut12 with
  | Core.C_List__x58__x58_ (dtb__871, dtb__872) -> (match dtb__872 with
  | Core.C_List__x58__x58_ (dtb__873, dtb__874) -> (match dtb__874 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__873) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__875) -> (let nd_uscrut22 = (((v_genScalarInto mc0) v_scalarRegs) dtb__871) in (match nd_uscrut22 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__880) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__880) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__881) -> (let nd_uscrut11 = dtb__766 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__882, dtb__883) -> (match dtb__883 with
  | Core.C_List__x58__x58_ (dtb__884, dtb__885) -> (match dtb__885 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__884) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__886) -> (let nd_uscrut21 = (((v_genScalarInto mc0) v_scalarRegs) dtb__882) in (match nd_uscrut21 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__891) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__891) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__892) -> (let nd_uscrut9 = dtb__766 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__893, dtb__894) -> (match dtb__894 with
  | Core.C_List__x58__x58_ (dtb__895, dtb__896) -> (match dtb__896 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__895) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__897) -> (let nd_uscrut19 = (((v_genScalarInto mc0) v_scalarRegs) dtb__893) in (match nd_uscrut19 with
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__902) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__902) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (Vuna_dTarget_dNative_dSelect.v_branchInverse (Vuna_dIr_dSym.v_irRtSymText dtb__765)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__903) -> (let nd_uscrut6 = dtb__766 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__904, dtb__905) -> (match dtb__905 with
  | Core.C_List__x58__x58_ (dtb__906, dtb__907) -> (match dtb__907 with
  | Core.C_List_Nil -> (match ((v_atomOperand mc0) dtb__906) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__908) -> (let nd_uscrut16 = (((v_genScalarInto mc0) v_scalarRegs) dtb__904) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__909) -> (match dtb__909 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__910; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__911; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__912 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__911) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__910)), dtb__908)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__903 }))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__765)) dtb__766) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__913) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__913) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = "je" }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 2410 "Vuna/Target/Native/Module.vuna"
let v_floatTreeCond = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__914, dtb__915) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__916, dtb__917) -> (match ((((((v_floatCondMasked mc0) dtb__914) (Vuna_dIr_dSym.v_irRtSymText dtb__916)) dtb__917) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__918) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__914; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__918; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__915 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((Vuna_dTarget_dNative_dSelect.v_floatCompareInstrsAt 4) 5) (Vuna_dIr_dSym.v_irRtSymText dtb__916)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__919) -> (let nd_uscrut13 = dtb__917 in (match nd_uscrut13 with
  | Core.C_List__x58__x58_ (dtb__920, dtb__921) -> (match dtb__921 with
  | Core.C_List__x58__x58_ (dtb__922, dtb__923) -> (match dtb__923 with
  | Core.C_List_Nil -> (let nd_uscrut21 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToXmm mc0) 4) dtb__920); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToXmm mc0) 5) dtb__922) } in (match nd_uscrut21 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__924; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__925 } -> (match dtb__924 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__926) -> (match dtb__925 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__927) -> (let nd_uscrut30 = { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_floatAtomToPtr mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rcx) mc3); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_floatAtomToPtr mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rdx) mc4) } in (match nd_uscrut30 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__928; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__929 } -> (match dtb__928 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__930) -> (match dtb__929 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__931) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__914; B_dData_dTuple.f_Tuple3_t3_u1 = (v_cat (Core.C_List__x58__x58_ (dtb__926, (Core.C_List__x58__x58_ (dtb__927, (Core.C_List__x58__x58_ (dtb__919, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil)), (Core.C_List__x58__x58_ (dtb__930, (Core.C_List__x58__x58_ (dtb__931, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovz", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__914, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), Core.C_List_Nil)))), Core.C_List_Nil))))))))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__915 }))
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

# 1280 "Vuna/Target/Native/Module.vuna"
let rec v_floatTree = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__932, dtb__933) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__934, dtb__935, dtb__936) -> (((v_floatTree mc0) (Core.C_List__x58__x58_ (dtb__932, dtb__933))) dtb__936)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__937) -> (match ((v_lookupBinder dtb__937) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__938) -> (if ((v_isFloatBindBinder mc0) dtb__937) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__932; B_dData_dTuple.f_Tuple3_t3_u1 = (((v_floatSlotRead mc0) dtb__932) dtb__938); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__933 })) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__932; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff dtb__938))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__932, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__933 })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__939) -> (match ((v_poolLabelOf dtb__939) (mc0).f_FGen_fgFloats) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__940) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__932; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__932, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__940)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__933 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__941, dtb__942) -> (if (v_isFloatBin (Vuna_dIr_dSym.v_irRtSymText dtb__941)) then ((((v_floatTreeBin mc0) (Core.C_List__x58__x58_ (dtb__932, dtb__933))) (Vuna_dIr_dSym.v_irRtSymText dtb__941)) dtb__942) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__943, dtb__944, dtb__945) -> ((((v_floatTreeApp mc0) (Core.C_List__x58__x58_ (dtb__932, dtb__933))) dtb__944) dtb__945)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__946, dtb__947, dtb__948) -> (((((v_floatTreeCond mc0) (Core.C_List__x58__x58_ (dtb__932, dtb__933))) dtb__946) dtb__947) dtb__948)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__949) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__950, dtb__951, dtb__952, dtb__953) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__954, dtb__955, dtb__956, dtb__957) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__958, dtb__959, dtb__960, dtb__961) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__962) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__963) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__964) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__965) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__966, dtb__967, dtb__968) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__969, dtb__970, dtb__971) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__972) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__973, dtb__974, dtb__975, dtb__976) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__977, dtb__978, dtb__979, dtb__980, dtb__981) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__982) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__983, dtb__984, dtb__985, dtb__986, dtb__987) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1321 "Vuna/Target/Native/Module.vuna"
and v_floatTreeBin = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__988, dtb__989) -> (match dtb__989 with
  | Core.C_List__x58__x58_ (dtb__990, dtb__991) -> (match dtb__991 with
  | Core.C_List_Nil -> (match (((v_floatTree mc0) mc1) dtb__988) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__992) -> (match dtb__992 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__994; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 } -> (match ((v_floatLitLabel mc0) dtb__990) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__996) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__994) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem ((v_floatBinOf mc2), dtb__993, (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__996)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__995 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatTree mc0) dtb__995) dtb__990) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__997) -> (match dtb__997 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__998; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__999; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1000 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__993; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__994) ((B_dData_dList.v_append dtb__999) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin ((v_floatBinOf mc2), dtb__993, dtb__998)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__998, dtb__1000)) }))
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
# 1346 "Vuna/Target/Native/Module.vuna"
and v_floatTreeApp = (fun (st : t_FGen) (pool : int Core.t_List) (f : Vuna_dIr_dModel.t_Ir) (a : Vuna_dIr_dModel.t_Ir) -> (match ((v_floatLeafSymOf st) f) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1001) -> ((((v_floatTreeLeafApp st) pool) dtb__1001) a)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1363 "Vuna/Target/Native/Module.vuna"
and v_floatTreeLeafApp = (fun (mc0 : t_FGen) (mc1 : int Core.t_List) (mc2 : string) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__1002, dtb__1003) -> (if (mc2 = "floatSqrt") then ((((v_floatTreeUn mc0) (Core.C_List__x58__x58_ (dtb__1002, dtb__1003))) "sqrt") mc3) else (if (mc2 = "floatAbs") then (if ((v_floatNonNegative mc0) mc3) then (((v_floatTree mc0) (Core.C_List__x58__x58_ (dtb__1002, dtb__1003))) mc3) else ((((v_floatTreeUn mc0) (Core.C_List__x58__x58_ (dtb__1002, dtb__1003))) "abs") mc3)) else (if (mc2 = "floatFromInt") then (match (((v_atomToReg mc0) Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc3) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1004) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1002; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__1004) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__1002, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1003 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
))
# 1400 "Vuna/Target/Native/Module.vuna"
and v_floatTreeUn = (fun (st : t_FGen) (pool : int Core.t_List) (mode : string) (a : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut4 = (((v_floatTree st) pool) a) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1005) -> (match dtb__1005 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1006; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1007; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1008 } -> (if (mode = "sqrt") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1006; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__1007) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop ("sqrt", dtb__1006)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1008 })) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1006; B_dData_dTuple.f_Tuple3_t3_u1 = ((B_dData_dList.v_append dtb__1007) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__1006)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shr", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__1006, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1008 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1469 "Vuna/Target/Native/Module.vuna"
let v_floatTreeIntoXmm0 = (fun (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut2 = (((v_floatTree st) (Core.C_List__x58__x58_ (0, (Core.C_List__x58__x58_ (1, (Core.C_List__x58__x58_ (2, (Core.C_List__x58__x58_ (3, Core.C_List_Nil))))))))) ir) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1009) -> (match dtb__1009 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1010; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1011; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1012 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__1011))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1475 "Vuna/Target/Native/Module.vuna"
let v_floatTreeInline = (fun (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut2 = (((v_floatTree st) (Core.C_List__x58__x58_ (0, (Core.C_List__x58__x58_ (1, (Core.C_List__x58__x58_ (2, (Core.C_List__x58__x58_ (3, Core.C_List_Nil))))))))) ir) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1013) -> (match dtb__1013 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1014; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1015; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1016 } -> (B_dData_dMaybe.C_Maybe_Just ((v_catInstrs (Core.C_List__x58__x58_ (v_allocLeafToR11, (Core.C_List__x58__x58_ (dtb__1015, (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, 0)), dtb__1014)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R11)))), Core.C_List_Nil)))), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1254 "Vuna/Target/Native/Module.vuna"
let v_floatTreeOf = (fun (st : t_FGen) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBin (Vuna_dIr_dSym.v_irRtSymText sym)) then ((v_floatTreeInline st) (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, args))) else (if (if (if ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatSqrt") then true else ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatAbs")) then true else ((Vuna_dIr_dSym.v_irRtSymText sym) = "floatFromInt")) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__1017, dtb__1018) -> (match dtb__1018 with
  | Core.C_List_Nil -> ((v_floatTreeInline st) (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrRt (sym)), dtb__1017)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3100 "Vuna/Target/Native/Module.vuna"
let rec v_listLengthI = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1019, dtb__1020) -> (1 + (v_listLengthI dtb__1020))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3105 "Vuna/Target/Native/Module.vuna"
let rec v_lastIsTerminal = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1021, dtb__1022) -> (match dtb__1021 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1023) -> ((v_listLengthI dtb__1022) = 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1024) -> ((v_listLengthI dtb__1022) = 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> ((v_listLengthI dtb__1022) = 0)
  | _ -> (v_lastIsTerminal dtb__1022)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 3113 "Vuna/Target/Native/Module.vuna"
let rec v_hasCallInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1025, dtb__1026) -> (match dtb__1025 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1027) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__1028) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__1029) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1030) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1031) -> true
  | _ -> (v_hasCallInstr dtb__1026)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 3123 "Vuna/Target/Native/Module.vuna"
let v_setLocal = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))

# 3126 "Vuna/Target/Native/Module.vuna"
let v_getLocal = (fun (slot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))))), Core.C_List_Nil)))

# 3131 "Vuna/Target/Native/Module.vuna"
let v_setObjFromSlot = (fun (obj : int) (off : int) (fromSlot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff fromSlot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), Core.C_List_Nil)))))))))))

# 3143 "Vuna/Target/Native/Module.vuna"
let v_setObjFromSlotFresh = (fun (obj : int) (off : int) (fromSlot : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff fromSlot))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))

# 3029 "Vuna/Target/Native/Module.vuna"
let rec v_storeCapsAt = (fun (mc0 : int) (mc1 : int) (mc2 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1032, dtb__1033) -> ((B_dData_dList.v_append (((v_setObjFromSlotFresh mc0) (16 + (8 * mc1))) (B_dData_dTuple_dOps.v_secondOf dtb__1032))) (((v_storeCapsAt mc0) (mc1 + 1)) dtb__1033))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3151 "Vuna/Target/Native/Module.vuna"
let v_setObjImm = (fun (obj : int) (off : int) (imm : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (imm)))), Core.C_List_Nil)))))

# 3155 "Vuna/Target/Native/Module.vuna"
let v_getObjField = (fun (obj : int) (off : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, off)))), Core.C_List_Nil)))))

# 3160 "Vuna/Target/Native/Module.vuna"
let v_inlineAllocClass = (fun (payload : int) -> (if (payload <= 8) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = 16; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else (if (payload <= 24) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = 32; B_dData_dTuple.f_Tuple2_t2_u1 = 1 })) else B_dData_dMaybe.C_Maybe_Nothing)))

# 3168 "Vuna/Target/Native/Module.vuna"
let rec v_classAtLeast = (fun (need : int) (cls : int) (n : int) -> (if (if (n <= 1) then true else (cls >= need)) then cls else (((v_classAtLeast need) (cls * 2)) (n - 1))))

# 3164 "Vuna/Target/Native/Module.vuna"
let v_classOfPayload = (fun (payload : int) -> (((v_classAtLeast (payload + Vuna_dTarget_dNative_dAbi.v_nativeBlockHeaderBytes)) Vuna_dTarget_dNative_dAbi.v_nativeMinBlockBytes) Vuna_dTarget_dNative_dAbi.v_nativeClassCount))

# 3175 "Vuna/Target/Native/Module.vuna"
let v_tailZero = (fun (slots : int) (payload : int) -> ((B_dData_dList.v_map (fun (i : int) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (8 * i))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))))) ((B_dData_dList.v_range slots) ((if 8 = 0 then failwith "division by zero" else (v_classOfPayload payload) / 8) - 1))))

# 3182 "Vuna/Target/Native/Module.vuna"
let v_genAlloc = (fun (st : t_FGen) (slots : int) -> (let slotP = (v_freshSlot st) in (let obj = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let payload = (8 * slots) in (let nd_uscrut6 = (v_inlineAllocClass payload) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1034) -> (match dtb__1034 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1035; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1036 } -> (let instrs = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeAllocClassLabel dtb__1035))), Core.C_List_Nil))) ((B_dData_dList.v_append ((v_tailZero slots) payload)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple3_t3_u0 = instrs; B_dData_dTuple.f_Tuple3_t3_u1 = obj; B_dData_dTuple.f_Tuple3_t3_u2 = st1 })
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let instrs = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (payload)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc_fast"))), Core.C_List_Nil))))) ((B_dData_dList.v_append ((v_tailZero slots) payload)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff obj))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple3_t3_u0 = instrs; B_dData_dTuple.f_Tuple3_t3_u1 = obj; B_dData_dTuple.f_Tuple3_t3_u2 = st1 })
  | _ -> failwith "DT: impossible branch"
)))))))

# 3205 "Vuna/Target/Native/Module.vuna"
let rec v_storeSlotFields = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1037, dtb__1038) -> ((B_dData_dList.v_append (((v_setObjFromSlotFresh mc0) (8 * mc1)) dtb__1037)) (((v_storeSlotFields mc0) (mc1 + 1)) dtb__1038))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3211 "Vuna/Target/Native/Module.vuna"
let v_zeroFieldTagZero = (fun (st : t_FGen) (family : string) (ctor : string) -> (let nd_uscrut3 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1039) -> (match dtb__1039 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1040, dtb__1041, dtb__1042) -> (let nd_uscrut9 = ((Vuna_dIr_dFamilyShape.v_irCtorTagIn dtb__1042) ctor) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1043) -> (if (dtb__1043 = 0) then (let nd_uscrut12 = ((Vuna_dIr_dFamilyShape.v_irCtorArityIn dtb__1042) ctor) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1044) -> (if (dtb__1044 = 0) then true else false)
  | _ -> false
)) else false)
  | _ -> false
))
  | _ -> false
)
  | _ -> false
)))

# 3259 "Vuna/Target/Native/Module.vuna"
let v_genCtorFinish = (fun (n : int) (tag : int) (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1045; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1046; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1047 } -> (match ((v_genAlloc dtb__1047) (1 + n)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1048; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1049; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1050 } -> (let body = (v_cat (Core.C_List__x58__x58_ (dtb__1045, (Core.C_List__x58__x58_ (dtb__1048, (Core.C_List__x58__x58_ ((((v_setObjImm dtb__1049) 0) tag), (Core.C_List__x58__x58_ ((((v_storeSlotFields dtb__1049) 1) dtb__1046), (Core.C_List__x58__x58_ ((v_getLocal dtb__1049), Core.C_List_Nil))))))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1050 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3277 "Vuna/Target/Native/Module.vuna"
let v_genRecordFinish = (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1051; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1052; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1053 } -> (match ((v_genAlloc dtb__1053) (v_listLengthI flds)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1054; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1055; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1056 } -> (let body = (v_cat (Core.C_List__x58__x58_ (dtb__1051, (Core.C_List__x58__x58_ (dtb__1054, (Core.C_List__x58__x58_ ((((v_storeSlotFields dtb__1055) 0) dtb__1052), (Core.C_List__x58__x58_ ((v_getLocal dtb__1055), Core.C_List_Nil))))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1056 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3298 "Vuna/Target/Native/Module.vuna"
let v_genProjFinish = (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) (idx : int) -> (let slotP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let body = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ (((v_getObjField slot) (8 * idx)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf slotP) }))))))

# 3351 "Vuna/Target/Native/Module.vuna"
let rec v_lookupFieldIr = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1057, dtb__1058) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1057) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__1057))) else ((v_lookupFieldIr mc0) dtb__1058))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3391 "Vuna/Target/Native/Module.vuna"
let rec v_caseFamilyOfAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1059, dtb__1060) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1059) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_caseFamilyOfAlts dtb__1060)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1061) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__1061)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3387 "Vuna/Target/Native/Module.vuna"
let v_caseFamilyOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1062) -> (match dtb__1062 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__1063, dtb__1064) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1063))
  | _ -> (v_caseFamilyOfAlts mc1)
)
  | _ -> (v_caseFamilyOfAlts mc1)
))

# 3398 "Vuna/Target/Native/Module.vuna"
let rec v_findCatchAll = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1065, dtb__1066) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1065) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__1065))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1067) -> (v_findCatchAll dtb__1066)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3405 "Vuna/Target/Native/Module.vuna"
let v_trapImpossible = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_impossible"))), Core.C_List_Nil))

# 3480 "Vuna/Target/Native/Module.vuna"
let rec v_bindFields = (fun (mc0 : t_FGen) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1068, dtb__1069) -> (let slotP = (v_freshSlot mc0) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in ((v_nbind ((((v_bindFields ((((v_pushBinderCls dtb__1068) slot) (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__1068)) (B_dData_dTuple_dOps.v_secondOf slotP))) mc1) (mc2 + 1)) dtb__1069)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (((v_getObjField mc1) (8 * mc2)), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 3528 "Vuna/Target/Native/Module.vuna"
let v_hasNatBranch = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1070) -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1071) -> true
  | _ -> failwith "DT: impossible branch"
))

# 3534 "Vuna/Target/Native/Module.vuna"
let v_normalizedSlot = (fun (st : t_FGen) (slot : int) -> (Core.v_not (if ((v_memInt slot) (st).f_FGen_fgDirtySlots) then (Core.v_not (st).f_FGen_fgAllowDirty) else false)))

# 3538 "Vuna/Target/Native/Module.vuna"
let v_natScrutSlot = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1072) -> (if (Core.v_not (v_isScalarCls (((v_binderCls mc0) B_dData_dMaybe.C_Maybe_Nothing) dtb__1072))) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_lookupBinder dtb__1072) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1073) -> (if ((v_normalizedSlot mc0) dtb__1073) then (B_dData_dMaybe.C_Maybe_Just (dtb__1073)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3560 "Vuna/Target/Native/Module.vuna"
let rec v_binderReadCount = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1074, dtb__1075) -> ((if (mc0 = dtb__1074) then 1 else 0) + ((v_binderReadCount mc0) dtb__1075))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3550 "Vuna/Target/Native/Module.vuna"
let v_natPredSlot = (fun (mc0 : t_FGen) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1076) -> (if (((v_binderReadCount (v_binderIdOf dtb__1076)) (mc0).f_FGen_fgReads) = 1) then (match ((v_lookupBinder dtb__1076) (mc0).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1077) -> (if ((v_normalizedSlot mc0) dtb__1077) then (B_dData_dMaybe.C_Maybe_Just (dtb__1077)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3634 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_slotsOfBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1078, dtb__1079) -> (match ((v_lookupBinder dtb__1078) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1080) -> (Core.C_List__x58__x58_ (dtb__1080, ((v_slotsOfBinders dtb__1079) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_slotsOfBinders dtb__1079) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 3642 "Vuna/Target/Native/Module.vuna"
let rec v_bindArgsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : int) (mc2 : t_FGen) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1081, dtb__1082) -> (let src = (match (v_argRegAt mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1086) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__1086)))), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeStackArgOff mc1))))), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
) in (let slotP = (v_freshSlot mc2) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (match (match ((v_floatRegOf mc2) dtb__1081) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1083) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__1083, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), dtb__1083)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = { st1 with f_FGen_fgFloatSlotRegs = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = slot; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1083 }, (st1).f_FGen_fgFloatSlotRegs)) } }
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_isFloatBindBinder mc2) dtb__1081) then { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (0, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), 0)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append src) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st1 })
  | _ -> failwith "DT: impossible branch"
) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1084; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1085 } -> ((v_nbind (((v_bindArgsGo dtb__1082) (mc1 + 1)) ((((v_pushBinderCls dtb__1081) slot) (((v_binderCls mc2) B_dData_dMaybe.C_Maybe_Nothing) dtb__1081)) dtb__1085))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1084) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vuna/Target/Native/Module.vuna"
let rec v_genArgs = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1087, dtb__1088) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (let st0 = { mc1 with f_FGen_fgAllowDirty = false } in ((v_nbind (((v_genExpr (mc0 - 1)) st0) dtb__1087)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let slotP = ((v_freshSlotCls ((v_valueCls st1) dtb__1087)) st1) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf slotP) in ((v_nbind (((v_genArgs (mc0 - 1)) st2) dtb__1088)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1089; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1090; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1091 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) dtb__1089)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ (slot, dtb__1090)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1091 }))
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 467 "Vuna/Target/Native/Module.vuna"
and v_genSaturatedCall = (fun (fuel : int) (st : t_FGen) (label : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (((v_directArgLoads st) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1092) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1092) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (label)), Core.C_List_Nil))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1093; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1094; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1095 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1093) ((v_callSlotsInstrs label) dtb__1094)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1095 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 483 "Vuna/Target/Native/Module.vuna"
and v_genTailCall = (fun (fuel : int) (st : t_FGen) (label : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (((v_directArgLoads st) Vuna_dTarget_dNative_dAbi.v_nativeArgRegs) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1096) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1096) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (label)), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1097; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1098; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1099 } -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1097) ((v_tailCallSlotsInstrs label) dtb__1098)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1099 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
# 778 "Vuna/Target/Native/Module.vuna"
and v_genApplyHead = (fun (fuel : int) (st : t_FGen) (isTail : bool) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (fuel - 1)) st) head)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let cloP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let clo = (B_dData_dTuple_dOps.v_firstOf cloP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf cloP) in ((v_nbind (((v_genArgs (fuel - 1)) st1) args)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1100; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1101; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1102 } -> ((v_nbind ((((v_genApplyCall dtb__1102) isTail) clo) dtb__1101)) (fun (r : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_storeSlot clo), (Core.C_List__x58__x58_ (dtb__1100, (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf r), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) }))))
  | _ -> failwith "DT: impossible branch"
))))))))))
# 814 "Vuna/Target/Native/Module.vuna"
and v_genSelfTailCall = (fun (fuel : int) (st : t_FGen) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length args) <> (B_dData_dList.v_length (st).f_FGen_fgSelfParams)) then (v_internal "self tail call arity mismatch") else ((v_nbind (((((v_genSelfArgs (fuel - 1)) { f_SelfArgs_saInstrs = Core.C_List_Nil; f_SelfArgs_saState = st; f_SelfArgs_saPending = Core.C_List_Nil }) args) (st).f_FGen_fgSelfParams) (st).f_FGen_fgSelfBinds)) (fun (q : t_SelfArgs) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (q).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (((v_copyBacks st) (((v_floatParamSlots (st).f_FGen_fgSelfParams) (st).f_FGen_fgSelfBinds) st)) (q).f_SelfArgs_saPending)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((st).f_FGen_fgSelfLoop)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (q).f_SelfArgs_saState })))))))
# 833 "Vuna/Target/Native/Module.vuna"
and v_genSelfFloatArg = (fun (fuel : int) (st : t_FGen) (dst : int) (a : Vuna_dIr_dModel.t_Ir) -> (match ((v_floatTreeIntoXmm0 st) a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1103) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1103) ((v_storeFloatSlot st) dst)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr fuel) st) a)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) ((v_storeFloatSlotFromRax st) dst)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
))
# 842 "Vuna/Target/Native/Module.vuna"
and v_genSelfArgs = (fun (mc0 : int) (mc1 : t_SelfArgs) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : int Core.t_List) (mc4 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1104, dtb__1105) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1106, dtb__1107) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__1108, dtb__1109) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (if ((v_anyArgRefs dtb__1108) dtb__1105) then (let p = (v_freshSlot (mc1).f_SelfArgs_saState) in (let tmp = (B_dData_dTuple_dOps.v_firstOf p) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in ((v_nbind (((v_genExpr (mc0 - 1)) (((v_dirtyArgState st1) dtb__1106) dtb__1104)) dtb__1104)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (v_storeSlot tmp))); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = ((B_dData_dList.v_append (mc1).f_SelfArgs_saPending) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = tmp; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1106 }, Core.C_List_Nil))) }) dtb__1105) dtb__1107) dtb__1109)))))) else (if ((v_isFloatBindBinder (mc1).f_SelfArgs_saState) dtb__1108) then ((v_nbind ((((v_genSelfFloatArg (mc0 - 1)) (((v_dirtyArgState (mc1).f_SelfArgs_saState) dtb__1106) dtb__1104)) dtb__1106) dtb__1104)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) (B_dData_dTuple_dOps.v_firstOf q)); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = (mc1).f_SelfArgs_saPending }) dtb__1105) dtb__1107) dtb__1109))) else ((v_nbind (((v_genExpr (mc0 - 1)) (((v_dirtyArgState (mc1).f_SelfArgs_saState) dtb__1106) dtb__1104)) dtb__1104)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genSelfArgs (mc0 - 1)) { f_SelfArgs_saInstrs = ((B_dData_dList.v_append (mc1).f_SelfArgs_saInstrs) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (v_storeSlot dtb__1106))); f_SelfArgs_saState = ((v_restoreDirty (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_SelfArgs_saState); f_SelfArgs_saPending = (mc1).f_SelfArgs_saPending }) dtb__1105) dtb__1107) dtb__1109))))))
  | Core.C_List_Nil -> (v_internal "self tail call arity mismatch")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (v_internal "self tail call arity mismatch")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk (mc1))
  | _ -> failwith "DT: impossible branch"
))
# 1024 "Vuna/Target/Native/Module.vuna"
and v_genKnownApply = (fun (fuel : int) (st : t_FGen) (isTail : bool) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (kc : t_KnownCallee) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match kc with
  | C_KnownCallee_KDirect (dtb__1110, dtb__1111) -> (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1111) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) else false) then ((((v_genTailCall (fuel - 1)) st) dtb__1110) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1110) args))
  | C_KnownCallee_KClosure (dtb__1112) -> ((v_nbind (((v_genExpr (fuel - 1)) st) head)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let cloP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let clo = (B_dData_dTuple_dOps.v_firstOf cloP) in ((v_nbind (((v_genArgs (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf cloP)) args)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1113; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1114; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1115 } -> (let callIns = (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1112) (B_dData_dList.v_length v_closureArgRegs))) else false) then ((v_closureTailCallSlotsInstrs clo) dtb__1114) else ((v_closureCallSlotsInstrs clo) dtb__1114)) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_storeSlot clo), (Core.C_List__x58__x58_ (dtb__1113, (Core.C_List__x58__x58_ (callIns, Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1115 })))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 1049 "Vuna/Target/Native/Module.vuna"
and v_genGlobalCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_findDef name) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("undefined global in native codegen: " ^ name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1116) -> (let arity = (Vuna_dIr_dModel.v_irDefArity dtb__1116) in (if (if (if (if isTail then ((st).f_FGen_fgSelfLoop <> "") else false) then ((st).f_FGen_fgSelfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) else false) then (arity = (B_dData_dList.v_length args)) else false) then (((v_genSelfTailCall (fuel - 1)) st) args) else (if (arity = (B_dData_dList.v_length args)) then (if (if isTail then ((v_tailCallFits st) ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount arity) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) else false) then ((((v_genTailCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) args) else ((((v_genSaturatedCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) args)) else (if (arity = 0) then (let nd_uscrut8 = (((v_aliasTargetOf (B_dData_dList.v_length (st).f_FGen_fgDefs)) (st).f_FGen_fgDefs) name) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1117) -> (if ((B_dData_dList.v_length args) = (v_calleeArity dtb__1117)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args) dtb__1117) else (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1118) -> (match dtb__1118 with
  | C_AliasTarget_AliasGlobal (dtb__1119) -> (if (dtb__1119 = name) then (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args) else (((((v_genGlobalCall (fuel - 1)) st) isTail) dtb__1119) args))
  | C_AliasTarget_AliasRt (dtb__1120) -> (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1120) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (match (((((v_staticPartialApply st) name) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel name)) arity) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1121) -> (C_NRes_NOk (dtb__1121))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrGlobal (name))) args)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 1145 "Vuna/Target/Native/Module.vuna"
and v_genNatSuccCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (arg : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if isTail then ((((v_genTailCall (fuel - 1)) st) (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_succ")) (Core.C_List__x58__x58_ (arg, Core.C_List_Nil))) else ((v_nbind (((v_genExpr (fuel - 1)) st) arg)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_succ"))), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })))))))
# 2125 "Vuna/Target/Native/Module.vuna"
and v_genRtApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = sym in (match nd_uscrut5 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1122) -> (match dtb__1122 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtOrElse -> ((((v_genBoolChain (fuel - 1)) st) args) false)
  | Base_dRuntimeSym.C_IrRtContractSym_RtAndThen -> ((((v_genBoolChain (fuel - 1)) st) args) true)
  | _ -> (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1123) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1123; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1124) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1124; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1125) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1125; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1126) -> (C_NRes_NOk (dtb__1126))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1127) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1127); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1127) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1128) -> (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))) then (v_internal ("runtime symbol arity mismatch: " ^ (Vuna_dIr_dSym.v_irRtSymText sym))) else (if isTail then ((((v_genTailCall (fuel - 1)) st) dtb__1128) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1128) args)))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__1129) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1129; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1130) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1130; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1131) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1131; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1132) -> (C_NRes_NOk (dtb__1132))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1133) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1133); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1133) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1134) -> (if ((B_dData_dList.v_length args) <> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText sym))) then (v_internal ("runtime symbol arity mismatch: " ^ (Vuna_dIr_dSym.v_irRtSymText sym))) else (if isTail then ((((v_genTailCall (fuel - 1)) st) dtb__1134) args) else ((((v_genSaturatedCall (fuel - 1)) st) dtb__1134) args)))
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
# 2155 "Vuna/Target/Native/Module.vuna"
and v_genRtValueCall = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length args) <> (v_rtValueArityOf sym)) then (((((v_genApplyHead (fuel - 1)) st) isTail) (Vuna_dIr_dModel.C_Ir_IrRt (sym))) args) else (match (((v_floatTreeOf st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1135) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1135; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1136) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1136; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1137) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1137; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_strInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1138) -> (C_NRes_NOk (dtb__1138))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genRtValueCallFallback (fuel - 1)) st) isTail) sym) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 2177 "Vuna/Target/Native/Module.vuna"
and v_genRtValueCallFallback = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (((v_floatCmpInline st) (Vuna_dIr_dSym.v_irRtSymText sym)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1139) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1139; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_genInlineRt st) sym) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1140) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1140); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1140) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let arity = (v_rtValueArityOf sym) in (if (arity <= 0) then (v_unsupported "native target: runtime function values are not supported yet") else (if ((B_dData_dList.v_length args) = arity) then (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText sym); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1141) -> (if isTail then ((((v_genTailCall fuel) st) dtb__1141) args) else ((((v_genSaturatedCall fuel) st) dtb__1141) args))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genApplyHead fuel) st) isTail) (Vuna_dIr_dModel.C_Ir_IrRt (sym))) args))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 2198 "Vuna/Target/Native/Module.vuna"
and v_genConcatMany = (fun (fuel : int) (st : t_FGen) (parts : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut3 = parts in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__1142, dtb__1143) -> (match dtb__1143 with
  | Core.C_List_Nil -> (((v_genExpr (fuel - 1)) st) dtb__1142)
  | _ -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1142)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let slotP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in ((v_nbind ((((v_genConcatRest (fuel - 1)) st1) slot) dtb__1143)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })))))))))
)
  | Core.C_List_Nil -> (v_internal "empty string concatenation in native codegen")
  | _ -> failwith "DT: impossible branch"
))))
# 2217 "Vuna/Target/Native/Module.vuna"
and v_genConcatRest = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1144, dtb__1145) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (mc0 - 1)) mc1) dtb__1144)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genConcatRest (mc0 - 1)) (B_dData_dTuple_dOps.v_secondOf p)) mc2) dtb__1145)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))) ((B_dData_dList.v_append ((v_loadReg Vuna_dTarget_dNative_dModel.C_Reg_Rdi) mc2)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_concat"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff mc2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil))))) (B_dData_dTuple_dOps.v_firstOf q))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_loadSlot mc2); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 2263 "Vuna/Target/Native/Module.vuna"
and v_genEffThunk = (fun (fuel : int) (st : t_FGen) (arity : int) (prim : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (((v_genExpr (fuel - 1)) st) ((Vuna_dIr_dTailMark.v_annotateBody (v_nativeArityOf st)) ((Vuna_dIr_dSynthetic.v_effThunkIr arity) prim)))))
# 2276 "Vuna/Target/Native/Module.vuna"
and v_genExpr = (fun (fuel : int) (st : t_FGen) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_genExprAt fuel) st) false) ir))
# 2516 "Vuna/Target/Native/Module.vuna"
and v_genExprAt = (fun (fuel : int) (st : t_FGen) (isTail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1146) -> (match ((v_lookupBinder dtb__1146) (st).f_FGen_fgSlots) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1147) -> (if ((v_isFloatBindBinder st) dtb__1146) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_boxFloatSlot st) dtb__1147); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (let instrs = (v_loadSlot dtb__1147) in (if (if ((v_memInt dtb__1147) (st).f_FGen_fgDirtySlots) then (Core.v_not (st).f_FGen_fgAllowDirty) else false) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append instrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = instrs; B_dData_dTuple.f_Tuple2_t2_u1 = st })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "unbound runtime binder in native codegen")
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1148) -> (match ((v_findDef dtb__1148) (st).f_FGen_fgDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("undefined global in native codegen: " ^ dtb__1148))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1149) -> (if (v_isCafDef dtb__1149) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel dtb__1148))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Vuna_dIr_dModel.v_irDefArity dtb__1149) = 0) then (if isTail then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_tailCallSlotsInstrs (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1148)) Core.C_List_Nil); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1148))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))) else (((((v_genValueClosure st) (v_modulePathOf dtb__1148)) (Vuna_dTarget_dNative_dAbi.v_nativeGlobalValueLabel dtb__1148)) (Vuna_dIr_dModel.v_irDefArity dtb__1149)) (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1148))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1150) -> (if (if (dtb__1150 < ((0 - 4611686018427387903) - 1)) then true else (dtb__1150 > 4611686018427387903)) then (v_unsupported "native target: integer literal outside the 63-bit range") else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1150)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1151) -> (match ((v_poolLabelOf dtb__1151) (st).f_FGen_fgPool) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "string literal missing from native pool")
  | B_dData_dMaybe.C_Maybe_Just (dtb__1152) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, dtb__1152)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1153) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((if dtb__1153 then 1 else 0))))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1154, dtb__1155, dtb__1156) -> ((((v_genExprAt (fuel - 1)) st) isTail) dtb__1156)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1157, dtb__1158, dtb__1159) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1158)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let rbs = (v_runtimeBinders dtb__1157) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut10 = rbs in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__1160, dtb__1161) -> (match dtb__1161 with
  | Core.C_List_Nil -> (let slotP = (v_freshSlot st1) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let st3 = (((v_rememberCallee dtb__1160) dtb__1158) st2) in (let st4 = (((v_withLetFacts ((((v_pushBinderCls dtb__1160) slot) (((v_binderCls st1) (B_dData_dMaybe.C_Maybe_Just (((v_valueCls st1) dtb__1158)))) dtb__1160)) st3)) dtb__1157) dtb__1158) in ((v_nbind ((((v_genExprAt (fuel - 1)) st4) isTail) dtb__1159)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let outSt = { (B_dData_dTuple_dOps.v_secondOf q) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope outSt) (st1).f_FGen_fgSlots) }))))))))))
  | _ -> (v_unsupported "native target: let with more than one runtime binder is not supported yet")
)
  | Core.C_List_Nil -> ((v_nbind ((((v_genExprAt (fuel - 1)) st1) isTail) dtb__1159)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let outSt = { (B_dData_dTuple_dOps.v_secondOf q) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))
  | _ -> failwith "DT: impossible branch"
))))))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1162, dtb__1163, dtb__1164) -> (match (v_switchOf (Vuna_dIr_dModel.C_Ir_IrIf (dtb__1162, dtb__1163, dtb__1164))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1165) -> ((((v_genSwitch (fuel - 1)) st) isTail) dtb__1165)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_boolSelectModeOf dtb__1163) dtb__1164) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1166) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1162)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((v_boolSelectInstrs dtb__1166) Vuna_dTarget_dNative_dModel.C_Reg_Rax)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_condBranch st) dtb__1162) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1167) -> (let lElseP = (v_freshLabel st) in (let lElse = (B_dData_dTuple_dOps.v_firstOf lElseP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lElseP) in (let lEndP = (v_freshLabel st1) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lEndP) in (let thenSt = ((v_withThen st2) dtb__1162) in ((v_nbind ((((v_genExprAt (fuel - 1)) thenSt) isTail) dtb__1163)) (fun (pt : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (((v_withElse (B_dData_dTuple_dOps.v_secondOf pt)) st) dtb__1162)) isTail) dtb__1164)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf dtb__1167)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((B_dData_dTuple_dOps.v_secondOf dtb__1167), lElse)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pe)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))))) in (let outSt = { (B_dData_dTuple_dOps.v_secondOf pe) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1162)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let lElseP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf p)) in (let lElse = (B_dData_dTuple_dOps.v_firstOf lElseP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lElseP) in (let lEndP = (v_freshLabel st1) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lEndP) in ((v_nbind ((((v_genExprAt (fuel - 1)) st2) isTail) dtb__1163)) (fun (pt : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf pt)) isTail) dtb__1164)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lElse)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pe)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pe) })))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1168, dtb__1169, dtb__1170, dtb__1171) -> (((((v_genCtor (fuel - 1)) st) dtb__1168) dtb__1169) dtb__1171)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1172, dtb__1173, dtb__1174, dtb__1175) -> (((((v_genProj (fuel - 1)) st) dtb__1172) dtb__1173) dtb__1174)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1176, dtb__1177, dtb__1178, dtb__1179) -> (((((v_genRecUpd (fuel - 1)) st) dtb__1176) dtb__1177) dtb__1178)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1180, dtb__1181, dtb__1182, dtb__1183) -> ((((((v_genCase (fuel - 1)) st) isTail) dtb__1180) dtb__1182) dtb__1183)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1184, dtb__1185, dtb__1186) -> ((((v_genApp (fuel - 1)) st) isTail) ir)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1187, dtb__1188) -> (((((v_genRtApp (fuel - 1)) st) isTail) dtb__1187) dtb__1188)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1189) -> (((v_genConcatMany (fuel - 1)) st) dtb__1189)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1190, dtb__1191, dtb__1192, dtb__1193, dtb__1194) -> (((((((v_genNatCase (fuel - 1)) st) isTail) dtb__1190) dtb__1192) dtb__1193) dtb__1194)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1195, dtb__1196, dtb__1197) -> ((((v_genLamValue (fuel - 1)) st) dtb__1195) dtb__1197)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1198) -> (let arity = (v_rtValueArityOf dtb__1198) in (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget dtb__1198) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_unsupported (String.concat "" ["native target: runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText dtb__1198); "` is not supported yet"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1199) -> (if (arity <= 0) then (match (v_scalarConstOf dtb__1198) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1200) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1200)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if isTail then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_tailCallSlotsInstrs dtb__1199) Core.C_List_Nil); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1199)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genValueClosure st) Vuna_dTarget_dNative_dAbi.v_nativeRuntimeModule) (Vuna_dTarget_dNative_dAbi.v_nativeRtValueLabel (Vuna_dIr_dSym.v_irRtSymText dtb__1198))) arity) dtb__1199))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1201) -> ((v_genFloatLit st) dtb__1201)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1202, dtb__1203, dtb__1204, dtb__1205, dtb__1206) -> ((((v_genEffThunk (fuel - 1)) st) dtb__1205) dtb__1206)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1207) -> ((((v_genExprAt (fuel - 1)) st) true) dtb__1207)
  | _ -> failwith "DT: impossible branch"
)))
# 2647 "Vuna/Target/Native/Module.vuna"
and v_genBoolChain = (fun (fuel : int) (st : t_FGen) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (isAnd : bool) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut4 = args in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__1208, dtb__1209) -> (match dtb__1209 with
  | Core.C_List__x58__x58_ (dtb__1210, dtb__1211) -> (match dtb__1211 with
  | Core.C_List_Nil -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1208)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let lEndP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf p)) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lEndP) in (let cond = (if isAnd then "je" else "jne") in ((v_nbind (((v_genExpr (fuel - 1)) st1) dtb__1210)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (cond, lEnd)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf q)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))))
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
)
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
)
  | _ -> (v_internal "`&&`/`||` must have exactly two arguments")
))))
# 2670 "Vuna/Target/Native/Module.vuna"
and v_genLamApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1212; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1213; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1214 } -> (let st1 = ((((v_bindLamArgs dtb__1214) bs) args) dtb__1213) in ((v_nbind ((((v_genExprAt (fuel - 1)) st1) isTail) (Vuna_dIr_dTailMark.v_stripTail body))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__1212) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) })))))
  | _ -> failwith "DT: impossible branch"
)))))
# 2701 "Vuna/Target/Native/Module.vuna"
and v_genApp = (fun (fuel : int) (st : t_FGen) (isTail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (Vuna_dIr_dAnalysis.v_flattenApp ir) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1215; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1216 } -> (match dtb__1215 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1217) -> (((((v_genGlobalCall (fuel - 1)) st) isTail) dtb__1217) dtb__1216)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1218, dtb__1219, dtb__1220) -> (let rbs = (v_runtimeBinders dtb__1218) in (if (if ((B_dData_dList.v_length dtb__1216) > 0) then ((B_dData_dList.v_length rbs) = (B_dData_dList.v_length dtb__1216)) else false) then ((((((v_genLamApp (fuel - 1)) st) isTail) rbs) dtb__1216) dtb__1220) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1221) -> (let nd_uscrut9 = dtb__1221 in (match nd_uscrut9 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1222) -> (match dtb__1222 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrNatSucc -> (let nd_uscrut11 = dtb__1216 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__1223, dtb__1224) -> (match dtb__1224 with
  | Core.C_List_Nil -> ((((v_genNatSuccCall (fuel - 1)) st) isTail) dtb__1223)
  | _ -> (v_internal "Nat Succ must have exactly one argument")
)
  | _ -> (v_internal "Nat Succ must have exactly one argument")
))
  | _ -> (if (v_isEraseSym dtb__1221) then (match dtb__1216 with
  | Core.C_List_Nil -> (v_internal "prim_erase needs an argument")
  | Core.C_List__x58__x58_ (dtb__1225, dtb__1226) -> ((((v_genExprAt (fuel - 1)) st) isTail) ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__1225) dtb__1226))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1221) dtb__1216))
)
  | _ -> (if (v_isEraseSym dtb__1221) then (match dtb__1216 with
  | Core.C_List_Nil -> (v_internal "prim_erase needs an argument")
  | Core.C_List__x58__x58_ (dtb__1227, dtb__1228) -> ((((v_genExprAt (fuel - 1)) st) isTail) ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__1227) dtb__1228))
  | _ -> failwith "DT: impossible branch"
) else (((((v_genRtValueCall (fuel - 1)) st) isTail) dtb__1221) dtb__1216))
))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1229) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1230) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1230)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1230) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1231, dtb__1232, dtb__1233, dtb__1234) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1235) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1235)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1235) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1236, dtb__1237, dtb__1238, dtb__1239) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1240) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1240)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1240) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1241, dtb__1242, dtb__1243, dtb__1244) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1245) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1245)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1245) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1246, dtb__1247) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1248) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1248)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1248) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1249, dtb__1250, dtb__1251) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1252) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1252)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1252) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1253) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1254) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1254)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1254) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1255) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1256) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1256)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1256) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1257) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1258) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1258)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1258) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1259) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1260) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1260)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1260) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1261, dtb__1262, dtb__1263) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1264) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1264)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1264) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1265, dtb__1266, dtb__1267) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1268) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1268)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1268) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1269) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1270) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1270)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1270) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1271, dtb__1272, dtb__1273) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1274) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1274)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1274) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1275, dtb__1276, dtb__1277, dtb__1278) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1279) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1279)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1279) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1280, dtb__1281, dtb__1282, dtb__1283, dtb__1284) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1285) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1285)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1285) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1286) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1287) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1287)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1287) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1288, dtb__1289, dtb__1290, dtb__1291, dtb__1292) -> (match (((v_knownCalleeOf (st).f_FGen_fgDefs) (st).f_FGen_fgKnown) dtb__1215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1293) -> (if ((B_dData_dList.v_length dtb__1216) = (v_calleeArity dtb__1293)) then ((((((v_genKnownApply (fuel - 1)) st) isTail) dtb__1215) dtb__1216) dtb__1293) else (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genApplyHead (fuel - 1)) st) isTail) dtb__1215) dtb__1216)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 2869 "Vuna/Target/Native/Module.vuna"
and v_genSwitch = (fun (fuel : int) (st : t_FGen) (isTail : bool) (plan : t_SwitchPlan) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let span = (v_maxList ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (plan).f_SwitchPlan_swAlts)) in (let count = (B_dData_dList.v_length (plan).f_SwitchPlan_swAlts) in (let lp = ((v_allocLabels (count + 3)) st) in (let labels = (B_dData_dTuple_dOps.v_firstOf lp) in (let tagLabels = ((v_zipTags ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (plan).f_SwitchPlan_swAlts)) ((B_dData_dList.v_take count) labels)) in (let tableL = ((v_nth count) labels) in (let fbL = ((v_nth (count + 1)) labels) in (let endL = ((v_nth (count + 2)) labels) in ((v_nbind (((v_genExpr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf lp)) (Vuna_dIr_dModel.C_Ir_IrVar ((plan).f_SwitchPlan_swScrut)))) (fun (sp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let scrutInstrs = (B_dData_dTuple_dOps.v_firstOf sp) in (let dispatch = ((B_dData_dList.v_append scrutInstrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (span)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("ja", fbL)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_R11, tableL)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (3)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (tableL)), Core.C_List_Nil))))))))))))) in (let table = ((((v_tableEntries span) tagLabels) fbL) tableL) in ((v_nbind ((((((v_genSwitchArms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf sp)) isTail) endL) (plan).f_SwitchPlan_swAlts) tagLabels)) (fun (ap : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf ap)) isTail) (plan).f_SwitchPlan_swFallback)) (fun (fp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append dispatch) ((B_dData_dList.v_append table) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf ap)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (fbL)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf fp)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endL)), Core.C_List_Nil))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf fp) }))))))))))))))))))))))
# 2900 "Vuna/Target/Native/Module.vuna"
and v_genSwitchArms = (fun (fuel : int) (st : t_FGen) (isTail : bool) (endL : string) (arms : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (tagLabels : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut6 = arms in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__1294, dtb__1295) -> (match dtb__1294 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1296; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1297 } -> (match ((v_lookupTagLabel dtb__1296) tagLabels) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal "switch arm label missing")
  | B_dData_dMaybe.C_Maybe_Just (dtb__1298) -> ((v_nbind ((((v_genExprAt (fuel - 1)) st) isTail) dtb__1297)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((((v_genSwitchArms (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)) isTail) endL) dtb__1295) tagLabels)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__1298)), Core.C_List_Nil))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (endL)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf q)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
))))
# 3036 "Vuna/Target/Native/Module.vuna"
and v_genLamValue = (fun (fuel : int) (st : t_FGen) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((B_dData_dList.v_length (v_runtimeBinders bs)) = 0) then (((v_genExpr (fuel - 1)) st) body) else (let rbs = (v_runtimeBinders bs) in (let caps = ((v_captureList (B_dData_dList.v_reverse (st).f_FGen_fgSlots)) body) in (let ncap = (B_dData_dList.v_length caps) in (let arity = (B_dData_dList.v_length rbs) in (let idx = (st).f_FGen_fgNextLabel in (let lamName = (String.concat "" ["vuna_"; (Vuna_dTarget_dNative_dAbi.v_nativeName (st).f_FGen_fgOwner); "_lam"; (string_of_int idx)]) in (let st1 = { st with f_FGen_fgNextLabel = (idx + 1) } in (let lamRoom = (Vuna_dTarget_dNative_dAbi.v_nativeTailRoomBytes ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount arity) (B_dData_dList.v_length v_closureArgRegs))) in (let stBody = { f_FGen_fgDefs = (st1).f_FGen_fgDefs; f_FGen_fgPool = (st1).f_FGen_fgPool; f_FGen_fgFloats = (st1).f_FGen_fgFloats; f_FGen_fgSlots = Core.C_List_Nil; f_FGen_fgSlotCls = Core.C_List_Nil; f_FGen_fgFams = (st1).f_FGen_fgFams; f_FGen_fgNextSlot = 0; f_FGen_fgNextLabel = (st1).f_FGen_fgNextLabel; f_FGen_fgLams = Core.C_List_Nil; f_FGen_fgTailRoom = lamRoom; f_FGen_fgModule = (st1).f_FGen_fgModule; f_FGen_fgOwner = (st1).f_FGen_fgOwner; f_FGen_fgSelfLabel = ""; f_FGen_fgSelfLoop = ""; f_FGen_fgSelfParams = Core.C_List_Nil; f_FGen_fgSelfBinds = Core.C_List_Nil; f_FGen_fgRanges = Core.C_List_Nil; f_FGen_fgStatics = Core.C_List_Nil; f_FGen_fgKnown = ((v_filterKnown caps) (st).f_FGen_fgKnown); f_FGen_fgReenter = (st1).f_FGen_fgReenter; f_FGen_fgDirtySlots = Core.C_List_Nil; f_FGen_fgFloatBinds = Core.C_List_Nil; f_FGen_fgFloatRegs = Core.C_List_Nil; f_FGen_fgFloatSlotRegs = Core.C_List_Nil; f_FGen_fgAllowDirty = false; f_FGen_fgThreaded = (st1).f_FGen_fgThreaded; f_FGen_fgReads = (v_binderRefsOf body); f_FGen_fgObsSites = (st1).f_FGen_fgObsSites; f_FGen_fgOwnerIdx = (st1).f_FGen_fgOwnerIdx } in ((v_nbind ((((v_bindCaptures stBody) (st).f_FGen_fgSlotCls) caps) 0)) (fun (cp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind (((v_bindArgsGo rbs) 1) (B_dData_dTuple_dOps.v_secondOf cp))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind (((v_genExpr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) body)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let stF = (B_dData_dTuple_dOps.v_secondOf q) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (stF).f_FGen_fgNextSlot) in (let lamBody = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf cp)) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q))) in (let lamPromo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (stF).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (stF).f_FGen_fgReenter) (stF).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole lamBody))) in (let lamInstrs = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dSelect.v_cleanup (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)))) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) in (let lamFunc = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = lamName; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (lamPromo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) lamInstrs))) lamInstrs)); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (st).f_FGen_fgModule } in (let lams = ((B_dData_dList.v_append (st1).f_FGen_fgLams) ((B_dData_dList.v_append (stF).f_FGen_fgLams) (Core.C_List__x58__x58_ (lamFunc, Core.C_List_Nil)))) in (if (ncap = 0) then (let staticLabel = ((v_nativeStaticClosureLabel lamName) arity) in (let st2 = { st1 with f_FGen_fgLams = lams; f_FGen_fgStatics = ((B_dData_dList.v_append (st1).f_FGen_fgStatics) ((B_dData_dList.v_append (stF).f_FGen_fgStatics) (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel = staticLabel; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncCode = lamName; Vuna_dTarget_dNative_dModel.f_NativeClosure_ncArity = arity }, Core.C_List_Nil)))) } in (let st3 = { st2 with f_FGen_fgNextLabel = (if ((st2).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st2).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, staticLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st3 }))))) else (let stAlloc = { st1 with f_FGen_fgNextLabel = (if ((st1).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st1).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (match ((v_genAlloc stAlloc) (2 + ncap)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1299; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1300; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1301 } -> (let bodyIns = ((B_dData_dList.v_append dtb__1299) ((B_dData_dList.v_append ((v_storeCloCode dtb__1300) lamName)) ((B_dData_dList.v_append ((v_storeCloArity dtb__1300) arity)) ((B_dData_dList.v_append (((v_storeCapsAt dtb__1300) 0) caps)) (v_getLocal dtb__1300))))) in (let st3 = { dtb__1301 with f_FGen_fgLams = lams; f_FGen_fgStatics = ((B_dData_dList.v_append (dtb__1301).f_FGen_fgStatics) (stF).f_FGen_fgStatics) } in (let st4 = { st3 with f_FGen_fgNextLabel = (if ((st3).f_FGen_fgNextLabel > (stF).f_FGen_fgNextLabel) then (st3).f_FGen_fgNextLabel else (stF).f_FGen_fgNextLabel) } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = bodyIns; B_dData_dTuple.f_Tuple2_t2_u1 = st4 })))))
  | _ -> failwith "DT: impossible branch"
))))))))))))))))))))))))))))
# 3224 "Vuna/Target/Native/Module.vuna"
and v_genCtor = (fun (fuel : int) (st : t_FGen) (family : string) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if (if (family = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (let nd_uscrut5 = args in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__1302, dtb__1303) -> (match dtb__1303 with
  | Core.C_List_Nil -> (((v_genExpr (fuel - 1)) st) dtb__1302)
  | _ -> (v_internal "Eff thunk must have exactly one argument")
)
  | _ -> (v_internal "Eff thunk must have exactly one argument")
)) else (if (((v_zeroFieldTagZero st) family) ctor) then (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dRuntime.v_zeroCtorLabel)), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1304) -> (match dtb__1304 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1305, dtb__1306, dtb__1307, dtb__1308) -> (((((v_genRecord fuel) st) family) dtb__1307) args)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1309, dtb__1310, dtb__1311) -> (((((v_genCtorGo fuel) st) dtb__1311) ctor) args)
  | _ -> (v_internal (String.concat "" ["constructor `"; ctor; "` has no runtime family: "; family]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown data family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))))
# 3243 "Vuna/Target/Native/Module.vuna"
and v_genCtorGo = (fun (fuel : int) (st : t_FGen) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((Vuna_dIr_dFamilyShape.v_irCtorTagIn ctors) ctor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ ctor))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1312) -> (match ((Vuna_dIr_dFamilyShape.v_irCtorArityIn ctors) ctor) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ ctor))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1313) -> (if ((v_listLengthI args) <> dtb__1313) then (v_internal (String.concat "" ["constructor `"; ctor; "` applied to the wrong number of arguments"])) else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> (((v_genCtorFinish dtb__1313) dtb__1312) p))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3268 "Vuna/Target/Native/Module.vuna"
and v_genRecord = (fun (fuel : int) (st : t_FGen) (family : string) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (if ((v_listLengthI args) <> (v_listLengthI flds)) then (v_internal (String.concat "" ["record `"; family; "` constructed with the wrong number of fields"])) else ((v_nbind (((v_genArgs (fuel - 1)) st) args)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, int Core.t_List, t_FGen) B_dData_dTuple.t_Tuple3) -> ((v_genRecordFinish p) flds))))))
# 3285 "Vuna/Target/Native/Module.vuna"
and v_genProj = (fun (fuel : int) (st : t_FGen) (base : Vuna_dIr_dModel.t_Ir) (family : string) (field : string) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1314) -> (match dtb__1314 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1315, dtb__1316, dtb__1317, dtb__1318) -> (match ((Vuna_dIr_dFamilyShape.v_irRecordPosOf dtb__1317) field) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal (String.concat "" ["unknown record field in native codegen: `"; family; "."; field; "`"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1319) -> ((v_nbind (((v_genExpr (fuel - 1)) st) base)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_genProjFinish p) dtb__1319)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_internal (String.concat "" ["family `"; family; "` is not a record"]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown record family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))
# 3307 "Vuna/Target/Native/Module.vuna"
and v_genRecUpd = (fun (fuel : int) (st : t_FGen) (base : Vuna_dIr_dModel.t_Ir) (family : string) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = ((Vuna_dIr_dFamilyShape.v_irDeclOf family) (st).f_FGen_fgFams) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1320) -> (match dtb__1320 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1321, dtb__1322, dtb__1323, dtb__1324) -> ((v_nbind (((v_genExpr (fuel - 1)) st) base)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (((((v_genRecUpdStart fuel) (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) dtb__1323) fields)))
  | _ -> (v_internal (String.concat "" ["family `"; family; "` is not a record"]))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown record family in native codegen: " ^ family))
  | _ -> failwith "DT: impossible branch"
))))
# 3317 "Vuna/Target/Native/Module.vuna"
and v_genRecUpdStart = (fun (fuel : int) (baseInstrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (st : t_FGen) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let baseP = (v_freshSlot st) in (let baseSlot = (B_dData_dTuple_dOps.v_firstOf baseP) in (match ((v_genAlloc (B_dData_dTuple_dOps.v_secondOf baseP)) (v_listLengthI flds)) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1325; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1326; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1327 } -> ((v_nbind (((((((v_genUpdFields (fuel - 1)) dtb__1327) baseSlot) dtb__1326) 0) flds) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (baseInstrs, (Core.C_List__x58__x58_ ((v_setLocal baseSlot), (Core.C_List__x58__x58_ (dtb__1325, (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), (Core.C_List__x58__x58_ ((v_getLocal dtb__1326), Core.C_List_Nil))))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 3328 "Vuna/Target/Native/Module.vuna"
and v_genUpdFields = (fun (fuel : int) (st : t_FGen) (baseSlot : int) (obj : int) (idx : int) (flds : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut7 = flds in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__1328, dtb__1329) -> (match dtb__1328 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1331 } -> (match ((v_lookupFieldIr dtb__1331) fields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1332) -> ((v_nbind (((v_genExpr (fuel - 1)) st) dtb__1332)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let valP = (v_freshSlot (B_dData_dTuple_dOps.v_secondOf p)) in (let val_ = (B_dData_dTuple_dOps.v_firstOf valP) in ((v_nbind (((((((v_genUpdFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf valP)) baseSlot) obj) (idx + 1)) dtb__1329) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal val_), (Core.C_List__x58__x58_ ((((v_setObjFromSlot obj) (8 * idx)) val_), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let srcP = (v_freshSlot st) in (let src = (B_dData_dTuple_dOps.v_firstOf srcP) in ((v_nbind (((((((v_genUpdFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf srcP)) baseSlot) obj) (idx + 1)) dtb__1329) fields)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ (((v_getObjField baseSlot) (8 * idx)), (Core.C_List__x58__x58_ ((v_setLocal src), (Core.C_List__x58__x58_ ((((v_setObjFromSlot obj) (8 * idx)) src), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
))))
# 3360 "Vuna/Target/Native/Module.vuna"
and v_genCase = (fun (fuel : int) (st : t_FGen) (isTail : bool) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind (((v_genExpr (fuel - 1)) st) scrut)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let scP = ((v_freshSlotCls ((v_clsOfTy st) caseTy)) (B_dData_dTuple_dOps.v_secondOf p)) in (let sc = (B_dData_dTuple_dOps.v_firstOf scP) in ((v_nbind ((((((v_genCaseAlts (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf scP)) isTail) caseTy) sc) alts)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (Core.C_List__x58__x58_ ((v_setLocal sc), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))))
# 3373 "Vuna/Target/Native/Module.vuna"
and v_genCaseAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (caseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_caseFamilyOf caseTy) alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genDefault fuel) st) isTail) sc) alts)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1333) -> (let nd_uscrut8 = ((Vuna_dIr_dFamilyShape.v_irDeclOf dtb__1333) (st).f_FGen_fgFams) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1334) -> (match dtb__1334 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__1335, dtb__1336, dtb__1337, dtb__1338) -> (((((v_genRecordAlts fuel) st) isTail) sc) alts)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__1339, dtb__1340, dtb__1341) -> ((((((v_genVariantAlts fuel) st) isTail) sc) dtb__1341) alts)
  | _ -> (v_internal "case on an unboxed family is not supported yet")
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown data family in native codegen: " ^ dtb__1333))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 3408 "Vuna/Target/Native/Module.vuna"
and v_genDefault = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match (v_findCatchAll alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = v_trapImpossible; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1342) -> (((((v_genArm fuel) st) isTail) sc) dtb__1342)
  | _ -> failwith "DT: impossible branch"
)))
# 3417 "Vuna/Target/Native/Module.vuna"
and v_genArm = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let nd_uscrut5 = (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf alt)) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__1343, dtb__1344) -> (match dtb__1344 with
  | Core.C_List_Nil -> (let slotP = (v_freshSlot st) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in ((v_nbind ((((v_genExprAt (fuel - 1)) ((((v_pushBinderCls dtb__1343) slot) ((v_slotClsAt sc) (st).f_FGen_fgSlotCls)) (B_dData_dTuple_dOps.v_secondOf slotP))) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((v_getLocal sc), (Core.C_List__x58__x58_ ((v_setLocal slot), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), Core.C_List_Nil))))))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))
  | _ -> (v_internal "case arm has more than one runtime binder")
)
  | Core.C_List_Nil -> ((((v_genExprAt (fuel - 1)) st) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))
  | _ -> failwith "DT: impossible branch"
))))
# 3434 "Vuna/Target/Native/Module.vuna"
and v_genVariantAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (let tagP = ((v_freshSlotCls Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) st) in (let tagSlot = (B_dData_dTuple_dOps.v_firstOf tagP) in (let setup = ((B_dData_dList.v_append (v_getLocal sc)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), Core.C_List_Nil))))) (v_storeSlot tagSlot))) in ((v_nbind ((((((((v_genVariantAltsGo fuel) (B_dData_dTuple_dOps.v_secondOf tagP)) isTail) sc) tagSlot) ctors) alts) alts)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append setup) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))))))))
# 3449 "Vuna/Target/Native/Module.vuna"
and v_genVariantAltsGo = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (tagSlot : int) (ctors : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) (all : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match alts with
  | Core.C_List_Nil -> (((((v_genDefault (fuel - 1)) st) isTail) sc) all)
  | Core.C_List__x58__x58_ (dtb__1345, dtb__1346) -> (let nd_uscrut11 = (Vuna_dIr_dModel.v_irAltCtorOf dtb__1345) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1347) -> (match dtb__1347 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1348; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1349 } -> (match ((Vuna_dIr_dFamilyShape.v_irCtorTagIn ctors) dtb__1349) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_internal ("unknown constructor in native codegen: " ^ dtb__1349))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1350) -> (let lNextP = (v_freshLabel st) in (let lNext = (B_dData_dTuple_dOps.v_firstOf lNextP) in (let lEndP = (v_freshLabel (B_dData_dTuple_dOps.v_secondOf lNextP)) in (let lEnd = (B_dData_dTuple_dOps.v_firstOf lEndP) in ((v_nbind (((((v_genVariantArm (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf lEndP)) isTail) sc) dtb__1345)) (fun (a : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((((((v_genVariantAltsGo (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf a)) isTail) sc) tagSlot) ctors) dtb__1346) all)) (fun (r : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_cat (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff tagSlot))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__1350)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", lNext)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf a), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lEnd)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lNext)), Core.C_List_Nil)))), (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf r), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lEnd)), Core.C_List_Nil)), Core.C_List_Nil))))))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf r) }))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_genVariantAltsGo (fuel - 1)) st) isTail) sc) tagSlot) ctors) dtb__1346) all)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 3471 "Vuna/Target/Native/Module.vuna"
and v_genVariantArm = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else ((v_nbind ((((v_bindFields st) sc) 1) (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf alt)))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) isTail) (Vuna_dIr_dModel.v_irAltBodyOf alt))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))))
# 3491 "Vuna/Target/Native/Module.vuna"
and v_genRecordAlts = (fun (fuel : int) (st : t_FGen) (isTail : bool) (sc : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match alts with
  | Core.C_List_Nil -> (((((v_genDefault (fuel - 1)) st) isTail) sc) Core.C_List_Nil)
  | Core.C_List__x58__x58_ (dtb__1351, dtb__1352) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__1351) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_genDefault (fuel - 1)) st) isTail) sc) alts)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1353) -> ((v_nbind ((((v_bindFields st) sc) 0) (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf dtb__1351)))) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> ((v_nbind ((((v_genExprAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf bp)) isTail) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1351))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (st).f_FGen_fgSlots) }))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 3503 "Vuna/Target/Native/Module.vuna"
and v_genNatArm = (fun (mc0 : int) (mc1 : t_FGen) (mc2 : bool) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc4 : string) (mc5 : int) (mc6 : int B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1354) -> (if (mc0 <= 0) then (v_internal "native codegen fuel exhausted") else (let bs = (v_runtimeBinders (Vuna_dIr_dModel.v_irAltBindersOf dtb__1354)) in (let nd_uscrut10 = bs in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__1355, dtb__1356) -> (match dtb__1356 with
  | Core.C_List_Nil -> (if (mc4 = "none") then (v_internal "Nat case arm has a binder but no runtime binding") else (let slotP = (match mc6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1357) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1357; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_freshSlot mc1)
  | _ -> failwith "DT: impossible branch"
) in (let slot = (B_dData_dTuple_dOps.v_firstOf slotP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf slotP) in (let bindInstrs = (if (mc4 = "pred") then ((B_dData_dList.v_append (v_loadSlot mc5)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBin ("sub", (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), Core.C_List_Nil))) else (v_loadSlot mc5)) in ((v_nbind ((((v_genExprAt (mc0 - 1)) ((((v_pushBinderCls dtb__1355) slot) Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) st1)) mc2) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1354))) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append bindInstrs) ((B_dData_dList.v_append (v_storeSlot slot)) (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_restoreBinderScope (B_dData_dTuple_dOps.v_secondOf q)) (mc1).f_FGen_fgSlots) })))))))))
  | _ -> (v_internal "Nat case arm has more than one runtime binder")
)
  | Core.C_List_Nil -> ((((v_genExprAt (mc0 - 1)) mc1) mc2) (Vuna_dIr_dModel.v_irAltBodyOf dtb__1354))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))
# 3564 "Vuna/Target/Native/Module.vuna"
and v_genNatCase = (fun (fuel : int) (st : t_FGen) (isTail : bool) (scrut : Vuna_dIr_dModel.t_Ir) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (match ((v_natScrutSlot st) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1358) -> ((((((((((v_genNatCaseAt (fuel - 1)) st) isTail) Core.C_List_Nil) dtb__1358) ((v_natPredSlot st) scrut)) scrut) zero) succ) catch)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_nbind (((v_genExpr (fuel - 1)) st) scrut)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let slotP = ((v_freshSlotCls Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar) (B_dData_dTuple_dOps.v_secondOf p)) in (let slotSc = (B_dData_dTuple_dOps.v_firstOf slotP) in ((((((((((v_genNatCaseAt (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf slotP)) isTail) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (v_storeSlot slotSc))) slotSc) B_dData_dMaybe.C_Maybe_Nothing) scrut) zero) succ) catch)))))
  | _ -> failwith "DT: impossible branch"
)))
# 3580 "Vuna/Target/Native/Module.vuna"
and v_genNatCaseAt = (fun (fuel : int) (st : t_FGen) (isTail : bool) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (slotSc : int) (reuseSucc : int B_dData_dMaybe.t_Maybe) (scrut : Vuna_dIr_dModel.t_Ir) (zero : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (succ : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (catch : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (v_internal "native codegen fuel exhausted") else (let lzP = (v_freshLabel st) in (let lz = (B_dData_dTuple_dOps.v_firstOf lzP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lzP) in (let lendP = (v_freshLabel st1) in (let lend = (B_dData_dTuple_dOps.v_firstOf lendP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lendP) in (let zeroAlt = (match zero with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1362) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1362))
  | B_dData_dMaybe.C_Maybe_Nothing -> catch
  | _ -> failwith "DT: impossible branch"
) in (let zeroMode = (match zero with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1361) -> "none"
  | B_dData_dMaybe.C_Maybe_Nothing -> "sc"
  | _ -> failwith "DT: impossible branch"
) in (let succAlt = (match succ with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1360) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1360))
  | B_dData_dMaybe.C_Maybe_Nothing -> catch
  | _ -> failwith "DT: impossible branch"
) in (let succMode = (match succ with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1359) -> "pred"
  | B_dData_dMaybe.C_Maybe_Nothing -> "sc"
  | _ -> failwith "DT: impossible branch"
) in (let zeroSt = ((v_withNatZero st2) scrut) in (let succSt = ((v_withNatSucc st2) scrut) in (if (Core.v_not ((v_hasNatBranch zero) catch)) then (v_internal "Nat case has no zero/catch branch") else (if (Core.v_not ((v_hasNatBranch succ) catch)) then (v_internal "Nat case has no succ/catch branch") else ((v_nbind (((((((v_genNatArm (fuel - 1)) zeroSt) isTail) zeroAlt) zeroMode) slotSc) B_dData_dMaybe.C_Maybe_Nothing)) (fun (z : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let succBase = { (B_dData_dTuple_dOps.v_secondOf z) with f_FGen_fgRanges = (succSt).f_FGen_fgRanges } in ((v_nbind (((((((v_genNatArm (fuel - 1)) succBase) isTail) succAlt) succMode) slotSc) reuseSucc)) (fun (s : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append pre) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff slotSc))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", lz)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf s)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lend)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lz)), Core.C_List_Nil))))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf z)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lend)), Core.C_List_Nil))))))) in (let outSt = { (B_dData_dTuple_dOps.v_secondOf s) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = outSt })))))))))))))))))))))))))

# 3631 "Vuna/Target/Native/Module.vuna"
let v_bindArgs = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (st : t_FGen) -> (((v_bindArgsGo bs) 0) st))

# 3683 "Vuna/Target/Native/Module.vuna"
let rec v_resolveAliasIn = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (((v_resolveAliasStep (fuel - 1)) defs) ir)))
# 3686 "Vuna/Target/Native/Module.vuna"
and v_resolveAliasStep = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1363, dtb__1364, dtb__1365, dtb__1366, dtb__1367) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1363, dtb__1364, dtb__1365, dtb__1366, (((v_resolveAliasIn mc0) mc1) dtb__1367)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1368) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1368)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1369, dtb__1370, dtb__1371, dtb__1372, dtb__1373) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_resolveAliasIn mc0) mc1) dtb__1369), dtb__1370, (((v_resolveAltM mc0) mc1) dtb__1371), (((v_resolveAltM mc0) mc1) dtb__1372), (((v_resolveAltM mc0) mc1) dtb__1373)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1374, dtb__1375, dtb__1376, dtb__1377) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1374, dtb__1375, (((v_resolveAliasIn mc0) mc1) dtb__1376), ((B_dData_dList.v_map ((v_resolveAlt mc0) mc1)) dtb__1377)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1378, dtb__1379, dtb__1380) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_resolveAliasIn mc0) mc1) dtb__1378), (((v_resolveAliasIn mc0) mc1) dtb__1379), (((v_resolveAliasIn mc0) mc1) dtb__1380)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1381) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_resolveAliasIn mc0) mc1) dtb__1381)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1382, dtb__1383, dtb__1384) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1382, dtb__1383, (((v_resolveAliasIn mc0) mc1) dtb__1384)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1385, dtb__1386, dtb__1387) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1385, (((v_resolveAliasIn mc0) mc1) dtb__1386), (((v_resolveAliasIn mc0) mc1) dtb__1387)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1388, dtb__1389, dtb__1390) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1388, dtb__1389, (((v_resolveAliasIn mc0) mc1) dtb__1390)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1391, dtb__1392) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1391, ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1392)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1393, dtb__1394, dtb__1395, dtb__1396) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_resolveAliasIn mc0) mc1) dtb__1393), dtb__1394, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_resolveAliasIn mc0) mc1) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__1395), dtb__1396))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1397, dtb__1398, dtb__1399, dtb__1400) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_resolveAliasIn mc0) mc1) dtb__1397), dtb__1398, dtb__1399, dtb__1400))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1401, dtb__1402, dtb__1403, dtb__1404) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1401, dtb__1402, dtb__1403, ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) dtb__1404)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1405, dtb__1406, dtb__1407) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp mc2) in (let head = (((v_resolveAliasIn mc0) mc1) (B_dData_dTuple_dOps.v_firstOf p)) in (let args = ((B_dData_dList.v_map ((v_resolveAliasIn mc0) mc1)) (B_dData_dTuple_dOps.v_secondOf p)) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1408) -> (let nd_uscrut10 = (((Vuna_dIr_dAlias.v_irAliasTargetOf 8) mc1) dtb__1408) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1409) -> (match dtb__1409 with
  | Vuna_dIr_dAlias.C_IrRtAlias_IrAliasRt (dtb__1410) -> (if ((B_dData_dList.v_length args) = (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText dtb__1410))) then (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1410, args)) else ((Vuna_dIr_dSynthetic.v_applyAllIr head) args))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
)
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) args)
))))
  | _ -> mc2
))
# 3734 "Vuna/Target/Native/Module.vuna"
and v_resolveAlt = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_resolveAliasIn (fuel - 1)) defs) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 3738 "Vuna/Target/Native/Module.vuna"
and v_resolveAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1411) -> (B_dData_dMaybe.C_Maybe_Just ((((v_resolveAlt mc0) mc1) dtb__1411)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3679 "Vuna/Target/Native/Module.vuna"
let v_resolveDefAliases = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1412, dtb__1413, dtb__1414, dtb__1415, dtb__1416, dtb__1417, dtb__1418, dtb__1419) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1412, dtb__1413, dtb__1414, dtb__1415, (((v_resolveAliasIn (64 + (4 * (Vuna_dIr_dModel.v_irSize dtb__1416)))) mc0) dtb__1416), dtb__1417, dtb__1418, dtb__1419))
  | _ -> failwith "DT: impossible branch"
))

# 3675 "Vuna/Target/Native/Module.vuna"
let v_resolveAliasDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map (v_resolveDefAliases defs)) defs))

# 3757 "Vuna/Target/Native/Module.vuna"
let rec v_selfTailFuel = (fun (fuel : int) (name : string) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match (Vuna_dIr_dTailMark.v_stripTail ir) with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1420, dtb__1421, dtb__1422) -> (((v_selfTailFuel (fuel - 1)) name) dtb__1422)
  | dtb__1423 -> (let nd_uscrut4 = (Vuna_dIr_dAnalysis.v_flattenApp dtb__1423) in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1424; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1425 } -> (match dtb__1424 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1426) -> (dtb__1426 = name)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
)))

# 3754 "Vuna/Target/Native/Module.vuna"
let v_selfTailOf = (fun (name : string) (ir : Vuna_dIr_dModel.t_Ir) -> (((v_selfTailFuel ((Vuna_dIr_dModel.v_irSize ir) + 1)) name) ir))

# 3769 "Vuna/Target/Native/Module.vuna"
let v_loopRotateOf = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1427, dtb__1428, dtb__1429) -> (if (if ((v_selfTailOf mc0) dtb__1429) then (Core.v_not ((v_selfTailOf mc0) dtb__1428)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_LoopRot_lrCond = dtb__1427; f_LoopRot_lrBody = dtb__1429; f_LoopRot_lrExit = dtb__1428; f_LoopRot_lrBodyIsElse = true })) else (if (if ((v_selfTailOf mc0) dtb__1428) then (Core.v_not ((v_selfTailOf mc0) dtb__1429)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_LoopRot_lrCond = dtb__1427; f_LoopRot_lrBody = dtb__1428; f_LoopRot_lrExit = dtb__1429; f_LoopRot_lrBodyIsElse = false })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 3776 "Vuna/Target/Native/Module.vuna"
let rec v_dropLastSelfJump = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1430, dtb__1431) -> (match dtb__1431 with
  | Core.C_List_Nil -> (match dtb__1430 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1432) -> (if (dtb__1432 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastSelfJump mc0) dtb__1431) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1433) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__1430, dtb__1433))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 3791 "Vuna/Target/Native/Module.vuna"
let v_loopAlignLimit = 16

# 3794 "Vuna/Target/Native/Module.vuna"
let v_alignSmallLoop = (fun (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length body) <= v_loopAlignLimit) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), Core.C_List_Nil)) else Core.C_List_Nil))

# 3797 "Vuna/Target/Native/Module.vuna"
let v_genLoopBody = (fun (fuel : int) (st : t_FGen) (inner : Vuna_dIr_dModel.t_Ir) (name : string) (loopLabel : string) -> (match ((v_loopRotateOf name) inner) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_genExpr fuel) st) inner)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1434) -> (match ((v_condBranch st) (dtb__1434).f_LoopRot_lrCond) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_genExpr fuel) st) inner)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1435) -> (let lbP = (v_freshLabel st) in (let lb = (B_dData_dTuple_dOps.v_firstOf lbP) in (let st1 = (B_dData_dTuple_dOps.v_secondOf lbP) in (let lcP = (v_freshLabel st1) in (let lc = (B_dData_dTuple_dOps.v_firstOf lcP) in (let st2 = (B_dData_dTuple_dOps.v_secondOf lcP) in (let bodySt = (if (dtb__1434).f_LoopRot_lrBodyIsElse then (((v_withElse st2) st) (dtb__1434).f_LoopRot_lrCond) else ((v_withThen st2) (dtb__1434).f_LoopRot_lrCond)) in ((v_nbind ((((v_genExprAt (fuel - 1)) bodySt) true) (dtb__1434).f_LoopRot_lrBody)) (fun (pb : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let bodyInstrs = (match ((v_dropLastSelfJump loopLabel) (B_dData_dTuple_dOps.v_firstOf pb)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1436) -> dtb__1436
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dTuple_dOps.v_firstOf pb)
  | _ -> failwith "DT: impossible branch"
) in (let exitBase = { (B_dData_dTuple_dOps.v_secondOf pb) with f_FGen_fgRanges = (st).f_FGen_fgRanges } in (let exitSt = (if (dtb__1434).f_LoopRot_lrBodyIsElse then ((v_withThen exitBase) (dtb__1434).f_LoopRot_lrCond) else (((v_withElse exitBase) st) (dtb__1434).f_LoopRot_lrCond)) in ((v_nbind ((((v_genExprAt (fuel - 1)) exitSt) true) (dtb__1434).f_LoopRot_lrExit)) (fun (pe : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let body = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (lc)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_alignSmallLoop bodyInstrs)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lb)), Core.C_List_Nil))) ((B_dData_dList.v_append bodyInstrs) ((B_dData_dList.v_append (if (st).f_FGen_fgThreaded then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lc)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "safepoint"))), Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (lc)), Core.C_List_Nil)))) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf dtb__1435)) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((B_dData_dTuple_dOps.v_secondOf dtb__1435), lb)), Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf pe)))))))) in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple2_t2_u0 = body; B_dData_dTuple.f_Tuple2_t2_u1 = { (B_dData_dTuple_dOps.v_secondOf pe) with f_FGen_fgRanges = (st).f_FGen_fgRanges } })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 3832 "Vuna/Target/Native/Module.vuna"
let v_defUsesThread = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1437) -> (((B_dData_dList.v_foldl (fun (a : bool) (p : (Vuna_dIr_dSym.t_IrRtSym, int B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2) -> (if a then true else ((B_dData_dList.v_memName (Vuna_dIr_dSym.v_irRtSymText (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)))) Vuna_dIr_dRuntimeContract.v_irRtThreadNames)))) false) (Vuna_dIr_dRuntimeContract.v_irSymbolsOf dtb__1437))
  | _ -> failwith "DT: impossible branch"
))

# 3839 "Vuna/Target/Native/Module.vuna"
let v_defsUseThread = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl (fun (a : bool) (d : Vuna_dIr_dModel.t_IrDef) -> (if a then true else (v_defUsesThread d)))) false) defs))

# 3842 "Vuna/Target/Native/Module.vuna"
let rec v_idxOfName = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1438, dtb__1439) -> (if (mc0 = dtb__1438) then 0 else (1 + ((v_idxOfName mc0) dtb__1439)))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3848 "Vuna/Target/Native/Module.vuna"
let v_genDefFunc = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc6 : int) (mc7 : bool) (mc8 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc9 : bool) (mc10 : Vuna_dIr_dModel.t_IrDef) -> (match mc10 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1440, dtb__1441, dtb__1442, dtb__1443, dtb__1444, dtb__1445, dtb__1446, dtb__1447) -> (let ownerIdx = ((v_idxOfName dtb__1440) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) mc0)) in (let room = (Vuna_dTarget_dNative_dAbi.v_nativeTailRoomBytes ((Vuna_dTarget_dNative_dAbi.v_nativeStackArgCount dtb__1441) Vuna_dTarget_dNative_dAbi.v_nativeMaxArgs)) in (let modPath = (v_modulePathOf dtb__1440) in (let pool = ((v_modulePoolOf (v_moduleKeyOf dtb__1440)) mc1) in (let fpool = ((v_modulePoolOf (v_moduleKeyOf dtb__1440)) mc2) in (let st0 = { f_FGen_fgDefs = mc0; f_FGen_fgPool = pool; f_FGen_fgFloats = fpool; f_FGen_fgSlots = Core.C_List_Nil; f_FGen_fgSlotCls = Core.C_List_Nil; f_FGen_fgFams = mc5; f_FGen_fgNextSlot = 0; f_FGen_fgNextLabel = mc6; f_FGen_fgLams = Core.C_List_Nil; f_FGen_fgTailRoom = room; f_FGen_fgModule = modPath; f_FGen_fgOwner = dtb__1440; f_FGen_fgSelfLabel = ""; f_FGen_fgSelfLoop = ""; f_FGen_fgSelfParams = Core.C_List_Nil; f_FGen_fgSelfBinds = Core.C_List_Nil; f_FGen_fgRanges = mc8; f_FGen_fgStatics = Core.C_List_Nil; f_FGen_fgKnown = Core.C_List_Nil; f_FGen_fgReenter = ((v_memStr dtb__1440) mc3); f_FGen_fgDirtySlots = Core.C_List_Nil; f_FGen_fgFloatBinds = Core.C_List_Nil; f_FGen_fgFloatRegs = Core.C_List_Nil; f_FGen_fgFloatSlotRegs = Core.C_List_Nil; f_FGen_fgAllowDirty = false; f_FGen_fgThreaded = mc7; f_FGen_fgReads = (v_binderRefsOf dtb__1444); f_FGen_fgObsSites = mc9; f_FGen_fgOwnerIdx = ownerIdx } in (if (dtb__1441 = 0) then ((v_nbind (((v_genExpr (v_nativeFuelOfBody dtb__1444)) st0) dtb__1444)) (fun (p : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (st1).f_FGen_fgNextSlot) in (let promo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (st1).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (st1).f_FGen_fgReenter) (st1).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole (B_dData_dTuple_dOps.v_firstOf p)))) in (let raw = (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dRegs.v_foldSlotRoundTrips (Vuna_dTarget_dNative_dRegs.v_hoistLoopConsts (Vuna_dTarget_dNative_dSelect.v_cleanup (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody))))) in (let instrs = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup ((B_dData_dList.v_append raw) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)))) in (let frameless = (if (if ((st1).f_FGen_fgNextSlot = 0) then ((v_listLengthI (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved) = 0) else false) then (Core.v_not (v_hasCallInstr (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)) else false) in (let cleanBody = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup raw)) in (let holes = (if (if ((v_memStr dtb__1440) mc4) then ((Vuna_dTarget_dNative_dLive.v_frameReused (st1).f_FGen_fgReenter) instrs) else false) then ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs) else Core.C_List_Nil) in (let ownerSet = (if mc9 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (ownerIdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocOwnerLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) else Core.C_List_Nil) in (let mainBody = (if frameless then ((B_dData_dList.v_append ownerSet) (if (v_lastIsTerminal cleanBody) then cleanBody else ((B_dData_dList.v_append cleanBody) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil))))) else ((B_dData_dList.v_append ownerSet) ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) holes)) instrs)))) in (let mainF = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1440); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = (if frameless then 0 else frame); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = mainBody; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (st1).f_FGen_fgLams) (Core.C_List__x58__x58_ (mainF, Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u1 = (st1).f_FGen_fgNextLabel; B_dData_dTuple.f_Tuple3_t3_u2 = (st1).f_FGen_fgStatics }))))))))))))))) else (match dtb__1444 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1448, dtb__1449, dtb__1450) -> (let rbs = (v_runtimeBinders dtb__1448) in (let stB0 = { st0 with f_FGen_fgFloatBinds = ((B_dData_dList.v_concatMap (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((v_isFloatParamBinder st0) b) then (Core.C_List__x58__x58_ ((v_binderIdOf b), Core.C_List_Nil)) else Core.C_List_Nil))) rbs); f_FGen_fgFloatRegs = ((v_floatParamRegs st0) rbs) } in (if ((B_dData_dList.v_length rbs) <> dtb__1441) then (v_internal ("function body lambda arity mismatch: " ^ dtb__1440)) else ((v_nbind ((v_bindArgs rbs) stB0)) (fun (bp : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let stB = (B_dData_dTuple_dOps.v_secondOf bp) in (let loopP = (v_freshLabel stB) in (let loopLabel = (B_dData_dTuple_dOps.v_firstOf loopP) in (let stLoop = { (B_dData_dTuple_dOps.v_secondOf loopP) with f_FGen_fgSelfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1440); f_FGen_fgSelfLoop = loopLabel; f_FGen_fgSelfParams = ((v_slotsOfBinders rbs) (stB).f_FGen_fgSlots); f_FGen_fgSelfBinds = rbs; f_FGen_fgDirtySlots = ((v_slotsOfBinders ((B_dData_dList.v_filter (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((v_memInt (v_binderIdOf b)) (((Vuna_dTarget_dNative_dDirty.v_dirtyParamIds dtb__1440) rbs) dtb__1450)) then (Core.v_not ((v_isFloatBindBinder stB) b)) else false))) rbs)) (stB).f_FGen_fgSlots) } in ((v_nbind (((((v_genLoopBody (v_nativeFuelOfBody dtb__1450)) stLoop) dtb__1450) dtb__1440) loopLabel)) (fun (q : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_FGen) B_dData_dTuple.t_Tuple2) -> (let st1 = (B_dData_dTuple_dOps.v_secondOf q) in (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes (st1).f_FGen_fgNextSlot) in (let body0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf bp)) ((B_dData_dList.v_append (v_alignSmallLoop (B_dData_dTuple_dOps.v_firstOf q))) ((B_dData_dList.v_append (if mc7 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (loopLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "safepoint"))), Core.C_List_Nil)))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (loopLabel)), Core.C_List_Nil)))) (B_dData_dTuple_dOps.v_firstOf q)))) in (let bodySpill = ((v_spillReloadFloatRegs (st1).f_FGen_fgFloatSlotRegs) body0) in (let promo = ((Vuna_dTarget_dNative_dRegs.v_promoteLoops (st1).f_FGen_fgSlotCls) (((Vuna_dTarget_dNative_dLive.v_clearDeadSlots (st1).f_FGen_fgReenter) (st1).f_FGen_fgSlotCls) (Vuna_dTarget_dNative_dSelect.v_peephole bodySpill))) in (let instrs = (Vuna_dTarget_dNative_dRegs.v_optimizeDispatch (Vuna_dTarget_dNative_dSelect.v_cleanup ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_cacheSlotLoads (Vuna_dTarget_dNative_dRegs.v_retargetSetccPass (Vuna_dTarget_dNative_dRegs.v_foldSlotRoundTrips (Vuna_dTarget_dNative_dRegs.v_hoistLoopConsts (Vuna_dTarget_dNative_dSelect.v_cleanup (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpBody)))))) (Vuna_dTarget_dNative_dRegs.v_epilogueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)))) in (let holes = (if (if ((v_memStr dtb__1440) mc4) then ((Vuna_dTarget_dNative_dLive.v_frameReused (st1).f_FGen_fgReenter) instrs) else false) then ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs) else Core.C_List_Nil) in (let ownerSet = (if mc9 then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (ownerIdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocOwnerLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))) else Core.C_List_Nil) in (let mainF = { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1440); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ownerSet) ((B_dData_dList.v_append (Vuna_dTarget_dNative_dRegs.v_prologueOf (promo).Vuna_dTarget_dNative_dRegs.f_RegPlan_rpSaved)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) holes)) instrs))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = modPath } in (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append (st1).f_FGen_fgLams) (Core.C_List__x58__x58_ (mainF, Core.C_List_Nil))); B_dData_dTuple.f_Tuple3_t3_u1 = (st1).f_FGen_fgNextLabel; B_dData_dTuple.f_Tuple3_t3_u2 = (st1).f_FGen_fgStatics }))))))))))))))))))))))
  | _ -> (v_internal ("function body is not a lambda: " ^ dtb__1440))
))))))))
  | _ -> failwith "DT: impossible branch"
))

# 3945 "Vuna/Target/Native/Module.vuna"
let rec v_labelCountOf = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1451, dtb__1452) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1451) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__1451) else ((v_labelCountOf mc0) dtb__1452))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 3949 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_putLabelCount = (fun (mc0 : string) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1453, dtb__1454) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__1453) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__1454)) else (Core.C_List__x58__x58_ (dtb__1453, (((v_putLabelCount mc0) mc1) dtb__1454))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 3954 "Vuna/Target/Native/Module.vuna"
let rec v_genDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc6 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc7 : bool) (mc8 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc9 : bool) (mc10 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc11 : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List Core.t_List) (mc12 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc10 with
  | Core.C_List__x58__x58_ (dtb__1455, dtb__1456) -> (let key = (v_moduleKeyOf (Vuna_dIr_dModel.v_irDefName dtb__1455)) in (let start = ((v_labelCountOf key) mc6) in (let defFacts = (match mc8 with
  | Core.C_List__x58__x58_ (dtb__1462, dtb__1463) -> dtb__1462
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in ((v_nbind (((((((((((v_genDefFunc mc0) mc1) mc2) mc3) mc4) mc5) start) mc7) defFacts) mc9) dtb__1455)) (fun (p : (Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List, int, Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1457; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1458; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1459 } -> (let restFacts = (match mc8 with
  | Core.C_List__x58__x58_ (dtb__1460, dtb__1461) -> dtb__1461
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((((((((((((v_genDefs mc0) mc1) mc2) mc3) mc4) mc5) (((v_putLabelCount key) dtb__1458) mc6)) mc7) restFacts) mc9) dtb__1456) (Core.C_List__x58__x58_ (dtb__1457, mc11))) ((B_dData_dList.v_append dtb__1459) mc12)))
  | _ -> failwith "DT: impossible branch"
))))))
  | Core.C_List_Nil -> (C_NRes_NOk ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_concatMap (fun (x : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (Obj.magic x))) (B_dData_dList.v_reverse mc11)); B_dData_dTuple.f_Tuple3_t3_u1 = 0; B_dData_dTuple.f_Tuple3_t3_u2 = mc12 }))
  | _ -> failwith "DT: impossible branch"
))

# 3979 "Vuna/Target/Native/Module.vuna"
let v_pureRtLabels = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "add"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sub"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "mul"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "div"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_and"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_or"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_xor"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_not"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_shl"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "bit_shr"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "eq_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "neq_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "lt_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "le_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gt_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "ge_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_add"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_sub"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_mul"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_div"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "nat_from_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_length"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_at"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_hash"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_eq"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_neq"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_lt"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_le"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_gt"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_ge"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_level"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_counter"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_mark"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_span_begin"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_span_end"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_sample_start"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_sample_stop"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_on"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "log_emit"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "effect_id"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_int"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_bool"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "assert"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "prim_fail"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "todo"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_msg"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_assert"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_todo"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_divzero"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_array_oob"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_impossible"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_oom"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "trap_mem_limit"), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4038 "Vuna/Target/Native/Module.vuna"
let v_rtMayAllocate = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) -> (match (Vuna_dTarget_dNative_dRuntime.v_nativeRtTarget sym) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1464) -> (Core.v_not ((v_memStr dtb__1464) v_pureRtLabels))
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 4064 "Vuna/Target/Native/Module.vuna"
let v_appMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1465) -> (v_rtMayAllocate dtb__1465)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1466) -> false
  | _ -> true
))

# 4045 "Vuna/Target/Native/Module.vuna"
let rec v_irMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1467) -> (v_irMayAllocate dtb__1467)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1468, dtb__1469, dtb__1470) -> (v_irMayAllocate dtb__1470)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1471, dtb__1472, dtb__1473, dtb__1474) -> (v_irMayAllocate dtb__1471)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1475, dtb__1476, dtb__1477, dtb__1478, dtb__1479) -> (if (if (if (v_irMayAllocate dtb__1475) then true else (v_mayAllocateAltM dtb__1477)) then true else (v_mayAllocateAltM dtb__1478)) then true else (v_mayAllocateAltM dtb__1479))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1480, dtb__1481, dtb__1482, dtb__1483) -> (if (v_irMayAllocate dtb__1482) then true else (v_anyMayAllocateAlts dtb__1483))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1484, dtb__1485, dtb__1486) -> (if (if (v_irMayAllocate dtb__1484) then true else (v_irMayAllocate dtb__1485)) then true else (v_irMayAllocate dtb__1486))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1487, dtb__1488, dtb__1489) -> (if (v_irMayAllocate dtb__1488) then true else (v_irMayAllocate dtb__1489))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1490, dtb__1491, dtb__1492) -> (if (v_appMayAllocate dtb__1491) then true else (v_irMayAllocate dtb__1492))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1493, dtb__1494) -> (if (v_rtMayAllocate dtb__1493) then true else (v_anyMayAllocate dtb__1494))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1495) -> (v_rtMayAllocate dtb__1495)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1496, dtb__1497, dtb__1498) -> true
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1499, dtb__1500, dtb__1501, dtb__1502, dtb__1503) -> true
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1504) -> true
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1505, dtb__1506, dtb__1507, dtb__1508) -> true
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1509, dtb__1510, dtb__1511, dtb__1512) -> true
  | _ -> false
))
# 4069 "Vuna/Target/Native/Module.vuna"
and v_anyMayAllocate = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1513, dtb__1514) -> (if (v_irMayAllocate dtb__1513) then true else (v_anyMayAllocate dtb__1514))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 4073 "Vuna/Target/Native/Module.vuna"
and v_anyMayAllocateAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1515, dtb__1516) -> (if (v_irMayAllocate (dtb__1515).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyMayAllocateAlts dtb__1516))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 4077 "Vuna/Target/Native/Module.vuna"
and v_mayAllocateAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1517) -> (v_irMayAllocate (dtb__1517).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 4081 "Vuna/Target/Native/Module.vuna"
let v_defMayAllocateDirectly = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irDefBody d) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1518) -> (match dtb__1518 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1519, dtb__1520, dtb__1521) -> (v_irMayAllocate dtb__1521)
  | _ -> (v_irMayAllocate dtb__1518)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))

# 4090 "Vuna/Target/Native/Module.vuna"
let v_allocatingDefNames = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> true)) 0) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) ((B_dData_dList.v_filter v_defMayAllocateDirectly) defs))) defs)))

# 4098 "Vuna/Target/Native/Module.vuna"
let v_recursiveDefNames = (fun (unit : Vuna_dIr_dModel.t_IrUnit) -> ((B_dData_dList.v_concatMap (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (if (Vuna_dIr_dModel.v_irGroupIsRec g) then ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) (Vuna_dIr_dModel.v_irGroupDefs g)) else Core.C_List_Nil))) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitGroups))

# 4103 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dedupeFuncs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1522, dtb__1523) -> (if ((v_hasFuncLabel (v_nativeFuncLabelOf dtb__1522)) dtb__1523) then (v_dedupeFuncs dtb__1523) else (Core.C_List__x58__x58_ (dtb__1522, (v_dedupeFuncs dtb__1523))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4108 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_dedupeClosures = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_NativeClosure Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1524, dtb__1525) -> (if ((v_hasNativeClosure (dtb__1524).Vuna_dTarget_dNative_dModel.f_NativeClosure_ncLabel) dtb__1525) then (v_dedupeClosures dtb__1525) else (Core.C_List__x58__x58_ (dtb__1524, (v_dedupeClosures dtb__1525))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4141 "Vuna/Target/Native/Module.vuna"
let v_operandLabelRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__1526) -> (Core.C_List__x58__x58_ (dtb__1526, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 4146 "Vuna/Target/Native/Module.vuna"
let v_instrLabelRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_INop -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__1527) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__1528) -> (v_operandLabelRefs dtb__1528)
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__1529) -> (Core.C_List__x58__x58_ (dtb__1529, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__1530) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IPush (dtb__1531) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromReg (dtb__1532, dtb__1533) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__1534, dtb__1535) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMov (dtb__1536, dtb__1537) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmMaskBin (dtb__1538, dtb__1539, dtb__1540) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMask (dtb__1541, dtb__1542, dtb__1543) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmpMaskMem (dtb__1544, dtb__1545, dtb__1546) -> (v_operandLabelRefs dtb__1546)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmCmp (dtb__1547, dtb__1548) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmUnop (dtb__1549, dtb__1550) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBin (dtb__1551, dtb__1552, dtb__1553) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__1554, dtb__1555) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmFromInt (dtb__1556, dtb__1557) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__1558, dtb__1559) -> (v_operandLabelRefs dtb__1558)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmBinMem (dtb__1560, dtb__1561, dtb__1562) -> (v_operandLabelRefs dtb__1562)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__1563, dtb__1564) -> (v_operandLabelRefs dtb__1564)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1565) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1566) -> (Core.C_List__x58__x58_ (dtb__1566, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__1567, dtb__1568) -> (Core.C_List__x58__x58_ (dtb__1568, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1569) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__1570) -> (Core.C_List__x58__x58_ (dtb__1570, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__1571) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__1572) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__1573) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__1574) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__1575) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__1576, dtb__1577) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__1578, dtb__1579) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__1580, dtb__1581, dtb__1582) -> (v_operandLabelRefs dtb__1582)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__1583, dtb__1584) -> ((B_dData_dList.v_append (v_operandLabelRefs dtb__1583)) (v_operandLabelRefs dtb__1584))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__1585, dtb__1586, dtb__1587) -> (v_operandLabelRefs dtb__1587)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__1588, dtb__1589) -> (v_operandLabelRefs dtb__1589)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__1590) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__1591, dtb__1592, dtb__1593, dtb__1594) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__1595, dtb__1596, dtb__1597) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__1598, dtb__1599) -> (Core.C_List__x58__x58_ (dtb__1599, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__1600, dtb__1601) -> (v_operandLabelRefs dtb__1601)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__1602, dtb__1603) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__1604, dtb__1605) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__1606) -> (v_operandLabelRefs dtb__1606)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__1607) -> (v_operandLabelRefs dtb__1607)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__1608) -> (v_operandLabelRefs dtb__1608)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__1609, dtb__1610) -> (v_operandLabelRefs dtb__1609)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__1611, dtb__1612) -> (v_operandLabelRefs dtb__1611)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__1613, dtb__1614) -> (v_operandLabelRefs dtb__1613)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__1615, dtb__1616) -> (v_operandLabelRefs dtb__1615)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__1617, dtb__1618) -> (v_operandLabelRefs dtb__1617)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__1619, dtb__1620) -> (v_operandLabelRefs dtb__1619)
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__1621, dtb__1622) -> (v_operandLabelRefs dtb__1621)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__1623, dtb__1624) -> (v_operandLabelRefs dtb__1623)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__1625, dtb__1626) -> (v_operandLabelRefs dtb__1626)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__1627, dtb__1628) -> (v_operandLabelRefs dtb__1627)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__1629, dtb__1630) -> (v_operandLabelRefs dtb__1629)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__1631, dtb__1632) -> ((B_dData_dList.v_append (v_operandLabelRefs dtb__1631)) (v_operandLabelRefs dtb__1632))
  | _ -> failwith "DT: impossible branch"
))

# 4213 "Vuna/Target/Native/Module.vuna"
let v_instrCallRefs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__1633) -> (Core.C_List__x58__x58_ (dtb__1633, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 4218 "Vuna/Target/Native/Module.vuna"
let v_instrIndirect = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__1634) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__1635) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__1636) -> true
  | _ -> false
))

# 4224 "Vuna/Target/Native/Module.vuna"
let v_funcLabelRefs = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_concatMap v_instrLabelRefs) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4227 "Vuna/Target/Native/Module.vuna"
let v_funcCallRefs = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_concatMap v_instrCallRefs) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4230 "Vuna/Target/Native/Module.vuna"
let v_funcHasIndirect = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrIndirect i)))) false) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4236 "Vuna/Target/Native/Module.vuna"
let v_instrScratchAccess = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__1637, dtb__1638) -> (dtb__1637 = Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__1639, dtb__1640) -> (dtb__1640 = Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)
  | _ -> false
))

# 4241 "Vuna/Target/Native/Module.vuna"
let v_funcScratchAccess = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrScratchAccess i)))) false) (f).Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody))

# 4244 "Vuna/Target/Native/Module.vuna"
let v_funcsScratchAccess = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_funcScratchAccess f)))) false) funcs))

# 4247 "Vuna/Target/Native/Module.vuna"
let v_funcsWithLabelIn = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (known : string Core.t_List) -> ((B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_memName (v_nativeFuncLabelOf f)) known))) funcs))

# 4251 "Vuna/Target/Native/Module.vuna"
let v_labelTblOf = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativeFuncLabelOf f); B_dData_dTuple.f_Tuple2_t2_u1 = f })) funcs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 4264 "Vuna/Target/Native/Module.vuna"
let v_refEdgeCount = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (acc + (B_dData_dList.v_length (v_funcLabelRefs f))))) 0) funcs))

# 4267 "Vuna/Target/Native/Module.vuna"
let rec v_closeLabels = (fun (fuel : int) (tbl : (string, Vuna_dTarget_dNative_dModel.t_NativeFunc) B_dContainer_dHashMap.t_HashMap) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : string Core.t_List) (work : string Core.t_List) -> (if (fuel <= 0) then acc else (match work with
  | Core.C_List_Nil -> acc
  | Core.C_List__x58__x58_ (dtb__1641, dtb__1642) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1641) seen) then (((((v_closeLabels (fuel - 1)) tbl) seen) acc) dtb__1642) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1641) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_closeLabels (fuel - 1)) tbl) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1641) true) seen)) (Core.C_List__x58__x58_ (dtb__1641, acc))) dtb__1642)
  | B_dData_dMaybe.C_Maybe_Just (dtb__1643) -> (((((v_closeLabels (fuel - 1)) tbl) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1641) true) seen)) (Core.C_List__x58__x58_ (dtb__1641, acc))) ((B_dData_dList.v_append (v_funcLabelRefs dtb__1643)) dtb__1642))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))

# 4257 "Vuna/Target/Native/Module.vuna"
let v_reachFuncLabels = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (seeds : string Core.t_List) -> (let tbl = (v_labelTblOf funcs) in (let budget = ((bi_natAdd 8 (B_dData_dList.v_length seeds)) + (v_refEdgeCount funcs)) in (B_dData_dList.v_reverse (((((v_closeLabels budget) tbl) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) seeds)))))

# 4305 "Vuna/Target/Native/Module.vuna"
let rec v_insertGroupMembers = (fun (mc0 : string Core.t_List) (mc1 : int) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1644, dtb__1645) -> (((v_insertGroupMembers dtb__1645) mc1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1644) mc1) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4301 "Vuna/Target/Native/Module.vuna"
let rec v_groupIndexTbl = (fun (mc0 : string Core.t_List Core.t_List) (mc1 : int) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1646, dtb__1647) -> (((v_groupIndexTbl dtb__1647) (mc1 + 1)) (((v_insertGroupMembers dtb__1646) mc1) mc2))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 4324 "Vuna/Target/Native/Module.vuna"
let rec v_memGroup = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1648, dtb__1649) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__1648) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1650) -> (if (dtb__1650 = mc0) then true else (((v_memGroup mc0) dtb__1649) mc2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_memGroup mc0) dtb__1649) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 4318 "Vuna/Target/Native/Module.vuna"
let v_callEdgeInGroup = (fun (from : string) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (targets : string Core.t_List) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) from) grpTbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1651) -> (((v_memGroup dtb__1651) targets) grpTbl)
  | _ -> failwith "DT: impossible branch"
))

# 4313 "Vuna/Target/Native/Module.vuna"
let v_liveCallCycle = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (liveSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_nativeFuncLabelOf f)) liveSet) then (((v_callEdgeInGroup (v_nativeFuncLabelOf f)) grpTbl) (v_funcCallRefs f)) else false))

# 4309 "Vuna/Target/Native/Module.vuna"
let v_callCycleIn = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (grpTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (liveSet : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (((v_liveCallCycle f) grpTbl) liveSet)))) false) funcs))

# 4285 "Vuna/Target/Native/Module.vuna"
let v_hasCallCycle = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (labels : string Core.t_List) -> (let names = ((B_dData_dList.v_map v_nativeFuncLabelOf) funcs) in (let groups = (match ((Vuna_dIr_dAnalysis.v_groupNames ((B_dData_dList.v_map (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativeFuncLabelOf f); B_dData_dTuple.f_Tuple2_t2_u1 = (v_funcLabelRefs f) })) funcs)) names) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__1652) -> (Obj.magic Core.C_List_Nil)
  | Base_dDiagnostic.C_Check_OkC (dtb__1653) -> dtb__1653
  | _ -> failwith "DT: impossible branch"
) in (match groups with
  | Core.C_List_Nil -> false
  | _ -> (let grpTbl = (((v_groupIndexTbl groups) 0) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let liveSet = (B_dContainer_dHashMap.v_ofNames labels) in (((v_callCycleIn funcs) grpTbl) liveSet)))
))))

# 4332 "Vuna/Target/Native/Module.vuna"
let v_touchesHeapPtr = (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_heap_ptr", (Core.C_List__x58__x58_ ("rt_arena_end", Core.C_List_Nil))))) (v_funcLabelRefs f)))

# 4335 "Vuna/Target/Native/Module.vuna"
let v_anyFuncIndirect = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_funcHasIndirect f)))) false) funcs))

# 4342 "Vuna/Target/Native/Module.vuna"
let v_initNeeds = (fun (funcs : Vuna_dTarget_dNative_dModel.t_NativeFunc Core.t_List) (live : string Core.t_List) -> (let liveFuncs = ((v_funcsWithLabelIn funcs) live) in { f_InitNeeds_inHeap = (if ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_alloc", (Core.C_List__x58__x58_ ("rt_alloc_leaf", Core.C_List_Nil))))) live) then true else (((B_dData_dList.v_foldl (fun (acc : bool) (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> (if acc then true else (v_touchesHeapPtr f)))) false) liveFuncs)); f_InitNeeds_inStack = (if ((v_hasCallCycle funcs) live) then true else (v_anyFuncIndirect liveFuncs)); f_InitNeeds_inCpus = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_spawn_exec", (Core.C_List__x58__x58_ ("rt_cmd_run_sh", (Core.C_List__x58__x58_ ("rt_wait_pid", (Core.C_List__x58__x58_ ("rt_child_push", (Core.C_List__x58__x58_ ("rt_child_drop", (Core.C_List__x58__x58_ ("rt_env_filter", Core.C_List_Nil))))))))))))) live); f_InitNeeds_inThreads = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_thread_spawn", (Core.C_List__x58__x58_ ("rt_thread_join", (Core.C_List__x58__x58_ ("rt_mutex_lock", (Core.C_List__x58__x58_ ("rt_condvar_wait", Core.C_List_Nil))))))))) live); f_InitNeeds_inScratch = (v_funcsScratchAccess liveFuncs); f_InitNeeds_inClock = ((B_dData_dList.v_anyMem (Core.C_List__x58__x58_ ("rt_now_us", Core.C_List_Nil))) live) }))

# 4357 "Vuna/Target/Native/Module.vuna"
let v_entryShowKind = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1654) -> (match dtb__1654 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1655) -> (match dtb__1655 with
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

# 4365 "Vuna/Target/Native/Module.vuna"
let v_startFunc = (fun (printResult : bool) (kind : string) (mainName : string) (runMainM : string B_dData_dMaybe.t_Maybe) (handlers : string Core.t_List) (cafs : string Core.t_List) (needs : t_InitNeeds) (obsSites : bool) (siteCount : int) -> (let captureArgs = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsp, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argcLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rsp, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argvLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_envpLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), Core.C_List_Nil)))))))))))))))) in (let initHeap = (if (Core.v_not (needs).f_InitNeeds_inHeap) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeHeapSegLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeHeapLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 24)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dAbi.v_nativeHeapCardsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 32)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeSegsLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeCurSegLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_nativeHeapBytes)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeArenaEndLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeHeapPtrLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "seg_index_init"))), Core.C_List_Nil))))))))))))))))))))))))))))))))) in (let initStackInstrs = (if (Core.v_not (needs).f_InitNeeds_inStack) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 16))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_stack"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lstart_keep_stack")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lstart_keep_stack")), Core.C_List_Nil))))))))))))) in (let initMemGc = (if (Core.v_not (needs).f_InitNeeds_inHeap) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_mem"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_gc"))), Core.C_List_Nil))))) in (let initCpusInstrs = (if (Core.v_not (needs).f_InitNeeds_inCpus) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_cpus"))), Core.C_List_Nil))) in (let initVdsoInstrs = (if (needs).f_InitNeeds_inClock then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_vdso"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let initLimits = ((B_dData_dList.v_append initVdsoInstrs) ((B_dData_dList.v_append initStackInstrs) ((B_dData_dList.v_append initMemGc) ((B_dData_dList.v_append initCpusInstrs) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_timeout"))), Core.C_List_Nil)))))) in (let runPart = (match runMainM with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1656) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel dtb__1656))), Core.C_List_Nil))))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (let markHost = (fun (mc0 : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel mc0))), Core.C_List_Nil))))) in (let handlerPart = ((B_dData_dList.v_concatMap markHost) handlers) in (let cafInit = ((B_dData_dList.v_concatMap (fun (n : string) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel n))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip ((Vuna_dTarget_dNative_dAbi.v_nativeCafCellLabel n))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))) cafs) in (let tcbInit = (if (needs).f_InitNeeds_inScratch then "init_tcb_scratch" else "init_tcb") in (let selftest = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "fiber_selftest"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let gcProbeStartInstrs = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_probe_start"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let gcProbeEndInstrs = (if (needs).f_InitNeeds_inHeap then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_probe_end"))), Core.C_List_Nil)) else Core.C_List_Nil) in (let allocSitesSetup = (if obsSites then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_allocCountsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocSitePtrLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_allocOwnerLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), Core.C_List_Nil)))))))) else Core.C_List_Nil) in (let dumpSites = (if (if obsSites then (siteCount > 0) else false) then ((B_dData_dList.v_concatMap (fun (i : int) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_allocCountsLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (8 * i))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel (v_allocNameLabel i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "gc_diag_count"))), Core.C_List_Nil)))))))))) ((B_dData_dList.v_range 0) (siteCount - 1))) else Core.C_List_Nil) in (let callMain = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("and", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((0 - 16))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dAbi.v_nativeStackTopLabel)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel tcbInit))), Core.C_List_Nil))))))) ((B_dData_dList.v_append (if (needs).f_InitNeeds_inThreads then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "init_threads"))), Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_append selftest) ((B_dData_dList.v_append cafInit) ((B_dData_dList.v_append gcProbeStartInstrs) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel mainName))), Core.C_List_Nil))) ((B_dData_dList.v_append handlerPart) ((B_dData_dList.v_append runPart) dumpSites)))))))) in (let printer = (if printResult then (if (kind = "bool") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_bool"))), Core.C_List_Nil)))) else (if (kind = "str") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "show_str"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"))), Core.C_List_Nil)))))))) else (if (kind = "float") then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeFuncLabel v_floatRenderName))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_str"))), Core.C_List_Nil)))))))) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "print_int"))), Core.C_List_Nil))))))) else Core.C_List_Nil) in (let exitInstrs = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (231)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_ISyscall, Core.C_List_Nil)))))) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = Vuna_dTarget_dNative_dAbi.v_nativeEntryLabel; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = 0; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), Core.C_List_Nil))) ((B_dData_dList.v_append captureArgs) ((B_dData_dList.v_append allocSitesSetup) ((B_dData_dList.v_append initHeap) ((B_dData_dList.v_append initLimits) ((B_dData_dList.v_append callMain) ((B_dData_dList.v_append printer) ((B_dData_dList.v_append gcProbeEndInstrs) exitInstrs)))))))); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = (v_modulePathOf mainName) })))))))))))))))))))))

# 4513 "Vuna/Target/Native/Module.vuna"
let v_nlistMaxArityOf = (fun (mc0 : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1657) -> (match ((Vuna_dIr_dFamilyShape.v_irDeclOf (Vuna_dIr_dModel.v_irListFamilyOf dtb__1657)) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1658) -> (Vuna_dIr_dFamilyShape.v_irMaxArityIn (Vuna_dIr_dFamilyShape.v_irDeclCtorsOf dtb__1658))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 4504 "Vuna/Target/Native/Module.vuna"
let v_nlistDescOf = (fun (lfM : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (fams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match ((Vuna_dIr_dFamilyShape.v_irListShapeOf lfM) fams) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1659) -> (B_dData_dMaybe.C_Maybe_Just ({ f_NListDesc_nlNilTag = (dtb__1659).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeNilTag; f_NListDesc_nlConsTag = (dtb__1659).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeConsTag; f_NListDesc_nlConsFields = (dtb__1659).Vuna_dIr_dFamilyShape.f_IrListShape_irListShapeConsFields; f_NListDesc_nlMaxArity = ((v_nlistMaxArityOf lfM) fams) }))
  | _ -> failwith "DT: impossible branch"
))

# 4528 "Vuna/Target/Native/Module.vuna"
let[@tail_mod_cons] rec v_mapRetToLocal = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1660, dtb__1661) -> (match dtb__1660 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (mc0)), ((v_mapRetToLocal mc0) dtb__1661)))
  | _ -> (Core.C_List__x58__x58_ (dtb__1660, ((v_mapRetToLocal mc0) dtb__1661)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 4533 "Vuna/Target/Native/Module.vuna"
let v_bridgeFn = (fun (name : string) (slots : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let frame = (Vuna_dTarget_dNative_dAbi.v_nativeFrameBytes slots) in (let instrs = ((B_dData_dList.v_append body) Vuna_dTarget_dNative_dAbi.v_nativeEpilogue) in { Vuna_dTarget_dNative_dModel.f_NativeFunc_nfLabel = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel name); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfFrame = frame; Vuna_dTarget_dNative_dModel.f_NativeFunc_nfBody = ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dAbi.v_nativePrologueOf frame) ((Vuna_dTarget_dNative_dLive.v_unwrittenSlots frame) instrs))) instrs); Vuna_dTarget_dNative_dModel.f_NativeFunc_nfModule = Vuna_dTarget_dNative_dAbi.v_nativeRuntimeModule })))

# 4522 "Vuna/Target/Native/Module.vuna"
let v_bridgeFnExits = (fun (name : string) (slots : int) (body : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let endLabel = ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel name) ^ "_end") in (((v_bridgeFn name) slots) ((B_dData_dList.v_append ((v_mapRetToLocal endLabel) body)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (endLabel)), Core.C_List_Nil))))))

# 4544 "Vuna/Target/Native/Module.vuna"
let v_nlistCellBytes = (fun (d : t_NListDesc) -> (8 * (1 + (d).f_NListDesc_nlMaxArity)))

# 4548 "Vuna/Target/Native/Module.vuna"
let v_getArgsFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let s = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (((v_bridgeFnExits "getArgs") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argcLabel)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_getargs_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_getargs_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpRip (Vuna_dTarget_dNative_dRuntime.v_argvLabel)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_from_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_getargs_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_getargs_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4563 "Vuna/Target/Native/Module.vuna"
let v_insertSortedFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "insert_sorted") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_compare"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_walk")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_is_append")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_compare"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_is_splice")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_is_walk")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_splice")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_append")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_is_before")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4571 "Vuna/Target/Native/Module.vuna"
let v_sortListFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (((v_bridgeFnExits "sort_list") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_sl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_sl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "write_barrier"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "insert_sorted"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_sl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_sl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4582 "Vuna/Target/Native/Module.vuna"
let v_buildCmdFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "build_cmd") 3) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_nosep")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 32)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_nosep")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R9)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_R10, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_chars")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R10)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R9)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bc_chars_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R11, Vuna_dTarget_dNative_dModel.C_Reg_R10, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (39)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bc_quote")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_next")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_quote")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 1)), 92)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 2)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 3)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (4)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_next")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_R10, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_chars")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_chars_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 39)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bc_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bc_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), 0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4590 "Vuna/Target/Native/Module.vuna"
let v_tryRunInFn = (fun (_ud : t_NListDesc) -> (((v_bridgeFnExits "tryRunIn") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "build_cmd"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_to_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchCmdOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "cmd_run_sh"))), Core.C_List_Nil))))))))))))))))))))))

# 4599 "Vuna/Target/Native/Module.vuna"
let v_spawnSelfFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_self") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILea (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel "proc_self_exe"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spw_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spw_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spw_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spw_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4609 "Vuna/Target/Native/Module.vuna"
let v_spawnPipedFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_piped") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spp_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spp_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spp_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spp_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_piped_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4617 "Vuna/Target/Native/Module.vuna"
let v_spawnPtyFn = (fun (d : t_NListDesc) -> (((v_bridgeFnExits "spawn_pty") 6) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnBufOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spt_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_spt_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_copy_into"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_spt_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_spt_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchSpawnArgvOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "spawn_pty_exec"))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4625 "Vuna/Target/Native/Module.vuna"
let v_tryReadDirFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (((v_bridgeFnExits "tryReadDir") 6) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (Vuna_dTarget_dNative_dAbi.v_nativeTcbHostStatusOff, Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_to_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_open"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_names"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "dir_close"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_rd_built")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dAbi.v_nativeTcbScratchOff)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (Vuna_dTarget_dNative_dAbi.v_scratchDirNamesOff)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_from_c"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3))), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_rd_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_built")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4))))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "sort_list"))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_rd_fail")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "fs_fail"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4635 "Vuna/Target/Native/Module.vuna"
let v_strUnpackFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let s = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let b = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (((v_bridgeFn "strUnpack") 4) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_unpack_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lrt_bridge_unpack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, s)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, b)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, b)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_unpack_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_unpack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4649 "Vuna/Target/Native/Module.vuna"
let v_strPackFn = (fun (d : t_NListDesc) -> (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "strPack") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_pack_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_pack_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_pack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_pack_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_pack_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4663 "Vuna/Target/Native/Module.vuna"
let v_strConcatManyFn = (fun (d : t_NListDesc) -> (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let total = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (let src = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5) in (let len = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 6) in (((v_bridgeFn "strConcatMany") 7) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_cm_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_cm_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_cm_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, src)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, src)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_cm_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_cm_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4679 "Vuna/Target/Native/Module.vuna"
let v_arrayFromListFn = (fun (d : t_NListDesc) -> (let _ucell = (v_nlistCellBytes d) in (let lst = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let cur = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let arr = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let idx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "arrayFromList") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_afl_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_afl_count")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_counted")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, lst)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_afl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, idx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, cur)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_afl_fill")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_afl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4694 "Vuna/Target/Native/Module.vuna"
let v_arrayToListFn = (fun (d : t_NListDesc) -> (let cell = (v_nlistCellBytes d) in (let arr = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let acc = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let elem = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (((v_bridgeFn "arrayToList") 5) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_atl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jz", ".Lrt_bridge_atl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (3)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arr)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, elem)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (cell)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlConsTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, elem)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 16)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_atl_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_atl_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, acc)))), Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 4709 "Vuna/Target/Native/Module.vuna"
let v_strArgAtFn = (((v_bridgeFn "strArgAt") 0) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_argat_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_argat_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_argat_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_argat_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)))), Core.C_List_Nil)))))))))))))))))))

# 4722 "Vuna/Target/Native/Module.vuna"
let v_strSubstTemplateFn = (fun (d : t_NListDesc) -> (let tmpl = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 0) in (let args = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 1) in (let n = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 2) in (let na = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 3) in (let total = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 4) in (let i = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 5) in (let j = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 6) in (let k = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 7) in (let out = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 8) in (let oidx = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 9) in (let arg = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 10) in (let len = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff 11) in (((v_bridgeFn "strSubstTemplate") 12) (v_cat (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_na_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm ((d).f_NListDesc_nlNilTag)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", ".Lrt_bridge_st_na_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 16)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_na_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_na_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (60)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (57)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (62)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_c_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "strArgAt"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_c_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_c_done")), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "str_alloc"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, total)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), Core.C_List_Nil)))))))))))))), (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (60)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jl", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (57)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("imul", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (10)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (48)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_digits")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_digits_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, n)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_R8, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_R8, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (62)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jne", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jle", ".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, k)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, na)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jge", ".Lrt_bridge_st_f_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, args)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICall ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "strArgAt"))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arg)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rax, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, arg)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, Vuna_dTarget_dNative_dModel.C_Reg_Rsi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, len)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_literal")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_lit_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_R8)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", ".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_lit_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_plain")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, tmpl)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rdx, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdi)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rdi, 8)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Vuna_dTarget_dNative_dModel.C_Reg_Rcx, 0)), Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, oidx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rcx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_advance")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, j)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, i)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rdx)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (".Lrt_bridge_st_f_loop")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (".Lrt_bridge_st_f_done")), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rax)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, out)))), Core.C_List_Nil)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))), Core.C_List_Nil)))))))))))))))))))))))

# 4743 "Vuna/Target/Native/Module.vuna"
let v_nativeBridgeFuncs = (fun (lfM : Vuna_dIr_dModel.t_IrListFam B_dData_dMaybe.t_Maybe) (fams : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match ((v_nlistDescOf lfM) fams) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__1662) -> (Core.C_List__x58__x58_ ((v_strUnpackFn dtb__1662), (Core.C_List__x58__x58_ ((v_strPackFn dtb__1662), (Core.C_List__x58__x58_ ((v_getArgsFn dtb__1662), (Core.C_List__x58__x58_ ((v_buildCmdFn dtb__1662), (Core.C_List__x58__x58_ ((v_tryRunInFn dtb__1662), (Core.C_List__x58__x58_ ((v_spawnSelfFn dtb__1662), (Core.C_List__x58__x58_ ((v_spawnPipedFn dtb__1662), (Core.C_List__x58__x58_ ((v_spawnPtyFn dtb__1662), (Core.C_List__x58__x58_ ((v_sortListFn dtb__1662), (Core.C_List__x58__x58_ ((v_insertSortedFn dtb__1662), (Core.C_List__x58__x58_ ((v_tryReadDirFn dtb__1662), (Core.C_List__x58__x58_ ((v_strConcatManyFn dtb__1662), (Core.C_List__x58__x58_ (v_strArgAtFn, (Core.C_List__x58__x58_ ((v_strSubstTemplateFn dtb__1662), (Core.C_List__x58__x58_ ((v_arrayFromListFn dtb__1662), (Core.C_List__x58__x58_ ((v_arrayToListFn dtb__1662), Core.C_List_Nil))))))))))))))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 4785 "Vuna/Target/Native/Module.vuna"
let v_chainChecks = (fun (full : bool) (stages : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (head0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match ((Vuna_dIr_dPassTable.v_checkHeadBefore stages) head0) with
  | B_dData_dResult.C_Result_Err (dtb__1663) -> (B_dData_dResult.C_Result_Err (dtb__1663))
  | B_dData_dResult.C_Result_Ok (dtb__1664) -> (Vuna_dIr_dPassTable.v_checkAfterAll ((Vuna_dIr_dPassTable.v_selectStages full) stages))
  | _ -> failwith "DT: impossible branch"
))

# 4777 "Vuna/Target/Native/Module.vuna"
let v_withStageChecks = (fun (fullChecks : bool) (stages : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (head0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (k : (int) -> t_NativeBuildResult) -> (match ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeValidate) (fun (_u : int) -> (((v_chainChecks fullChecks) stages) head0))) with
  | B_dData_dResult.C_Result_Err (dtb__1665) -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__1665))))))
  | B_dData_dResult.C_Result_Ok (dtb__1666) -> (k 0)
  | _ -> failwith "DT: impossible branch"
))

# 4815 "Vuna/Target/Native/Module.vuna"
let rec v_stageDefs = (fun (mc0 : string) (mc1 : (Vuna_dIr_dPassTable.t_PassSpec, Vuna_dIr_dModel.t_IrDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1667, dtb__1668) -> (match dtb__1667 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1669; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1670 } -> (if ((dtb__1669).Vuna_dIr_dPassTable.f_PassSpec_psName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__1670)) else ((v_stageDefs mc0) dtb__1668))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4828 "Vuna/Target/Native/Module.vuna"
let v_isEffectOpSym = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1671) -> (match dtb__1671 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
)
  | _ -> false
))

# 4835 "Vuna/Target/Native/Module.vuna"
let v_isEffectOpApp = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1672, dtb__1673) -> (v_isEffectOpSym dtb__1672)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1674) -> (v_isEffectOpSym dtb__1674)
  | _ -> false
))

# 4841 "Vuna/Target/Native/Module.vuna"
let rec v_hasEffectOpThunk = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1675, dtb__1676, dtb__1677, dtb__1678, dtb__1679) -> (if (v_isEffectOpApp dtb__1679) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1679))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1680, dtb__1681, dtb__1682, dtb__1683) -> ((v_anyEffectOpThunk (fuel - 1)) dtb__1683)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1684, dtb__1685, dtb__1686, dtb__1687) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1684)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1688, dtb__1689, dtb__1690, dtb__1691) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1688) then true else ((v_anyEffectOpField (fuel - 1)) dtb__1690))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1692, dtb__1693) -> (if (v_isEffectOpSym dtb__1692) then true else ((v_anyEffectOpThunk (fuel - 1)) dtb__1693))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1694, dtb__1695, dtb__1696) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1696)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1697, dtb__1698, dtb__1699) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1698) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1699))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1700, dtb__1701, dtb__1702) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1702)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1703, dtb__1704, dtb__1705) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1704) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1705))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1706) -> ((v_hasEffectOpThunk (fuel - 1)) dtb__1706)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1707, dtb__1708, dtb__1709) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1707) then true else (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1708) then true else ((v_hasEffectOpThunk (fuel - 1)) dtb__1709)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1710, dtb__1711, dtb__1712, dtb__1713) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1712) then true else ((v_anyEffectOpAlt (fuel - 1)) dtb__1713))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1714, dtb__1715, dtb__1716, dtb__1717, dtb__1718) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1714) then true else (if ((v_anyEffectOpAltM (fuel - 1)) dtb__1716) then true else (if ((v_anyEffectOpAltM (fuel - 1)) dtb__1717) then true else ((v_anyEffectOpAltM (fuel - 1)) dtb__1718))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1719) -> ((v_anyEffectOpThunk (fuel - 1)) dtb__1719)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1720) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1721) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1722) -> (v_isEffectOpSym dtb__1722)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1723) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1724) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1725) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1726) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 4870 "Vuna/Target/Native/Module.vuna"
and v_anyEffectOpThunk = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then false else (match xs with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1727, dtb__1728) -> (if ((v_hasEffectOpThunk (fuel - 1)) dtb__1727) then true else ((v_anyEffectOpThunk (fuel - 1)) dtb__1728))
  | _ -> failwith "DT: impossible branch"
)))
# 4880 "Vuna/Target/Native/Module.vuna"
and v_anyEffectOpField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then false else (match fs with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1729, dtb__1730) -> (if ((v_hasEffectOpThunk (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__1729)) then true else ((v_anyEffectOpField (fuel - 1)) dtb__1730))
  | _ -> failwith "DT: impossible branch"
)))
# 4890 "Vuna/Target/Native/Module.vuna"
and v_anyEffectOpAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then false else (match alts with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__1731, dtb__1732) -> (if ((v_hasEffectOpThunk (fuel - 1)) (dtb__1731).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else ((v_anyEffectOpAlt (fuel - 1)) dtb__1732))
  | _ -> failwith "DT: impossible branch"
)))
# 4900 "Vuna/Target/Native/Module.vuna"
and v_anyEffectOpAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__1733) -> ((v_hasEffectOpThunk (fuel - 1)) (dtb__1733).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 4910 "Vuna/Target/Native/Module.vuna"
let v_defHasEffectOp = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1734, dtb__1735, dtb__1736, dtb__1737, dtb__1738, dtb__1739, dtb__1740, dtb__1741) -> ((v_hasEffectOpThunk (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__1738)))) dtb__1738)
  | _ -> failwith "DT: impossible branch"
))

# 4914 "Vuna/Target/Native/Module.vuna"
let rec v_anyDefHasEffectOp = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1742, dtb__1743) -> (if (v_defHasEffectOp dtb__1742) then true else (v_anyDefHasEffectOp dtb__1743))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 4949 "Vuna/Target/Native/Module.vuna"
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

# 4977 "Vuna/Target/Native/Module.vuna"
let v_nativePipelineFull = (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpSpecialize, (Core.C_List__x58__x58_ (C_NativePass_NpLsr, (Core.C_List__x58__x58_ (C_NativePass_NpInline, (Core.C_List__x58__x58_ (C_NativePass_NpDevirt, (Core.C_List__x58__x58_ (C_NativePass_NpInlineAgain, (Core.C_List__x58__x58_ (C_NativePass_NpDevirt, (Core.C_List__x58__x58_ (C_NativePass_NpLetFloat, (Core.C_List__x58__x58_ (C_NativePass_NpCse, (Core.C_List__x58__x58_ (C_NativePass_NpInlineTail, (Core.C_List__x58__x58_ (C_NativePass_NpSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplifyAgain, (Core.C_List__x58__x58_ (C_NativePass_NpMergeTailIf, (Core.C_List__x58__x58_ (C_NativePass_NpAlias, (Core.C_List__x58__x58_ (C_NativePass_NpFoldNatSums, (Core.C_List__x58__x58_ (C_NativePass_NpFoldAffine, (Core.C_List__x58__x58_ (C_NativePass_NpPrune, (Core.C_List__x58__x58_ (C_NativePass_NpAliasAgain, (Core.C_List__x58__x58_ (C_NativePass_NpFloatLets, Core.C_List_Nil))))))))))))))))))))))))))))))))))))))

# 4971 "Vuna/Target/Native/Module.vuna"
let v_nativePipeline = (fun (mc0 : Vuna_dIr_dPassTable.t_OptLevel) -> (match mc0 with
  | Vuna_dIr_dPassTable.C_OptLevel_Opt3 -> v_nativePipelineFull
  | Vuna_dIr_dPassTable.C_OptLevel_Opt2 -> v_nativePipelineFull
  | Vuna_dIr_dPassTable.C_OptLevel_Opt1 -> (Core.C_List__x58__x58_ (C_NativePass_NpIrSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpSimplify, (Core.C_List__x58__x58_ (C_NativePass_NpFloatLets, Core.C_List_Nil))))))
  | Vuna_dIr_dPassTable.C_OptLevel_Opt0 -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 5009 "Vuna/Target/Native/Module.vuna"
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

# 5077 "Vuna/Target/Native/Module.vuna"
let rec v_runNativePipeline = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrUnit) (mc2 : string Core.t_List) (mc3 : t_NativePass Core.t_List) (mc4 : t_NativeState) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__1744, dtb__1745) -> (let st1 = (((((v_runNativePass mc0) mc1) mc2) dtb__1744) mc4) in (let tailP = (((((v_runNativePipeline mc0) mc1) mc2) dtb__1745) st1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf tailP); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_nativePassSpec dtb__1744); B_dData_dTuple.f_Tuple2_t2_u1 = (st1).f_NativeState_nsDefs }, (B_dData_dTuple_dOps.v_secondOf tailP))) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc4; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 5085 "Vuna/Target/Native/Module.vuna"
let v_buildWithDump = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) (dump : string B_dData_dMaybe.t_Maybe) -> (let program0 = (Vuna_dIr_dSynthetic.v_stripRtLocsProgram program) in (let unit0 = (Vuna_dIr_dModel.v_irProgUnitOf program0) in (let defs0 = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (unit0).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (match (unit0).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (Vuna_dTarget_dNative_dModel.C_NativeErr_NativeNoMain))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1746) -> (let mainName = (Vuna_dIr_dModel.v_irEntryMainOf dtb__1746) in (let runMainM = (if (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__1746) then (Vuna_dIr_dModel.v_irEntryRunMainOf dtb__1746) else B_dData_dMaybe.C_Maybe_Nothing) in (match ((v_findDef mainName) defs0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: main definition not found"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1747) -> (if ((Vuna_dIr_dModel.v_irDefArity dtb__1747) <> 0) then (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: main must be a zero-argument value")))))) else (let kindM = (if printResult then (v_entryShowKind (Vuna_dIr_dModel.v_irEntryShowOf dtb__1746)) else (B_dData_dMaybe.C_Maybe_Just ("none"))) in (match kindM with
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: custom Show entry is not supported yet"))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1748) -> (let baseSeeds = (match runMainM with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1761) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (mainName, (Core.C_List__x58__x58_ (dtb__1761, Core.C_List_Nil))))) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1746))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (mainName, Core.C_List_Nil))) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1746))
  | _ -> failwith "DT: impossible branch"
) in (let seeds0 = (if (dtb__1748 = "float") then (Core.C_List__x58__x58_ (v_floatRenderName, baseSeeds)) else baseSeeds) in (let reachPre = ((Vuna_dIr_dAnalysis.v_reachableDefs seeds0) defs0) in (let directOn = (Core.v_not (v_anyDefHasEffectOp reachPre)) in (let probeLowered = (if directOn then B_dData_dMaybe.C_Maybe_Nothing else ((Vuna_dTarget_dNative_dDirectEffect.v_lowerFromSeeds seeds0) reachPre)) in (let fuseEffects = (B_dData_dMaybe.v_isJust probeLowered) in (let fuseDirect = (if directOn then true else fuseEffects) in (let unit = (if fuseDirect then ((Vuna_dIr_dDirect.v_directUnit (fun (_u : string) -> B_dData_dMaybe.C_Maybe_Nothing)) unit0) else unit0) in (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let reachFused = (if fuseDirect then ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) seeds0) defs) else reachPre) in (let reLowered = (if fuseEffects then ((Vuna_dTarget_dNative_dDirectEffect.v_lowerFromSeeds seeds0) reachFused) else B_dData_dMaybe.C_Maybe_Nothing) in (let directLowered = (match reLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1760) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1760))
  | B_dData_dMaybe.C_Maybe_Nothing -> probeLowered
  | _ -> failwith "DT: impossible branch"
) in (let directEffectOn = (B_dData_dMaybe.v_isJust directLowered) in (let machineOn = (if (if (Core.v_not directOn) then (Core.v_not directEffectOn) else false) then (Vuna_dIr_dCps.v_usesMachineLoop reachPre) else false) in (let seeds = (if machineOn then ((B_dData_dList.v_append Vuna_dIr_dCps.v_machineSeedRoots) seeds0) else seeds0) in (let ordered = (match directLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1759) -> dtb__1759
  | B_dData_dMaybe.C_Maybe_Nothing -> (if machineOn then ((Vuna_dIr_dAnalysis.v_reachableDefs seeds) defs) else (if directOn then reachFused else reachPre))
  | _ -> failwith "DT: impossible branch"
) in (let cpsIn = (if directOn then (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ordered)) else (match directLowered with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1758) -> (Vuna_dIr_dTailMark.v_annotateDefs ((B_dData_dList.v_map Vuna_dIr_dSynthetic.v_effCaseToLetDef) ordered))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeCps) (fun (_u : int) -> (Vuna_dIr_dCps.v_cpsDefsMachine ordered)))
  | _ -> failwith "DT: impossible branch"
)) in (match cpsIn with
  | B_dData_dResult.C_Result_Err (dtb__1749) -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (dtb__1749))))))
  | B_dData_dResult.C_Result_Ok (dtb__1750) -> (let shared = ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedRecordFields in (let st0 = { f_NativeState_nsDefs = dtb__1750; f_NativeState_nsRecNames = (v_recursiveDefNames unit); f_NativeState_nsChanged = false; f_NativeState_nsAccNames = Core.C_List_Nil; f_NativeState_nsPruned = dtb__1750; f_NativeState_nsAliased = dtb__1750 } in (let pipeline = (((((v_runNativePipeline shared) unit) seeds) (v_nativePipeline level)) st0) in (let endSt = (B_dData_dTuple_dOps.v_firstOf pipeline) in (let cpsFloatLets = (endSt).f_NativeState_nsDefs in (let cpsOrdered = (endSt).f_NativeState_nsPruned in (let cpsAliased = (endSt).f_NativeState_nsAliased in (let recNamesAll = ((B_dData_dList.v_append (endSt).f_NativeState_nsAccNames) (endSt).f_NativeState_nsRecNames) in (let stages = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dPassTable.v_nativeCps; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1750 }, (B_dData_dTuple_dOps.v_secondOf pipeline))) in (let pools = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeReach) (fun (_u : int) -> (v_modulePools cpsOrdered))) in (let fpools = (v_moduleFloatPools cpsOrdered) in (let allocs = (v_allocatingDefNames cpsAliased) in (let threaded = (v_defsUseThread cpsFloatLets) in (let pfacts = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeParams) (fun (_u : int) -> (Vuna_dTarget_dNative_dParams.v_paramFactsOf cpsFloatLets))) in (let obsSites = ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs in (let siteCount = (B_dData_dList.v_length cpsFloatLets) in (let obsSiteRodata = (if obsSites then ((v_mapIdx (fun (i : int) (d : Vuna_dIr_dModel.t_IrDef) -> { Vuna_dTarget_dNative_dModel.f_NativeRodata_nrLabel = (Vuna_dTarget_dNative_dAbi.v_nativeDataLabel (v_allocNameLabel i)); Vuna_dTarget_dNative_dModel.f_NativeRodata_nrText = ((Vuna_dIr_dModel.v_irDefName d) ^ (Core.dtp_pack (Core.C_List__x58__x58_ (0, Core.C_List_Nil)))) })) cpsFloatLets) else Core.C_List_Nil) in (let obsSiteBss = (if obsSites then (Core.C_List__x58__x58_ ({ Vuna_dTarget_dNative_dModel.f_NativeBss_nbLabel = Vuna_dTarget_dNative_dAbi.v_allocCountsLabel; Vuna_dTarget_dNative_dModel.f_NativeBss_nbSize = (8 * siteCount); Vuna_dTarget_dNative_dModel.f_NativeBss_nbAlign = 8 }, Core.C_List_Nil)) else Core.C_List_Nil) in ((((v_withStageChecks fullChecks) stages) ordered) (fun (_u : int) -> (match dump with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1751) -> (match ((v_stageDefs dtb__1751) stages) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1752) -> (C_NativeBuildResult_NativeBuildDump (dtb__1752))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported (("unknown pass: " ^ dtb__1751)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_NativeBuildResult_NativeBuildOutcome ((match ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeEmit) (fun (_u : int) -> (((((((((((((v_genDefs cpsFloatLets) pools) fpools) recNamesAll) allocs) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) Core.C_List_Nil) threaded) pfacts) obsSites) cpsFloatLets) Core.C_List_Nil) Core.C_List_Nil))) with
  | C_NRes_NFail (dtb__1753) -> (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected (((Vuna_dTarget_dNative_dAudit.v_nativeAuditEnrich dtb__1753) cpsOrdered)))
  | C_NRes_NOk (dtb__1754) -> (match dtb__1754 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1755; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1756; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1757 } -> (let statics = (v_dedupeClosures dtb__1757) in (let bridgeFuncs = ((v_nativeBridgeFuncs ((Vuna_dIr_dModel.v_irProgSharedOf program)).Vuna_dIr_dModel.f_IrShared_irSharedListFam) (unit).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) in (let baseFuncs = (v_dedupeFuncs ((B_dData_dList.v_append bridgeFuncs) ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeRtFuncs) dtb__1755))) in (let printerSeeds = (if (dtb__1748 = "bool") then (Core.C_List__x58__x58_ ("rt_print_bool", Core.C_List_Nil)) else (if (dtb__1748 = "str") then (Core.C_List__x58__x58_ ("rt_show_str", (Core.C_List__x58__x58_ ("rt_print_str", Core.C_List_Nil)))) else (if (dtb__1748 = "float") then (Core.C_List__x58__x58_ ("rt_print_str", Core.C_List_Nil)) else (Core.C_List__x58__x58_ ("rt_print_int", Core.C_List_Nil))))) in (let renderSeeds = ((B_dData_dList.v_append ((B_dData_dList.v_map v_nativeFuncLabelOf) dtb__1755)) printerSeeds) in (let needs = ((Vuna_dIr_dPassTable.v_passSpan Vuna_dIr_dPassTable.v_nativeInit) (fun (_u : int) -> ((v_initNeeds baseFuncs) ((v_reachFuncLabels baseFuncs) renderSeeds)))) in (let start = (((((((((v_startFunc printResult) dtb__1748) mainName) runMainM) (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__1746)) ((v_cafOrderOf mainName) cpsOrdered)) needs) obsSites) siteCount) in (let liveFinal = ((v_reachFuncLabels baseFuncs) ((B_dData_dList.v_append renderSeeds) (v_funcLabelRefs start))) in (let keptFuncs = ((B_dData_dList.v_filter (fun (f : Vuna_dTarget_dNative_dModel.t_NativeFunc) -> ((B_dData_dList.v_memName (v_nativeFuncLabelOf f)) liveFinal))) baseFuncs) in (let moduleLits = ((B_dData_dList.v_map (fun (p : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dString.v_split ".") (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_poolItems (B_dData_dTuple_dOps.v_secondOf p)) })) pools) in (let moduleFloats = ((B_dData_dList.v_map (fun (p : (string, (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dString.v_split ".") (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_floatPoolItems (B_dData_dTuple_dOps.v_secondOf p)) })) fpools) in (let drift = (((Core.v__x47__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) (v_funcsScratchAccess keptFuncs)) (needs).f_InitNeeds_inScratch) in (let usesObs = ((B_dData_dList.v_anyMem ((B_dData_dList.v_map v_nativeFuncLabelOf) keptFuncs)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_level"), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "obs_mem_tick"), Core.C_List_Nil))))) in (let obsBssAll = (if usesObs then Vuna_dTarget_dNative_dObsRuntime.v_obsBss else Core.C_List_Nil) in (let obsRodataAll = (if usesObs then Vuna_dTarget_dNative_dObsRuntime.v_obsRodata else Core.C_List_Nil) in (if drift then (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: internal: scratch gating drifted")))) else (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeOk ({ Vuna_dTarget_dNative_dModel.f_NativeProgram_npRodata = ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeRodata) ((B_dData_dList.v_append obsRodataAll) obsSiteRodata)); Vuna_dTarget_dNative_dModel.f_NativeProgram_npBss = ((B_dData_dList.v_append Vuna_dTarget_dNative_dRuntime.v_nativeBss) ((B_dData_dList.v_append obsBssAll) ((B_dData_dList.v_append obsSiteBss) (v_cafBssOf cpsOrdered)))); Vuna_dTarget_dNative_dModel.f_NativeProgram_npClosures = statics; Vuna_dTarget_dNative_dModel.f_NativeProgram_npFuncs = ((B_dData_dList.v_append keptFuncs) (Core.C_List__x58__x58_ (start, Core.C_List_Nil))); Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleLits = moduleLits; Vuna_dTarget_dNative_dModel.f_NativeProgram_npModuleFloats = moduleFloats }))))))))))))))))))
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

# 4798 "Vuna/Target/Native/Module.vuna"
let v_buildWithLevel = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> (match (((((v_buildWithDump level) fullChecks) program) printResult) B_dData_dMaybe.C_Maybe_Nothing) with
  | C_NativeBuildResult_NativeBuildOutcome (dtb__1762) -> dtb__1762
  | C_NativeBuildResult_NativeBuildDump (dtb__1763) -> (Vuna_dTarget_dNative_dModel.C_NativeOutcome_NativeRejected ((Vuna_dTarget_dNative_dModel.C_NativeErr_NativeUnsupported ("native target: internal: dump result leaked into build"))))
  | _ -> failwith "DT: impossible branch"
))

# 4795 "Vuna/Target/Native/Module.vuna"
let v_buildWith = (fun (fullChecks : bool) (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> ((((v_buildWithLevel Vuna_dIr_dPassTable.C_OptLevel_Opt2) fullChecks) program) printResult))

# 4791 "Vuna/Target/Native/Module.vuna"
let v_build = (fun (program : Vuna_dIr_dModel.t_IrProgram) (printResult : bool) -> (((v_buildWith false) program) printResult))

# 4809 "Vuna/Target/Native/Module.vuna"
let v_buildDumpLevel = (fun (level : Vuna_dIr_dPassTable.t_OptLevel) (program : Vuna_dIr_dModel.t_IrProgram) (name : string) -> (match (((((v_buildWithDump level) false) program) false) (B_dData_dMaybe.C_Maybe_Just (name))) with
  | C_NativeBuildResult_NativeBuildDump (dtb__1764) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1764))
  | C_NativeBuildResult_NativeBuildOutcome (dtb__1765) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 4806 "Vuna/Target/Native/Module.vuna"
let v_buildDump = (fun (program : Vuna_dIr_dModel.t_IrProgram) (name : string) -> (((v_buildDumpLevel Vuna_dIr_dPassTable.C_OptLevel_Opt2) program) name))

# 127 "Vuna/Target/Native/Module.vuna"
let v_fgDefs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1766; f_FGen_fgPool = dtb__1767; f_FGen_fgFloats = dtb__1768; f_FGen_fgSlots = dtb__1769; f_FGen_fgSlotCls = dtb__1770; f_FGen_fgFams = dtb__1771; f_FGen_fgNextSlot = dtb__1772; f_FGen_fgNextLabel = dtb__1773; f_FGen_fgLams = dtb__1774; f_FGen_fgTailRoom = dtb__1775; f_FGen_fgModule = dtb__1776; f_FGen_fgOwner = dtb__1777; f_FGen_fgSelfLabel = dtb__1778; f_FGen_fgSelfLoop = dtb__1779; f_FGen_fgSelfParams = dtb__1780; f_FGen_fgSelfBinds = dtb__1781; f_FGen_fgRanges = dtb__1782; f_FGen_fgStatics = dtb__1783; f_FGen_fgKnown = dtb__1784; f_FGen_fgReenter = dtb__1785; f_FGen_fgDirtySlots = dtb__1786; f_FGen_fgFloatBinds = dtb__1787; f_FGen_fgFloatRegs = dtb__1788; f_FGen_fgFloatSlotRegs = dtb__1789; f_FGen_fgAllowDirty = dtb__1790; f_FGen_fgThreaded = dtb__1791; f_FGen_fgReads = dtb__1792; f_FGen_fgObsSites = dtb__1793; f_FGen_fgOwnerIdx = dtb__1794 } -> dtb__1766
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Target/Native/Module.vuna"
let v_fgPool = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1795; f_FGen_fgPool = dtb__1796; f_FGen_fgFloats = dtb__1797; f_FGen_fgSlots = dtb__1798; f_FGen_fgSlotCls = dtb__1799; f_FGen_fgFams = dtb__1800; f_FGen_fgNextSlot = dtb__1801; f_FGen_fgNextLabel = dtb__1802; f_FGen_fgLams = dtb__1803; f_FGen_fgTailRoom = dtb__1804; f_FGen_fgModule = dtb__1805; f_FGen_fgOwner = dtb__1806; f_FGen_fgSelfLabel = dtb__1807; f_FGen_fgSelfLoop = dtb__1808; f_FGen_fgSelfParams = dtb__1809; f_FGen_fgSelfBinds = dtb__1810; f_FGen_fgRanges = dtb__1811; f_FGen_fgStatics = dtb__1812; f_FGen_fgKnown = dtb__1813; f_FGen_fgReenter = dtb__1814; f_FGen_fgDirtySlots = dtb__1815; f_FGen_fgFloatBinds = dtb__1816; f_FGen_fgFloatRegs = dtb__1817; f_FGen_fgFloatSlotRegs = dtb__1818; f_FGen_fgAllowDirty = dtb__1819; f_FGen_fgThreaded = dtb__1820; f_FGen_fgReads = dtb__1821; f_FGen_fgObsSites = dtb__1822; f_FGen_fgOwnerIdx = dtb__1823 } -> dtb__1796
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Target/Native/Module.vuna"
let v_fgFloats = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1824; f_FGen_fgPool = dtb__1825; f_FGen_fgFloats = dtb__1826; f_FGen_fgSlots = dtb__1827; f_FGen_fgSlotCls = dtb__1828; f_FGen_fgFams = dtb__1829; f_FGen_fgNextSlot = dtb__1830; f_FGen_fgNextLabel = dtb__1831; f_FGen_fgLams = dtb__1832; f_FGen_fgTailRoom = dtb__1833; f_FGen_fgModule = dtb__1834; f_FGen_fgOwner = dtb__1835; f_FGen_fgSelfLabel = dtb__1836; f_FGen_fgSelfLoop = dtb__1837; f_FGen_fgSelfParams = dtb__1838; f_FGen_fgSelfBinds = dtb__1839; f_FGen_fgRanges = dtb__1840; f_FGen_fgStatics = dtb__1841; f_FGen_fgKnown = dtb__1842; f_FGen_fgReenter = dtb__1843; f_FGen_fgDirtySlots = dtb__1844; f_FGen_fgFloatBinds = dtb__1845; f_FGen_fgFloatRegs = dtb__1846; f_FGen_fgFloatSlotRegs = dtb__1847; f_FGen_fgAllowDirty = dtb__1848; f_FGen_fgThreaded = dtb__1849; f_FGen_fgReads = dtb__1850; f_FGen_fgObsSites = dtb__1851; f_FGen_fgOwnerIdx = dtb__1852 } -> dtb__1826
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Target/Native/Module.vuna"
let v_fgSlots = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1853; f_FGen_fgPool = dtb__1854; f_FGen_fgFloats = dtb__1855; f_FGen_fgSlots = dtb__1856; f_FGen_fgSlotCls = dtb__1857; f_FGen_fgFams = dtb__1858; f_FGen_fgNextSlot = dtb__1859; f_FGen_fgNextLabel = dtb__1860; f_FGen_fgLams = dtb__1861; f_FGen_fgTailRoom = dtb__1862; f_FGen_fgModule = dtb__1863; f_FGen_fgOwner = dtb__1864; f_FGen_fgSelfLabel = dtb__1865; f_FGen_fgSelfLoop = dtb__1866; f_FGen_fgSelfParams = dtb__1867; f_FGen_fgSelfBinds = dtb__1868; f_FGen_fgRanges = dtb__1869; f_FGen_fgStatics = dtb__1870; f_FGen_fgKnown = dtb__1871; f_FGen_fgReenter = dtb__1872; f_FGen_fgDirtySlots = dtb__1873; f_FGen_fgFloatBinds = dtb__1874; f_FGen_fgFloatRegs = dtb__1875; f_FGen_fgFloatSlotRegs = dtb__1876; f_FGen_fgAllowDirty = dtb__1877; f_FGen_fgThreaded = dtb__1878; f_FGen_fgReads = dtb__1879; f_FGen_fgObsSites = dtb__1880; f_FGen_fgOwnerIdx = dtb__1881 } -> dtb__1856
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Target/Native/Module.vuna"
let v_fgSlotCls = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1882; f_FGen_fgPool = dtb__1883; f_FGen_fgFloats = dtb__1884; f_FGen_fgSlots = dtb__1885; f_FGen_fgSlotCls = dtb__1886; f_FGen_fgFams = dtb__1887; f_FGen_fgNextSlot = dtb__1888; f_FGen_fgNextLabel = dtb__1889; f_FGen_fgLams = dtb__1890; f_FGen_fgTailRoom = dtb__1891; f_FGen_fgModule = dtb__1892; f_FGen_fgOwner = dtb__1893; f_FGen_fgSelfLabel = dtb__1894; f_FGen_fgSelfLoop = dtb__1895; f_FGen_fgSelfParams = dtb__1896; f_FGen_fgSelfBinds = dtb__1897; f_FGen_fgRanges = dtb__1898; f_FGen_fgStatics = dtb__1899; f_FGen_fgKnown = dtb__1900; f_FGen_fgReenter = dtb__1901; f_FGen_fgDirtySlots = dtb__1902; f_FGen_fgFloatBinds = dtb__1903; f_FGen_fgFloatRegs = dtb__1904; f_FGen_fgFloatSlotRegs = dtb__1905; f_FGen_fgAllowDirty = dtb__1906; f_FGen_fgThreaded = dtb__1907; f_FGen_fgReads = dtb__1908; f_FGen_fgObsSites = dtb__1909; f_FGen_fgOwnerIdx = dtb__1910 } -> dtb__1886
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Target/Native/Module.vuna"
let v_fgFams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1911; f_FGen_fgPool = dtb__1912; f_FGen_fgFloats = dtb__1913; f_FGen_fgSlots = dtb__1914; f_FGen_fgSlotCls = dtb__1915; f_FGen_fgFams = dtb__1916; f_FGen_fgNextSlot = dtb__1917; f_FGen_fgNextLabel = dtb__1918; f_FGen_fgLams = dtb__1919; f_FGen_fgTailRoom = dtb__1920; f_FGen_fgModule = dtb__1921; f_FGen_fgOwner = dtb__1922; f_FGen_fgSelfLabel = dtb__1923; f_FGen_fgSelfLoop = dtb__1924; f_FGen_fgSelfParams = dtb__1925; f_FGen_fgSelfBinds = dtb__1926; f_FGen_fgRanges = dtb__1927; f_FGen_fgStatics = dtb__1928; f_FGen_fgKnown = dtb__1929; f_FGen_fgReenter = dtb__1930; f_FGen_fgDirtySlots = dtb__1931; f_FGen_fgFloatBinds = dtb__1932; f_FGen_fgFloatRegs = dtb__1933; f_FGen_fgFloatSlotRegs = dtb__1934; f_FGen_fgAllowDirty = dtb__1935; f_FGen_fgThreaded = dtb__1936; f_FGen_fgReads = dtb__1937; f_FGen_fgObsSites = dtb__1938; f_FGen_fgOwnerIdx = dtb__1939 } -> dtb__1916
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vuna/Target/Native/Module.vuna"
let v_fgNextSlot = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1940; f_FGen_fgPool = dtb__1941; f_FGen_fgFloats = dtb__1942; f_FGen_fgSlots = dtb__1943; f_FGen_fgSlotCls = dtb__1944; f_FGen_fgFams = dtb__1945; f_FGen_fgNextSlot = dtb__1946; f_FGen_fgNextLabel = dtb__1947; f_FGen_fgLams = dtb__1948; f_FGen_fgTailRoom = dtb__1949; f_FGen_fgModule = dtb__1950; f_FGen_fgOwner = dtb__1951; f_FGen_fgSelfLabel = dtb__1952; f_FGen_fgSelfLoop = dtb__1953; f_FGen_fgSelfParams = dtb__1954; f_FGen_fgSelfBinds = dtb__1955; f_FGen_fgRanges = dtb__1956; f_FGen_fgStatics = dtb__1957; f_FGen_fgKnown = dtb__1958; f_FGen_fgReenter = dtb__1959; f_FGen_fgDirtySlots = dtb__1960; f_FGen_fgFloatBinds = dtb__1961; f_FGen_fgFloatRegs = dtb__1962; f_FGen_fgFloatSlotRegs = dtb__1963; f_FGen_fgAllowDirty = dtb__1964; f_FGen_fgThreaded = dtb__1965; f_FGen_fgReads = dtb__1966; f_FGen_fgObsSites = dtb__1967; f_FGen_fgOwnerIdx = dtb__1968 } -> dtb__1946
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Target/Native/Module.vuna"
let v_fgNextLabel = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1969; f_FGen_fgPool = dtb__1970; f_FGen_fgFloats = dtb__1971; f_FGen_fgSlots = dtb__1972; f_FGen_fgSlotCls = dtb__1973; f_FGen_fgFams = dtb__1974; f_FGen_fgNextSlot = dtb__1975; f_FGen_fgNextLabel = dtb__1976; f_FGen_fgLams = dtb__1977; f_FGen_fgTailRoom = dtb__1978; f_FGen_fgModule = dtb__1979; f_FGen_fgOwner = dtb__1980; f_FGen_fgSelfLabel = dtb__1981; f_FGen_fgSelfLoop = dtb__1982; f_FGen_fgSelfParams = dtb__1983; f_FGen_fgSelfBinds = dtb__1984; f_FGen_fgRanges = dtb__1985; f_FGen_fgStatics = dtb__1986; f_FGen_fgKnown = dtb__1987; f_FGen_fgReenter = dtb__1988; f_FGen_fgDirtySlots = dtb__1989; f_FGen_fgFloatBinds = dtb__1990; f_FGen_fgFloatRegs = dtb__1991; f_FGen_fgFloatSlotRegs = dtb__1992; f_FGen_fgAllowDirty = dtb__1993; f_FGen_fgThreaded = dtb__1994; f_FGen_fgReads = dtb__1995; f_FGen_fgObsSites = dtb__1996; f_FGen_fgOwnerIdx = dtb__1997 } -> dtb__1976
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Target/Native/Module.vuna"
let v_fgLams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__1998; f_FGen_fgPool = dtb__1999; f_FGen_fgFloats = dtb__2000; f_FGen_fgSlots = dtb__2001; f_FGen_fgSlotCls = dtb__2002; f_FGen_fgFams = dtb__2003; f_FGen_fgNextSlot = dtb__2004; f_FGen_fgNextLabel = dtb__2005; f_FGen_fgLams = dtb__2006; f_FGen_fgTailRoom = dtb__2007; f_FGen_fgModule = dtb__2008; f_FGen_fgOwner = dtb__2009; f_FGen_fgSelfLabel = dtb__2010; f_FGen_fgSelfLoop = dtb__2011; f_FGen_fgSelfParams = dtb__2012; f_FGen_fgSelfBinds = dtb__2013; f_FGen_fgRanges = dtb__2014; f_FGen_fgStatics = dtb__2015; f_FGen_fgKnown = dtb__2016; f_FGen_fgReenter = dtb__2017; f_FGen_fgDirtySlots = dtb__2018; f_FGen_fgFloatBinds = dtb__2019; f_FGen_fgFloatRegs = dtb__2020; f_FGen_fgFloatSlotRegs = dtb__2021; f_FGen_fgAllowDirty = dtb__2022; f_FGen_fgThreaded = dtb__2023; f_FGen_fgReads = dtb__2024; f_FGen_fgObsSites = dtb__2025; f_FGen_fgOwnerIdx = dtb__2026 } -> dtb__2006
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Target/Native/Module.vuna"
let v_fgTailRoom = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2027; f_FGen_fgPool = dtb__2028; f_FGen_fgFloats = dtb__2029; f_FGen_fgSlots = dtb__2030; f_FGen_fgSlotCls = dtb__2031; f_FGen_fgFams = dtb__2032; f_FGen_fgNextSlot = dtb__2033; f_FGen_fgNextLabel = dtb__2034; f_FGen_fgLams = dtb__2035; f_FGen_fgTailRoom = dtb__2036; f_FGen_fgModule = dtb__2037; f_FGen_fgOwner = dtb__2038; f_FGen_fgSelfLabel = dtb__2039; f_FGen_fgSelfLoop = dtb__2040; f_FGen_fgSelfParams = dtb__2041; f_FGen_fgSelfBinds = dtb__2042; f_FGen_fgRanges = dtb__2043; f_FGen_fgStatics = dtb__2044; f_FGen_fgKnown = dtb__2045; f_FGen_fgReenter = dtb__2046; f_FGen_fgDirtySlots = dtb__2047; f_FGen_fgFloatBinds = dtb__2048; f_FGen_fgFloatRegs = dtb__2049; f_FGen_fgFloatSlotRegs = dtb__2050; f_FGen_fgAllowDirty = dtb__2051; f_FGen_fgThreaded = dtb__2052; f_FGen_fgReads = dtb__2053; f_FGen_fgObsSites = dtb__2054; f_FGen_fgOwnerIdx = dtb__2055 } -> dtb__2036
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vuna/Target/Native/Module.vuna"
let v_fgModule = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2056; f_FGen_fgPool = dtb__2057; f_FGen_fgFloats = dtb__2058; f_FGen_fgSlots = dtb__2059; f_FGen_fgSlotCls = dtb__2060; f_FGen_fgFams = dtb__2061; f_FGen_fgNextSlot = dtb__2062; f_FGen_fgNextLabel = dtb__2063; f_FGen_fgLams = dtb__2064; f_FGen_fgTailRoom = dtb__2065; f_FGen_fgModule = dtb__2066; f_FGen_fgOwner = dtb__2067; f_FGen_fgSelfLabel = dtb__2068; f_FGen_fgSelfLoop = dtb__2069; f_FGen_fgSelfParams = dtb__2070; f_FGen_fgSelfBinds = dtb__2071; f_FGen_fgRanges = dtb__2072; f_FGen_fgStatics = dtb__2073; f_FGen_fgKnown = dtb__2074; f_FGen_fgReenter = dtb__2075; f_FGen_fgDirtySlots = dtb__2076; f_FGen_fgFloatBinds = dtb__2077; f_FGen_fgFloatRegs = dtb__2078; f_FGen_fgFloatSlotRegs = dtb__2079; f_FGen_fgAllowDirty = dtb__2080; f_FGen_fgThreaded = dtb__2081; f_FGen_fgReads = dtb__2082; f_FGen_fgObsSites = dtb__2083; f_FGen_fgOwnerIdx = dtb__2084 } -> dtb__2066
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Target/Native/Module.vuna"
let v_fgOwner = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2085; f_FGen_fgPool = dtb__2086; f_FGen_fgFloats = dtb__2087; f_FGen_fgSlots = dtb__2088; f_FGen_fgSlotCls = dtb__2089; f_FGen_fgFams = dtb__2090; f_FGen_fgNextSlot = dtb__2091; f_FGen_fgNextLabel = dtb__2092; f_FGen_fgLams = dtb__2093; f_FGen_fgTailRoom = dtb__2094; f_FGen_fgModule = dtb__2095; f_FGen_fgOwner = dtb__2096; f_FGen_fgSelfLabel = dtb__2097; f_FGen_fgSelfLoop = dtb__2098; f_FGen_fgSelfParams = dtb__2099; f_FGen_fgSelfBinds = dtb__2100; f_FGen_fgRanges = dtb__2101; f_FGen_fgStatics = dtb__2102; f_FGen_fgKnown = dtb__2103; f_FGen_fgReenter = dtb__2104; f_FGen_fgDirtySlots = dtb__2105; f_FGen_fgFloatBinds = dtb__2106; f_FGen_fgFloatRegs = dtb__2107; f_FGen_fgFloatSlotRegs = dtb__2108; f_FGen_fgAllowDirty = dtb__2109; f_FGen_fgThreaded = dtb__2110; f_FGen_fgReads = dtb__2111; f_FGen_fgObsSites = dtb__2112; f_FGen_fgOwnerIdx = dtb__2113 } -> dtb__2096
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Target/Native/Module.vuna"
let v_fgSelfLabel = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2114; f_FGen_fgPool = dtb__2115; f_FGen_fgFloats = dtb__2116; f_FGen_fgSlots = dtb__2117; f_FGen_fgSlotCls = dtb__2118; f_FGen_fgFams = dtb__2119; f_FGen_fgNextSlot = dtb__2120; f_FGen_fgNextLabel = dtb__2121; f_FGen_fgLams = dtb__2122; f_FGen_fgTailRoom = dtb__2123; f_FGen_fgModule = dtb__2124; f_FGen_fgOwner = dtb__2125; f_FGen_fgSelfLabel = dtb__2126; f_FGen_fgSelfLoop = dtb__2127; f_FGen_fgSelfParams = dtb__2128; f_FGen_fgSelfBinds = dtb__2129; f_FGen_fgRanges = dtb__2130; f_FGen_fgStatics = dtb__2131; f_FGen_fgKnown = dtb__2132; f_FGen_fgReenter = dtb__2133; f_FGen_fgDirtySlots = dtb__2134; f_FGen_fgFloatBinds = dtb__2135; f_FGen_fgFloatRegs = dtb__2136; f_FGen_fgFloatSlotRegs = dtb__2137; f_FGen_fgAllowDirty = dtb__2138; f_FGen_fgThreaded = dtb__2139; f_FGen_fgReads = dtb__2140; f_FGen_fgObsSites = dtb__2141; f_FGen_fgOwnerIdx = dtb__2142 } -> dtb__2126
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Target/Native/Module.vuna"
let v_fgSelfLoop = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2143; f_FGen_fgPool = dtb__2144; f_FGen_fgFloats = dtb__2145; f_FGen_fgSlots = dtb__2146; f_FGen_fgSlotCls = dtb__2147; f_FGen_fgFams = dtb__2148; f_FGen_fgNextSlot = dtb__2149; f_FGen_fgNextLabel = dtb__2150; f_FGen_fgLams = dtb__2151; f_FGen_fgTailRoom = dtb__2152; f_FGen_fgModule = dtb__2153; f_FGen_fgOwner = dtb__2154; f_FGen_fgSelfLabel = dtb__2155; f_FGen_fgSelfLoop = dtb__2156; f_FGen_fgSelfParams = dtb__2157; f_FGen_fgSelfBinds = dtb__2158; f_FGen_fgRanges = dtb__2159; f_FGen_fgStatics = dtb__2160; f_FGen_fgKnown = dtb__2161; f_FGen_fgReenter = dtb__2162; f_FGen_fgDirtySlots = dtb__2163; f_FGen_fgFloatBinds = dtb__2164; f_FGen_fgFloatRegs = dtb__2165; f_FGen_fgFloatSlotRegs = dtb__2166; f_FGen_fgAllowDirty = dtb__2167; f_FGen_fgThreaded = dtb__2168; f_FGen_fgReads = dtb__2169; f_FGen_fgObsSites = dtb__2170; f_FGen_fgOwnerIdx = dtb__2171 } -> dtb__2156
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Target/Native/Module.vuna"
let v_fgSelfParams = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2172; f_FGen_fgPool = dtb__2173; f_FGen_fgFloats = dtb__2174; f_FGen_fgSlots = dtb__2175; f_FGen_fgSlotCls = dtb__2176; f_FGen_fgFams = dtb__2177; f_FGen_fgNextSlot = dtb__2178; f_FGen_fgNextLabel = dtb__2179; f_FGen_fgLams = dtb__2180; f_FGen_fgTailRoom = dtb__2181; f_FGen_fgModule = dtb__2182; f_FGen_fgOwner = dtb__2183; f_FGen_fgSelfLabel = dtb__2184; f_FGen_fgSelfLoop = dtb__2185; f_FGen_fgSelfParams = dtb__2186; f_FGen_fgSelfBinds = dtb__2187; f_FGen_fgRanges = dtb__2188; f_FGen_fgStatics = dtb__2189; f_FGen_fgKnown = dtb__2190; f_FGen_fgReenter = dtb__2191; f_FGen_fgDirtySlots = dtb__2192; f_FGen_fgFloatBinds = dtb__2193; f_FGen_fgFloatRegs = dtb__2194; f_FGen_fgFloatSlotRegs = dtb__2195; f_FGen_fgAllowDirty = dtb__2196; f_FGen_fgThreaded = dtb__2197; f_FGen_fgReads = dtb__2198; f_FGen_fgObsSites = dtb__2199; f_FGen_fgOwnerIdx = dtb__2200 } -> dtb__2186
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Target/Native/Module.vuna"
let v_fgSelfBinds = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2201; f_FGen_fgPool = dtb__2202; f_FGen_fgFloats = dtb__2203; f_FGen_fgSlots = dtb__2204; f_FGen_fgSlotCls = dtb__2205; f_FGen_fgFams = dtb__2206; f_FGen_fgNextSlot = dtb__2207; f_FGen_fgNextLabel = dtb__2208; f_FGen_fgLams = dtb__2209; f_FGen_fgTailRoom = dtb__2210; f_FGen_fgModule = dtb__2211; f_FGen_fgOwner = dtb__2212; f_FGen_fgSelfLabel = dtb__2213; f_FGen_fgSelfLoop = dtb__2214; f_FGen_fgSelfParams = dtb__2215; f_FGen_fgSelfBinds = dtb__2216; f_FGen_fgRanges = dtb__2217; f_FGen_fgStatics = dtb__2218; f_FGen_fgKnown = dtb__2219; f_FGen_fgReenter = dtb__2220; f_FGen_fgDirtySlots = dtb__2221; f_FGen_fgFloatBinds = dtb__2222; f_FGen_fgFloatRegs = dtb__2223; f_FGen_fgFloatSlotRegs = dtb__2224; f_FGen_fgAllowDirty = dtb__2225; f_FGen_fgThreaded = dtb__2226; f_FGen_fgReads = dtb__2227; f_FGen_fgObsSites = dtb__2228; f_FGen_fgOwnerIdx = dtb__2229 } -> dtb__2216
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Target/Native/Module.vuna"
let v_fgRanges = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2230; f_FGen_fgPool = dtb__2231; f_FGen_fgFloats = dtb__2232; f_FGen_fgSlots = dtb__2233; f_FGen_fgSlotCls = dtb__2234; f_FGen_fgFams = dtb__2235; f_FGen_fgNextSlot = dtb__2236; f_FGen_fgNextLabel = dtb__2237; f_FGen_fgLams = dtb__2238; f_FGen_fgTailRoom = dtb__2239; f_FGen_fgModule = dtb__2240; f_FGen_fgOwner = dtb__2241; f_FGen_fgSelfLabel = dtb__2242; f_FGen_fgSelfLoop = dtb__2243; f_FGen_fgSelfParams = dtb__2244; f_FGen_fgSelfBinds = dtb__2245; f_FGen_fgRanges = dtb__2246; f_FGen_fgStatics = dtb__2247; f_FGen_fgKnown = dtb__2248; f_FGen_fgReenter = dtb__2249; f_FGen_fgDirtySlots = dtb__2250; f_FGen_fgFloatBinds = dtb__2251; f_FGen_fgFloatRegs = dtb__2252; f_FGen_fgFloatSlotRegs = dtb__2253; f_FGen_fgAllowDirty = dtb__2254; f_FGen_fgThreaded = dtb__2255; f_FGen_fgReads = dtb__2256; f_FGen_fgObsSites = dtb__2257; f_FGen_fgOwnerIdx = dtb__2258 } -> dtb__2246
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vuna/Target/Native/Module.vuna"
let v_fgStatics = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2259; f_FGen_fgPool = dtb__2260; f_FGen_fgFloats = dtb__2261; f_FGen_fgSlots = dtb__2262; f_FGen_fgSlotCls = dtb__2263; f_FGen_fgFams = dtb__2264; f_FGen_fgNextSlot = dtb__2265; f_FGen_fgNextLabel = dtb__2266; f_FGen_fgLams = dtb__2267; f_FGen_fgTailRoom = dtb__2268; f_FGen_fgModule = dtb__2269; f_FGen_fgOwner = dtb__2270; f_FGen_fgSelfLabel = dtb__2271; f_FGen_fgSelfLoop = dtb__2272; f_FGen_fgSelfParams = dtb__2273; f_FGen_fgSelfBinds = dtb__2274; f_FGen_fgRanges = dtb__2275; f_FGen_fgStatics = dtb__2276; f_FGen_fgKnown = dtb__2277; f_FGen_fgReenter = dtb__2278; f_FGen_fgDirtySlots = dtb__2279; f_FGen_fgFloatBinds = dtb__2280; f_FGen_fgFloatRegs = dtb__2281; f_FGen_fgFloatSlotRegs = dtb__2282; f_FGen_fgAllowDirty = dtb__2283; f_FGen_fgThreaded = dtb__2284; f_FGen_fgReads = dtb__2285; f_FGen_fgObsSites = dtb__2286; f_FGen_fgOwnerIdx = dtb__2287 } -> dtb__2276
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Target/Native/Module.vuna"
let v_fgKnown = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2288; f_FGen_fgPool = dtb__2289; f_FGen_fgFloats = dtb__2290; f_FGen_fgSlots = dtb__2291; f_FGen_fgSlotCls = dtb__2292; f_FGen_fgFams = dtb__2293; f_FGen_fgNextSlot = dtb__2294; f_FGen_fgNextLabel = dtb__2295; f_FGen_fgLams = dtb__2296; f_FGen_fgTailRoom = dtb__2297; f_FGen_fgModule = dtb__2298; f_FGen_fgOwner = dtb__2299; f_FGen_fgSelfLabel = dtb__2300; f_FGen_fgSelfLoop = dtb__2301; f_FGen_fgSelfParams = dtb__2302; f_FGen_fgSelfBinds = dtb__2303; f_FGen_fgRanges = dtb__2304; f_FGen_fgStatics = dtb__2305; f_FGen_fgKnown = dtb__2306; f_FGen_fgReenter = dtb__2307; f_FGen_fgDirtySlots = dtb__2308; f_FGen_fgFloatBinds = dtb__2309; f_FGen_fgFloatRegs = dtb__2310; f_FGen_fgFloatSlotRegs = dtb__2311; f_FGen_fgAllowDirty = dtb__2312; f_FGen_fgThreaded = dtb__2313; f_FGen_fgReads = dtb__2314; f_FGen_fgObsSites = dtb__2315; f_FGen_fgOwnerIdx = dtb__2316 } -> dtb__2306
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Target/Native/Module.vuna"
let v_fgReenter = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2317; f_FGen_fgPool = dtb__2318; f_FGen_fgFloats = dtb__2319; f_FGen_fgSlots = dtb__2320; f_FGen_fgSlotCls = dtb__2321; f_FGen_fgFams = dtb__2322; f_FGen_fgNextSlot = dtb__2323; f_FGen_fgNextLabel = dtb__2324; f_FGen_fgLams = dtb__2325; f_FGen_fgTailRoom = dtb__2326; f_FGen_fgModule = dtb__2327; f_FGen_fgOwner = dtb__2328; f_FGen_fgSelfLabel = dtb__2329; f_FGen_fgSelfLoop = dtb__2330; f_FGen_fgSelfParams = dtb__2331; f_FGen_fgSelfBinds = dtb__2332; f_FGen_fgRanges = dtb__2333; f_FGen_fgStatics = dtb__2334; f_FGen_fgKnown = dtb__2335; f_FGen_fgReenter = dtb__2336; f_FGen_fgDirtySlots = dtb__2337; f_FGen_fgFloatBinds = dtb__2338; f_FGen_fgFloatRegs = dtb__2339; f_FGen_fgFloatSlotRegs = dtb__2340; f_FGen_fgAllowDirty = dtb__2341; f_FGen_fgThreaded = dtb__2342; f_FGen_fgReads = dtb__2343; f_FGen_fgObsSites = dtb__2344; f_FGen_fgOwnerIdx = dtb__2345 } -> dtb__2336
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Target/Native/Module.vuna"
let v_fgDirtySlots = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2346; f_FGen_fgPool = dtb__2347; f_FGen_fgFloats = dtb__2348; f_FGen_fgSlots = dtb__2349; f_FGen_fgSlotCls = dtb__2350; f_FGen_fgFams = dtb__2351; f_FGen_fgNextSlot = dtb__2352; f_FGen_fgNextLabel = dtb__2353; f_FGen_fgLams = dtb__2354; f_FGen_fgTailRoom = dtb__2355; f_FGen_fgModule = dtb__2356; f_FGen_fgOwner = dtb__2357; f_FGen_fgSelfLabel = dtb__2358; f_FGen_fgSelfLoop = dtb__2359; f_FGen_fgSelfParams = dtb__2360; f_FGen_fgSelfBinds = dtb__2361; f_FGen_fgRanges = dtb__2362; f_FGen_fgStatics = dtb__2363; f_FGen_fgKnown = dtb__2364; f_FGen_fgReenter = dtb__2365; f_FGen_fgDirtySlots = dtb__2366; f_FGen_fgFloatBinds = dtb__2367; f_FGen_fgFloatRegs = dtb__2368; f_FGen_fgFloatSlotRegs = dtb__2369; f_FGen_fgAllowDirty = dtb__2370; f_FGen_fgThreaded = dtb__2371; f_FGen_fgReads = dtb__2372; f_FGen_fgObsSites = dtb__2373; f_FGen_fgOwnerIdx = dtb__2374 } -> dtb__2366
  | _ -> failwith "DT: impossible branch"
))

# 168 "Vuna/Target/Native/Module.vuna"
let v_fgFloatBinds = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2375; f_FGen_fgPool = dtb__2376; f_FGen_fgFloats = dtb__2377; f_FGen_fgSlots = dtb__2378; f_FGen_fgSlotCls = dtb__2379; f_FGen_fgFams = dtb__2380; f_FGen_fgNextSlot = dtb__2381; f_FGen_fgNextLabel = dtb__2382; f_FGen_fgLams = dtb__2383; f_FGen_fgTailRoom = dtb__2384; f_FGen_fgModule = dtb__2385; f_FGen_fgOwner = dtb__2386; f_FGen_fgSelfLabel = dtb__2387; f_FGen_fgSelfLoop = dtb__2388; f_FGen_fgSelfParams = dtb__2389; f_FGen_fgSelfBinds = dtb__2390; f_FGen_fgRanges = dtb__2391; f_FGen_fgStatics = dtb__2392; f_FGen_fgKnown = dtb__2393; f_FGen_fgReenter = dtb__2394; f_FGen_fgDirtySlots = dtb__2395; f_FGen_fgFloatBinds = dtb__2396; f_FGen_fgFloatRegs = dtb__2397; f_FGen_fgFloatSlotRegs = dtb__2398; f_FGen_fgAllowDirty = dtb__2399; f_FGen_fgThreaded = dtb__2400; f_FGen_fgReads = dtb__2401; f_FGen_fgObsSites = dtb__2402; f_FGen_fgOwnerIdx = dtb__2403 } -> dtb__2396
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Target/Native/Module.vuna"
let v_fgFloatRegs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2404; f_FGen_fgPool = dtb__2405; f_FGen_fgFloats = dtb__2406; f_FGen_fgSlots = dtb__2407; f_FGen_fgSlotCls = dtb__2408; f_FGen_fgFams = dtb__2409; f_FGen_fgNextSlot = dtb__2410; f_FGen_fgNextLabel = dtb__2411; f_FGen_fgLams = dtb__2412; f_FGen_fgTailRoom = dtb__2413; f_FGen_fgModule = dtb__2414; f_FGen_fgOwner = dtb__2415; f_FGen_fgSelfLabel = dtb__2416; f_FGen_fgSelfLoop = dtb__2417; f_FGen_fgSelfParams = dtb__2418; f_FGen_fgSelfBinds = dtb__2419; f_FGen_fgRanges = dtb__2420; f_FGen_fgStatics = dtb__2421; f_FGen_fgKnown = dtb__2422; f_FGen_fgReenter = dtb__2423; f_FGen_fgDirtySlots = dtb__2424; f_FGen_fgFloatBinds = dtb__2425; f_FGen_fgFloatRegs = dtb__2426; f_FGen_fgFloatSlotRegs = dtb__2427; f_FGen_fgAllowDirty = dtb__2428; f_FGen_fgThreaded = dtb__2429; f_FGen_fgReads = dtb__2430; f_FGen_fgObsSites = dtb__2431; f_FGen_fgOwnerIdx = dtb__2432 } -> dtb__2426
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Target/Native/Module.vuna"
let v_fgFloatSlotRegs = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2433; f_FGen_fgPool = dtb__2434; f_FGen_fgFloats = dtb__2435; f_FGen_fgSlots = dtb__2436; f_FGen_fgSlotCls = dtb__2437; f_FGen_fgFams = dtb__2438; f_FGen_fgNextSlot = dtb__2439; f_FGen_fgNextLabel = dtb__2440; f_FGen_fgLams = dtb__2441; f_FGen_fgTailRoom = dtb__2442; f_FGen_fgModule = dtb__2443; f_FGen_fgOwner = dtb__2444; f_FGen_fgSelfLabel = dtb__2445; f_FGen_fgSelfLoop = dtb__2446; f_FGen_fgSelfParams = dtb__2447; f_FGen_fgSelfBinds = dtb__2448; f_FGen_fgRanges = dtb__2449; f_FGen_fgStatics = dtb__2450; f_FGen_fgKnown = dtb__2451; f_FGen_fgReenter = dtb__2452; f_FGen_fgDirtySlots = dtb__2453; f_FGen_fgFloatBinds = dtb__2454; f_FGen_fgFloatRegs = dtb__2455; f_FGen_fgFloatSlotRegs = dtb__2456; f_FGen_fgAllowDirty = dtb__2457; f_FGen_fgThreaded = dtb__2458; f_FGen_fgReads = dtb__2459; f_FGen_fgObsSites = dtb__2460; f_FGen_fgOwnerIdx = dtb__2461 } -> dtb__2456
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vuna/Target/Native/Module.vuna"
let v_fgAllowDirty = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2462; f_FGen_fgPool = dtb__2463; f_FGen_fgFloats = dtb__2464; f_FGen_fgSlots = dtb__2465; f_FGen_fgSlotCls = dtb__2466; f_FGen_fgFams = dtb__2467; f_FGen_fgNextSlot = dtb__2468; f_FGen_fgNextLabel = dtb__2469; f_FGen_fgLams = dtb__2470; f_FGen_fgTailRoom = dtb__2471; f_FGen_fgModule = dtb__2472; f_FGen_fgOwner = dtb__2473; f_FGen_fgSelfLabel = dtb__2474; f_FGen_fgSelfLoop = dtb__2475; f_FGen_fgSelfParams = dtb__2476; f_FGen_fgSelfBinds = dtb__2477; f_FGen_fgRanges = dtb__2478; f_FGen_fgStatics = dtb__2479; f_FGen_fgKnown = dtb__2480; f_FGen_fgReenter = dtb__2481; f_FGen_fgDirtySlots = dtb__2482; f_FGen_fgFloatBinds = dtb__2483; f_FGen_fgFloatRegs = dtb__2484; f_FGen_fgFloatSlotRegs = dtb__2485; f_FGen_fgAllowDirty = dtb__2486; f_FGen_fgThreaded = dtb__2487; f_FGen_fgReads = dtb__2488; f_FGen_fgObsSites = dtb__2489; f_FGen_fgOwnerIdx = dtb__2490 } -> dtb__2486
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Target/Native/Module.vuna"
let v_fgThreaded = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2491; f_FGen_fgPool = dtb__2492; f_FGen_fgFloats = dtb__2493; f_FGen_fgSlots = dtb__2494; f_FGen_fgSlotCls = dtb__2495; f_FGen_fgFams = dtb__2496; f_FGen_fgNextSlot = dtb__2497; f_FGen_fgNextLabel = dtb__2498; f_FGen_fgLams = dtb__2499; f_FGen_fgTailRoom = dtb__2500; f_FGen_fgModule = dtb__2501; f_FGen_fgOwner = dtb__2502; f_FGen_fgSelfLabel = dtb__2503; f_FGen_fgSelfLoop = dtb__2504; f_FGen_fgSelfParams = dtb__2505; f_FGen_fgSelfBinds = dtb__2506; f_FGen_fgRanges = dtb__2507; f_FGen_fgStatics = dtb__2508; f_FGen_fgKnown = dtb__2509; f_FGen_fgReenter = dtb__2510; f_FGen_fgDirtySlots = dtb__2511; f_FGen_fgFloatBinds = dtb__2512; f_FGen_fgFloatRegs = dtb__2513; f_FGen_fgFloatSlotRegs = dtb__2514; f_FGen_fgAllowDirty = dtb__2515; f_FGen_fgThreaded = dtb__2516; f_FGen_fgReads = dtb__2517; f_FGen_fgObsSites = dtb__2518; f_FGen_fgOwnerIdx = dtb__2519 } -> dtb__2516
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Target/Native/Module.vuna"
let v_fgReads = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2520; f_FGen_fgPool = dtb__2521; f_FGen_fgFloats = dtb__2522; f_FGen_fgSlots = dtb__2523; f_FGen_fgSlotCls = dtb__2524; f_FGen_fgFams = dtb__2525; f_FGen_fgNextSlot = dtb__2526; f_FGen_fgNextLabel = dtb__2527; f_FGen_fgLams = dtb__2528; f_FGen_fgTailRoom = dtb__2529; f_FGen_fgModule = dtb__2530; f_FGen_fgOwner = dtb__2531; f_FGen_fgSelfLabel = dtb__2532; f_FGen_fgSelfLoop = dtb__2533; f_FGen_fgSelfParams = dtb__2534; f_FGen_fgSelfBinds = dtb__2535; f_FGen_fgRanges = dtb__2536; f_FGen_fgStatics = dtb__2537; f_FGen_fgKnown = dtb__2538; f_FGen_fgReenter = dtb__2539; f_FGen_fgDirtySlots = dtb__2540; f_FGen_fgFloatBinds = dtb__2541; f_FGen_fgFloatRegs = dtb__2542; f_FGen_fgFloatSlotRegs = dtb__2543; f_FGen_fgAllowDirty = dtb__2544; f_FGen_fgThreaded = dtb__2545; f_FGen_fgReads = dtb__2546; f_FGen_fgObsSites = dtb__2547; f_FGen_fgOwnerIdx = dtb__2548 } -> dtb__2546
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Target/Native/Module.vuna"
let v_fgObsSites = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2549; f_FGen_fgPool = dtb__2550; f_FGen_fgFloats = dtb__2551; f_FGen_fgSlots = dtb__2552; f_FGen_fgSlotCls = dtb__2553; f_FGen_fgFams = dtb__2554; f_FGen_fgNextSlot = dtb__2555; f_FGen_fgNextLabel = dtb__2556; f_FGen_fgLams = dtb__2557; f_FGen_fgTailRoom = dtb__2558; f_FGen_fgModule = dtb__2559; f_FGen_fgOwner = dtb__2560; f_FGen_fgSelfLabel = dtb__2561; f_FGen_fgSelfLoop = dtb__2562; f_FGen_fgSelfParams = dtb__2563; f_FGen_fgSelfBinds = dtb__2564; f_FGen_fgRanges = dtb__2565; f_FGen_fgStatics = dtb__2566; f_FGen_fgKnown = dtb__2567; f_FGen_fgReenter = dtb__2568; f_FGen_fgDirtySlots = dtb__2569; f_FGen_fgFloatBinds = dtb__2570; f_FGen_fgFloatRegs = dtb__2571; f_FGen_fgFloatSlotRegs = dtb__2572; f_FGen_fgAllowDirty = dtb__2573; f_FGen_fgThreaded = dtb__2574; f_FGen_fgReads = dtb__2575; f_FGen_fgObsSites = dtb__2576; f_FGen_fgOwnerIdx = dtb__2577 } -> dtb__2576
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Target/Native/Module.vuna"
let v_fgOwnerIdx = (fun (p : t_FGen) -> (match p with
  | { f_FGen_fgDefs = dtb__2578; f_FGen_fgPool = dtb__2579; f_FGen_fgFloats = dtb__2580; f_FGen_fgSlots = dtb__2581; f_FGen_fgSlotCls = dtb__2582; f_FGen_fgFams = dtb__2583; f_FGen_fgNextSlot = dtb__2584; f_FGen_fgNextLabel = dtb__2585; f_FGen_fgLams = dtb__2586; f_FGen_fgTailRoom = dtb__2587; f_FGen_fgModule = dtb__2588; f_FGen_fgOwner = dtb__2589; f_FGen_fgSelfLabel = dtb__2590; f_FGen_fgSelfLoop = dtb__2591; f_FGen_fgSelfParams = dtb__2592; f_FGen_fgSelfBinds = dtb__2593; f_FGen_fgRanges = dtb__2594; f_FGen_fgStatics = dtb__2595; f_FGen_fgKnown = dtb__2596; f_FGen_fgReenter = dtb__2597; f_FGen_fgDirtySlots = dtb__2598; f_FGen_fgFloatBinds = dtb__2599; f_FGen_fgFloatRegs = dtb__2600; f_FGen_fgFloatSlotRegs = dtb__2601; f_FGen_fgAllowDirty = dtb__2602; f_FGen_fgThreaded = dtb__2603; f_FGen_fgReads = dtb__2604; f_FGen_fgObsSites = dtb__2605; f_FGen_fgOwnerIdx = dtb__2606 } -> dtb__2606
  | _ -> failwith "DT: impossible branch"
))

# 809 "Vuna/Target/Native/Module.vuna"
let v_saInstrs = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2607; f_SelfArgs_saState = dtb__2608; f_SelfArgs_saPending = dtb__2609 } -> dtb__2607
  | _ -> failwith "DT: impossible branch"
))

# 810 "Vuna/Target/Native/Module.vuna"
let v_saState = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2610; f_SelfArgs_saState = dtb__2611; f_SelfArgs_saPending = dtb__2612 } -> dtb__2611
  | _ -> failwith "DT: impossible branch"
))

# 811 "Vuna/Target/Native/Module.vuna"
let v_saPending = (fun (p : t_SelfArgs) -> (match p with
  | { f_SelfArgs_saInstrs = dtb__2613; f_SelfArgs_saState = dtb__2614; f_SelfArgs_saPending = dtb__2615 } -> dtb__2615
  | _ -> failwith "DT: impossible branch"
))

# 2819 "Vuna/Target/Native/Module.vuna"
let v_swScrut = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2616; f_SwitchPlan_swAlts = dtb__2617; f_SwitchPlan_swFallback = dtb__2618 } -> dtb__2616
  | _ -> failwith "DT: impossible branch"
))

# 2820 "Vuna/Target/Native/Module.vuna"
let v_swAlts = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2619; f_SwitchPlan_swAlts = dtb__2620; f_SwitchPlan_swFallback = dtb__2621 } -> dtb__2620
  | _ -> failwith "DT: impossible branch"
))

# 2821 "Vuna/Target/Native/Module.vuna"
let v_swFallback = (fun (p : t_SwitchPlan) -> (match p with
  | { f_SwitchPlan_swScrut = dtb__2622; f_SwitchPlan_swAlts = dtb__2623; f_SwitchPlan_swFallback = dtb__2624 } -> dtb__2624
  | _ -> failwith "DT: impossible branch"
))

# 3748 "Vuna/Target/Native/Module.vuna"
let v_lrCond = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2625; f_LoopRot_lrBody = dtb__2626; f_LoopRot_lrExit = dtb__2627; f_LoopRot_lrBodyIsElse = dtb__2628 } -> dtb__2625
  | _ -> failwith "DT: impossible branch"
))

# 3749 "Vuna/Target/Native/Module.vuna"
let v_lrBody = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2629; f_LoopRot_lrBody = dtb__2630; f_LoopRot_lrExit = dtb__2631; f_LoopRot_lrBodyIsElse = dtb__2632 } -> dtb__2630
  | _ -> failwith "DT: impossible branch"
))

# 3750 "Vuna/Target/Native/Module.vuna"
let v_lrExit = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2633; f_LoopRot_lrBody = dtb__2634; f_LoopRot_lrExit = dtb__2635; f_LoopRot_lrBodyIsElse = dtb__2636 } -> dtb__2635
  | _ -> failwith "DT: impossible branch"
))

# 3751 "Vuna/Target/Native/Module.vuna"
let v_lrBodyIsElse = (fun (p : t_LoopRot) -> (match p with
  | { f_LoopRot_lrCond = dtb__2637; f_LoopRot_lrBody = dtb__2638; f_LoopRot_lrExit = dtb__2639; f_LoopRot_lrBodyIsElse = dtb__2640 } -> dtb__2640
  | _ -> failwith "DT: impossible branch"
))

# 4132 "Vuna/Target/Native/Module.vuna"
let v_inHeap = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2641; f_InitNeeds_inStack = dtb__2642; f_InitNeeds_inCpus = dtb__2643; f_InitNeeds_inThreads = dtb__2644; f_InitNeeds_inScratch = dtb__2645; f_InitNeeds_inClock = dtb__2646 } -> dtb__2641
  | _ -> failwith "DT: impossible branch"
))

# 4133 "Vuna/Target/Native/Module.vuna"
let v_inStack = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2647; f_InitNeeds_inStack = dtb__2648; f_InitNeeds_inCpus = dtb__2649; f_InitNeeds_inThreads = dtb__2650; f_InitNeeds_inScratch = dtb__2651; f_InitNeeds_inClock = dtb__2652 } -> dtb__2648
  | _ -> failwith "DT: impossible branch"
))

# 4134 "Vuna/Target/Native/Module.vuna"
let v_inCpus = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2653; f_InitNeeds_inStack = dtb__2654; f_InitNeeds_inCpus = dtb__2655; f_InitNeeds_inThreads = dtb__2656; f_InitNeeds_inScratch = dtb__2657; f_InitNeeds_inClock = dtb__2658 } -> dtb__2655
  | _ -> failwith "DT: impossible branch"
))

# 4135 "Vuna/Target/Native/Module.vuna"
let v_inThreads = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2659; f_InitNeeds_inStack = dtb__2660; f_InitNeeds_inCpus = dtb__2661; f_InitNeeds_inThreads = dtb__2662; f_InitNeeds_inScratch = dtb__2663; f_InitNeeds_inClock = dtb__2664 } -> dtb__2662
  | _ -> failwith "DT: impossible branch"
))

# 4136 "Vuna/Target/Native/Module.vuna"
let v_inScratch = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2665; f_InitNeeds_inStack = dtb__2666; f_InitNeeds_inCpus = dtb__2667; f_InitNeeds_inThreads = dtb__2668; f_InitNeeds_inScratch = dtb__2669; f_InitNeeds_inClock = dtb__2670 } -> dtb__2669
  | _ -> failwith "DT: impossible branch"
))

# 4137 "Vuna/Target/Native/Module.vuna"
let v_inClock = (fun (p : t_InitNeeds) -> (match p with
  | { f_InitNeeds_inHeap = dtb__2671; f_InitNeeds_inStack = dtb__2672; f_InitNeeds_inCpus = dtb__2673; f_InitNeeds_inThreads = dtb__2674; f_InitNeeds_inScratch = dtb__2675; f_InitNeeds_inClock = dtb__2676 } -> dtb__2676
  | _ -> failwith "DT: impossible branch"
))

# 4498 "Vuna/Target/Native/Module.vuna"
let v_nlNilTag = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2677; f_NListDesc_nlConsTag = dtb__2678; f_NListDesc_nlConsFields = dtb__2679; f_NListDesc_nlMaxArity = dtb__2680 } -> dtb__2677
  | _ -> failwith "DT: impossible branch"
))

# 4499 "Vuna/Target/Native/Module.vuna"
let v_nlConsTag = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2681; f_NListDesc_nlConsTag = dtb__2682; f_NListDesc_nlConsFields = dtb__2683; f_NListDesc_nlMaxArity = dtb__2684 } -> dtb__2682
  | _ -> failwith "DT: impossible branch"
))

# 4500 "Vuna/Target/Native/Module.vuna"
let v_nlConsFields = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2685; f_NListDesc_nlConsTag = dtb__2686; f_NListDesc_nlConsFields = dtb__2687; f_NListDesc_nlMaxArity = dtb__2688 } -> dtb__2687
  | _ -> failwith "DT: impossible branch"
))

# 4501 "Vuna/Target/Native/Module.vuna"
let v_nlMaxArity = (fun (p : t_NListDesc) -> (match p with
  | { f_NListDesc_nlNilTag = dtb__2689; f_NListDesc_nlConsTag = dtb__2690; f_NListDesc_nlConsFields = dtb__2691; f_NListDesc_nlMaxArity = dtb__2692 } -> dtb__2692
  | _ -> failwith "DT: impossible branch"
))

# 5001 "Vuna/Target/Native/Module.vuna"
let v_nsDefs = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2693; f_NativeState_nsRecNames = dtb__2694; f_NativeState_nsChanged = dtb__2695; f_NativeState_nsAccNames = dtb__2696; f_NativeState_nsPruned = dtb__2697; f_NativeState_nsAliased = dtb__2698 } -> dtb__2693
  | _ -> failwith "DT: impossible branch"
))

# 5002 "Vuna/Target/Native/Module.vuna"
let v_nsRecNames = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2699; f_NativeState_nsRecNames = dtb__2700; f_NativeState_nsChanged = dtb__2701; f_NativeState_nsAccNames = dtb__2702; f_NativeState_nsPruned = dtb__2703; f_NativeState_nsAliased = dtb__2704 } -> dtb__2700
  | _ -> failwith "DT: impossible branch"
))

# 5003 "Vuna/Target/Native/Module.vuna"
let v_nsChanged = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2705; f_NativeState_nsRecNames = dtb__2706; f_NativeState_nsChanged = dtb__2707; f_NativeState_nsAccNames = dtb__2708; f_NativeState_nsPruned = dtb__2709; f_NativeState_nsAliased = dtb__2710 } -> dtb__2707
  | _ -> failwith "DT: impossible branch"
))

# 5004 "Vuna/Target/Native/Module.vuna"
let v_nsAccNames = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2711; f_NativeState_nsRecNames = dtb__2712; f_NativeState_nsChanged = dtb__2713; f_NativeState_nsAccNames = dtb__2714; f_NativeState_nsPruned = dtb__2715; f_NativeState_nsAliased = dtb__2716 } -> dtb__2714
  | _ -> failwith "DT: impossible branch"
))

# 5005 "Vuna/Target/Native/Module.vuna"
let v_nsPruned = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2717; f_NativeState_nsRecNames = dtb__2718; f_NativeState_nsChanged = dtb__2719; f_NativeState_nsAccNames = dtb__2720; f_NativeState_nsPruned = dtb__2721; f_NativeState_nsAliased = dtb__2722 } -> dtb__2721
  | _ -> failwith "DT: impossible branch"
))

# 5006 "Vuna/Target/Native/Module.vuna"
let v_nsAliased = (fun (p : t_NativeState) -> (match p with
  | { f_NativeState_nsDefs = dtb__2723; f_NativeState_nsRecNames = dtb__2724; f_NativeState_nsChanged = dtb__2725; f_NativeState_nsAccNames = dtb__2726; f_NativeState_nsPruned = dtb__2727; f_NativeState_nsAliased = dtb__2728 } -> dtb__2728
  | _ -> failwith "DT: impossible branch"
))
