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

# 245 "app/Vuna/Target/Native/Regs.vuna"
let rec v_scratchFreeAfter = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__124, dtb__125) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__124) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__124) then true else (if (v_blockBoundary dtb__124) then true else ((v_scratchFreeAfter mc0) dtb__125))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 254 "app/Vuna/Target/Native/Regs.vuna"
let rec v_scratchFoldPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__126, dtb__127) -> (let nd_uscrut4 = dtb__126 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__128, dtb__129) -> (match dtb__128 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__130) -> (match dtb__129 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__131) -> (match dtb__127 with
  | Core.C_List__x58__x58_ (dtb__132, dtb__133) -> (if (if (if (if (if (v_isScratchReg dtb__130) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__130) dtb__131)) else false) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg dtb__130) dtb__132) else false) then (Core.v_not ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg dtb__130) dtb__132)) else false) then ((v_scratchFreeAfter dtb__130) dtb__133) else false) then (let rewritten = (((v_replaceInstrReg dtb__130) dtb__131) dtb__132) in (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg dtb__130) rewritten) then (Core.C_List__x58__x58_ (dtb__126, (v_scratchFoldPass dtb__127))) else (Core.C_List__x58__x58_ (rewritten, (v_scratchFoldPass dtb__133))))) else (Core.C_List__x58__x58_ (dtb__126, (v_scratchFoldPass dtb__127))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__126, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core.C_List__x58__x58_ (dtb__126, (v_scratchFoldPass dtb__127)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__126, (v_scratchFoldPass dtb__127)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__126, (v_scratchFoldPass dtb__127)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 273 "app/Vuna/Target/Native/Regs.vuna"
let v_isRaxMiddle = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__134, dtb__135, dtb__136) -> (match dtb__135 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (v_isScratchReg dtb__135)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__137, dtb__138) -> (match dtb__137 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__139) -> (v_isScratchReg dtb__139)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__140, dtb__141) -> true
  | _ -> false
))

# 280 "app/Vuna/Target/Native/Regs.vuna"
let v_middleOperandUses = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__142, dtb__143) -> ((v_operandUsesReg mc0) dtb__143)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__144, dtb__145) -> ((v_operandUsesReg mc0) dtb__145)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__146, dtb__147, dtb__148) -> ((v_operandUsesReg mc0) dtb__148)
  | _ -> true
))

# 286 "app/Vuna/Target/Native/Regs.vuna"
let v_retargetRax = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__149, dtb__150) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__149, mc0, dtb__150))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__151, dtb__152, dtb__153) -> (match dtb__152 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__151, mc0, dtb__153))
  | _ -> mc1
)
  | _ -> mc1
))

# 301 "app/Vuna/Target/Native/Regs.vuna"
let rec v_anyMiddleTouches = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (if ((v_middleOperandUses mc0) dtb__154) then true else ((v_anyMiddleTouches mc0) dtb__155))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 364 "app/Vuna/Target/Native/Regs.vuna"
let v_odd = (fun (n : int) -> ((n - ((if 2 = 0 then failwith "division by zero" else n / 2) * 2)) = 1))

# 332 "app/Vuna/Target/Native/Regs.vuna"
let v_prologueOf = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dTarget_dNative_dModel.C_Instr_IPush (_heta0)))) saved)) (if (v_odd (B_dData_dList.v_length saved)) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil)) else Core.C_List_Nil)))

# 337 "app/Vuna/Target/Native/Regs.vuna"
let v_teardownInstrs = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append (if (v_odd (B_dData_dList.v_length saved)) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("add", Vuna_dTarget_dNative_dModel.C_Reg_Rsp, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (8)))), Core.C_List_Nil)) else Core.C_List_Nil)) ((B_dData_dList.v_map (fun _heta0 -> (Vuna_dTarget_dNative_dModel.C_Instr_IPop (_heta0)))) (B_dData_dList.v_reverse saved))))

# 344 "app/Vuna/Target/Native/Regs.vuna"
let v_epilogueOf = (fun (saved : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rsp)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))))) ((B_dData_dList.v_append (v_teardownInstrs saved)) (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Instr_IRet, Core.C_List_Nil)))))

# 349 "app/Vuna/Target/Native/Regs.vuna"
let rec v_restoreTailJumps = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (let nd_uscrut5 = dtb__156 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__158) -> (match dtb__158 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (let nd_uscrut7 = dtb__157 in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__159, dtb__160) -> (match dtb__159 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__161) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_teardownInstrs mc0)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__161)), ((v_restoreTailJumps mc0) dtb__160)))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__162) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IPop (Vuna_dTarget_dNative_dModel.C_Reg_Rbp)), Core.C_List_Nil))) ((B_dData_dList.v_append (v_teardownInstrs mc0)) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__162)), ((v_restoreTailJumps mc0) dtb__160)))))
  | _ -> (Core.C_List__x58__x58_ (dtb__156, ((v_restoreTailJumps mc0) dtb__157)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__156, ((v_restoreTailJumps mc0) dtb__157)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__156, ((v_restoreTailJumps mc0) dtb__157)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__156, ((v_restoreTailJumps mc0) dtb__157)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 373 "app/Vuna/Target/Native/Regs.vuna"
let v_isArgReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rdi) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rsi)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rdx)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_Rcx)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R8)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R9)))

# 177 "app/Vuna/Target/Native/Regs.vuna"
let v_isChainDstReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (v_isPromotedReg r) then true else (v_isArgReg r)))

# 291 "app/Vuna/Target/Native/Regs.vuna"
let rec v_takeRaxChain = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__163, dtb__164) -> (if (mc0 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = dtb__163 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__165, dtb__166) -> (match dtb__165 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__167) -> (match dtb__166 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__168) -> (match dtb__168 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (v_isChainDstReg dtb__167) then (Core.v_not ((v_anyMiddleTouches dtb__167) mc1)) else false) then (Core.v_not ((v_anyMiddleTouches Vuna_dTarget_dNative_dModel.C_Reg_Rax) mc1)) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__167; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__164 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (if (v_isRaxMiddle dtb__163) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__163, mc1))) dtb__164) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__163) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__163, mc1))) dtb__164) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__163) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__163, mc1))) dtb__164) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (v_isRaxMiddle dtb__163) then (((v_takeRaxChain (mc0 - 1)) (Core.C_List__x58__x58_ (dtb__163, mc1))) dtb__164) else B_dData_dMaybe.C_Maybe_Nothing)
)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 311 "app/Vuna/Target/Native/Regs.vuna"
let rec v_raxChainFuel = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__169, dtb__170)) else (let nd_uscrut5 = dtb__169 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__171, dtb__172) -> (match dtb__171 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__173) -> (match dtb__173 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__172 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__174) -> (let nd_uscrut10 = (((v_takeRaxChain 16) Core.C_List_Nil) dtb__170) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (dtb__169, ((v_raxChainFuel (mc0 - 1)) dtb__170)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (match dtb__175 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__176; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__178 } -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__174) dtb__176) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__176)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__174)))), Core.C_List_Nil))) in (if ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__178) then ((B_dData_dList.v_append init) ((B_dData_dList.v_append ((B_dData_dList.v_map (v_retargetRax dtb__176)) dtb__177)) ((v_raxChainFuel (mc0 - 1)) dtb__178))) else (Core.C_List__x58__x58_ (dtb__169, ((v_raxChainFuel (mc0 - 1)) dtb__170)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (Core.C_List__x58__x58_ (dtb__169, ((v_raxChainFuel (mc0 - 1)) dtb__170)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__169, ((v_raxChainFuel (mc0 - 1)) dtb__170)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__169, ((v_raxChainFuel (mc0 - 1)) dtb__170)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__169, ((v_raxChainFuel (mc0 - 1)) dtb__170)))
)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 305 "app/Vuna/Target/Native/Regs.vuna"
let v_raxChainPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_raxChainFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 407 "app/Vuna/Target/Native/Regs.vuna"
let v_repMovInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> true
  | _ -> false
))

# 404 "app/Vuna/Target/Native/Regs.vuna"
let v_hasRepMov = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_repMovInstr i)))) false) instrs))

# 427 "app/Vuna/Target/Native/Regs.vuna"
let v_straightPromoteMin = 4

# 499 "app/Vuna/Target/Native/Regs.vuna"
let v_touchesReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i)) then true else ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) false) instrs))

# 524 "app/Vuna/Target/Native/Regs.vuna"
let rec v_overlapsLive = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : t_SpillSpan Core.t_List) (mc2 : int) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) (dtb__179).f_SpillSpan_ssReg) then (mc2 <= (dtb__179).f_SpillSpan_ssEnd) else false) then ((dtb__179).f_SpillSpan_ssStart <= mc3) else false) then true else ((((v_overlapsLive mc0) dtb__180) mc2) mc3))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 515 "app/Vuna/Target/Native/Regs.vuna"
let rec v_pickSpillTmpFrom = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Reg) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc4 : t_SpillSpan Core.t_List) (mc5 : int) (mc6 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__181) mc1) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__181) mc2)) then true else ((v_touchesReg dtb__181) mc3)) then true else ((((v_overlapsLive dtb__181) mc4) mc5) mc6)) then (((((((v_pickSpillTmpFrom dtb__182) mc1) mc2) mc3) mc4) mc5) mc6) else (B_dData_dMaybe.C_Maybe_Just (dtb__181)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 511 "app/Vuna/Target/Native/Regs.vuna"
let v_pickSpillTmp = (fun (src : Vuna_dTarget_dNative_dModel.t_Reg) (dst : Vuna_dTarget_dNative_dModel.t_Reg) (between : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (live : t_SpillSpan Core.t_List) (start : int) (end_ : int) -> (((((((v_pickSpillTmpFrom (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))))))) src) dst) between) live) start) end_))

# 533 "app/Vuna/Target/Native/Regs.vuna"
let v_straightBetween = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then (Core.v_not (v_blockBoundary i)) else false))) true) instrs))

# 572 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSlotLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : (Vuna_dTarget_dNative_dModel.t_Instr Core.t_List, t_SpillSpan) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (mc0, (B_dData_dTuple_dOps.v_firstOf dtb__183))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__183) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 577 "app/Vuna/Target/Native/Regs.vuna"
let rec v_replaceSlotLoad = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__184, dtb__185) -> (let nd_uscrut6 = dtb__184 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__186, dtb__187) -> (match dtb__186 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__188) -> (match dtb__187 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__189, dtb__190) -> (match dtb__189 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__190 = mc0) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__188)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (mc1)))), dtb__185)) else (Core.C_List__x58__x58_ (dtb__184, (((v_replaceSlotLoad mc0) mc1) dtb__185))))
  | _ -> (Core.C_List__x58__x58_ (dtb__184, (((v_replaceSlotLoad mc0) mc1) dtb__185)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__184, (((v_replaceSlotLoad mc0) mc1) dtb__185)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__184, (((v_replaceSlotLoad mc0) mc1) dtb__185)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__184, (((v_replaceSlotLoad mc0) mc1) dtb__185)))
))
  | _ -> failwith "DT: impossible branch"
))

# 597 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheCap = 8

# 601 "app/Vuna/Target/Native/Regs.vuna"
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

# 619 "app/Vuna/Target/Native/Regs.vuna"
let v_sameKey = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (b : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_regKey a) = (v_regKey b)))

# 622 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheableReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (Core.v_not ((v_sameKey r) Vuna_dTarget_dNative_dModel.C_Reg_Rsp)) then (Core.v_not ((v_sameKey r) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)) else false))

# 625 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheLookup = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__191, dtb__192) -> (match dtb__191 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__193; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__194 } -> (if (dtb__193 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__194)) else ((v_cacheLookup mc0) dtb__192))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 629 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheHas = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__195 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__197; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__198 } -> (if (if (dtb__197 = mc0) then ((v_sameKey mc1) dtb__198) else false) then true else (((v_cacheHas mc0) mc1) dtb__196))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 633 "app/Vuna/Target/Native/Regs.vuna"
let v_cachePut = (fun (off : int) (r : Vuna_dTarget_dNative_dModel.t_Reg) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (if (Core.v_not (v_cacheableReg r)) then true else (((v_cacheHas off) r) cache)) then cache else ((B_dData_dList.v_take v_cacheCap) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = off; B_dData_dTuple.f_Tuple2_t2_u1 = r }, cache)))))

# 637 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_cacheDropSlot = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__199, dtb__200) -> (match dtb__199 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__202 } -> (if (dtb__201 = mc0) then ((v_cacheDropSlot mc0) dtb__200) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__202 }, ((v_cacheDropSlot mc0) dtb__200))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 642 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_cacheKillReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__203, dtb__204) -> (match dtb__203 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__205; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 } -> (if ((v_sameKey mc0) dtb__206) then ((v_cacheKillReg mc0) dtb__204) else (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__205; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 }, ((v_cacheKillReg mc0) dtb__204))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 647 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheKillRegs = (fun (regs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_cacheKillReg r) acc))) cache) regs))

# 650 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheKillSlots = (fun (offs : int Core.t_List) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (off : int) -> ((v_cacheDropSlot off) acc))) cache) offs))

# 691 "app/Vuna/Target/Native/Regs.vuna"
let v_callerSavedRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))))))))))))))))

# 654 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheWrittenRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__207, dtb__208) -> (Core.C_List__x58__x58_ (dtb__208, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__209, dtb__210) -> (Core.C_List__x58__x58_ (dtb__210, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__211, dtb__212) -> (Core.C_List__x58__x58_ (dtb__212, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__213, dtb__214) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__215, dtb__216) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepeCmpsb -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Core.C_List_Nil))))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRepMovsb -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, Core.C_List_Nil))))))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICqo -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDivUnsigned (dtb__217) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IDiv (dtb__218) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMulSigned (dtb__219) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, Core.C_List_Nil))))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__220) -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__221) -> v_callerSavedRegs
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToInt (dtb__222, dtb__223) -> (Core.C_List__x58__x58_ (dtb__222, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmToReg (dtb__224, dtb__225) -> (Core.C_List__x58__x58_ (dtb__224, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovFsLoad (dtb__226, dtb__227) -> (Core.C_List__x58__x58_ (dtb__226, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ITrunc32 (dtb__228) -> (Core.C_List__x58__x58_ (dtb__228, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IPop (dtb__229) -> (Core.C_List__x58__x58_ (dtb__229, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_INeg (dtb__230) -> (Core.C_List__x58__x58_ (dtb__230, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__231, dtb__232) -> (Core.C_List__x58__x58_ (dtb__232, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__233, dtb__234, dtb__235) -> (Core.C_List__x58__x58_ (dtb__234, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__236, dtb__237, dtb__238) -> (Core.C_List__x58__x58_ (dtb__237, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__239, dtb__240) -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__241, dtb__242, dtb__243, dtb__244) -> (Core.C_List__x58__x58_ (dtb__241, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__245, dtb__246) -> (Core.C_List__x58__x58_ (dtb__245, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__247, dtb__248, dtb__249) -> (Core.C_List__x58__x58_ (dtb__247, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzxAl -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rax, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__250, dtb__251) -> (Core.C_List__x58__x58_ (dtb__250, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32 (dtb__252, dtb__253) -> (Core.C_List__x58__x58_ (dtb__252, Core.C_List_Nil))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__254, dtb__255) -> (match dtb__254 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__256) -> (Core.C_List__x58__x58_ (dtb__256, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 714 "app/Vuna/Target/Native/Regs.vuna"
let v_negSlotOff = (fun (off : int) -> (if (off < 0) then (Core.C_List__x58__x58_ (off, Core.C_List_Nil)) else Core.C_List_Nil))

# 695 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheSlotWriteOffs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockDec64 (dtb__257) -> (match dtb__257 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__258, dtb__259) -> (match dtb__258 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__259)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc64 (dtb__260) -> (match dtb__260 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__261, dtb__262) -> (match dtb__261 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__262)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockInc32 (dtb__263) -> (match dtb__263 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__264, dtb__265) -> (match dtb__264 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__265)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockBts (dtb__266, dtb__267) -> (match dtb__266 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__268, dtb__269) -> (match dtb__268 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__269)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg64 (dtb__270, dtb__271) -> (match dtb__270 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__272, dtb__273) -> (match dtb__272 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__273)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXchg32 (dtb__274, dtb__275) -> (match dtb__274 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__276, dtb__277) -> (match dtb__276 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__277)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockXadd64 (dtb__278, dtb__279) -> (match dtb__278 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__280, dtb__281) -> (match dtb__280 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__281)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg64 (dtb__282, dtb__283) -> (match dtb__282 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__284, dtb__285) -> (match dtb__284 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__285)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILockCmpxchg32 (dtb__286, dtb__287) -> (match dtb__286 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__288, dtb__289) -> (match dtb__288 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__289)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__290, dtb__291) -> (match dtb__290 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__292, dtb__293) -> (match dtb__292 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__293)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__294, dtb__295) -> (match dtb__294 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__296, dtb__297) -> (match dtb__296 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__297)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__298, dtb__299) -> (match dtb__298 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__300, dtb__301) -> (match dtb__300 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__301)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov32Mem (dtb__302, dtb__303) -> (match dtb__302 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__304, dtb__305) -> (match dtb__304 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__305)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__306, dtb__307) -> (match dtb__306 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__308, dtb__309) -> (match dtb__308 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (v_negSlotOff dtb__309)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 719 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheBoundary = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__310) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__311) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__312) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__313) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__314) -> true
  | _ -> false
))

# 729 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheAfter = (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) (cache : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((v_cacheKillSlots (v_cacheSlotWriteOffs i)) ((v_cacheKillRegs (v_cacheWrittenRegs i)) cache)))

# 734 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheStep = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__315, dtb__316) -> (match dtb__315 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__317, dtb__318) -> (match dtb__317 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__316 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__319) -> (if (dtb__318 < 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__318) dtb__319) ((v_cacheDropSlot dtb__318) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__318)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__319)))), Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__318)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__319)))), Core.C_List_Nil)) })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__320) -> (match dtb__316 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__321, dtb__322) -> (match dtb__321 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (if (dtb__322 < 0) then (v_cacheableReg dtb__320) else false) then (match ((v_cacheLookup dtb__322) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__323) -> (if ((v_sameKey dtb__320) dtb__323) then { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil } else { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__322) dtb__320) ((v_cacheKillReg dtb__320) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__320)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__323)))), Core.C_List_Nil)) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_cachePut dtb__322) dtb__320) ((v_cacheKillReg dtb__320) mc0)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__320)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__322)))), Core.C_List_Nil)) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheKillReg dtb__320) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__320)), (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__322)))), Core.C_List_Nil)) })
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
)
  | _ -> (if (v_cacheBoundary mc1) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_cacheAfter mc1) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)) })
))

# 749 "app/Vuna/Target/Native/Regs.vuna"
let rec v_cacheGo = (fun (mc0 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> (let p = ((v_cacheStep mc0) dtb__324) in ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) ((v_cacheGo (B_dData_dTuple_dOps.v_firstOf p)) dtb__325)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 759 "app/Vuna/Target/Native/Regs.vuna"
let v_instrTakesFrameAddr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__326, dtb__327, dtb__328, dtb__329) -> ((v_sameKey dtb__327) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__330, dtb__331, dtb__332) -> ((v_sameKey dtb__331) Vuna_dTarget_dNative_dModel.C_Reg_Rbp)
  | _ -> false
))

# 756 "app/Vuna/Target/Native/Regs.vuna"
let v_frameAddressTaken = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_instrTakesFrameAddr i)))) false) instrs))

# 765 "app/Vuna/Target/Native/Regs.vuna"
let v_cacheSlotLoads = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_frameAddressTaken instrs) then instrs else ((v_cacheGo Core.C_List_Nil) instrs)))

# 789 "app/Vuna/Target/Native/Regs.vuna"
let v_isSetccTarget = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if (v_isPromotedReg r) then true else (v_isArgReg r)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 793 "app/Vuna/Target/Native/Regs.vuna"
let rec v_setccRaxDead = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__333, dtb__334) -> (let nd_uscrut4 = dtb__333 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__335, dtb__336, dtb__337) -> (if (dtb__335 = "xor") then (match dtb__336 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__337 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__338) -> (match dtb__338 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> true
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then true else (if (v_blockBoundary dtb__333) then true else (v_setccRaxDead dtb__334))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then true else (if (v_blockBoundary dtb__333) then true else (v_setccRaxDead dtb__334))))
)
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then true else (if (v_blockBoundary dtb__333) then true else (v_setccRaxDead dtb__334))))
) else (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then true else (if (v_blockBoundary dtb__333) then true else (v_setccRaxDead dtb__334)))))
  | _ -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then false else (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__333) then true else (if (v_blockBoundary dtb__333) then true else (v_setccRaxDead dtb__334))))
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 774 "app/Vuna/Target/Native/Regs.vuna"
let rec v_retargetSetccPass = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__339, dtb__340) -> (let nd_uscrut4 = dtb__339 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__341, dtb__342, dtb__343) -> (if (dtb__341 = "xor") then (match dtb__342 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__343 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__344) -> (let nd_uscrut9 = dtb__340 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__345, dtb__346) -> (match dtb__345 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__347, dtb__348) -> (match dtb__346 with
  | Core.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__349 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__351, dtb__352) -> (match dtb__352 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__350 with
  | Core.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__353 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__355, dtb__356) -> (match dtb__355 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__357) -> (match dtb__356 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__358) -> (match dtb__358 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__344) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_isSetccTarget dtb__357) else false) then (Core.v_not ((v_operandUsesReg dtb__357) dtb__347)) else false) then (Core.v_not ((v_operandUsesReg dtb__357) dtb__348)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__347)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__348)) else false) then (v_setccRaxDead dtb__354) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("xor", dtb__357, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__357)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__347, dtb__348)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__351, dtb__357)), (v_retargetSetccPass dtb__354))))))) else (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340))))
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
) else (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340))))
  | _ -> (Core.C_List__x58__x58_ (dtb__339, (v_retargetSetccPass dtb__340)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 852 "app/Vuna/Target/Native/Regs.vuna"
let rec v_firstLabelGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__359, dtb__360) -> (match dtb__359 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__361) -> (B_dData_dMaybe.C_Maybe_Just (mc0))
  | _ -> ((v_firstLabelGo (mc0 + 1)) dtb__360)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 849 "app/Vuna/Target/Native/Regs.vuna"
let v_firstLabelIndex = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_firstLabelGo 0) instrs))

# 873 "app/Vuna/Target/Native/Regs.vuna"
let v_isHoistReg = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R8) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R9)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R10)) then true else ((Vuna_dTarget_dNative_dAbi.v_sameReg r) Vuna_dTarget_dNative_dModel.C_Reg_R11)))

# 877 "app/Vuna/Target/Native/Regs.vuna"
let v_needsImm64 = (fun (k : int) -> (if (if (k > 2147483647) then true else (k < (0 - 2147483648))) then (k <> 4294967295) else false))

# 880 "app/Vuna/Target/Native/Regs.vuna"
let rec v_countWrites = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__362, dtb__363) -> ((if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__362) then 1 else 0) + ((v_countWrites mc0) dtb__363))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 887 "app/Vuna/Target/Native/Regs.vuna"
let rec v_firstReadGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__364, dtb__365) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc1) dtb__364) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else (((v_firstReadGo (mc0 + 1)) mc1) dtb__365))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 884 "app/Vuna/Target/Native/Regs.vuna"
let v_firstReadIndex = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_firstReadGo 0) r) instrs))

# 863 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistableAt = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__366, dtb__367) -> (match dtb__366 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__368) -> (match dtb__367 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__369) -> (if (if (if (v_isHoistReg dtb__368) then (v_needsImm64 dtb__369) else false) then (((v_countWrites dtb__368) mc2) = 1) else false) then (match ((v_firstReadIndex dtb__368) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (dtb__370 > mc0)
  | _ -> failwith "DT: impossible branch"
) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 894 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_indexInstrsGo = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__371, dtb__372) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 }, ((v_indexInstrsGo (mc0 + 1)) dtb__372)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 891 "app/Vuna/Target/Native/Regs.vuna"
let v_indexInstrs = (fun (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_indexInstrsGo 0) xs))

# 859 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistableConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (((v_hoistableAt (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) instrs))) (v_indexInstrs instrs)))

# 898 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memIndex = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__373, dtb__374) -> (if (mc0 = dtb__373) then true else ((v_memIndex mc0) dtb__374))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 902 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertAt = (fun (n : int) xs ys -> (if (n <= 0) then ((B_dData_dList.v_append xs) ys) else (match ys with
  | Core.C_List_Nil -> xs
  | Core.C_List__x58__x58_ (dtb__375, dtb__376) -> (Core.C_List__x58__x58_ (dtb__375, (((v_insertAt (n - 1)) xs) dtb__376)))
  | _ -> failwith "DT: impossible branch"
)))

# 924 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftOperandOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__377, dtb__378) -> (match dtb__377 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__378 > 0) then (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, (dtb__378 + mc0))) else (Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, dtb__378)))
  | _ -> mc1
)
  | _ -> mc1
))

# 916 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftInstrOff = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__379, dtb__380, dtb__381) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__379, dtb__380, ((v_shiftOperandOff mc0) dtb__381)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__382, dtb__383, dtb__384) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__382, dtb__383, ((v_shiftOperandOff mc0) dtb__384)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__385, dtb__386) -> (Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__385, ((v_shiftOperandOff mc0) dtb__386)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__387, dtb__388) -> (Vuna_dTarget_dNative_dModel.C_Instr_ICmp (((v_shiftOperandOff mc0) dtb__387), ((v_shiftOperandOff mc0) dtb__388)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__389, dtb__390) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov (((v_shiftOperandOff mc0) dtb__389), ((v_shiftOperandOff mc0) dtb__390)))
  | _ -> mc1
))

# 913 "app/Vuna/Target/Native/Regs.vuna"
let v_shiftPositiveOffsets = (fun bytes -> (B_dData_dList.v_map (v_shiftInstrOff bytes)))

# 928 "app/Vuna/Target/Native/Regs.vuna"
let v_isScalarCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> true
  | _ -> false
))

# 932 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__391, dtb__392) -> (if (mc0 = dtb__391) then true else ((v_memStr mc0) dtb__392))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 846 "app/Vuna/Target/Native/Regs.vuna"
let v_addBack = (fun (l : string) (seen : string Core.t_List) (acc : string Core.t_List) -> (if (if ((v_memStr l) seen) then (Core.v_not ((v_memStr l) acc)) else false) then (Core.C_List__x58__x58_ (l, acc)) else acc))

# 835 "app/Vuna/Target/Native/Regs.vuna"
let rec v_backTargetsGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__393, dtb__394) -> (match dtb__393 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__395) -> (((v_backTargetsGo (Core.C_List__x58__x58_ (dtb__395, mc0))) mc1) dtb__394)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__396) -> (((v_backTargetsGo mc0) (((v_addBack dtb__396) mc0) mc1)) dtb__394)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__397, dtb__398) -> (((v_backTargetsGo mc0) (((v_addBack dtb__398) mc0) mc1)) dtb__394)
  | _ -> (((v_backTargetsGo mc0) mc1) dtb__394)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 832 "app/Vuna/Target/Native/Regs.vuna"
let v_backTargetsOf = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_backTargetsGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 812 "app/Vuna/Target/Native/Regs.vuna"
let v_hoistLoopConsts = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if ((B_dData_dList.v_length (v_backTargetsOf instrs)) <> 1) then instrs else (match (v_firstLabelIndex instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__399) -> (let hoisted = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) > dtb__399))) (v_hoistableConsts instrs)) in (if ((B_dData_dList.v_length hoisted) = 0) then instrs else (let consts = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hoisted) in (let dropped = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) hoisted) in (let kept = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) dropped)))) (v_indexInstrs instrs)) in (((v_insertAt dtb__399) consts) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) kept)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 936 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memIntList = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__400, dtb__401) -> (if (mc0 = dtb__400) then true else ((v_memIntList mc0) dtb__401))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 381 "app/Vuna/Target/Native/Regs.vuna"
let rec v_argBindGo = (fun (mc0 : int Core.t_List) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__402, dtb__403) -> (let nd_uscrut6 = dtb__402 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__404, dtb__405) -> (match dtb__404 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__406, dtb__407) -> (match dtb__406 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__405 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__408) -> (if (if ((v_memIntList dtb__407) mc0) then (v_isArgReg dtb__408) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__407; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__408 }, mc1))) dtb__403) else (((v_argBindGo mc0) mc1) dtb__403))
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__409) -> (match dtb__409 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__405 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__410) -> (let nd_uscrut11 = dtb__403 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (match dtb__411 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__413, dtb__414) -> (match dtb__413 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__415, dtb__416) -> (match dtb__415 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__414 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__417) -> (match dtb__417 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (v_isArgReg dtb__410) then ((v_memIntList dtb__416) mc0) else false) then (((v_argBindGo mc0) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__410 }, mc1))) dtb__412) else (((v_argBindGo mc0) mc1) dtb__403))
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
))
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__418) -> (B_dData_dList.v_reverse mc1)
  | _ -> (((v_argBindGo mc0) mc1) dtb__403)
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 378 "app/Vuna/Target/Native/Regs.vuna"
let v_argBindReps = (fun (scalars : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_argBindGo scalars) Core.C_List_Nil) instrs))

# 481 "app/Vuna/Target/Native/Regs.vuna"
let v_slotAccessCount = (fun (off : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_memIntList off) (v_instrSlotOffs i)))) instrs)))

# 484 "app/Vuna/Target/Native/Regs.vuna"
let v_accessesSlot = (fun (off : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_memIntList off) (v_instrSlotOffs i)))

# 487 "app/Vuna/Target/Native/Regs.vuna"
let rec v_findSlotLoad = (fun (mc0 : int) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__419, dtb__420) -> (if ((v_accessesSlot mc0) dtb__419) then (let nd_uscrut5 = dtb__419 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__421, dtb__422) -> (match dtb__421 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__423) -> (match dtb__422 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__424, dtb__425) -> (match dtb__424 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__425 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__423; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__420 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (let nd_uscrut5 = ((v_findSlotLoad mc0) dtb__420) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__426) -> (match dtb__426 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__427; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__428; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__429 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ (dtb__419, dtb__427)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__428; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__429 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 551 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotOnce = (fun (mc0 : int) (mc1 : t_SpillSpan Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc3 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__430, dtb__431) -> (let nd_uscrut7 = dtb__430 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__432, dtb__433) -> (match dtb__432 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__434, dtb__435) -> (match dtb__434 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (match dtb__433 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__436) -> (if (if (if (dtb__435 < 0) then (v_isPromotedReg dtb__436) else false) then (((v_slotAccessCount dtb__435) mc2) = 2) else false) then (let nd_uscrut13 = ((v_findSlotLoad dtb__435) dtb__431) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431))
  | B_dData_dMaybe.C_Maybe_Just (dtb__437) -> (match dtb__437 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__438; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__439; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__440 } -> (if (v_straightBetween dtb__438) then (let loadIdx = ((mc0 + 1) + (B_dData_dList.v_length dtb__438)) in (match ((((((v_pickSpillTmp dtb__436) dtb__439) dtb__438) mc1) mc0) loadIdx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__441) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__441)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__436)))), (((v_replaceSlotLoad dtb__435) dtb__441) dtb__431))); B_dData_dTuple.f_Tuple2_t2_u1 = { f_SpillSpan_ssReg = dtb__441; f_SpillSpan_ssStart = mc0; f_SpillSpan_ssEnd = loadIdx } }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431))
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431)))
  | _ -> ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431))
)
  | _ -> ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431))
)
  | _ -> ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431))
)
  | _ -> ((v_foldSlotLift dtb__430) ((((v_foldSlotOnce (mc0 + 1)) mc1) mc2) dtb__431))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 539 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSlotFuel = (fun (fuel : int) (live : t_SpillSpan Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((((v_foldSlotOnce 0) live) instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__442) -> (((v_foldSlotFuel (fuel - 1)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__442), live))) (B_dData_dTuple_dOps.v_firstOf dtb__442))
  | _ -> failwith "DT: impossible branch"
)))

# 536 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSlotRoundTrips = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_foldSlotFuel ((B_dData_dList.v_length instrs) + 1)) Core.C_List_Nil) instrs))

# 940 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_filterInts = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__443, dtb__444) -> (if ((v_memIntList dtb__443) mc0) then ((v_filterInts mc0) dtb__444) else (Core.C_List__x58__x58_ (dtb__443, ((v_filterInts mc0) dtb__444))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 945 "app/Vuna/Target/Native/Regs.vuna"
let v_writesRegIn = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) false) instrs))

# 420 "app/Vuna/Target/Native/Regs.vuna"
let v_identityArgRepsAll = (fun (scalarOffs : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let safe = (Core.v_not (v_hasRepMov instrs)) in ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2) -> (if safe then (Core.v_not ((v_writesRegIn (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) instrs)) else false))) ((v_argBindReps scalarOffs) instrs))))

# 414 "app/Vuna/Target/Native/Regs.vuna"
let v_identityArgReps = (fun (scalarOffs : int Core.t_List) (carried : int Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Reg) B_dData_dTuple.t_Tuple2) -> ((v_memIntList (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) carried))) ((v_identityArgRepsAll scalarOffs) instrs)))

# 430 "app/Vuna/Target/Native/Regs.vuna"
let v_promoteLoops = (fun (slotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let scalarOffs = ((B_dData_dList.v_map (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> (v_isScalarCls (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) slotCls)) in (if (Core.v_not ((Vuna_dTarget_dNative_dLive.v_frameReused false) instrs)) then (let identity = ((v_identityArgRepsAll scalarOffs) instrs) in (let identityOffs = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) identity) in (let scores = (v_slotScoresOf instrs) in (let candidates = ((B_dData_dList.v_filter (fun (off : int) -> (if (Core.v_not ((v_memIntList off) identityOffs)) then (((v_slotScoreOf scores) off) >= v_straightPromoteMin) else false))) scalarOffs) in (let top = (((v_pickTop v_maxPromoted) candidates) scores) in (let rest = ((v_filterInts top) candidates) in (let extraRegs = ((B_dData_dList.v_take v_maxExtraPromoted) ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((v_writesRegIn r) instrs)))) v_extraPromotableRegs)) in (let extra = (((v_pickTop (B_dData_dList.v_length extraRegs)) rest) scores) in (let reps = ((B_dData_dList.v_append identity) ((B_dData_dList.v_append ((B_dData_dList.v_zip top) v_promotableRegs)) ((B_dData_dList.v_zip extra) extraRegs))) in (let saved = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_zip top) v_promotableRegs)) in (let saveBytes = ((bi_natMul 8 (B_dData_dList.v_length saved)) + (if (v_odd (B_dData_dList.v_length saved)) then 8 else 0)) in (let body0 = ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mapValueOperands (v_substOperand reps)) i))) instrs) in (let body1 = (if (saveBytes = 0) then body0 else ((v_shiftPositiveOffsets saveBytes) body0)) in (let body = (v_raxChainPass (v_scratchFoldPass body1)) in { f_RegPlan_rpBody = ((v_restoreTailJumps saved) body); f_RegPlan_rpSaved = saved })))))))))))))) else (let carried = (Vuna_dTarget_dNative_dLive.v_loopCarriedSlots instrs) in (let identity = (((v_identityArgReps scalarOffs) carried) instrs) in (let identityOffs = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) identity) in (let scores = (v_slotScoresOf instrs) in (let candidates = ((B_dData_dList.v_filter (fun (off : int) -> (if ((v_memIntList off) carried) then (Core.v_not ((v_memIntList off) identityOffs)) else false))) scalarOffs) in (let top = (((v_pickTop v_maxPromoted) candidates) scores) in (let rest = ((v_filterInts top) candidates) in (let extraRegs = ((B_dData_dList.v_take v_maxExtraPromoted) ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (Core.v_not ((v_writesRegIn r) instrs)))) v_extraPromotableRegs)) in (let extra = (((v_pickTop (B_dData_dList.v_length extraRegs)) rest) scores) in (let reps = ((B_dData_dList.v_append identity) ((B_dData_dList.v_append ((B_dData_dList.v_zip top) v_promotableRegs)) ((B_dData_dList.v_zip extra) extraRegs))) in (let saved = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_zip top) v_promotableRegs)) in (let saveBytes = ((bi_natMul 8 (B_dData_dList.v_length saved)) + (if (v_odd (B_dData_dList.v_length saved)) then 8 else 0)) in (let body0 = ((B_dData_dList.v_map (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mapValueOperands (v_substOperand reps)) i))) instrs) in (let body1 = (if (saveBytes = 0) then body0 else ((v_shiftPositiveOffsets saveBytes) body0)) in (let body2 = (v_hoistLoopConsts body1) in (let body3 = (v_retargetSetccPass body2) in (let body = (v_raxChainPass (v_scratchFoldPass body3)) in { f_RegPlan_rpBody = ((v_restoreTailJumps saved) body); f_RegPlan_rpSaved = saved }))))))))))))))))))))

# 967 "app/Vuna/Target/Native/Regs.vuna"
let v_dispAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__445, dtb__446) -> (match dtb__445 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__447, dtb__448) -> (match dtb__447 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__449) -> (match dtb__448 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__450) -> (match dtb__446 with
  | Core.C_List__x58__x58_ (dtb__451, dtb__452) -> (match dtb__451 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__453, dtb__454) -> (if (dtb__453 = "ja") then (match dtb__452 with
  | Core.C_List__x58__x58_ (dtb__455, dtb__456) -> (match dtb__455 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILea (dtb__457, dtb__458) -> (match dtb__456 with
  | Core.C_List__x58__x58_ (dtb__459, dtb__460) -> (match dtb__459 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__461) -> (match dtb__461 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__462, dtb__463, dtb__464) -> (if (dtb__464 = 8) then (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__457) dtb__462) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__449) dtb__463) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_ThrDisp_tdReg = dtb__449; f_ThrDisp_tdHi = dtb__450; f_ThrDisp_tdFall = dtb__454; f_ThrDisp_tdTable = dtb__458 })) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 972 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectDisps = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__465, dtb__466) -> (match dtb__465 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__467) -> (match (v_dispAt dtb__466) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__468) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__467; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__468 }, (v_collectDisps dtb__466)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectDisps dtb__466)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectDisps dtb__466)
)
  | _ -> failwith "DT: impossible branch"
))

# 983 "app/Vuna/Target/Native/Regs.vuna"
let rec v_tableArms = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__469, dtb__470) -> (match dtb__469 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__471) -> (match (v_tableArms dtb__470) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__471, dtb__472))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__471, Core.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__473) -> (v_tableArms dtb__470)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 991 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_collectTables = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__474, dtb__475) -> (match dtb__474 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__476) -> (match (v_tableArms dtb__475) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__477) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__476; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__477 }, (v_collectTables dtb__475)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectTables dtb__475)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_collectTables dtb__475)
)
  | _ -> failwith "DT: impossible branch"
))

# 1007 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupDisp = (fun (mc0 : string) (mc1 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__478, dtb__479) -> (match dtb__478 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__480; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__481 } -> (if (mc0 = dtb__480) then (B_dData_dMaybe.C_Maybe_Just (dtb__481)) else ((v_lookupDisp mc0) dtb__479))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1001 "app/Vuna/Target/Native/Regs.vuna"
let v_isDispLabel = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (l : string) -> (match ((v_lookupDisp l) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__482) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1011 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupGuard = (fun (mc0 : string) (mc1 : t_ThrGuard Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__483, dtb__484) -> (if (mc0 = (dtb__483).f_ThrGuard_tgLabel) then (B_dData_dMaybe.C_Maybe_Just (dtb__483)) else ((v_lookupGuard mc0) dtb__484))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1029 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTest = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__485, dtb__486) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__487, dtb__488) -> true
  | _ -> false
))

# 1018 "app/Vuna/Target/Native/Regs.vuna"
let rec v_collectGuards = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__489, dtb__490) -> (match dtb__489 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__491) -> (let nd_uscrut5 = dtb__490 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__492, dtb__493) -> (match dtb__493 with
  | Core.C_List__x58__x58_ (dtb__494, dtb__495) -> (match dtb__494 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__496, dtb__497) -> (if (v_guardTest dtb__492) then (Core.C_List__x58__x58_ ({ f_ThrGuard_tgLabel = dtb__491; f_ThrGuard_tgTest = dtb__492; f_ThrGuard_tgCc = dtb__496; f_ThrGuard_tgTarget = dtb__497 }, (v_collectGuards dtb__495))) else (v_collectGuards dtb__490))
  | _ -> (v_collectGuards dtb__490)
)
  | _ -> (v_collectGuards dtb__490)
)
  | _ -> (v_collectGuards dtb__490)
))
  | _ -> (v_collectGuards dtb__490)
)
  | _ -> failwith "DT: impossible branch"
))

# 1034 "app/Vuna/Target/Native/Regs.vuna"
let v_invertJcc = (fun (mc0 : string) -> (if (mc0 = "jg") then (B_dData_dMaybe.C_Maybe_Just ("jle")) else (if (mc0 = "jle") then (B_dData_dMaybe.C_Maybe_Just ("jg")) else (if (mc0 = "jge") then (B_dData_dMaybe.C_Maybe_Just ("jl")) else (if (mc0 = "jl") then (B_dData_dMaybe.C_Maybe_Just ("jge")) else (if (mc0 = "ja") then (B_dData_dMaybe.C_Maybe_Just ("jbe")) else (if (mc0 = "jbe") then (B_dData_dMaybe.C_Maybe_Just ("ja")) else (if (mc0 = "jae") then (B_dData_dMaybe.C_Maybe_Just ("jb")) else (if (mc0 = "jb") then (B_dData_dMaybe.C_Maybe_Just ("jae")) else (if (mc0 = "je") then (B_dData_dMaybe.C_Maybe_Just ("jne")) else (if (mc0 = "jne") then (B_dData_dMaybe.C_Maybe_Just ("je")) else (if (mc0 = "jz") then (B_dData_dMaybe.C_Maybe_Just ("jnz")) else (if (mc0 = "jnz") then (B_dData_dMaybe.C_Maybe_Just ("jz")) else (if (mc0 = "js") then (B_dData_dMaybe.C_Maybe_Just ("jns")) else (if (mc0 = "jns") then (B_dData_dMaybe.C_Maybe_Just ("js")) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))

# 1052 "app/Vuna/Target/Native/Regs.vuna"
let v_fallLabelOf = (fun (g : t_ThrGuard) -> ((g).f_ThrGuard_tgLabel ^ "x"))

# 1056 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_insertFallLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__498, dtb__499) -> (match dtb__498 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__500, dtb__501) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__500, dtb__501)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (mc0)), dtb__499))))
  | _ -> (Core.C_List__x58__x58_ (dtb__498, ((v_insertFallLabel mc0) dtb__499)))
)
  | _ -> failwith "DT: impossible branch"
))

# 1061 "app/Vuna/Target/Native/Regs.vuna"
let v_addFallLabelToBlock = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__502, dtb__503) -> (match dtb__502 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__504) -> (match ((v_lookupGuard dtb__504) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__504)), ((v_insertFallLabel (dtb__504 ^ "x")) dtb__503)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__504)), dtb__503))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
)
  | _ -> mc1
))

# 1072 "app/Vuna/Target/Native/Regs.vuna"
let rec v_splitGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc0)
  | Core.C_List__x58__x58_ (dtb__506, dtb__507) -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__506, Core.C_List_Nil))) dtb__507)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dList.v_reverse (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0)))
  | Core.C_List__x58__x58_ (dtb__508, dtb__509) -> (match dtb__508 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__510) -> (((v_splitGo (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc1), mc0))) (Core.C_List__x58__x58_ (dtb__508, Core.C_List_Nil))) dtb__509)
  | _ -> (((v_splitGo mc0) (Core.C_List__x58__x58_ (dtb__508, mc1))) dtb__509)
)
  | _ -> failwith "DT: impossible branch"
)
))

# 1069 "app/Vuna/Target/Native/Regs.vuna"
let v_splitBlocks = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_splitGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1104 "app/Vuna/Target/Native/Regs.vuna"
let rec v_hasLabelInstrs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__511, dtb__512) -> (match dtb__511 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__513) -> true
  | _ -> (v_hasLabelInstrs dtb__512)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1101 "app/Vuna/Target/Native/Regs.vuna"
let v_termAt = (fun (acc : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasLabelInstrs rest) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u1 = i; B_dData_dTuple.f_Tuple3_t3_u2 = rest }))))

# 1085 "app/Vuna/Target/Native/Regs.vuna"
let rec v_splitTermGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__514, dtb__515) -> (match dtb__514 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__516) -> (((v_termAt mc0) dtb__514) dtb__515)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__517) -> (((v_termAt mc0) dtb__514) dtb__515)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> (((v_termAt mc0) dtb__514) dtb__515)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__518) -> (((v_termAt mc0) dtb__514) dtb__515)
  | _ -> ((v_splitTermGo (Core.C_List__x58__x58_ (dtb__514, mc0))) dtb__515)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1082 "app/Vuna/Target/Native/Regs.vuna"
let v_splitTerm = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_splitTermGo Core.C_List_Nil) instrs))

# 1111 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lastWriteTo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__519, dtb__520) -> (match dtb__519 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__521; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__522 } -> (match ((v_lastWriteTo mc0) dtb__520) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__523) -> (B_dData_dMaybe.C_Maybe_Just (dtb__523))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg mc0) dtb__522) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__521; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__522 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1118 "app/Vuna/Target/Native/Regs.vuna"
let rec v_readsAfterIndex = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : int) (mc2 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__524, dtb__525) -> (match dtb__524 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__526; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__527 } -> (if (if (dtb__526 > mc1) then ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg mc0) dtb__527) else false) then true else (((v_readsAfterIndex mc0) mc1) dtb__525))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1123 "app/Vuna/Target/Native/Regs.vuna"
let v_constAt = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__528) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__528) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__529, dtb__530) -> (match dtb__529 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__531) -> (match dtb__530 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__532) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__531) r) then (Core.v_not (((v_readsAfterIndex r) idx) (v_indexInstrs pre))) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__532)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> failwith "DT: impossible branch"
))

# 1136 "app/Vuna/Target/Native/Regs.vuna"
let v_dropConstWrite = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i)))) false) pre) then pre else ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (Core.v_not ((Vuna_dTarget_dNative_dSelect.v_instrWritesReg r) i)))) pre)))

# 1146 "app/Vuna/Target/Native/Regs.vuna"
let rec v_memReg = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__533, dtb__534) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__533) then true else ((v_memReg mc0) dtb__534))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1150 "app/Vuna/Target/Native/Regs.vuna"
let v_countReadsOf = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) i))) instrs)))

# 1153 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTestInstr = (fun (g : t_ThrGuard) -> (g).f_ThrGuard_tgTest)

# 1156 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTargetLabel = (fun (g : t_ThrGuard) -> (g).f_ThrGuard_tgTarget)

# 1162 "app/Vuna/Target/Native/Regs.vuna"
let v_guardReads = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (guards : t_ThrGuard Core.t_List) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (g : t_ThrGuard) -> (if ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (v_guardTestInstr g)) then ((v_isDispLabel disps) (v_guardTargetLabel g)) else false))) guards)))

# 1173 "app/Vuna/Target/Native/Regs.vuna"
let v_dispReg = (fun (d : t_ThrDisp) -> (d).f_ThrDisp_tdReg)

# 1176 "app/Vuna/Target/Native/Regs.vuna"
let v_dispRegOf = (fun (p : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2) -> (v_dispReg (B_dData_dTuple_dOps.v_secondOf p)))

# 1159 "app/Vuna/Target/Native/Regs.vuna"
let v_dispsOn = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (p : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg (v_dispRegOf p)) r))) disps)))

# 1167 "app/Vuna/Target/Native/Regs.vuna"
let v_safeStateWrites = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let allowed = ((2 * ((v_dispsOn r) disps)) + (((v_guardReads r) guards) disps)) in (if (allowed > 0) then (((v_countReadsOf r) instrs) = allowed) else false)))

# 1183 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_uniqRegs = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__535, dtb__536) -> (if ((v_memReg dtb__535) dtb__536) then (v_uniqRegs dtb__536) else (Core.C_List__x58__x58_ (dtb__535, (v_uniqRegs dtb__536))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1179 "app/Vuna/Target/Native/Regs.vuna"
let v_deadStateRegs = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_uniqRegs ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((((v_safeStateWrites r) disps) guards) instrs))) ((B_dData_dList.v_map v_dispRegOf) disps))))

# 1187 "app/Vuna/Target/Native/Regs.vuna"
let rec v_nthOpt = (fun (n : int) (xs : string Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__537, dtb__538) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__537)) else ((v_nthOpt (n - 1)) dtb__538))
  | _ -> failwith "DT: impossible branch"
)))

# 1208 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lookupArms = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__539, dtb__540) -> (match dtb__539 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__541; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__542 } -> (if (mc0 = dtb__541) then (B_dData_dMaybe.C_Maybe_Just (dtb__542)) else ((v_lookupArms mc0) dtb__540))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1196 "app/Vuna/Target/Native/Regs.vuna"
let v_targetOfConst = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (k : int) -> (if (if (k < 0) then true else (k > (d).f_ThrDisp_tdHi)) then (d).f_ThrDisp_tdFall else (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (match ((v_nthOpt k) dtb__543) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> dtb__544
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (d).f_ThrDisp_tdFall
  | _ -> failwith "DT: impossible branch"
)))

# 1251 "app/Vuna/Target/Native/Regs.vuna"
let v_isQuadOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__545) -> (dtb__545 = mc0)
  | _ -> false
))

# 1248 "app/Vuna/Target/Native/Regs.vuna"
let v_quadRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (B_dData_dList.v_length ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_isQuadOf lbl) i))) instrs)))

# 1282 "app/Vuna/Target/Native/Regs.vuna"
let rec v_lastInstr = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__546, dtb__547) -> (match dtb__547 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__546))
  | _ -> (v_lastInstr dtb__547)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1271 "app/Vuna/Target/Native/Regs.vuna"
let v_fastGuardOnTest = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (guard).f_ThrGuard_tgTest with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__548, dtb__549) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__548) dtb__549) then ((guard).f_ThrGuard_tgCc = "jg") else false) then (let nd_uscrut4 = (v_lastInstr pre) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> (match dtb__550 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__551, dtb__552, dtb__553) -> (if (dtb__551 = "sub") then (match dtb__553 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__554) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__552) dtb__548) then (dtb__554 >= 1) else false)
  | _ -> false
) else false)
  | _ -> false
)
  | _ -> false
)) else false)
  | _ -> false
))

# 1265 "app/Vuna/Target/Native/Regs.vuna"
let v_fastGuardEdge = (fun (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (arm : string) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) -> (if (if ((v_fastGuardOnTest guard) pre) then ((v_memStr arm) safeArms) else false) then ((v_memStr (guard).f_ThrGuard_tgTarget) safeDisps) else false))

# 1289 "app/Vuna/Target/Native/Regs.vuna"
let v_nextBlockLabel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__555, dtb__556) -> (let nd_uscrut4 = dtb__555 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__557, dtb__558) -> (match dtb__557 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__559) -> (B_dData_dMaybe.C_Maybe_Just (dtb__559))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 1305 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldConstCopies = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__560, dtb__561) -> (let nd_uscrut4 = dtb__560 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__562, dtb__563) -> (match dtb__562 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__564) -> (match dtb__564 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__563 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__565) -> (let nd_uscrut9 = dtb__561 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__566, dtb__567) -> (match dtb__566 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__568, dtb__569) -> (match dtb__568 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__570) -> (match dtb__569 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__571) -> (match dtb__571 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (if (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__570) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__567) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__570)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__565)))), (v_foldConstCopies dtb__567))) else (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561))))
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__560, (v_foldConstCopies dtb__561)))
))
  | _ -> failwith "DT: impossible branch"
))

# 1354 "app/Vuna/Target/Native/Regs.vuna"
let rec v_matchSel = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__572, dtb__573) -> (match dtb__572 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__574, dtb__575) -> (match dtb__574 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__576) -> (match dtb__576 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__573 with
  | Core.C_List__x58__x58_ (dtb__577, dtb__578) -> (match dtb__577 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__579, dtb__580) -> (match dtb__578 with
  | Core.C_List__x58__x58_ (dtb__581, dtb__582) -> (match dtb__581 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__583, dtb__584) -> (match dtb__583 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__585) -> (match dtb__585 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__582 with
  | Core.C_List__x58__x58_ (dtb__586, dtb__587) -> (match dtb__586 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__588) -> (match dtb__587 with
  | Core.C_List__x58__x58_ (dtb__589, dtb__590) -> (match dtb__589 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__591, dtb__592) -> (match dtb__591 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__593) -> (match dtb__592 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__594) -> (match dtb__594 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if (dtb__580 = dtb__588) then (B_dData_dMaybe.C_Maybe_Just ({ f_SelMatch_smMiddle = Core.C_List_Nil; f_SelMatch_smBound = dtb__575; f_SelMatch_smCc = dtb__579; f_SelMatch_smLabel = dtb__580; f_SelMatch_smSlow = dtb__584; f_SelMatch_smDst = dtb__593; f_SelMatch_smAfter = dtb__590 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (let nd_uscrut29 = dtb__572 in (match nd_uscrut29 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__595, dtb__596, dtb__597) -> (match dtb__596 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__597) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__598) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__598 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__598).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut28 = dtb__572 in (match nd_uscrut28 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__599, dtb__600, dtb__601) -> (match dtb__600 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__601) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__602) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__602 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__602).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut27 = dtb__572 in (match nd_uscrut27 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__603, dtb__604, dtb__605) -> (match dtb__604 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__605) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__606) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__606 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__606).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut25 = dtb__572 in (match nd_uscrut25 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__607, dtb__608, dtb__609) -> (match dtb__608 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__609) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__610) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__610 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__610).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut22 = dtb__572 in (match nd_uscrut22 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__611, dtb__612, dtb__613) -> (match dtb__612 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__613) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__614 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__614).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut21 = dtb__572 in (match nd_uscrut21 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__615, dtb__616, dtb__617) -> (match dtb__616 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__617) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__618 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__618).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__572 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__619, dtb__620, dtb__621) -> (match dtb__620 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__621) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__622) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__622 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__622).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut18 = dtb__572 in (match nd_uscrut18 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__623, dtb__624, dtb__625) -> (match dtb__624 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__625) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__626) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__626 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__626).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut17 = dtb__572 in (match nd_uscrut17 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__627, dtb__628, dtb__629) -> (match dtb__628 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__629) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__630) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__630 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__630).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut15 = dtb__572 in (match nd_uscrut15 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__631, dtb__632, dtb__633) -> (match dtb__632 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__633) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__634) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__634 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__634).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut12 = dtb__572 in (match nd_uscrut12 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__635, dtb__636, dtb__637) -> (match dtb__636 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__637) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__638) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__638 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__638).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut10 = dtb__572 in (match nd_uscrut10 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__639, dtb__640, dtb__641) -> (match dtb__640 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__641) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__642) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__642 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__642).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__572 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__643, dtb__644, dtb__645) -> (match dtb__644 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__645) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__646) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__646 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__646).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut7 = dtb__572 in (match nd_uscrut7 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__647, dtb__648, dtb__649) -> (match dtb__648 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__649) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__650) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__650 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__650).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut6 = dtb__572 in (match nd_uscrut6 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__651, dtb__652, dtb__653) -> (match dtb__652 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__653) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__654) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__654 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__654).f_SelMatch_smMiddle)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
)
  | _ -> (let nd_uscrut4 = dtb__572 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__655, dtb__656, dtb__657) -> (match dtb__656 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) dtb__657) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_matchSel dtb__573) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__658) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__658 with f_SelMatch_smMiddle = (Core.C_List__x58__x58_ (dtb__572, (dtb__658).f_SelMatch_smMiddle)) }))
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

# 1372 "app/Vuna/Target/Native/Regs.vuna"
let v_refOf = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__659, dtb__660) -> (if (dtb__660 = mc0) then 1 else 0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__661) -> (if (dtb__661 = mc0) then 1 else 0)
  | _ -> 0
))

# 1369 "app/Vuna/Target/Native/Regs.vuna"
let v_labelRefCount = (fun (lbl : string) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (acc + ((v_refOf lbl) i)))) 0) instrs))

# 1255 "app/Vuna/Target/Native/Regs.vuna"
let v_safeArmLabels = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_filter (fun (l : string) -> (if (((v_labelRefCount l) instrs) = 0) then (((v_quadRefCount l) instrs) = 1) else false))) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) tables)))

# 1403 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSelectLift = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (mc0, dtb__662))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1407 "app/Vuna/Target/Native/Regs.vuna"
let v_selectOk = (fun (whole : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (if (if (if (if (if (if (if (if (v_isChainDstReg (m).f_SelMatch_smDst) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg a) Vuna_dTarget_dNative_dModel.C_Reg_Rax)) else false) then (Core.v_not ((v_touchesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smMiddle)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smBound)) else false) then (Core.v_not ((v_operandUsesReg (m).f_SelMatch_smDst) (m).f_SelMatch_smSlow)) else false) then (Core.v_not ((v_operandUsesReg Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smSlow)) else false) then (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__663) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__664, dtb__665) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__666) -> true
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__667, dtb__668, dtb__669) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__670, dtb__671, dtb__672) -> false
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__673) -> false
  | _ -> failwith "DT: impossible branch"
) else false) then (((v_labelRefCount (m).f_SelMatch_smLabel) whole) = 1) else false) then ((Vuna_dTarget_dNative_dSelect.v_regFreeAhead Vuna_dTarget_dNative_dModel.C_Reg_Rax) (m).f_SelMatch_smAfter) else false))

# 1431 "app/Vuna/Target/Native/Regs.vuna"
let v_selectEmit = (fun (a : Vuna_dTarget_dNative_dModel.t_Reg) (m : t_SelMatch) -> (let init = (if ((Vuna_dTarget_dNative_dAbi.v_sameReg a) (m).f_SelMatch_smDst) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (a)))), Core.C_List_Nil))) in (let middle = ((B_dData_dList.v_map (v_retargetRax (m).f_SelMatch_smDst)) (m).f_SelMatch_smMiddle) in (let cmp = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmp ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smBound)), Core.C_List_Nil)) in (match (m).f_SelMatch_smSlow with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__674) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__675, dtb__676) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ((m).f_SelMatch_smCc, (m).f_SelMatch_smDst, (m).f_SelMatch_smSlow)), Core.C_List_Nil)))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__677) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemX (dtb__678, dtb__679, dtb__680) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMemS (dtb__681, dtb__682, dtb__683) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | Vuna_dTarget_dNative_dModel.C_Operand_OpRip (dtb__684) -> ((B_dData_dList.v_append init) ((B_dData_dList.v_append middle) ((B_dData_dList.v_append cmp) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((m).f_SelMatch_smCc, (m).f_SelMatch_smLabel)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpReg ((m).f_SelMatch_smDst)), (m).f_SelMatch_smSlow)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILabel ((m).f_SelMatch_smLabel)), Core.C_List_Nil)))))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1389 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectOnce = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__685, dtb__686) -> (let nd_uscrut5 = dtb__685 in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__687, dtb__688) -> (match dtb__687 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__689) -> (match dtb__689 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__688 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__690) -> (match (v_matchSel dtb__686) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__691) -> (if (((v_selectOk mc0) dtb__690) dtb__691) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((v_selectEmit dtb__690) dtb__691)) (dtb__691).f_SelMatch_smAfter))) else ((v_foldSelectLift dtb__685) ((v_foldSelectOnce mc0) dtb__686)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldSelectLift dtb__685) ((v_foldSelectOnce mc0) dtb__686))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldSelectLift dtb__685) ((v_foldSelectOnce mc0) dtb__686))
)
  | _ -> ((v_foldSelectLift dtb__685) ((v_foldSelectOnce mc0) dtb__686))
)
  | _ -> ((v_foldSelectLift dtb__685) ((v_foldSelectOnce mc0) dtb__686))
)
  | _ -> ((v_foldSelectLift dtb__685) ((v_foldSelectOnce mc0) dtb__686))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1380 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldSelectFuel = (fun (fuel : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (match ((v_foldSelectOnce instrs) instrs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__692) -> ((v_foldSelectFuel (fuel - 1)) dtb__692)
  | _ -> failwith "DT: impossible branch"
)))

# 1377 "app/Vuna/Target/Native/Regs.vuna"
let v_foldSelectPass = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_foldSelectFuel ((B_dData_dList.v_length instrs) + 1)) instrs))

# 1464 "app/Vuna/Target/Native/Regs.vuna"
let v_guardThreshold = (fun (g : t_ThrGuard) -> (if ((g).f_ThrGuard_tgCc = "jg") then (let nd_uscrut1 = (g).f_ThrGuard_tgTest in (match nd_uscrut1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__693, dtb__694) -> (match dtb__693 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__695) -> (match dtb__694 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__696) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__695; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__696 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__697, dtb__698) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__697) dtb__698) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__697; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))

# 1522 "app/Vuna/Target/Native/Regs.vuna"
let v_rotatedEdge = (fun (g0 : t_ThrGuard) (g1 : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_invertJcc (g0).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__699) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) (Core.C_List__x58__x58_ ((g1).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ((g1).f_ThrGuard_tgCc, (g1).f_ThrGuard_tgTarget)), (Core.C_List__x58__x58_ ((g0).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__699, (v_fallLabelOf g0))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((v_fallLabelOf g1))), Core.C_List_Nil)))))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1503 "app/Vuna/Target/Native/Regs.vuna"
let v_rotatedBlock = (fun (g0 : t_ThrGuard) (guards : t_ThrGuard Core.t_List) (_u : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (_u : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match (v_guardThreshold g0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__700) -> (let r0 = (B_dData_dTuple_dOps.v_firstOf dtb__700) in (let k0 = (B_dData_dTuple_dOps.v_secondOf dtb__700) in (match ((v_lookupGuard (g0).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__701) -> (match (v_guardThreshold dtb__701) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__702) -> (let r1 = (B_dData_dTuple_dOps.v_firstOf dtb__702) in (let k1 = (B_dData_dTuple_dOps.v_secondOf dtb__702) in (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg r0) r1) then (k0 < k1) else false) then (((v_rotatedEdge g0) dtb__701) pre) else B_dData_dMaybe.C_Maybe_Nothing)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1549 "app/Vuna/Target/Native/Regs.vuna"
let v_jccHoldsSigned = (fun (mc0 : string) (mc1 : int) (mc2 : int) -> (if (mc0 = "jg") then (B_dData_dMaybe.C_Maybe_Just ((mc1 > mc2))) else (if (mc0 = "jge") then (B_dData_dMaybe.C_Maybe_Just ((mc1 >= mc2))) else (if (mc0 = "jl") then (B_dData_dMaybe.C_Maybe_Just ((mc1 < mc2))) else (if (mc0 = "jle") then (B_dData_dMaybe.C_Maybe_Just ((mc1 <= mc2))) else (if (mc0 = "je") then (B_dData_dMaybe.C_Maybe_Just ((mc1 = mc2))) else (if (mc0 = "jz") then (B_dData_dMaybe.C_Maybe_Just ((mc1 = mc2))) else (if (mc0 = "jne") then (B_dData_dMaybe.C_Maybe_Just ((Core.v_not (mc1 = mc2)))) else (if (mc0 = "jnz") then (B_dData_dMaybe.C_Maybe_Just ((Core.v_not (mc1 = mc2)))) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 1531 "app/Vuna/Target/Native/Regs.vuna"
let v_guardOutcome = (fun (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (let nd_uscrut2 = (g).f_ThrGuard_tgTest in (match nd_uscrut2 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__703, dtb__704) -> (match dtb__703 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__705) -> (match dtb__704 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__706) -> (match ((v_constAt dtb__705) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__707) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__707) dtb__706)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__708, dtb__709) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__708) dtb__709) then (match ((v_constAt dtb__708) pre) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (((v_jccHoldsSigned (g).f_ThrGuard_tgCc) dtb__710) 0)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1563 "app/Vuna/Target/Native/Regs.vuna"
let rec v_resolveGuardEdge = (fun (guards : t_ThrGuard Core.t_List) (fuel : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (g : t_ThrGuard) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_guardOutcome pre) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__711) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((if dtb__711 then (g).f_ThrGuard_tgTarget else (v_fallLabelOf g)))), Core.C_List_Nil)); B_dData_dTuple.f_Tuple2_t2_u1 = true }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_invertJcc (g).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__712) -> (match ((v_lookupGuard (g).f_ThrGuard_tgTarget) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__713) -> (match ((((v_resolveGuardEdge guards) (fuel - 1)) pre) dtb__713) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__714) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__712, (v_fallLabelOf g))), (B_dData_dTuple_dOps.v_firstOf dtb__714))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__714) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((g).f_ThrGuard_tgTest, (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__712, (v_fallLabelOf g))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp ((g).f_ThrGuard_tgTarget)), Core.C_List_Nil)))))); B_dData_dTuple.f_Tuple2_t2_u1 = false }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1591 "app/Vuna/Target/Native/Regs.vuna"
let rec v_dropLastJmp = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__715, dtb__716) -> (match dtb__716 with
  | Core.C_List_Nil -> (match dtb__715 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__717) -> (if (dtb__717 = mc0) then (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> (match ((v_dropLastJmp mc0) dtb__716) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__718) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__715, dtb__718))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
))

# 1582 "app/Vuna/Target/Native/Regs.vuna"
let v_trimFallthrough = (fun (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match (v_nextBlockLabel rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__719) -> (match ((v_dropLastJmp dtb__719) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> dtb__720
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | _ -> failwith "DT: impossible branch"
))

# 1484 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlock = (fun (guards : t_ThrGuard Core.t_List) (i : int) (b : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut4 = (v_splitTerm b) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> (match dtb__721 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__722; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__723; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__724 } -> (match dtb__723 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__725) -> (match ((v_lookupGuard dtb__725) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__726) -> (match (((((v_rotatedBlock dtb__726) guards) i) dtb__722) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__727) -> dtb__727
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_resolveGuardEdge guards) 8) dtb__722) dtb__726) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__728) -> (if (B_dData_dTuple_dOps.v_secondOf dtb__728) then ((v_trimFallthrough rest) ((B_dData_dList.v_append dtb__722) (B_dData_dTuple_dOps.v_firstOf dtb__728))) else b)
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

# 1479 "app/Vuna/Target/Native/Regs.vuna"
let rec v_rotateGuardBlocksGo = (fun (mc0 : t_ThrGuard Core.t_List) (mc1 : int) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__729, dtb__730) -> ((B_dData_dList.v_append ((((v_rotateGuardBlock mc0) mc1) dtb__729) dtb__730)) (((v_rotateGuardBlocksGo mc0) (mc1 + 1)) dtb__730))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1476 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateGuardBlocks = (fun (guards : t_ThrGuard Core.t_List) (blocks : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (((v_rotateGuardBlocksGo guards) 0) blocks))

# 1631 "app/Vuna/Target/Native/Regs.vuna"
let v_selfBodySub = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__731, dtb__732) -> (match dtb__731 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__733) -> (if (v_straightBetween dtb__732) then (let nd_uscrut5 = (v_lastInstr dtb__732) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__734) -> (match dtb__734 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__735, dtb__736, dtb__737) -> (if (dtb__735 = "sub") then (match dtb__737 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__738) -> (if (dtb__738 >= 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__736; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__738 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (dtb__735 = "add") then (match dtb__737 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__739) -> (if (dtb__739 <= (0 - 1)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__736; B_dData_dTuple.f_Tuple2_t2_u1 = (0 - dtb__739) })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1643 "app/Vuna/Target/Native/Regs.vuna"
let v_selfGuard = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__740, dtb__741) -> (match dtb__740 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__742) -> (match dtb__741 with
  | Core.C_List__x58__x58_ (dtb__743, dtb__744) -> (match dtb__743 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__745, dtb__746) -> (match dtb__744 with
  | Core.C_List__x58__x58_ (dtb__747, dtb__748) -> (match dtb__747 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__749, dtb__750) -> (match dtb__748 with
  | Core.C_List_Nil -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__745) dtb__746) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__745; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__749; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__750 })) else B_dData_dMaybe.C_Maybe_Nothing)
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

# 1613 "app/Vuna/Target/Native/Regs.vuna"
let rec v_rotateSelfBlocks = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__751, dtb__752) -> (match dtb__752 with
  | Core.C_List__x58__x58_ (dtb__753, dtb__754) -> (match (v_selfBodySub dtb__751) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__755) -> (let nd_uscrut9 = (v_selfGuard dtb__753) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__751) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__753, dtb__754))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__756) -> (match dtb__756 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__757; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__758; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__759 } -> (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg (B_dData_dTuple_dOps.v_firstOf dtb__755)) dtb__757) then ((B_dData_dTuple_dOps.v_secondOf dtb__755) >= 1) else false) then (dtb__758 = "jg") else false) then ((B_dData_dList.v_append dtb__751) ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("jg", dtb__759)), Core.C_List_Nil))) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__753, dtb__754))))) else ((B_dData_dList.v_append dtb__751) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__753, dtb__754)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_append dtb__751) (v_rotateSelfBlocks (Core.C_List__x58__x58_ (dtb__753, dtb__754))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> dtb__751
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1610 "app/Vuna/Target/Native/Regs.vuna"
let v_rotateSelfLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (v_rotateSelfBlocks (v_splitBlocks instrs)))

# 1669 "app/Vuna/Target/Native/Regs.vuna"
let v_flagCandidateRegs = (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rbx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R12, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R13, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R14, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R15, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rsi, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rdx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_Rcx, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R8, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R9, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R10, (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dModel.C_Reg_R11, Core.C_List_Nil))))))))))))))))))))))))))

# 1675 "app/Vuna/Target/Native/Regs.vuna"
let v_isCallLike = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISyscall -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICallReg (dtb__760) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__761) -> true
  | _ -> false
))

# 1672 "app/Vuna/Target/Native/Regs.vuna"
let v_hasCallLike = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if acc then true else (v_isCallLike i)))) false) instrs))

# 1700 "app/Vuna/Target/Native/Regs.vuna"
let v_guardTestAt = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__762, dtb__763) -> (match dtb__762 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__764) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__764) mc0)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__765, dtb__766) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__765) mc0) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__766) mc0) else false)
  | _ -> false
))

# 1711 "app/Vuna/Target/Native/Regs.vuna"
let v_refsLabel = (fun (mc0 : string) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__767, dtb__768) -> (dtb__768 = mc0)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__769) -> (dtb__769 = mc0)
  | _ -> false
))

# 1716 "app/Vuna/Target/Native/Regs.vuna"
let rec v_allBefore = (fun (mc0 : int) (mc1 : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__770, dtb__771) -> (match dtb__770 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__772; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__773 } -> (if (dtb__772 < mc0) then ((v_allBefore mc0) dtb__771) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1720 "app/Vuna/Target/Native/Regs.vuna"
let rec v_nthInstr = (fun (n : int) (xs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (n < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__774, dtb__775) -> (if (n = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__774)) else ((v_nthInstr (n - 1)) dtb__775))
  | _ -> failwith "DT: impossible branch"
)))

# 1705 "app/Vuna/Target/Native/Regs.vuna"
let v_labelBefore = (fun (idx : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (idx - 1)) instrs) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__776) -> (match dtb__776 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__777) -> (B_dData_dMaybe.C_Maybe_Just (dtb__777))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 1681 "app/Vuna/Target/Native/Regs.vuna"
let v_flagRegDead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let reads = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (let nd_uscrut3 = reads in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__778, dtb__779) -> (match dtb__779 with
  | Core.C_List_Nil -> (let idx = (B_dData_dTuple_dOps.v_firstOf dtb__778) in (if ((v_guardTestAt r) (B_dData_dTuple_dOps.v_secondOf dtb__778)) then (match ((v_labelBefore idx) instrs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__780) -> (let refs = ((B_dData_dList.v_filter (fun (q : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((v_refsLabel dtb__780) (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))))) (v_indexInstrs instrs)) in ((v_allBefore (idx - 1)) refs))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false))
  | _ -> false
)
  | _ -> false
))))

# 1743 "app/Vuna/Target/Native/Regs.vuna"
let v_droppableWrite = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__781, dtb__782) -> (match dtb__781 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__783) -> (match dtb__782 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__784) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__783) mc0)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__785) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__783) mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 1729 "app/Vuna/Target/Native/Regs.vuna"
let v_writesAfterRead = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (r : Vuna_dTarget_dNative_dModel.t_Reg) -> (let idx = (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> ((Vuna_dTarget_dNative_dSelect.v_instrReadsReg r) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) (v_indexInstrs instrs)) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__786, dtb__787) -> (match dtb__787 with
  | Core.C_List_Nil -> (B_dData_dTuple_dOps.v_firstOf dtb__786)
  | _ -> (0 - 1)
)
  | _ -> (0 - 1)
)) in (if (idx < 0) then Core.C_List_Nil else ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) > idx) then ((v_droppableWrite r) (B_dData_dTuple_dOps.v_secondOf p)) else false))) (v_indexInstrs instrs))))))

# 1655 "app/Vuna/Target/Native/Regs.vuna"
let v_dropDeadFlagWrites = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (v_hasCallLike instrs) then instrs else (let dead = ((B_dData_dList.v_filter (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_flagRegDead instrs) r))) v_flagCandidateRegs) in (if ((B_dData_dList.v_length dead) = 0) then instrs else (let drop = ((B_dData_dList.v_concatMap (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) -> ((v_writesAfterRead instrs) r))) dead) in ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) ((B_dData_dList.v_filter (fun (p : (int, Vuna_dTarget_dNative_dModel.t_Instr) B_dData_dTuple.t_Tuple2) -> (Core.v_not ((v_memIndex (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))) drop)))) (v_indexInstrs instrs))))))))

# 1763 "app/Vuna/Target/Native/Regs.vuna"
let rec v_targetGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__788, dtb__789) -> (match dtb__788 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__790) -> (((v_targetGo (Core.C_List__x58__x58_ (dtb__790, mc0))) mc1) dtb__789)
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__791, dtb__792) -> (if (if ((v_memStr dtb__792) mc0) then (Core.v_not ((v_memStr dtb__792) mc1)) else false) then (((v_targetGo mc0) (Core.C_List__x58__x58_ (dtb__792, mc1))) dtb__789) else (((v_targetGo mc0) mc1) dtb__789))
  | _ -> (((v_targetGo mc0) mc1) dtb__789)
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1760 "app/Vuna/Target/Native/Regs.vuna"
let v_backwardJccTargets = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (((v_targetGo Core.C_List_Nil) Core.C_List_Nil) instrs))

# 1792 "app/Vuna/Target/Native/Regs.vuna"
let rec v_blockLength = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__793, dtb__794) -> (match dtb__793 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__795) -> 0
  | _ -> (1 + (v_blockLength dtb__794))
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1778 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_alignGo = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__796, dtb__797) -> (match dtb__796 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IAlign (dtb__798) -> (Core.C_List__x58__x58_ (dtb__796, (((v_alignGo true) mc1) dtb__797)))
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__799) -> (if (if (if (if ((v_memStr dtb__799) mc1) then (Core.v_not mc0) else false) then ((v_blockLength dtb__797) <= 16) else false) then ((v_blockLength dtb__797) > 0) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IAlign (4)), (Core.C_List__x58__x58_ (dtb__796, (((v_alignGo true) mc1) dtb__797))))) else (Core.C_List__x58__x58_ (dtb__796, (((v_alignGo false) mc1) dtb__797))))
  | _ -> (Core.C_List__x58__x58_ (dtb__796, (((v_alignGo false) mc1) dtb__797)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1754 "app/Vuna/Target/Native/Regs.vuna"
let v_alignSmallLoops = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let targets = (v_backwardJccTargets instrs) in (((v_alignGo false) targets) instrs)))

# 1827 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneArms = (fun (d : t_ThrDisp) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((v_lookupArms (d).f_ThrDisp_tdTable) tables) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__800) -> (let nd_uscrut4 = dtb__800 in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__801, dtb__802) -> (match dtb__802 with
  | Core.C_List__x58__x58_ (dtb__803, dtb__804) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__801; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__803 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1848 "app/Vuna/Target/Native/Regs.vuna"
let v_producer01 = (fun (i : int) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let nd_uscrut2 = ((v_nthInstr (i - 1)) pre) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__805) -> (match dtb__805 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__806, dtb__807, dtb__808) -> (if (dtb__806 = "xor") then (match dtb__807 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__808 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__809) -> (if (dtb__809 = 1) then (let nd_uscrut9 = ((v_nthInstr (i - 2)) pre) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__810) -> (match dtb__810 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ISetcc (dtb__811, dtb__812) -> (match dtb__812 with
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

# 1837 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneWrite = (fun (r : Vuna_dTarget_dNative_dModel.t_Reg) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match ((v_lastWriteTo r) (v_indexInstrs pre)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__813) -> (let i = (B_dData_dTuple_dOps.v_firstOf dtb__813) in (let nd_uscrut5 = (B_dData_dTuple_dOps.v_secondOf dtb__813) in (match nd_uscrut5 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__814, dtb__815) -> (match dtb__814 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__816) -> (match dtb__815 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__817) -> (match dtb__817 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__816) r) then ((v_producer01 i) pre) else false)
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

# 1806 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroOneEdge = (fun (d : t_ThrDisp) (guard : t_ThrGuard) (pre : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (if (Core.v_not ((v_zeroOneWrite (d).f_ThrDisp_tdReg) pre)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((d).f_ThrDisp_tdHi < 1) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_zeroOneArms d) tables) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (match (v_invertJcc (guard).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__819) -> (let arm0 = (B_dData_dTuple_dOps.v_firstOf dtb__818) in (let arm1 = (B_dData_dTuple_dOps.v_secondOf dtb__818) in (let fall = (v_fallLabelOf guard) in (let tests = (if ((v_fastGuardOnTest guard) pre) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((guard).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (arm0))) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil)) else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ITest ((d).f_ThrDisp_tdReg, (d).f_ThrDisp_tdReg)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc ("je", arm0)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (arm1)), Core.C_List_Nil))))))) in (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append pre) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__819, fall)), Core.C_List_Nil)))) tail)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1212 "app/Vuna/Target/Native/Regs.vuna"
let v_threadBlock = (fun (disps : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (tables : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (guards : t_ThrGuard Core.t_List) (safeArms : string Core.t_List) (safeDisps : string Core.t_List) (deadRegs : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (block : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (rest : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (let nd_uscrut8 = (v_splitTerm block) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | B_dData_dMaybe.C_Maybe_Just (dtb__820) -> (match dtb__820 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__821; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__822; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__823 } -> (match dtb__822 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__824) -> (match ((v_lookupGuard dtb__824) guards) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__825) -> (match ((v_lookupDisp (dtb__825).f_ThrGuard_tgTarget) disps) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__826) -> (match ((v_constAt (dtb__826).f_ThrDisp_tdReg) dtb__821) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__827) -> (match (v_invertJcc (dtb__825).f_ThrGuard_tgCc) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__828) -> (let caseK = (((v_targetOfConst dtb__826) tables) dtb__827) in (let fall = (v_fallLabelOf dtb__825) in (let tail = (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_nextBlockLabel rest)) (B_dData_dMaybe.C_Maybe_Just (caseK))) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJmp (caseK)), Core.C_List_Nil))) in (let tests = (if (((((v_fastGuardEdge dtb__825) dtb__821) caseK) safeArms) safeDisps) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((dtb__825).f_ThrGuard_tgTest, Core.C_List_Nil))) in (let pre2 = (if ((v_memReg (dtb__826).f_ThrDisp_tdReg) deadRegs) then ((v_dropConstWrite (dtb__826).f_ThrDisp_tdReg) dtb__821) else dtb__821) in ((B_dData_dList.v_append pre2) ((B_dData_dList.v_append ((B_dData_dList.v_append tests) (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__828, fall)), Core.C_List_Nil)))) tail)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> block
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_zeroOneEdge dtb__826) dtb__825) dtb__821) tables) rest) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__829) -> dtb__829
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

# 1296 "app/Vuna/Target/Native/Regs.vuna"
let rec v_threadBlocks = (fun (mc0 : (string, t_ThrDisp) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : t_ThrGuard Core.t_List) (mc3 : string Core.t_List) (mc4 : string Core.t_List) (mc5 : Vuna_dTarget_dNative_dModel.t_Reg Core.t_List) (mc6 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List Core.t_List) -> (match mc6 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__830, dtb__831) -> ((B_dData_dList.v_append ((((((((v_threadBlock mc0) mc1) mc2) mc3) mc4) mc5) dtb__830) dtb__831)) (((((((v_threadBlocks mc0) mc1) mc2) mc3) mc4) mc5) dtb__831))
  | _ -> failwith "DT: impossible branch"
))

# 1865 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldDivChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__832, dtb__833) -> (let nd_uscrut4 = dtb__832 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__834, dtb__835) -> (match dtb__834 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__836) -> (match dtb__836 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__835 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__837) -> (let nd_uscrut9 = dtb__833 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__838 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__840, dtb__841, dtb__842) -> (if (dtb__840 = "sub") then (match dtb__841 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__842 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__843) -> (match dtb__839 with
  | Core.C_List__x58__x58_ (dtb__844, dtb__845) -> (match dtb__844 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__846, dtb__847, dtb__848, dtb__849) -> (match dtb__845 with
  | Core.C_List__x58__x58_ (dtb__850, dtb__851) -> (match dtb__850 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__852, dtb__853, dtb__854) -> (if (dtb__852 = "shl") then (match dtb__853 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__854 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__855) -> (if (dtb__855 = 1) then (match dtb__851 with
  | Core.C_List__x58__x58_ (dtb__856, dtb__857) -> (match dtb__856 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__858, dtb__859, dtb__860) -> (if (dtb__858 = "cmovns") then (match dtb__860 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__861) -> (match dtb__857 with
  | Core.C_List__x58__x58_ (dtb__862, dtb__863) -> (match dtb__862 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__864, dtb__865, dtb__866) -> (if (dtb__864 = "sar") then (match dtb__866 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__867) -> (match dtb__863 with
  | Core.C_List__x58__x58_ (dtb__868, dtb__869) -> (match dtb__868 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__870, dtb__871) -> (match dtb__870 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__872) -> (match dtb__871 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__873) -> (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__847) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__861) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__846) dtb__859) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__859) dtb__865) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__865) dtb__873) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__872) dtb__837) else false) then (v_isScratchReg dtb__846) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__837) dtb__846)) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__843) dtb__846)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sub", dtb__837, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__843)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaScale (dtb__846, dtb__837, dtb__848, dtb__849)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("shl", dtb__837, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (1)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__837, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__846)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__837, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__867)))), (v_foldDivChains dtb__869))))))))))) else (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833))))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
) else (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833))))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
) else (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833))))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
) else (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833))))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
) else (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833))))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
) else (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833))))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__832, (v_foldDivChains dtb__833)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1906 "app/Vuna/Target/Native/Regs.vuna"
let v_setsFlagsOp = (fun (op : string) -> (if (if (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "imul")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "shl")) then true else (op = "shr")) then true else (op = "sar")))

# 1916 "app/Vuna/Target/Native/Regs.vuna"
let v_operandReads = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Reg) (mc1 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__874, dtb__875) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__874)
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__876) -> ((Vuna_dTarget_dNative_dAbi.v_sameReg mc0) dtb__876)
  | _ -> false
))

# 1889 "app/Vuna/Target/Native/Regs.vuna"
let rec v_foldDivSignChains = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__877, dtb__878) -> (let nd_uscrut4 = dtb__877 in (match nd_uscrut4 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__879, dtb__880) -> (match dtb__879 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__881) -> (match dtb__881 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__880 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__882) -> (let nd_uscrut9 = dtb__878 in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__883, dtb__884) -> (match dtb__883 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__885, dtb__886, dtb__887) -> (match dtb__886 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rax -> (match dtb__884 with
  | Core.C_List__x58__x58_ (dtb__888, dtb__889) -> (match dtb__888 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__890, dtb__891, dtb__892) -> (match dtb__889 with
  | Core.C_List__x58__x58_ (dtb__893, dtb__894) -> (match dtb__893 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__895, dtb__896, dtb__897) -> (if (dtb__895 = "cmovns") then (match dtb__897 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__898) -> (match dtb__894 with
  | Core.C_List__x58__x58_ (dtb__899, dtb__900) -> (match dtb__899 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__901, dtb__902, dtb__903) -> (if (dtb__901 = "sar") then (match dtb__903 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__904) -> (match dtb__900 with
  | Core.C_List__x58__x58_ (dtb__905, dtb__906) -> (match dtb__905 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__907, dtb__908) -> (match dtb__907 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__909) -> (match dtb__908 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__910) -> (if (if (if (if (if (if (if (if (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__891) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__898) Vuna_dTarget_dNative_dModel.C_Reg_Rax) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__890) dtb__896) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__896) dtb__902) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__902) dtb__910) else false) then ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__909) dtb__882) else false) then (v_isScratchReg dtb__890) else false) then (Core.v_not ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__882) dtb__890)) else false) then (v_setsFlagsOp dtb__885) else false) then (Core.v_not ((v_operandReads dtb__882) dtb__887)) else false) then (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__885, dtb__882, dtb__887)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ILeaMem (dtb__890, dtb__882, dtb__892)), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_ICmov ("cmovs", dtb__882, (Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__890)))), (Core.C_List__x58__x58_ ((Vuna_dTarget_dNative_dModel.C_Instr_IBinReg ("sar", dtb__882, (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (dtb__904)))), (v_foldDivSignChains dtb__906))))))))) else (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878))))
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
) else (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878))))
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
) else (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878))))
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
))
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
)
  | _ -> (Core.C_List__x58__x58_ (dtb__877, (v_foldDivSignChains dtb__878)))
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1950 "app/Vuna/Target/Native/Regs.vuna"
let v_zeroFlagOp = (fun (op : string) -> (if (if (if (if (if (if (op = "add") then true else (op = "sub")) then true else (op = "and")) then true else (op = "or")) then true else (op = "xor")) then true else (op = "inc")) then true else (op = "dec")))

# 1944 "app/Vuna/Target/Native/Regs.vuna"
let v_prevFlagsHere = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Reg) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__911) -> (match dtb__911 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__912, dtb__913) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg mc1) Vuna_dTarget_dNative_dModel.C_Reg_Rax) then (v_zeroFlagOp dtb__912) else false)
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__914, dtb__915, dtb__916) -> (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__915) mc1) then (v_zeroFlagOp dtb__914) else false)
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1961 "app/Vuna/Target/Native/Regs.vuna"
let v_signFlagCond = (fun (cond : string) -> (if (if (if (if (if (if (if (if (if (cond = "je") then true else (cond = "jz")) then true else (cond = "jne")) then true else (cond = "jnz")) then true else (cond = "jl")) then true else (cond = "jle")) then true else (cond = "jg")) then true else (cond = "jge")) then true else (cond = "js")) then true else (cond = "jns")))

# 1957 "app/Vuna/Target/Native/Regs.vuna"
let v_signFlagJump = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__917, dtb__918) -> (v_signFlagCond dtb__917)
  | _ -> false
))

# 1931 "app/Vuna/Target/Native/Regs.vuna"
let[@tail_mod_cons] rec v_testGo = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__919, dtb__920) -> (match dtb__919 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ITest (dtb__921, dtb__922) -> (if (if ((Vuna_dTarget_dNative_dAbi.v_sameReg dtb__921) dtb__922) then ((v_prevFlagsHere mc0) dtb__921) else false) then (match dtb__920 with
  | Core.C_List__x58__x58_ (dtb__923, dtb__924) -> (if (v_signFlagJump dtb__923) then ((v_testGo mc0) dtb__920) else (Core.C_List__x58__x58_ (dtb__919, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__919))) dtb__920))))
  | Core.C_List_Nil -> ((v_testGo mc0) dtb__920)
  | _ -> failwith "DT: impossible branch"
) else (Core.C_List__x58__x58_ (dtb__919, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__919))) dtb__920))))
  | _ -> (Core.C_List__x58__x58_ (dtb__919, ((v_testGo (B_dData_dMaybe.C_Maybe_Just (dtb__919))) dtb__920)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1928 "app/Vuna/Target/Native/Regs.vuna"
let v_dropRedundantTests = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> ((v_testGo B_dData_dMaybe.C_Maybe_Nothing) instrs))

# 1320 "app/Vuna/Target/Native/Regs.vuna"
let v_optimizeDispatch = (fun (raw : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let folded = (v_foldSelectPass (v_hoistLoopConsts (v_foldConstCopies raw))) in (let instrs = folded in (let disps = (v_collectDisps instrs) in (let guards = (v_collectGuards instrs) in (if ((B_dData_dList.v_length guards) = 0) then instrs else (let tables = (v_collectTables instrs) in (let safeArms = ((v_safeArmLabels instrs) tables) in (let safeDisps = ((B_dData_dList.v_filter (fun (l : string) -> (((v_labelRefCount l) instrs) = 1))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) disps)) in (let blocks = ((B_dData_dList.v_map (v_addFallLabelToBlock guards)) (v_splitBlocks instrs)) in (let deadRegs = (((v_deadStateRegs disps) guards) instrs) in (let threaded = (((((((v_threadBlocks disps) tables) guards) safeArms) safeDisps) deadRegs) blocks) in (v_alignSmallLoops (v_foldDivSignChains (v_foldDivChains (v_dropRedundantTests (v_dropDeadFlagWrites (v_rotateSelfLoops ((v_rotateGuardBlocks guards) (v_splitBlocks threaded))))))))))))))))))))

# 59 "app/Vuna/Target/Native/Regs.vuna"
let v_rpBody = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__925; f_RegPlan_rpSaved = dtb__926 } -> dtb__925
  | _ -> failwith "DT: impossible branch"
))

# 60 "app/Vuna/Target/Native/Regs.vuna"
let v_rpSaved = (fun (p : t_RegPlan) -> (match p with
  | { f_RegPlan_rpBody = dtb__927; f_RegPlan_rpSaved = dtb__928 } -> dtb__928
  | _ -> failwith "DT: impossible branch"
))

# 506 "app/Vuna/Target/Native/Regs.vuna"
let v_ssReg = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__929; f_SpillSpan_ssStart = dtb__930; f_SpillSpan_ssEnd = dtb__931 } -> dtb__929
  | _ -> failwith "DT: impossible branch"
))

# 507 "app/Vuna/Target/Native/Regs.vuna"
let v_ssStart = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__932; f_SpillSpan_ssStart = dtb__933; f_SpillSpan_ssEnd = dtb__934 } -> dtb__933
  | _ -> failwith "DT: impossible branch"
))

# 508 "app/Vuna/Target/Native/Regs.vuna"
let v_ssEnd = (fun (p : t_SpillSpan) -> (match p with
  | { f_SpillSpan_ssReg = dtb__935; f_SpillSpan_ssStart = dtb__936; f_SpillSpan_ssEnd = dtb__937 } -> dtb__937
  | _ -> failwith "DT: impossible branch"
))

# 955 "app/Vuna/Target/Native/Regs.vuna"
let v_tdReg = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__938; f_ThrDisp_tdHi = dtb__939; f_ThrDisp_tdFall = dtb__940; f_ThrDisp_tdTable = dtb__941 } -> dtb__938
  | _ -> failwith "DT: impossible branch"
))

# 956 "app/Vuna/Target/Native/Regs.vuna"
let v_tdHi = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__942; f_ThrDisp_tdHi = dtb__943; f_ThrDisp_tdFall = dtb__944; f_ThrDisp_tdTable = dtb__945 } -> dtb__943
  | _ -> failwith "DT: impossible branch"
))

# 957 "app/Vuna/Target/Native/Regs.vuna"
let v_tdFall = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__946; f_ThrDisp_tdHi = dtb__947; f_ThrDisp_tdFall = dtb__948; f_ThrDisp_tdTable = dtb__949 } -> dtb__948
  | _ -> failwith "DT: impossible branch"
))

# 958 "app/Vuna/Target/Native/Regs.vuna"
let v_tdTable = (fun (p : t_ThrDisp) -> (match p with
  | { f_ThrDisp_tdReg = dtb__950; f_ThrDisp_tdHi = dtb__951; f_ThrDisp_tdFall = dtb__952; f_ThrDisp_tdTable = dtb__953 } -> dtb__953
  | _ -> failwith "DT: impossible branch"
))

# 961 "app/Vuna/Target/Native/Regs.vuna"
let v_tgLabel = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__954; f_ThrGuard_tgTest = dtb__955; f_ThrGuard_tgCc = dtb__956; f_ThrGuard_tgTarget = dtb__957 } -> dtb__954
  | _ -> failwith "DT: impossible branch"
))

# 962 "app/Vuna/Target/Native/Regs.vuna"
let v_tgTest = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__958; f_ThrGuard_tgTest = dtb__959; f_ThrGuard_tgCc = dtb__960; f_ThrGuard_tgTarget = dtb__961 } -> dtb__959
  | _ -> failwith "DT: impossible branch"
))

# 963 "app/Vuna/Target/Native/Regs.vuna"
let v_tgCc = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__962; f_ThrGuard_tgTest = dtb__963; f_ThrGuard_tgCc = dtb__964; f_ThrGuard_tgTarget = dtb__965 } -> dtb__964
  | _ -> failwith "DT: impossible branch"
))

# 964 "app/Vuna/Target/Native/Regs.vuna"
let v_tgTarget = (fun (p : t_ThrGuard) -> (match p with
  | { f_ThrGuard_tgLabel = dtb__966; f_ThrGuard_tgTest = dtb__967; f_ThrGuard_tgCc = dtb__968; f_ThrGuard_tgTarget = dtb__969 } -> dtb__969
  | _ -> failwith "DT: impossible branch"
))

# 1345 "app/Vuna/Target/Native/Regs.vuna"
let v_smMiddle = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__970; f_SelMatch_smBound = dtb__971; f_SelMatch_smCc = dtb__972; f_SelMatch_smLabel = dtb__973; f_SelMatch_smSlow = dtb__974; f_SelMatch_smDst = dtb__975; f_SelMatch_smAfter = dtb__976 } -> dtb__970
  | _ -> failwith "DT: impossible branch"
))

# 1346 "app/Vuna/Target/Native/Regs.vuna"
let v_smBound = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__977; f_SelMatch_smBound = dtb__978; f_SelMatch_smCc = dtb__979; f_SelMatch_smLabel = dtb__980; f_SelMatch_smSlow = dtb__981; f_SelMatch_smDst = dtb__982; f_SelMatch_smAfter = dtb__983 } -> dtb__978
  | _ -> failwith "DT: impossible branch"
))

# 1347 "app/Vuna/Target/Native/Regs.vuna"
let v_smCc = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__984; f_SelMatch_smBound = dtb__985; f_SelMatch_smCc = dtb__986; f_SelMatch_smLabel = dtb__987; f_SelMatch_smSlow = dtb__988; f_SelMatch_smDst = dtb__989; f_SelMatch_smAfter = dtb__990 } -> dtb__986
  | _ -> failwith "DT: impossible branch"
))

# 1348 "app/Vuna/Target/Native/Regs.vuna"
let v_smLabel = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__991; f_SelMatch_smBound = dtb__992; f_SelMatch_smCc = dtb__993; f_SelMatch_smLabel = dtb__994; f_SelMatch_smSlow = dtb__995; f_SelMatch_smDst = dtb__996; f_SelMatch_smAfter = dtb__997 } -> dtb__994
  | _ -> failwith "DT: impossible branch"
))

# 1349 "app/Vuna/Target/Native/Regs.vuna"
let v_smSlow = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__998; f_SelMatch_smBound = dtb__999; f_SelMatch_smCc = dtb__1000; f_SelMatch_smLabel = dtb__1001; f_SelMatch_smSlow = dtb__1002; f_SelMatch_smDst = dtb__1003; f_SelMatch_smAfter = dtb__1004 } -> dtb__1002
  | _ -> failwith "DT: impossible branch"
))

# 1350 "app/Vuna/Target/Native/Regs.vuna"
let v_smDst = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1005; f_SelMatch_smBound = dtb__1006; f_SelMatch_smCc = dtb__1007; f_SelMatch_smLabel = dtb__1008; f_SelMatch_smSlow = dtb__1009; f_SelMatch_smDst = dtb__1010; f_SelMatch_smAfter = dtb__1011 } -> dtb__1010
  | _ -> failwith "DT: impossible branch"
))

# 1351 "app/Vuna/Target/Native/Regs.vuna"
let v_smAfter = (fun (p : t_SelMatch) -> (match p with
  | { f_SelMatch_smMiddle = dtb__1012; f_SelMatch_smBound = dtb__1013; f_SelMatch_smCc = dtb__1014; f_SelMatch_smLabel = dtb__1015; f_SelMatch_smSlow = dtb__1016; f_SelMatch_smDst = dtb__1017; f_SelMatch_smAfter = dtb__1018 } -> dtb__1018
  | _ -> failwith "DT: impossible branch"
))
