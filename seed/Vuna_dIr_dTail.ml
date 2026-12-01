open Vuna_runtime
# 25 "Vuna/Ir/Tail.vuna"
let v_addDef = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__0, dtb__1, dtb__2, dtb__3) -> mc0
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8, dtb__9, dtb__10, dtb__11) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__4) dtb__5) mc0)
  | _ -> failwith "DT: impossible branch"
))

# 22 "Vuna/Ir/Tail.vuna"
let v_arityTableOf = (fun (defs : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (((B_dData_dList.v_foldl v_addDef) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) defs))

# 29 "Vuna/Ir/Tail.vuna"
let v_arityOfTable = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl))

# 32 "Vuna/Ir/Tail.vuna"
let v_tailFuelOf = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (64 + (16 * (Vuna_dIr_dModel.v_irSize ir))))

# 59 "Vuna/Ir/Tail.vuna"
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
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__64, dtb__65, dtb__66) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 88 "Vuna/Ir/Tail.vuna"
and v_stripField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf p); B_dData_dPair.f_Pair_second = ((v_stripTailAt fuel) (B_dData_dPair.v_secondOf p)) })
# 91 "Vuna/Ir/Tail.vuna"
and v_stripAlt = (fun (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_stripTailAt fuel) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 94 "Vuna/Ir/Tail.vuna"
and v_stripAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (((v_stripAlt mc0) dtb__67)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Ir/Tail.vuna"
let v_stripTail = (fun (ir : Vuna_dIr_dModel.t_Ir) -> ((v_stripTailAt (v_tailFuelOf ir)) ir))

# 98 "Vuna/Ir/Tail.vuna"
let rec v_annotateAt = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (tail : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__68) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__69) -> (if tail then (let nd_uscrut5 = (arityOf dtb__69) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (if (dtb__70 = 0) then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__69)))) else (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__69)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__69))
)) else (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__69)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__71, dtb__72, dtb__73, dtb__74) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__71, dtb__72, dtb__73, ((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__74)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__75, dtb__76, dtb__77, dtb__78) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__75), dtb__76, dtb__77, dtb__78))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__79, dtb__80, dtb__81, dtb__82) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__79), dtb__80, ((B_dData_dList.v_map ((v_annotateField (fuel - 1)) arityOf)) dtb__81), dtb__82))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__83) -> (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRt (dtb__83)))) else (Vuna_dIr_dModel.C_Ir_IrRt (dtb__83)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__84, dtb__85) -> (let args2 = ((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__85) in (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__84, args2)))) else (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__84, args2))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__86, dtb__87, dtb__88) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__86, dtb__87, ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__88)))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__89) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__90) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__91) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__92) -> ir
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__93, dtb__94, dtb__95) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__93, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__94), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__95)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__96, dtb__97, dtb__98) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__96, dtb__97, ((((v_annotateAt (fuel - 1)) arityOf) true) dtb__98)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__99, dtb__100, dtb__101) -> (let f2 = ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__100) in (let a2 = ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__101) in (if tail then (Vuna_dIr_dModel.C_Ir_IrTail ((Vuna_dIr_dModel.C_Ir_IrApp (dtb__99, f2, a2)))) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__99, f2, a2)))))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__102) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__102)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__103, dtb__104, dtb__105) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__103), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__104), ((((v_annotateAt (fuel - 1)) arityOf) tail) dtb__105)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__106, dtb__107, dtb__108, dtb__109) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__106, dtb__107, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__108), ((B_dData_dList.v_map (((v_annotateAlt (fuel - 1)) arityOf) tail)) dtb__109)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__110, dtb__111, dtb__112, dtb__113, dtb__114) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_annotateAt (fuel - 1)) arityOf) false) dtb__110), dtb__111, ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__112), ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__113), ((((v_annotateAltMaybe (fuel - 1)) arityOf) tail) dtb__114)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__115) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (((v_annotateAt (fuel - 1)) arityOf) false)) dtb__115)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__116, dtb__117, dtb__118, dtb__119, dtb__120) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__116, dtb__117, dtb__118, dtb__119, ((((v_annotateAt (fuel - 1)) arityOf) false) dtb__120)))
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__121, dtb__122, dtb__123) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 140 "Vuna/Ir/Tail.vuna"
and v_annotateField = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf p); B_dData_dPair.f_Pair_second = ((((v_annotateAt fuel) arityOf) false) (B_dData_dPair.v_secondOf p)) })
# 143 "Vuna/Ir/Tail.vuna"
and v_annotateAlt = (fun (fuel : int) (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (tail : bool) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_annotateAt fuel) arityOf) tail) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 147 "Vuna/Ir/Tail.vuna"
and v_annotateAltMaybe = (fun (mc0 : int) (mc1 : (string) -> int B_dData_dMaybe.t_Maybe) (mc2 : bool) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__124) -> (B_dData_dMaybe.C_Maybe_Just (((((v_annotateAlt mc0) mc1) mc2) dtb__124)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Ir/Tail.vuna"
let v_annotateDef = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__125, dtb__126, dtb__127, dtb__128) -> mc1
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__129, dtb__130, dtb__131, dtb__132, ((((v_annotateAt (v_tailFuelOf dtb__133)) mc0) true) dtb__133), dtb__134, dtb__135, dtb__136))
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Ir/Tail.vuna"
let v_annotateDefsWith = (fun (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (defs : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> ((B_dData_dList.v_map (v_annotateDef arityOf)) defs))

# 44 "Vuna/Ir/Tail.vuna"
let v_annotateBody = (fun (arityOf : (string) -> int B_dData_dMaybe.t_Maybe) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_annotateAt (v_tailFuelOf ir)) arityOf) true) ir))

# 48 "Vuna/Ir/Tail.vuna"
let v_annotateDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (let tbl = (v_arityTableOf defs) in (B_dData_dResult.C_Result_Ok (((v_annotateDefsWith (v_arityOfTable tbl)) defs)))))

# 173 "Vuna/Ir/Tail.vuna"
let rec v_tmcStripLams = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__137, dtb__138, dtb__139) -> (v_tmcStripLams dtb__139)
  | _ -> mc0
))

# 227 "Vuna/Ir/Tail.vuna"
let rec v_spineOf = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) (acc : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = ir; B_dData_dPair.f_Pair_second = acc } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__140, dtb__141, dtb__142) -> (((v_spineOf (fuel - 1)) dtb__141) (B_dData_dList.C_List__x58__x58_ (dtb__142, acc)))
  | _ -> { B_dData_dPair.f_Pair_first = ir; B_dData_dPair.f_Pair_second = acc }
)))

# 263 "Vuna/Ir/Tail.vuna"
let v_tmcAnd2 = (fun (_ufuel : int) (_uself : string) (a : (bool, bool) B_dData_dPair.t_Pair) (b : (bool, bool) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (if (B_dData_dPair.v_firstOf a) then (B_dData_dPair.v_firstOf b) else false); B_dData_dPair.f_Pair_second = (if (B_dData_dPair.v_secondOf a) then true else (B_dData_dPair.v_secondOf b)) })

# 259 "Vuna/Ir/Tail.vuna"
let rec v_tmcEach = (fun (mc0 : int) (mc1 : string) (mc2 : (bool, bool) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> ((((v_tmcAnd2 mc0) mc1) dtb__143) (((v_tmcEach (mc0 - 1)) mc1) dtb__144))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Ir/Tail.vuna"
let v_tmcAnd3 = (fun (fuel : int) (self : string) (a : (bool, bool) B_dData_dPair.t_Pair) (b : (bool, bool) B_dData_dPair.t_Pair) (c : (bool, bool) B_dData_dPair.t_Pair) -> ((((v_tmcAnd2 fuel) self) ((((v_tmcAnd2 fuel) self) a) b)) c))

# 178 "Vuna/Ir/Tail.vuna"
let rec v_tmcProbe = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__145) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__146) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__147) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__148) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__149) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__150) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__151, dtb__152, dtb__153) -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__154) -> (if (dtb__154 = self) then (if (if tail then true else dest) then { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dest } else { B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = false }) else { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__155) -> (((((v_tmcProbe (fuel - 1)) self) true) dest) dtb__155)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__156, dtb__157, dtb__158) -> (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__158)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__159, dtb__160, dtb__161) -> (((((v_tmcApp (fuel - 1)) self) tail) dest) ir)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__162, dtb__163, dtb__164, dtb__165) -> ((((v_tmcCtorArgs (fuel - 1)) self) (if tail then true else dest)) dtb__165)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__166, dtb__167, dtb__168, dtb__169) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__166)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__170, dtb__171, dtb__172, dtb__173) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__170)) (((v_tmcFields (fuel - 1)) self) ((B_dData_dList.v_map (fun (f : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> (B_dData_dPair.v_secondOf (Obj.magic f)))) dtb__172)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__174, dtb__175) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__175))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__176) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__176))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__177, dtb__178, dtb__179) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__178)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__179))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__180, dtb__181, dtb__182) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__182)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__183, dtb__184, dtb__185) -> (((((v_tmcAnd3 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__183)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__184)) (((((v_tmcProbe (fuel - 1)) self) tail) dest) dtb__185))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__186, dtb__187, dtb__188, dtb__189) -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__188)) (((((v_tmcAlts (fuel - 1)) self) tail) dest) dtb__189))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__190, dtb__191, dtb__192, dtb__193, dtb__194) -> (((((v_tmcAnd3 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__190)) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__192)) ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__193)) (((((v_tmcAltM (fuel - 1)) self) tail) dest) dtb__194)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__195, dtb__196, dtb__197, dtb__198, dtb__199) -> (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__199)
  | _ -> failwith "DT: impossible branch"
)))
# 209 "Vuna/Ir/Tail.vuna"
and v_tmcApp = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (ir : Vuna_dIr_dModel.t_Ir) -> (match (((v_spineOf fuel) ir) B_dData_dList.C_List_Nil) with
  | { B_dData_dPair.f_Pair_first = dtb__200; B_dData_dPair.f_Pair_second = dtb__201 } -> (match dtb__200 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__202) -> (if (dtb__202 = self) then (match (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__201)) with
  | { B_dData_dPair.f_Pair_first = dtb__203; B_dData_dPair.f_Pair_second = dtb__204 } -> { B_dData_dPair.f_Pair_first = (if dtb__203 then (if tail then true else dest) else false); B_dData_dPair.f_Pair_second = dest }
  | _ -> failwith "DT: impossible branch"
) else (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__201)))
  | _ -> ((((v_tmcAnd2 (fuel - 1)) self) (((((v_tmcProbe (fuel - 1)) self) false) false) dtb__200)) (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__201)))
)
  | _ -> failwith "DT: impossible branch"
))
# 237 "Vuna/Ir/Tail.vuna"
and v_tmcCtorArgs = (fun (fuel : int) (self : string) (dest : bool) (args : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match (B_dData_dList.v_reverse args) with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (match (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) a))) dtb__206)) with
  | { B_dData_dPair.f_Pair_first = dtb__207; B_dData_dPair.f_Pair_second = dtb__208 } -> (match (((((v_tmcProbe (fuel - 1)) self) false) dest) dtb__205) with
  | { B_dData_dPair.f_Pair_first = dtb__209; B_dData_dPair.f_Pair_second = dtb__210 } -> { B_dData_dPair.f_Pair_first = (if dtb__207 then dtb__209 else false); B_dData_dPair.f_Pair_second = dtb__210 }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 247 "Vuna/Ir/Tail.vuna"
and v_tmcFields = (fun (fuel : int) (self : string) (fields : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (f : Vuna_dIr_dModel.t_Ir) -> (((((v_tmcProbe (fuel - 1)) self) false) false) f))) fields)))
# 251 "Vuna/Ir/Tail.vuna"
and v_tmcAlts = (fun (fuel : int) (self : string) (tail : bool) (dest : bool) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (((v_tmcEach (fuel - 1)) self) ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_IrAlt) -> (((((v_tmcProbe (fuel - 1)) self) tail) dest) (Vuna_dIr_dModel.v_irAltBodyOf a)))) alts)))
# 255 "Vuna/Ir/Tail.vuna"
and v_tmcAltM = (fun (mc0 : int) (mc1 : string) (mc2 : bool) (mc3 : bool) (mc4 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (((((v_tmcProbe (mc0 - 1)) mc1) mc2) mc3) (Vuna_dIr_dModel.v_irAltBodyOf dtb__211))
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = false }
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Ir/Tail.vuna"
let v_tmcCandidate = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216, dtb__217, dtb__218, dtb__219) -> (let core = (v_tmcStripLams dtb__216) in (match (((((v_tmcProbe (64 + (16 * (Vuna_dIr_dModel.v_irSize core)))) dtb__212) true) false) core) with
  | { B_dData_dPair.f_Pair_first = dtb__220; B_dData_dPair.f_Pair_second = dtb__221 } -> (if dtb__220 then dtb__221 else false)
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dIr_dModel.C_IrDef_IrExternDef (dtb__222, dtb__223, dtb__224, dtb__225) -> false
  | _ -> failwith "DT: impossible branch"
))
