open Vuna_runtime
type t_RegPlan = { f_RegPlan_rpBody : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List; f_RegPlan_rpSaved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List }
and t_SpillSpan = { f_SpillSpan_ssReg : Vuna_dTarget_dNative_dModel.t_Reg; f_SpillSpan_ssStart : int; f_SpillSpan_ssEnd : int }
and t_ThrDisp = { f_ThrDisp_tdReg : Vuna_dTarget_dNative_dModel.t_Reg; f_ThrDisp_tdHi : int; f_ThrDisp_tdFall : string; f_ThrDisp_tdTable : string }
and t_ThrGuard = { f_ThrGuard_tgLabel : string; f_ThrGuard_tgTest : Vuna_dTarget_dNative_dModel.t_Instr; f_ThrGuard_tgCc : string; f_ThrGuard_tgTarget : string }
and t_SelMatch = { f_SelMatch_smMiddle : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List; f_SelMatch_smBound : Vuna_dTarget_dNative_dModel.t_Operand; f_SelMatch_smCc : string; f_SelMatch_smLabel : string; f_SelMatch_smSlow : Vuna_dTarget_dNative_dModel.t_Operand; f_SelMatch_smDst : Vuna_dTarget_dNative_dModel.t_Reg; f_SelMatch_smAfter : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List }

# 41 "Vuna/Target/Native/Regs.vuna"
let v_maxPromoted = 5

# 48 "Vuna/Target/Native/Regs.vuna"
let v_maxExtraPromoted = 2

# 51 "Vuna/Target/Native/Regs.vuna"
let v_extraPromotableRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))

# 55 "Vuna/Target/Native/Regs.vuna"
let v_promotableRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rbx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R12, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R13, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R14, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R15, Core.C_List_Nil))))))))))

# 66 "Vuna/Target/Native/Regs.vuna"
let v_slotOffOf = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__0, dtb__1) -> (match dtb__0 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (B_dData_dMaybe.C_Maybe_Just (dtb__1))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 70 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectMaybe = (fun (mc0 : int B_dData_dMaybe.t_Maybe Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (Core.C_List__x58__x58_ (dtb__4, (v_collectMaybe dtb__3)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectMaybe dtb__3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Target/Native/Regs.vuna"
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

# 93 "Vuna/Target/Native/Regs.vuna"
let v_scoreBump = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (off : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) (dtb__21 + 1)) tbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) 1) tbl)
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Target/Native/Regs.vuna"
let v_slotScoresOf = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, int) B_dContainer_dHashMap.t_HashMap) (off : int) -> ((v_scoreBump acc) off))) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) Core.C_List_Nil)) ((B_dData_dList.v_concatMap v_instrSlotOffs) instrs)))

# 99 "Vuna/Target/Native/Regs.vuna"
let v_slotScoreOf = (fun (tbl : (int, int) B_dContainer_dHashMap.t_HashMap) (off : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) off) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> dtb__22
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Target/Native/Regs.vuna"
let rec v_bestOf = (fun (mc0 : int Core.t_List) (mc1 : (int, int) B_dContainer_dHashMap.t_HashMap) (mc2 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (let score = ((v_slotScoreOf mc1) dtb__23) in (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_bestOf dtb__24) mc1) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = score })))
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (if (score > (B_dData_dTuple_dOps.v_secondOf dtb__25)) then (((v_bestOf dtb__24) mc1) (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = score }))) else (((v_bestOf dtb__24) mc1) mc2))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_withoutInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (mc0 = dtb__26) then dtb__27 else (Core.C_List__x58__x58_ (dtb__26, ((v_withoutInt mc0) dtb__27))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 106 "Vuna/Target/Native/Regs.vuna"
let rec v_pickTop = (fun (k : int) (candidates : int Core.t_List) (scores : (int, int) B_dContainer_dHashMap.t_HashMap) -> (if (k <= 0) then Core.C_List_Nil else (match (((v_bestOf candidates) scores) B_dData_dMaybe.C_Maybe_Nothing) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (let slot = (B_dData_dTuple_dOps.v_firstOf dtb__28) in (let score = (B_dData_dTuple_dOps.v_secondOf dtb__28) in (if (score <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (slot, (((v_pickTop (k - 1)) ((v_withoutInt slot) candidates)) scores))))))
  | _ -> failwith "DT: impossible branch"
)))

# 136 "Vuna/Target/Native/Regs.vuna"
let rec v_lookupSlot = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__29) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__29))) else ((v_lookupSlot mc0) dtb__30))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Target/Native/Regs.vuna"
let v_substOperand = (fun (reps : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (op : Vuna_dTarget_dNative_dModel.t_Operand) -> (match (v_slotOffOf op) with
  | B_dData_dMaybe.C_Maybe_Nothing -> op
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match ((v_lookupSlot dtb__31) reps) with
  | B_dData_dMaybe.C_Maybe_Nothing -> op
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__32))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Target/Native/Regs.vuna"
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

# 169 "Vuna/Target/Native/Regs.vuna"
let v_isScratchReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 172 "Vuna/Target/Native/Regs.vuna"
let v_isPromotedReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rbx) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R12)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R13)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R14)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R15)))

# 180 "Vuna/Target/Native/Regs.vuna"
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

# 190 "Vuna/Target/Native/Regs.vuna"
let v_operandUsesReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__56, dtb__57, dtb__58) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__56) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__57))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__59, dtb__60) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__59)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__61) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__61)
  | _ -> false
))

# 196 "Vuna/Target/Native/Regs.vuna"
let v_replaceOperandReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc2 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__62, dtb__63, dtb__64) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__62) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (mc1, dtb__63, dtb__64)) else (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__63) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__62, mc1, dtb__64)) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__62, dtb__63, dtb__64))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__65, dtb__66) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__65) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (mc1, dtb__66)) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__65, dtb__66)))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__67) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__67) then (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)) else (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__67)))
  | _ -> mc2
))

# 205 "Vuna/Target/Native/Regs.vuna"
let v_replaceReg = (fun (s : Vuna_dTarget_dNative_dModel.t_Reg) (src : Vuna_dTarget_dNative_dModel.t_Reg) (x : Vuna_dTarget_dNative_dModel.t_Reg) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg s) x) then src else x))

# 208 "Vuna/Target/Native/Regs.vuna"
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
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__86, dtb__87) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 ((((v_replaceOperandReg mc0) mc1) dtb__86), (((v_replaceReg mc0) mc1) dtb__87)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__88, dtb__89) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 ((((v_replaceOperandReg mc0) mc1) dtb__88), (((v_replaceReg mc0) mc1) dtb__89)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__90, dtb__91) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 ((((v_replaceOperandReg mc0) mc1) dtb__90), (((v_replaceReg mc0) mc1) dtb__91)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 (dtb__92, dtb__93) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp32 ((((v_replaceOperandReg mc0) mc1) dtb__92), dtb__93))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__94, dtb__95) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem ((((v_replaceOperandReg mc0) mc1) dtb__94), (((v_replaceReg mc0) mc1) dtb__95)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__96, dtb__97) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__96, (((v_replaceOperandReg mc0) mc1) dtb__97)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__98, dtb__99) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore ((((v_replaceOperandReg mc0) mc1) dtb__98), dtb__99))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__100, dtb__101) -> (Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__100, (((v_replaceOperandReg mc0) mc1) dtb__101)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__102, dtb__103, dtb__104) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__102, dtb__103, (((v_replaceOperandReg mc0) mc1) dtb__104)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__105, dtb__106) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((((v_replaceOperandReg mc0) mc1) dtb__105), (((v_replaceOperandReg mc0) mc1) dtb__106)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__107, dtb__108, dtb__109) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__107, dtb__108, (((v_replaceOperandReg mc0) mc1) dtb__109)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__110, dtb__111) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__110, (((v_replaceOperandReg mc0) mc1) dtb__111)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__112) -> (Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 ((if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__112) then mc1 else dtb__112)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__113, dtb__114, dtb__115, dtb__116) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__113, (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__114) then mc1 else dtb__114), dtb__115, dtb__116))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__117, dtb__118, dtb__119) -> (Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__117, (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__118) then mc1 else dtb__118), dtb__119))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__120, dtb__121) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__120, (((v_replaceOperandReg mc0) mc1) dtb__121)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__122, dtb__123) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((((v_replaceOperandReg mc0) mc1) dtb__122), (((v_replaceOperandReg mc0) mc1) dtb__123)))
  | _ -> mc2
))

# 245 "Vuna/Target/Native/Regs.vuna"
let rec v_scratchFreeAfter = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__124, dtb__125) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__124) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__124) then true else (match dtb__124 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__126, dtb__127) -> false
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__128) -> false
  | _ -> (if (v_blockBoundary dtb__124) then true else ((v_scratchFreeAfter mc0) dtb__125))
)))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Target/Native/Regs.vuna"
let rec v_scratchFoldPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__129, dtb__130) -> (let nd_uscrut4 = dtb__129 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__131, dtb__132) -> (match dtb__131 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__133) -> (match dtb__132 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__134) -> (match dtb__130 with
  | Core.C_List__x58__x58_ (dtb__135, dtb__136) -> (if (if (if (if (if (v_isScratchReg dtb__133) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__133) dtb__134)) else false) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg dtb__133) dtb__135) else false) then (Core.v_not ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg dtb__133) dtb__135)) else false) then ((v_scratchFreeAfter dtb__133) dtb__136) else false) then (let rewritten = (((v_replaceInstrReg dtb__133) dtb__134) dtb__135) in (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg dtb__133) rewritten) then (Core.C_List__x58__x58_ (dtb__129, (v_scratchFoldPass dtb__130))) else (Core.C_List__x58__x58_ (rewritten, (v_scratchFoldPass dtb__136))))) else (Core.C_List__x58__x58_ (dtb__129, (v_scratchFoldPass dtb__130))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__129, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core.C_List__x58__x58_ (dtb__129, (v_scratchFoldPass dtb__130)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__129, (v_scratchFoldPass dtb__130)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__129, (v_scratchFoldPass dtb__130)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Target/Native/Regs.vuna"
let v_isRaxMiddle = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__137, dtb__138, dtb__139) -> (match dtb__138 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (v_isScratchReg dtb__138)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__140, dtb__141) -> (match dtb__140 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__142) -> (v_isScratchReg dtb__142)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__143, dtb__144) -> true
  | _ -> false
))

# 287 "Vuna/Target/Native/Regs.vuna"
let v_middleOperandUses = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__145, dtb__146) -> ((v_operandUsesReg mc0) dtb__146)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__147, dtb__148) -> ((v_operandUsesReg mc0) dtb__148)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__149, dtb__150, dtb__151) -> ((v_operandUsesReg mc0) dtb__151)
  | _ -> true
))

# 293 "Vuna/Target/Native/Regs.vuna"
let v_retargetRax = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__152, dtb__153) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__152, mc0, dtb__153))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__154, dtb__155, dtb__156) -> (match dtb__155 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__154, mc0, dtb__156))
  | _ -> mc1
)
  | _ -> mc1
))

# 308 "Vuna/Target/Native/Regs.vuna"
let rec v_anyMiddleTouches = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__157, dtb__158) -> (if ((v_middleOperandUses mc0) dtb__157) then true else ((v_anyMiddleTouches mc0) dtb__158))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Target/Native/Regs.vuna"
let v_odd = (fun (n : int) -> ((n - ((if 2 = 0 then failwith "division by zero" else n / 2) * 2)) = 1))

# 339 "Vuna/Target/Native/Regs.vuna"
let v_prologueOf = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dTarget_dNative_dModel.C_Instr_IPush (_heta0)))) saved)) (if (v_odd (B_dData_dList.v_length saved)) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil)) else Core.C_List_Nil)))

# 344 "Vuna/Target/Native/Regs.vuna"
let v_teardownInstrs = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append (if (v_odd (B_dData_dList.v_length saved)) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dTarget_dNative_dModel.C_Instr_IPop (_heta0)))) (B_dData_dList.v_reverse saved))))

# 351 "Vuna/Target/Native/Regs.vuna"
let v_epilogueOf = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))))) ((B_dData_dList.v_append (v_teardownInstrs saved)) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil)))))

# 356 "Vuna/Target/Native/Regs.vuna"
let rec v_restoreTailJumps = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__159, dtb__160) -> (let nd_uscrut5 = dtb__159 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__161) -> (match dtb__161 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (let nd_uscrut7 = dtb__160 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__162 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__164) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_teardownInstrs mc0)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__164)), ((v_restoreTailJumps mc0) dtb__163)))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__165) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_teardownInstrs mc0)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__165)), ((v_restoreTailJumps mc0) dtb__163)))))
  | _ -> (Core.C_List__x58__x58_ (dtb__159, ((v_restoreTailJumps mc0) dtb__160)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__159, ((v_restoreTailJumps mc0) dtb__160)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__159, ((v_restoreTailJumps mc0) dtb__160)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__159, ((v_restoreTailJumps mc0) dtb__160)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Target/Native/Regs.vuna"
let v_isArgReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rdi) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rdx)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rcx)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R8)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R9)))

# 177 "Vuna/Target/Native/Regs.vuna"
let v_isChainDstReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (v_isPromotedReg r) then true else (v_isArgReg r)))

# 298 "Vuna/Target/Native/Regs.vuna"
let rec v_takeRaxChain = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> (if (mc0 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = dtb__166 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__168, dtb__169) -> (match dtb__168 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__170) -> (match dtb__169 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__171) -> (match dtb__171 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (v_isChainDstReg dtb__170) then (Core.v_not ((v_anyMiddleTouches dtb__170) mc1)) else false) then (Core.v_not ((v_anyMiddleTouches Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc1)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__170; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__167 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (if (v_isRaxMiddle dtb__166) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__166, mc1))) dtb__167) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__166) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__166, mc1))) dtb__167) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__166) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__166, mc1))) dtb__167) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__166) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__166, mc1))) dtb__167) else B_dData_dMaybe.C_Maybe_Nothing)
)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Target/Native/Regs.vuna"
let rec v_raxChainFuel = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__172, dtb__173)) else (let nd_uscrut5 = dtb__172 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__174, dtb__175) -> (match dtb__174 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__176) -> (match dtb__176 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__175 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__177) -> (let nd_uscrut10 = (((v_takeRaxChain 16) Core.C_List_Nil) dtb__173) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__172, ((v_raxChainFuel (mc0 - 1)) dtb__173)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__179; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__180; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__181 } -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__177) dtb__179) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__179)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__177)))), Core.C_List_Nil))) in (if ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__181) then ((B_dData_dList.v_append init) ((B_dData_dList.v_append ((B_dData_dList.v_map (v_retargetRax dtb__179)) dtb__180)) ((v_raxChainFuel (mc0 - 1)) dtb__181))) else (Core.C_List__x58__x58_ (dtb__172, ((v_raxChainFuel (mc0 - 1)) dtb__173)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (Core.C_List__x58__x58_ (dtb__172, ((v_raxChainFuel (mc0 - 1)) dtb__173)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__172, ((v_raxChainFuel (mc0 - 1)) dtb__173)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__172, ((v_raxChainFuel (mc0 - 1)) dtb__173)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__172, ((v_raxChainFuel (mc0 - 1)) dtb__173)))
)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Target/Native/Regs.vuna"
let v_raxChainPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_raxChainFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 414 "Vuna/Target/Native/Regs.vuna"
let v_repMovInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> true
  | _ -> false
))

# 411 "Vuna/Target/Native/Regs.vuna"
let v_hasRepMov = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_repMovInstr i)))) false) instrs))

# 434 "Vuna/Target/Native/Regs.vuna"
let v_straightPromoteMin = 4

# 506 "Vuna/Target/Native/Regs.vuna"
let v_touchesReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i)) then true else ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) false) instrs))

# 531 "Vuna/Target/Native/Regs.vuna"
let rec v_overlapsLive = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : t_SpillSpan Core.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__182, dtb__183) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) (dtb__182).f_SpillSpan_ssReg) then (mc2 <= (dtb__182).f_SpillSpan_ssEnd) else false) then ((dtb__182).f_SpillSpan_ssStart <= mc3) else false) then true else ((((v_overlapsLive mc0) dtb__183) mc2) mc3))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 522 "Vuna/Target/Native/Regs.vuna"
let rec v_pickSpillTmpFrom = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc4 : t_SpillSpan Core.t_List) (mc5 : int) (mc6 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__184, dtb__185) -> (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__184) mc1) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__184) mc2)) then true else ((v_touchesReg dtb__184) mc3)) then true else ((((v_overlapsLive dtb__184) mc4) mc5) mc6)) then (((((((v_pickSpillTmpFrom dtb__185) mc1) mc2) mc3) mc4) mc5) mc6) else (B_dData_dMaybe.C_Maybe_Just (dtb__184)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 518 "Vuna/Target/Native/Regs.vuna"
let v_pickSpillTmp = (fun (src : Vuna_dTarget_dNative_dModel.t_Reg) (dst : Vuna_dTarget_dNative_dModel.t_Reg) (between : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (live : t_SpillSpan Core.t_List) (start : int) (end_ : int) -> (((((((v_pickSpillTmpFrom (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))))))) src) dst) between) live) start) end_))

# 540 "Vuna/Target/Native/Regs.vuna"
let v_straightBetween = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then (Core.v_not (v_blockBoundary i)) else false))) true) instrs))

# 579 "Vuna/Target/Native/Regs.vuna"
let v_foldSlotLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_SpillSpan) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (mc0, (B_dData_dTuple_dOps.v_firstOf dtb__186))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__186) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Target/Native/Regs.vuna"
let rec v_replaceSlotLoad = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__187, dtb__188) -> (let nd_uscrut6 = dtb__187 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__189, dtb__190) -> (match dtb__189 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__191) -> (match dtb__190 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__192, dtb__193) -> (match dtb__192 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__193 = mc0) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__191)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)))), dtb__188)) else (Core.C_List__x58__x58_ (dtb__187, (((v_replaceSlotLoad mc0) mc1) dtb__188))))
  | _ -> (Core.C_List__x58__x58_ (dtb__187, (((v_replaceSlotLoad mc0) mc1) dtb__188)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__187, (((v_replaceSlotLoad mc0) mc1) dtb__188)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__187, (((v_replaceSlotLoad mc0) mc1) dtb__188)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__187, (((v_replaceSlotLoad mc0) mc1) dtb__188)))
))
  | _ -> failwith "DT: impossible branch"
))

# 604 "Vuna/Target/Native/Regs.vuna"
let v_cacheCap = 8

# 608 "Vuna/Target/Native/Regs.vuna"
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

# 626 "Vuna/Target/Native/Regs.vuna"
let v_sameKey = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (b : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_regKey a) = (v_regKey b)))

# 629 "Vuna/Target/Native/Regs.vuna"
let v_cacheableReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (Core.v_not ((v_sameKey r) Vuna_dTarget_dNative_dModel.C_Reg_Rsp)) then (Core.v_not ((v_sameKey r) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)) else false))

# 632 "Vuna/Target/Native/Regs.vuna"
let rec v_cacheLookup = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__194 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 } -> (if (dtb__196 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__197)) else ((v_cacheLookup mc0) dtb__195))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Target/Native/Regs.vuna"
let rec v_cacheHas = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__198, dtb__199) -> (match dtb__198 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> (if (if (dtb__200 = mc0) then ((v_sameKey mc1) dtb__201) else false) then true else (((v_cacheHas mc0) mc1) dtb__199))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Target/Native/Regs.vuna"
let v_cachePut = (fun (off : int) (r : Vuna_dTarget_dNative_dModel.t_Reg) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (if (Core.v_not (v_cacheableReg r)) then true else (((v_cacheHas off) r) cache)) then cache else ((B_dData_dList.v_take v_cacheCap) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = r }, cache)))))

# 644 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_cacheDropSlot = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__202, dtb__203) -> (match dtb__202 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__205 } -> (if (dtb__204 = mc0) then ((v_cacheDropSlot mc0) dtb__203) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__205 }, ((v_cacheDropSlot mc0) dtb__203))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_cacheKillReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__206, dtb__207) -> (match dtb__206 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> (if ((v_sameKey mc0) dtb__209) then ((v_cacheKillReg mc0) dtb__207) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 }, ((v_cacheKillReg mc0) dtb__207))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Target/Native/Regs.vuna"
let v_cacheKillRegs = (fun (regs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_cacheKillReg r) acc))) cache) regs))

# 657 "Vuna/Target/Native/Regs.vuna"
let v_cacheKillSlots = (fun (offs : int Core.t_List) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (off : int) -> ((v_cacheDropSlot off) acc))) cache) offs))

# 698 "Vuna/Target/Native/Regs.vuna"
let v_callerSavedRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))))))))))))))))

# 661 "Vuna/Target/Native/Regs.vuna"
let v_cacheWrittenRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__210, dtb__211) -> (Core.C_List__x58__x58_ (dtb__211, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__212, dtb__213) -> (Core.C_List__x58__x58_ (dtb__213, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__214, dtb__215) -> (Core.C_List__x58__x58_ (dtb__215, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__216, dtb__217) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__218, dtb__219) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Core.C_List_Nil))))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Core.C_List_Nil))))))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__220) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__221) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__222) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__223) -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__224) -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__225, dtb__226) -> (Core.C_List__x58__x58_ (dtb__225, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__227, dtb__228) -> (Core.C_List__x58__x58_ (dtb__227, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__229, dtb__230) -> (Core.C_List__x58__x58_ (dtb__229, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__231) -> (Core.C_List__x58__x58_ (dtb__231, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__232) -> (Core.C_List__x58__x58_ (dtb__232, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__233) -> (Core.C_List__x58__x58_ (dtb__233, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__234, dtb__235) -> (Core.C_List__x58__x58_ (dtb__235, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__236, dtb__237, dtb__238) -> (Core.C_List__x58__x58_ (dtb__237, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__239, dtb__240, dtb__241) -> (Core.C_List__x58__x58_ (dtb__240, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__242, dtb__243) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__244, dtb__245, dtb__246, dtb__247) -> (Core.C_List__x58__x58_ (dtb__244, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__248, dtb__249) -> (Core.C_List__x58__x58_ (dtb__248, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__250, dtb__251, dtb__252) -> (Core.C_List__x58__x58_ (dtb__250, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__253, dtb__254) -> (Core.C_List__x58__x58_ (dtb__253, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__255, dtb__256) -> (Core.C_List__x58__x58_ (dtb__255, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__257, dtb__258) -> (match dtb__257 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__259) -> (Core.C_List__x58__x58_ (dtb__259, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 721 "Vuna/Target/Native/Regs.vuna"
let v_negSlotOff = (fun (off : int) -> (if (off < 0) then (Core.C_List__x58__x58_ (off, Core.C_List_Nil)) else Core.C_List_Nil))

# 702 "Vuna/Target/Native/Regs.vuna"
let v_cacheSlotWriteOffs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__260) -> (match dtb__260 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__261, dtb__262) -> (match dtb__261 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__262)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__263) -> (match dtb__263 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__264, dtb__265) -> (match dtb__264 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__265)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__266) -> (match dtb__266 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__267, dtb__268) -> (match dtb__267 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__268)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__269, dtb__270) -> (match dtb__269 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__271, dtb__272) -> (match dtb__271 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__272)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__273, dtb__274) -> (match dtb__273 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__275, dtb__276) -> (match dtb__275 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__276)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__277, dtb__278) -> (match dtb__277 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__279, dtb__280) -> (match dtb__279 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__280)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__281, dtb__282) -> (match dtb__281 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__283, dtb__284) -> (match dtb__283 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__284)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__285, dtb__286) -> (match dtb__285 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__287, dtb__288) -> (match dtb__287 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__288)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__289, dtb__290) -> (match dtb__289 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__291, dtb__292) -> (match dtb__291 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__292)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__293, dtb__294) -> (match dtb__293 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__295, dtb__296) -> (match dtb__295 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__296)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__297, dtb__298) -> (match dtb__297 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__299, dtb__300) -> (match dtb__299 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__300)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__301, dtb__302) -> (match dtb__301 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__303, dtb__304) -> (match dtb__303 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__304)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__305, dtb__306) -> (match dtb__305 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__307, dtb__308) -> (match dtb__307 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__308)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__309, dtb__310) -> (match dtb__309 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__311, dtb__312) -> (match dtb__311 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__312)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 726 "Vuna/Target/Native/Regs.vuna"
let v_cacheBoundary = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__313) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__314) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__315) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__316) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__317) -> true
  | _ -> false
))

# 736 "Vuna/Target/Native/Regs.vuna"
let v_cacheAfter = (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((v_cacheKillSlots (v_cacheSlotWriteOffs i)) ((v_cacheKillRegs (v_cacheWrittenRegs i)) cache)))

# 741 "Vuna/Target/Native/Regs.vuna"
let v_cacheStep = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__318, dtb__319) -> (match dtb__318 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__320, dtb__321) -> (match dtb__320 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__319 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__322) -> (if (dtb__321 < 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__321) dtb__322) ((v_cacheDropSlot dtb__321) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__321)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__322)))), Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__321)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__322)))), Core.C_List_Nil)) })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__323) -> (match dtb__319 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__324, dtb__325) -> (match dtb__324 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (if (dtb__325 < 0) then (v_cacheableReg dtb__323) else false) then (match ((v_cacheLookup dtb__325) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (if ((v_sameKey dtb__323) dtb__326) then { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__325) dtb__323) ((v_cacheKillReg dtb__323) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__323)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__326)))), Core.C_List_Nil)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__325) dtb__323) ((v_cacheKillReg dtb__323) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__323)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__325)))), Core.C_List_Nil)) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheKillReg dtb__323) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__323)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__325)))), Core.C_List_Nil)) })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
))

# 756 "Vuna/Target/Native/Regs.vuna"
let rec v_cacheGo = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__327, dtb__328) -> (let p = ((v_cacheStep mc0) dtb__327) in ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) ((v_cacheGo (B_dData_dTuple_dOps.v_firstOf p)) dtb__328)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Target/Native/Regs.vuna"
let v_instrTakesFrameAddr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__329, dtb__330, dtb__331, dtb__332) -> ((v_sameKey dtb__330) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__333, dtb__334, dtb__335) -> ((v_sameKey dtb__334) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | _ -> false
))

# 763 "Vuna/Target/Native/Regs.vuna"
let v_frameAddressTaken = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrTakesFrameAddr i)))) false) instrs))

# 772 "Vuna/Target/Native/Regs.vuna"
let v_cacheSlotLoads = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_frameAddressTaken instrs) then instrs else ((v_cacheGo Core.C_List_Nil) instrs)))

# 796 "Vuna/Target/Native/Regs.vuna"
let v_isSetccTarget = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (v_isPromotedReg r) then true else (v_isArgReg r)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 800 "Vuna/Target/Native/Regs.vuna"
let rec v_setccRaxDead = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__336, dtb__337) -> (let nd_uscrut4 = dtb__336 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__338, dtb__339, dtb__340) -> (if (dtb__338 = "xor") then (match dtb__339 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__340 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__341) -> (match dtb__341 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then true else (if (v_blockBoundary dtb__336) then true else (v_setccRaxDead dtb__337))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then true else (if (v_blockBoundary dtb__336) then true else (v_setccRaxDead dtb__337))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then true else (if (v_blockBoundary dtb__336) then true else (v_setccRaxDead dtb__337))))
) else (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then true else (if (v_blockBoundary dtb__336) then true else (v_setccRaxDead dtb__337)))))
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__336) then true else (if (v_blockBoundary dtb__336) then true else (v_setccRaxDead dtb__337))))
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 781 "Vuna/Target/Native/Regs.vuna"
let rec v_retargetSetccPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__342, dtb__343) -> (let nd_uscrut4 = dtb__342 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__344, dtb__345, dtb__346) -> (if (dtb__344 = "xor") then (match dtb__345 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__346 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__347) -> (let nd_uscrut9 = dtb__343 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> (match dtb__348 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__350, dtb__351) -> (match dtb__349 with
  | Core.C_List__x58__x58_ (dtb__352, dtb__353) -> (match dtb__352 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__354, dtb__355) -> (match dtb__355 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__353 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (match dtb__356 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__358, dtb__359) -> (match dtb__358 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__360) -> (match dtb__359 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__361) -> (match dtb__361 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__347) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_isSetccTarget dtb__360) else false) then (Core.v_not ((v_operandUsesReg dtb__360) dtb__350)) else false) then (Core.v_not ((v_operandUsesReg dtb__360) dtb__351)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__350)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__351)) else false) then (v_setccRaxDead dtb__357) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", dtb__360, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__360)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__350, dtb__351)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__354, dtb__360)), (v_retargetSetccPass dtb__357))))))) else (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343))))
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
) else (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343))))
  | _ -> (Core.C_List__x58__x58_ (dtb__342, (v_retargetSetccPass dtb__343)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 859 "Vuna/Target/Native/Regs.vuna"
let rec v_firstLabelGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__362, dtb__363) -> (match dtb__362 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__364) -> (B_dData_dMaybe.C_Maybe_Just (mc0))
  | _ -> ((v_firstLabelGo (mc0 + 1)) dtb__363)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 856 "Vuna/Target/Native/Regs.vuna"
let v_firstLabelIndex = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_firstLabelGo 0) instrs))

# 880 "Vuna/Target/Native/Regs.vuna"
let v_isHoistReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R8) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R9)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 884 "Vuna/Target/Native/Regs.vuna"
let v_needsImm64 = (fun (k : int) -> (if (if (k > 2147483647) then true else (k < (0 - 2147483648))) then (k <> 4294967295) else false))

# 887 "Vuna/Target/Native/Regs.vuna"
let rec v_countWrites = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__365, dtb__366) -> ((if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__365) then 1 else 0) + ((v_countWrites mc0) dtb__366))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 894 "Vuna/Target/Native/Regs.vuna"
let rec v_firstReadGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__367, dtb__368) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc1) dtb__367) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_firstReadGo (mc0 + 1)) mc1) dtb__368))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 891 "Vuna/Target/Native/Regs.vuna"
let v_firstReadIndex = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_firstReadGo 0) r) instrs))

# 870 "Vuna/Target/Native/Regs.vuna"
let v_hoistableAt = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__369, dtb__370) -> (match dtb__369 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__371) -> (match dtb__370 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__372) -> (if (if (if (v_isHoistReg dtb__371) then (v_needsImm64 dtb__372) else false) then (((v_countWrites dtb__371) mc2) = 1) else false) then (match ((v_firstReadIndex dtb__371) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> (dtb__373 > mc0)
  | _ -> failwith "DT: impossible branch"
) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 901 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_indexInstrsGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__374, dtb__375) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__374 }, ((v_indexInstrsGo (mc0 + 1)) dtb__375)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 898 "Vuna/Target/Native/Regs.vuna"
let v_indexInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_indexInstrsGo 0) xs))

# 866 "Vuna/Target/Native/Regs.vuna"
let v_hoistableConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (((v_hoistableAt (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) instrs))) (v_indexInstrs instrs)))

# 905 "Vuna/Target/Native/Regs.vuna"
let rec v_memIndex = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__376, dtb__377) -> (if (mc0 = dtb__376) then true else ((v_memIndex mc0) dtb__377))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 909 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertAt = (fun (n : int) xs ys -> (if (n <= 0) then ((B_dData_dList.v_append xs) ys) else (match ys with
  | Core.C_List_Nil -> xs
  | Core.C_List__x58__x58_ (dtb__378, dtb__379) -> (Core.C_List__x58__x58_ (dtb__378, (((v_insertAt (n - 1)) xs) dtb__379)))
  | _ -> failwith "DT: impossible branch"
)))

# 931 "Vuna/Target/Native/Regs.vuna"
let v_shiftOperandOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__380, dtb__381) -> (match dtb__380 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__381 > 0) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (dtb__381 + mc0))) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__381)))
  | _ -> mc1
)
  | _ -> mc1
))

# 923 "Vuna/Target/Native/Regs.vuna"
let v_shiftInstrOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__382, dtb__383, dtb__384) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__382, dtb__383, ((v_shiftOperandOff mc0) dtb__384)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__385, dtb__386, dtb__387) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__385, dtb__386, ((v_shiftOperandOff mc0) dtb__387)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__388, dtb__389) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__388, ((v_shiftOperandOff mc0) dtb__389)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__390, dtb__391) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp (((v_shiftOperandOff mc0) dtb__390), ((v_shiftOperandOff mc0) dtb__391)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__392, dtb__393) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov (((v_shiftOperandOff mc0) dtb__392), ((v_shiftOperandOff mc0) dtb__393)))
  | _ -> mc1
))

# 920 "Vuna/Target/Native/Regs.vuna"
let v_shiftPositiveOffsets = (fun bytes -> (B_dData_dList.v_map (v_shiftInstrOff bytes)))

# 935 "Vuna/Target/Native/Regs.vuna"
let v_isScalarCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> true
  | _ -> false
))

# 939 "Vuna/Target/Native/Regs.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__394, dtb__395) -> (if (mc0 = dtb__394) then true else ((v_memStr mc0) dtb__395))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 853 "Vuna/Target/Native/Regs.vuna"
let v_addBack = (fun (l : string) (seen : string Core.t_List) (acc : string Core.t_List) -> (if (if ((v_memStr l) seen) then (Core.v_not ((v_memStr l) acc)) else false) then (Core.C_List__x58__x58_ (l, acc)) else acc))

# 842 "Vuna/Target/Native/Regs.vuna"
let rec v_backTargetsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__396, dtb__397) -> (match dtb__396 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__398) -> (((v_backTargetsGo (Core.C_List__x58__x58_ (dtb__398, mc0))) mc1) dtb__397)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__399) -> (((v_backTargetsGo mc0) (((v_addBack dtb__399) mc0) mc1)) dtb__397)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__400, dtb__401) -> (((v_backTargetsGo mc0) (((v_addBack dtb__401) mc0) mc1)) dtb__397)
  | _ -> (((v_backTargetsGo mc0) mc1) dtb__397)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 839 "Vuna/Target/Native/Regs.vuna"
let v_backTargetsOf = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_backTargetsGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 819 "Vuna/Target/Native/Regs.vuna"
let v_hoistLoopConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length (v_backTargetsOf instrs)) <> 1) then instrs else (match (v_firstLabelIndex instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (let hoisted = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) > dtb__402))) (v_hoistableConsts instrs)) in (if ((B_dData_dList.v_length hoisted) = 0) then instrs else (let consts = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hoisted) in (let dropped = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) hoisted) in (let kept = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) dropped)))) (v_indexInstrs instrs)) in (((v_insertAt dtb__402) consts) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) kept)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 943 "Vuna/Target/Native/Regs.vuna"
let rec v_memIntList = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__403, dtb__404) -> (if (mc0 = dtb__403) then true else ((v_memIntList mc0) dtb__404))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vuna/Target/Native/Regs.vuna"
let rec v_argBindGo = (fun (mc0 : int Core.t_List) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__405, dtb__406) -> (let nd_uscrut6 = dtb__405 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__407, dtb__408) -> (match dtb__407 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__409, dtb__410) -> (match dtb__409 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__408 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__411) -> (if (if ((v_memIntList dtb__410) mc0) then (v_isArgReg dtb__411) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__410; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__411 }, mc1))) dtb__406) else (((v_argBindGo mc0) mc1) dtb__406))
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__412) -> (match dtb__412 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__408 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__413) -> (let nd_uscrut11 = dtb__406 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__414, dtb__415) -> (match dtb__414 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__416, dtb__417) -> (match dtb__416 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__418, dtb__419) -> (match dtb__418 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__417 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__420) -> (match dtb__420 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (v_isArgReg dtb__413) then ((v_memIntList dtb__419) mc0) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__419; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__413 }, mc1))) dtb__415) else (((v_argBindGo mc0) mc1) dtb__406))
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
))
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__421) -> (B_dData_dList.v_reverse mc1)
  | _ -> (((v_argBindGo mc0) mc1) dtb__406)
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vuna/Target/Native/Regs.vuna"
let v_argBindReps = (fun (scalars : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_argBindGo scalars) Core.C_List_Nil) instrs))

# 488 "Vuna/Target/Native/Regs.vuna"
let v_slotAccessCount = (fun (off : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_memIntList off) (v_instrSlotOffs i)))) instrs)))

# 491 "Vuna/Target/Native/Regs.vuna"
let v_accessesSlot = (fun (off : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_memIntList off) (v_instrSlotOffs i)))

# 494 "Vuna/Target/Native/Regs.vuna"
let rec v_findSlotLoad = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__422, dtb__423) -> (if ((v_accessesSlot mc0) dtb__422) then (let nd_uscrut5 = dtb__422 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__424, dtb__425) -> (match dtb__424 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__426) -> (match dtb__425 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__427, dtb__428) -> (match dtb__427 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__428 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__426; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__423 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (let nd_uscrut5 = ((v_findSlotLoad mc0) dtb__423) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__429) -> (match dtb__429 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__430; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__431; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__432 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ (dtb__422, dtb__430)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__431; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__432 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotOnce = (fun (mc0 : int) (mc1 : t_SpillSpan Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__433, dtb__434) -> (let nd_uscrut7 = dtb__433 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__435, dtb__436) -> (match dtb__435 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__437, dtb__438) -> (match dtb__437 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__436 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__439) -> (if (if (if (dtb__438 < 0) then (v_isPromotedReg dtb__439) else false) then (((v_slotAccessCount dtb__438) mc2) = 2) else false) then (let nd_uscrut13 = ((v_findSlotLoad dtb__438) dtb__434) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434))
  | B_dData_dMaybe.C_Maybe_Just (dtb__440) -> (match dtb__440 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__441; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__442; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__443 } -> (if (v_straightBetween dtb__441) then (let loadIdx = ((mc0 + 1) + (B_dData_dList.v_length dtb__441)) in (match ((((((v_pickSpillTmp dtb__439) dtb__442) dtb__441) mc1) mc0) loadIdx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__444) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__444)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__439)))), (((v_replaceSlotLoad dtb__438) dtb__444) dtb__434))); B_dData_dTuple.f_Tuple2_t2_u1 = { f_SpillSpan_ssReg = dtb__444; f_SpillSpan_ssStart = mc0; f_SpillSpan_ssEnd = loadIdx } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434))
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434)))
  | _ -> ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434))
)
  | _ -> ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434))
)
  | _ -> ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434))
)
  | _ -> ((v_foldSlotLift dtb__433) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__434))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 546 "Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotFuel = (fun (fuel : int) (live : t_SpillSpan Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((((v_foldSlotOnce 0) live) instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (((v_foldSlotFuel (fuel - 1)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__445), live))) (B_dData_dTuple_dOps.v_firstOf dtb__445))
  | _ -> failwith "DT: impossible branch"
)))

# 543 "Vuna/Target/Native/Regs.vuna"
let v_foldSlotRoundTrips = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_foldSlotFuel ((B_dData_dList.v_length instrs) + 1)) Core.C_List_Nil) instrs))

# 947 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_filterInts = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__446, dtb__447) -> (if ((v_memIntList dtb__446) mc0) then ((v_filterInts mc0) dtb__447) else (Core.C_List__x58__x58_ (dtb__446, ((v_filterInts mc0) dtb__447))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 952 "Vuna/Target/Native/Regs.vuna"
let v_writesRegIn = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) false) instrs))

# 427 "Vuna/Target/Native/Regs.vuna"
let v_identityArgRepsAll = (fun (scalarOffs : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let safe = (Core.v_not (v_hasRepMov instrs)) in ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2) -> (if safe then (Core.v_not ((v_writesRegIn (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) instrs)) else false))) ((v_argBindReps scalarOffs) instrs))))

# 421 "Vuna/Target/Native/Regs.vuna"
let v_identityArgReps = (fun (scalarOffs : int Core.t_List) (carried : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2) -> ((v_memIntList (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) carried))) ((v_identityArgRepsAll scalarOffs) instrs)))

# 437 "Vuna/Target/Native/Regs.vuna"
let v_promoteLoops = (fun (slotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let scalarOffs = ((B_dData_dList.v_map (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> (v_isScalarCls (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) slotCls)) in (if (Core.v_not ((Vuna_dTarget_dNative_dLive.v_frameReused false) instrs)) then (let identity = ((v_identityArgRepsAll scalarOffs) instrs) in (let identityOffs = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) identity) in (let scores = (v_slotScoresOf instrs) in (let candidates = ((B_dData_dList.v_filter (fun (off : int) -> (if (Core.v_not ((v_memIntList off) identityOffs)) then (((v_slotScoreOf scores) off) >= v_straightPromoteMin) else false))) scalarOffs) in (let top = (((v_pickTop v_maxPromoted) candidates) scores) in (let rest = ((v_filterInts top) candidates) in (let extraRegs = ((B_dData_dList.v_take v_maxExtraPromoted) ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((v_writesRegIn r) instrs)))) v_extraPromotableRegs)) in (let extra = (((v_pickTop (B_dData_dList.v_length extraRegs)) rest) scores) in (let reps = ((B_dData_dList.v_append identity) ((B_dData_dList.v_append ((B_dData_dList.v_zip top) v_promotableRegs)) ((B_dData_dList.v_zip extra) extraRegs))) in (let saved = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_zip top) v_promotableRegs)) in (let saveBytes = ((bi_natMul 8 (B_dData_dList.v_length saved)) + (if (v_odd (B_dData_dList.v_length saved)) then 8 else 0)) in (let body0 = ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mapValueOperands (v_substOperand reps)) i))) instrs) in (let body1 = (if (saveBytes = 0) then body0 else ((v_shiftPositiveOffsets saveBytes) body0)) in (let body = (v_raxChainPass (v_scratchFoldPass body1)) in { f_RegPlan_rpBody = ((v_restoreTailJumps saved) body); f_RegPlan_rpSaved = saved })))))))))))))) else (let carried = (Vuna_dTarget_dNative_dLive.v_loopCarriedSlots instrs) in (let identity = (((v_identityArgReps scalarOffs) carried) instrs) in (let identityOffs = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) identity) in (let scores = (v_slotScoresOf instrs) in (let candidates = ((B_dData_dList.v_filter (fun (off : int) -> (if ((v_memIntList off) carried) then (Core.v_not ((v_memIntList off) identityOffs)) else false))) scalarOffs) in (let top = (((v_pickTop v_maxPromoted) candidates) scores) in (let rest = ((v_filterInts top) candidates) in (let extraRegs = ((B_dData_dList.v_take v_maxExtraPromoted) ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((v_writesRegIn r) instrs)))) v_extraPromotableRegs)) in (let extra = (((v_pickTop (B_dData_dList.v_length extraRegs)) rest) scores) in (let reps = ((B_dData_dList.v_append identity) ((B_dData_dList.v_append ((B_dData_dList.v_zip top) v_promotableRegs)) ((B_dData_dList.v_zip extra) extraRegs))) in (let saved = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_zip top) v_promotableRegs)) in (let saveBytes = ((bi_natMul 8 (B_dData_dList.v_length saved)) + (if (v_odd (B_dData_dList.v_length saved)) then 8 else 0)) in (let body0 = ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mapValueOperands (v_substOperand reps)) i))) instrs) in (let body1 = (if (saveBytes = 0) then body0 else ((v_shiftPositiveOffsets saveBytes) body0)) in (let body2 = (v_hoistLoopConsts body1) in (let body3 = (v_retargetSetccPass body2) in (let body = (v_raxChainPass (v_scratchFoldPass body3)) in { f_RegPlan_rpBody = ((v_restoreTailJumps saved) body); f_RegPlan_rpSaved = saved }))))))))))))))))))))

# 974 "Vuna/Target/Native/Regs.vuna"
let v_dispAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__448, dtb__449) -> (match dtb__448 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__450, dtb__451) -> (match dtb__450 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__452) -> (match dtb__451 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__453) -> (match dtb__449 with
  | Core.C_List__x58__x58_ (dtb__454, dtb__455) -> (match dtb__454 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__456, dtb__457) -> (if (dtb__456 = "ja") then (match dtb__455 with
  | Core.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__460, dtb__461) -> (match dtb__459 with
  | Core.C_List__x58__x58_ (dtb__462, dtb__463) -> (match dtb__462 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__464) -> (match dtb__464 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__465, dtb__466, dtb__467) -> (if (dtb__467 = 8) then (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__460) dtb__465) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__452) dtb__466) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_ThrDisp_tdReg = dtb__452; f_ThrDisp_tdHi = dtb__453; f_ThrDisp_tdFall = dtb__457; f_ThrDisp_tdTable = dtb__461 })) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 979 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectDisps = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__468, dtb__469) -> (match dtb__468 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__470) -> (match (v_dispAt dtb__469) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__471) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__470; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__471 }, (v_collectDisps dtb__469)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectDisps dtb__469)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectDisps dtb__469)
)
  | _ -> failwith "DT: impossible branch"
))

# 990 "Vuna/Target/Native/Regs.vuna"
let rec v_tableArms = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__472, dtb__473) -> (match dtb__472 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__474) -> (match (v_tableArms dtb__473) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__474, dtb__475))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__474, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__476) -> (v_tableArms dtb__473)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 998 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectTables = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__477, dtb__478) -> (match dtb__477 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__479) -> (match (v_tableArms dtb__478) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__479; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__480 }, (v_collectTables dtb__478)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectTables dtb__478)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectTables dtb__478)
)
  | _ -> failwith "DT: impossible branch"
))

# 1014 "Vuna/Target/Native/Regs.vuna"
let rec v_lookupDisp = (fun (mc0 : string) (mc1 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__481, dtb__482) -> (match dtb__481 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__483; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__484 } -> (if (mc0 = dtb__483) then (B_dData_dMaybe.C_Maybe_Just (dtb__484)) else ((v_lookupDisp mc0) dtb__482))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1008 "Vuna/Target/Native/Regs.vuna"
let v_isDispLabel = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (l : string) -> (match ((v_lookupDisp l) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__485) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1018 "Vuna/Target/Native/Regs.vuna"
let rec v_lookupGuard = (fun (mc0 : string) (mc1 : t_ThrGuard Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__486, dtb__487) -> (if (mc0 = (dtb__486).f_ThrGuard_tgLabel) then (B_dData_dMaybe.C_Maybe_Just (dtb__486)) else ((v_lookupGuard mc0) dtb__487))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1036 "Vuna/Target/Native/Regs.vuna"
let v_guardTest = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__488, dtb__489) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__490, dtb__491) -> true
  | _ -> false
))

# 1025 "Vuna/Target/Native/Regs.vuna"
let rec v_collectGuards = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__492, dtb__493) -> (match dtb__492 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__494) -> (let nd_uscrut5 = dtb__493 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__495, dtb__496) -> (match dtb__496 with
  | Core.C_List__x58__x58_ (dtb__497, dtb__498) -> (match dtb__497 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__499, dtb__500) -> (if (v_guardTest dtb__495) then (Core.C_List__x58__x58_ ({ f_ThrGuard_tgLabel = dtb__494; f_ThrGuard_tgTest = dtb__495; f_ThrGuard_tgCc = dtb__499; f_ThrGuard_tgTarget = dtb__500 }, (v_collectGuards dtb__498))) else (v_collectGuards dtb__493))
  | _ -> (v_collectGuards dtb__493)
)
  | _ -> (v_collectGuards dtb__493)
)
  | _ -> (v_collectGuards dtb__493)
))
  | _ -> (v_collectGuards dtb__493)
)
  | _ -> failwith "DT: impossible branch"
))

# 1041 "Vuna/Target/Native/Regs.vuna"
let v_invertJcc = (fun (mc0 : string) -> (if (mc0 = "jg") then (B_dData_dMaybe.C_Maybe_Just ("jle")) else (if (mc0 = "jle") then (B_dData_dMaybe.C_Maybe_Just ("jg")) else (if (mc0 = "jge") then (B_dData_dMaybe.C_Maybe_Just ("jl")) else (if (mc0 = "jl") then (B_dData_dMaybe.C_Maybe_Just ("jge")) else (if (mc0 = "ja") then (B_dData_dMaybe.C_Maybe_Just ("jbe")) else (if (mc0 = "jbe") then (B_dData_dMaybe.C_Maybe_Just ("ja")) else (if (mc0 = "jae") then (B_dData_dMaybe.C_Maybe_Just ("jb")) else (if (mc0 = "jb") then (B_dData_dMaybe.C_Maybe_Just ("jae")) else (if (mc0 = "je") then (B_dData_dMaybe.C_Maybe_Just ("jne")) else (if (mc0 = "jne") then (B_dData_dMaybe.C_Maybe_Just ("je")) else (if (mc0 = "jz") then (B_dData_dMaybe.C_Maybe_Just ("jnz")) else (if (mc0 = "jnz") then (B_dData_dMaybe.C_Maybe_Just ("jz")) else (if (mc0 = "js") then (B_dData_dMaybe.C_Maybe_Just ("jns")) else (if (mc0 = "jns") then (B_dData_dMaybe.C_Maybe_Just ("js")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))

# 1059 "Vuna/Target/Native/Regs.vuna"
let v_fallLabelOf = (fun (g : t_ThrGuard) -> ((g).f_ThrGuard_tgLabel ^ "x"))

# 1063 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertFallLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__501, dtb__502) -> (match dtb__501 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__503, dtb__504) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__503, dtb__504)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (mc0)), dtb__502))))
  | _ -> (Core.C_List__x58__x58_ (dtb__501, ((v_insertFallLabel mc0) dtb__502)))
)
  | _ -> failwith "DT: impossible branch"
))

# 1068 "Vuna/Target/Native/Regs.vuna"
let v_addFallLabelToBlock = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__505, dtb__506) -> (match dtb__505 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__507) -> (match ((v_lookupGuard dtb__507) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__508) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__507)), ((v_insertFallLabel (dtb__507 ^ "x")) dtb__506)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__507)), dtb__506))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
)
  | _ -> mc1
))

# 1079 "Vuna/Target/Native/Regs.vuna"
let rec v_splitGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc0)
  | Core.C_List__x58__x58_ (dtb__509, dtb__510) -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__509, Core.C_List_Nil))) dtb__510)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0)))
  | Core.C_List__x58__x58_ (dtb__511, dtb__512) -> (match dtb__511 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__513) -> (((v_splitGo (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0))) (Core.C_List__x58__x58_ (dtb__511, Core.C_List_Nil))) dtb__512)
  | _ -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__511, mc1))) dtb__512)
)
  | _ -> failwith "DT: impossible branch"
)
))

# 1076 "Vuna/Target/Native/Regs.vuna"
let v_splitBlocks = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_splitGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1111 "Vuna/Target/Native/Regs.vuna"
let rec v_hasLabelInstrs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__514, dtb__515) -> (match dtb__514 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__516) -> true
  | _ -> (v_hasLabelInstrs dtb__515)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1108 "Vuna/Target/Native/Regs.vuna"
let v_termAt = (fun (acc : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasLabelInstrs rest) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u1 = i; B_dData_dTuple.f_Tuple3_t3_u2 = rest }))))

# 1092 "Vuna/Target/Native/Regs.vuna"
let rec v_splitTermGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__517, dtb__518) -> (match dtb__517 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__519) -> (((v_termAt mc0) dtb__517) dtb__518)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__520) -> (((v_termAt mc0) dtb__517) dtb__518)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (((v_termAt mc0) dtb__517) dtb__518)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__521) -> (((v_termAt mc0) dtb__517) dtb__518)
  | _ -> ((v_splitTermGo (Core.C_List__x58__x58_ (dtb__517, mc0))) dtb__518)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1089 "Vuna/Target/Native/Regs.vuna"
let v_splitTerm = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_splitTermGo Core.C_List_Nil) instrs))

# 1118 "Vuna/Target/Native/Regs.vuna"
let rec v_lastWriteTo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__522, dtb__523) -> (match dtb__522 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__524; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__525 } -> (match ((v_lastWriteTo mc0) dtb__523) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (B_dData_dMaybe.C_Maybe_Just (dtb__526))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__525) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__524; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__525 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1125 "Vuna/Target/Native/Regs.vuna"
let rec v_readsAfterIndex = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : int) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__527, dtb__528) -> (match dtb__527 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__529; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__530 } -> (if (if (dtb__529 > mc1) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__530) else false) then true else (((v_readsAfterIndex mc0) mc1) dtb__528))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1130 "Vuna/Target/Native/Regs.vuna"
let v_constAt = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__531) -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__531) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__531) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__532, dtb__533) -> (match dtb__532 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__534) -> (match dtb__533 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__535) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__534) r) then (Core.v_not (((v_readsAfterIndex r) idx) (v_indexInstrs pre))) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__535)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> failwith "DT: impossible branch"
))

# 1143 "Vuna/Target/Native/Regs.vuna"
let v_dropConstWrite = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i)))) false) pre) then pre else ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (Core.v_not ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) pre)))

# 1153 "Vuna/Target/Native/Regs.vuna"
let rec v_memReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__536, dtb__537) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__536) then true else ((v_memReg mc0) dtb__537))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1157 "Vuna/Target/Native/Regs.vuna"
let v_countReadsOf = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i))) instrs)))

# 1160 "Vuna/Target/Native/Regs.vuna"
let v_guardTestInstr = (fun (g : t_ThrGuard) -> (g).f_ThrGuard_tgTest)

# 1163 "Vuna/Target/Native/Regs.vuna"
let v_guardTargetLabel = (fun (g : t_ThrGuard) -> (g).f_ThrGuard_tgTarget)

# 1169 "Vuna/Target/Native/Regs.vuna"
let v_guardReads = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (guards : t_ThrGuard Core.t_List) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (g : t_ThrGuard) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (v_guardTestInstr g)) then ((v_isDispLabel disps) (v_guardTargetLabel g)) else false))) guards)))

# 1180 "Vuna/Target/Native/Regs.vuna"
let v_dispReg = (fun (d : t_ThrDisp) -> (d).f_ThrDisp_tdReg)

# 1183 "Vuna/Target/Native/Regs.vuna"
let v_dispRegOf = (fun (p : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2) -> (v_dispReg (B_dData_dTuple_dOps.v_secondOf p)))

# 1166 "Vuna/Target/Native/Regs.vuna"
let v_dispsOn = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (p : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg (v_dispRegOf p)) r))) disps)))

# 1174 "Vuna/Target/Native/Regs.vuna"
let v_safeStateWrites = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let allowed = ((2 * ((v_dispsOn r) disps)) + (((v_guardReads r) guards) disps)) in (if (allowed > 0) then (((v_countReadsOf r) instrs) = allowed) else false)))

# 1190 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_uniqRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__538, dtb__539) -> (if ((v_memReg dtb__538) dtb__539) then (v_uniqRegs dtb__539) else (Core.C_List__x58__x58_ (dtb__538, (v_uniqRegs dtb__539))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1186 "Vuna/Target/Native/Regs.vuna"
let v_deadStateRegs = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_uniqRegs ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((((v_safeStateWrites r) disps) guards) instrs))) ((B_dData_dList.v_map v_dispRegOf) disps))))

# 1194 "Vuna/Target/Native/Regs.vuna"
let rec v_nthOpt = (fun (n : int) (xs : string Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__540, dtb__541) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__540)) else ((v_nthOpt (n - 1)) dtb__541))
  | _ -> failwith "DT: impossible branch"
)))

# 1215 "Vuna/Target/Native/Regs.vuna"
let rec v_lookupArms = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__542, dtb__543) -> (match dtb__542 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__544; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__545 } -> (if (mc0 = dtb__544) then (B_dData_dMaybe.C_Maybe_Just (dtb__545)) else ((v_lookupArms mc0) dtb__543))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1203 "Vuna/Target/Native/Regs.vuna"
let v_targetOfConst = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (k : int) -> (if (if (k < 0) then true else (k > (d).f_ThrDisp_tdHi)) then (d).f_ThrDisp_tdFall else (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__546) -> (match ((v_nthOpt k) dtb__546) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__547) -> dtb__547
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)))

# 1258 "Vuna/Target/Native/Regs.vuna"
let v_isQuadOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__548) -> (dtb__548 = mc0)
  | _ -> false
))

# 1255 "Vuna/Target/Native/Regs.vuna"
let v_quadRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_isQuadOf lbl) i))) instrs)))

# 1289 "Vuna/Target/Native/Regs.vuna"
let rec v_lastInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__549, dtb__550) -> (match dtb__550 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__549))
  | _ -> (v_lastInstr dtb__550)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1278 "Vuna/Target/Native/Regs.vuna"
let v_fastGuardOnTest = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (guard).f_ThrGuard_tgTest with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__551, dtb__552) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__551) dtb__552) then ((guard).f_ThrGuard_tgCc = "jg") else false) then (let nd_uscrut4 = (v_lastInstr pre) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__553) -> (match dtb__553 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__554, dtb__555, dtb__556) -> (if (dtb__554 = "sub") then (match dtb__556 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__557) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__555) dtb__551) then (dtb__557 >= 1) else false)
  | _ -> false
) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
))

# 1272 "Vuna/Target/Native/Regs.vuna"
let v_fastGuardEdge = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (arm : string) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) -> (if (if ((v_fastGuardOnTest guard) pre) then ((v_memStr arm) safeArms) else false) then ((v_memStr (guard).f_ThrGuard_tgTarget) safeDisps) else false))

# 1296 "Vuna/Target/Native/Regs.vuna"
let v_nextBlockLabel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__558, dtb__559) -> (let nd_uscrut4 = dtb__558 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__560, dtb__561) -> (match dtb__560 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__562) -> (B_dData_dMaybe.C_Maybe_Just (dtb__562))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 1312 "Vuna/Target/Native/Regs.vuna"
let rec v_foldConstCopies = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__563, dtb__564) -> (let nd_uscrut4 = dtb__563 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__565, dtb__566) -> (match dtb__565 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__567) -> (match dtb__567 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__566 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__568) -> (let nd_uscrut9 = dtb__564 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__569, dtb__570) -> (match dtb__569 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__571, dtb__572) -> (match dtb__571 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__573) -> (match dtb__572 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__574) -> (match dtb__574 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__573) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__570) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__573)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__568)))), (v_foldConstCopies dtb__570))) else (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564))))
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__563, (v_foldConstCopies dtb__564)))
))
  | _ -> failwith "DT: impossible branch"
))

# 1361 "Vuna/Target/Native/Regs.vuna"
let rec v_matchSel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__575, dtb__576) -> (match dtb__575 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__577, dtb__578) -> (match dtb__577 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__579) -> (match dtb__579 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__576 with
  | Core.C_List__x58__x58_ (dtb__580, dtb__581) -> (match dtb__580 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__582, dtb__583) -> (match dtb__581 with
  | Core.C_List__x58__x58_ (dtb__584, dtb__585) -> (match dtb__584 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__586, dtb__587) -> (match dtb__586 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__588) -> (match dtb__588 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__585 with
  | Core.C_List__x58__x58_ (dtb__589, dtb__590) -> (match dtb__589 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__591) -> (match dtb__590 with
  | Core.C_List__x58__x58_ (dtb__592, dtb__593) -> (match dtb__592 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__594, dtb__595) -> (match dtb__594 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__596) -> (match dtb__595 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__597) -> (match dtb__597 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (dtb__583 = dtb__591) then (B_dData_dMaybe.C_Maybe_Just ({ f_SelMatch_smMiddle = Core.C_List_Nil; f_SelMatch_smBound = dtb__578; f_SelMatch_smCc = dtb__582; f_SelMatch_smLabel = dtb__583; f_SelMatch_smSlow = dtb__587; f_SelMatch_smDst = dtb__596; f_SelMatch_smAfter = dtb__593 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (let nd_uscrut29 = dtb__575 in (match nd_uscrut29 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__598, dtb__599, dtb__600) -> (match dtb__599 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__600) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__601) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__601 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__601).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut28 = dtb__575 in (match nd_uscrut28 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__602, dtb__603, dtb__604) -> (match dtb__603 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__604) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__605) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__605 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__605).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut27 = dtb__575 in (match nd_uscrut27 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__606, dtb__607, dtb__608) -> (match dtb__607 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__608) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__609) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__609 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__609).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut25 = dtb__575 in (match nd_uscrut25 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__610, dtb__611, dtb__612) -> (match dtb__611 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__612) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__613 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__613).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut22 = dtb__575 in (match nd_uscrut22 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__614, dtb__615, dtb__616) -> (match dtb__615 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__616) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__617) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__617 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__617).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut21 = dtb__575 in (match nd_uscrut21 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__618, dtb__619, dtb__620) -> (match dtb__619 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__620) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__621) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__621 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__621).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__575 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__622, dtb__623, dtb__624) -> (match dtb__623 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__624) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__625) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__625 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__625).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__575 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__626, dtb__627, dtb__628) -> (match dtb__627 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__628) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__629) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__629 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__629).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut17 = dtb__575 in (match nd_uscrut17 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__630, dtb__631, dtb__632) -> (match dtb__631 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__632) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__633) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__633 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__633).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut15 = dtb__575 in (match nd_uscrut15 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__634, dtb__635, dtb__636) -> (match dtb__635 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__636) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__637) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__637 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__637).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut12 = dtb__575 in (match nd_uscrut12 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__638, dtb__639, dtb__640) -> (match dtb__639 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__640) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__641) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__641 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__641).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut10 = dtb__575 in (match nd_uscrut10 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__642, dtb__643, dtb__644) -> (match dtb__643 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__644) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__645) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__645 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__645).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__575 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__646, dtb__647, dtb__648) -> (match dtb__647 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__648) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__649) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__649 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__649).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__575 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__650, dtb__651, dtb__652) -> (match dtb__651 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__652) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__653) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__653 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__653).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut6 = dtb__575 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__654, dtb__655, dtb__656) -> (match dtb__655 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__656) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__657) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__657 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__657).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut4 = dtb__575 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__658, dtb__659, dtb__660) -> (match dtb__659 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__660) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__576) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__661 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__575, (dtb__661).f_SelMatch_smMiddle)) }))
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

# 1379 "Vuna/Target/Native/Regs.vuna"
let v_refOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__662, dtb__663) -> (if (dtb__663 = mc0) then 1 else 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__664) -> (if (dtb__664 = mc0) then 1 else 0)
  | _ -> 0
))

# 1376 "Vuna/Target/Native/Regs.vuna"
let v_labelRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (acc + ((v_refOf lbl) i)))) 0) instrs))

# 1262 "Vuna/Target/Native/Regs.vuna"
let v_safeArmLabels = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (fun (l : string) -> (if (((v_labelRefCount l) instrs) = 0) then (((v_quadRefCount l) instrs) = 1) else false))) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) tables)))

# 1410 "Vuna/Target/Native/Regs.vuna"
let v_foldSelectLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__665) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (mc0, dtb__665))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1414 "Vuna/Target/Native/Regs.vuna"
let v_selectOk = (fun (whole : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (if (if (if (if (if (if (if (if (v_isChainDstReg (m).f_SelMatch_smDst) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg a) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) else false) then (Core.v_not ((v_touchesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smMiddle)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smBound)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smSlow)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smSlow)) else false) then (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__666) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__667, dtb__668) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__669) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__670, dtb__671, dtb__672) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__673, dtb__674, dtb__675) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__676) -> false
  | _ -> failwith "DT: impossible branch"
) else false) then (((v_labelRefCount (m).f_SelMatch_smLabel) whole) = 1) else false) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smAfter) else false))

# 1438 "Vuna/Target/Native/Regs.vuna"
let v_selectEmit = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg a) (m).f_SelMatch_smDst) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (a)))), Core.C_List_Nil))) in (let middle = ((B_dData_dList.v_map (v_retargetRax (m).f_SelMatch_smDst)) (m).f_SelMatch_smMiddle) in (let cmp = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smBound)), Core.C_List_Nil)) in (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__677) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__678, dtb__679) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__680) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__681, dtb__682, dtb__683) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__684, dtb__685, dtb__686) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__687) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1396 "Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectOnce = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__688, dtb__689) -> (let nd_uscrut5 = dtb__688 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__690, dtb__691) -> (match dtb__690 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__692) -> (match dtb__692 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__691 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__693) -> (match (v_matchSel dtb__689) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (if (((v_selectOk mc0) dtb__693) dtb__694) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((v_selectEmit dtb__693) dtb__694)) (dtb__694).f_SelMatch_smAfter))) else ((v_foldSelectLift dtb__688) ((v_foldSelectOnce mc0) dtb__689)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSelectLift dtb__688) ((v_foldSelectOnce mc0) dtb__689))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldSelectLift dtb__688) ((v_foldSelectOnce mc0) dtb__689))
)
  | _ -> ((v_foldSelectLift dtb__688) ((v_foldSelectOnce mc0) dtb__689))
)
  | _ -> ((v_foldSelectLift dtb__688) ((v_foldSelectOnce mc0) dtb__689))
)
  | _ -> ((v_foldSelectLift dtb__688) ((v_foldSelectOnce mc0) dtb__689))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1387 "Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectFuel = (fun (fuel : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((v_foldSelectOnce instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__695) -> ((v_foldSelectFuel (fuel - 1)) dtb__695)
  | _ -> failwith "DT: impossible branch"
)))

# 1384 "Vuna/Target/Native/Regs.vuna"
let v_foldSelectPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_foldSelectFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 1471 "Vuna/Target/Native/Regs.vuna"
let v_guardThreshold = (fun (g : t_ThrGuard) -> (if ((g).f_ThrGuard_tgCc = "jg") then (let nd_uscrut1 = (g).f_ThrGuard_tgTest in (match nd_uscrut1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__696, dtb__697) -> (match dtb__696 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__698) -> (match dtb__697 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__699) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__698; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__699 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__700, dtb__701) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__700) dtb__701) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__700; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))

# 1529 "Vuna/Target/Native/Regs.vuna"
let v_rotatedEdge = (fun (g0 : t_ThrGuard) (g1 : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_invertJcc (g0).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__702) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) (Core.C_List__x58__x58_ ((g1).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((g1).f_ThrGuard_tgCc, (g1).f_ThrGuard_tgTarget)), (Core.C_List__x58__x58_ ((g0).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__702, (v_fallLabelOf g0))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((v_fallLabelOf g1))), Core.C_List_Nil)))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1510 "Vuna/Target/Native/Regs.vuna"
let v_rotatedBlock = (fun (g0 : t_ThrGuard) (guards : t_ThrGuard Core.t_List) (_u : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (_u : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match (v_guardThreshold g0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__703) -> (let r0 = (B_dData_dTuple_dOps.v_firstOf dtb__703) in (let k0 = (B_dData_dTuple_dOps.v_secondOf dtb__703) in (match ((v_lookupGuard (g0).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__704) -> (match (v_guardThreshold dtb__704) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (let r1 = (B_dData_dTuple_dOps.v_firstOf dtb__705) in (let k1 = (B_dData_dTuple_dOps.v_secondOf dtb__705) in (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r0) r1) then (k0 < k1) else false) then (((v_rotatedEdge g0) dtb__704) pre) else B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1556 "Vuna/Target/Native/Regs.vuna"
let v_jccHoldsSigned = (fun (mc0 : string) (mc1 : int) (mc2 : int) -> (if (mc0 = "jg") then (B_dData_dMaybe.C_Maybe_Just ((mc1 > mc2))) else (if (mc0 = "jge") then (B_dData_dMaybe.C_Maybe_Just ((mc1 >= mc2))) else (if (mc0 = "jl") then (B_dData_dMaybe.C_Maybe_Just ((mc1 < mc2))) else (if (mc0 = "jle") then (B_dData_dMaybe.C_Maybe_Just ((mc1 <= mc2))) else (if (mc0 = "je") then (B_dData_dMaybe.C_Maybe_Just ((mc1 = mc2))) else (if (mc0 = "jz") then (B_dData_dMaybe.C_Maybe_Just ((mc1 = mc2))) else (if (mc0 = "jne") then (B_dData_dMaybe.C_Maybe_Just ((Core.v_not (mc1 = mc2)))) else (if (mc0 = "jnz") then (B_dData_dMaybe.C_Maybe_Just ((Core.v_not (mc1 = mc2)))) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 1538 "Vuna/Target/Native/Regs.vuna"
let v_guardOutcome = (fun (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (let nd_uscrut2 = (g).f_ThrGuard_tgTest in (match nd_uscrut2 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__706, dtb__707) -> (match dtb__706 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__708) -> (match dtb__707 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__709) -> (match ((v_constAt dtb__708) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__710) dtb__709)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__711, dtb__712) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__711) dtb__712) then (match ((v_constAt dtb__711) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__713) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__713) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1570 "Vuna/Target/Native/Regs.vuna"
let rec v_resolveGuardEdge = (fun (guards : t_ThrGuard Core.t_List) (fuel : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_guardOutcome pre) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__714) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((if dtb__714 then (g).f_ThrGuard_tgTarget else (v_fallLabelOf g)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = true }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_invertJcc (g).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__715) -> (match ((v_lookupGuard (g).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__716) -> (match ((((v_resolveGuardEdge guards) (fuel - 1)) pre) dtb__716) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__717) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__715, (v_fallLabelOf g))), (B_dData_dTuple_dOps.v_firstOf dtb__717))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__717) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__715, (v_fallLabelOf g))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((g).f_ThrGuard_tgTarget)), Core.C_List_Nil)))))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1598 "Vuna/Target/Native/Regs.vuna"
let rec v_dropLastJmp = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__718, dtb__719) -> (match dtb__719 with
  | Core.C_List_Nil -> (match dtb__718 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__720) -> (if (dtb__720 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastJmp mc0) dtb__719) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__718, dtb__721))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
))

# 1589 "Vuna/Target/Native/Regs.vuna"
let v_trimFallthrough = (fun (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_nextBlockLabel rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__722) -> (match ((v_dropLastJmp dtb__722) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__723) -> dtb__723
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
))

# 1491 "Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlock = (fun (guards : t_ThrGuard Core.t_List) (i : int) (b : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut4 = (v_splitTerm b) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | B_dData_dMaybe.C_Maybe_Just (dtb__724) -> (match dtb__724 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__725; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__726; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__727 } -> (match dtb__726 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__728) -> (match ((v_lookupGuard dtb__728) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__729) -> (match (((((v_rotatedBlock dtb__729) guards) i) dtb__725) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__730) -> dtb__730
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_resolveGuardEdge guards) 8) dtb__725) dtb__729) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__731) -> (if (B_dData_dTuple_dOps.v_secondOf dtb__731) then ((v_trimFallthrough rest) ((B_dData_dList.v_append dtb__725) (B_dData_dTuple_dOps.v_firstOf dtb__731))) else b)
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

# 1486 "Vuna/Target/Native/Regs.vuna"
let rec v_rotateGuardBlocksGo = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : int) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__732, dtb__733) -> ((B_dData_dList.v_append ((((v_rotateGuardBlock mc0) mc1) dtb__732) dtb__733)) (((v_rotateGuardBlocksGo mc0) (mc1 + 1)) dtb__733))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1483 "Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlocks = (fun (guards : t_ThrGuard Core.t_List) (blocks : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (((v_rotateGuardBlocksGo guards) 0) blocks))

# 1638 "Vuna/Target/Native/Regs.vuna"
let v_selfBodySub = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__734, dtb__735) -> (match dtb__734 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__736) -> (if (v_straightBetween dtb__735) then (let nd_uscrut5 = (v_lastInstr dtb__735) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__737) -> (match dtb__737 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__738, dtb__739, dtb__740) -> (if (dtb__738 = "sub") then (match dtb__740 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__741) -> (if (dtb__741 >= 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__739; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__741 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (dtb__738 = "add") then (match dtb__740 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__742) -> (if (dtb__742 <= (0 - 1)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__739; B_dData_dTuple.f_Tuple2_t2_u1 = (0 - dtb__742) })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1650 "Vuna/Target/Native/Regs.vuna"
let v_selfGuard = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__743, dtb__744) -> (match dtb__743 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__745) -> (match dtb__744 with
  | Core.C_List__x58__x58_ (dtb__746, dtb__747) -> (match dtb__746 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__748, dtb__749) -> (match dtb__747 with
  | Core.C_List__x58__x58_ (dtb__750, dtb__751) -> (match dtb__750 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__752, dtb__753) -> (match dtb__751 with
  | Core.C_List_Nil -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__748) dtb__749) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__748; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__752; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__753 })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1620 "Vuna/Target/Native/Regs.vuna"
let rec v_rotateSelfBlocks = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__754, dtb__755) -> (match dtb__755 with
  | Core.C_List__x58__x58_ (dtb__756, dtb__757) -> (match (v_selfBodySub dtb__754) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__758) -> (let nd_uscrut9 = (v_selfGuard dtb__756) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__754) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__756, dtb__757))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__759) -> (match dtb__759 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__760; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__761; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__762 } -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg (B_dData_dTuple_dOps.v_firstOf dtb__758)) dtb__760) then ((B_dData_dTuple_dOps.v_secondOf dtb__758) >= 1) else false) then (dtb__761 = "jg") else false) then ((B_dData_dList.v_append dtb__754) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", dtb__762)), Core.C_List_Nil))) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__756, dtb__757))))) else ((B_dData_dList.v_append dtb__754) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__756, dtb__757)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__754) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__756, dtb__757))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> dtb__754
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1617 "Vuna/Target/Native/Regs.vuna"
let v_rotateSelfLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_rotateSelfBlocks (v_splitBlocks instrs)))

# 1676 "Vuna/Target/Native/Regs.vuna"
let v_flagCandidateRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rbx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R12, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R13, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R14, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R15, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))))))))))))))))))))))))

# 1682 "Vuna/Target/Native/Regs.vuna"
let v_isCallLike = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__763) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__764) -> true
  | _ -> false
))

# 1679 "Vuna/Target/Native/Regs.vuna"
let v_hasCallLike = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_isCallLike i)))) false) instrs))

# 1707 "Vuna/Target/Native/Regs.vuna"
let v_guardTestAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__765, dtb__766) -> (match dtb__765 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__767) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__767) mc0)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__768, dtb__769) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__768) mc0) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__769) mc0) else false)
  | _ -> false
))

# 1718 "Vuna/Target/Native/Regs.vuna"
let v_refsLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__770, dtb__771) -> (dtb__771 = mc0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__772) -> (dtb__772 = mc0)
  | _ -> false
))

# 1723 "Vuna/Target/Native/Regs.vuna"
let rec v_allBefore = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__773, dtb__774) -> (match dtb__773 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__775; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__776 } -> (if (dtb__775 < mc0) then ((v_allBefore mc0) dtb__774) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1727 "Vuna/Target/Native/Regs.vuna"
let rec v_nthInstr = (fun (n : int) (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__777, dtb__778) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__777)) else ((v_nthInstr (n - 1)) dtb__778))
  | _ -> failwith "DT: impossible branch"
)))

# 1712 "Vuna/Target/Native/Regs.vuna"
let v_labelBefore = (fun (idx : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (idx - 1)) instrs) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__779) -> (match dtb__779 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__780) -> (B_dData_dMaybe.C_Maybe_Just (dtb__780))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1688 "Vuna/Target/Native/Regs.vuna"
let v_flagRegDead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let reads = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (let nd_uscrut3 = reads in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__781, dtb__782) -> (match dtb__782 with
  | Core.C_List_Nil -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__781) in (if ((v_guardTestAt r) (B_dData_dTuple_dOps.v_secondOf dtb__781)) then (match ((v_labelBefore idx) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__783) -> (let refs = ((B_dData_dList.v_filter (fun (q : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((v_refsLabel dtb__783) (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))))) (v_indexInstrs instrs)) in ((v_allBefore (idx - 1)) refs))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))
  | _ -> false
)
  | _ -> false
))))

# 1750 "Vuna/Target/Native/Regs.vuna"
let v_droppableWrite = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__784, dtb__785) -> (match dtb__784 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__786) -> (match dtb__785 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__787) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__786) mc0)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__788) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__786) mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 1736 "Vuna/Target/Native/Regs.vuna"
let v_writesAfterRead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let idx = (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__789, dtb__790) -> (match dtb__790 with
  | Core.C_List_Nil -> (B_dData_dTuple_dOps.v_firstOf dtb__789)
  | _ -> (0 - 1)
)
  | _ -> (0 - 1)
)) in (if (idx < 0) then Core.C_List_Nil else ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) > idx) then ((v_droppableWrite r) (B_dData_dTuple_dOps.v_secondOf p)) else false))) (v_indexInstrs instrs))))))

# 1662 "Vuna/Target/Native/Regs.vuna"
let v_dropDeadFlagWrites = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasCallLike instrs) then instrs else (let dead = ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_flagRegDead instrs) r))) v_flagCandidateRegs) in (if ((B_dData_dList.v_length dead) = 0) then instrs else (let drop = ((B_dData_dList.v_concatMap (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_writesAfterRead instrs) r))) dead) in ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) drop)))) (v_indexInstrs instrs))))))))

# 1770 "Vuna/Target/Native/Regs.vuna"
let rec v_targetGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__791, dtb__792) -> (match dtb__791 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__793) -> (((v_targetGo (Core.C_List__x58__x58_ (dtb__793, mc0))) mc1) dtb__792)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__794, dtb__795) -> (if (if ((v_memStr dtb__795) mc0) then (Core.v_not ((v_memStr dtb__795) mc1)) else false) then (((v_targetGo mc0) (Core.C_List__x58__x58_ (dtb__795, mc1))) dtb__792) else (((v_targetGo mc0) mc1) dtb__792))
  | _ -> (((v_targetGo mc0) mc1) dtb__792)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1767 "Vuna/Target/Native/Regs.vuna"
let v_backwardJccTargets = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_targetGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1799 "Vuna/Target/Native/Regs.vuna"
let rec v_blockLength = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__796, dtb__797) -> (match dtb__796 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__798) -> 0
  | _ -> (1 + (v_blockLength dtb__797))
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1785 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_alignGo = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__799, dtb__800) -> (match dtb__799 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__801) -> (Core.C_List__x58__x58_ (dtb__799, (((v_alignGo true) mc1) dtb__800)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__802) -> (if (if (if (if ((v_memStr dtb__802) mc1) then (Core.v_not mc0) else false) then ((v_blockLength dtb__800) <= 16) else false) then ((v_blockLength dtb__800) > 0) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), (Core.C_List__x58__x58_ (dtb__799, (((v_alignGo true) mc1) dtb__800))))) else (Core.C_List__x58__x58_ (dtb__799, (((v_alignGo false) mc1) dtb__800))))
  | _ -> (Core.C_List__x58__x58_ (dtb__799, (((v_alignGo false) mc1) dtb__800)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1761 "Vuna/Target/Native/Regs.vuna"
let v_alignSmallLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let targets = (v_backwardJccTargets instrs) in (((v_alignGo false) targets) instrs)))

# 1834 "Vuna/Target/Native/Regs.vuna"
let v_zeroOneArms = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__803) -> (let nd_uscrut4 = dtb__803 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__804, dtb__805) -> (match dtb__805 with
  | Core.C_List__x58__x58_ (dtb__806, dtb__807) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__804; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__806 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1855 "Vuna/Target/Native/Regs.vuna"
let v_producer01 = (fun (i : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (i - 1)) pre) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__808) -> (match dtb__808 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__809, dtb__810, dtb__811) -> (if (dtb__809 = "xor") then (match dtb__810 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__811 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__812) -> (if (dtb__812 = 1) then (let nd_uscrut9 = ((v_nthInstr (i - 2)) pre) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__813) -> (match dtb__813 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__814, dtb__815) -> (match dtb__815 with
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

# 1844 "Vuna/Target/Native/Regs.vuna"
let v_zeroOneWrite = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__816) -> (let i = (B_dData_dTuple_dOps.v_firstOf dtb__816) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__816) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__817, dtb__818) -> (match dtb__817 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__819) -> (match dtb__818 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__820) -> (match dtb__820 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__819) r) then ((v_producer01 i) pre) else false)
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

# 1813 "Vuna/Target/Native/Regs.vuna"
let v_zeroOneEdge = (fun (d : t_ThrDisp) (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (if (Core.v_not ((v_zeroOneWrite (d).f_ThrDisp_tdReg) pre)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((d).f_ThrDisp_tdHi < 1) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_zeroOneArms d) tables) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__821) -> (match (v_invertJcc (guard).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__822) -> (let arm0 = (B_dData_dTuple_dOps.v_firstOf dtb__821) in (let arm1 = (B_dData_dTuple_dOps.v_secondOf dtb__821) in (let fall = (v_fallLabelOf guard) in (let tests = (if ((v_fastGuardOnTest guard) pre) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((guard).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (arm0))) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest ((d).f_ThrDisp_tdReg, (d).f_ThrDisp_tdReg)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", arm0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil))))))) in (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__822, fall)), Core.C_List_Nil)))) tail)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1219 "Vuna/Target/Native/Regs.vuna"
let v_threadBlock = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) (deadRegs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (block : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut8 = (v_splitTerm block) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | B_dData_dMaybe.C_Maybe_Just (dtb__823) -> (match dtb__823 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__824; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__825; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__826 } -> (match dtb__825 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__827) -> (match ((v_lookupGuard dtb__827) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__828) -> (match ((v_lookupDisp (dtb__828).f_ThrGuard_tgTarget) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__829) -> (match ((v_constAt (dtb__829).f_ThrDisp_tdReg) dtb__824) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__830) -> (match (v_invertJcc (dtb__828).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__831) -> (let caseK = (((v_targetOfConst dtb__829) tables) dtb__830) in (let fall = (v_fallLabelOf dtb__828) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (caseK))) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (caseK)), Core.C_List_Nil))) in (let tests = (if (((((v_fastGuardEdge dtb__828) dtb__824) caseK) safeArms) safeDisps) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((dtb__828).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let pre2 = (if ((v_memReg (dtb__829).f_ThrDisp_tdReg) deadRegs) then ((v_dropConstWrite (dtb__829).f_ThrDisp_tdReg) dtb__824) else dtb__824) in ((B_dData_dList.v_append pre2) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__831, fall)), Core.C_List_Nil)))) tail)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_zeroOneEdge dtb__829) dtb__828) dtb__824) tables) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__832) -> dtb__832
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

# 1303 "Vuna/Target/Native/Regs.vuna"
let rec v_threadBlocks = (fun (mc0 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : t_ThrGuard Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc6 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc6 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__833, dtb__834) -> ((B_dData_dList.v_append ((((((((v_threadBlock mc0) mc1) mc2) mc3) mc4) mc5) dtb__833) dtb__834)) (((((((v_threadBlocks mc0) mc1) mc2) mc3) mc4) mc5) dtb__834))
  | _ -> failwith "DT: impossible branch"
))

# 1872 "Vuna/Target/Native/Regs.vuna"
let rec v_foldDivChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__835, dtb__836) -> (let nd_uscrut4 = dtb__835 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__837, dtb__838) -> (match dtb__837 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__839) -> (match dtb__839 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__838 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__840) -> (let nd_uscrut9 = dtb__836 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__841, dtb__842) -> (match dtb__841 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__843, dtb__844, dtb__845) -> (if (dtb__843 = "sub") then (match dtb__844 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__845 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__846) -> (match dtb__842 with
  | Core.C_List__x58__x58_ (dtb__847, dtb__848) -> (match dtb__847 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__849, dtb__850, dtb__851, dtb__852) -> (match dtb__848 with
  | Core.C_List__x58__x58_ (dtb__853, dtb__854) -> (match dtb__853 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__855, dtb__856, dtb__857) -> (if (dtb__855 = "shl") then (match dtb__856 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__857 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__858) -> (if (dtb__858 = 1) then (match dtb__854 with
  | Core.C_List__x58__x58_ (dtb__859, dtb__860) -> (match dtb__859 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__861, dtb__862, dtb__863) -> (if (dtb__861 = "cmovns") then (match dtb__863 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__864) -> (match dtb__860 with
  | Core.C_List__x58__x58_ (dtb__865, dtb__866) -> (match dtb__865 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__867, dtb__868, dtb__869) -> (if (dtb__867 = "sar") then (match dtb__869 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__870) -> (match dtb__866 with
  | Core.C_List__x58__x58_ (dtb__871, dtb__872) -> (match dtb__871 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__873, dtb__874) -> (match dtb__873 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__875) -> (match dtb__874 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__876) -> (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__850) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__864) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__849) dtb__862) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__862) dtb__868) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__868) dtb__876) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__875) dtb__840) else false) then (v_isScratchReg dtb__849) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__840) dtb__849)) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__846) dtb__849)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", dtb__840, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__846)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__849, dtb__840, dtb__851, dtb__852)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__840, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__840, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__849)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__840, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__870)))), (v_foldDivChains dtb__872))))))))))) else (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836))))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
) else (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836))))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
) else (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836))))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
) else (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836))))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
) else (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836))))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
) else (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836))))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__835, (v_foldDivChains dtb__836)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1913 "Vuna/Target/Native/Regs.vuna"
let v_setsFlagsOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")))

# 1923 "Vuna/Target/Native/Regs.vuna"
let v_operandReads = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__877, dtb__878) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__877)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__879) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__879)
  | _ -> false
))

# 1896 "Vuna/Target/Native/Regs.vuna"
let rec v_foldDivSignChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__880, dtb__881) -> (let nd_uscrut4 = dtb__880 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__882, dtb__883) -> (match dtb__882 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__884) -> (match dtb__884 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__883 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__885) -> (let nd_uscrut9 = dtb__881 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__886, dtb__887) -> (match dtb__886 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__888, dtb__889, dtb__890) -> (match dtb__889 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__887 with
  | Core.C_List__x58__x58_ (dtb__891, dtb__892) -> (match dtb__891 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__893, dtb__894, dtb__895) -> (match dtb__892 with
  | Core.C_List__x58__x58_ (dtb__896, dtb__897) -> (match dtb__896 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__898, dtb__899, dtb__900) -> (if (dtb__898 = "cmovns") then (match dtb__900 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__901) -> (match dtb__897 with
  | Core.C_List__x58__x58_ (dtb__902, dtb__903) -> (match dtb__902 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__904, dtb__905, dtb__906) -> (if (dtb__904 = "sar") then (match dtb__906 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__907) -> (match dtb__903 with
  | Core.C_List__x58__x58_ (dtb__908, dtb__909) -> (match dtb__908 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__910, dtb__911) -> (match dtb__910 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__912) -> (match dtb__911 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__913) -> (if (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__894) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__901) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__893) dtb__899) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__899) dtb__905) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__905) dtb__913) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__912) dtb__885) else false) then (v_isScratchReg dtb__893) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__885) dtb__893)) else false) then (v_setsFlagsOp dtb__888) else false) then (Core.v_not ((v_operandReads dtb__885) dtb__890)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__888, dtb__885, dtb__890)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__893, dtb__885, dtb__895)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__885, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__893)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__885, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__907)))), (v_foldDivSignChains dtb__909))))))))) else (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881))))
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
) else (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881))))
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
) else (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881))))
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__880, (v_foldDivSignChains dtb__881)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1957 "Vuna/Target/Native/Regs.vuna"
let v_zeroFlagOp = (fun (op : string) -> (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "inc")) then true else (op = "dec")))

# 1951 "Vuna/Target/Native/Regs.vuna"
let v_prevFlagsHere = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__914) -> (match dtb__914 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__915, dtb__916) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc1) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_zeroFlagOp dtb__915) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__917, dtb__918, dtb__919) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__918) mc1) then (v_zeroFlagOp dtb__917) else false)
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1968 "Vuna/Target/Native/Regs.vuna"
let v_signFlagCond = (fun (cond : string) -> (if (if (if (if (if (if (if (if (if (cond = "je") then true else (cond = "jz")) then true else (cond = "jne")) then true else (cond = "jnz")) then true else (cond = "jl")) then true else (cond = "jle")) then true else (cond = "jg")) then true else (cond = "jge")) then true else (cond = "js")) then true else (cond = "jns")))

# 1964 "Vuna/Target/Native/Regs.vuna"
let v_signFlagJump = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__920, dtb__921) -> (v_signFlagCond dtb__920)
  | _ -> false
))

# 1938 "Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_testGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__922, dtb__923) -> (match dtb__922 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__924, dtb__925) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__924) dtb__925) then ((v_prevFlagsHere mc0) dtb__924) else false) then (match dtb__923 with
  | Core.C_List__x58__x58_ (dtb__926, dtb__927) -> (if (v_signFlagJump dtb__926) then ((v_testGo mc0) dtb__923) else (Core.C_List__x58__x58_ (dtb__922, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__922))) dtb__923))))
  | Core.C_List_Nil -> ((v_testGo mc0) dtb__923)
  | _ -> failwith "DT: impossible branch"
) else (Core.C_List__x58__x58_ (dtb__922, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__922))) dtb__923))))
  | _ -> (Core.C_List__x58__x58_ (dtb__922, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__922))) dtb__923)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1935 "Vuna/Target/Native/Regs.vuna"
let v_dropRedundantTests = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_testGo B_dData_dMaybe.C_Maybe_Nothing) instrs))

# 1327 "Vuna/Target/Native/Regs.vuna"
let v_optimizeDispatch = (fun (raw : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let folded = (v_foldSelectPass (v_hoistLoopConsts (v_foldConstCopies raw))) in (let instrs = folded in (let disps = (v_collectDisps instrs) in (let guards = (v_collectGuards instrs) in (if ((B_dData_dList.v_length guards) = 0) then instrs else (let tables = (v_collectTables instrs) in (let safeArms = ((v_safeArmLabels instrs) tables) in (let safeDisps = ((B_dData_dList.v_filter (fun (l : string) -> (((v_labelRefCount l) instrs) = 1))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) disps)) in (let blocks = ((B_dData_dList.v_map (v_addFallLabelToBlock guards)) (v_splitBlocks instrs)) in (let deadRegs = (((v_deadStateRegs disps) guards) instrs) in (let threaded = (((((((v_threadBlocks disps) tables) guards) safeArms) safeDisps) deadRegs) blocks) in (v_alignSmallLoops (v_foldDivSignChains (v_foldDivChains (v_dropRedundantTests (v_dropDeadFlagWrites (v_rotateSelfLoops ((v_rotateGuardBlocks guards) (v_splitBlocks threaded))))))))))))))))))))

# 59 "Vuna/Target/Native/Regs.vuna"
let v_rpBody = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__928; f_RegPlan_rpSaved = dtb__929 } -> dtb__928
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Target/Native/Regs.vuna"
let v_rpSaved = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__930; f_RegPlan_rpSaved = dtb__931 } -> dtb__931
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vuna/Target/Native/Regs.vuna"
let v_ssReg = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__932; f_SpillSpan_ssStart = dtb__933; f_SpillSpan_ssEnd = dtb__934 } -> dtb__932
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Target/Native/Regs.vuna"
let v_ssStart = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__935; f_SpillSpan_ssStart = dtb__936; f_SpillSpan_ssEnd = dtb__937 } -> dtb__936
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Target/Native/Regs.vuna"
let v_ssEnd = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__938; f_SpillSpan_ssStart = dtb__939; f_SpillSpan_ssEnd = dtb__940 } -> dtb__940
  | _ -> failwith "DT: impossible branch"
))

# 962 "Vuna/Target/Native/Regs.vuna"
let v_tdReg = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__941; f_ThrDisp_tdHi = dtb__942; f_ThrDisp_tdFall = dtb__943; f_ThrDisp_tdTable = dtb__944 } -> dtb__941
  | _ -> failwith "DT: impossible branch"
))

# 963 "Vuna/Target/Native/Regs.vuna"
let v_tdHi = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__945; f_ThrDisp_tdHi = dtb__946; f_ThrDisp_tdFall = dtb__947; f_ThrDisp_tdTable = dtb__948 } -> dtb__946
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Target/Native/Regs.vuna"
let v_tdFall = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__949; f_ThrDisp_tdHi = dtb__950; f_ThrDisp_tdFall = dtb__951; f_ThrDisp_tdTable = dtb__952 } -> dtb__951
  | _ -> failwith "DT: impossible branch"
))

# 965 "Vuna/Target/Native/Regs.vuna"
let v_tdTable = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__953; f_ThrDisp_tdHi = dtb__954; f_ThrDisp_tdFall = dtb__955; f_ThrDisp_tdTable = dtb__956 } -> dtb__956
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vuna/Target/Native/Regs.vuna"
let v_tgLabel = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__957; f_ThrGuard_tgTest = dtb__958; f_ThrGuard_tgCc = dtb__959; f_ThrGuard_tgTarget = dtb__960 } -> dtb__957
  | _ -> failwith "DT: impossible branch"
))

# 969 "Vuna/Target/Native/Regs.vuna"
let v_tgTest = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__961; f_ThrGuard_tgTest = dtb__962; f_ThrGuard_tgCc = dtb__963; f_ThrGuard_tgTarget = dtb__964 } -> dtb__962
  | _ -> failwith "DT: impossible branch"
))

# 970 "Vuna/Target/Native/Regs.vuna"
let v_tgCc = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__965; f_ThrGuard_tgTest = dtb__966; f_ThrGuard_tgCc = dtb__967; f_ThrGuard_tgTarget = dtb__968 } -> dtb__967
  | _ -> failwith "DT: impossible branch"
))

# 971 "Vuna/Target/Native/Regs.vuna"
let v_tgTarget = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__969; f_ThrGuard_tgTest = dtb__970; f_ThrGuard_tgCc = dtb__971; f_ThrGuard_tgTarget = dtb__972 } -> dtb__972
  | _ -> failwith "DT: impossible branch"
))

# 1352 "Vuna/Target/Native/Regs.vuna"
let v_smMiddle = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__973; f_SelMatch_smBound = dtb__974; f_SelMatch_smCc = dtb__975; f_SelMatch_smLabel = dtb__976; f_SelMatch_smSlow = dtb__977; f_SelMatch_smDst = dtb__978; f_SelMatch_smAfter = dtb__979 } -> dtb__973
  | _ -> failwith "DT: impossible branch"
))

# 1353 "Vuna/Target/Native/Regs.vuna"
let v_smBound = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__980; f_SelMatch_smBound = dtb__981; f_SelMatch_smCc = dtb__982; f_SelMatch_smLabel = dtb__983; f_SelMatch_smSlow = dtb__984; f_SelMatch_smDst = dtb__985; f_SelMatch_smAfter = dtb__986 } -> dtb__981
  | _ -> failwith "DT: impossible branch"
))

# 1354 "Vuna/Target/Native/Regs.vuna"
let v_smCc = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__987; f_SelMatch_smBound = dtb__988; f_SelMatch_smCc = dtb__989; f_SelMatch_smLabel = dtb__990; f_SelMatch_smSlow = dtb__991; f_SelMatch_smDst = dtb__992; f_SelMatch_smAfter = dtb__993 } -> dtb__989
  | _ -> failwith "DT: impossible branch"
))

# 1355 "Vuna/Target/Native/Regs.vuna"
let v_smLabel = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__994; f_SelMatch_smBound = dtb__995; f_SelMatch_smCc = dtb__996; f_SelMatch_smLabel = dtb__997; f_SelMatch_smSlow = dtb__998; f_SelMatch_smDst = dtb__999; f_SelMatch_smAfter = dtb__1000 } -> dtb__997
  | _ -> failwith "DT: impossible branch"
))

# 1356 "Vuna/Target/Native/Regs.vuna"
let v_smSlow = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1001; f_SelMatch_smBound = dtb__1002; f_SelMatch_smCc = dtb__1003; f_SelMatch_smLabel = dtb__1004; f_SelMatch_smSlow = dtb__1005; f_SelMatch_smDst = dtb__1006; f_SelMatch_smAfter = dtb__1007 } -> dtb__1005
  | _ -> failwith "DT: impossible branch"
))

# 1357 "Vuna/Target/Native/Regs.vuna"
let v_smDst = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1008; f_SelMatch_smBound = dtb__1009; f_SelMatch_smCc = dtb__1010; f_SelMatch_smLabel = dtb__1011; f_SelMatch_smSlow = dtb__1012; f_SelMatch_smDst = dtb__1013; f_SelMatch_smAfter = dtb__1014 } -> dtb__1013
  | _ -> failwith "DT: impossible branch"
))

# 1358 "Vuna/Target/Native/Regs.vuna"
let v_smAfter = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1015; f_SelMatch_smBound = dtb__1016; f_SelMatch_smCc = dtb__1017; f_SelMatch_smLabel = dtb__1018; f_SelMatch_smSlow = dtb__1019; f_SelMatch_smDst = dtb__1020; f_SelMatch_smAfter = dtb__1021 } -> dtb__1021
  | _ -> failwith "DT: impossible branch"
))
