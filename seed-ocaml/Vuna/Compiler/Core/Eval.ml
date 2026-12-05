open Vuna_runtime
# 22 "Vuna/Compiler/Core/Eval.vuna"
let rec v_lookupEnv = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_lookupEnv (mc0 - 1)) dtb__1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Core/Eval.vuna"
let v_evalFuelMax = 1000000

# 70 "Vuna/Compiler/Core/Eval.vuna"
let v_evalAlt = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_CaseAlt) -> (match mc1 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__2; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__3; Core_dTerm.f_CaseAlt_caseAltBody = dtb__4 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__2; Core_dTerm.f_VCaseAlt_vCaseAltBinders = (Core_dTerm.v_binderPairs dtb__3); Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = mc0; Core_dTerm.f_Closure_closureBody = dtb__4 } }
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_evalAlts = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (B_dData_dList.C_List__x58__x58_ (((v_evalAlt mc0) dtb__5), ((v_evalAlts mc0) dtb__6)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Core/Eval.vuna"
let v_catchAllEnv = (fun (alt : Core_dTerm.t_VCaseAlt) (scrut : Core_dTerm.t_Value) (env : Core_dTerm.t_Value B_dData_dList.t_List) -> (match (alt).Core_dTerm.f_VCaseAlt_vCaseAltBinders with
  | B_dData_dList.C_List_Nil -> env
  | _ -> (B_dData_dList.C_List__x58__x58_ (scrut, env))
))

# 174 "Vuna/Compiler/Core/Eval.vuna"
let v_spineAppend = (fun (mc0 : Core_dTerm.t_Neutral) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__7, dtb__8) -> (Core_dTerm.C_Neutral_NGlobal (dtb__7, ((B_dData_dList.v_append dtb__8) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Neutral_NVar (dtb__9, dtb__10, dtb__11) -> (Core_dTerm.C_Neutral_NVar (dtb__9, dtb__10, ((B_dData_dList.v_append dtb__11) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
))

# 319 "Vuna/Compiler/Core/Eval.vuna"
let v_asInt = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VInt (dtb__12) -> (B_dData_dMaybe.C_Maybe_Just (dtb__12))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 325 "Vuna/Compiler/Core/Eval.vuna"
let v_natMax = 4611686018427387903

# 328 "Vuna/Compiler/Core/Eval.vuna"
let v_natClamp = (fun (n : int) -> (if (n <= 0) then 0 else (if (n >= v_natMax) then v_natMax else n)))

# 331 "Vuna/Compiler/Core/Eval.vuna"
let v_natSatAdd = (fun (a : int) (b : int) -> (if (a > (v_natMax - b)) then v_natMax else (a + b)))

# 92 "Vuna/Compiler/Core/Eval.vuna"
let v_evalConValue = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VNat (0))
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut2 = args in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__14 with
  | B_dData_dList.C_List_Nil -> (match dtb__13 with
  | Core_dTerm.C_Value_VNat (dtb__15) -> (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__15) 1)))
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
)
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
)
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
)) else (Core_dTerm.C_Value_VCon (c, args)))))

# 334 "Vuna/Compiler/Core/Eval.vuna"
let v_natSatMul = (fun (a : int) (b : int) -> (if (if (a <= 0) then true else (b <= 0)) then 0 else (if (a > (
# 334 "Vuna/Compiler/Core/Eval.vuna"
try (if b = 0 then failwith "division by zero" else v_natMax / b) with dt_at_exn -> dt_at_reraise "Vuna/Compiler/Core/Eval.vuna:334:54" dt_at_exn)) then v_natMax else (a * b))))

# 337 "Vuna/Compiler/Core/Eval.vuna"
let v_natTruncSub = (fun (a : int) (b : int) -> (if (a <= b) then 0 else (a - b)))

# 340 "Vuna/Compiler/Core/Eval.vuna"
let v_natValue = (fun (n : int) -> (Core_dTerm.C_Value_VNat ((v_natClamp n))))

# 343 "Vuna/Compiler/Core/Eval.vuna"
let v_natValueMaybe = (fun (n : int) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VNat ((v_natClamp n))))))

# 346 "Vuna/Compiler/Core/Eval.vuna"
let rec v_natValueToInt = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__16, dtb__17) -> ((v_natApplyInt dtb__16) dtb__17)
  | Core_dTerm.C_Value_VNeutral (dtb__18) -> (match dtb__18 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__19, dtb__20) -> ((v_natCtorInt dtb__19) dtb__20)
  | Core_dTerm.C_Neutral_NVar (dtb__21, dtb__22, dtb__23) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__24, dtb__25) -> ((v_natCtorInt dtb__24) dtb__25)
  | Core_dTerm.C_Value_VNat (dtb__26) -> (B_dData_dMaybe.C_Maybe_Just (dtb__26))
  | Core_dTerm.C_Value_VInt (dtb__27) -> (B_dData_dMaybe.C_Maybe_Just (dtb__27))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 357 "Vuna/Compiler/Core/Eval.vuna"
and v_natApplyInt = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__28) -> (match dtb__28 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__29, dtb__30) -> (match dtb__30 with
  | B_dData_dList.C_List_Nil -> (if (dtb__29 = Base_dIntrinsics.v_natSuccCtor) then (v_natSuccInt mc1) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VCon (dtb__31, dtb__32) -> (match dtb__32 with
  | B_dData_dList.C_List_Nil -> (if (dtb__31 = Base_dIntrinsics.v_natSuccCtor) then (v_natSuccInt mc1) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 362 "Vuna/Compiler/Core/Eval.vuna"
and v_natSuccInt = (fun (a : Core_dTerm.t_Value) -> (match (v_natValueToInt a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (B_dData_dMaybe.C_Maybe_Just (((v_natSatAdd dtb__33) 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 368 "Vuna/Compiler/Core/Eval.vuna"
and v_natCtorInt = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut2 = args in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__35 with
  | B_dData_dList.C_List_Nil -> (match (v_natValueToInt dtb__34) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (B_dData_dMaybe.C_Maybe_Just (((v_natSatAdd dtb__36) 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 384 "Vuna/Compiler/Core/Eval.vuna"
let v_asNat = (fun (v : Core_dTerm.t_Value) -> (v_natValueToInt v))

# 440 "Vuna/Compiler/Core/Eval.vuna"
let rec v_floatMantissaGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : bool) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : bool) (mc6 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (if (dtb__37 = 46) then (((((((v_floatMantissaGo dtb__38) false) mc2) mc3) mc4) mc5) mc6) else (if (if (dtb__37 >= 48) then (dtb__37 <= 57) else false) then (if (if (B_dData_dBool.v_not mc5) then (dtb__37 = 48) else false) then (if mc1 then (((((((v_floatMantissaGo dtb__38) true) mc2) mc3) mc4) false) mc6) else (((((((v_floatMantissaGo dtb__38) false) mc2) (mc3 + 1)) mc4) false) mc6)) else (if (mc4 < 18) then (if mc1 then (((((((v_floatMantissaGo dtb__38) true) ((mc2 * 10) + (dtb__37 - 48))) mc3) (mc4 + 1)) true) mc6) else (((((((v_floatMantissaGo dtb__38) false) ((mc2 * 10) + (dtb__37 - 48))) (mc3 + 1)) (mc4 + 1)) true) mc6)) else (if mc1 then (((((((v_floatMantissaGo dtb__38) true) mc2) mc3) mc4) true) (mc6 + 1)) else (((((((v_floatMantissaGo dtb__38) false) mc2) (mc3 + 1)) mc4) true) (mc6 + 1))))) else (((((((v_floatMantissaGo dtb__38) mc1) mc2) mc3) mc4) mc5) mc6)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = (mc3 - mc6) }
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Core/Eval.vuna"
let v_floatMantissaOf = (fun (cs : int B_dData_dList.t_List) -> (((((((v_floatMantissaGo cs) true) 0) 0) 0) false) 0))

# 475 "Vuna/Compiler/Core/Eval.vuna"
let rec v_charsAre = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (if (dtb__39 = dtb__41) then ((v_charsAre dtb__40) dtb__42) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vuna/Compiler/Core/Eval.vuna"
let rec v_digitsOfChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (if (if (dtb__43 >= 48) then (dtb__43 <= 57) else false) then ((v_digitsOfChars dtb__44) ((mc1 * 10) + (dtb__43 - 48))) else ((v_digitsOfChars dtb__44) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 429 "Vuna/Compiler/Core/Eval.vuna"
let v_expOfChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__45, dtb__46) -> (if (dtb__45 = 45) then (0 - ((v_digitsOfChars dtb__46) 0)) else (if (dtb__45 = 43) then ((v_digitsOfChars dtb__46) 0) else ((v_digitsOfChars mc0) 0)))
  | _ -> ((v_digitsOfChars mc0) 0)
))

# 424 "Vuna/Compiler/Core/Eval.vuna"
let rec v_floatSplitExpGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (if (dtb__47 = 101) then true else (dtb__47 = 69)) then { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (v_expOfChars dtb__48) } else ((v_floatSplitExpGo dtb__48) (B_dData_dList.C_List__x58__x58_ (dtb__47, mc1))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Compiler/Core/Eval.vuna"
let v_floatSplitExp = (fun (cs : int B_dData_dList.t_List) -> ((v_floatSplitExpGo cs) B_dData_dList.C_List_Nil))

# 487 "Vuna/Compiler/Core/Eval.vuna"
let rec v_pow10Of = (fun (n : int) -> (if (n <= 0) then 1 else (if (n > 18) then 1000000000000000000 else ((v_pow10Of (n - 1)) * 10))))

# 465 "Vuna/Compiler/Core/Eval.vuna"
let rec v_pow10Float = (fun (n : int) -> (if (n <= 0) then 1.0 else (if (n <= 18) then (float_of_int (v_pow10Of n)) else ((float_of_int (v_pow10Of 18)) *. (v_pow10Float (n - 18))))))

# 471 "Vuna/Compiler/Core/Eval.vuna"
let v_scaleFloatPow10 = (fun (k : int) (x : float) -> (if (k = 0) then x else (if (k > 0) then (x *. (v_pow10Float k)) else (x /. (v_pow10Float (0 - k))))))

# 405 "Vuna/Compiler/Core/Eval.vuna"
let v_floatMagOfChars = (fun (cs : int B_dData_dList.t_List) -> (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (97, (B_dData_dList.C_List__x58__x58_ (110, B_dData_dList.C_List_Nil))))))) then (0.0 /. 0.0) else (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (102, (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (116, (B_dData_dList.C_List__x58__x58_ (121, B_dData_dList.C_List_Nil))))))))))))))))) then (1.0 /. 0.0) else (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (102, B_dData_dList.C_List_Nil))))))) then (1.0 /. 0.0) else (let p = (v_floatSplitExp cs) in (let q = (v_floatMantissaOf (B_dData_dTuple_dOps.v_firstOf p)) in (let k = ((B_dData_dTuple_dOps.v_secondOf p) - (B_dData_dTuple_dOps.v_secondOf q)) in ((v_scaleFloatPow10 k) (float_of_int (B_dData_dTuple_dOps.v_firstOf q))))))))))

# 397 "Vuna/Compiler/Core/Eval.vuna"
let v_floatOfRaw = (fun (raw : string) -> (let nd_uscrut1 = (B_dData_dList.dtp_unpack raw) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> (if (dtb__49 = 45) then ((0.0 -. 1.0) *. (v_floatMagOfChars dtb__50)) else (if (dtb__49 = 43) then (v_floatMagOfChars dtb__50) else (v_floatMagOfChars nd_uscrut1)))
  | _ -> (v_floatMagOfChars nd_uscrut1)
)))

# 492 "Vuna/Compiler/Core/Eval.vuna"
let v_showFloatOf = (fun (x : float) -> (B_dData_dFloat.v_floatRender x))

# 495 "Vuna/Compiler/Core/Eval.vuna"
let v_asFloat = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VFloat (dtb__51) -> (B_dData_dMaybe.C_Maybe_Just (dtb__51))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 499 "Vuna/Compiler/Core/Eval.vuna"
let v_floatPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> float) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__53 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__52) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VFloat ((mc1 dtb__54)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 506 "Vuna/Compiler/Core/Eval.vuna"
let v_floatPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> (float) -> float) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__56 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__58 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__55) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match (v_asFloat dtb__57) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VFloat (((mc1 dtb__59) dtb__60)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 516 "Vuna/Compiler/Core/Eval.vuna"
let v_floatBool2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> (float) -> bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (match dtb__62 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> (match dtb__64 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__61) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (match (v_asFloat dtb__63) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool (((mc1 dtb__65) dtb__66)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 526 "Vuna/Compiler/Core/Eval.vuna"
let v_asStr = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VStr (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__67))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 530 "Vuna/Compiler/Core/Eval.vuna"
let v_asBool = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (dtb__68))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 534 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> (int) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (match dtb__70 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (match dtb__72 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__69) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> (match (v_asInt dtb__71) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__73) dtb__74)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 547 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim2Div = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__76 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__78 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__75) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (match (v_asInt dtb__77) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (if (dtb__80 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt ((
# 551 "Vuna/Compiler/Core/Eval.vuna"
try (if dtb__80 = 0 then failwith "division by zero" else dtb__79 / dtb__80) with dt_at_exn -> dt_at_reraise "Vuna/Compiler/Core/Eval.vuna:551:61" dt_at_exn))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 557 "Vuna/Compiler/Core/Eval.vuna"
let v_boolPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (bool) -> (bool) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__82 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (match dtb__84 with
  | B_dData_dList.C_List_Nil -> (match (v_asBool dtb__81) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> (match (v_asBool dtb__83) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__85) dtb__86)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 568 "Vuna/Compiler/Core/Eval.vuna"
let v_primConst = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (mc1))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 572 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__88 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__90 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__87) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (match (v_asStr dtb__89) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__91) dtb__92)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 582 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (match dtb__94 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__93) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (B_dData_dMaybe.C_Maybe_Just ((mc1 dtb__95)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 589 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__96, dtb__97) -> (match dtb__97 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__96) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (mc1 dtb__98)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 596 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> (int) -> Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (match dtb__100 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> (match dtb__102 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__99) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (match (v_asNat dtb__101) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> ((mc1 dtb__103) dtb__104)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 606 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim2Div = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__106 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (match dtb__108 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__105) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__109) -> (match (v_asNat dtb__107) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (if (dtb__110 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (v_natValueMaybe (
# 610 "Vuna/Compiler/Core/Eval.vuna"
try (if dtb__110 = 0 then failwith "division by zero" else dtb__109 / dtb__110) with dt_at_exn -> dt_at_reraise "Vuna/Compiler/Core/Eval.vuna:610:64" dt_at_exn)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 616 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__112 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__111) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (B_dData_dMaybe.C_Maybe_Just ((mc1 dtb__113)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 624 "Vuna/Compiler/Core/Eval.vuna"
let v_strEq = (fun (a : string) (b : string) -> (a = b))

# 646 "Vuna/Compiler/Core/Eval.vuna"
let v_cmpInt = (fun (a : int) (b : int) -> (if (a = b) then 0 else (if (a < b) then (0 - 1) else 1)))

# 627 "Vuna/Compiler/Core/Eval.vuna"
let v_genericCmp = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNat (dtb__114) -> (match mc1 with
  | Core_dTerm.C_Value_VNat (dtb__115) -> (B_dData_dMaybe.C_Maybe_Just (((v_cmpInt dtb__114) dtb__115)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VBool (dtb__116) -> (match mc1 with
  | Core_dTerm.C_Value_VBool (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ((if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__116) dtb__117) then 0 else (if dtb__116 then 1 else (0 - 1)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VStr (dtb__118) -> (match mc1 with
  | Core_dTerm.C_Value_VStr (dtb__119) -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__118 = dtb__119) then 0 else (if (dtb__118 < dtb__119) then (0 - 1) else 1))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VInt (dtb__120) -> (match mc1 with
  | Core_dTerm.C_Value_VInt (dtb__121) -> (B_dData_dMaybe.C_Maybe_Just (((v_cmpInt dtb__120) dtb__121)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 649 "Vuna/Compiler/Core/Eval.vuna"
let v_genericPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__123 with
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> (match dtb__125 with
  | B_dData_dList.C_List_Nil -> (match ((v_genericCmp dtb__122) dtb__124) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool ((mc1 dtb__126)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 656 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim3 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> (string) -> (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__127, dtb__128) -> (match dtb__128 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (match dtb__130 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__132 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__127) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> (match (v_asStr dtb__129) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (match (v_asStr dtb__131) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (B_dData_dMaybe.C_Maybe_Just ((((mc1 dtb__133) dtb__134) dtb__135)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 673 "Vuna/Compiler/Core/Eval.vuna"
let rec v_valueEqFuel = (fun (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match a with
  | Core_dTerm.C_Value_VType (dtb__136) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__137) -> (B_dData_dMaybe.C_Maybe_Just (((Core_dTerm.v_levelEq dtb__136) dtb__137)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VInt (dtb__138) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__139) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__138 = dtb__139)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VNat (dtb__140) -> (match b with
  | Core_dTerm.C_Value_VNat (dtb__141) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__140 = dtb__141)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VStr (dtb__142) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__143) -> (B_dData_dMaybe.C_Maybe_Just (((v_strEq dtb__142) dtb__143)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VFloat (dtb__144) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__145) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__144 = dtb__145)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VBool (dtb__146) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__147) -> (B_dData_dMaybe.C_Maybe_Just ((((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__146) dtb__147)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VCon (dtb__148, dtb__149) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__150, dtb__151) -> (if (dtb__148 = dtb__150) then (((v_valueListEqFuel (fuel - 1)) dtb__149) dtb__151) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VNeutral (dtb__152) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__153) -> (((v_neutralEqFuel (fuel - 1)) dtb__152) dtb__153)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VPi (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VLam (dtb__159, dtb__160, dtb__161) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__162, dtb__163) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__164, dtb__165) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__166, dtb__167) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__173, dtb__174, dtb__175) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
# 719 "Vuna/Compiler/Core/Eval.vuna"
and v_neutralEqFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Neutral) (mc2 : Core_dTerm.t_Neutral) -> (match mc1 with
  | Core_dTerm.C_Neutral_NVar (dtb__176, dtb__177, dtb__178) -> (match mc2 with
  | Core_dTerm.C_Neutral_NVar (dtb__179, dtb__180, dtb__181) -> (if (if (dtb__176 = dtb__179) then (dtb__177 = dtb__180) else false) then (((v_valueListEqFuel (mc0 - 1)) dtb__178) dtb__181) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__182, dtb__183) -> (match mc2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__184, dtb__185) -> (if (dtb__182 = dtb__184) then (((v_valueListEqFuel (mc0 - 1)) dtb__183) dtb__185) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))
# 730 "Vuna/Compiler/Core/Eval.vuna"
and v_valueListEqFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (let nd_uscrut9 = (((v_valueEqFuel mc0) dtb__186) dtb__188) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (if dtb__190 then (((v_valueListEqFuel mc0) dtb__187) dtb__189) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (true))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))

# 754 "Vuna/Compiler/Core/Eval.vuna"
let rec v_isHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__191) -> (match dtb__191 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__192, dtb__193) -> (match dtb__193 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__195 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (if (dtb__192 = Base_dIntrinsics.v_effNamedName) then (v_isHostLabel dtb__196) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (dtb__192 = Base_dIntrinsics.v_effHostOpName)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 952 "Vuna/Compiler/Core/Eval.vuna"
let rec v_strHashChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__198, dtb__199) -> ((v_strHashChars dtb__199) ((mc1 * 131) + dtb__198))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 949 "Vuna/Compiler/Core/Eval.vuna"
let v_strHashOf = (fun (s : string) -> ((v_strHashChars (B_dData_dList.dtp_unpack s)) 0))

# 970 "Vuna/Compiler/Core/Eval.vuna"
let rec v_nthByte = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (if (mc1 <= 0) then dtb__200 else ((v_nthByte dtb__201) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 967 "Vuna/Compiler/Core/Eval.vuna"
let v_strAtBytes = (fun (s : string) (i : int) -> (if (if (i < 0) then true else (i >= (String.length s))) then (0 - 1) else ((v_nthByte (B_dData_dList.dtp_unpack s)) i)))

# 957 "Vuna/Compiler/Core/Eval.vuna"
let v_atPrim = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (match dtb__203 with
  | B_dData_dList.C_List__x58__x58_ (dtb__204, dtb__205) -> (match dtb__205 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__202) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__206) -> (match (v_asInt dtb__204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (((v_strAtBytes dtb__206) dtb__207)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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

# 997 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_takeBytes = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__208, dtb__209) -> (B_dData_dList.C_List__x58__x58_ (dtb__208, ((v_takeBytes (n - 1)) dtb__209)))
  | _ -> failwith "DT: impossible branch"
)))

# 1006 "Vuna/Compiler/Core/Eval.vuna"
let rec v_dropBytes = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__210, dtb__211) -> ((v_dropBytes (n - 1)) dtb__211)
  | _ -> failwith "DT: impossible branch"
)))

# 989 "Vuna/Compiler/Core/Eval.vuna"
let v_substringBytes = (fun (start : int) (len : int) (s : string) -> (let n = (String.length s) in (let st = (if (start < 0) then 0 else (if (start > n) then n else start)) in (let ln = (if (len < 0) then 0 else (if ((st + len) > n) then (n - st) else len)) in (B_dData_dList.dtp_pack ((v_takeBytes ln) ((v_dropBytes st) (B_dData_dList.dtp_unpack s))))))))

# 976 "Vuna/Compiler/Core/Eval.vuna"
let v_substringPrim = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__213 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (match dtb__215 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (match dtb__217 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__212) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (match (v_asInt dtb__214) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (match (v_asStr dtb__216) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VStr ((((v_substringBytes dtb__218) dtb__219) dtb__220)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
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
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1024 "Vuna/Compiler/Core/Eval.vuna"
let rec v_argAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__221, dtb__222) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__221)) else ((v_argAt (mc0 - 1)) dtb__222))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1029 "Vuna/Compiler/Core/Eval.vuna"
let v_evalProjFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (i : int) (fi : int) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (match v with
  | Core_dTerm.C_Value_VCon (dtb__223, dtb__224) -> (match ((v_argAt i) dtb__224) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> dtb__225
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
)))

# 38 "Vuna/Compiler/Core/Eval.vuna"
let rec v_evalFuel = (fun (fuel : int) (env : Core_dTerm.t_Value B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__226, dtb__227, dtb__228) -> (match ((v_lookupEnv dtb__227) env) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> dtb__229
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__226, dtb__227, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TMeta (dtb__230) -> (Core_dTerm.C_Value_VMeta (dtb__230, B_dData_dList.C_List_Nil))
  | Core_dTerm.C_Term_TGlobal (dtb__231) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__231, B_dData_dList.C_List_Nil))))
  | Core_dTerm.C_Term_TType (dtb__232) -> (Core_dTerm.C_Value_VType (dtb__232))
  | Core_dTerm.C_Term_TPi (dtb__233, dtb__234, dtb__235, dtb__236, dtb__237) -> (Core_dTerm.C_Value_VPi (dtb__233, dtb__234, dtb__235, (((v_evalFuel (fuel - 1)) env) dtb__236), { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__237 }))
  | Core_dTerm.C_Term_TLam (dtb__238, dtb__239, dtb__240, dtb__241, dtb__242) -> (Core_dTerm.C_Value_VLam (dtb__238, dtb__239, { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__242 }))
  | Core_dTerm.C_Term_TApp (dtb__243, dtb__244, dtb__245, dtb__246) -> (((v_applyValueFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__243)) (((v_evalFuel (fuel - 1)) env) dtb__244))
  | Core_dTerm.C_Term_TCon (dtb__247, dtb__248) -> ((v_evalConValue dtb__247) (((v_evalArgTermsFuel (fuel - 1)) env) dtb__248))
  | Core_dTerm.C_Term_TMk (dtb__249, dtb__250) -> ((v_evalConValue dtb__249) (((v_evalArgTermsFuel (fuel - 1)) env) dtb__250))
  | Core_dTerm.C_Term_TRecord (dtb__251, dtb__252) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__251, (((v_evalArgTermsFuel (fuel - 1)) env) dtb__252)))))
  | Core_dTerm.C_Term_TCase (dtb__253, dtb__254) -> (((v_evalCaseFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__253)) ((v_evalAlts env) dtb__254))
  | Core_dTerm.C_Term_TProj (dtb__255, dtb__256, dtb__257, dtb__258, dtb__259) -> ((((((v_evalProjFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__255)) dtb__256) dtb__257) dtb__258) dtb__259)
  | Core_dTerm.C_Term_TRecUpd (dtb__260, dtb__261, dtb__262, dtb__263, dtb__264) -> (((v_evalCaseFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__260)) (B_dData_dList.C_List__x58__x58_ (((v_evalAlt env) { Core_dTerm.f_CaseAlt_caseAltName = dtb__261; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__262); Core_dTerm.f_CaseAlt_caseAltBody = dtb__264 }), B_dData_dList.C_List_Nil)))
  | Core_dTerm.C_Term_TInt (dtb__265) -> (Core_dTerm.C_Value_VInt (dtb__265))
  | Core_dTerm.C_Term_TNat (dtb__266) -> (Core_dTerm.C_Value_VNat ((v_natClamp dtb__266)))
  | Core_dTerm.C_Term_TStr (dtb__267) -> (Core_dTerm.C_Value_VStr (dtb__267))
  | Core_dTerm.C_Term_TFloat (dtb__268) -> (Core_dTerm.C_Value_VFloat ((v_floatOfRaw dtb__268)))
  | Core_dTerm.C_Term_TBool (dtb__269) -> (Core_dTerm.C_Value_VBool (dtb__269))
  | Core_dTerm.C_Term_TIf (dtb__270, dtb__271, dtb__272) -> ((((v_evalIfFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__270)) { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__271 }) { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__272 })
  | _ -> failwith "DT: impossible branch"
)))
# 82 "Vuna/Compiler/Core/Eval.vuna"
and v_evalArgTermsFuel = (fun (fuel : int) (env : Core_dTerm.t_Value B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (match dtb__273 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__275; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__276 } -> (B_dData_dList.C_List__x58__x58_ ((((v_evalFuel v_evalFuelMax) env) dtb__275), (((v_evalArgTermsFuel (fuel - 1)) env) dtb__274)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 113 "Vuna/Compiler/Core/Eval.vuna"
and v_evalCaseFuel = (fun (fuel : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match scrut with
  | Core_dTerm.C_Value_VCon (dtb__277, dtb__278) -> ((((v_applyCaseAltFuel (fuel - 1)) dtb__277) dtb__278) alts)
  | _ -> (let nd_uscrut3 = (Core_dNatView.v_natCtorOf (Core_dNatView.v_natView scrut)) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VCase (scrut, alts))
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (match dtb__279 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__280; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__281 } -> (((((v_applyCaseAltScrutFuel (fuel - 1)) scrut) dtb__280) dtb__281) alts)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)))
# 128 "Vuna/Compiler/Core/Eval.vuna"
and v_applyCaseAltFuel = (fun (fuel : int) (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((((v_applyCaseAltScrutFuel fuel) (Core_dTerm.C_Value_VCon (c, args))) c) args) alts))
# 136 "Vuna/Compiler/Core/Eval.vuna"
and v_applyCaseAltScrutFuel = (fun (fuel : int) (scrut : Core_dTerm.t_Value) (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match alts with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase (scrut, B_dData_dList.C_List_Nil))
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (if ((dtb__282).Core_dTerm.f_VCaseAlt_vCaseAltName = c) then (match (dtb__282).Core_dTerm.f_VCaseAlt_vCaseAltClosure with
  | { Core_dTerm.f_Closure_closureEnv = dtb__284; Core_dTerm.f_Closure_closureBody = dtb__285 } -> (((v_evalFuel v_evalFuelMax) ((B_dData_dList.v_append (B_dData_dList.v_reverse args)) dtb__284)) dtb__285)
  | _ -> failwith "DT: impossible branch"
) else (if ((dtb__282).Core_dTerm.f_VCaseAlt_vCaseAltName = "") then (match (dtb__282).Core_dTerm.f_VCaseAlt_vCaseAltClosure with
  | { Core_dTerm.f_Closure_closureEnv = dtb__286; Core_dTerm.f_Closure_closureBody = dtb__287 } -> (((v_evalFuel v_evalFuelMax) (((v_catchAllEnv dtb__282) scrut) dtb__286)) dtb__287)
  | _ -> failwith "DT: impossible branch"
) else (((((v_applyCaseAltScrutFuel (fuel - 1)) scrut) c) args) dtb__283)))
  | _ -> failwith "DT: impossible branch"
)))
# 162 "Vuna/Compiler/Core/Eval.vuna"
and v_evalIfFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Closure) (mc3 : Core_dTerm.t_Closure) -> (match mc1 with
  | Core_dTerm.C_Value_VBool (dtb__288) -> ((v_evalClosureFuel mc0) (if dtb__288 then mc2 else mc3))
  | _ -> (Core_dTerm.C_Value_VIf (mc1, mc2, mc3))
))
# 171 "Vuna/Compiler/Core/Eval.vuna"
and v_evalClosureFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Closure) -> (match mc1 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__289; Core_dTerm.f_Closure_closureBody = dtb__290 } -> (((v_evalFuel mc0) dtb__289) dtb__290)
  | _ -> failwith "DT: impossible branch"
))
# 181 "Vuna/Compiler/Core/Eval.vuna"
and v_applyValueFuel = (fun (fuel : int) (f : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (let nd_uscrut3 = f in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__291) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VIf (dtb__292, dtb__293, dtb__294) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VBool (dtb__295) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VStr (dtb__296) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VNat (dtb__297) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VInt (dtb__298) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VProj (dtb__299, dtb__300, dtb__301, dtb__302, dtb__303) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VCase (dtb__304, dtb__305) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VCon (dtb__306, dtb__307) -> (match dtb__307 with
  | B_dData_dList.C_List_Nil -> (if (dtb__306 = Base_dIntrinsics.v_natSuccCtor) then (match a with
  | Core_dTerm.C_Value_VNat (dtb__308) -> (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__308) 1)))
  | _ -> (Core_dTerm.C_Value_VApp (f, a))
) else (Core_dTerm.C_Value_VApp (f, a)))
  | _ -> (Core_dTerm.C_Value_VApp (f, a))
)
  | Core_dTerm.C_Value_VApp (dtb__309, dtb__310) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VPi (dtb__311, dtb__312, dtb__313, dtb__314, dtb__315) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VType (dtb__316) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VMeta (dtb__317, dtb__318) -> (Core_dTerm.C_Value_VMeta (dtb__317, ((B_dData_dList.v_append dtb__318) (B_dData_dList.C_List__x58__x58_ (a, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Value_VNeutral (dtb__319) -> (match dtb__319 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__320, dtb__321) -> (match dtb__321 with
  | B_dData_dList.C_List__x58__x58_ (dtb__322, dtb__323) -> (match dtb__323 with
  | B_dData_dList.C_List_Nil -> (if (dtb__320 = Base_dIntrinsics.v_primEraseName) then (((v_applyValueFuel (fuel - 1)) dtb__322) a) else (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__320, (B_dData_dList.C_List__x58__x58_ (dtb__322, B_dData_dList.C_List_Nil))))) a))))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__319) a)))
)
  | B_dData_dList.C_List_Nil -> (if (dtb__320 = Base_dIntrinsics.v_primEraseName) then a else (if (dtb__320 = Base_dIntrinsics.v_natSuccCtor) then (match a with
  | Core_dTerm.C_Value_VNat (dtb__324) -> (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__324) 1)))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__320, B_dData_dList.C_List_Nil))) a)))
) else (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__320, B_dData_dList.C_List_Nil))) a)))))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__319) a)))
)
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__319) a)))
)
  | Core_dTerm.C_Value_VLam (dtb__325, dtb__326, dtb__327) -> (match dtb__327 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__328; Core_dTerm.f_Closure_closureBody = dtb__329 } -> (((v_evalFuel (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (a, dtb__328))) dtb__329)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 26 "Vuna/Compiler/Core/Eval.vuna"
let v_eval = (fun (env : Core_dTerm.t_Value B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.reduce") 1) in (((v_evalFuel v_evalFuelMax) env) t)))

# 79 "Vuna/Compiler/Core/Eval.vuna"
let v_evalArgTerms = (fun (env : Core_dTerm.t_Value B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_evalArgTermsFuel ((B_dData_dList.v_length args) + 1)) env) args))

# 110 "Vuna/Compiler/Core/Eval.vuna"
let v_evalCase = (fun (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((v_evalCaseFuel ((B_dData_dList.v_length alts) + 1)) scrut) alts))

# 125 "Vuna/Compiler/Core/Eval.vuna"
let v_applyCaseAlt = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> ((((v_applyCaseAltFuel ((B_dData_dList.v_length alts) + 1)) c) args) alts))

# 131 "Vuna/Compiler/Core/Eval.vuna"
let v_applyCaseAltScrut = (fun (scrut : Core_dTerm.t_Value) (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((((v_applyCaseAltScrutFuel ((B_dData_dList.v_length alts) + 1)) scrut) c) args) alts))

# 167 "Vuna/Compiler/Core/Eval.vuna"
let v_evalClosure = (fun (mc0 : Core_dTerm.t_Closure) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__330; Core_dTerm.f_Closure_closureBody = dtb__331 } -> ((v_eval dtb__330) dtb__331)
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Core/Eval.vuna"
let v_applyValue = (fun (f : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) -> (((v_applyValueFuel 128) f) a))

# 222 "Vuna/Compiler/Core/Eval.vuna"
let v_applyClosure = (fun (mc0 : Core_dTerm.t_Closure) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__332; Core_dTerm.f_Closure_closureBody = dtb__333 } -> ((v_eval (B_dData_dList.C_List__x58__x58_ (mc1, dtb__332))) dtb__333)
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Core/Eval.vuna"
let rec v_applySpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__334, dtb__335) -> ((v_applySpine ((v_applyValue mc0) dtb__334)) dtb__335)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 921 "Vuna/Compiler/Core/Eval.vuna"
let v_obsReduce = (fun (g : string) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (g = Base_dIntrinsics.v_obsLevelIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsCounterIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsMarkIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanBeginIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanEndIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSampleStartIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSampleStopIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanIntrinsicName) then (let nd_uscrut2 = sp in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> (match dtb__337 with
  | B_dData_dList.C_List__x58__x58_ (dtb__338, dtb__339) -> (match dtb__339 with
  | B_dData_dList.C_List__x58__x58_ (dtb__340, dtb__341) -> (B_dData_dMaybe.C_Maybe_Just (((v_applyValue dtb__340) (Core_dTerm.C_Value_VInt (0)))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)) else (if (g = Base_dIntrinsics.v_obsSpanLabIntrinsicName) then (let nd_uscrut2 = sp in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__342, dtb__343) -> (match dtb__343 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (match dtb__345 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (match dtb__347 with
  | B_dData_dList.C_List__x58__x58_ (dtb__348, dtb__349) -> (B_dData_dMaybe.C_Maybe_Just (((v_applyValue dtb__348) (Core_dTerm.C_Value_VInt (0)))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)) else B_dData_dMaybe.C_Maybe_Nothing))))))))))

# 234 "Vuna/Compiler/Core/Eval.vuna"
let rec v_force = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then v else (match v with
  | Core_dTerm.C_Value_VMeta (dtb__350, dtb__351) -> (match ((Core_dTerm.v_solsLookup dtb__350) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> ((((v_force defs) sols) (fuel - 1)) ((v_applySpine dtb__352) dtb__351))
  | B_dData_dMaybe.C_Maybe_Nothing -> v
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VProj (dtb__353, dtb__354, dtb__355, dtb__356, dtb__357) -> (let b2 = ((((v_force defs) sols) (fuel - 1)) dtb__353) in (match b2 with
  | Core_dTerm.C_Value_VCon (dtb__358, dtb__359) -> (match ((v_argAt dtb__356) dtb__359) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> ((((v_force defs) sols) (fuel - 1)) dtb__360)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (b2, dtb__354, dtb__355, dtb__356, dtb__357))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (b2, dtb__354, dtb__355, dtb__356, dtb__357))
))
  | Core_dTerm.C_Value_VCase (dtb__361, dtb__362) -> (let s2 = ((((v_force defs) sols) (fuel - 1)) dtb__361) in (match s2 with
  | Core_dTerm.C_Value_VCon (dtb__363, dtb__364) -> (match dtb__362 with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase (s2, B_dData_dList.C_List_Nil))
  | _ -> ((((v_force defs) sols) (fuel - 1)) (((v_applyCaseAlt dtb__363) dtb__364) dtb__362))
)
  | _ -> (let nd_uscrut7 = (Core_dNatView.v_natCtorOf (Core_dNatView.v_natView s2)) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VCase (s2, dtb__362))
  | B_dData_dMaybe.C_Maybe_Just (dtb__365) -> (match dtb__365 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__366; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__367 } -> (match dtb__362 with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase (s2, B_dData_dList.C_List_Nil))
  | _ -> ((((v_force defs) sols) (fuel - 1)) ((((v_applyCaseAltScrut s2) dtb__366) dtb__367) dtb__362))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))
  | Core_dTerm.C_Value_VApp (dtb__368, dtb__369) -> (let f2 = ((((v_force defs) sols) (fuel - 1)) dtb__368) in (let nd_uscrut7 = f2 in (match nd_uscrut7 with
  | Core_dTerm.C_Value_VFloat (dtb__370) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VIf (dtb__371, dtb__372, dtb__373) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VBool (dtb__374) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VStr (dtb__375) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VNat (dtb__376) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VInt (dtb__377) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VProj (dtb__378, dtb__379, dtb__380, dtb__381, dtb__382) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VCase (dtb__383, dtb__384) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VCon (dtb__385, dtb__386) -> (match dtb__386 with
  | B_dData_dList.C_List_Nil -> (if (dtb__385 = Base_dIntrinsics.v_natSuccCtor) then (match dtb__369 with
  | Core_dTerm.C_Value_VNat (dtb__387) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__387) 1))))
  | _ -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
) else (Core_dTerm.C_Value_VApp (f2, dtb__369)))
  | _ -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
)
  | Core_dTerm.C_Value_VApp (dtb__388, dtb__389) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VPi (dtb__390, dtb__391, dtb__392, dtb__393, dtb__394) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VType (dtb__395) -> (Core_dTerm.C_Value_VApp (f2, dtb__369))
  | Core_dTerm.C_Value_VNeutral (dtb__396) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__396) dtb__369))))
  | Core_dTerm.C_Value_VMeta (dtb__397, dtb__398) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VMeta (dtb__397, ((B_dData_dList.v_append dtb__398) (B_dData_dList.C_List__x58__x58_ (dtb__369, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__399, dtb__400, dtb__401) -> ((((v_force defs) sols) (fuel - 1)) ((v_applyClosure dtb__401) dtb__369))
  | _ -> failwith "DT: impossible branch"
)))
  | Core_dTerm.C_Value_VNeutral (dtb__402) -> (match dtb__402 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__403, dtb__404) -> (match ((Core_dTerm.v_defLookup dtb__403) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__405) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.delta") 1) in ((((v_force defs) sols) (fuel - 1)) ((v_applySpine ((v_eval B_dData_dList.C_List_Nil) dtb__405)) dtb__404)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_primReduce defs) sols) (fuel - 1)) dtb__403) dtb__404) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> ((((v_force defs) sols) (fuel - 1)) dtb__406)
  | B_dData_dMaybe.C_Maybe_Nothing -> v
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> v
)
  | Core_dTerm.C_Value_VType (dtb__407) -> v
  | Core_dTerm.C_Value_VPi (dtb__408, dtb__409, dtb__410, dtb__411, dtb__412) -> v
  | Core_dTerm.C_Value_VLam (dtb__413, dtb__414, dtb__415) -> v
  | Core_dTerm.C_Value_VCon (dtb__416, dtb__417) -> v
  | Core_dTerm.C_Value_VInt (dtb__418) -> v
  | Core_dTerm.C_Value_VNat (dtb__419) -> v
  | Core_dTerm.C_Value_VStr (dtb__420) -> v
  | Core_dTerm.C_Value_VBool (dtb__421) -> v
  | Core_dTerm.C_Value_VIf (dtb__422, dtb__423, dtb__424) -> v
  | Core_dTerm.C_Value_VFloat (dtb__425) -> v
  | _ -> failwith "DT: impossible branch"
)))
# 761 "Vuna/Compiler/Core/Eval.vuna"
and v_rowRemReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (e : Core_dTerm.t_Value) (r : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (v_isHostLabel e) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((((v_force defs) sols) (fuel - 1)) r) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VCon (dtb__426, dtb__427) -> (match dtb__427 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (match dtb__429 with
  | B_dData_dList.C_List__x58__x58_ (dtb__430, dtb__431) -> (if (dtb__426 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut14 = (((v_valueEqFuel (fuel - 1)) e) dtb__428) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> (if dtb__432 then (B_dData_dMaybe.C_Maybe_Just (dtb__430)) else (match (((((v_rowRemReduce defs) sols) (fuel - 1)) e) dtb__430) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__426, (B_dData_dList.C_List__x58__x58_ (dtb__428, (B_dData_dList.C_List__x58__x58_ (dtb__433, B_dData_dList.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (if (dtb__426 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_effRowNilCtor, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (dtb__426 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_effRowNilCtor, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))))
# 786 "Vuna/Compiler/Core/Eval.vuna"
and v_appendReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((v_force defs) sols) (fuel - 1)) a) with
  | Core_dTerm.C_Value_VCon (dtb__434, dtb__435) -> (if (dtb__434 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (((((v_force defs) sols) (fuel - 1)) b))) else (if (dtb__434 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut7 = dtb__435 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__436, dtb__437) -> (match dtb__437 with
  | B_dData_dList.C_List__x58__x58_ (dtb__438, dtb__439) -> (match ((((v_force defs) sols) (fuel - 1)) b) with
  | Core_dTerm.C_Value_VCon (dtb__440, dtb__441) -> (if (dtb__440 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__434, (B_dData_dList.C_List__x58__x58_ (dtb__436, (B_dData_dList.C_List__x58__x58_ (dtb__438, B_dData_dList.C_List_Nil)))))))) else (match (((((v_appendReduce defs) sols) (fuel - 1)) dtb__438) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__442) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__434, (B_dData_dList.C_List__x58__x58_ (dtb__436, (B_dData_dList.C_List__x58__x58_ (dtb__442, B_dData_dList.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
# 812 "Vuna/Compiler/Core/Eval.vuna"
and v_primReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (g : string) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (g = Base_dIntrinsics.v_effRowRemName) then (let nd_uscrut5 = sp in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__444 with
  | B_dData_dList.C_List__x58__x58_ (dtb__445, dtb__446) -> (((((v_rowRemReduce defs) sols) (fuel - 1)) dtb__443) dtb__445)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_effRowAppendName) then (let nd_uscrut5 = sp in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__447, dtb__448) -> (match dtb__448 with
  | B_dData_dList.C_List__x58__x58_ (dtb__449, dtb__450) -> (((((v_appendReduce defs) sols) (fuel - 1)) dtb__447) dtb__449)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_discardLinFunName) then (let n = (B_dData_dList.v_length sp) in (if (if (n = 1) then true else (n = 3)) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_unitCtorName, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)) else (match (Base_dIntrinsics.v_findIntrinsic g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__451) -> (match (dtb__451).Base_dIntrinsics.f_Intrinsic_intrinsicOp with
  | Base_dIntrinsics.C_IntrinsicOp_OpAdd -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VInt ((a + b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpSub -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VInt ((a - b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpMul -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VInt ((a * b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpDiv -> (v_intPrim2Div sp)
  | Base_dIntrinsics.C_IntrinsicOp_OpEqInt -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VBool ((a = b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNeqInt -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VBool ((B_dData_dBool.v_not (a = b))))))
  | Base_dIntrinsics.C_IntrinsicOp_OpLtInt -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VBool ((a < b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpLeInt -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VBool ((a <= b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpGtInt -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VBool ((a > b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpGeInt -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VBool ((a >= b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpEqStr -> ((v_strPrim2 sp) (fun (a : string) (b : string) -> (Core_dTerm.C_Value_VBool (((v_strEq a) b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNeqStr -> ((v_strPrim2 sp) (fun (a : string) (b : string) -> (Core_dTerm.C_Value_VBool ((B_dData_dBool.v_not ((v_strEq a) b))))))
  | Base_dIntrinsics.C_IntrinsicOp_OpLtValue -> ((v_genericPrim2 sp) (fun (o : int) -> (o < 0)))
  | Base_dIntrinsics.C_IntrinsicOp_OpLeValue -> ((v_genericPrim2 sp) (fun (o : int) -> (o <= 0)))
  | Base_dIntrinsics.C_IntrinsicOp_OpGtValue -> ((v_genericPrim2 sp) (fun (o : int) -> (o > 0)))
  | Base_dIntrinsics.C_IntrinsicOp_OpGeValue -> ((v_genericPrim2 sp) (fun (o : int) -> (o >= 0)))
  | Base_dIntrinsics.C_IntrinsicOp_OpConcat -> ((v_strPrim2 sp) (fun (a : string) (b : string) -> (Core_dTerm.C_Value_VStr ((a ^ b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpAnd -> ((v_boolPrim2 sp) (fun (a : bool) (b : bool) -> (Core_dTerm.C_Value_VBool ((if a then b else false)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpOr -> ((v_boolPrim2 sp) (fun (a : bool) (b : bool) -> (Core_dTerm.C_Value_VBool ((if a then true else b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpStrFromInt -> ((v_intPrim1 sp) (fun (n : int) -> (Core_dTerm.C_Value_VStr ((string_of_int n)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpStrLength -> ((v_strPrim1 sp) (fun (s : string) -> (Core_dTerm.C_Value_VInt ((String.length s)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpStrHash -> ((v_strPrim1 sp) (fun (s : string) -> (Core_dTerm.C_Value_VInt ((v_strHashOf s)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpStrDispatchId -> ((v_strPrim1 sp) (fun (s : string) -> (Core_dTerm.C_Value_VInt ((Base_dIntrinsics.v_dispatchIdOf s)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpStrAt -> (v_atPrim sp)
  | Base_dIntrinsics.C_IntrinsicOp_OpStrSubstring -> (v_substringPrim sp)
  | Base_dIntrinsics.C_IntrinsicOp_OpStrShow -> ((v_strPrim1 sp) (fun (s : string) -> (Core_dTerm.C_Value_VStr ((Core_dTerm.v_showCoreString s)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNatAdd -> ((v_natPrim2 sp) (fun (a : int) (b : int) -> (v_natValueMaybe ((v_natSatAdd a) b))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNatSub -> ((v_natPrim2 sp) (fun (a : int) (b : int) -> (v_natValueMaybe ((v_natTruncSub a) b))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNatMul -> ((v_natPrim2 sp) (fun (a : int) (b : int) -> (v_natValueMaybe ((v_natSatMul a) b))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNatDiv -> (v_natPrim2Div sp)
  | Base_dIntrinsics.C_IntrinsicOp_OpNatToInt -> ((v_natPrim1 sp) (fun (n : int) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (n))))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNatFromInt -> (let nd_uscrut7 = sp in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> (match dtb__452 with
  | Core_dTerm.C_Value_VInt (dtb__454) -> (match dtb__453 with
  | B_dData_dList.C_List_Nil -> (v_natValueMaybe dtb__454)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dIntrinsics.C_IntrinsicOp_OpAddF -> ((v_floatPrim2 sp) (fun (a : float) (b : float) -> (a +. b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpSubF -> ((v_floatPrim2 sp) (fun (a : float) (b : float) -> (a -. b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpMulF -> ((v_floatPrim2 sp) (fun (a : float) (b : float) -> (a *. b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpDivF -> ((v_floatPrim2 sp) (fun (a : float) (b : float) -> (a /. b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpEqF -> ((v_floatBool2 sp) (fun (a : float) (b : float) -> (a = b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpNeqF -> ((v_floatBool2 sp) (fun (a : float) (b : float) -> (a <> b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpLtF -> ((v_floatBool2 sp) (fun (a : float) (b : float) -> (a < b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpLeF -> ((v_floatBool2 sp) (fun (a : float) (b : float) -> (a <= b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpGtF -> ((v_floatBool2 sp) (fun (a : float) (b : float) -> (a > b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpGeF -> ((v_floatBool2 sp) (fun (a : float) (b : float) -> (a >= b)))
  | Base_dIntrinsics.C_IntrinsicOp_OpFloatAbs -> ((v_floatPrim1 sp) abs_float)
  | Base_dIntrinsics.C_IntrinsicOp_OpFloatSqrt -> ((v_floatPrim1 sp) sqrt)
  | Base_dIntrinsics.C_IntrinsicOp_OpStrFromFloat -> (let nd_uscrut7 = sp in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__455, dtb__456) -> (match dtb__455 with
  | Core_dTerm.C_Value_VFloat (dtb__457) -> (match dtb__456 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VStr ((v_showFloatOf dtb__457)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dIntrinsics.C_IntrinsicOp_OpFloatFromInt -> ((v_intPrim1 sp) (fun (n : int) -> (Core_dTerm.C_Value_VFloat ((float_of_int n)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpIntFromFloat -> (let nd_uscrut7 = sp in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | Core_dTerm.C_Value_VFloat (dtb__460) -> (match dtb__459 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt ((int_of_float dtb__460)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dIntrinsics.C_IntrinsicOp_OpStrUnpack -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dIntrinsics.C_IntrinsicOp_OpStrPack -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dIntrinsics.C_IntrinsicOp_OpStrConcatMany -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dIntrinsics.C_IntrinsicOp_OpStrSubstTemplate -> B_dData_dMaybe.C_Maybe_Nothing
  | Base_dIntrinsics.C_IntrinsicOp_OpIdentity -> (let nd_uscrut7 = sp in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__461, dtb__462) -> (match dtb__462 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__461))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dIntrinsics.C_IntrinsicOp_OpBitAnd -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VInt ((a land b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpBitOr -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VInt ((a lor b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpBitXor -> ((v_intPrim2 sp) (fun (a : int) (b : int) -> (Core_dTerm.C_Value_VInt ((a lxor b)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpBitNot -> ((v_intPrim1 sp) (fun (a : int) -> (Core_dTerm.C_Value_VInt ((lnot a)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpBitShl -> ((v_intPrim2 sp) (fun (a : int) (n : int) -> (Core_dTerm.C_Value_VInt ((if n < 0 || n >= 63 then 0 else a lsl n)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpBitShr -> ((v_intPrim2 sp) (fun (a : int) (n : int) -> (Core_dTerm.C_Value_VInt ((if n < 0 || n >= 63 then 0 else a lsr n)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpNone -> (match ((v_obsReduce g) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> (B_dData_dMaybe.C_Maybe_Just (dtb__463))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (g = Base_dIntrinsics.v_logOnIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool (false)))) else (if (g = Base_dIntrinsics.v_logEmitIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 745 "Vuna/Compiler/Core/Eval.vuna"
let v_forceLabelArgs = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (v : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_force defs) sols) fuel) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VNeutral (dtb__464) -> (match dtb__464 with
  | Core_dTerm.C_Neutral_NVar (dtb__465, dtb__466, dtb__467) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__465, dtb__466, ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_force defs) sols) fuel) a))) dtb__467)))))
  | Core_dTerm.C_Neutral_NGlobal (dtb__468, dtb__469) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__468, ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_force defs) sols) fuel) a))) dtb__469)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> nd_uscrut4
)))

# 1041 "Vuna/Compiler/Core/Eval.vuna"
let rec v_normalizeFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then v else (if (evalFuel <= 0) then v else (match ((((v_force defs) sols) evalFuel) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__470) -> (((((v_normalizeNeutralFuel (fuel - 1)) defs) sols) evalFuel) dtb__470)
  | Core_dTerm.C_Value_VCon (dtb__471, dtb__472) -> ((v_evalConValue dtb__471) ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__472))
  | Core_dTerm.C_Value_VApp (dtb__473, dtb__474) -> (Core_dTerm.C_Value_VApp ((((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel) dtb__473), (((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel) dtb__474)))
  | Core_dTerm.C_Value_VIf (dtb__475, dtb__476, dtb__477) -> (((((((v_normalizeIfFuel (fuel - 1)) defs) sols) evalFuel) dtb__475) dtb__476) dtb__477)
  | Core_dTerm.C_Value_VCase (dtb__478, dtb__479) -> ((((((v_normalizeCaseFuel (fuel - 1)) defs) sols) evalFuel) dtb__478) dtb__479)
  | Core_dTerm.C_Value_VProj (dtb__480, dtb__481, dtb__482, dtb__483, dtb__484) -> (((((((((v_normalizeProjFuel (fuel - 1)) defs) sols) evalFuel) dtb__480) dtb__481) dtb__482) dtb__483) dtb__484)
  | Core_dTerm.C_Value_VType (dtb__485) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VPi (dtb__486, dtb__487, dtb__488, dtb__489, dtb__490) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VLam (dtb__491, dtb__492, dtb__493) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VMeta (dtb__494, dtb__495) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VInt (dtb__496) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VNat (dtb__497) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VStr (dtb__498) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VBool (dtb__499) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VFloat (dtb__500) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | _ -> failwith "DT: impossible branch"
))))
# 1068 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeCaseFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VCase (scrut, alts)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VCase (scrut, alts)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) scrut) with
  | Core_dTerm.C_Value_VCon (dtb__501, dtb__502) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) (((v_applyCaseAlt dtb__501) dtb__502) alts))
  | dtb__503 -> (let nd_uscrut7 = (Core_dNatView.v_natCtorOf (Core_dNatView.v_natView dtb__503)) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VCase (dtb__503, alts))
  | B_dData_dMaybe.C_Maybe_Just (dtb__504) -> (match dtb__504 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__505; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__506 } -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) ((((v_applyCaseAltScrut dtb__503) dtb__505) dtb__506) alts))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))))
# 1083 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeProjFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (v : Core_dTerm.t_Value) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (i : int) (fi : int) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) v) with
  | Core_dTerm.C_Value_VCon (dtb__507, dtb__508) -> (match ((v_argAt i) dtb__508) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__509) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) dtb__509)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
  | _ -> failwith "DT: impossible branch"
)
  | dtb__510 -> (Core_dTerm.C_Value_VProj (dtb__510, c, tele, i, fi))
))))
# 1097 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeNeutralFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (n : Core_dTerm.t_Neutral) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VNeutral (n)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VNeutral (n)) else (match n with
  | Core_dTerm.C_Neutral_NVar (dtb__511, dtb__512, dtb__513) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__511, dtb__512, ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__513)))))
  | Core_dTerm.C_Neutral_NGlobal (dtb__514, dtb__515) -> (let sp2 = ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__515) in (match ((Core_dTerm.v_defLookup dtb__514) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) ((v_applySpine ((v_eval B_dData_dList.C_List_Nil) dtb__516)) sp2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_primReduce defs) sols) (evalFuel - 1)) dtb__514) sp2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) dtb__517)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__514, sp2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
# 1116 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeIfFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (c : Core_dTerm.t_Value) (th : Core_dTerm.t_Closure) (el : Core_dTerm.t_Closure) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VIf (c, th, el)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VIf (c, th, el)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) c) with
  | Core_dTerm.C_Value_VBool (dtb__518) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) (v_evalClosure (if dtb__518 then th else el)))
  | dtb__519 -> (Core_dTerm.C_Value_VIf (dtb__519, th, el))
))))

# 1134 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteFuelBound = 262144

# 1208 "Vuna/Compiler/Core/Eval.vuna"
let v_applyClosureBinder = (fun (mc0 : Core_dTerm.t_Closure) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__520; Core_dTerm.f_Closure_closureBody = dtb__521 } -> ((v_eval ((B_dData_dList.v_append (B_dData_dList.v_reverse mc1)) dtb__520)) dtb__521)
  | _ -> failwith "DT: impossible branch"
))

# 1211 "Vuna/Compiler/Core/Eval.vuna"
let v_freshVar = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1202 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_argValsAt = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__522, dtb__523) -> (match dtb__522 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__524; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__525 } -> (B_dData_dList.C_List__x58__x58_ (((v_freshVar dtb__524) (mc1 + mc2)), (((v_argValsAt dtb__523) mc1) (mc2 + 1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1240 "Vuna/Compiler/Core/Eval.vuna"
let v_varIndexM = (fun (depth : int) (level : int) -> (if (level < depth) then (B_dData_dMaybe.C_Maybe_Just (((depth - level) - 1))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1252 "Vuna/Compiler/Core/Eval.vuna"
let v_rigHead = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__526, dtb__527) -> dtb__526
  | B_dData_dList.C_List_Nil -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))

# 1256 "Vuna/Compiler/Core/Eval.vuna"
let v_rigTail = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__528, dtb__529) -> dtb__529
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1247 "Vuna/Compiler/Core/Eval.vuna"
let rec v_applyTermSpineWith = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__530, dtb__531) -> (((v_applyTermSpineWith (v_rigTail mc0)) (Core_dTerm.C_Term_TApp (mc1, dtb__530, (v_rigHead mc0), Base_dSource.v_spanEmpty))) dtb__531)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1243 "Vuna/Compiler/Core/Eval.vuna"
let v_applyTermSpine = (v_applyTermSpineWith B_dData_dList.C_List_Nil)

# 1147 "Vuna/Compiler/Core/Eval.vuna"
let rec v_quoteFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (depth : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) else (match v with
  | Core_dTerm.C_Value_VType (dtb__532) -> (Core_dTerm.C_Term_TType (dtb__532))
  | Core_dTerm.C_Value_VPi (dtb__533, dtb__534, dtb__535, dtb__536, dtb__537) -> (Core_dTerm.C_Term_TPi (dtb__533, dtb__534, dtb__535, ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__536), ((((v_quoteFuelWith rigs) (fuel - 1)) (depth + 1)) ((v_applyClosure dtb__537) ((v_freshVar dtb__533) depth)))))
  | Core_dTerm.C_Value_VLam (dtb__538, dtb__539, dtb__540) -> (Core_dTerm.C_Term_TLam (dtb__538, dtb__539, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((((v_quoteFuelWith rigs) (fuel - 1)) (depth + 1)) ((v_applyClosure dtb__540) ((v_freshVar dtb__538) depth)))))
  | Core_dTerm.C_Value_VNeutral (dtb__541) -> ((((v_quoteNeutralFuelWith rigs) (fuel - 1)) depth) dtb__541)
  | Core_dTerm.C_Value_VMeta (dtb__542, dtb__543) -> ((v_applyTermSpine (Core_dTerm.C_Term_TMeta (dtb__542))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) (fuel - 1)) depth) a))) dtb__543))
  | Core_dTerm.C_Value_VCon (dtb__544, dtb__545) -> (Core_dTerm.C_Term_TCon (dtb__544, (((((v_quoteArgValuesWith rigs) ((Core_dTerm.v_argRigsFor rigs) dtb__544)) (fuel - 1)) depth) dtb__545)))
  | Core_dTerm.C_Value_VApp (dtb__546, dtb__547) -> (Core_dTerm.C_Term_TApp (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__546), ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__547), Core_dTerm.C_Rig_RigOmega, Base_dSource.v_spanEmpty))
  | Core_dTerm.C_Value_VCase (dtb__548, dtb__549) -> (Core_dTerm.C_Term_TCase (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__548), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_VCaseAlt) -> ((((v_quoteCaseAltFuelWith rigs) (fuel - 1)) depth) alt))) dtb__549)))
  | Core_dTerm.C_Value_VProj (dtb__550, dtb__551, dtb__552, dtb__553, dtb__554) -> (Core_dTerm.C_Term_TProj (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__550), dtb__551, dtb__552, dtb__553, dtb__554))
  | Core_dTerm.C_Value_VInt (dtb__555) -> (Core_dTerm.C_Term_TInt (dtb__555))
  | Core_dTerm.C_Value_VNat (dtb__556) -> (Core_dTerm.C_Term_TNat (dtb__556))
  | Core_dTerm.C_Value_VStr (dtb__557) -> (Core_dTerm.C_Term_TStr (dtb__557))
  | Core_dTerm.C_Value_VFloat (dtb__558) -> (Core_dTerm.C_Term_TFloat ((v_showFloatOf dtb__558)))
  | Core_dTerm.C_Value_VBool (dtb__559) -> (Core_dTerm.C_Term_TBool (dtb__559))
  | Core_dTerm.C_Value_VIf (dtb__560, dtb__561, dtb__562) -> (Core_dTerm.C_Term_TIf (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__560), ((((v_quoteFuelWith rigs) (fuel - 1)) depth) (v_evalClosure dtb__561)), ((((v_quoteFuelWith rigs) (fuel - 1)) depth) (v_evalClosure dtb__562))))
  | _ -> failwith "DT: impossible branch"
)))
# 1176 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteCaseAltFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (depth : int) (alt0 : Core_dTerm.t_VCaseAlt) -> (if (fuel <= 0) then { Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = B_dData_dList.C_List_Nil; Core_dTerm.f_CaseAlt_caseAltBody = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) } else (match alt0 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__563; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__564; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__565 } -> (let n = (B_dData_dList.v_length dtb__564) in (let argVals = (((v_argValsAt dtb__564) depth) 0) in (let body = ((((v_quoteFuelWith rigs) (fuel - 1)) (depth + n)) ((v_applyClosureBinder dtb__565) argVals)) in { Core_dTerm.f_CaseAlt_caseAltName = dtb__563; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__564); Core_dTerm.f_CaseAlt_caseAltBody = body })))
  | _ -> failwith "DT: impossible branch"
)))
# 1193 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteArgValuesWith = (fun (rigs : Core_dTerm.t_ArgRigs) (argRigs : Core_dTerm.t_Rig B_dData_dList.t_List) (fuel : int) (depth : int) (vs : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match vs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__566, dtb__567) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__566); B_dData_dTuple.f_Tuple2_t2_u1 = (v_rigHead argRigs) }, (((((v_quoteArgValuesWith rigs) (v_rigTail argRigs)) (fuel - 1)) depth) dtb__567)))
  | _ -> failwith "DT: impossible branch"
)))
# 1220 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteNeutralFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (depth : int) (n : Core_dTerm.t_Neutral) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) else (match n with
  | Core_dTerm.C_Neutral_NVar (dtb__568, dtb__569, dtb__570) -> (let idx = (match ((v_varIndexM depth) dtb__569) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__571) -> dtb__571
  | B_dData_dMaybe.C_Maybe_Nothing -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
) in (((v_applyTermSpineWith B_dData_dList.C_List_Nil) (Core_dTerm.C_Term_TVar (dtb__568, idx, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) (fuel - 1)) depth) a))) dtb__570)))
  | Core_dTerm.C_Neutral_NGlobal (dtb__572, dtb__573) -> (((v_applyTermSpineWith ((Core_dTerm.v_argRigsFor rigs) dtb__572)) (Core_dTerm.C_Term_TGlobal (dtb__572))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) (fuel - 1)) depth) a))) dtb__573))
  | _ -> failwith "DT: impossible branch"
)))

# 1144 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (v : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) v_quoteFuelBound) depth) v))

# 1139 "Vuna/Compiler/Core/Eval.vuna"
let v_quote = (v_quoteWith Core_dTerm.v_noArgRigs)

# 1173 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteCaseAltWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (alt : Core_dTerm.t_VCaseAlt) -> ((((v_quoteCaseAltFuelWith rigs) v_quoteFuelBound) depth) alt))

# 1170 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteCaseAlt = (v_quoteCaseAltWith Core_dTerm.v_noArgRigs)

# 1189 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteArgValues = (fun (depth : int) (vs : Core_dTerm.t_Value B_dData_dList.t_List) -> (((((v_quoteArgValuesWith Core_dTerm.v_noArgRigs) B_dData_dList.C_List_Nil) v_quoteFuelBound) depth) vs))

# 1217 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteNeutralWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (n : Core_dTerm.t_Neutral) -> ((((v_quoteNeutralFuelWith rigs) v_quoteFuelBound) depth) n))

# 1214 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteNeutral = (v_quoteNeutralWith Core_dTerm.v_noArgRigs)

# 1269 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (v : Core_dTerm.t_Value) -> (let q = (((v_quoteWith rigs) depth) v) in (if (Core_dTerm.v_hasNegativeVar q) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q)))))

# 1282 "Vuna/Compiler/Core/Eval.vuna"
let v_closedSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (_u : int) (m : int) -> (match ((Core_dTerm.v_metaLookupList m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__574) -> (let q = (((v_quoteWith rigs) 0) dtb__574) in (if (if (Core_dTerm.v_hasNegativeVar q) then true else ((Core_dTerm.v_hasFreeTermVar 0) q)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q))))
  | _ -> failwith "DT: impossible branch"
))

# 1279 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas ((v_closedSolvedWith rigs) sols)) 0) t))

# 1276 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetas = (v_substSolvedMetasWith Core_dTerm.v_noArgRigs)

# 1305 "Vuna/Compiler/Core/Eval.vuna"
let v_atSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (depth : int) (m : int) -> (match ((Core_dTerm.v_metaLookupList m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__575) -> (((v_quoteSolvedWith rigs) depth) dtb__575)
  | _ -> failwith "DT: impossible branch"
))

# 1295 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtWith = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : int) (mc2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Core_dTerm.t_Term) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> (((Core_dTerm.v_substMetas ((v_atSolvedWith mc0) mc2)) mc1) mc3)
))

# 1292 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAt = (v_substSolvedMetasAtWith Core_dTerm.v_noArgRigs)

# 1302 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtGoWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas ((v_atSolvedWith rigs) sols)) depth) t))

# 1299 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtGo = (v_substSolvedMetasAtGoWith Core_dTerm.v_noArgRigs)

# 1311 "Vuna/Compiler/Core/Eval.vuna"
let v_isNilList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 1317 "Vuna/Compiler/Core/Eval.vuna"
let v_showValueAt = (fun (depth : int) (v : Core_dTerm.t_Value) -> (match v with
  | Core_dTerm.C_Value_VType (dtb__576) -> (if ((Core_dTerm.v_levelToInt dtb__576) = 0) then "Type" else ("Type " ^ (string_of_int (Core_dTerm.v_levelToInt dtb__576))))
  | Core_dTerm.C_Value_VNeutral (dtb__577) -> (match dtb__577 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__578, dtb__579) -> (if (v_isNilList dtb__579) then dtb__578 else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | Core_dTerm.C_Neutral_NVar (dtb__580, dtb__581, dtb__582) -> (if (v_isNilList dtb__582) then dtb__580 else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VMeta (dtb__583, dtb__584) -> (if (v_isNilList dtb__584) then ("?" ^ (string_of_int dtb__583)) else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | Core_dTerm.C_Value_VCon (dtb__585, dtb__586) -> (match ((v_natCtorInt dtb__585) dtb__586) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__587) -> (string_of_int dtb__587)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VNat (dtb__588) -> (string_of_int dtb__588)
  | Core_dTerm.C_Value_VPi (dtb__589, dtb__590, dtb__591, dtb__592, dtb__593) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VLam (dtb__594, dtb__595, dtb__596) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VApp (dtb__597, dtb__598) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VCase (dtb__599, dtb__600) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VProj (dtb__601, dtb__602, dtb__603, dtb__604, dtb__605) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VInt (dtb__606) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VStr (dtb__607) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VBool (dtb__608) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VIf (dtb__609, dtb__610, dtb__611) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VFloat (dtb__612) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | _ -> failwith "DT: impossible branch"
))

# 1345 "Vuna/Compiler/Core/Eval.vuna"
let v_showValue = (fun (v : Core_dTerm.t_Value) -> ((v_showValueAt 0) v))

# 1351 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeFuelBound = 262144

# 1354 "Vuna/Compiler/Core/Eval.vuna"
let v_normalize = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) -> (((((v_normalizeFuel a3) a1) a2) a3) a4))

# 1357 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeCase = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> ((((((v_normalizeCaseFuel a3) a1) a2) a3) a4) a5))

# 1360 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeNeutral = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Neutral) -> (((((v_normalizeNeutralFuel a3) a1) a2) a3) a4))

# 1363 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeIf = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Closure) (a6 : Core_dTerm.t_Closure) -> (((((((v_normalizeIfFuel a3) a1) a2) a3) a4) a5) a6))

# 1385 "Vuna/Compiler/Core/Eval.vuna"
let v_tblSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (m : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (((v_quoteSolvedWith rigs) depth) dtb__613)
  | _ -> failwith "DT: impossible branch"
))

# 1374 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas ((v_tblSolvedWith rigs) sols)) depth) t))

# 1371 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTbl = (v_substSolvedMetasAtTblWith Core_dTerm.v_noArgRigs)

# 1381 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> ((((Core_dTerm.v_substMetasFuel fuel) ((v_tblSolvedWith rigs) sols)) depth) t))

# 1378 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblFuel = (v_substSolvedMetasAtTblFuelWith Core_dTerm.v_noArgRigs)
