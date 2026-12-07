open Vuna_runtime
# 28 "app/Vuna/Target/Native/Range.vuna"
let v_fullRange = { B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt }

# 34 "app/Vuna/Target/Native/Range.vuna"
let v_satAdd = (fun (a : int) (b : int) -> (if (b > 0) then (if (a > (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt - b)) then Vuna_dTarget_dNative_dAbi.v_nativeMaxInt else (a + b)) else (if (b < 0) then (if (a < (Vuna_dTarget_dNative_dAbi.v_nativeMinInt - b)) then Vuna_dTarget_dNative_dAbi.v_nativeMinInt else (a + b)) else a)))

# 40 "app/Vuna/Target/Native/Range.vuna"
let v_satSub = (fun (a : int) (b : int) -> (if (b > 0) then (if (a < (Vuna_dTarget_dNative_dAbi.v_nativeMinInt + b)) then Vuna_dTarget_dNative_dAbi.v_nativeMinInt else (a - b)) else (if (b < 0) then (if (a > (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt + b)) then Vuna_dTarget_dNative_dAbi.v_nativeMaxInt else (a - b)) else a)))

# 47 "app/Vuna/Target/Native/Range.vuna"
let v_magOf = (fun (a : int) -> (if (a < 0) then ((v_satSub 0) a) else a))

# 51 "app/Vuna/Target/Native/Range.vuna"
let v_satMul = (fun (a : int) (b : int) -> (if (if (a = 0) then true else (b = 0)) then 0 else (if (a = 1) then b else (if (b = 1) then a else (if (a = (0 - 1)) then ((v_satSub 0) b) else (if (b = (0 - 1)) then ((v_satSub 0) a) else (if (if (a = Vuna_dTarget_dNative_dAbi.v_nativeMinInt) then true else (b = Vuna_dTarget_dNative_dAbi.v_nativeMinInt)) then (if (if (a > 0) then true else (b > 0)) then Vuna_dTarget_dNative_dAbi.v_nativeMinInt else Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else (let ma = (v_magOf a) in (let mb = (v_magOf b) in (let neg = (if (if (a < 0) then (b > 0) else false) then true else (if (a > 0) then (b < 0) else false)) in (if (ma > (
# 69 "app/Vuna/Target/Native/Range.vuna"
try (if mb = 0 then failwith "division by zero" else Vuna_dTarget_dNative_dAbi.v_nativeMaxInt / mb) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Range.vuna:69:14" dt_at_exn)) then (if neg then Vuna_dTarget_dNative_dAbi.v_nativeMinInt else Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) else (if neg then (0 - (ma * mb)) else (ma * mb)))))))))))))

# 75 "app/Vuna/Target/Native/Range.vuna"
let v_fitsAdd = (fun (a : int) (b : int) -> (if (b >= 0) then (a <= (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt - b)) else (a >= (Vuna_dTarget_dNative_dAbi.v_nativeMinInt - b))))

# 78 "app/Vuna/Target/Native/Range.vuna"
let v_fitsSub = (fun (a : int) (b : int) -> (if (b >= 0) then (a >= (Vuna_dTarget_dNative_dAbi.v_nativeMinInt + b)) else (a <= (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt + b))))

# 82 "app/Vuna/Target/Native/Range.vuna"
let v_fitsMul = (fun (a : int) (b : int) -> (if (if (a = 0) then true else (b = 0)) then true else (if (if (a = 1) then true else (b = 1)) then true else (if (a = (0 - 1)) then (b <> Vuna_dTarget_dNative_dAbi.v_nativeMinInt) else (if (b = (0 - 1)) then (a <> Vuna_dTarget_dNative_dAbi.v_nativeMinInt) else (if (if (a = Vuna_dTarget_dNative_dAbi.v_nativeMinInt) then true else (b = Vuna_dTarget_dNative_dAbi.v_nativeMinInt)) then false else ((v_magOf a) <= (
# 91 "app/Vuna/Target/Native/Range.vuna"
try (if (v_magOf b) = 0 then failwith "division by zero" else Vuna_dTarget_dNative_dAbi.v_nativeMaxInt / (v_magOf b)) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Range.vuna:91:74" dt_at_exn))))))))

# 95 "app/Vuna/Target/Native/Range.vuna"
let v_overflowFree = (fun (mc0 : string) (mc1 : (int, int) B_dData_dTuple.t_Tuple2) (mc2 : (int, int) B_dData_dTuple.t_Tuple2) -> (if (mc0 = "+") then (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1 } -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> (if ((v_fitsAdd dtb__0) dtb__2) then ((v_fitsAdd dtb__1) dtb__3) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (if (mc0 = "-") then (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__4; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 } -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__7 } -> (if ((v_fitsSub dtb__4) dtb__7) then ((v_fitsSub dtb__5) dtb__6) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else (if (mc0 = "*") then (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 } -> (if (if (if ((v_fitsMul dtb__8) dtb__10) then ((v_fitsMul dtb__8) dtb__11) else false) then ((v_fitsMul dtb__9) dtb__10) else false) then ((v_fitsMul dtb__9) dtb__11) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else false))))

# 102 "app/Vuna/Target/Native/Range.vuna"
let v_nonNegative = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> (dtb__12 >= 0)
  | _ -> failwith "DT: impossible branch"
))

# 108 "app/Vuna/Target/Native/Range.vuna"
let v_minInt2 = (fun (a : int) (b : int) -> (if (a <= b) then a else b))

# 111 "app/Vuna/Target/Native/Range.vuna"
let v_maxInt2 = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 114 "app/Vuna/Target/Native/Range.vuna"
let rec v_lookupRange = (fun (mc0 : int) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__16; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__17; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__18 } -> (if (dtb__16 = mc0) then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__18 } else ((v_lookupRange mc0) dtb__15))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> v_fullRange
  | _ -> failwith "DT: impossible branch"
))

# 118 "app/Vuna/Target/Native/Range.vuna"
let v_addRanges = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) (mc1 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__19; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__20 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__21; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_satAdd dtb__19) dtb__21); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_satAdd dtb__20) dtb__22) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 121 "app/Vuna/Target/Native/Range.vuna"
let v_subRanges = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) (mc1 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__24 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__26 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_satSub dtb__23) dtb__26); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_satSub dtb__24) dtb__25) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 124 "app/Vuna/Target/Native/Range.vuna"
let v_mulRanges = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) (mc1 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__27; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__28 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__29; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__30 } -> (let p1 = ((v_satMul dtb__27) dtb__29) in (let p2 = ((v_satMul dtb__27) dtb__30) in (let p3 = ((v_satMul dtb__28) dtb__29) in (let p4 = ((v_satMul dtb__28) dtb__30) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_minInt2 ((v_minInt2 p1) p2)) ((v_minInt2 p3) p4)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_maxInt2 ((v_maxInt2 p1) p2)) ((v_maxInt2 p3) p4)) }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 133 "app/Vuna/Target/Native/Range.vuna"
let v_clampNonNeg = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__31; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__32 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_maxInt2 0) dtb__31); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_maxInt2 0) dtb__32) }
  | _ -> failwith "DT: impossible branch"
))

# 138 "app/Vuna/Target/Native/Range.vuna"
let v_divRange = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) (mc1 : int) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__34 } -> (if (mc1 <= 0) then v_fullRange else (if (dtb__33 >= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (
# 142 "app/Vuna/Target/Native/Range.vuna"
try (if mc1 = 0 then failwith "division by zero" else dtb__33 / mc1) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Range.vuna:142:9" dt_at_exn); B_dData_dTuple.f_Tuple2_t2_u1 = (
# 142 "app/Vuna/Target/Native/Range.vuna"
try (if mc1 = 0 then failwith "division by zero" else dtb__34 / mc1) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Range.vuna:142:17" dt_at_exn) } else (let b = (
# 145 "app/Vuna/Target/Native/Range.vuna"
try (if mc1 = 0 then failwith "division by zero" else ((v_maxInt2 (v_magOf dtb__33)) (v_magOf dtb__34)) / mc1) with dt_at_exn -> dt_at_reraise "app/Vuna/Target/Native/Range.vuna:145:41" dt_at_exn) in (if (b >= (Vuna_dTarget_dNative_dAbi.v_nativeMaxInt - 1)) then v_fullRange else { B_dData_dTuple.f_Tuple2_t2_u0 = (0 - (b + 1)); B_dData_dTuple.f_Tuple2_t2_u1 = (b + 1) }))))
  | _ -> failwith "DT: impossible branch"
))

# 150 "app/Vuna/Target/Native/Range.vuna"
let rec v_rangeOfRt = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (mc1 = "+") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__35, dtb__36) -> (match dtb__36 with
  | Core.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__38 with
  | Core.C_List_Nil -> ((v_addRanges ((v_rangeOf mc0) dtb__35)) ((v_rangeOf mc0) dtb__37))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "-") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__40 with
  | Core.C_List__x58__x58_ (dtb__41, dtb__42) -> (match dtb__42 with
  | Core.C_List_Nil -> ((v_subRanges ((v_rangeOf mc0) dtb__39)) ((v_rangeOf mc0) dtb__41))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "*") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__44 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (match dtb__46 with
  | Core.C_List_Nil -> ((v_mulRanges ((v_rangeOf mc0) dtb__43)) ((v_rangeOf mc0) dtb__45))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "/") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (match dtb__48 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> (match dtb__49 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__51) -> (match dtb__50 with
  | Core.C_List_Nil -> ((v_divRange ((v_rangeOf mc0) dtb__47)) dtb__51)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "bitAnd") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__53 with
  | Core.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__56) -> (match dtb__55 with
  | Core.C_List_Nil -> (if (dtb__56 >= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_minInt2 dtb__56) Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) } else v_fullRange)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "natFromInt") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__58 with
  | Core.C_List_Nil -> (v_clampNonNeg ((v_rangeOf mc0) dtb__57))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "natToInt") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__60 with
  | Core.C_List_Nil -> (v_clampNonNeg ((v_rangeOf mc0) dtb__59))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "natAdd") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__61, dtb__62) -> (match dtb__62 with
  | Core.C_List__x58__x58_ (dtb__63, dtb__64) -> (match dtb__64 with
  | Core.C_List_Nil -> (v_clampNonNeg ((v_addRanges ((v_rangeOf mc0) dtb__61)) ((v_rangeOf mc0) dtb__63)))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else (if (mc1 = "natSub") then (match mc2 with
  | Core.C_List__x58__x58_ (dtb__65, dtb__66) -> (match dtb__66 with
  | Core.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__68 with
  | Core.C_List_Nil -> (v_clampNonNeg ((v_subRanges ((v_rangeOf mc0) dtb__65)) ((v_rangeOf mc0) dtb__67)))
  | _ -> v_fullRange
)
  | _ -> v_fullRange
)
  | _ -> v_fullRange
) else v_fullRange))))))))))
# 162 "app/Vuna/Target/Native/Range.vuna"
and v_rangeOf = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__69, dtb__70) -> (((v_rangeOfRt mc0) (Vuna_dIr_dSym.v_irRtSymText dtb__69)) dtb__70)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__71) -> ((v_rangeOf mc0) dtb__71)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__72, dtb__73, dtb__74) -> ((v_rangeOf mc0) dtb__74)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__75) -> ((v_lookupRange (dtb__75).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__76) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__76; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__76 }
  | _ -> v_fullRange
))

# 182 "app/Vuna/Target/Native/Range.vuna"
let v_flipCmp = (fun (mc0 : string) -> (if (mc0 = "bi_lt_int") then (B_dData_dMaybe.C_Maybe_Just ("bi_gt_int")) else (if (mc0 = "bi_gt_int") then (B_dData_dMaybe.C_Maybe_Just ("bi_lt_int")) else (if (mc0 = "bi_le_int") then (B_dData_dMaybe.C_Maybe_Just ("bi_ge_int")) else (if (mc0 = "bi_ge_int") then (B_dData_dMaybe.C_Maybe_Just ("bi_le_int")) else (if (mc0 = "bi_eq_int") then (B_dData_dMaybe.C_Maybe_Just ("bi_eq_int")) else (if (mc0 = "bi_neq_int") then (B_dData_dMaybe.C_Maybe_Just ("bi_neq_int")) else B_dData_dMaybe.C_Maybe_Nothing)))))))

# 174 "app/Vuna/Target/Native/Range.vuna"
let v_cmpShape = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__77) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__78) -> (match (v_flipCmp mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__79; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__77; B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__78).Vuna_dIr_dModel.f_IrBinder_irBinderId }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__80) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__81) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = mc0; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__81; B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__80).Vuna_dIr_dModel.f_IrBinder_irBinderId }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 192 "app/Vuna/Target/Native/Range.vuna"
let v_thenRange = (fun (mc0 : string) (mc1 : int) -> (if (mc0 = "bi_lt_int") then (if (mc1 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt; B_dData_dTuple.f_Tuple2_t2_u1 = (mc1 - 1) }))) else (if (mc0 = "bi_le_int") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 })) else (if (mc0 = "bi_gt_int") then (if (mc1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (mc1 + 1); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt }))) else (if (mc0 = "bi_ge_int") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt })) else (if (mc0 = "bi_eq_int") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 })) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 201 "app/Vuna/Target/Native/Range.vuna"
let v_elseRange = (fun (mc0 : string) (mc1 : int) -> (if (mc0 = "bi_lt_int") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt })) else (if (mc0 = "bi_le_int") then (if (mc1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (mc1 + 1); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt }))) else (if (mc0 = "bi_gt_int") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 })) else (if (mc0 = "bi_ge_int") then (if (mc1 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt; B_dData_dTuple.f_Tuple2_t2_u1 = (mc1 - 1) }))) else (if (mc0 = "bi_neq_int") then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc1; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 })) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 209 "app/Vuna/Target/Native/Range.vuna"
let v_intersectRange = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) (mc1 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__82; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__83 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__84; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__85 } -> (let lo = ((v_maxInt2 dtb__82) dtb__84) in (let hi = ((v_minInt2 dtb__83) dtb__85) in (if (lo <= hi) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = lo; B_dData_dTuple.f_Tuple2_t2_u1 = hi })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 217 "app/Vuna/Target/Native/Range.vuna"
let v_narrow = (fun (env : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (binderId : int) (new_ : (int, int) B_dData_dTuple.t_Tuple2) -> (let nd_uscrut3 = ((v_intersectRange ((v_lookupRange binderId) env)) new_) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match dtb__86 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__87; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__88 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = binderId; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__87; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__88 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))

# 223 "app/Vuna/Target/Native/Range.vuna"
let v_factsThen = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__89, dtb__90) -> (match dtb__90 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__92 with
  | Core.C_List__x58__x58_ (dtb__93, dtb__94) -> (match dtb__94 with
  | Core.C_List_Nil -> (let nd_uscrut11 = (((v_cmpShape (Vuna_dIr_dSym.v_irRtSymText dtb__89)) dtb__91) dtb__93) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__96; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__97; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__98 } -> (match ((v_thenRange dtb__96) dtb__97) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (((v_narrow mc0) dtb__98) dtb__99)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 233 "app/Vuna/Target/Native/Range.vuna"
let v_factsElse = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__100, dtb__101) -> (match dtb__101 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__103 with
  | Core.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__105 with
  | Core.C_List_Nil -> (let nd_uscrut11 = (((v_cmpShape (Vuna_dIr_dSym.v_irRtSymText dtb__100)) dtb__102) dtb__104) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (match dtb__106 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__107; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__108; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__109 } -> (match ((v_elseRange dtb__107) dtb__108) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (((v_narrow mc0) dtb__109) dtb__110)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 248 "app/Vuna/Target/Native/Range.vuna"
let rec v_scrutBinderId = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__111) -> (v_scrutBinderId dtb__111)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__112, dtb__113, dtb__114) -> (v_scrutBinderId dtb__114)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__115) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__115).Vuna_dIr_dModel.f_IrBinder_irBinderId))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 255 "app/Vuna/Target/Native/Range.vuna"
let v_factsNatZero = (fun (env : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> (match (v_scrutBinderId scrut) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (((v_narrow env) dtb__116) { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = 0 })
  | _ -> failwith "DT: impossible branch"
))

# 262 "app/Vuna/Target/Native/Range.vuna"
let v_factsNatSucc = (fun (env : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> (match (v_scrutBinderId scrut) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (((v_narrow env) dtb__117) { B_dData_dTuple.f_Tuple2_t2_u0 = 1; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt })
  | _ -> failwith "DT: impossible branch"
))

# 269 "app/Vuna/Target/Native/Range.vuna"
let[@tail_mod_cons] rec v_runtimeBindersOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__118, dtb__119) -> (if (dtb__118).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_runtimeBindersOf dtb__119) else (Core.C_List__x58__x58_ (dtb__118, (v_runtimeBindersOf dtb__119))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 277 "app/Vuna/Target/Native/Range.vuna"
let v_factsLet = (fun (env : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_runtimeBindersOf bs) in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__120, dtb__121) -> (match dtb__121 with
  | Core.C_List_Nil -> (let r = ((v_rangeOf env) scrut) in (let known = (if ((B_dData_dTuple_dOps.v_firstOf r) <> Vuna_dTarget_dNative_dAbi.v_nativeMinInt) then true else ((B_dData_dTuple_dOps.v_secondOf r) <> Vuna_dTarget_dNative_dAbi.v_nativeMaxInt)) in (if known then (((v_narrow env) (dtb__120).Vuna_dIr_dModel.f_IrBinder_irBinderId) r) else Core.C_List_Nil)))
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
)))
