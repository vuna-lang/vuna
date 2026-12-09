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
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__311) -> (if (dtb__310 < 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__310) dtb__311) ((v_cacheDropSlot dtb__310) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__310)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__311)))), Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__310)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__311)))), Core.C_List_Nil)) })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__312) -> (match dtb__308 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__313, dtb__314) -> (match dtb__313 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (if (dtb__314 < 0) then (v_cacheableReg dtb__312) else false) then (match ((v_cacheLookup dtb__314) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__315) -> (if ((v_sameKey dtb__312) dtb__315) then { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__314) dtb__312) ((v_cacheKillReg dtb__312) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__312)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__315)))), Core.C_List_Nil)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__314) dtb__312) ((v_cacheKillReg dtb__312) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__312)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__314)))), Core.C_List_Nil)) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheKillReg dtb__312) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__312)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__314)))), Core.C_List_Nil)) })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
))

# 745 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheGo = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__316, dtb__317) -> (let p = ((v_cacheStep mc0) dtb__316) in ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) ((v_cacheGo (B_dData_dTuple_dOps.v_firstOf p)) dtb__317)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 755 "app/Vuna/Target/Native/Regs.vuna"
let v_instrTakesFrameAddr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__318, dtb__319, dtb__320, dtb__321) -> ((v_sameKey dtb__319) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__322, dtb__323, dtb__324) -> ((v_sameKey dtb__323) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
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
  | Core.C_List__x58__x58_ (dtb__325, dtb__326) -> (let nd_uscrut4 = dtb__325 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__327, dtb__328, dtb__329) -> (if (dtb__327 = "xor") then (match dtb__328 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__329 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__330) -> (match dtb__330 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then true else (if (v_blockBoundary dtb__325) then true else (v_setccRaxDead dtb__326))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then true else (if (v_blockBoundary dtb__325) then true else (v_setccRaxDead dtb__326))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then true else (if (v_blockBoundary dtb__325) then true else (v_setccRaxDead dtb__326))))
) else (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then true else (if (v_blockBoundary dtb__325) then true else (v_setccRaxDead dtb__326)))))
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__325) then true else (if (v_blockBoundary dtb__325) then true else (v_setccRaxDead dtb__326))))
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 770 "app/Vuna/Target/Native/Regs.vuna"
let rec v_retargetSetccPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__331, dtb__332) -> (let nd_uscrut4 = dtb__331 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__333, dtb__334, dtb__335) -> (if (dtb__333 = "xor") then (match dtb__334 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__335 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__336) -> (let nd_uscrut9 = dtb__332 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__337, dtb__338) -> (match dtb__337 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__339, dtb__340) -> (match dtb__338 with
  | Core.C_List__x58__x58_ (dtb__341, dtb__342) -> (match dtb__341 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__343, dtb__344) -> (match dtb__344 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__342 with
  | Core.C_List__x58__x58_ (dtb__345, dtb__346) -> (match dtb__345 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__347, dtb__348) -> (match dtb__347 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__349) -> (match dtb__348 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__350) -> (match dtb__350 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__336) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_isSetccTarget dtb__349) else false) then (Core.v_not ((v_operandUsesReg dtb__349) dtb__339)) else false) then (Core.v_not ((v_operandUsesReg dtb__349) dtb__340)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__339)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__340)) else false) then (v_setccRaxDead dtb__346) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", dtb__349, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__349)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__339, dtb__340)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__343, dtb__349)), (v_retargetSetccPass dtb__346))))))) else (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332))))
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
) else (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332))))
  | _ -> (Core.C_List__x58__x58_ (dtb__331, (v_retargetSetccPass dtb__332)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 848 "app/Vuna/Target/Native/Regs.vuna"
let rec v_firstLabelGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__351, dtb__352) -> (match dtb__351 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__353) -> (B_dData_dMaybe.C_Maybe_Just (mc0))
  | _ -> ((v_firstLabelGo (mc0 + 1)) dtb__352)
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
  | Core.C_List__x58__x58_ (dtb__354, dtb__355) -> ((if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__354) then 1 else 0) + ((v_countWrites mc0) dtb__355))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 883 "app/Vuna/Target/Native/Regs.vuna"
let rec v_firstReadGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc1) dtb__356) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_firstReadGo (mc0 + 1)) mc1) dtb__357))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 880 "app/Vuna/Target/Native/Regs.vuna"
let v_firstReadIndex = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_firstReadGo 0) r) instrs))

# 859 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistableAt = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__358, dtb__359) -> (match dtb__358 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__360) -> (match dtb__359 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__361) -> (if (if (if (v_isHoistReg dtb__360) then (v_needsImm64 dtb__361) else false) then (((v_countWrites dtb__360) mc2) = 1) else false) then (match ((v_firstReadIndex dtb__360) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__362) -> (dtb__362 > mc0)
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
  | Core.C_List__x58__x58_ (dtb__363, dtb__364) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__363 }, ((v_indexInstrsGo (mc0 + 1)) dtb__364)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 887 "app/Vuna/Target/Native/Regs.vuna"
let v_indexInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_indexInstrsGo 0) xs))

# 855 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistableConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (((v_hoistableAt (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) instrs))) (v_indexInstrs instrs)))

# 894 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memIndex = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__365, dtb__366) -> (if (mc0 = dtb__365) then true else ((v_memIndex mc0) dtb__366))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 898 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertAt = (fun (n : int) xs ys -> (if (n <= 0) then ((B_dData_dList.v_append xs) ys) else (match ys with
  | Core.C_List_Nil -> xs
  | Core.C_List__x58__x58_ (dtb__367, dtb__368) -> (Core.C_List__x58__x58_ (dtb__367, (((v_insertAt (n - 1)) xs) dtb__368)))
  | _ -> failwith "DT: impossible branch"
)))

# 920 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftOperandOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__369, dtb__370) -> (match dtb__369 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__370 > 0) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (dtb__370 + mc0))) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__370)))
  | _ -> mc1
)
  | _ -> mc1
))

# 912 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftInstrOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__371, dtb__372, dtb__373) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__371, dtb__372, ((v_shiftOperandOff mc0) dtb__373)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__374, dtb__375, dtb__376) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__374, dtb__375, ((v_shiftOperandOff mc0) dtb__376)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__377, dtb__378) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__377, ((v_shiftOperandOff mc0) dtb__378)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__379, dtb__380) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp (((v_shiftOperandOff mc0) dtb__379), ((v_shiftOperandOff mc0) dtb__380)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__381, dtb__382) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov (((v_shiftOperandOff mc0) dtb__381), ((v_shiftOperandOff mc0) dtb__382)))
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
  | Core.C_List__x58__x58_ (dtb__383, dtb__384) -> (if (mc0 = dtb__383) then true else ((v_memStr mc0) dtb__384))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 842 "app/Vuna/Target/Native/Regs.vuna"
let v_addBack = (fun (l : string) (seen : string Core.t_List) (acc : string Core.t_List) -> (if (if ((v_memStr l) seen) then (Core.v_not ((v_memStr l) acc)) else false) then (Core.C_List__x58__x58_ (l, acc)) else acc))

# 831 "app/Vuna/Target/Native/Regs.vuna"
let rec v_backTargetsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__385 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__387) -> (((v_backTargetsGo (Core.C_List__x58__x58_ (dtb__387, mc0))) mc1) dtb__386)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__388) -> (((v_backTargetsGo mc0) (((v_addBack dtb__388) mc0) mc1)) dtb__386)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__389, dtb__390) -> (((v_backTargetsGo mc0) (((v_addBack dtb__390) mc0) mc1)) dtb__386)
  | _ -> (((v_backTargetsGo mc0) mc1) dtb__386)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 828 "app/Vuna/Target/Native/Regs.vuna"
let v_backTargetsOf = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_backTargetsGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 808 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistLoopConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length (v_backTargetsOf instrs)) <> 1) then instrs else (match (v_firstLabelIndex instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (let hoisted = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) > dtb__391))) (v_hoistableConsts instrs)) in (if ((B_dData_dList.v_length hoisted) = 0) then instrs else (let consts = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hoisted) in (let dropped = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) hoisted) in (let kept = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) dropped)))) (v_indexInstrs instrs)) in (((v_insertAt dtb__391) consts) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) kept)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 932 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memIntList = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__392, dtb__393) -> (if (mc0 = dtb__392) then true else ((v_memIntList mc0) dtb__393))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 379 "app/Vuna/Target/Native/Regs.vuna"
let rec v_argBindGo = (fun (mc0 : int Core.t_List) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__394, dtb__395) -> (let nd_uscrut6 = dtb__394 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__396, dtb__397) -> (match dtb__396 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__398, dtb__399) -> (match dtb__398 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__397 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__400) -> (if (if ((v_memIntList dtb__399) mc0) then (v_isArgReg dtb__400) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__399; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__400 }, mc1))) dtb__395) else (((v_argBindGo mc0) mc1) dtb__395))
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__401) -> (match dtb__401 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__397 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__402) -> (let nd_uscrut11 = dtb__395 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__403, dtb__404) -> (match dtb__403 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__405, dtb__406) -> (match dtb__405 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__407, dtb__408) -> (match dtb__407 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__406 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__409) -> (match dtb__409 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (v_isArgReg dtb__402) then ((v_memIntList dtb__408) mc0) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__402 }, mc1))) dtb__404) else (((v_argBindGo mc0) mc1) dtb__395))
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
))
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__410) -> (B_dData_dList.v_reverse mc1)
  | _ -> (((v_argBindGo mc0) mc1) dtb__395)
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
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (if ((v_accessesSlot mc0) dtb__411) then (let nd_uscrut5 = dtb__411 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__413, dtb__414) -> (match dtb__413 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__415) -> (match dtb__414 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__416, dtb__417) -> (match dtb__416 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__417 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__415; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__412 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (let nd_uscrut5 = ((v_findSlotLoad mc0) dtb__412) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (match dtb__418 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__419; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__420; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__421 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ (dtb__411, dtb__419)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__420; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__421 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 549 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotOnce = (fun (mc0 : int) (mc1 : t_SpillSpan Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__422, dtb__423) -> (let nd_uscrut7 = dtb__422 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__424, dtb__425) -> (match dtb__424 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__426, dtb__427) -> (match dtb__426 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__425 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__428) -> (if (if (if (dtb__427 < 0) then (v_isPromotedReg dtb__428) else false) then (((v_slotAccessCount dtb__427) mc2) = 2) else false) then (let nd_uscrut13 = ((v_findSlotLoad dtb__427) dtb__423) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423))
  | B_dData_dMaybe.C_Maybe_Just (dtb__429) -> (match dtb__429 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__430; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__431; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__432 } -> (if (v_straightBetween dtb__430) then (let loadIdx = ((mc0 + 1) + (B_dData_dList.v_length dtb__430)) in (match ((((((v_pickSpillTmp dtb__428) dtb__431) dtb__430) mc1) mc0) loadIdx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__433)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__428)))), (((v_replaceSlotLoad dtb__427) dtb__433) dtb__423))); B_dData_dTuple.f_Tuple2_t2_u1 = { f_SpillSpan_ssReg = dtb__433; f_SpillSpan_ssStart = mc0; f_SpillSpan_ssEnd = loadIdx } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423))
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423)))
  | _ -> ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423))
)
  | _ -> ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423))
)
  | _ -> ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423))
)
  | _ -> ((v_foldSlotLift dtb__422) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__423))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 537 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotFuel = (fun (fuel : int) (live : t_SpillSpan Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((((v_foldSlotOnce 0) live) instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (((v_foldSlotFuel (fuel - 1)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__434), live))) (B_dData_dTuple_dOps.v_firstOf dtb__434))
  | _ -> failwith "DT: impossible branch"
)))

# 534 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSlotRoundTrips = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_foldSlotFuel ((B_dData_dList.v_length instrs) + 1)) Core.C_List_Nil) instrs))

# 936 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_filterInts = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__435, dtb__436) -> (if ((v_memIntList dtb__435) mc0) then ((v_filterInts mc0) dtb__436) else (Core.C_List__x58__x58_ (dtb__435, ((v_filterInts mc0) dtb__436))))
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
  | Core.C_List__x58__x58_ (dtb__437, dtb__438) -> (match dtb__437 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__439, dtb__440) -> (match dtb__439 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__441) -> (match dtb__440 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__442) -> (match dtb__438 with
  | Core.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__443 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__445, dtb__446) -> (if (dtb__445 = "ja") then (match dtb__444 with
  | Core.C_List__x58__x58_ (dtb__447, dtb__448) -> (match dtb__447 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__449, dtb__450) -> (match dtb__448 with
  | Core.C_List__x58__x58_ (dtb__451, dtb__452) -> (match dtb__451 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__453) -> (match dtb__453 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__454, dtb__455, dtb__456) -> (if (dtb__456 = 8) then (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__449) dtb__454) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__441) dtb__455) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_ThrDisp_tdReg = dtb__441; f_ThrDisp_tdHi = dtb__442; f_ThrDisp_tdFall = dtb__446; f_ThrDisp_tdTable = dtb__450 })) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Core.C_List__x58__x58_ (dtb__457, dtb__458) -> (match dtb__457 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__459) -> (match (v_dispAt dtb__458) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__459; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__460 }, (v_collectDisps dtb__458)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectDisps dtb__458)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectDisps dtb__458)
)
  | _ -> failwith "DT: impossible branch"
))

# 979 "app/Vuna/Target/Native/Regs.vuna"
let rec v_tableArms = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__461, dtb__462) -> (match dtb__461 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__463) -> (match (v_tableArms dtb__462) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__464) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__463, dtb__464))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__463, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__465) -> (v_tableArms dtb__462)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 987 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectTables = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__466, dtb__467) -> (match dtb__466 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__468) -> (match (v_tableArms dtb__467) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__469) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__468; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__469 }, (v_collectTables dtb__467)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectTables dtb__467)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectTables dtb__467)
)
  | _ -> failwith "DT: impossible branch"
))

# 1003 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupDisp = (fun (mc0 : string) (mc1 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__470, dtb__471) -> (match dtb__470 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__472; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__473 } -> (if (mc0 = dtb__472) then (B_dData_dMaybe.C_Maybe_Just (dtb__473)) else ((v_lookupDisp mc0) dtb__471))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 997 "app/Vuna/Target/Native/Regs.vuna"
let v_isDispLabel = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (l : string) -> (match ((v_lookupDisp l) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__474) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1007 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupGuard = (fun (mc0 : string) (mc1 : t_ThrGuard Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__475, dtb__476) -> (if (mc0 = (dtb__475).f_ThrGuard_tgLabel) then (B_dData_dMaybe.C_Maybe_Just (dtb__475)) else ((v_lookupGuard mc0) dtb__476))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1025 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTest = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__477, dtb__478) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__479, dtb__480) -> true
  | _ -> false
))

# 1014 "app/Vuna/Target/Native/Regs.vuna"
let rec v_collectGuards = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__481, dtb__482) -> (match dtb__481 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__483) -> (let nd_uscrut5 = dtb__482 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__484, dtb__485) -> (match dtb__485 with
  | Core.C_List__x58__x58_ (dtb__486, dtb__487) -> (match dtb__486 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__488, dtb__489) -> (if (v_guardTest dtb__484) then (Core.C_List__x58__x58_ ({ f_ThrGuard_tgLabel = dtb__483; f_ThrGuard_tgTest = dtb__484; f_ThrGuard_tgCc = dtb__488; f_ThrGuard_tgTarget = dtb__489 }, (v_collectGuards dtb__487))) else (v_collectGuards dtb__482))
  | _ -> (v_collectGuards dtb__482)
)
  | _ -> (v_collectGuards dtb__482)
)
  | _ -> (v_collectGuards dtb__482)
))
  | _ -> (v_collectGuards dtb__482)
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
  | Core.C_List__x58__x58_ (dtb__490, dtb__491) -> (match dtb__490 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__492, dtb__493) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__492, dtb__493)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (mc0)), dtb__491))))
  | _ -> (Core.C_List__x58__x58_ (dtb__490, ((v_insertFallLabel mc0) dtb__491)))
)
  | _ -> failwith "DT: impossible branch"
))

# 1057 "app/Vuna/Target/Native/Regs.vuna"
let v_addFallLabelToBlock = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__494, dtb__495) -> (match dtb__494 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__496) -> (match ((v_lookupGuard dtb__496) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__497) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__496)), ((v_insertFallLabel (dtb__496 ^ "x")) dtb__495)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__496)), dtb__495))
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
  | Core.C_List__x58__x58_ (dtb__498, dtb__499) -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__498, Core.C_List_Nil))) dtb__499)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0)))
  | Core.C_List__x58__x58_ (dtb__500, dtb__501) -> (match dtb__500 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__502) -> (((v_splitGo (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0))) (Core.C_List__x58__x58_ (dtb__500, Core.C_List_Nil))) dtb__501)
  | _ -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__500, mc1))) dtb__501)
)
  | _ -> failwith "DT: impossible branch"
)
))

# 1065 "app/Vuna/Target/Native/Regs.vuna"
let v_splitBlocks = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_splitGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1100 "app/Vuna/Target/Native/Regs.vuna"
let rec v_hasLabelInstrs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__503, dtb__504) -> (match dtb__503 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__505) -> true
  | _ -> (v_hasLabelInstrs dtb__504)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1097 "app/Vuna/Target/Native/Regs.vuna"
let v_termAt = (fun (acc : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasLabelInstrs rest) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u1 = i; B_dData_dTuple.f_Tuple3_t3_u2 = rest }))))

# 1081 "app/Vuna/Target/Native/Regs.vuna"
let rec v_splitTermGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__506, dtb__507) -> (match dtb__506 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__508) -> (((v_termAt mc0) dtb__506) dtb__507)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__509) -> (((v_termAt mc0) dtb__506) dtb__507)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (((v_termAt mc0) dtb__506) dtb__507)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__510) -> (((v_termAt mc0) dtb__506) dtb__507)
  | _ -> ((v_splitTermGo (Core.C_List__x58__x58_ (dtb__506, mc0))) dtb__507)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1078 "app/Vuna/Target/Native/Regs.vuna"
let v_splitTerm = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_splitTermGo Core.C_List_Nil) instrs))

# 1107 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lastWriteTo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__511, dtb__512) -> (match dtb__511 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__513; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__514 } -> (match ((v_lastWriteTo mc0) dtb__512) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__515) -> (B_dData_dMaybe.C_Maybe_Just (dtb__515))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__514) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__513; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__514 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1114 "app/Vuna/Target/Native/Regs.vuna"
let rec v_readsAfterIndex = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : int) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__516, dtb__517) -> (match dtb__516 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__518; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 } -> (if (if (dtb__518 > mc1) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__519) else false) then true else (((v_readsAfterIndex mc0) mc1) dtb__517))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1119 "app/Vuna/Target/Native/Regs.vuna"
let v_constAt = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__520) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__520) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__521, dtb__522) -> (match dtb__521 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__523) -> (match dtb__522 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__524) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__523) r) then (Core.v_not (((v_readsAfterIndex r) idx) (v_indexInstrs pre))) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__524)) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Core.C_List__x58__x58_ (dtb__525, dtb__526) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__525) then true else ((v_memReg mc0) dtb__526))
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
  | Core.C_List__x58__x58_ (dtb__527, dtb__528) -> (if ((v_memReg dtb__527) dtb__528) then (v_uniqRegs dtb__528) else (Core.C_List__x58__x58_ (dtb__527, (v_uniqRegs dtb__528))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1175 "app/Vuna/Target/Native/Regs.vuna"
let v_deadStateRegs = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_uniqRegs ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((((v_safeStateWrites r) disps) guards) instrs))) ((B_dData_dList.v_map v_dispRegOf) disps))))

# 1183 "app/Vuna/Target/Native/Regs.vuna"
let rec v_nthOpt = (fun (n : int) (xs : string Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__529, dtb__530) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__529)) else ((v_nthOpt (n - 1)) dtb__530))
  | _ -> failwith "DT: impossible branch"
)))

# 1204 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupArms = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__531, dtb__532) -> (match dtb__531 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__533; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__534 } -> (if (mc0 = dtb__533) then (B_dData_dMaybe.C_Maybe_Just (dtb__534)) else ((v_lookupArms mc0) dtb__532))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1192 "app/Vuna/Target/Native/Regs.vuna"
let v_targetOfConst = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (k : int) -> (if (if (k < 0) then true else (k > (d).f_ThrDisp_tdHi)) then (d).f_ThrDisp_tdFall else (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (match ((v_nthOpt k) dtb__535) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__536) -> dtb__536
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)))

# 1247 "app/Vuna/Target/Native/Regs.vuna"
let v_isQuadOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__537) -> (dtb__537 = mc0)
  | _ -> false
))

# 1244 "app/Vuna/Target/Native/Regs.vuna"
let v_quadRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_isQuadOf lbl) i))) instrs)))

# 1278 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lastInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__538, dtb__539) -> (match dtb__539 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__538))
  | _ -> (v_lastInstr dtb__539)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1267 "app/Vuna/Target/Native/Regs.vuna"
let v_fastGuardOnTest = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (guard).f_ThrGuard_tgTest with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__540, dtb__541) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__540) dtb__541) then ((guard).f_ThrGuard_tgCc = "jg") else false) then (let nd_uscrut4 = (v_lastInstr pre) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__542) -> (match dtb__542 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__543, dtb__544, dtb__545) -> (if (dtb__543 = "sub") then (match dtb__545 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__546) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__544) dtb__540) then (dtb__546 >= 1) else false)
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
  | Core.C_List__x58__x58_ (dtb__547, dtb__548) -> (let nd_uscrut4 = dtb__547 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__549, dtb__550) -> (match dtb__549 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__551) -> (B_dData_dMaybe.C_Maybe_Just (dtb__551))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 1301 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldConstCopies = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__552, dtb__553) -> (let nd_uscrut4 = dtb__552 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__554, dtb__555) -> (match dtb__554 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__556) -> (match dtb__556 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__555 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__557) -> (let nd_uscrut9 = dtb__553 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__558, dtb__559) -> (match dtb__558 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__560, dtb__561) -> (match dtb__560 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__562) -> (match dtb__561 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__563) -> (match dtb__563 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__562) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__559) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__562)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__557)))), (v_foldConstCopies dtb__559))) else (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553))))
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__552, (v_foldConstCopies dtb__553)))
))
  | _ -> failwith "DT: impossible branch"
))

# 1350 "app/Vuna/Target/Native/Regs.vuna"
let rec v_matchSel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__564, dtb__565) -> (match dtb__564 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__566, dtb__567) -> (match dtb__566 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__568) -> (match dtb__568 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__565 with
  | Core.C_List__x58__x58_ (dtb__569, dtb__570) -> (match dtb__569 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__571, dtb__572) -> (match dtb__570 with
  | Core.C_List__x58__x58_ (dtb__573, dtb__574) -> (match dtb__573 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__575, dtb__576) -> (match dtb__575 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__577) -> (match dtb__577 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__574 with
  | Core.C_List__x58__x58_ (dtb__578, dtb__579) -> (match dtb__578 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__580) -> (match dtb__579 with
  | Core.C_List__x58__x58_ (dtb__581, dtb__582) -> (match dtb__581 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__583, dtb__584) -> (match dtb__583 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__585) -> (match dtb__584 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__586) -> (match dtb__586 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (dtb__572 = dtb__580) then (B_dData_dMaybe.C_Maybe_Just ({ f_SelMatch_smMiddle = Core.C_List_Nil; f_SelMatch_smBound = dtb__567; f_SelMatch_smCc = dtb__571; f_SelMatch_smLabel = dtb__572; f_SelMatch_smSlow = dtb__576; f_SelMatch_smDst = dtb__585; f_SelMatch_smAfter = dtb__582 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (let nd_uscrut29 = dtb__564 in (match nd_uscrut29 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__587, dtb__588, dtb__589) -> (match dtb__588 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__589) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__590) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__590 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__590).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut28 = dtb__564 in (match nd_uscrut28 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__591, dtb__592, dtb__593) -> (match dtb__592 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__593) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__594) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__594 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__594).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut27 = dtb__564 in (match nd_uscrut27 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__595, dtb__596, dtb__597) -> (match dtb__596 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__597) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__598) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__598 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__598).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut25 = dtb__564 in (match nd_uscrut25 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__599, dtb__600, dtb__601) -> (match dtb__600 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__601) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__602) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__602 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__602).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut22 = dtb__564 in (match nd_uscrut22 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__603, dtb__604, dtb__605) -> (match dtb__604 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__605) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__606) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__606 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__606).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut21 = dtb__564 in (match nd_uscrut21 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__607, dtb__608, dtb__609) -> (match dtb__608 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__609) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__610) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__610 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__610).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__564 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__611, dtb__612, dtb__613) -> (match dtb__612 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__613) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__614 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__614).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__564 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__615, dtb__616, dtb__617) -> (match dtb__616 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__617) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__618 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__618).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut17 = dtb__564 in (match nd_uscrut17 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__619, dtb__620, dtb__621) -> (match dtb__620 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__621) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__622) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__622 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__622).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut15 = dtb__564 in (match nd_uscrut15 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__623, dtb__624, dtb__625) -> (match dtb__624 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__625) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__626) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__626 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__626).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut12 = dtb__564 in (match nd_uscrut12 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__627, dtb__628, dtb__629) -> (match dtb__628 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__629) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__630) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__630 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__630).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut10 = dtb__564 in (match nd_uscrut10 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__631, dtb__632, dtb__633) -> (match dtb__632 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__633) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__634) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__634 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__634).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__564 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__635, dtb__636, dtb__637) -> (match dtb__636 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__637) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__638) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__638 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__638).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__564 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__639, dtb__640, dtb__641) -> (match dtb__640 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__641) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__642) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__642 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__642).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut6 = dtb__564 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__643, dtb__644, dtb__645) -> (match dtb__644 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__645) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__646) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__646 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__646).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut4 = dtb__564 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__647, dtb__648, dtb__649) -> (match dtb__648 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__649) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__565) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__650) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__650 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__564, (dtb__650).f_SelMatch_smMiddle)) }))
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
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__651, dtb__652) -> (if (dtb__652 = mc0) then 1 else 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__653) -> (if (dtb__653 = mc0) then 1 else 0)
  | _ -> 0
))

# 1365 "app/Vuna/Target/Native/Regs.vuna"
let v_labelRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (acc + ((v_refOf lbl) i)))) 0) instrs))

# 1251 "app/Vuna/Target/Native/Regs.vuna"
let v_safeArmLabels = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (fun (l : string) -> (if (((v_labelRefCount l) instrs) = 0) then (((v_quadRefCount l) instrs) = 1) else false))) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) tables)))

# 1399 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSelectLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__654) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (mc0, dtb__654))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1403 "app/Vuna/Target/Native/Regs.vuna"
let v_selectOk = (fun (whole : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (if (if (if (if (if (if (if (if (v_isChainDstReg (m).f_SelMatch_smDst) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg a) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) else false) then (Core.v_not ((v_touchesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smMiddle)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smBound)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smSlow)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smSlow)) else false) then (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__655) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__656, dtb__657) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__658) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__659, dtb__660, dtb__661) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__662, dtb__663, dtb__664) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__665) -> false
  | _ -> failwith "DT: impossible branch"
) else false) then (((v_labelRefCount (m).f_SelMatch_smLabel) whole) = 1) else false) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smAfter) else false))

# 1427 "app/Vuna/Target/Native/Regs.vuna"
let v_selectEmit = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg a) (m).f_SelMatch_smDst) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (a)))), Core.C_List_Nil))) in (let middle = ((B_dData_dList.v_map (v_retargetRax (m).f_SelMatch_smDst)) (m).f_SelMatch_smMiddle) in (let cmp = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smBound)), Core.C_List_Nil)) in (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__666) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__667, dtb__668) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__669) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__670, dtb__671, dtb__672) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__673, dtb__674, dtb__675) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__676) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1385 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectOnce = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__677, dtb__678) -> (let nd_uscrut5 = dtb__677 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__679, dtb__680) -> (match dtb__679 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__681) -> (match dtb__681 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__680 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__682) -> (match (v_matchSel dtb__678) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__683) -> (if (((v_selectOk mc0) dtb__682) dtb__683) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((v_selectEmit dtb__682) dtb__683)) (dtb__683).f_SelMatch_smAfter))) else ((v_foldSelectLift dtb__677) ((v_foldSelectOnce mc0) dtb__678)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSelectLift dtb__677) ((v_foldSelectOnce mc0) dtb__678))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldSelectLift dtb__677) ((v_foldSelectOnce mc0) dtb__678))
)
  | _ -> ((v_foldSelectLift dtb__677) ((v_foldSelectOnce mc0) dtb__678))
)
  | _ -> ((v_foldSelectLift dtb__677) ((v_foldSelectOnce mc0) dtb__678))
)
  | _ -> ((v_foldSelectLift dtb__677) ((v_foldSelectOnce mc0) dtb__678))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1376 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectFuel = (fun (fuel : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((v_foldSelectOnce instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__684) -> ((v_foldSelectFuel (fuel - 1)) dtb__684)
  | _ -> failwith "DT: impossible branch"
)))

# 1373 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSelectPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_foldSelectFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 1460 "app/Vuna/Target/Native/Regs.vuna"
let v_guardThreshold = (fun (g : t_ThrGuard) -> (if ((g).f_ThrGuard_tgCc = "jg") then (let nd_uscrut1 = (g).f_ThrGuard_tgTest in (match nd_uscrut1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__685, dtb__686) -> (match dtb__685 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__687) -> (match dtb__686 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__688) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__687; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__688 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__689, dtb__690) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__689) dtb__690) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__689; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))

# 1518 "app/Vuna/Target/Native/Regs.vuna"
let v_rotatedEdge = (fun (g0 : t_ThrGuard) (g1 : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_invertJcc (g0).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__691) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) (Core.C_List__x58__x58_ ((g1).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((g1).f_ThrGuard_tgCc, (g1).f_ThrGuard_tgTarget)), (Core.C_List__x58__x58_ ((g0).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__691, (v_fallLabelOf g0))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((v_fallLabelOf g1))), Core.C_List_Nil)))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1499 "app/Vuna/Target/Native/Regs.vuna"
let v_rotatedBlock = (fun (g0 : t_ThrGuard) (guards : t_ThrGuard Core.t_List) (_u : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (_u : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match (v_guardThreshold g0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__692) -> (let r0 = (B_dData_dTuple_dOps.v_firstOf dtb__692) in (let k0 = (B_dData_dTuple_dOps.v_secondOf dtb__692) in (match ((v_lookupGuard (g0).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__693) -> (match (v_guardThreshold dtb__693) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (let r1 = (B_dData_dTuple_dOps.v_firstOf dtb__694) in (let k1 = (B_dData_dTuple_dOps.v_secondOf dtb__694) in (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r0) r1) then (k0 < k1) else false) then (((v_rotatedEdge g0) dtb__693) pre) else B_dData_dMaybe.C_Maybe_Nothing)))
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
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__695, dtb__696) -> (match dtb__695 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__697) -> (match dtb__696 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__698) -> (match ((v_constAt dtb__697) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__699) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__699) dtb__698)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__700, dtb__701) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__700) dtb__701) then (match ((v_constAt dtb__700) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__702) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__702) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1559 "app/Vuna/Target/Native/Regs.vuna"
let rec v_resolveGuardEdge = (fun (guards : t_ThrGuard Core.t_List) (fuel : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_guardOutcome pre) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__703) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((if dtb__703 then (g).f_ThrGuard_tgTarget else (v_fallLabelOf g)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = true }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_invertJcc (g).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__704) -> (match ((v_lookupGuard (g).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (match ((((v_resolveGuardEdge guards) (fuel - 1)) pre) dtb__705) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__706) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__704, (v_fallLabelOf g))), (B_dData_dTuple_dOps.v_firstOf dtb__706))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__706) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__704, (v_fallLabelOf g))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((g).f_ThrGuard_tgTarget)), Core.C_List_Nil)))))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1587 "app/Vuna/Target/Native/Regs.vuna"
let rec v_dropLastJmp = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__707, dtb__708) -> (match dtb__708 with
  | Core.C_List_Nil -> (match dtb__707 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__709) -> (if (dtb__709 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastJmp mc0) dtb__708) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__707, dtb__710))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
))

# 1578 "app/Vuna/Target/Native/Regs.vuna"
let v_trimFallthrough = (fun (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_nextBlockLabel rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__711) -> (match ((v_dropLastJmp dtb__711) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__712) -> dtb__712
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
))

# 1480 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlock = (fun (guards : t_ThrGuard Core.t_List) (i : int) (b : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut4 = (v_splitTerm b) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | B_dData_dMaybe.C_Maybe_Just (dtb__713) -> (match dtb__713 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__714; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__715; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__716 } -> (match dtb__715 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__717) -> (match ((v_lookupGuard dtb__717) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__718) -> (match (((((v_rotatedBlock dtb__718) guards) i) dtb__714) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__719) -> dtb__719
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_resolveGuardEdge guards) 8) dtb__714) dtb__718) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> (if (B_dData_dTuple_dOps.v_secondOf dtb__720) then ((v_trimFallthrough rest) ((B_dData_dList.v_append dtb__714) (B_dData_dTuple_dOps.v_firstOf dtb__720))) else b)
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
  | Core.C_List__x58__x58_ (dtb__721, dtb__722) -> ((B_dData_dList.v_append ((((v_rotateGuardBlock mc0) mc1) dtb__721) dtb__722)) (((v_rotateGuardBlocksGo mc0) (mc1 + 1)) dtb__722))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1472 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlocks = (fun (guards : t_ThrGuard Core.t_List) (blocks : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (((v_rotateGuardBlocksGo guards) 0) blocks))

# 1627 "app/Vuna/Target/Native/Regs.vuna"
let v_selfBodySub = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__723, dtb__724) -> (match dtb__723 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__725) -> (if (v_straightBetween dtb__724) then (let nd_uscrut5 = (v_lastInstr dtb__724) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__726) -> (match dtb__726 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__727, dtb__728, dtb__729) -> (if (dtb__727 = "sub") then (match dtb__729 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__730) -> (if (dtb__730 >= 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__728; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__730 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (dtb__727 = "add") then (match dtb__729 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__731) -> (if (dtb__731 <= (0 - 1)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__728; B_dData_dTuple.f_Tuple2_t2_u1 = (0 - dtb__731) })) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Core.C_List__x58__x58_ (dtb__732, dtb__733) -> (match dtb__732 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__734) -> (match dtb__733 with
  | Core.C_List__x58__x58_ (dtb__735, dtb__736) -> (match dtb__735 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__737, dtb__738) -> (match dtb__736 with
  | Core.C_List__x58__x58_ (dtb__739, dtb__740) -> (match dtb__739 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__741, dtb__742) -> (match dtb__740 with
  | Core.C_List_Nil -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__737) dtb__738) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__737; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__741; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__742 })) else B_dData_dMaybe.C_Maybe_Nothing)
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
  | Core.C_List__x58__x58_ (dtb__743, dtb__744) -> (match dtb__744 with
  | Core.C_List__x58__x58_ (dtb__745, dtb__746) -> (match (v_selfBodySub dtb__743) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__747) -> (let nd_uscrut9 = (v_selfGuard dtb__745) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__743) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__745, dtb__746))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__748) -> (match dtb__748 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__749; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__750; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__751 } -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg (B_dData_dTuple_dOps.v_firstOf dtb__747)) dtb__749) then ((B_dData_dTuple_dOps.v_secondOf dtb__747) >= 1) else false) then (dtb__750 = "jg") else false) then ((B_dData_dList.v_append dtb__743) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", dtb__751)), Core.C_List_Nil))) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__745, dtb__746))))) else ((B_dData_dList.v_append dtb__743) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__745, dtb__746)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__743) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__745, dtb__746))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> dtb__743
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
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__752) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__753) -> true
  | _ -> false
))

# 1668 "app/Vuna/Target/Native/Regs.vuna"
let v_hasCallLike = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_isCallLike i)))) false) instrs))

# 1696 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTestAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__754, dtb__755) -> (match dtb__754 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__756) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__756) mc0)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__757, dtb__758) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__757) mc0) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__758) mc0) else false)
  | _ -> false
))

# 1707 "app/Vuna/Target/Native/Regs.vuna"
let v_refsLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__759, dtb__760) -> (dtb__760 = mc0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__761) -> (dtb__761 = mc0)
  | _ -> false
))

# 1712 "app/Vuna/Target/Native/Regs.vuna"
let rec v_allBefore = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__762, dtb__763) -> (match dtb__762 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__764; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__765 } -> (if (dtb__764 < mc0) then ((v_allBefore mc0) dtb__763) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1716 "app/Vuna/Target/Native/Regs.vuna"
let rec v_nthInstr = (fun (n : int) (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__766, dtb__767) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__766)) else ((v_nthInstr (n - 1)) dtb__767))
  | _ -> failwith "DT: impossible branch"
)))

# 1701 "app/Vuna/Target/Native/Regs.vuna"
let v_labelBefore = (fun (idx : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (idx - 1)) instrs) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__768) -> (match dtb__768 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__769) -> (B_dData_dMaybe.C_Maybe_Just (dtb__769))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1677 "app/Vuna/Target/Native/Regs.vuna"
let v_flagRegDead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let reads = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (let nd_uscrut3 = reads in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__770, dtb__771) -> (match dtb__771 with
  | Core.C_List_Nil -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__770) in (if ((v_guardTestAt r) (B_dData_dTuple_dOps.v_secondOf dtb__770)) then (match ((v_labelBefore idx) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__772) -> (let refs = ((B_dData_dList.v_filter (fun (q : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((v_refsLabel dtb__772) (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))))) (v_indexInstrs instrs)) in ((v_allBefore (idx - 1)) refs))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))
  | _ -> false
)
  | _ -> false
))))

# 1739 "app/Vuna/Target/Native/Regs.vuna"
let v_droppableWrite = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__773, dtb__774) -> (match dtb__773 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__775) -> (match dtb__774 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__776) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__775) mc0)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__777) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__775) mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 1725 "app/Vuna/Target/Native/Regs.vuna"
let v_writesAfterRead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let idx = (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__778, dtb__779) -> (match dtb__779 with
  | Core.C_List_Nil -> (B_dData_dTuple_dOps.v_firstOf dtb__778)
  | _ -> (0 - 1)
)
  | _ -> (0 - 1)
)) in (if (idx < 0) then Core.C_List_Nil else ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) > idx) then ((v_droppableWrite r) (B_dData_dTuple_dOps.v_secondOf p)) else false))) (v_indexInstrs instrs))))))

# 1651 "app/Vuna/Target/Native/Regs.vuna"
let v_dropDeadFlagWrites = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasCallLike instrs) then instrs else (let dead = ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_flagRegDead instrs) r))) v_flagCandidateRegs) in (if ((B_dData_dList.v_length dead) = 0) then instrs else (let drop = ((B_dData_dList.v_concatMap (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_writesAfterRead instrs) r))) dead) in ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) drop)))) (v_indexInstrs instrs))))))))

# 1759 "app/Vuna/Target/Native/Regs.vuna"
let rec v_targetGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__780, dtb__781) -> (match dtb__780 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__782) -> (((v_targetGo (Core.C_List__x58__x58_ (dtb__782, mc0))) mc1) dtb__781)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__783, dtb__784) -> (if (if ((v_memStr dtb__784) mc0) then (Core.v_not ((v_memStr dtb__784) mc1)) else false) then (((v_targetGo mc0) (Core.C_List__x58__x58_ (dtb__784, mc1))) dtb__781) else (((v_targetGo mc0) mc1) dtb__781))
  | _ -> (((v_targetGo mc0) mc1) dtb__781)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1756 "app/Vuna/Target/Native/Regs.vuna"
let v_backwardJccTargets = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_targetGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1788 "app/Vuna/Target/Native/Regs.vuna"
let rec v_blockLength = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__785, dtb__786) -> (match dtb__785 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__787) -> 0
  | _ -> (1 + (v_blockLength dtb__786))
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1774 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_alignGo = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__788, dtb__789) -> (match dtb__788 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__790) -> (Core.C_List__x58__x58_ (dtb__788, (((v_alignGo true) mc1) dtb__789)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__791) -> (if (if (if (if ((v_memStr dtb__791) mc1) then (Core.v_not mc0) else false) then ((v_blockLength dtb__789) <= 16) else false) then ((v_blockLength dtb__789) > 0) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), (Core.C_List__x58__x58_ (dtb__788, (((v_alignGo true) mc1) dtb__789))))) else (Core.C_List__x58__x58_ (dtb__788, (((v_alignGo false) mc1) dtb__789))))
  | _ -> (Core.C_List__x58__x58_ (dtb__788, (((v_alignGo false) mc1) dtb__789)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1750 "app/Vuna/Target/Native/Regs.vuna"
let v_alignSmallLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let targets = (v_backwardJccTargets instrs) in (((v_alignGo false) targets) instrs)))

# 1823 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneArms = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__792) -> (let nd_uscrut4 = dtb__792 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__793, dtb__794) -> (match dtb__794 with
  | Core.C_List__x58__x58_ (dtb__795, dtb__796) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__793; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__795 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1844 "app/Vuna/Target/Native/Regs.vuna"
let v_producer01 = (fun (i : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (i - 1)) pre) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__797) -> (match dtb__797 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__798, dtb__799, dtb__800) -> (if (dtb__798 = "xor") then (match dtb__799 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__800 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__801) -> (if (dtb__801 = 1) then (let nd_uscrut9 = ((v_nthInstr (i - 2)) pre) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__802) -> (match dtb__802 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__803, dtb__804) -> (match dtb__804 with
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__805) -> (let i = (B_dData_dTuple_dOps.v_firstOf dtb__805) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__805) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__806, dtb__807) -> (match dtb__806 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__808) -> (match dtb__807 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__809) -> (match dtb__809 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__808) r) then ((v_producer01 i) pre) else false)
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__810) -> (match (v_invertJcc (guard).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__811) -> (let arm0 = (B_dData_dTuple_dOps.v_firstOf dtb__810) in (let arm1 = (B_dData_dTuple_dOps.v_secondOf dtb__810) in (let fall = (v_fallLabelOf guard) in (let tests = (if ((v_fastGuardOnTest guard) pre) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((guard).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (arm0))) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest ((d).f_ThrDisp_tdReg, (d).f_ThrDisp_tdReg)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", arm0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil))))))) in (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__811, fall)), Core.C_List_Nil)))) tail)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1208 "app/Vuna/Target/Native/Regs.vuna"
let v_threadBlock = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) (deadRegs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (block : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut8 = (v_splitTerm block) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | B_dData_dMaybe.C_Maybe_Just (dtb__812) -> (match dtb__812 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__813; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__814; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__815 } -> (match dtb__814 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__816) -> (match ((v_lookupGuard dtb__816) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__817) -> (match ((v_lookupDisp (dtb__817).f_ThrGuard_tgTarget) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (match ((v_constAt (dtb__818).f_ThrDisp_tdReg) dtb__813) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__819) -> (match (v_invertJcc (dtb__817).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__820) -> (let caseK = (((v_targetOfConst dtb__818) tables) dtb__819) in (let fall = (v_fallLabelOf dtb__817) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (caseK))) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (caseK)), Core.C_List_Nil))) in (let tests = (if (((((v_fastGuardEdge dtb__817) dtb__813) caseK) safeArms) safeDisps) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((dtb__817).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let pre2 = (if ((v_memReg (dtb__818).f_ThrDisp_tdReg) deadRegs) then ((v_dropConstWrite (dtb__818).f_ThrDisp_tdReg) dtb__813) else dtb__813) in ((B_dData_dList.v_append pre2) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__820, fall)), Core.C_List_Nil)))) tail)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_zeroOneEdge dtb__818) dtb__817) dtb__813) tables) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__821) -> dtb__821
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
  | Core.C_List__x58__x58_ (dtb__822, dtb__823) -> ((B_dData_dList.v_append ((((((((v_threadBlock mc0) mc1) mc2) mc3) mc4) mc5) dtb__822) dtb__823)) (((((((v_threadBlocks mc0) mc1) mc2) mc3) mc4) mc5) dtb__823))
  | _ -> failwith "DT: impossible branch"
))

# 1861 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldDivChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__824, dtb__825) -> (let nd_uscrut4 = dtb__824 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__826, dtb__827) -> (match dtb__826 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__828) -> (match dtb__828 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__827 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__829) -> (let nd_uscrut9 = dtb__825 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__830, dtb__831) -> (match dtb__830 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__832, dtb__833, dtb__834) -> (if (dtb__832 = "sub") then (match dtb__833 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__834 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__835) -> (match dtb__831 with
  | Core.C_List__x58__x58_ (dtb__836, dtb__837) -> (match dtb__836 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__838, dtb__839, dtb__840, dtb__841) -> (match dtb__837 with
  | Core.C_List__x58__x58_ (dtb__842, dtb__843) -> (match dtb__842 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__844, dtb__845, dtb__846) -> (if (dtb__844 = "shl") then (match dtb__845 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__846 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__847) -> (if (dtb__847 = 1) then (match dtb__843 with
  | Core.C_List__x58__x58_ (dtb__848, dtb__849) -> (match dtb__848 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__850, dtb__851, dtb__852) -> (if (dtb__850 = "cmovns") then (match dtb__852 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__853) -> (match dtb__849 with
  | Core.C_List__x58__x58_ (dtb__854, dtb__855) -> (match dtb__854 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__856, dtb__857, dtb__858) -> (if (dtb__856 = "sar") then (match dtb__858 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__859) -> (match dtb__855 with
  | Core.C_List__x58__x58_ (dtb__860, dtb__861) -> (match dtb__860 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__862, dtb__863) -> (match dtb__862 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__864) -> (match dtb__863 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__865) -> (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__839) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__853) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__838) dtb__851) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__851) dtb__857) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__857) dtb__865) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__864) dtb__829) else false) then (v_isScratchReg dtb__838) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__829) dtb__838)) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__835) dtb__838)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", dtb__829, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__835)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__838, dtb__829, dtb__840, dtb__841)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__829, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__829, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__838)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__829, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__859)))), (v_foldDivChains dtb__861))))))))))) else (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825))))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
) else (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825))))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
) else (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825))))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
) else (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825))))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
) else (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825))))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
) else (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825))))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__824, (v_foldDivChains dtb__825)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1902 "app/Vuna/Target/Native/Regs.vuna"
let v_setsFlagsOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")))

# 1912 "app/Vuna/Target/Native/Regs.vuna"
let v_operandReads = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__866, dtb__867) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__866)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__868) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__868)
  | _ -> false
))

# 1885 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldDivSignChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__869, dtb__870) -> (let nd_uscrut4 = dtb__869 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__871, dtb__872) -> (match dtb__871 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__873) -> (match dtb__873 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__872 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__874) -> (let nd_uscrut9 = dtb__870 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__875, dtb__876) -> (match dtb__875 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__877, dtb__878, dtb__879) -> (match dtb__878 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__876 with
  | Core.C_List__x58__x58_ (dtb__880, dtb__881) -> (match dtb__880 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__882, dtb__883, dtb__884) -> (match dtb__881 with
  | Core.C_List__x58__x58_ (dtb__885, dtb__886) -> (match dtb__885 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__887, dtb__888, dtb__889) -> (if (dtb__887 = "cmovns") then (match dtb__889 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__890) -> (match dtb__886 with
  | Core.C_List__x58__x58_ (dtb__891, dtb__892) -> (match dtb__891 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__893, dtb__894, dtb__895) -> (if (dtb__893 = "sar") then (match dtb__895 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__896) -> (match dtb__892 with
  | Core.C_List__x58__x58_ (dtb__897, dtb__898) -> (match dtb__897 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__899, dtb__900) -> (match dtb__899 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__901) -> (match dtb__900 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__902) -> (if (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__883) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__890) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__882) dtb__888) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__888) dtb__894) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__894) dtb__902) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__901) dtb__874) else false) then (v_isScratchReg dtb__882) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__874) dtb__882)) else false) then (v_setsFlagsOp dtb__877) else false) then (Core.v_not ((v_operandReads dtb__874) dtb__879)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__877, dtb__874, dtb__879)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__882, dtb__874, dtb__884)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__874, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__882)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__874, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__896)))), (v_foldDivSignChains dtb__898))))))))) else (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870))))
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
) else (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870))))
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
) else (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870))))
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__869, (v_foldDivSignChains dtb__870)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1946 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroFlagOp = (fun (op : string) -> (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "inc")) then true else (op = "dec")))

# 1940 "app/Vuna/Target/Native/Regs.vuna"
let v_prevFlagsHere = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__903) -> (match dtb__903 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__904, dtb__905) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc1) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_zeroFlagOp dtb__904) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__906, dtb__907, dtb__908) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__907) mc1) then (v_zeroFlagOp dtb__906) else false)
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1957 "app/Vuna/Target/Native/Regs.vuna"
let v_signFlagCond = (fun (cond : string) -> (if (if (if (if (if (if (if (if (if (cond = "je") then true else (cond = "jz")) then true else (cond = "jne")) then true else (cond = "jnz")) then true else (cond = "jl")) then true else (cond = "jle")) then true else (cond = "jg")) then true else (cond = "jge")) then true else (cond = "js")) then true else (cond = "jns")))

# 1953 "app/Vuna/Target/Native/Regs.vuna"
let v_signFlagJump = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__909, dtb__910) -> (v_signFlagCond dtb__909)
  | _ -> false
))

# 1927 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_testGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__911, dtb__912) -> (match dtb__911 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__913, dtb__914) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__913) dtb__914) then ((v_prevFlagsHere mc0) dtb__913) else false) then (match dtb__912 with
  | Core.C_List__x58__x58_ (dtb__915, dtb__916) -> (if (v_signFlagJump dtb__915) then ((v_testGo mc0) dtb__912) else (Core.C_List__x58__x58_ (dtb__911, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__911))) dtb__912))))
  | Core.C_List_Nil -> ((v_testGo mc0) dtb__912)
  | _ -> failwith "DT: impossible branch"
) else (Core.C_List__x58__x58_ (dtb__911, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__911))) dtb__912))))
  | _ -> (Core.C_List__x58__x58_ (dtb__911, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__911))) dtb__912)))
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
  | { f_RegPlan_rpBody = dtb__917; f_RegPlan_rpSaved = dtb__918 } -> dtb__917
  | _ -> failwith "DT: impossible branch"
))

# 60 "app/Vuna/Target/Native/Regs.vuna"
let v_rpSaved = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__919; f_RegPlan_rpSaved = dtb__920 } -> dtb__920
  | _ -> failwith "DT: impossible branch"
))

# 504 "app/Vuna/Target/Native/Regs.vuna"
let v_ssReg = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__921; f_SpillSpan_ssStart = dtb__922; f_SpillSpan_ssEnd = dtb__923 } -> dtb__921
  | _ -> failwith "DT: impossible branch"
))

# 505 "app/Vuna/Target/Native/Regs.vuna"
let v_ssStart = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__924; f_SpillSpan_ssStart = dtb__925; f_SpillSpan_ssEnd = dtb__926 } -> dtb__925
  | _ -> failwith "DT: impossible branch"
))

# 506 "app/Vuna/Target/Native/Regs.vuna"
let v_ssEnd = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__927; f_SpillSpan_ssStart = dtb__928; f_SpillSpan_ssEnd = dtb__929 } -> dtb__929
  | _ -> failwith "DT: impossible branch"
))

# 951 "app/Vuna/Target/Native/Regs.vuna"
let v_tdReg = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__930; f_ThrDisp_tdHi = dtb__931; f_ThrDisp_tdFall = dtb__932; f_ThrDisp_tdTable = dtb__933 } -> dtb__930
  | _ -> failwith "DT: impossible branch"
))

# 952 "app/Vuna/Target/Native/Regs.vuna"
let v_tdHi = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__934; f_ThrDisp_tdHi = dtb__935; f_ThrDisp_tdFall = dtb__936; f_ThrDisp_tdTable = dtb__937 } -> dtb__935
  | _ -> failwith "DT: impossible branch"
))

# 953 "app/Vuna/Target/Native/Regs.vuna"
let v_tdFall = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__938; f_ThrDisp_tdHi = dtb__939; f_ThrDisp_tdFall = dtb__940; f_ThrDisp_tdTable = dtb__941 } -> dtb__940
  | _ -> failwith "DT: impossible branch"
))

# 954 "app/Vuna/Target/Native/Regs.vuna"
let v_tdTable = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__942; f_ThrDisp_tdHi = dtb__943; f_ThrDisp_tdFall = dtb__944; f_ThrDisp_tdTable = dtb__945 } -> dtb__945
  | _ -> failwith "DT: impossible branch"
))

# 957 "app/Vuna/Target/Native/Regs.vuna"
let v_tgLabel = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__946; f_ThrGuard_tgTest = dtb__947; f_ThrGuard_tgCc = dtb__948; f_ThrGuard_tgTarget = dtb__949 } -> dtb__946
  | _ -> failwith "DT: impossible branch"
))

# 958 "app/Vuna/Target/Native/Regs.vuna"
let v_tgTest = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__950; f_ThrGuard_tgTest = dtb__951; f_ThrGuard_tgCc = dtb__952; f_ThrGuard_tgTarget = dtb__953 } -> dtb__951
  | _ -> failwith "DT: impossible branch"
))

# 959 "app/Vuna/Target/Native/Regs.vuna"
let v_tgCc = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__954; f_ThrGuard_tgTest = dtb__955; f_ThrGuard_tgCc = dtb__956; f_ThrGuard_tgTarget = dtb__957 } -> dtb__956
  | _ -> failwith "DT: impossible branch"
))

# 960 "app/Vuna/Target/Native/Regs.vuna"
let v_tgTarget = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__958; f_ThrGuard_tgTest = dtb__959; f_ThrGuard_tgCc = dtb__960; f_ThrGuard_tgTarget = dtb__961 } -> dtb__961
  | _ -> failwith "DT: impossible branch"
))

# 1341 "app/Vuna/Target/Native/Regs.vuna"
let v_smMiddle = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__962; f_SelMatch_smBound = dtb__963; f_SelMatch_smCc = dtb__964; f_SelMatch_smLabel = dtb__965; f_SelMatch_smSlow = dtb__966; f_SelMatch_smDst = dtb__967; f_SelMatch_smAfter = dtb__968 } -> dtb__962
  | _ -> failwith "DT: impossible branch"
))

# 1342 "app/Vuna/Target/Native/Regs.vuna"
let v_smBound = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__969; f_SelMatch_smBound = dtb__970; f_SelMatch_smCc = dtb__971; f_SelMatch_smLabel = dtb__972; f_SelMatch_smSlow = dtb__973; f_SelMatch_smDst = dtb__974; f_SelMatch_smAfter = dtb__975 } -> dtb__970
  | _ -> failwith "DT: impossible branch"
))

# 1343 "app/Vuna/Target/Native/Regs.vuna"
let v_smCc = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__976; f_SelMatch_smBound = dtb__977; f_SelMatch_smCc = dtb__978; f_SelMatch_smLabel = dtb__979; f_SelMatch_smSlow = dtb__980; f_SelMatch_smDst = dtb__981; f_SelMatch_smAfter = dtb__982 } -> dtb__978
  | _ -> failwith "DT: impossible branch"
))

# 1344 "app/Vuna/Target/Native/Regs.vuna"
let v_smLabel = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__983; f_SelMatch_smBound = dtb__984; f_SelMatch_smCc = dtb__985; f_SelMatch_smLabel = dtb__986; f_SelMatch_smSlow = dtb__987; f_SelMatch_smDst = dtb__988; f_SelMatch_smAfter = dtb__989 } -> dtb__986
  | _ -> failwith "DT: impossible branch"
))

# 1345 "app/Vuna/Target/Native/Regs.vuna"
let v_smSlow = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__990; f_SelMatch_smBound = dtb__991; f_SelMatch_smCc = dtb__992; f_SelMatch_smLabel = dtb__993; f_SelMatch_smSlow = dtb__994; f_SelMatch_smDst = dtb__995; f_SelMatch_smAfter = dtb__996 } -> dtb__994
  | _ -> failwith "DT: impossible branch"
))

# 1346 "app/Vuna/Target/Native/Regs.vuna"
let v_smDst = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__997; f_SelMatch_smBound = dtb__998; f_SelMatch_smCc = dtb__999; f_SelMatch_smLabel = dtb__1000; f_SelMatch_smSlow = dtb__1001; f_SelMatch_smDst = dtb__1002; f_SelMatch_smAfter = dtb__1003 } -> dtb__1002
  | _ -> failwith "DT: impossible branch"
))

# 1347 "app/Vuna/Target/Native/Regs.vuna"
let v_smAfter = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1004; f_SelMatch_smBound = dtb__1005; f_SelMatch_smCc = dtb__1006; f_SelMatch_smLabel = dtb__1007; f_SelMatch_smSlow = dtb__1008; f_SelMatch_smDst = dtb__1009; f_SelMatch_smAfter = dtb__1010 } -> dtb__1010
  | _ -> failwith "DT: impossible branch"
))
