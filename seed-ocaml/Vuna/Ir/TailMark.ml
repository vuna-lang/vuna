open Vuna_runtime
# 24 "Vuna/Ir/TailMark.vuna"
let v_addDef = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__0, dtb__1, dtb__2, dtb__3) -> mc0
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8, dtb__9, dtb__10, dtb__11) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__4) dtb__5) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Ir/TailMark.vuna"
let v_arityTableOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl v_addDef) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) defs))

# 28 "Vuna/Ir/TailMark.vuna"
let v_arityOfTable = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) tbl))

# 31 "Vuna/Ir/TailMark.vuna"
let v_tailFuelOf = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (64 + (16 * (Vuna_dIr_dModel.v_irSize ir))))

# 58 "Vuna/Ir/TailMark.vuna"
let rec v_stripTailAt = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__12) -> ((v_stripTailAt (fuel - 1)) dtb__12)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__13) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__14) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__15, dtb__16, dtb__17, dtb__18) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__15, dtb__16, dtb__17, ((B_dData_dList.v_map (v_stripTailAt (fuel - 1))) dtb__18)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__19, dtb__20, dtb__21, dtb__22) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_stripTailAt (fuel - 1)) dtb__19), dtb__20, dtb__21, dtb__22))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__23, dtb__24, dtb__25, dtb__26) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_stripTailAt (fuel - 1)) dtb__23), dtb__24, ((B_dData_dList.v_map (v_stripField (fuel - 1))) dtb__25), dtb__26))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__27) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__28, dtb__29) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__28, ((B_dData_dList.v_map (v_stripTailAt (fuel - 1))) dtb__29)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__30, dtb__31, dtb__32) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__30, dtb__31, ((v_stripTailAt (fuel - 1)) dtb__32)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__33) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__34) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__35) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__36) -> ir
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__37, dtb__38, dtb__39) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__37, ((v_stripTailAt (fuel - 1)) dtb__38), ((v_stripTailAt (fuel - 1)) dtb__39)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__40, dtb__41, dtb__42) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__40, dtb__41, ((v_stripTailAt (fuel - 1)) dtb__42)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__43, dtb__44, dtb__45) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__43, ((v_stripTailAt (fuel - 1)) dtb__44), ((v_stripTailAt (fuel - 1)) dtb__45)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__46, dtb__47, dtb__48) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_stripTailAt (fuel - 1)) dtb__46), ((v_stripTailAt (fuel - 1)) dtb__47), ((v_stripTailAt (fuel - 1)) dtb__48)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__49, dtb__50, dtb__51, dtb__52) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__49, dtb__50, ((v_stripTailAt (fuel - 1)) dtb__51), ((B_dData_dList.v_map (v_stripAlt (fuel - 1))) dtb__52)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__53, dtb__54, dtb__55, dtb__56, dtb__57) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_stripTailAt (fuel - 1)) dtb__53), dtb__54, ((v_stripAltM (fuel - 1)) dtb__55), ((v_stripAltM (fuel - 1)) dtb__56), ((v_stripAltM (fuel - 1)) dtb__57)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__58) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (v_stripTailAt (fuel - 1))) dtb__58)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__59, dtb__60, dtb__61, dtb__62, dtb__63) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__59, dtb__60, dtb__61, dtb__62, ((v_stripTailAt (fuel - 1)) dtb__63)))
  | _ -> failwith "DT: impossible branch"
)))
# 86 "Vuna/Ir/TailMark.vuna"
and v_stripField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_stripTailAt fuel) (B_dData_dTuple_dOps.v_secondOf p)) })
# 89 "Vuna/Ir/TailMark.vuna"
and v_stripAlt = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_stripTailAt fuel) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 92 "Vuna/Ir/TailMark.vuna"
and v_stripAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (B_dData_dMaybe.C_Maybe_Just (((v_stripAlt mc0) dtb__64)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Ir/TailMark.vuna"
let v_stripTail = (fun (ir : Vuna_dIr_dModel.t_Ir) -> ((v_stripTailAt (v_tailFuelOf ir)) ir))

# 96 "Vuna/Ir/TailMark.vuna"
let rec v_annotateAt = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (tail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__65) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__66) -> (if tail then (let nd_uscrut5 = (arityOf dtb__66) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (if (dtb__67 = 0) then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__66)))) else (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__66)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__66))
)) else (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__66)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__68, dtb__69, dtb__70, dtb__71) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__68, dtb__69, dtb__70, ((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__71)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__72, dtb__73, dtb__74, dtb__75) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__72), dtb__73, dtb__74, dtb__75))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__76, dtb__77, dtb__78, dtb__79) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__76), dtb__77, ((B_dData_dList.v_map ((v_annotateField (fuel - 1)) arityOf)) dtb__78), dtb__79))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__80) -> (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRt (dtb__80)))) else (Vuna_dIr_dModel.C_Ir_IrRt (dtb__80)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__81, dtb__82) -> (let args2 = ((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__82) in (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__81, args2)))) else (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__81, args2))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__83, dtb__84, dtb__85) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__83, dtb__84, ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__85)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__86) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__87) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__88) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__89) -> ir
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__90, dtb__91, dtb__92) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__90, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__91), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__92)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__93, dtb__94, dtb__95) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__93, dtb__94, ((((v_annotateAt (fuel - 1)) arityOf) true) dtb__95)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__96, dtb__97, dtb__98) -> (let f2 = ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__97) in (let a2 = ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__98) in (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrApp (dtb__96, f2, a2)))) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__96, f2, a2)))))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__99) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__99)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__100, dtb__101, dtb__102) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__100), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__101), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__102)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__103, dtb__104, dtb__105, dtb__106) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__103, dtb__104, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__105), ((B_dData_dList.v_map (((v_annotateAlt (fuel - 1)) arityOf) tail)) dtb__106)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__107, dtb__108, dtb__109, dtb__110, dtb__111) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__107), dtb__108, ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__109), ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__110), ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__111)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__112) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__112)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__113, dtb__114, dtb__115, dtb__116, dtb__117) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__113, dtb__114, dtb__115, dtb__116, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__117)))
  | _ -> failwith "DT: impossible branch"
)))
# 137 "Vuna/Ir/TailMark.vuna"
and v_annotateField = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_annotateAt fuel) arityOf) false) (B_dData_dTuple_dOps.v_secondOf p)) })
# 140 "Vuna/Ir/TailMark.vuna"
and v_annotateAlt = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (tail : bool) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_annotateAt fuel) arityOf) tail) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 144 "Vuna/Ir/TailMark.vuna"
and v_annotateAltMaybe = (fun (mc0 : int) (mc1 : (string) -> int B_dData_dMaybe.t_Maybe) (mc2 : bool) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (B_dData_dMaybe.C_Maybe_Just (((((v_annotateAlt mc0) mc1) mc2) dtb__118)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Ir/TailMark.vuna"
let v_annotateDef = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__119, dtb__120, dtb__121, dtb__122) -> mc1
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128, dtb__129, dtb__130) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__123, dtb__124, dtb__125, dtb__126, ((((v_annotateAt (v_tailFuelOf dtb__127)) mc0) true) dtb__127), dtb__128, dtb__129, dtb__130))
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Ir/TailMark.vuna"
let v_annotateDefsWith = (fun (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> ((B_dData_dList.v_map (v_annotateDef arityOf)) defs))

# 43 "Vuna/Ir/TailMark.vuna"
let v_annotateBody = (fun (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_annotateAt (v_tailFuelOf ir)) arityOf) true) ir))

# 47 "Vuna/Ir/TailMark.vuna"
let v_annotateDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Vuna_dCore.t_List) -> (let tbl = (v_arityTableOf defs) in (B_dData_dResult.C_Result_Ok (((v_annotateDefsWith (v_arityOfTable tbl)) defs)))))

# 170 "Vuna/Ir/TailMark.vuna"
let rec v_tmcStripLams = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__131, dtb__132, dtb__133) -> (v_tmcStripLams dtb__133)
  | _ -> mc0
))

# 223 "Vuna/Ir/TailMark.vuna"
let rec v_spineOf = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) (acc : Vuna_dIr_dModel.t_Ir Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__134, dtb__135, dtb__136) -> (((v_spineOf (fuel - 1)) dtb__135) (Vuna_dCore.C_List__x58__x58_ (dtb__136, acc)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = acc }
)))

# 259 "Vuna/Ir/TailMark.vuna"
let v_tmcAnd2 = (fun (_ufuel : int) (_uself : string) (a : (bool, bool) B_dData_dTuple.t_Tuple2) (b : (bool, bool) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (B_dData_dTuple_dOps.v_firstOf a) then (B_dData_dTuple_dOps.v_firstOf b) else false); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf a) then true else (B_dData_dTuple_dOps.v_secondOf b)) })

# 255 "Vuna/Ir/TailMark.vuna"
let rec v_tmcEach = (fun (mc0 : int) (mc1 : string) (mc2 : (bool, bool) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__137, dtb__138) -> ((((v_tmcAnd2 mc0) mc1) dtb__137) (((v_tmcEach (mc0 - 1)) mc1) dtb__138))
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Ir/TailMark.vuna"
let v_tmcAnd3 = (fun (fuel : int) (self : string) (a : (bool, bool) B_dData_dTuple.t_Tuple2) (b : (bool, bool) B_dData_dTuple.t_Tuple2) (c : (bool, bool) B_dData_dTuple.t_Tuple2) -> ((((v_tmcAnd2 fuel) self) ((((v_tmcAnd2 fuel) self) a) b)) c))

# 175 "Vuna/Ir/TailMark.vuna"
let rec v_tmcProbe = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__139) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__140) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__141) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__142) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__143) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__144) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__145) -> (if (dtb__145 = self) then (if (if tail then true else dest) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dest } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = false }) else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__146) -> (((((v_tmcProbe (fuel - 1)) self) true) dest) dtb__146)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__147, dtb__148, dtb__149) -> (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__149)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__150, dtb__151, dtb__152) -> (((((v_tmcApp (fuel - 1)) self) tail) dest) ir)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__153, dtb__154, dtb__155, dtb__156) -> ((((v_tmcCtorArgs (fuel - 1)) self) (if tail then true else dest)) dtb__156)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__157, dtb__158, dtb__159, dtb__160) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__157)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__161, dtb__162, dtb__163, dtb__164) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__161)) (((v_tmcFields (fuel - 1)) self) ((B_dData_dList.v_map (fun (f : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic f)))) dtb__163)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__165, dtb__166) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__166))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__167) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__167))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__168, dtb__169, dtb__170) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__169)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__170))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__171, dtb__172, dtb__173) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__173)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__174, dtb__175, dtb__176) -> (((((v_tmcAnd3 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__174)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__175)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__176))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__177, dtb__178, dtb__179, dtb__180) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__179)) (((((v_tmcAlts (fuel - 1)) self) tail) dest) dtb__180))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> (((((v_tmcAnd3 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__181)) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__183)) ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__184)) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__185)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__190)
  | _ -> failwith "DT: impossible branch"
)))
# 205 "Vuna/Ir/TailMark.vuna"
and v_tmcApp = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (match (((v_spineOf fuel) ir) Vuna_dCore.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 } -> (match dtb__191 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__193) -> (if (dtb__193 = self) then (match (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__192)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__194; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if dtb__194 then (if tail then true else dest) else false); B_dData_dTuple.f_Tuple2_t2_u1 = dest }
  | _ -> failwith "DT: impossible branch"
) else (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__192)))
  | _ -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__191)) (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__192)))
)
  | _ -> failwith "DT: impossible branch"
))
# 233 "Vuna/Ir/TailMark.vuna"
and v_tmcCtorArgs = (fun (fuel : int) (self : string) (dest : bool) (args : Vuna_dIr_dModel.t_Ir Vuna_dCore.t_List) -> (match (B_dData_dList.v_reverse args) with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dCore.C_List__x58__x58_ (dtb__196, dtb__197) -> (match (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__197)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__198; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__199 } -> (match (((((v_tmcProbe (fuel - 1)) self) false) dest) dtb__196) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if dtb__198 then dtb__200 else false); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 243 "Vuna/Ir/TailMark.vuna"
and v_tmcFields = (fun (fuel : int) (self : string) (fields : Vuna_dIr_dModel.t_Ir Vuna_dCore.t_List) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (f : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) f))) fields)))
# 247 "Vuna/Ir/TailMark.vuna"
and v_tmcAlts = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (alts : Vuna_dIr_dModel.t_IrAlt Vuna_dCore.t_List) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_IrAlt) -> (((((v_tmcProbe (fuel - 1)) self) tail) dest) (Vuna_dIr_dModel.v_irAltBodyOf a)))) alts)))
# 251 "Vuna/Ir/TailMark.vuna"
and v_tmcAltM = (fun (mc0 : int) (mc1 : string) (mc2 : bool) (mc3 : bool) (mc4 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> (((((v_tmcProbe (mc0 - 1)) mc1) mc2) mc3) (Vuna_dIr_dModel.v_irAltBodyOf dtb__202))
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Ir/TailMark.vuna"
let v_tmcCandidate = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208, dtb__209, dtb__210) -> (let core = (v_tmcStripLams dtb__207) in (match (((((v_tmcProbe (64 + (16 * (Vuna_dIr_dModel.v_irSize core)))) dtb__203) true) false) core) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__211; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__212 } -> (if dtb__211 then dtb__212 else false)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__213, dtb__214, dtb__215, dtb__216) -> false
  | _ -> failwith "DT: impossible branch"
))
