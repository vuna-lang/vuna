open Vuna_runtime
type t_RegPlan = { f_RegPlan_rpBody : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List; f_RegPlan_rpSaved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List }
and t_SpillSpan = { f_SpillSpan_ssReg : Vuna_dTarget_dNative_dModel.t_Reg; f_SpillSpan_ssStart : int; f_SpillSpan_ssEnd : int }
and t_ThrDisp = { f_ThrDisp_tdReg : Vuna_dTarget_dNative_dModel.t_Reg; f_ThrDisp_tdHi : int; f_ThrDisp_tdFall : string; f_ThrDisp_tdTable : string }
and t_ThrGuard = { f_ThrGuard_tgLabel : string; f_ThrGuard_tgTest : Vuna_dTarget_dNative_dModel.t_Instr; f_ThrGuard_tgCc : string; f_ThrGuard_tgTarget : string }
and t_SelMatch = { f_SelMatch_smMiddle : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List; f_SelMatch_smBound : Vuna_dTarget_dNative_dModel.t_Operand; f_SelMatch_smCc : string; f_SelMatch_smLabel : string; f_SelMatch_smSlow : Vuna_dTarget_dNative_dModel.t_Operand; f_SelMatch_smDst : Vuna_dTarget_dNative_dModel.t_Reg; f_SelMatch_smAfter : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List }

# 41 "app/Vuna/Target/Native/Regs.vuna"
let v_maxPromoted = 5

# 48 "app/Vuna/Target/Native/Regs.vuna"
let v_maxExtraPromoted = 2

# 51 "app/Vuna/Target/Native/Regs.vuna"
let v_extraPromotableRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))

# 55 "app/Vuna/Target/Native/Regs.vuna"
let v_promotableRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rbx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R12, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R13, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R14, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R15, Core.C_List_Nil))))))))))

# 66 "app/Vuna/Target/Native/Regs.vuna"
let v_slotOffOf = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__0, dtb__1) -> (match dtb__0 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (B_dData_dMaybe.C_Maybe_Just (dtb__1))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 70 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectMaybe = (fun (mc0 : int B_dData_dMaybe.t_Maybe Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (Core.C_List__x58__x58_ (dtb__4, (v_collectMaybe dtb__3)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectMaybe dtb__3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 77 "app/Vuna/Target/Native/Regs.vuna"
let v_instrSlotOffs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__5, dtb__6) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__5), Core.C_List_Nil)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__7, dtb__8) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__8), Core.C_List_Nil)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__9, dtb__10, dtb__11) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__11), Core.C_List_Nil)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__12, dtb__13) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__12), (Core.C_List__x58__x58_ ((v_slotOffOf dtb__13), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__14, dtb__15, dtb__16) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__16), Core.C_List_Nil)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__17, dtb__18) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__18), Core.C_List_Nil)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__19, dtb__20) -> (v_collectMaybe (Core.C_List__x58__x58_ ((v_slotOffOf dtb__19), (Core.C_List__x58__x58_ ((v_slotOffOf dtb__20), Core.C_List_Nil)))))
  | _ -> Core.C_List_Nil
))

# 93 "app/Vuna/Target/Native/Regs.vuna"
let v_scoreBump = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (off : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) (dtb__21 + 1)) tbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) 1) tbl)
  | _ -> failwith "DT: impossible branch"
))

# 89 "app/Vuna/Target/Native/Regs.vuna"
let v_slotScoresOf = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, int) B_dContainer_dHashMap.t_HashMap) (off : int) -> ((v_scoreBump acc) off))) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) Core.C_List_Nil)) ((B_dData_dList.v_concatMap v_instrSlotOffs) instrs)))

# 99 "app/Vuna/Target/Native/Regs.vuna"
let v_slotScoreOf = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (off : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> dtb__22
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 119 "app/Vuna/Target/Native/Regs.vuna"
let rec v_bestOf = (fun (mc0 : int Core.t_List) (mc1 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc2 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (let score = ((v_slotScoreOf mc1) dtb__23) in (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_bestOf dtb__24) mc1) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = score })))
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (if (score > (B_dData_dTuple_dOps.v_secondOf dtb__25)) then (((v_bestOf dtb__24) mc1) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = score }))) else (((v_bestOf dtb__24) mc1) mc2))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 129 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_withoutInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (mc0 = dtb__26) then dtb__27 else (Core.C_List__x58__x58_ (dtb__26, ((v_withoutInt mc0) dtb__27))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 106 "app/Vuna/Target/Native/Regs.vuna"
let rec v_pickTop = (fun (k : int) (candidates : int Core.t_List) (scores : (int, int) B_dContainer_dHashMap.t_HashMap) -> (if (k <= 0) then Core.C_List_Nil else (match (((v_bestOf candidates) scores) B_dData_dMaybe.C_Maybe_Nothing) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (let slot = (B_dData_dTuple_dOps.v_firstOf dtb__28) in (let score = (B_dData_dTuple_dOps.v_secondOf dtb__28) in (if (score <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (slot, (((v_pickTop (k - 1)) ((v_withoutInt slot) candidates)) scores))))))
  | _ -> failwith "DT: impossible branch"
)))

# 136 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupSlot = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__29) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__29))) else ((v_lookupSlot mc0) dtb__30))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 140 "app/Vuna/Target/Native/Regs.vuna"
let v_substOperand = (fun (reps : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (op : Vuna_dTarget_dNative_dModel.t_Operand) -> (match (v_slotOffOf op) with
  | B_dData_dMaybe.C_Maybe_Nothing -> op
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match ((v_lookupSlot dtb__31) reps) with
  | B_dData_dMaybe.C_Maybe_Nothing -> op
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__32))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 150 "app/Vuna/Target/Native/Regs.vuna"
let v_mapValueOperands = (fun (mc0 : (Vuna_dTarget_dNative_dModel.t_Operand) -> Vuna_dTarget_dNative_dModel.t_Operand) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__33, dtb__34) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((mc0 dtb__33), dtb__34))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__35, dtb__36) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__35, (mc0 dtb__36)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__37, dtb__38, dtb__39) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__37, dtb__38, (mc0 dtb__39)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__40, dtb__41) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((mc0 dtb__40), (mc0 dtb__41)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__42, dtb__43, dtb__44) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__42, dtb__43, (mc0 dtb__44)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__45, dtb__46) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__45, (mc0 dtb__46)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__47, dtb__48) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((mc0 dtb__47), (mc0 dtb__48)))
  | _ -> mc1
))

# 169 "app/Vuna/Target/Native/Regs.vuna"
let v_isScratchReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 172 "app/Vuna/Target/Native/Regs.vuna"
let v_isPromotedReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rbx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R12)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R13)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R14)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R15)))

# 180 "app/Vuna/Target/Native/Regs.vuna"
let v_blockBoundary = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__49) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__50) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__51, dtb__52) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__53) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__54) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__55) -> true
  | _ -> false
))

# 190 "app/Vuna/Target/Native/Regs.vuna"
let v_operandUsesReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__56, dtb__57, dtb__58) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__56) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__57))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__59, dtb__60) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__59)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__61) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__61)
  | _ -> false
))

# 196 "app/Vuna/Target/Native/Regs.vuna"
let v_replaceOperandReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc2 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__62, dtb__63, dtb__64) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__62) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (mc1, dtb__63, dtb__64)) else (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__63) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__62, mc1, dtb__64)) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__62, dtb__63, dtb__64))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__65, dtb__66) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__65) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (mc1, dtb__66)) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__65, dtb__66)))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__67) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__67) then (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)) else (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__67)))
  | _ -> mc2
))

# 205 "app/Vuna/Target/Native/Regs.vuna"
let v_replaceReg = (fun (s : Vuna_dTarget_dNative_dModel.t_Reg) (src : Vuna_dTarget_dNative_dModel.t_Reg) (x : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg s) x) then src else x))

# 208 "app/Vuna/Target/Native/Regs.vuna"
let v_replaceInstrReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc2 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__68) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned ((((v_replaceReg mc0) mc1) dtb__68)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__69) -> (Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned ((((v_replaceReg mc0) mc1) dtb__69)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__70) -> (Vuna_dTarget_dNative_dModel.C_Instr_IDiv ((((v_replaceReg mc0) mc1) dtb__70)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__71, dtb__72) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp ((((v_replaceOperandReg mc0) mc1) dtb__71), (((v_replaceReg mc0) mc1) dtb__72)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__73, dtb__74) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp ((((v_replaceOperandReg mc0) mc1) dtb__73), dtb__74))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__75, dtb__76) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovFsStore (dtb__75, (((v_replaceReg mc0) mc1) dtb__76)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__77) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 ((((v_replaceOperandReg mc0) mc1) dtb__77)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__78) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 ((((v_replaceOperandReg mc0) mc1) dtb__78)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__79) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 ((((v_replaceOperandReg mc0) mc1) dtb__79)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__80, dtb__81) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockBts ((((v_replaceOperandReg mc0) mc1) dtb__80), dtb__81))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__82, dtb__83) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 ((((v_replaceOperandReg mc0) mc1) dtb__82), (((v_replaceReg mc0) mc1) dtb__83)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__84, dtb__85) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 ((((v_replaceOperandReg mc0) mc1) dtb__84), (((v_replaceReg mc0) mc1) dtb__85)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__86, dtb__87) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 ((((v_replaceOperandReg mc0) mc1) dtb__86), (((v_replaceReg mc0) mc1) dtb__87)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__88, dtb__89) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 ((((v_replaceOperandReg mc0) mc1) dtb__88), (((v_replaceReg mc0) mc1) dtb__89)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__90, dtb__91) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 ((((v_replaceOperandReg mc0) mc1) dtb__90), dtb__91))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__92, dtb__93) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem ((((v_replaceOperandReg mc0) mc1) dtb__92), (((v_replaceReg mc0) mc1) dtb__93)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__94, dtb__95) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__94, (((v_replaceOperandReg mc0) mc1) dtb__95)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__96, dtb__97) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((((v_replaceOperandReg mc0) mc1) dtb__96), dtb__97))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__98, dtb__99) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__98, (((v_replaceOperandReg mc0) mc1) dtb__99)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__100, dtb__101, dtb__102) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__100, dtb__101, (((v_replaceOperandReg mc0) mc1) dtb__102)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__103, dtb__104) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((((v_replaceOperandReg mc0) mc1) dtb__103), (((v_replaceOperandReg mc0) mc1) dtb__104)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__105, dtb__106, dtb__107) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__105, dtb__106, (((v_replaceOperandReg mc0) mc1) dtb__107)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__108, dtb__109) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__108, (((v_replaceOperandReg mc0) mc1) dtb__109)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__110) -> (Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 ((if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__110) then mc1 else dtb__110)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__111, dtb__112, dtb__113, dtb__114) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__111, (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__112) then mc1 else dtb__112), dtb__113, dtb__114))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__115, dtb__116, dtb__117) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__115, (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__116) then mc1 else dtb__116), dtb__117))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__118, dtb__119) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__118, (((v_replaceOperandReg mc0) mc1) dtb__119)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__120, dtb__121) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((((v_replaceOperandReg mc0) mc1) dtb__120), (((v_replaceOperandReg mc0) mc1) dtb__121)))
  | _ -> mc2
))

# 243 "app/Vuna/Target/Native/Regs.vuna"
let rec v_scratchFreeAfter = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__122, dtb__123) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__122) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__122) then true else (if (v_blockBoundary dtb__122) then true else ((v_scratchFreeAfter mc0) dtb__123))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 252 "app/Vuna/Target/Native/Regs.vuna"
let rec v_scratchFoldPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__124, dtb__125) -> (let nd_uscrut4 = dtb__124 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__126, dtb__127) -> (match dtb__126 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__128) -> (match dtb__127 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__129) -> (match dtb__125 with
  | Core.C_List__x58__x58_ (dtb__130, dtb__131) -> (if (if (if (if (if (v_isScratchReg dtb__128) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__128) dtb__129)) else false) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg dtb__128) dtb__130) else false) then (Core.v_not ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg dtb__128) dtb__130)) else false) then ((v_scratchFreeAfter dtb__128) dtb__131) else false) then (let rewritten = (((v_replaceInstrReg dtb__128) dtb__129) dtb__130) in (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg dtb__128) rewritten) then (Core.C_List__x58__x58_ (dtb__124, (v_scratchFoldPass dtb__125))) else (Core.C_List__x58__x58_ (rewritten, (v_scratchFoldPass dtb__131))))) else (Core.C_List__x58__x58_ (dtb__124, (v_scratchFoldPass dtb__125))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__124, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core.C_List__x58__x58_ (dtb__124, (v_scratchFoldPass dtb__125)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__124, (v_scratchFoldPass dtb__125)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__124, (v_scratchFoldPass dtb__125)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 271 "app/Vuna/Target/Native/Regs.vuna"
let v_isRaxMiddle = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__132, dtb__133, dtb__134) -> (match dtb__133 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (v_isScratchReg dtb__133)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__135, dtb__136) -> (match dtb__135 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__137) -> (v_isScratchReg dtb__137)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__138, dtb__139) -> true
  | _ -> false
))

# 278 "app/Vuna/Target/Native/Regs.vuna"
let v_middleOperandUses = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__140, dtb__141) -> ((v_operandUsesReg mc0) dtb__141)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__142, dtb__143) -> ((v_operandUsesReg mc0) dtb__143)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__144, dtb__145, dtb__146) -> ((v_operandUsesReg mc0) dtb__146)
  | _ -> true
))

# 284 "app/Vuna/Target/Native/Regs.vuna"
let v_retargetRax = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__147, dtb__148) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__147, mc0, dtb__148))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__149, dtb__150, dtb__151) -> (match dtb__150 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__149, mc0, dtb__151))
  | _ -> mc1
)
  | _ -> mc1
))

# 299 "app/Vuna/Target/Native/Regs.vuna"
let rec v_anyMiddleTouches = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__152, dtb__153) -> (if ((v_middleOperandUses mc0) dtb__152) then true else ((v_anyMiddleTouches mc0) dtb__153))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 362 "app/Vuna/Target/Native/Regs.vuna"
let v_odd = (fun (n : int) -> ((n - ((if 2 = 0 then failwith "division by zero" else n / 2) * 2)) = 1))

# 330 "app/Vuna/Target/Native/Regs.vuna"
let v_prologueOf = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dTarget_dNative_dModel.C_Instr_IPush (_heta0)))) saved)) (if (v_odd (B_dData_dList.v_length saved)) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil)) else Core.C_List_Nil)))

# 335 "app/Vuna/Target/Native/Regs.vuna"
let v_teardownInstrs = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append (if (v_odd (B_dData_dList.v_length saved)) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dTarget_dNative_dModel.C_Instr_IPop (_heta0)))) (B_dData_dList.v_reverse saved))))

# 342 "app/Vuna/Target/Native/Regs.vuna"
let v_epilogueOf = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))))) ((B_dData_dList.v_append (v_teardownInstrs saved)) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil)))))

# 347 "app/Vuna/Target/Native/Regs.vuna"
let rec v_restoreTailJumps = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (let nd_uscrut5 = dtb__154 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__156) -> (match dtb__156 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (let nd_uscrut7 = dtb__155 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__157, dtb__158) -> (match dtb__157 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__159) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_teardownInstrs mc0)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__159)), ((v_restoreTailJumps mc0) dtb__158)))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__160) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_teardownInstrs mc0)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__160)), ((v_restoreTailJumps mc0) dtb__158)))))
  | _ -> (Core.C_List__x58__x58_ (dtb__154, ((v_restoreTailJumps mc0) dtb__155)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__154, ((v_restoreTailJumps mc0) dtb__155)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__154, ((v_restoreTailJumps mc0) dtb__155)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__154, ((v_restoreTailJumps mc0) dtb__155)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 371 "app/Vuna/Target/Native/Regs.vuna"
let v_isArgReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rdi) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rdx)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rcx)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R8)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R9)))

# 177 "app/Vuna/Target/Native/Regs.vuna"
let v_isChainDstReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (v_isPromotedReg r) then true else (v_isArgReg r)))

# 289 "app/Vuna/Target/Native/Regs.vuna"
let rec v_takeRaxChain = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (mc0 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = dtb__161 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__163, dtb__164) -> (match dtb__163 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__165) -> (match dtb__164 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__166) -> (match dtb__166 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (v_isChainDstReg dtb__165) then (Core.v_not ((v_anyMiddleTouches dtb__165) mc1)) else false) then (Core.v_not ((v_anyMiddleTouches Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc1)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__165; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__162 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (if (v_isRaxMiddle dtb__161) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__161, mc1))) dtb__162) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__161) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__161, mc1))) dtb__162) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__161) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__161, mc1))) dtb__162) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__161) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__161, mc1))) dtb__162) else B_dData_dMaybe.C_Maybe_Nothing)
)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 309 "app/Vuna/Target/Native/Regs.vuna"
let rec v_raxChainFuel = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__167, dtb__168)) else (let nd_uscrut5 = dtb__167 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__169, dtb__170) -> (match dtb__169 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__171) -> (match dtb__171 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__170 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__172) -> (let nd_uscrut10 = (((v_takeRaxChain 16) Core.C_List_Nil) dtb__168) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__167, ((v_raxChainFuel (mc0 - 1)) dtb__168)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__174; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__175; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__176 } -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__172) dtb__174) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__174)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__172)))), Core.C_List_Nil))) in (if ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__176) then ((B_dData_dList.v_append init) ((B_dData_dList.v_append ((B_dData_dList.v_map (v_retargetRax dtb__174)) dtb__175)) ((v_raxChainFuel (mc0 - 1)) dtb__176))) else (Core.C_List__x58__x58_ (dtb__167, ((v_raxChainFuel (mc0 - 1)) dtb__168)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (Core.C_List__x58__x58_ (dtb__167, ((v_raxChainFuel (mc0 - 1)) dtb__168)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__167, ((v_raxChainFuel (mc0 - 1)) dtb__168)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__167, ((v_raxChainFuel (mc0 - 1)) dtb__168)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__167, ((v_raxChainFuel (mc0 - 1)) dtb__168)))
)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 303 "app/Vuna/Target/Native/Regs.vuna"
let v_raxChainPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_raxChainFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 405 "app/Vuna/Target/Native/Regs.vuna"
let v_repMovInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> true
  | _ -> false
))

# 402 "app/Vuna/Target/Native/Regs.vuna"
let v_hasRepMov = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_repMovInstr i)))) false) instrs))

# 425 "app/Vuna/Target/Native/Regs.vuna"
let v_straightPromoteMin = 4

# 497 "app/Vuna/Target/Native/Regs.vuna"
let v_touchesReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i)) then true else ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) false) instrs))

# 522 "app/Vuna/Target/Native/Regs.vuna"
let rec v_overlapsLive = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : t_SpillSpan Core.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) (dtb__177).f_SpillSpan_ssReg) then (mc2 <= (dtb__177).f_SpillSpan_ssEnd) else false) then ((dtb__177).f_SpillSpan_ssStart <= mc3) else false) then true else ((((v_overlapsLive mc0) dtb__178) mc2) mc3))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 513 "app/Vuna/Target/Native/Regs.vuna"
let rec v_pickSpillTmpFrom = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc4 : t_SpillSpan Core.t_List) (mc5 : int) (mc6 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__179) mc1) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__179) mc2)) then true else ((v_touchesReg dtb__179) mc3)) then true else ((((v_overlapsLive dtb__179) mc4) mc5) mc6)) then (((((((v_pickSpillTmpFrom dtb__180) mc1) mc2) mc3) mc4) mc5) mc6) else (B_dData_dMaybe.C_Maybe_Just (dtb__179)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 509 "app/Vuna/Target/Native/Regs.vuna"
let v_pickSpillTmp = (fun (src : Vuna_dTarget_dNative_dModel.t_Reg) (dst : Vuna_dTarget_dNative_dModel.t_Reg) (between : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (live : t_SpillSpan Core.t_List) (start : int) (end_ : int) -> (((((((v_pickSpillTmpFrom (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))))))) src) dst) between) live) start) end_))

# 531 "app/Vuna/Target/Native/Regs.vuna"
let v_straightBetween = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then (Core.v_not (v_blockBoundary i)) else false))) true) instrs))

# 570 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSlotLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_SpillSpan) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (mc0, (B_dData_dTuple_dOps.v_firstOf dtb__181))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__181) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 575 "app/Vuna/Target/Native/Regs.vuna"
let rec v_replaceSlotLoad = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__182, dtb__183) -> (let nd_uscrut6 = dtb__182 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__184, dtb__185) -> (match dtb__184 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__186) -> (match dtb__185 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__187, dtb__188) -> (match dtb__187 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__188 = mc0) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__186)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)))), dtb__183)) else (Core.C_List__x58__x58_ (dtb__182, (((v_replaceSlotLoad mc0) mc1) dtb__183))))
  | _ -> (Core.C_List__x58__x58_ (dtb__182, (((v_replaceSlotLoad mc0) mc1) dtb__183)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__182, (((v_replaceSlotLoad mc0) mc1) dtb__183)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__182, (((v_replaceSlotLoad mc0) mc1) dtb__183)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__182, (((v_replaceSlotLoad mc0) mc1) dtb__183)))
))
  | _ -> failwith "DT: impossible branch"
))

# 595 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheCap = 8

# 599 "app/Vuna/Target/Native/Regs.vuna"
let v_regKey = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Reg_R15 -> 15
  | Vuna_dTarget_dNative_dModel.C_Reg_R14 -> 14
  | Vuna_dTarget_dNative_dModel.C_Reg_R13 -> 13
  | Vuna_dTarget_dNative_dModel.C_Reg_R12 -> 12
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbx -> 11
  | Vuna_dTarget_dNative_dModel.C_Reg_R11 -> 10
  | Vuna_dTarget_dNative_dModel.C_Reg_R10 -> 9
  | Vuna_dTarget_dNative_dModel.C_Reg_R9 -> 8
  | Vuna_dTarget_dNative_dModel.C_Reg_R8 -> 7
  | Vuna_dTarget_dNative_dModel.C_Reg_Rsp -> 6
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> 5
  | Vuna_dTarget_dNative_dModel.C_Reg_Rdi -> 4
  | Vuna_dTarget_dNative_dModel.C_Reg_Rsi -> 3
  | Vuna_dTarget_dNative_dModel.C_Reg_Rdx -> 2
  | Vuna_dTarget_dNative_dModel.C_Reg_Rcx -> 1
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> 0
  | _ -> failwith "DT: impossible branch"
))

# 617 "app/Vuna/Target/Native/Regs.vuna"
let v_sameKey = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (b : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_regKey a) = (v_regKey b)))

# 620 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheableReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (Core.v_not ((v_sameKey r) Vuna_dTarget_dNative_dModel.C_Reg_Rsp)) then (Core.v_not ((v_sameKey r) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)) else false))

# 623 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheLookup = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 } -> (if (dtb__191 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__192)) else ((v_cacheLookup mc0) dtb__190))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 627 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheHas = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__193 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__195; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 } -> (if (if (dtb__195 = mc0) then ((v_sameKey mc1) dtb__196) else false) then true else (((v_cacheHas mc0) mc1) dtb__194))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 631 "app/Vuna/Target/Native/Regs.vuna"
let v_cachePut = (fun (off : int) (r : Vuna_dTarget_dNative_dModel.t_Reg) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (if (Core.v_not (v_cacheableReg r)) then true else (((v_cacheHas off) r) cache)) then cache else ((B_dData_dList.v_take v_cacheCap) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = r }, cache)))))

# 635 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_cacheDropSlot = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__197, dtb__198) -> (match dtb__197 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 } -> (if (dtb__199 = mc0) then ((v_cacheDropSlot mc0) dtb__198) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 }, ((v_cacheDropSlot mc0) dtb__198))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 640 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_cacheKillReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__201, dtb__202) -> (match dtb__201 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (if ((v_sameKey mc0) dtb__204) then ((v_cacheKillReg mc0) dtb__202) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 }, ((v_cacheKillReg mc0) dtb__202))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 645 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheKillRegs = (fun (regs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_cacheKillReg r) acc))) cache) regs))

# 648 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheKillSlots = (fun (offs : int Core.t_List) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (off : int) -> ((v_cacheDropSlot off) acc))) cache) offs))

# 688 "app/Vuna/Target/Native/Regs.vuna"
let v_callerSavedRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))))))))))))))))

# 652 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheWrittenRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__205, dtb__206) -> (Core.C_List__x58__x58_ (dtb__206, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__207, dtb__208) -> (Core.C_List__x58__x58_ (dtb__208, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__209, dtb__210) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__211, dtb__212) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Core.C_List_Nil))))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Core.C_List_Nil))))))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__213) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__214) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__215) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__216) -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__217) -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__218, dtb__219) -> (Core.C_List__x58__x58_ (dtb__218, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__220, dtb__221) -> (Core.C_List__x58__x58_ (dtb__220, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__222, dtb__223) -> (Core.C_List__x58__x58_ (dtb__222, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__224) -> (Core.C_List__x58__x58_ (dtb__224, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__225) -> (Core.C_List__x58__x58_ (dtb__225, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__226) -> (Core.C_List__x58__x58_ (dtb__226, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__227, dtb__228) -> (Core.C_List__x58__x58_ (dtb__228, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__229, dtb__230, dtb__231) -> (Core.C_List__x58__x58_ (dtb__230, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__232, dtb__233, dtb__234) -> (Core.C_List__x58__x58_ (dtb__233, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__235, dtb__236) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__237, dtb__238, dtb__239, dtb__240) -> (Core.C_List__x58__x58_ (dtb__237, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__241, dtb__242) -> (Core.C_List__x58__x58_ (dtb__241, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__243, dtb__244, dtb__245) -> (Core.C_List__x58__x58_ (dtb__243, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__246, dtb__247) -> (Core.C_List__x58__x58_ (dtb__246, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__248, dtb__249) -> (Core.C_List__x58__x58_ (dtb__248, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__250, dtb__251) -> (match dtb__250 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__252) -> (Core.C_List__x58__x58_ (dtb__252, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 710 "app/Vuna/Target/Native/Regs.vuna"
let v_negSlotOff = (fun (off : int) -> (if (off < 0) then (Core.C_List__x58__x58_ (off, Core.C_List_Nil)) else Core.C_List_Nil))

# 692 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheSlotWriteOffs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__253) -> (match dtb__253 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__254, dtb__255) -> (match dtb__254 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__255)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__256) -> (match dtb__256 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__257, dtb__258) -> (match dtb__257 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__258)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__259) -> (match dtb__259 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__260, dtb__261) -> (match dtb__260 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__261)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__262, dtb__263) -> (match dtb__262 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__264, dtb__265) -> (match dtb__264 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__265)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__266, dtb__267) -> (match dtb__266 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__268, dtb__269) -> (match dtb__268 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__269)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__270, dtb__271) -> (match dtb__270 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__272, dtb__273) -> (match dtb__272 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__273)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__274, dtb__275) -> (match dtb__274 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__276, dtb__277) -> (match dtb__276 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__277)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__278, dtb__279) -> (match dtb__278 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__280, dtb__281) -> (match dtb__280 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__281)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__282, dtb__283) -> (match dtb__282 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__284, dtb__285) -> (match dtb__284 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__285)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__286, dtb__287) -> (match dtb__286 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__288, dtb__289) -> (match dtb__288 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__289)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__290, dtb__291) -> (match dtb__290 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__292, dtb__293) -> (match dtb__292 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__293)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__294, dtb__295) -> (match dtb__294 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__296, dtb__297) -> (match dtb__296 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__297)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__298, dtb__299) -> (match dtb__298 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__300, dtb__301) -> (match dtb__300 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__301)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 715 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheBoundary = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__302) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__303) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__304) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__305) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__306) -> true
  | _ -> false
))

# 725 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheAfter = (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((v_cacheKillSlots (v_cacheSlotWriteOffs i)) ((v_cacheKillRegs (v_cacheWrittenRegs i)) cache)))

# 730 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheStep = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__307, dtb__308) -> (match dtb__307 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__309, dtb__310) -> (match dtb__309 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__308 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__311) -> (if (dtb__310 < 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__310) dtb__311) ((v_cacheDropSlot dtb__310) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__312) -> (match dtb__308 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__313, dtb__314) -> (match dtb__313 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (if (dtb__314 < 0) then (v_cacheableReg dtb__312) else false) then (match ((v_cacheLookup dtb__314) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__315) -> (if ((v_sameKey dtb__312) dtb__315) then { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__314) dtb__312) ((v_cacheKillReg dtb__312) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dMaybe.C_Maybe_Just ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__312)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__315)))))) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__314) dtb__312) ((v_cacheKillReg dtb__312) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheKillReg dtb__312) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
))

# 742 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheGo = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__316, dtb__317) -> (let p = ((v_cacheStep mc0) dtb__316) in (let next = (B_dData_dTuple_dOps.v_firstOf p) in (match (B_dData_dTuple_dOps.v_secondOf p) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__316, ((v_cacheGo next) dtb__317)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> (Core.C_List__x58__x58_ (dtb__318, ((v_cacheGo next) dtb__317)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 755 "app/Vuna/Target/Native/Regs.vuna"
let v_instrTakesFrameAddr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__319, dtb__320, dtb__321, dtb__322) -> ((v_sameKey dtb__320) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__323, dtb__324, dtb__325) -> ((v_sameKey dtb__324) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | _ -> false
))

# 752 "app/Vuna/Target/Native/Regs.vuna"
let v_frameAddressTaken = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrTakesFrameAddr i)))) false) instrs))

# 761 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheSlotLoads = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_frameAddressTaken instrs) then instrs else ((v_cacheGo Core.C_List_Nil) instrs)))

# 785 "app/Vuna/Target/Native/Regs.vuna"
let v_isSetccTarget = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (v_isPromotedReg r) then true else (v_isArgReg r)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 789 "app/Vuna/Target/Native/Regs.vuna"
let rec v_setccRaxDead = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__326, dtb__327) -> (let nd_uscrut4 = dtb__326 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__328, dtb__329, dtb__330) -> (if (dtb__328 = "xor") then (match dtb__329 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__330 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__331) -> (match dtb__331 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then true else (if (v_blockBoundary dtb__326) then true else (v_setccRaxDead dtb__327))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then true else (if (v_blockBoundary dtb__326) then true else (v_setccRaxDead dtb__327))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then true else (if (v_blockBoundary dtb__326) then true else (v_setccRaxDead dtb__327))))
) else (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then true else (if (v_blockBoundary dtb__326) then true else (v_setccRaxDead dtb__327)))))
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__326) then true else (if (v_blockBoundary dtb__326) then true else (v_setccRaxDead dtb__327))))
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 770 "app/Vuna/Target/Native/Regs.vuna"
let rec v_retargetSetccPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__332, dtb__333) -> (let nd_uscrut4 = dtb__332 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__334, dtb__335, dtb__336) -> (if (dtb__334 = "xor") then (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__336 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__337) -> (let nd_uscrut9 = dtb__333 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__338, dtb__339) -> (match dtb__338 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__340, dtb__341) -> (match dtb__339 with
  | Core.C_List__x58__x58_ (dtb__342, dtb__343) -> (match dtb__342 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__344, dtb__345) -> (match dtb__345 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__343 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (match dtb__346 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__348, dtb__349) -> (match dtb__348 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__350) -> (match dtb__349 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__351) -> (match dtb__351 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__337) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_isSetccTarget dtb__350) else false) then (Core.v_not ((v_operandUsesReg dtb__350) dtb__340)) else false) then (Core.v_not ((v_operandUsesReg dtb__350) dtb__341)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__340)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__341)) else false) then (v_setccRaxDead dtb__347) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", dtb__350, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__350)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__340, dtb__341)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__344, dtb__350)), (v_retargetSetccPass dtb__347))))))) else (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333))))
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
) else (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333))))
  | _ -> (Core.C_List__x58__x58_ (dtb__332, (v_retargetSetccPass dtb__333)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 848 "app/Vuna/Target/Native/Regs.vuna"
let rec v_firstLabelGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__352, dtb__353) -> (match dtb__352 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__354) -> (B_dData_dMaybe.C_Maybe_Just (mc0))
  | _ -> ((v_firstLabelGo (mc0 + 1)) dtb__353)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 845 "app/Vuna/Target/Native/Regs.vuna"
let v_firstLabelIndex = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_firstLabelGo 0) instrs))

# 869 "app/Vuna/Target/Native/Regs.vuna"
let v_isHoistReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R8) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R9)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 873 "app/Vuna/Target/Native/Regs.vuna"
let v_needsImm64 = (fun (k : int) -> (if (if (k > 2147483647) then true else (k < (0 - 2147483648))) then (k <> 4294967295) else false))

# 876 "app/Vuna/Target/Native/Regs.vuna"
let rec v_countWrites = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__355, dtb__356) -> ((if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__355) then 1 else 0) + ((v_countWrites mc0) dtb__356))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 883 "app/Vuna/Target/Native/Regs.vuna"
let rec v_firstReadGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__357, dtb__358) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc1) dtb__357) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_firstReadGo (mc0 + 1)) mc1) dtb__358))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 880 "app/Vuna/Target/Native/Regs.vuna"
let v_firstReadIndex = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_firstReadGo 0) r) instrs))

# 859 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistableAt = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__359, dtb__360) -> (match dtb__359 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__361) -> (match dtb__360 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__362) -> (if (if (if (v_isHoistReg dtb__361) then (v_needsImm64 dtb__362) else false) then (((v_countWrites dtb__361) mc2) = 1) else false) then (match ((v_firstReadIndex dtb__361) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__363) -> (dtb__363 > mc0)
  | _ -> failwith "DT: impossible branch"
) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 890 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_indexInstrsGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__364, dtb__365) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__364 }, ((v_indexInstrsGo (mc0 + 1)) dtb__365)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 887 "app/Vuna/Target/Native/Regs.vuna"
let v_indexInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_indexInstrsGo 0) xs))

# 855 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistableConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (((v_hoistableAt (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) instrs))) (v_indexInstrs instrs)))

# 894 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memIndex = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__366, dtb__367) -> (if (mc0 = dtb__366) then true else ((v_memIndex mc0) dtb__367))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 898 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertAt = (fun (n : int) xs ys -> (if (n <= 0) then ((B_dData_dList.v_append xs) ys) else (match ys with
  | Core.C_List_Nil -> xs
  | Core.C_List__x58__x58_ (dtb__368, dtb__369) -> (Core.C_List__x58__x58_ (dtb__368, (((v_insertAt (n - 1)) xs) dtb__369)))
  | _ -> failwith "DT: impossible branch"
)))

# 920 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftOperandOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__370, dtb__371) -> (match dtb__370 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__371 > 0) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (dtb__371 + mc0))) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__371)))
  | _ -> mc1
)
  | _ -> mc1
))

# 912 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftInstrOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__372, dtb__373, dtb__374) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__372, dtb__373, ((v_shiftOperandOff mc0) dtb__374)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__375, dtb__376, dtb__377) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__375, dtb__376, ((v_shiftOperandOff mc0) dtb__377)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__378, dtb__379) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__378, ((v_shiftOperandOff mc0) dtb__379)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__380, dtb__381) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp (((v_shiftOperandOff mc0) dtb__380), ((v_shiftOperandOff mc0) dtb__381)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__382, dtb__383) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov (((v_shiftOperandOff mc0) dtb__382), ((v_shiftOperandOff mc0) dtb__383)))
  | _ -> mc1
))

# 909 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftPositiveOffsets = (fun bytes -> (B_dData_dList.v_map (v_shiftInstrOff bytes)))

# 924 "app/Vuna/Target/Native/Regs.vuna"
let v_isScalarCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> true
  | _ -> false
))

# 928 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> (if (mc0 = dtb__384) then true else ((v_memStr mc0) dtb__385))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 842 "app/Vuna/Target/Native/Regs.vuna"
let v_addBack = (fun (l : string) (seen : string Core.t_List) (acc : string Core.t_List) -> (if (if ((v_memStr l) seen) then (Core.v_not ((v_memStr l) acc)) else false) then (Core.C_List__x58__x58_ (l, acc)) else acc))

# 831 "app/Vuna/Target/Native/Regs.vuna"
let rec v_backTargetsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__386, dtb__387) -> (match dtb__386 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__388) -> (((v_backTargetsGo (Core.C_List__x58__x58_ (dtb__388, mc0))) mc1) dtb__387)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__389) -> (((v_backTargetsGo mc0) (((v_addBack dtb__389) mc0) mc1)) dtb__387)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__390, dtb__391) -> (((v_backTargetsGo mc0) (((v_addBack dtb__391) mc0) mc1)) dtb__387)
  | _ -> (((v_backTargetsGo mc0) mc1) dtb__387)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 828 "app/Vuna/Target/Native/Regs.vuna"
let v_backTargetsOf = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_backTargetsGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 808 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistLoopConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length (v_backTargetsOf instrs)) <> 1) then instrs else (match (v_firstLabelIndex instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (let hoisted = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) > dtb__392))) (v_hoistableConsts instrs)) in (if ((B_dData_dList.v_length hoisted) = 0) then instrs else (let consts = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hoisted) in (let dropped = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) hoisted) in (let kept = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) dropped)))) (v_indexInstrs instrs)) in (((v_insertAt dtb__392) consts) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) kept)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 932 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memIntList = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__393, dtb__394) -> (if (mc0 = dtb__393) then true else ((v_memIntList mc0) dtb__394))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 379 "app/Vuna/Target/Native/Regs.vuna"
let rec v_argBindGo = (fun (mc0 : int Core.t_List) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__395, dtb__396) -> (let nd_uscrut6 = dtb__395 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__397, dtb__398) -> (match dtb__397 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__399, dtb__400) -> (match dtb__399 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__398 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__401) -> (if (if ((v_memIntList dtb__400) mc0) then (v_isArgReg dtb__401) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__400; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 }, mc1))) dtb__396) else (((v_argBindGo mc0) mc1) dtb__396))
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__402) -> (match dtb__402 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__398 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__403) -> (let nd_uscrut11 = dtb__396 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__404, dtb__405) -> (match dtb__404 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__406, dtb__407) -> (match dtb__406 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__408, dtb__409) -> (match dtb__408 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__407 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__410) -> (match dtb__410 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (v_isArgReg dtb__403) then ((v_memIntList dtb__409) mc0) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__409; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__403 }, mc1))) dtb__405) else (((v_argBindGo mc0) mc1) dtb__396))
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
))
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__411) -> (B_dData_dList.v_reverse mc1)
  | _ -> (((v_argBindGo mc0) mc1) dtb__396)
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 376 "app/Vuna/Target/Native/Regs.vuna"
let v_argBindReps = (fun (scalars : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_argBindGo scalars) Core.C_List_Nil) instrs))

# 479 "app/Vuna/Target/Native/Regs.vuna"
let v_slotAccessCount = (fun (off : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_memIntList off) (v_instrSlotOffs i)))) instrs)))

# 482 "app/Vuna/Target/Native/Regs.vuna"
let v_accessesSlot = (fun (off : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_memIntList off) (v_instrSlotOffs i)))

# 485 "app/Vuna/Target/Native/Regs.vuna"
let rec v_findSlotLoad = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__412, dtb__413) -> (if ((v_accessesSlot mc0) dtb__412) then (let nd_uscrut5 = dtb__412 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__414, dtb__415) -> (match dtb__414 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__416) -> (match dtb__415 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__417, dtb__418) -> (match dtb__417 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__418 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__416; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__413 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (let nd_uscrut5 = ((v_findSlotLoad mc0) dtb__413) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> (match dtb__419 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__420; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__421; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__422 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ (dtb__412, dtb__420)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__421; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__422 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 549 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotOnce = (fun (mc0 : int) (mc1 : t_SpillSpan Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__423, dtb__424) -> (let nd_uscrut7 = dtb__423 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__425, dtb__426) -> (match dtb__425 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__427, dtb__428) -> (match dtb__427 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__426 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__429) -> (if (if (if (dtb__428 < 0) then (v_isPromotedReg dtb__429) else false) then (((v_slotAccessCount dtb__428) mc2) = 2) else false) then (let nd_uscrut13 = ((v_findSlotLoad dtb__428) dtb__424) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424))
  | B_dData_dMaybe.C_Maybe_Just (dtb__430) -> (match dtb__430 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__431; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__432; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__433 } -> (if (v_straightBetween dtb__431) then (let loadIdx = ((mc0 + 1) + (B_dData_dList.v_length dtb__431)) in (match ((((((v_pickSpillTmp dtb__429) dtb__432) dtb__431) mc1) mc0) loadIdx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__434)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__429)))), (((v_replaceSlotLoad dtb__428) dtb__434) dtb__424))); B_dData_dTuple.f_Tuple2_t2_u1 = { f_SpillSpan_ssReg = dtb__434; f_SpillSpan_ssStart = mc0; f_SpillSpan_ssEnd = loadIdx } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424))
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424)))
  | _ -> ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424))
)
  | _ -> ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424))
)
  | _ -> ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424))
)
  | _ -> ((v_foldSlotLift dtb__423) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__424))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 537 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotFuel = (fun (fuel : int) (live : t_SpillSpan Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((((v_foldSlotOnce 0) live) instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__435) -> (((v_foldSlotFuel (fuel - 1)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__435), live))) (B_dData_dTuple_dOps.v_firstOf dtb__435))
  | _ -> failwith "DT: impossible branch"
)))

# 534 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSlotRoundTrips = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_foldSlotFuel ((B_dData_dList.v_length instrs) + 1)) Core.C_List_Nil) instrs))

# 936 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_filterInts = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__436, dtb__437) -> (if ((v_memIntList dtb__436) mc0) then ((v_filterInts mc0) dtb__437) else (Core.C_List__x58__x58_ (dtb__436, ((v_filterInts mc0) dtb__437))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 941 "app/Vuna/Target/Native/Regs.vuna"
let v_writesRegIn = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) false) instrs))

# 418 "app/Vuna/Target/Native/Regs.vuna"
let v_identityArgRepsAll = (fun (scalarOffs : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let safe = (Core.v_not (v_hasRepMov instrs)) in ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2) -> (if safe then (Core.v_not ((v_writesRegIn (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) instrs)) else false))) ((v_argBindReps scalarOffs) instrs))))

# 412 "app/Vuna/Target/Native/Regs.vuna"
let v_identityArgReps = (fun (scalarOffs : int Core.t_List) (carried : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2) -> ((v_memIntList (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) carried))) ((v_identityArgRepsAll scalarOffs) instrs)))

# 428 "app/Vuna/Target/Native/Regs.vuna"
let v_promoteLoops = (fun (slotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let scalarOffs = ((B_dData_dList.v_map (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> (v_isScalarCls (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) slotCls)) in (if (Core.v_not ((Vuna_dTarget_dNative_dLive.v_frameReused false) instrs)) then (let identity = ((v_identityArgRepsAll scalarOffs) instrs) in (let identityOffs = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) identity) in (let scores = (v_slotScoresOf instrs) in (let candidates = ((B_dData_dList.v_filter (fun (off : int) -> (if (Core.v_not ((v_memIntList off) identityOffs)) then (((v_slotScoreOf scores) off) >= v_straightPromoteMin) else false))) scalarOffs) in (let top = (((v_pickTop v_maxPromoted) candidates) scores) in (let rest = ((v_filterInts top) candidates) in (let extraRegs = ((B_dData_dList.v_take v_maxExtraPromoted) ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((v_writesRegIn r) instrs)))) v_extraPromotableRegs)) in (let extra = (((v_pickTop (B_dData_dList.v_length extraRegs)) rest) scores) in (let reps = ((B_dData_dList.v_append identity) ((B_dData_dList.v_append ((B_dData_dList.v_zip top) v_promotableRegs)) ((B_dData_dList.v_zip extra) extraRegs))) in (let saved = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_zip top) v_promotableRegs)) in (let saveBytes = ((bi_natMul 8 (B_dData_dList.v_length saved)) + (if (v_odd (B_dData_dList.v_length saved)) then 8 else 0)) in (let body0 = ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mapValueOperands (v_substOperand reps)) i))) instrs) in (let body1 = (if (saveBytes = 0) then body0 else ((v_shiftPositiveOffsets saveBytes) body0)) in (let body = (v_raxChainPass (v_scratchFoldPass body1)) in { f_RegPlan_rpBody = ((v_restoreTailJumps saved) body); f_RegPlan_rpSaved = saved })))))))))))))) else (let carried = (Vuna_dTarget_dNative_dLive.v_loopCarriedSlots instrs) in (let identity = (((v_identityArgReps scalarOffs) carried) instrs) in (let identityOffs = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) identity) in (let scores = (v_slotScoresOf instrs) in (let candidates = ((B_dData_dList.v_filter (fun (off : int) -> (if ((v_memIntList off) carried) then (Core.v_not ((v_memIntList off) identityOffs)) else false))) scalarOffs) in (let top = (((v_pickTop v_maxPromoted) candidates) scores) in (let rest = ((v_filterInts top) candidates) in (let extraRegs = ((B_dData_dList.v_take v_maxExtraPromoted) ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((v_writesRegIn r) instrs)))) v_extraPromotableRegs)) in (let extra = (((v_pickTop (B_dData_dList.v_length extraRegs)) rest) scores) in (let reps = ((B_dData_dList.v_append identity) ((B_dData_dList.v_append ((B_dData_dList.v_zip top) v_promotableRegs)) ((B_dData_dList.v_zip extra) extraRegs))) in (let saved = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_zip top) v_promotableRegs)) in (let saveBytes = ((bi_natMul 8 (B_dData_dList.v_length saved)) + (if (v_odd (B_dData_dList.v_length saved)) then 8 else 0)) in (let body0 = ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mapValueOperands (v_substOperand reps)) i))) instrs) in (let body1 = (if (saveBytes = 0) then body0 else ((v_shiftPositiveOffsets saveBytes) body0)) in (let body2 = (v_hoistLoopConsts body1) in (let body3 = (v_retargetSetccPass body2) in (let body = (v_raxChainPass (v_scratchFoldPass body3)) in { f_RegPlan_rpBody = ((v_restoreTailJumps saved) body); f_RegPlan_rpSaved = saved }))))))))))))))))))))

# 963 "app/Vuna/Target/Native/Regs.vuna"
let v_dispAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__438, dtb__439) -> (match dtb__438 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__440, dtb__441) -> (match dtb__440 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__442) -> (match dtb__441 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__443) -> (match dtb__439 with
  | Core.C_List__x58__x58_ (dtb__444, dtb__445) -> (match dtb__444 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__446, dtb__447) -> (if (dtb__446 = "ja") then (match dtb__445 with
  | Core.C_List__x58__x58_ (dtb__448, dtb__449) -> (match dtb__448 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__450, dtb__451) -> (match dtb__449 with
  | Core.C_List__x58__x58_ (dtb__452, dtb__453) -> (match dtb__452 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__454) -> (match dtb__454 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__455, dtb__456, dtb__457) -> (if (dtb__457 = 8) then (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__450) dtb__455) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__442) dtb__456) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_ThrDisp_tdReg = dtb__442; f_ThrDisp_tdHi = dtb__443; f_ThrDisp_tdFall = dtb__447; f_ThrDisp_tdTable = dtb__451 })) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 968 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectDisps = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__460) -> (match (v_dispAt dtb__459) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__461) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__460; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__461 }, (v_collectDisps dtb__459)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectDisps dtb__459)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectDisps dtb__459)
)
  | _ -> failwith "DT: impossible branch"
))

# 979 "app/Vuna/Target/Native/Regs.vuna"
let rec v_tableArms = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__462, dtb__463) -> (match dtb__462 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__464) -> (match (v_tableArms dtb__463) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__464, dtb__465))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__464, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__466) -> (v_tableArms dtb__463)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 987 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectTables = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__467, dtb__468) -> (match dtb__467 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__469) -> (match (v_tableArms dtb__468) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__470) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__470 }, (v_collectTables dtb__468)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectTables dtb__468)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectTables dtb__468)
)
  | _ -> failwith "DT: impossible branch"
))

# 1003 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupDisp = (fun (mc0 : string) (mc1 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__471, dtb__472) -> (match dtb__471 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__473; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__474 } -> (if (mc0 = dtb__473) then (B_dData_dMaybe.C_Maybe_Just (dtb__474)) else ((v_lookupDisp mc0) dtb__472))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 997 "app/Vuna/Target/Native/Regs.vuna"
let v_isDispLabel = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (l : string) -> (match ((v_lookupDisp l) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1007 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupGuard = (fun (mc0 : string) (mc1 : t_ThrGuard Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__476, dtb__477) -> (if (mc0 = (dtb__476).f_ThrGuard_tgLabel) then (B_dData_dMaybe.C_Maybe_Just (dtb__476)) else ((v_lookupGuard mc0) dtb__477))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1025 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTest = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__478, dtb__479) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__480, dtb__481) -> true
  | _ -> false
))

# 1014 "app/Vuna/Target/Native/Regs.vuna"
let rec v_collectGuards = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__482, dtb__483) -> (match dtb__482 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__484) -> (let nd_uscrut5 = dtb__483 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (match dtb__486 with
  | Core.C_List__x58__x58_ (dtb__487, dtb__488) -> (match dtb__487 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__489, dtb__490) -> (if (v_guardTest dtb__485) then (Core.C_List__x58__x58_ ({ f_ThrGuard_tgLabel = dtb__484; f_ThrGuard_tgTest = dtb__485; f_ThrGuard_tgCc = dtb__489; f_ThrGuard_tgTarget = dtb__490 }, (v_collectGuards dtb__488))) else (v_collectGuards dtb__483))
  | _ -> (v_collectGuards dtb__483)
)
  | _ -> (v_collectGuards dtb__483)
)
  | _ -> (v_collectGuards dtb__483)
))
  | _ -> (v_collectGuards dtb__483)
)
  | _ -> failwith "DT: impossible branch"
))

# 1030 "app/Vuna/Target/Native/Regs.vuna"
let v_invertJcc = (fun (mc0 : string) -> (if (mc0 = "jg") then (B_dData_dMaybe.C_Maybe_Just ("jle")) else (if (mc0 = "jle") then (B_dData_dMaybe.C_Maybe_Just ("jg")) else (if (mc0 = "jge") then (B_dData_dMaybe.C_Maybe_Just ("jl")) else (if (mc0 = "jl") then (B_dData_dMaybe.C_Maybe_Just ("jge")) else (if (mc0 = "ja") then (B_dData_dMaybe.C_Maybe_Just ("jbe")) else (if (mc0 = "jbe") then (B_dData_dMaybe.C_Maybe_Just ("ja")) else (if (mc0 = "jae") then (B_dData_dMaybe.C_Maybe_Just ("jb")) else (if (mc0 = "jb") then (B_dData_dMaybe.C_Maybe_Just ("jae")) else (if (mc0 = "je") then (B_dData_dMaybe.C_Maybe_Just ("jne")) else (if (mc0 = "jne") then (B_dData_dMaybe.C_Maybe_Just ("je")) else (if (mc0 = "jz") then (B_dData_dMaybe.C_Maybe_Just ("jnz")) else (if (mc0 = "jnz") then (B_dData_dMaybe.C_Maybe_Just ("jz")) else (if (mc0 = "js") then (B_dData_dMaybe.C_Maybe_Just ("jns")) else (if (mc0 = "jns") then (B_dData_dMaybe.C_Maybe_Just ("js")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))

# 1048 "app/Vuna/Target/Native/Regs.vuna"
let v_fallLabelOf = (fun (g : t_ThrGuard) -> ((g).f_ThrGuard_tgLabel ^ "x"))

# 1052 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertFallLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__491, dtb__492) -> (match dtb__491 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__493, dtb__494) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__493, dtb__494)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (mc0)), dtb__492))))
  | _ -> (Core.C_List__x58__x58_ (dtb__491, ((v_insertFallLabel mc0) dtb__492)))
)
  | _ -> failwith "DT: impossible branch"
))

# 1057 "app/Vuna/Target/Native/Regs.vuna"
let v_addFallLabelToBlock = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__495, dtb__496) -> (match dtb__495 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__497) -> (match ((v_lookupGuard dtb__497) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__498) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__497)), ((v_insertFallLabel (dtb__497 ^ "x")) dtb__496)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__497)), dtb__496))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
)
  | _ -> mc1
))

# 1068 "app/Vuna/Target/Native/Regs.vuna"
let rec v_splitGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc0)
  | Core.C_List__x58__x58_ (dtb__499, dtb__500) -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__499, Core.C_List_Nil))) dtb__500)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0)))
  | Core.C_List__x58__x58_ (dtb__501, dtb__502) -> (match dtb__501 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__503) -> (((v_splitGo (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0))) (Core.C_List__x58__x58_ (dtb__501, Core.C_List_Nil))) dtb__502)
  | _ -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__501, mc1))) dtb__502)
)
  | _ -> failwith "DT: impossible branch"
)
))

# 1065 "app/Vuna/Target/Native/Regs.vuna"
let v_splitBlocks = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_splitGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1100 "app/Vuna/Target/Native/Regs.vuna"
let rec v_hasLabelInstrs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__504, dtb__505) -> (match dtb__504 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__506) -> true
  | _ -> (v_hasLabelInstrs dtb__505)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1097 "app/Vuna/Target/Native/Regs.vuna"
let v_termAt = (fun (acc : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasLabelInstrs rest) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u1 = i; B_dData_dTuple.f_Tuple3_t3_u2 = rest }))))

# 1081 "app/Vuna/Target/Native/Regs.vuna"
let rec v_splitTermGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__507, dtb__508) -> (match dtb__507 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__509) -> (((v_termAt mc0) dtb__507) dtb__508)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__510) -> (((v_termAt mc0) dtb__507) dtb__508)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (((v_termAt mc0) dtb__507) dtb__508)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__511) -> (((v_termAt mc0) dtb__507) dtb__508)
  | _ -> ((v_splitTermGo (Core.C_List__x58__x58_ (dtb__507, mc0))) dtb__508)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1078 "app/Vuna/Target/Native/Regs.vuna"
let v_splitTerm = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_splitTermGo Core.C_List_Nil) instrs))

# 1107 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lastWriteTo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__512, dtb__513) -> (match dtb__512 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__514; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__515 } -> (match ((v_lastWriteTo mc0) dtb__513) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (B_dData_dMaybe.C_Maybe_Just (dtb__516))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__515) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__514; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__515 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1114 "app/Vuna/Target/Native/Regs.vuna"
let rec v_readsAfterIndex = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : int) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__517, dtb__518) -> (match dtb__517 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__520 } -> (if (if (dtb__519 > mc1) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__520) else false) then true else (((v_readsAfterIndex mc0) mc1) dtb__518))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1119 "app/Vuna/Target/Native/Regs.vuna"
let v_constAt = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__521) -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__521) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__521) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__522, dtb__523) -> (match dtb__522 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__524) -> (match dtb__523 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__525) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__524) r) then (Core.v_not (((v_readsAfterIndex r) idx) (v_indexInstrs pre))) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__525)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> failwith "DT: impossible branch"
))

# 1132 "app/Vuna/Target/Native/Regs.vuna"
let v_dropConstWrite = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i)))) false) pre) then pre else ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (Core.v_not ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) pre)))

# 1142 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__526, dtb__527) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__526) then true else ((v_memReg mc0) dtb__527))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1146 "app/Vuna/Target/Native/Regs.vuna"
let v_countReadsOf = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i))) instrs)))

# 1149 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTestInstr = (fun (g : t_ThrGuard) -> (g).f_ThrGuard_tgTest)

# 1152 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTargetLabel = (fun (g : t_ThrGuard) -> (g).f_ThrGuard_tgTarget)

# 1158 "app/Vuna/Target/Native/Regs.vuna"
let v_guardReads = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (guards : t_ThrGuard Core.t_List) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (g : t_ThrGuard) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (v_guardTestInstr g)) then ((v_isDispLabel disps) (v_guardTargetLabel g)) else false))) guards)))

# 1169 "app/Vuna/Target/Native/Regs.vuna"
let v_dispReg = (fun (d : t_ThrDisp) -> (d).f_ThrDisp_tdReg)

# 1172 "app/Vuna/Target/Native/Regs.vuna"
let v_dispRegOf = (fun (p : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2) -> (v_dispReg (B_dData_dTuple_dOps.v_secondOf p)))

# 1155 "app/Vuna/Target/Native/Regs.vuna"
let v_dispsOn = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (p : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg (v_dispRegOf p)) r))) disps)))

# 1163 "app/Vuna/Target/Native/Regs.vuna"
let v_safeStateWrites = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let allowed = ((2 * ((v_dispsOn r) disps)) + (((v_guardReads r) guards) disps)) in (if (allowed > 0) then (((v_countReadsOf r) instrs) = allowed) else false)))

# 1179 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_uniqRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__528, dtb__529) -> (if ((v_memReg dtb__528) dtb__529) then (v_uniqRegs dtb__529) else (Core.C_List__x58__x58_ (dtb__528, (v_uniqRegs dtb__529))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1175 "app/Vuna/Target/Native/Regs.vuna"
let v_deadStateRegs = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_uniqRegs ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((((v_safeStateWrites r) disps) guards) instrs))) ((B_dData_dList.v_map v_dispRegOf) disps))))

# 1183 "app/Vuna/Target/Native/Regs.vuna"
let rec v_nthOpt = (fun (n : int) (xs : string Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__530, dtb__531) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__530)) else ((v_nthOpt (n - 1)) dtb__531))
  | _ -> failwith "DT: impossible branch"
)))

# 1204 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupArms = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__532, dtb__533) -> (match dtb__532 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__534; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__535 } -> (if (mc0 = dtb__534) then (B_dData_dMaybe.C_Maybe_Just (dtb__535)) else ((v_lookupArms mc0) dtb__533))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1192 "app/Vuna/Target/Native/Regs.vuna"
let v_targetOfConst = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (k : int) -> (if (if (k < 0) then true else (k > (d).f_ThrDisp_tdHi)) then (d).f_ThrDisp_tdFall else (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__536) -> (match ((v_nthOpt k) dtb__536) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__537) -> dtb__537
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)))

# 1247 "app/Vuna/Target/Native/Regs.vuna"
let v_isQuadOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__538) -> (dtb__538 = mc0)
  | _ -> false
))

# 1244 "app/Vuna/Target/Native/Regs.vuna"
let v_quadRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_isQuadOf lbl) i))) instrs)))

# 1278 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lastInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__539, dtb__540) -> (match dtb__540 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__539))
  | _ -> (v_lastInstr dtb__540)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1267 "app/Vuna/Target/Native/Regs.vuna"
let v_fastGuardOnTest = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (guard).f_ThrGuard_tgTest with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__541, dtb__542) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__541) dtb__542) then ((guard).f_ThrGuard_tgCc = "jg") else false) then (let nd_uscrut4 = (v_lastInstr pre) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (match dtb__543 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__544, dtb__545, dtb__546) -> (if (dtb__544 = "sub") then (match dtb__546 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__547) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__545) dtb__541) then (dtb__547 >= 1) else false)
  | _ -> false
) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
))

# 1261 "app/Vuna/Target/Native/Regs.vuna"
let v_fastGuardEdge = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (arm : string) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) -> (if (if ((v_fastGuardOnTest guard) pre) then ((v_memStr arm) safeArms) else false) then ((v_memStr (guard).f_ThrGuard_tgTarget) safeDisps) else false))

# 1285 "app/Vuna/Target/Native/Regs.vuna"
let v_nextBlockLabel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__548, dtb__549) -> (let nd_uscrut4 = dtb__548 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__550, dtb__551) -> (match dtb__550 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__552) -> (B_dData_dMaybe.C_Maybe_Just (dtb__552))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 1301 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldConstCopies = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__553, dtb__554) -> (let nd_uscrut4 = dtb__553 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__555, dtb__556) -> (match dtb__555 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__557) -> (match dtb__557 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__556 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__558) -> (let nd_uscrut9 = dtb__554 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__559, dtb__560) -> (match dtb__559 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__561, dtb__562) -> (match dtb__561 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563) -> (match dtb__562 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__564) -> (match dtb__564 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__563) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__560) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__558)))), (v_foldConstCopies dtb__560))) else (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554))))
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__553, (v_foldConstCopies dtb__554)))
))
  | _ -> failwith "DT: impossible branch"
))

# 1350 "app/Vuna/Target/Native/Regs.vuna"
let rec v_matchSel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__565, dtb__566) -> (match dtb__565 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__567, dtb__568) -> (match dtb__567 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__569) -> (match dtb__569 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__566 with
  | Core.C_List__x58__x58_ (dtb__570, dtb__571) -> (match dtb__570 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__572, dtb__573) -> (match dtb__571 with
  | Core.C_List__x58__x58_ (dtb__574, dtb__575) -> (match dtb__574 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__576, dtb__577) -> (match dtb__576 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__578) -> (match dtb__578 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__575 with
  | Core.C_List__x58__x58_ (dtb__579, dtb__580) -> (match dtb__579 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__581) -> (match dtb__580 with
  | Core.C_List__x58__x58_ (dtb__582, dtb__583) -> (match dtb__582 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__584, dtb__585) -> (match dtb__584 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__586) -> (match dtb__585 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__587) -> (match dtb__587 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (dtb__573 = dtb__581) then (B_dData_dMaybe.C_Maybe_Just ({ f_SelMatch_smMiddle = Core.C_List_Nil; f_SelMatch_smBound = dtb__568; f_SelMatch_smCc = dtb__572; f_SelMatch_smLabel = dtb__573; f_SelMatch_smSlow = dtb__577; f_SelMatch_smDst = dtb__586; f_SelMatch_smAfter = dtb__583 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (let nd_uscrut29 = dtb__565 in (match nd_uscrut29 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__588, dtb__589, dtb__590) -> (match dtb__589 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__590) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__591) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__591 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__591).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut28 = dtb__565 in (match nd_uscrut28 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__592, dtb__593, dtb__594) -> (match dtb__593 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__594) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__595) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__595 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__595).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut27 = dtb__565 in (match nd_uscrut27 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__596, dtb__597, dtb__598) -> (match dtb__597 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__598) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__599) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__599 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__599).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut25 = dtb__565 in (match nd_uscrut25 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__600, dtb__601, dtb__602) -> (match dtb__601 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__602) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__603) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__603 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__603).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut22 = dtb__565 in (match nd_uscrut22 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__604, dtb__605, dtb__606) -> (match dtb__605 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__606) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__607 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__607).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut21 = dtb__565 in (match nd_uscrut21 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__608, dtb__609, dtb__610) -> (match dtb__609 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__610) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__611) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__611 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__611).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__565 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__612, dtb__613, dtb__614) -> (match dtb__613 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__614) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__615) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__615 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__615).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__565 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__616, dtb__617, dtb__618) -> (match dtb__617 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__618) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__619) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__619 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__619).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut17 = dtb__565 in (match nd_uscrut17 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__620, dtb__621, dtb__622) -> (match dtb__621 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__622) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__623) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__623 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__623).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut15 = dtb__565 in (match nd_uscrut15 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__624, dtb__625, dtb__626) -> (match dtb__625 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__626) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__627) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__627 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__627).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut12 = dtb__565 in (match nd_uscrut12 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__628, dtb__629, dtb__630) -> (match dtb__629 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__630) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__631) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__631 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__631).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut10 = dtb__565 in (match nd_uscrut10 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__632, dtb__633, dtb__634) -> (match dtb__633 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__634) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__635) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__635 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__635).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__565 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__636, dtb__637, dtb__638) -> (match dtb__637 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__638) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__639) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__639 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__639).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__565 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__640, dtb__641, dtb__642) -> (match dtb__641 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__642) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__643) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__643 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__643).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut6 = dtb__565 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__644, dtb__645, dtb__646) -> (match dtb__645 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__646) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__647) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__647 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__647).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut4 = dtb__565 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__648, dtb__649, dtb__650) -> (match dtb__649 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__650) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__566) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__651) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__651 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__565, (dtb__651).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> failwith "DT: impossible branch"
))

# 1368 "app/Vuna/Target/Native/Regs.vuna"
let v_refOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__652, dtb__653) -> (if (dtb__653 = mc0) then 1 else 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__654) -> (if (dtb__654 = mc0) then 1 else 0)
  | _ -> 0
))

# 1365 "app/Vuna/Target/Native/Regs.vuna"
let v_labelRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (acc + ((v_refOf lbl) i)))) 0) instrs))

# 1251 "app/Vuna/Target/Native/Regs.vuna"
let v_safeArmLabels = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (fun (l : string) -> (if (((v_labelRefCount l) instrs) = 0) then (((v_quadRefCount l) instrs) = 1) else false))) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) tables)))

# 1399 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSelectLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__655) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (mc0, dtb__655))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1403 "app/Vuna/Target/Native/Regs.vuna"
let v_selectOk = (fun (whole : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (if (if (if (if (if (if (if (if (v_isChainDstReg (m).f_SelMatch_smDst) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg a) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) else false) then (Core.v_not ((v_touchesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smMiddle)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smBound)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smSlow)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smSlow)) else false) then (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__656) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__657, dtb__658) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__659) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__660, dtb__661, dtb__662) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__663, dtb__664, dtb__665) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__666) -> false
  | _ -> failwith "DT: impossible branch"
) else false) then (((v_labelRefCount (m).f_SelMatch_smLabel) whole) = 1) else false) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smAfter) else false))

# 1427 "app/Vuna/Target/Native/Regs.vuna"
let v_selectEmit = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg a) (m).f_SelMatch_smDst) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (a)))), Core.C_List_Nil))) in (let middle = ((B_dData_dList.v_map (v_retargetRax (m).f_SelMatch_smDst)) (m).f_SelMatch_smMiddle) in (let cmp = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smBound)), Core.C_List_Nil)) in (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__667) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__668, dtb__669) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__670) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__671, dtb__672, dtb__673) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__674, dtb__675, dtb__676) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__677) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1385 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectOnce = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__678, dtb__679) -> (let nd_uscrut5 = dtb__678 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__680, dtb__681) -> (match dtb__680 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__682) -> (match dtb__682 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__681 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__683) -> (match (v_matchSel dtb__679) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__684) -> (if (((v_selectOk mc0) dtb__683) dtb__684) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((v_selectEmit dtb__683) dtb__684)) (dtb__684).f_SelMatch_smAfter))) else ((v_foldSelectLift dtb__678) ((v_foldSelectOnce mc0) dtb__679)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSelectLift dtb__678) ((v_foldSelectOnce mc0) dtb__679))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldSelectLift dtb__678) ((v_foldSelectOnce mc0) dtb__679))
)
  | _ -> ((v_foldSelectLift dtb__678) ((v_foldSelectOnce mc0) dtb__679))
)
  | _ -> ((v_foldSelectLift dtb__678) ((v_foldSelectOnce mc0) dtb__679))
)
  | _ -> ((v_foldSelectLift dtb__678) ((v_foldSelectOnce mc0) dtb__679))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1376 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectFuel = (fun (fuel : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((v_foldSelectOnce instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__685) -> ((v_foldSelectFuel (fuel - 1)) dtb__685)
  | _ -> failwith "DT: impossible branch"
)))

# 1373 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSelectPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_foldSelectFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 1460 "app/Vuna/Target/Native/Regs.vuna"
let v_guardThreshold = (fun (g : t_ThrGuard) -> (if ((g).f_ThrGuard_tgCc = "jg") then (let nd_uscrut1 = (g).f_ThrGuard_tgTest in (match nd_uscrut1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__686, dtb__687) -> (match dtb__686 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__688) -> (match dtb__687 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__689) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__688; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__689 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__690, dtb__691) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__690) dtb__691) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__690; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))

# 1518 "app/Vuna/Target/Native/Regs.vuna"
let v_rotatedEdge = (fun (g0 : t_ThrGuard) (g1 : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_invertJcc (g0).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__692) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) (Core.C_List__x58__x58_ ((g1).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((g1).f_ThrGuard_tgCc, (g1).f_ThrGuard_tgTarget)), (Core.C_List__x58__x58_ ((g0).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__692, (v_fallLabelOf g0))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((v_fallLabelOf g1))), Core.C_List_Nil)))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1499 "app/Vuna/Target/Native/Regs.vuna"
let v_rotatedBlock = (fun (g0 : t_ThrGuard) (guards : t_ThrGuard Core.t_List) (_u : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (_u : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match (v_guardThreshold g0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__693) -> (let r0 = (B_dData_dTuple_dOps.v_firstOf dtb__693) in (let k0 = (B_dData_dTuple_dOps.v_secondOf dtb__693) in (match ((v_lookupGuard (g0).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (match (v_guardThreshold dtb__694) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__695) -> (let r1 = (B_dData_dTuple_dOps.v_firstOf dtb__695) in (let k1 = (B_dData_dTuple_dOps.v_secondOf dtb__695) in (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r0) r1) then (k0 < k1) else false) then (((v_rotatedEdge g0) dtb__694) pre) else B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1545 "app/Vuna/Target/Native/Regs.vuna"
let v_jccHoldsSigned = (fun (mc0 : string) (mc1 : int) (mc2 : int) -> (if (mc0 = "jg") then (B_dData_dMaybe.C_Maybe_Just ((mc1 > mc2))) else (if (mc0 = "jge") then (B_dData_dMaybe.C_Maybe_Just ((mc1 >= mc2))) else (if (mc0 = "jl") then (B_dData_dMaybe.C_Maybe_Just ((mc1 < mc2))) else (if (mc0 = "jle") then (B_dData_dMaybe.C_Maybe_Just ((mc1 <= mc2))) else (if (mc0 = "je") then (B_dData_dMaybe.C_Maybe_Just ((mc1 = mc2))) else (if (mc0 = "jz") then (B_dData_dMaybe.C_Maybe_Just ((mc1 = mc2))) else (if (mc0 = "jne") then (B_dData_dMaybe.C_Maybe_Just ((Core.v_not (mc1 = mc2)))) else (if (mc0 = "jnz") then (B_dData_dMaybe.C_Maybe_Just ((Core.v_not (mc1 = mc2)))) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 1527 "app/Vuna/Target/Native/Regs.vuna"
let v_guardOutcome = (fun (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (let nd_uscrut2 = (g).f_ThrGuard_tgTest in (match nd_uscrut2 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__696, dtb__697) -> (match dtb__696 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__698) -> (match dtb__697 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__699) -> (match ((v_constAt dtb__698) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__700) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__700) dtb__699)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__701, dtb__702) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__701) dtb__702) then (match ((v_constAt dtb__701) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__703) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__703) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1559 "app/Vuna/Target/Native/Regs.vuna"
let rec v_resolveGuardEdge = (fun (guards : t_ThrGuard Core.t_List) (fuel : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_guardOutcome pre) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__704) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((if dtb__704 then (g).f_ThrGuard_tgTarget else (v_fallLabelOf g)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = true }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_invertJcc (g).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (match ((v_lookupGuard (g).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__706) -> (match ((((v_resolveGuardEdge guards) (fuel - 1)) pre) dtb__706) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__707) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__705, (v_fallLabelOf g))), (B_dData_dTuple_dOps.v_firstOf dtb__707))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__707) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__705, (v_fallLabelOf g))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((g).f_ThrGuard_tgTarget)), Core.C_List_Nil)))))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1587 "app/Vuna/Target/Native/Regs.vuna"
let rec v_dropLastJmp = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__708, dtb__709) -> (match dtb__709 with
  | Core.C_List_Nil -> (match dtb__708 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__710) -> (if (dtb__710 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastJmp mc0) dtb__709) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__711) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__708, dtb__711))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
))

# 1578 "app/Vuna/Target/Native/Regs.vuna"
let v_trimFallthrough = (fun (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_nextBlockLabel rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__712) -> (match ((v_dropLastJmp dtb__712) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__713) -> dtb__713
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
))

# 1480 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlock = (fun (guards : t_ThrGuard Core.t_List) (i : int) (b : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut4 = (v_splitTerm b) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | B_dData_dMaybe.C_Maybe_Just (dtb__714) -> (match dtb__714 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__715; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__716; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__717 } -> (match dtb__716 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__718) -> (match ((v_lookupGuard dtb__718) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__719) -> (match (((((v_rotatedBlock dtb__719) guards) i) dtb__715) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> dtb__720
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_resolveGuardEdge guards) 8) dtb__715) dtb__719) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> (if (B_dData_dTuple_dOps.v_secondOf dtb__721) then ((v_trimFallthrough rest) ((B_dData_dList.v_append dtb__715) (B_dData_dTuple_dOps.v_firstOf dtb__721))) else b)
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | _ -> failwith "DT: impossible branch"
)
  | _ -> b
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1475 "app/Vuna/Target/Native/Regs.vuna"
let rec v_rotateGuardBlocksGo = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : int) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__722, dtb__723) -> ((B_dData_dList.v_append ((((v_rotateGuardBlock mc0) mc1) dtb__722) dtb__723)) (((v_rotateGuardBlocksGo mc0) (mc1 + 1)) dtb__723))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1472 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlocks = (fun (guards : t_ThrGuard Core.t_List) (blocks : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (((v_rotateGuardBlocksGo guards) 0) blocks))

# 1627 "app/Vuna/Target/Native/Regs.vuna"
let v_selfBodySub = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__724, dtb__725) -> (match dtb__724 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__726) -> (if (v_straightBetween dtb__725) then (let nd_uscrut5 = (v_lastInstr dtb__725) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__727) -> (match dtb__727 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__728, dtb__729, dtb__730) -> (if (dtb__728 = "sub") then (match dtb__730 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__731) -> (if (dtb__731 >= 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__729; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__731 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (dtb__728 = "add") then (match dtb__730 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__732) -> (if (dtb__732 <= (0 - 1)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__729; B_dData_dTuple.f_Tuple2_t2_u1 = (0 - dtb__732) })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1639 "app/Vuna/Target/Native/Regs.vuna"
let v_selfGuard = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__733, dtb__734) -> (match dtb__733 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__735) -> (match dtb__734 with
  | Core.C_List__x58__x58_ (dtb__736, dtb__737) -> (match dtb__736 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__738, dtb__739) -> (match dtb__737 with
  | Core.C_List__x58__x58_ (dtb__740, dtb__741) -> (match dtb__740 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__742, dtb__743) -> (match dtb__741 with
  | Core.C_List_Nil -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__738) dtb__739) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__738; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__742; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__743 })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1609 "app/Vuna/Target/Native/Regs.vuna"
let rec v_rotateSelfBlocks = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__744, dtb__745) -> (match dtb__745 with
  | Core.C_List__x58__x58_ (dtb__746, dtb__747) -> (match (v_selfBodySub dtb__744) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__748) -> (let nd_uscrut9 = (v_selfGuard dtb__746) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__744) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__746, dtb__747))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__749) -> (match dtb__749 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__750; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__751; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__752 } -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg (B_dData_dTuple_dOps.v_firstOf dtb__748)) dtb__750) then ((B_dData_dTuple_dOps.v_secondOf dtb__748) >= 1) else false) then (dtb__751 = "jg") else false) then ((B_dData_dList.v_append dtb__744) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", dtb__752)), Core.C_List_Nil))) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__746, dtb__747))))) else ((B_dData_dList.v_append dtb__744) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__746, dtb__747)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__744) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__746, dtb__747))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> dtb__744
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1606 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateSelfLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_rotateSelfBlocks (v_splitBlocks instrs)))

# 1665 "app/Vuna/Target/Native/Regs.vuna"
let v_flagCandidateRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rbx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R12, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R13, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R14, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R15, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))))))))))))))))))))))))

# 1671 "app/Vuna/Target/Native/Regs.vuna"
let v_isCallLike = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__753) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__754) -> true
  | _ -> false
))

# 1668 "app/Vuna/Target/Native/Regs.vuna"
let v_hasCallLike = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_isCallLike i)))) false) instrs))

# 1696 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTestAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__755, dtb__756) -> (match dtb__755 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__757) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__757) mc0)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__758, dtb__759) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__758) mc0) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__759) mc0) else false)
  | _ -> false
))

# 1707 "app/Vuna/Target/Native/Regs.vuna"
let v_refsLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__760, dtb__761) -> (dtb__761 = mc0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__762) -> (dtb__762 = mc0)
  | _ -> false
))

# 1712 "app/Vuna/Target/Native/Regs.vuna"
let rec v_allBefore = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__763, dtb__764) -> (match dtb__763 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__765; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__766 } -> (if (dtb__765 < mc0) then ((v_allBefore mc0) dtb__764) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1716 "app/Vuna/Target/Native/Regs.vuna"
let rec v_nthInstr = (fun (n : int) (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__767, dtb__768) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__767)) else ((v_nthInstr (n - 1)) dtb__768))
  | _ -> failwith "DT: impossible branch"
)))

# 1701 "app/Vuna/Target/Native/Regs.vuna"
let v_labelBefore = (fun (idx : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (idx - 1)) instrs) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__769) -> (match dtb__769 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__770) -> (B_dData_dMaybe.C_Maybe_Just (dtb__770))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1677 "app/Vuna/Target/Native/Regs.vuna"
let v_flagRegDead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let reads = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (let nd_uscrut3 = reads in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__771, dtb__772) -> (match dtb__772 with
  | Core.C_List_Nil -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__771) in (if ((v_guardTestAt r) (B_dData_dTuple_dOps.v_secondOf dtb__771)) then (match ((v_labelBefore idx) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__773) -> (let refs = ((B_dData_dList.v_filter (fun (q : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((v_refsLabel dtb__773) (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))))) (v_indexInstrs instrs)) in ((v_allBefore (idx - 1)) refs))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))
  | _ -> false
)
  | _ -> false
))))

# 1739 "app/Vuna/Target/Native/Regs.vuna"
let v_droppableWrite = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__774, dtb__775) -> (match dtb__774 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__776) -> (match dtb__775 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__777) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__776) mc0)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__778) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__776) mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 1725 "app/Vuna/Target/Native/Regs.vuna"
let v_writesAfterRead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let idx = (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__779, dtb__780) -> (match dtb__780 with
  | Core.C_List_Nil -> (B_dData_dTuple_dOps.v_firstOf dtb__779)
  | _ -> (0 - 1)
)
  | _ -> (0 - 1)
)) in (if (idx < 0) then Core.C_List_Nil else ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) > idx) then ((v_droppableWrite r) (B_dData_dTuple_dOps.v_secondOf p)) else false))) (v_indexInstrs instrs))))))

# 1651 "app/Vuna/Target/Native/Regs.vuna"
let v_dropDeadFlagWrites = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasCallLike instrs) then instrs else (let dead = ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_flagRegDead instrs) r))) v_flagCandidateRegs) in (if ((B_dData_dList.v_length dead) = 0) then instrs else (let drop = ((B_dData_dList.v_concatMap (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_writesAfterRead instrs) r))) dead) in ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) drop)))) (v_indexInstrs instrs))))))))

# 1759 "app/Vuna/Target/Native/Regs.vuna"
let rec v_targetGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__781, dtb__782) -> (match dtb__781 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__783) -> (((v_targetGo (Core.C_List__x58__x58_ (dtb__783, mc0))) mc1) dtb__782)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__784, dtb__785) -> (if (if ((v_memStr dtb__785) mc0) then (Core.v_not ((v_memStr dtb__785) mc1)) else false) then (((v_targetGo mc0) (Core.C_List__x58__x58_ (dtb__785, mc1))) dtb__782) else (((v_targetGo mc0) mc1) dtb__782))
  | _ -> (((v_targetGo mc0) mc1) dtb__782)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1756 "app/Vuna/Target/Native/Regs.vuna"
let v_backwardJccTargets = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_targetGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1788 "app/Vuna/Target/Native/Regs.vuna"
let rec v_blockLength = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__786, dtb__787) -> (match dtb__786 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__788) -> 0
  | _ -> (1 + (v_blockLength dtb__787))
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1774 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_alignGo = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__789, dtb__790) -> (match dtb__789 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__791) -> (Core.C_List__x58__x58_ (dtb__789, (((v_alignGo true) mc1) dtb__790)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__792) -> (if (if (if (if ((v_memStr dtb__792) mc1) then (Core.v_not mc0) else false) then ((v_blockLength dtb__790) <= 16) else false) then ((v_blockLength dtb__790) > 0) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), (Core.C_List__x58__x58_ (dtb__789, (((v_alignGo true) mc1) dtb__790))))) else (Core.C_List__x58__x58_ (dtb__789, (((v_alignGo false) mc1) dtb__790))))
  | _ -> (Core.C_List__x58__x58_ (dtb__789, (((v_alignGo false) mc1) dtb__790)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1750 "app/Vuna/Target/Native/Regs.vuna"
let v_alignSmallLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let targets = (v_backwardJccTargets instrs) in (((v_alignGo false) targets) instrs)))

# 1823 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneArms = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__793) -> (let nd_uscrut4 = dtb__793 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__794, dtb__795) -> (match dtb__795 with
  | Core.C_List__x58__x58_ (dtb__796, dtb__797) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__794; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__796 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1844 "app/Vuna/Target/Native/Regs.vuna"
let v_producer01 = (fun (i : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (i - 1)) pre) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__798) -> (match dtb__798 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__799, dtb__800, dtb__801) -> (if (dtb__799 = "xor") then (match dtb__800 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__801 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__802) -> (if (dtb__802 = 1) then (let nd_uscrut9 = ((v_nthInstr (i - 2)) pre) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__803) -> (match dtb__803 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__804, dtb__805) -> (match dtb__805 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
)
  | _ -> false
) else false)
  | _ -> false
)
  | _ -> false
)))

# 1833 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneWrite = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__806) -> (let i = (B_dData_dTuple_dOps.v_firstOf dtb__806) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__806) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__807, dtb__808) -> (match dtb__807 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__809) -> (match dtb__808 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__810) -> (match dtb__810 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__809) r) then ((v_producer01 i) pre) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1802 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneEdge = (fun (d : t_ThrDisp) (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (if (Core.v_not ((v_zeroOneWrite (d).f_ThrDisp_tdReg) pre)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((d).f_ThrDisp_tdHi < 1) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_zeroOneArms d) tables) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__811) -> (match (v_invertJcc (guard).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__812) -> (let arm0 = (B_dData_dTuple_dOps.v_firstOf dtb__811) in (let arm1 = (B_dData_dTuple_dOps.v_secondOf dtb__811) in (let fall = (v_fallLabelOf guard) in (let tests = (if ((v_fastGuardOnTest guard) pre) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((guard).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (arm0))) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest ((d).f_ThrDisp_tdReg, (d).f_ThrDisp_tdReg)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", arm0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil))))))) in (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__812, fall)), Core.C_List_Nil)))) tail)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1208 "app/Vuna/Target/Native/Regs.vuna"
let v_threadBlock = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) (deadRegs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (block : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut8 = (v_splitTerm block) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | B_dData_dMaybe.C_Maybe_Just (dtb__813) -> (match dtb__813 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__814; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__815; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__816 } -> (match dtb__815 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__817) -> (match ((v_lookupGuard dtb__817) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (match ((v_lookupDisp (dtb__818).f_ThrGuard_tgTarget) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__819) -> (match ((v_constAt (dtb__819).f_ThrDisp_tdReg) dtb__814) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__820) -> (match (v_invertJcc (dtb__818).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__821) -> (let caseK = (((v_targetOfConst dtb__819) tables) dtb__820) in (let fall = (v_fallLabelOf dtb__818) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (caseK))) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (caseK)), Core.C_List_Nil))) in (let tests = (if (((((v_fastGuardEdge dtb__818) dtb__814) caseK) safeArms) safeDisps) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((dtb__818).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let pre2 = (if ((v_memReg (dtb__819).f_ThrDisp_tdReg) deadRegs) then ((v_dropConstWrite (dtb__819).f_ThrDisp_tdReg) dtb__814) else dtb__814) in ((B_dData_dList.v_append pre2) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__821, fall)), Core.C_List_Nil)))) tail)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_zeroOneEdge dtb__819) dtb__818) dtb__814) tables) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__822) -> dtb__822
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | _ -> block
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1292 "app/Vuna/Target/Native/Regs.vuna"
let rec v_threadBlocks = (fun (mc0 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : t_ThrGuard Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc6 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc6 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__823, dtb__824) -> ((B_dData_dList.v_append ((((((((v_threadBlock mc0) mc1) mc2) mc3) mc4) mc5) dtb__823) dtb__824)) (((((((v_threadBlocks mc0) mc1) mc2) mc3) mc4) mc5) dtb__824))
  | _ -> failwith "DT: impossible branch"
))

# 1861 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldDivChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__825, dtb__826) -> (let nd_uscrut4 = dtb__825 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__827, dtb__828) -> (match dtb__827 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__829) -> (match dtb__829 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__828 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__830) -> (let nd_uscrut9 = dtb__826 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__831, dtb__832) -> (match dtb__831 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__833, dtb__834, dtb__835) -> (if (dtb__833 = "sub") then (match dtb__834 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__835 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__836) -> (match dtb__832 with
  | Core.C_List__x58__x58_ (dtb__837, dtb__838) -> (match dtb__837 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__839, dtb__840, dtb__841, dtb__842) -> (match dtb__838 with
  | Core.C_List__x58__x58_ (dtb__843, dtb__844) -> (match dtb__843 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__845, dtb__846, dtb__847) -> (if (dtb__845 = "shl") then (match dtb__846 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__847 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__848) -> (if (dtb__848 = 1) then (match dtb__844 with
  | Core.C_List__x58__x58_ (dtb__849, dtb__850) -> (match dtb__849 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__851, dtb__852, dtb__853) -> (if (dtb__851 = "cmovns") then (match dtb__853 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__854) -> (match dtb__850 with
  | Core.C_List__x58__x58_ (dtb__855, dtb__856) -> (match dtb__855 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__857, dtb__858, dtb__859) -> (if (dtb__857 = "sar") then (match dtb__859 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__860) -> (match dtb__856 with
  | Core.C_List__x58__x58_ (dtb__861, dtb__862) -> (match dtb__861 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__863, dtb__864) -> (match dtb__863 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__865) -> (match dtb__864 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__866) -> (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__840) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__854) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__839) dtb__852) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__852) dtb__858) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__858) dtb__866) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__865) dtb__830) else false) then (v_isScratchReg dtb__839) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__830) dtb__839)) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__836) dtb__839)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", dtb__830, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__836)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__839, dtb__830, dtb__841, dtb__842)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__830, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__830, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__839)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__830, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__860)))), (v_foldDivChains dtb__862))))))))))) else (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826))))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
) else (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826))))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
) else (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826))))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
) else (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826))))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
) else (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826))))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
) else (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826))))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__825, (v_foldDivChains dtb__826)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1902 "app/Vuna/Target/Native/Regs.vuna"
let v_setsFlagsOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")))

# 1912 "app/Vuna/Target/Native/Regs.vuna"
let v_operandReads = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__867, dtb__868) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__867)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__869) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__869)
  | _ -> false
))

# 1885 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldDivSignChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__870, dtb__871) -> (let nd_uscrut4 = dtb__870 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__872, dtb__873) -> (match dtb__872 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__874) -> (match dtb__874 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__873 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__875) -> (let nd_uscrut9 = dtb__871 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__876, dtb__877) -> (match dtb__876 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__878, dtb__879, dtb__880) -> (match dtb__879 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__877 with
  | Core.C_List__x58__x58_ (dtb__881, dtb__882) -> (match dtb__881 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__883, dtb__884, dtb__885) -> (match dtb__882 with
  | Core.C_List__x58__x58_ (dtb__886, dtb__887) -> (match dtb__886 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__888, dtb__889, dtb__890) -> (if (dtb__888 = "cmovns") then (match dtb__890 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__891) -> (match dtb__887 with
  | Core.C_List__x58__x58_ (dtb__892, dtb__893) -> (match dtb__892 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__894, dtb__895, dtb__896) -> (if (dtb__894 = "sar") then (match dtb__896 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__897) -> (match dtb__893 with
  | Core.C_List__x58__x58_ (dtb__898, dtb__899) -> (match dtb__898 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__900, dtb__901) -> (match dtb__900 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__902) -> (match dtb__901 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__903) -> (if (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__884) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__891) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__883) dtb__889) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__889) dtb__895) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__895) dtb__903) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__902) dtb__875) else false) then (v_isScratchReg dtb__883) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__875) dtb__883)) else false) then (v_setsFlagsOp dtb__878) else false) then (Core.v_not ((v_operandReads dtb__875) dtb__880)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__878, dtb__875, dtb__880)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__883, dtb__875, dtb__885)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__875, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__883)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__875, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__897)))), (v_foldDivSignChains dtb__899))))))))) else (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871))))
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
) else (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871))))
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
) else (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871))))
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__870, (v_foldDivSignChains dtb__871)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1946 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroFlagOp = (fun (op : string) -> (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "inc")) then true else (op = "dec")))

# 1940 "app/Vuna/Target/Native/Regs.vuna"
let v_prevFlagsHere = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__904) -> (match dtb__904 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__905, dtb__906) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc1) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_zeroFlagOp dtb__905) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__907, dtb__908, dtb__909) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__908) mc1) then (v_zeroFlagOp dtb__907) else false)
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1957 "app/Vuna/Target/Native/Regs.vuna"
let v_signFlagCond = (fun (cond : string) -> (if (if (if (if (if (if (if (if (if (cond = "je") then true else (cond = "jz")) then true else (cond = "jne")) then true else (cond = "jnz")) then true else (cond = "jl")) then true else (cond = "jle")) then true else (cond = "jg")) then true else (cond = "jge")) then true else (cond = "js")) then true else (cond = "jns")))

# 1953 "app/Vuna/Target/Native/Regs.vuna"
let v_signFlagJump = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__910, dtb__911) -> (v_signFlagCond dtb__910)
  | _ -> false
))

# 1927 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_testGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__912, dtb__913) -> (match dtb__912 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__914, dtb__915) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__914) dtb__915) then ((v_prevFlagsHere mc0) dtb__914) else false) then (match dtb__913 with
  | Core.C_List__x58__x58_ (dtb__916, dtb__917) -> (if (v_signFlagJump dtb__916) then ((v_testGo mc0) dtb__913) else (Core.C_List__x58__x58_ (dtb__912, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__912))) dtb__913))))
  | Core.C_List_Nil -> ((v_testGo mc0) dtb__913)
  | _ -> failwith "DT: impossible branch"
) else (Core.C_List__x58__x58_ (dtb__912, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__912))) dtb__913))))
  | _ -> (Core.C_List__x58__x58_ (dtb__912, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__912))) dtb__913)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1924 "app/Vuna/Target/Native/Regs.vuna"
let v_dropRedundantTests = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_testGo B_dData_dMaybe.C_Maybe_Nothing) instrs))

# 1316 "app/Vuna/Target/Native/Regs.vuna"
let v_optimizeDispatch = (fun (raw : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let folded = (v_foldSelectPass (v_hoistLoopConsts (v_foldConstCopies raw))) in (let instrs = folded in (let disps = (v_collectDisps instrs) in (let guards = (v_collectGuards instrs) in (if ((B_dData_dList.v_length guards) = 0) then instrs else (let tables = (v_collectTables instrs) in (let safeArms = ((v_safeArmLabels instrs) tables) in (let safeDisps = ((B_dData_dList.v_filter (fun (l : string) -> (((v_labelRefCount l) instrs) = 1))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) disps)) in (let blocks = ((B_dData_dList.v_map (v_addFallLabelToBlock guards)) (v_splitBlocks instrs)) in (let deadRegs = (((v_deadStateRegs disps) guards) instrs) in (let threaded = (((((((v_threadBlocks disps) tables) guards) safeArms) safeDisps) deadRegs) blocks) in (v_alignSmallLoops (v_foldDivSignChains (v_foldDivChains (v_dropRedundantTests (v_dropDeadFlagWrites (v_rotateSelfLoops ((v_rotateGuardBlocks guards) (v_splitBlocks threaded))))))))))))))))))))

# 59 "app/Vuna/Target/Native/Regs.vuna"
let v_rpBody = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__918; f_RegPlan_rpSaved = dtb__919 } -> dtb__918
  | _ -> failwith "DT: impossible branch"
))

# 60 "app/Vuna/Target/Native/Regs.vuna"
let v_rpSaved = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__920; f_RegPlan_rpSaved = dtb__921 } -> dtb__921
  | _ -> failwith "DT: impossible branch"
))

# 504 "app/Vuna/Target/Native/Regs.vuna"
let v_ssReg = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__922; f_SpillSpan_ssStart = dtb__923; f_SpillSpan_ssEnd = dtb__924 } -> dtb__922
  | _ -> failwith "DT: impossible branch"
))

# 505 "app/Vuna/Target/Native/Regs.vuna"
let v_ssStart = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__925; f_SpillSpan_ssStart = dtb__926; f_SpillSpan_ssEnd = dtb__927 } -> dtb__926
  | _ -> failwith "DT: impossible branch"
))

# 506 "app/Vuna/Target/Native/Regs.vuna"
let v_ssEnd = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__928; f_SpillSpan_ssStart = dtb__929; f_SpillSpan_ssEnd = dtb__930 } -> dtb__930
  | _ -> failwith "DT: impossible branch"
))

# 951 "app/Vuna/Target/Native/Regs.vuna"
let v_tdReg = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__931; f_ThrDisp_tdHi = dtb__932; f_ThrDisp_tdFall = dtb__933; f_ThrDisp_tdTable = dtb__934 } -> dtb__931
  | _ -> failwith "DT: impossible branch"
))

# 952 "app/Vuna/Target/Native/Regs.vuna"
let v_tdHi = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__935; f_ThrDisp_tdHi = dtb__936; f_ThrDisp_tdFall = dtb__937; f_ThrDisp_tdTable = dtb__938 } -> dtb__936
  | _ -> failwith "DT: impossible branch"
))

# 953 "app/Vuna/Target/Native/Regs.vuna"
let v_tdFall = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__939; f_ThrDisp_tdHi = dtb__940; f_ThrDisp_tdFall = dtb__941; f_ThrDisp_tdTable = dtb__942 } -> dtb__941
  | _ -> failwith "DT: impossible branch"
))

# 954 "app/Vuna/Target/Native/Regs.vuna"
let v_tdTable = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__943; f_ThrDisp_tdHi = dtb__944; f_ThrDisp_tdFall = dtb__945; f_ThrDisp_tdTable = dtb__946 } -> dtb__946
  | _ -> failwith "DT: impossible branch"
))

# 957 "app/Vuna/Target/Native/Regs.vuna"
let v_tgLabel = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__947; f_ThrGuard_tgTest = dtb__948; f_ThrGuard_tgCc = dtb__949; f_ThrGuard_tgTarget = dtb__950 } -> dtb__947
  | _ -> failwith "DT: impossible branch"
))

# 958 "app/Vuna/Target/Native/Regs.vuna"
let v_tgTest = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__951; f_ThrGuard_tgTest = dtb__952; f_ThrGuard_tgCc = dtb__953; f_ThrGuard_tgTarget = dtb__954 } -> dtb__952
  | _ -> failwith "DT: impossible branch"
))

# 959 "app/Vuna/Target/Native/Regs.vuna"
let v_tgCc = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__955; f_ThrGuard_tgTest = dtb__956; f_ThrGuard_tgCc = dtb__957; f_ThrGuard_tgTarget = dtb__958 } -> dtb__957
  | _ -> failwith "DT: impossible branch"
))

# 960 "app/Vuna/Target/Native/Regs.vuna"
let v_tgTarget = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__959; f_ThrGuard_tgTest = dtb__960; f_ThrGuard_tgCc = dtb__961; f_ThrGuard_tgTarget = dtb__962 } -> dtb__962
  | _ -> failwith "DT: impossible branch"
))

# 1341 "app/Vuna/Target/Native/Regs.vuna"
let v_smMiddle = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__963; f_SelMatch_smBound = dtb__964; f_SelMatch_smCc = dtb__965; f_SelMatch_smLabel = dtb__966; f_SelMatch_smSlow = dtb__967; f_SelMatch_smDst = dtb__968; f_SelMatch_smAfter = dtb__969 } -> dtb__963
  | _ -> failwith "DT: impossible branch"
))

# 1342 "app/Vuna/Target/Native/Regs.vuna"
let v_smBound = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__970; f_SelMatch_smBound = dtb__971; f_SelMatch_smCc = dtb__972; f_SelMatch_smLabel = dtb__973; f_SelMatch_smSlow = dtb__974; f_SelMatch_smDst = dtb__975; f_SelMatch_smAfter = dtb__976 } -> dtb__971
  | _ -> failwith "DT: impossible branch"
))

# 1343 "app/Vuna/Target/Native/Regs.vuna"
let v_smCc = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__977; f_SelMatch_smBound = dtb__978; f_SelMatch_smCc = dtb__979; f_SelMatch_smLabel = dtb__980; f_SelMatch_smSlow = dtb__981; f_SelMatch_smDst = dtb__982; f_SelMatch_smAfter = dtb__983 } -> dtb__979
  | _ -> failwith "DT: impossible branch"
))

# 1344 "app/Vuna/Target/Native/Regs.vuna"
let v_smLabel = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__984; f_SelMatch_smBound = dtb__985; f_SelMatch_smCc = dtb__986; f_SelMatch_smLabel = dtb__987; f_SelMatch_smSlow = dtb__988; f_SelMatch_smDst = dtb__989; f_SelMatch_smAfter = dtb__990 } -> dtb__987
  | _ -> failwith "DT: impossible branch"
))

# 1345 "app/Vuna/Target/Native/Regs.vuna"
let v_smSlow = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__991; f_SelMatch_smBound = dtb__992; f_SelMatch_smCc = dtb__993; f_SelMatch_smLabel = dtb__994; f_SelMatch_smSlow = dtb__995; f_SelMatch_smDst = dtb__996; f_SelMatch_smAfter = dtb__997 } -> dtb__995
  | _ -> failwith "DT: impossible branch"
))

# 1346 "app/Vuna/Target/Native/Regs.vuna"
let v_smDst = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__998; f_SelMatch_smBound = dtb__999; f_SelMatch_smCc = dtb__1000; f_SelMatch_smLabel = dtb__1001; f_SelMatch_smSlow = dtb__1002; f_SelMatch_smDst = dtb__1003; f_SelMatch_smAfter = dtb__1004 } -> dtb__1003
  | _ -> failwith "DT: impossible branch"
))

# 1347 "app/Vuna/Target/Native/Regs.vuna"
let v_smAfter = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1005; f_SelMatch_smBound = dtb__1006; f_SelMatch_smCc = dtb__1007; f_SelMatch_smLabel = dtb__1008; f_SelMatch_smSlow = dtb__1009; f_SelMatch_smDst = dtb__1010; f_SelMatch_smAfter = dtb__1011 } -> dtb__1011
  | _ -> failwith "DT: impossible branch"
))
