open Vuna_runtime
type t_Block = Vuna_dTarget_dNative_dModel.t_Instr Core.t_List

# 44 "app/Vuna/Target/Native/Live.vuna"
let v_operandSlotOff = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Operand) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__0, dtb__1) -> (match dtb__0 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> (if (dtb__1 < 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__1)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 48 "app/Vuna/Target/Native/Live.vuna"
let v_maybeToList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (Core.C_List__x58__x58_ (dtb__2, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 52 "app/Vuna/Target/Native/Live.vuna"
let v_withDefault = (fun mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 78 "app/Vuna/Target/Native/Live.vuna"
let v_oneSorted = (fun (mc0 : int B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (Core.C_List__x58__x58_ (dtb__4, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 71 "app/Vuna/Target/Native/Live.vuna"
let v_instrSlotWrites = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__5, dtb__6) -> (v_oneSorted (v_operandSlotOff dtb__5))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__7, dtb__8) -> (v_oneSorted (v_operandSlotOff dtb__7))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__9, dtb__10) -> (v_oneSorted (v_operandSlotOff dtb__9))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__11, dtb__12) -> (v_oneSorted (v_operandSlotOff dtb__11))
  | _ -> Core.C_List_Nil
))

# 82 "app/Vuna/Target/Native/Live.vuna"
let v_twoSorted = (fun (mc0 : int B_dData_dMaybe.t_Maybe) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (if (dtb__13 <= dtb__14) then (Core.C_List__x58__x58_ (dtb__13, (Core.C_List__x58__x58_ (dtb__14, Core.C_List_Nil)))) else (Core.C_List__x58__x58_ (dtb__14, (Core.C_List__x58__x58_ (dtb__13, Core.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_oneSorted mc0)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_oneSorted mc1)
  | _ -> failwith "DT: impossible branch"
))

# 57 "app/Vuna/Target/Native/Live.vuna"
let v_instrSlotReads = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmStore (dtb__15, dtb__16) -> (v_oneSorted (v_operandSlotOff dtb__15))
  | Vuna_dTarget_dNative_dModel.C_Instr_IXmmLoad (dtb__17, dtb__18) -> (v_oneSorted (v_operandSlotOff dtb__18))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmov (dtb__19, dtb__20, dtb__21) -> (v_oneSorted (v_operandSlotOff dtb__21))
  | Vuna_dTarget_dNative_dModel.C_Instr_ICmp (dtb__22, dtb__23) -> ((v_twoSorted (v_operandSlotOff dtb__22)) (v_operandSlotOff dtb__23))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBinReg (dtb__24, dtb__25, dtb__26) -> (v_oneSorted (v_operandSlotOff dtb__26))
  | Vuna_dTarget_dNative_dModel.C_Instr_IBin (dtb__27, dtb__28) -> (v_oneSorted (v_operandSlotOff dtb__28))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovzx (dtb__29, dtb__30) -> (v_oneSorted (v_operandSlotOff dtb__30))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteRegOp (dtb__31, dtb__32) -> (v_oneSorted (v_operandSlotOff dtb__31))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMovByteOp (dtb__33, dtb__34) -> (v_oneSorted (v_operandSlotOff dtb__33))
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__35, dtb__36) -> (v_oneSorted (v_operandSlotOff dtb__36))
  | _ -> Core.C_List_Nil
))

# 90 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_insertSorted = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (if (mc0 = dtb__37) then (Core.C_List__x58__x58_ (dtb__37, dtb__38)) else (if (mc0 < dtb__37) then (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (dtb__37, dtb__38)))) else (Core.C_List__x58__x58_ (dtb__37, ((v_insertSorted mc0) dtb__38)))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 95 "app/Vuna/Target/Native/Live.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (if (mc0 = dtb__39) then true else (if (mc0 < dtb__39) then false else ((v_memInt mc0) dtb__40)))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 99 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_mergeUnion = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__43, dtb__44) -> (if (dtb__41 = dtb__43) then (Core.C_List__x58__x58_ (dtb__41, ((v_mergeUnion dtb__42) dtb__44))) else (if (dtb__41 < dtb__43) then (Core.C_List__x58__x58_ (dtb__41, ((v_mergeUnion dtb__42) (Core.C_List__x58__x58_ (dtb__43, dtb__44))))) else (Core.C_List__x58__x58_ (dtb__43, ((v_mergeUnion (Core.C_List__x58__x58_ (dtb__41, dtb__42))) dtb__44)))))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 107 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_mergeDiff = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (dtb__45 = dtb__47) then ((v_mergeDiff dtb__46) dtb__48) else (if (dtb__45 < dtb__47) then (Core.C_List__x58__x58_ (dtb__45, ((v_mergeDiff dtb__46) (Core.C_List__x58__x58_ (dtb__47, dtb__48))))) else ((v_mergeDiff (Core.C_List__x58__x58_ (dtb__45, dtb__46))) dtb__48)))
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 123 "app/Vuna/Target/Native/Live.vuna"
let v_blkInstrs = (fun (mc0 : t_Block) -> (let dtb__49 = mc0 in dtb__49))

# 126 "app/Vuna/Target/Native/Live.vuna"
let v_isTerminator = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__50, dtb__51) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__52) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__53) -> true
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__54) -> true
  | _ -> false
))

# 135 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_blocksOf = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__55, dtb__56) -> (if (v_isTerminator dtb__55) then (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ (dtb__55, Core.C_List_Nil)), (v_blocksOf dtb__56))) else (match dtb__55 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__57) -> (Core.C_List__x58__x58_ ((Core.C_List__x58__x58_ (dtb__55, Core.C_List_Nil)), (v_blocksOf dtb__56)))
  | _ -> ((v_blockFrom (Core.C_List__x58__x58_ (dtb__55, Core.C_List_Nil))) dtb__56)
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 145 "app/Vuna/Target/Native/Live.vuna"
and v_blockFrom = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (if (v_isTerminator dtb__58) then (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse (Core.C_List__x58__x58_ (dtb__58, mc0))), (v_blocksOf dtb__59))) else (match dtb__58 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__60) -> (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc0), (v_blocksOf (Core.C_List__x58__x58_ (dtb__58, dtb__59)))))
  | _ -> ((v_blockFrom (Core.C_List__x58__x58_ (dtb__58, mc0))) dtb__59)
))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ((B_dData_dList.v_reverse mc0), Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 158 "app/Vuna/Target/Native/Live.vuna"
let rec v_lastOf = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__61, dtb__62) -> (match dtb__62 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__61))
  | _ -> (v_lastOf dtb__62)
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 155 "app/Vuna/Target/Native/Live.vuna"
let v_blockLast = (fun (b : t_Block) -> (v_lastOf (v_blkInstrs b)))

# 163 "app/Vuna/Target/Native/Live.vuna"
let rec v_atIdx = (fun (mc0 : int) mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__63, dtb__64) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__63)) else ((v_atIdx (mc0 - 1)) dtb__64))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 167 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_zipIdxFrom = (fun (mc0 : int) mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__65, dtb__66) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 }, ((v_zipIdxFrom (mc0 + 1)) dtb__66)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 175 "app/Vuna/Target/Native/Live.vuna"
let v_labelIndexOf = (fun (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> (let b = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut2 = (v_blkInstrs b) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__67 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ILabel (dtb__69) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__69; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf p) }, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))))

# 172 "app/Vuna/Target/Native/Live.vuna"
let v_labelMapOf = (fun (blocks : t_Block Core.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_concatMap v_labelIndexOf) ((v_zipIdxFrom 0) blocks))))

# 194 "app/Vuna/Target/Native/Live.vuna"
let v_instrTableTarget = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IQuadLabel (dtb__70) -> (v_maybeToList ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__70) mc0))
  | _ -> Core.C_List_Nil
))

# 190 "app/Vuna/Target/Native/Live.vuna"
let v_blockTableTargets = (fun (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (b : t_Block) -> (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mergeUnion acc) ((v_instrTableTarget labels) i)))) Core.C_List_Nil) (v_blkInstrs b)))

# 186 "app/Vuna/Target/Native/Live.vuna"
let v_tableTargetsOf = (fun (blocks : t_Block Core.t_List) (labels : (string, int) B_dContainer_dHashMap.t_HashMap) -> (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (b : t_Block) -> ((v_mergeUnion acc) ((v_blockTableTargets labels) b)))) Core.C_List_Nil) blocks))

# 199 "app/Vuna/Target/Native/Live.vuna"
let v_succIndices = (fun (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) (i : int) (b : t_Block) -> (let nd_uscrut4 = (v_blockLast b) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (match dtb__71 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IJcc (dtb__72, dtb__73) -> ((B_dData_dList.v_append (v_maybeToList ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__73) labels))) (Core.C_List__x58__x58_ ((i + 1), Core.C_List_Nil)))
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpMem (dtb__74) -> tableSuccs
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmpReg (dtb__75) -> Core.C_List_Nil
  | Vuna_dTarget_dNative_dModel.C_Instr_IJmp (dtb__76) -> (v_maybeToList ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__76) labels))
  | _ -> (Core.C_List__x58__x58_ ((i + 1), Core.C_List_Nil))
)
  | _ -> (Core.C_List__x58__x58_ ((i + 1), Core.C_List_Nil))
)))

# 210 "app/Vuna/Target/Native/Live.vuna"
let v_hasBackwardEdge = (fun (blocks : t_Block Core.t_List) (labels : (string, int) B_dContainer_dHashMap.t_HashMap) -> (let tableSuccs = ((v_tableTargetsOf blocks) labels) in (((B_dData_dList.v_foldl (fun (acc : bool) (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> (let i = (B_dData_dTuple_dOps.v_firstOf p) in (let b = (B_dData_dTuple_dOps.v_secondOf p) in (if acc then true else (((B_dData_dList.v_foldl (fun (hit : bool) (j : int) -> (if (if hit then true else (((Core.v__x60__x61_ Core.v_Ord_ua2c7c5ae522c2e5b_uCore_x36_46_x36_Int) (Obj.magic j)) i)) then true else hit))) false) ((((v_succIndices labels) tableSuccs) i) b))))))) false) ((v_zipIdxFrom 0) blocks))))

# 225 "app/Vuna/Target/Native/Live.vuna"
let v_blockUses = (fun (b : t_Block) -> (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mergeUnion acc) (v_instrSlotReads i)))) Core.C_List_Nil) (v_blkInstrs b)))

# 228 "app/Vuna/Target/Native/Live.vuna"
let v_blockDefs = (fun (b : t_Block) -> (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mergeUnion acc) (v_instrSlotWrites i)))) Core.C_List_Nil) (v_blkInstrs b)))

# 231 "app/Vuna/Target/Native/Live.vuna"
let v_succLive = (fun (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) (live : (int, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (i : int) (b : t_Block) -> (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (j : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) j) live) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> ((v_mergeUnion acc) dtb__77)
  | B_dData_dMaybe.C_Maybe_Nothing -> acc
  | _ -> failwith "DT: impossible branch"
))) Core.C_List_Nil) ((((v_succIndices labels) tableSuccs) i) b)))

# 241 "app/Vuna/Target/Native/Live.vuna"
let v_liveStep = (fun (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) (blocks : t_Block Core.t_List) (uses : int Core.t_List Core.t_List) (defs : int Core.t_List Core.t_List) (live : (int, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (((B_dData_dList.v_foldl (fun (accP : ((int, int Core.t_List) B_dContainer_dHashMap.t_HashMap, bool) B_dData_dTuple.t_Tuple2) (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> (let i = (B_dData_dTuple_dOps.v_firstOf p) in (let b = (B_dData_dTuple_dOps.v_secondOf p) in (let cur = (B_dData_dTuple_dOps.v_firstOf accP) in (let newIn = ((v_mergeUnion ((v_withDefault ((v_atIdx i) uses)) Core.C_List_Nil)) ((v_mergeDiff (((((v_succLive labels) tableSuccs) cur) i) b)) ((v_withDefault ((v_atIdx i) defs)) Core.C_List_Nil))) in (let oldIn = ((v_withDefault ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) i) cur)) Core.C_List_Nil) in (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int)) newIn) oldIn) then accP else { B_dData_dTuple.f_Tuple2_t2_u0 = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) i) newIn) cur); B_dData_dTuple.f_Tuple2_t2_u1 = true })))))))) { B_dData_dTuple.f_Tuple2_t2_u0 = live; B_dData_dTuple.f_Tuple2_t2_u1 = false }) (B_dData_dList.v_reverse ((v_zipIdxFrom 0) blocks))))

# 254 "app/Vuna/Target/Native/Live.vuna"
let rec v_liveFix = (fun (fuel : int) (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) (blocks : t_Block Core.t_List) (uses : int Core.t_List Core.t_List) (defs : int Core.t_List Core.t_List) (live : (int, int Core.t_List) B_dContainer_dHashMap.t_HashMap) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let p = ((((((v_liveStep labels) tableSuccs) blocks) uses) defs) live) in (if (B_dData_dTuple_dOps.v_secondOf p) then (((((((v_liveFix (fuel - 1)) labels) tableSuccs) blocks) uses) defs) (B_dData_dTuple_dOps.v_firstOf p)) else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf p)))))))

# 271 "app/Vuna/Target/Native/Live.vuna"
let rec v_scanUsesBeforeDef = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (let reads = ((B_dData_dList.v_filter (fun (o : int) -> (Core.v_not ((v_memInt o) mc0)))) (v_instrSlotReads dtb__78)) in (let seen2 = ((v_mergeUnion mc0) (v_instrSlotWrites dtb__78)) in ((v_mergeUnion reads) ((v_scanUsesBeforeDef seen2) dtb__79))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 268 "app/Vuna/Target/Native/Live.vuna"
let v_blockUsesBeforeDef = (fun (b : t_Block) -> ((v_scanUsesBeforeDef Core.C_List_Nil) (v_blkInstrs b)))

# 301 "app/Vuna/Target/Native/Live.vuna"
let v_backTargets = (fun (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) (i : int) (b : t_Block) -> ((B_dData_dList.v_filter (fun (j : int) -> (j <= i))) ((((v_succIndices labels) tableSuccs) i) b)))

# 304 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_nubInts = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((v_memInt dtb__80) dtb__81) then (v_nubInts dtb__81) else (Core.C_List__x58__x58_ (dtb__80, (v_nubInts dtb__81))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 296 "app/Vuna/Target/Native/Live.vuna"
let v_loopHeaders = (fun (blocks : t_Block Core.t_List) (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) -> (v_nubInts ((B_dData_dList.v_concatMap (fun (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> ((((v_backTargets labels) tableSuccs) (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)))) ((v_zipIdxFrom 0) blocks))))

# 281 "app/Vuna/Target/Native/Live.vuna"
let v_loopCarriedSlots = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let blocks = (v_blocksOf instrs) in (let labels = (v_labelMapOf blocks) in (let tableSuccs = ((v_tableTargetsOf blocks) labels) in (let uses = ((B_dData_dList.v_map v_blockUsesBeforeDef) blocks) in (let defs = ((B_dData_dList.v_map v_blockDefs) blocks) in (let init = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) ((B_dData_dList.v_map (fun (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) ((v_zipIdxFrom 0) blocks))) in (let headers = (((v_loopHeaders blocks) labels) tableSuccs) in (match (((((((v_liveFix 64) labels) tableSuccs) blocks) uses) defs) init) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : int) -> ((v_mergeUnion acc) ((v_withDefault ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) i) dtb__82)) Core.C_List_Nil)))) Core.C_List_Nil) headers)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 315 "app/Vuna/Target/Native/Live.vuna"
let v_isPtrCls = (fun (mc0 : Vuna_dTarget_dNative_dRepr.t_NCls) -> (match mc0 with
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsStatic -> false
  | Vuna_dTarget_dNative_dRepr.C_NCls_NClsScalar -> false
  | _ -> true
))

# 311 "app/Vuna/Target/Native/Live.vuna"
let v_ptrMapOf = (fun (slotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) ((B_dData_dList.v_map (fun (p : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dTarget_dNative_dAbi.v_nativeSlotOff (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_isPtrCls (B_dData_dTuple_dOps.v_secondOf p)) })) slotCls)))

# 320 "app/Vuna/Target/Native/Live.vuna"
let v_clearSlot = (fun (off : int) -> (Vuna_dTarget_dNative_dModel.C_Instr_IMov ((Vuna_dTarget_dNative_dModel.C_Operand_OpMem (Vuna_dTarget_dNative_dModel.C_Reg_Rbp, off)), (Vuna_dTarget_dNative_dModel.C_Operand_OpImm (0)))))

# 323 "app/Vuna/Target/Native/Live.vuna"
let v_teardownOrRet = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__83, dtb__84) -> (match dtb__83 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__85) -> (match dtb__85 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rsp -> (match dtb__84 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpReg (dtb__86) -> (match dtb__86 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> true
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | Vuna_dTarget_dNative_dModel.C_Instr_IRet -> true
  | _ -> false
))

# 332 "app/Vuna/Target/Native/Live.vuna"
let v_isApplyCall = (fun (mc0 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc0 with
  | Vuna_dTarget_dNative_dModel.C_Instr_ICall (dtb__87) -> (if (if (dtb__87 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "apply")) then true else (dtb__87 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "apply_exact"))) then true else (dtb__87 = (Vuna_dTarget_dNative_dAbi.v_nativeRtLabel "apply_shim")))
  | _ -> false
))

# 337 "app/Vuna/Target/Native/Live.vuna"
let v_blockHasApply = (fun (b : t_Block) -> (((B_dData_dList.v_foldl (fun (acc : bool) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (if (v_isApplyCall i) then true else acc))) false) (v_blkInstrs b)))

# 342 "app/Vuna/Target/Native/Live.vuna"
let rec v_dyingPoints = (fun (mc0 : (int, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : int Core.t_List) (mc2 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) (mc3 : (Vuna_dTarget_dNative_dModel.t_Instr, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__88, dtb__89) -> (let after = mc1 in (let before = ((v_mergeUnion (v_instrSlotReads dtb__88)) ((v_mergeDiff after) (v_instrSlotWrites dtb__88))) in (let died = ((B_dData_dList.v_filter (fun (o : int) -> (if ((v_withDefault ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) o) mc0)) true) then (Core.v_not ((v_memInt o) after)) else false))) before) in ((((v_dyingPoints mc0) before) dtb__89) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__88; B_dData_dTuple.f_Tuple2_t2_u1 = died }, mc3))))))
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 352 "app/Vuna/Target/Native/Live.vuna"
let rec v_emitClears = (fun (mc0 : (Vuna_dTarget_dNative_dModel.t_Instr, int Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__90, dtb__91) -> (match dtb__90 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__92; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__93 } -> (let next = (let nd_uscrut8 = dtb__91 in (match nd_uscrut8 with
  | Core.C_List_Nil -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List__x58__x58_ (dtb__96, dtb__97) -> (match dtb__96 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__98; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__99 } -> (B_dData_dMaybe.C_Maybe_Just (dtb__98))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let staticSkip = (match next with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (v_teardownOrRet dtb__95)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (let nextWrites = (match next with
  | B_dData_dMaybe.C_Maybe_Just (dtb__94) -> (v_instrSlotWrites dtb__94)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (let keep = ((B_dData_dList.v_filter (fun (o : int) -> (Core.v_not ((v_memInt o) nextWrites)))) dtb__93) in (let clears = (if staticSkip then Core.C_List_Nil else ((B_dData_dList.v_map v_clearSlot) keep)) in (Core.C_List__x58__x58_ (dtb__92, ((B_dData_dList.v_append clears) (v_emitClears dtb__91)))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 372 "app/Vuna/Target/Native/Live.vuna"
let v_emitBlock = (fun (ptr : (int, bool) B_dContainer_dHashMap.t_HashMap) (labels : (string, int) B_dContainer_dHashMap.t_HashMap) (tableSuccs : int Core.t_List) (live : (int, int Core.t_List) B_dContainer_dHashMap.t_HashMap) (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> (let i = (B_dData_dTuple_dOps.v_firstOf p) in (let b = (B_dData_dTuple_dOps.v_secondOf p) in (if (v_blockHasApply b) then (v_blkInstrs b) else (let out = (((((v_succLive labels) tableSuccs) live) i) b) in (v_emitClears ((((v_dyingPoints ptr) out) (B_dData_dList.v_reverse (v_blkInstrs b))) Core.C_List_Nil)))))))

# 389 "app/Vuna/Target/Native/Live.vuna"
let v_neverReadOffs = (fun (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let writes = (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mergeUnion acc) (v_instrSlotWrites i)))) Core.C_List_Nil) instrs) in (let reads = (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mergeUnion acc) (v_instrSlotReads i)))) Core.C_List_Nil) instrs) in ((v_mergeDiff writes) reads))))

# 396 "app/Vuna/Target/Native/Live.vuna"
let v_isDeadStore = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dTarget_dNative_dModel.t_Instr) -> (match mc1 with
  | Vuna_dTarget_dNative_dModel.C_Instr_IMov (dtb__100, dtb__101) -> (match dtb__100 with
  | Vuna_dTarget_dNative_dModel.C_Operand_OpMem (dtb__102, dtb__103) -> (match dtb__102 with
  | Vuna_dTarget_dNative_dModel.C_Reg_Rbp -> ((v_memInt dtb__103) mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 400 "app/Vuna/Target/Native/Live.vuna"
let rec v_dropDeadStores = (fun (fuel : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (if (fuel <= 0) then instrs else (let dead = (v_neverReadOffs instrs) in (let kept = ((B_dData_dList.v_filter (fun (i : Vuna_dTarget_dNative_dModel.t_Instr) -> (Core.v_not ((v_isDeadStore dead) i)))) instrs) in (if ((B_dData_dList.v_length kept) = (B_dData_dList.v_length instrs)) then kept else ((v_dropDeadStores (fuel - 1)) kept))))))

# 412 "app/Vuna/Target/Native/Live.vuna"
let v_frameReused = (fun (mayReenter : bool) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let blocks = (v_blocksOf instrs) in (if mayReenter then true else ((v_hasBackwardEdge blocks) (v_labelMapOf blocks)))))

# 426 "app/Vuna/Target/Native/Live.vuna"
let[@tail_mod_cons] rec v_absOffsets = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__104, dtb__105) -> (Core.C_List__x58__x58_ ((if (dtb__104 < 0) then (0 - dtb__104) else dtb__104), (v_absOffsets dtb__105)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 430 "app/Vuna/Target/Native/Live.vuna"
let rec v_holesDown = (fun (n : int) (written : int Core.t_List) -> (if (n <= 1) then Core.C_List_Nil else (let off = (8 * n) in (if ((v_memInt off) written) then ((v_holesDown (n - 1)) written) else (Core.C_List__x58__x58_ (off, ((v_holesDown (n - 1)) written)))))))

# 420 "app/Vuna/Target/Native/Live.vuna"
let v_unwrittenSlots = (fun (frame : int) (instrs : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let written = (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (i : Vuna_dTarget_dNative_dModel.t_Instr) -> ((v_mergeUnion acc) (v_absOffsets (v_instrSlotWrites i))))) Core.C_List_Nil) instrs) in ((v_holesDown (if 8 = 0 then failwith "division by zero" else frame / 8)) written)))

# 441 "app/Vuna/Target/Native/Live.vuna"
let v_clearDeadSlots = (fun (mayReenter : bool) (slotCls : (int, Vuna_dTarget_dNative_dRepr.t_NCls) B_dData_dTuple.t_Tuple2 Core.t_List) (instrs0 : Vuna_dTarget_dNative_dModel.t_Instr Core.t_List) -> (let instrs = ((v_dropDeadStores 4) instrs0) in (let blocks = (v_blocksOf instrs) in (let labels = (v_labelMapOf blocks) in (let tableSuccs = ((v_tableTargetsOf blocks) labels) in (if (Core.v_not (if mayReenter then true else ((v_hasBackwardEdge blocks) labels))) then instrs else (let uses = ((B_dData_dList.v_map v_blockUses) blocks) in (let defs = ((B_dData_dList.v_map v_blockDefs) blocks) in (let init = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_Int) Core.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Int) ((B_dData_dList.v_map (fun (p : (int, t_Block) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) ((v_zipIdxFrom 0) blocks))) in (let ptr = (v_ptrMapOf slotCls) in (match (((((((v_liveFix 64) labels) tableSuccs) blocks) uses) defs) init) with
  | B_dData_dMaybe.C_Maybe_Nothing -> instrs
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> ((B_dData_dList.v_concatMap ((((v_emitBlock ptr) labels) tableSuccs) dtb__106)) ((v_zipIdxFrom 0) blocks))
  | _ -> failwith "DT: impossible branch"
)))))))))))
