open Vuna_runtime
# 25 "Vuna/Ir/TailMark.vuna"
let v_addDef = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__0, dtb__1, dtb__2, dtb__3, dtb__4, dtb__5, dtb__6, dtb__7) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__0) dtb__1) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Ir/TailMark.vuna"
let v_arityTableOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl v_addDef) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) defs))

# 28 "Vuna/Ir/TailMark.vuna"
let v_arityOfTable = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl))

# 31 "Vuna/Ir/TailMark.vuna"
let v_tailFuelOf = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (64 + (16 * (Vuna_dIr_dModel.v_irSize ir))))

# 57 "Vuna/Ir/TailMark.vuna"
let rec v_stripTailAt = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__8) -> ((v_stripTailAt (fuel - 1)) dtb__8)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__9) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__10) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__11, dtb__12, dtb__13, dtb__14) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__11, dtb__12, dtb__13, ((B_dData_dList.v_map (v_stripTailAt (fuel - 1))) dtb__14)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__15, dtb__16, dtb__17, dtb__18) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_stripTailAt (fuel - 1)) dtb__15), dtb__16, dtb__17, dtb__18))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__19, dtb__20, dtb__21, dtb__22) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_stripTailAt (fuel - 1)) dtb__19), dtb__20, ((B_dData_dList.v_map (v_stripField (fuel - 1))) dtb__21), dtb__22))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__23) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__24, dtb__25) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__24, ((B_dData_dList.v_map (v_stripTailAt (fuel - 1))) dtb__25)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__26, dtb__27, dtb__28) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__26, dtb__27, ((v_stripTailAt (fuel - 1)) dtb__28)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__29) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__30) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__31) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__32) -> ir
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__33, dtb__34, dtb__35) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__33, ((v_stripTailAt (fuel - 1)) dtb__34), ((v_stripTailAt (fuel - 1)) dtb__35)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__36, dtb__37, dtb__38) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__36, dtb__37, ((v_stripTailAt (fuel - 1)) dtb__38)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__39, dtb__40, dtb__41) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__39, ((v_stripTailAt (fuel - 1)) dtb__40), ((v_stripTailAt (fuel - 1)) dtb__41)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__42, dtb__43, dtb__44) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_stripTailAt (fuel - 1)) dtb__42), ((v_stripTailAt (fuel - 1)) dtb__43), ((v_stripTailAt (fuel - 1)) dtb__44)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__45, dtb__46, dtb__47, dtb__48) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__45, dtb__46, ((v_stripTailAt (fuel - 1)) dtb__47), ((B_dData_dList.v_map (v_stripAlt (fuel - 1))) dtb__48)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__49, dtb__50, dtb__51, dtb__52, dtb__53) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_stripTailAt (fuel - 1)) dtb__49), dtb__50, ((v_stripAltM (fuel - 1)) dtb__51), ((v_stripAltM (fuel - 1)) dtb__52), ((v_stripAltM (fuel - 1)) dtb__53)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__54) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (v_stripTailAt (fuel - 1))) dtb__54)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__55, dtb__56, dtb__57, dtb__58, ((v_stripTailAt (fuel - 1)) dtb__59)))
  | _ -> failwith "DT: impossible branch"
)))
# 85 "Vuna/Ir/TailMark.vuna"
and v_stripField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_stripTailAt fuel) (B_dData_dTuple_dOps.v_secondOf p)) })
# 88 "Vuna/Ir/TailMark.vuna"
and v_stripAlt = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_stripTailAt fuel) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 91 "Vuna/Ir/TailMark.vuna"
and v_stripAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dMaybe.C_Maybe_Just (((v_stripAlt mc0) dtb__60)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Ir/TailMark.vuna"
let v_stripTail = (fun (ir : Vuna_dIr_dModel.t_Ir) -> ((v_stripTailAt (v_tailFuelOf ir)) ir))

# 95 "Vuna/Ir/TailMark.vuna"
let rec v_annotateAt = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (tail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__61) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__62) -> (if tail then (let nd_uscrut5 = (arityOf dtb__62) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (if (dtb__63 = 0) then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__62)))) else (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__62)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__62))
)) else (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__62)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__64, dtb__65, dtb__66, dtb__67) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__64, dtb__65, dtb__66, ((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__67)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__68, dtb__69, dtb__70, dtb__71) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__68), dtb__69, dtb__70, dtb__71))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__72, dtb__73, dtb__74, dtb__75) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__72), dtb__73, ((B_dData_dList.v_map ((v_annotateField (fuel - 1)) arityOf)) dtb__74), dtb__75))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__76) -> (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRt (dtb__76)))) else (Vuna_dIr_dModel.C_Ir_IrRt (dtb__76)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__77, dtb__78) -> (let args2 = ((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__78) in (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__77, args2)))) else (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__77, args2))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__79, dtb__80, dtb__81) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__79, dtb__80, ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__81)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__82) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__83) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__84) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__85) -> ir
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__86, dtb__87, dtb__88) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__86, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__87), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__88)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__89, dtb__90, dtb__91) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__89, dtb__90, ((((v_annotateAt (fuel - 1)) arityOf) true) dtb__91)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__92, dtb__93, dtb__94) -> (let f2 = ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__93) in (let a2 = ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__94) in (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrApp (dtb__92, f2, a2)))) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__92, f2, a2)))))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__95) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__95)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__96, dtb__97, dtb__98) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__96), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__97), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__98)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__99, dtb__100, dtb__101, dtb__102) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__99, dtb__100, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__101), ((B_dData_dList.v_map (((v_annotateAlt (fuel - 1)) arityOf) tail)) dtb__102)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__103, dtb__104, dtb__105, dtb__106, dtb__107) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__103), dtb__104, ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__105), ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__106), ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__107)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__108) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__108)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__109, dtb__110, dtb__111, dtb__112, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__113)))
  | _ -> failwith "DT: impossible branch"
)))
# 136 "Vuna/Ir/TailMark.vuna"
and v_annotateField = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_annotateAt fuel) arityOf) false) (B_dData_dTuple_dOps.v_secondOf p)) })
# 139 "Vuna/Ir/TailMark.vuna"
and v_annotateAlt = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (tail : bool) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_annotateAt fuel) arityOf) tail) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 143 "Vuna/Ir/TailMark.vuna"
and v_annotateAltMaybe = (fun (mc0 : int) (mc1 : (string) -> int B_dData_dMaybe.t_Maybe) (mc2 : bool) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (B_dData_dMaybe.C_Maybe_Just (((((v_annotateAlt mc0) mc1) mc2) dtb__114)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Ir/TailMark.vuna"
let v_annotateDef = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__115, dtb__116, dtb__117, dtb__118, dtb__119, dtb__120, dtb__121, dtb__122) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__115, dtb__116, dtb__117, dtb__118, ((((v_annotateAt (v_tailFuelOf dtb__119)) mc0) true) dtb__119), dtb__120, dtb__121, dtb__122))
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Ir/TailMark.vuna"
let v_annotateDefsWith = (fun (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map (v_annotateDef arityOf)) defs))

# 42 "Vuna/Ir/TailMark.vuna"
let v_annotateBody = (fun (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_annotateAt (v_tailFuelOf ir)) arityOf) true) ir))

# 46 "Vuna/Ir/TailMark.vuna"
let v_annotateDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let tbl = (v_arityTableOf defs) in (B_dData_dResult.C_Result_Ok (((v_annotateDefsWith (v_arityOfTable tbl)) defs)))))

# 168 "Vuna/Ir/TailMark.vuna"
let rec v_tmcStripLams = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__123, dtb__124, dtb__125) -> (v_tmcStripLams dtb__125)
  | _ -> mc0
))

# 221 "Vuna/Ir/TailMark.vuna"
let rec v_spineOf = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) (acc : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__126, dtb__127, dtb__128) -> (((v_spineOf (fuel - 1)) dtb__127) (Core.C_List__x58__x58_ (dtb__128, acc)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = acc }
)))

# 257 "Vuna/Ir/TailMark.vuna"
let v_tmcAnd2 = (fun (_ufuel : int) (_uself : string) (a : (bool, bool) B_dData_dTuple.t_Tuple2) (b : (bool, bool) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if (B_dData_dTuple_dOps.v_firstOf a) then (B_dData_dTuple_dOps.v_firstOf b) else false); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf a) then true else (B_dData_dTuple_dOps.v_secondOf b)) })

# 253 "Vuna/Ir/TailMark.vuna"
let rec v_tmcEach = (fun (mc0 : int) (mc1 : string) (mc2 : (bool, bool) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__129, dtb__130) -> ((((v_tmcAnd2 mc0) mc1) dtb__129) (((v_tmcEach (mc0 - 1)) mc1) dtb__130))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Ir/TailMark.vuna"
let v_tmcAnd3 = (fun (fuel : int) (self : string) (a : (bool, bool) B_dData_dTuple.t_Tuple2) (b : (bool, bool) B_dData_dTuple.t_Tuple2) (c : (bool, bool) B_dData_dTuple.t_Tuple2) -> ((((v_tmcAnd2 fuel) self) ((((v_tmcAnd2 fuel) self) a) b)) c))

# 173 "Vuna/Ir/TailMark.vuna"
let rec v_tmcProbe = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__131) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__132) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__133) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__134) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__135) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__136) -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__137) -> (if (dtb__137 = self) then (if (if tail then true else dest) then { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dest } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = false }) else { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__138) -> (((((v_tmcProbe (fuel - 1)) self) true) dest) dtb__138)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__139, dtb__140, dtb__141) -> (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__141)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__142, dtb__143, dtb__144) -> (((((v_tmcApp (fuel - 1)) self) tail) dest) ir)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__145, dtb__146, dtb__147, dtb__148) -> ((((v_tmcCtorArgs (fuel - 1)) self) (if tail then true else dest)) dtb__148)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__149, dtb__150, dtb__151, dtb__152) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__149)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__153, dtb__154, dtb__155, dtb__156) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__153)) (((v_tmcFields (fuel - 1)) self) ((B_dData_dList.v_map (fun (f : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (B_dData_dTuple_dOps.v_secondOf (Obj.magic f)))) dtb__155)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__157, dtb__158) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__158))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__159) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__159))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__160, dtb__161, dtb__162) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__161)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__162))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__163, dtb__164, dtb__165) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__165)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__166, dtb__167, dtb__168) -> (((((v_tmcAnd3 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__166)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__167)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__168))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__169, dtb__170, dtb__171, dtb__172) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__171)) (((((v_tmcAlts (fuel - 1)) self) tail) dest) dtb__172))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> (((((v_tmcAnd3 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__173)) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__175)) ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__176)) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__177)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__178, dtb__179, dtb__180, dtb__181, dtb__182) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__182)
  | _ -> failwith "DT: impossible branch"
)))
# 203 "Vuna/Ir/TailMark.vuna"
and v_tmcApp = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (match (((v_spineOf fuel) ir) Core.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 } -> (match dtb__183 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__185) -> (if (dtb__185 = self) then (match (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__184)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if dtb__186 then (if tail then true else dest) else false); B_dData_dTuple.f_Tuple2_t2_u1 = dest }
  | _ -> failwith "DT: impossible branch"
) else (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__184)))
  | _ -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__183)) (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__184)))
)
  | _ -> failwith "DT: impossible branch"
))
# 231 "Vuna/Ir/TailMark.vuna"
and v_tmcCtorArgs = (fun (fuel : int) (self : string) (dest : bool) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match (B_dData_dList.v_reverse args) with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Core.C_List__x58__x58_ (dtb__188, dtb__189) -> (match (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__189)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__190; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__191 } -> (match (((((v_tmcProbe (fuel - 1)) self) false) dest) dtb__188) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (if dtb__190 then dtb__192 else false); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 241 "Vuna/Ir/TailMark.vuna"
and v_tmcFields = (fun (fuel : int) (self : string) (fields : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (f : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) f))) fields)))
# 245 "Vuna/Ir/TailMark.vuna"
and v_tmcAlts = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_IrAlt) -> (((((v_tmcProbe (fuel - 1)) self) tail) dest) (Vuna_dIr_dModel.v_irAltBodyOf a)))) alts)))
# 249 "Vuna/Ir/TailMark.vuna"
and v_tmcAltM = (fun (mc0 : int) (mc1 : string) (mc2 : bool) (mc3 : bool) (mc4 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (((((v_tmcProbe (mc0 - 1)) mc1) mc2) mc3) (Vuna_dIr_dModel.v_irAltBodyOf dtb__194))
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Ir/TailMark.vuna"
let v_tmcCandidate = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__195, dtb__196, dtb__197, dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> (let core = (v_tmcStripLams dtb__199) in (match (((((v_tmcProbe (64 + (16 * (Vuna_dIr_dModel.v_irSize core)))) dtb__195) true) false) core) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (if dtb__203 then dtb__204 else false)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
