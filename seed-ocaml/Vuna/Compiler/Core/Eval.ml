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

# 161 "Vuna/Compiler/Core/Eval.vuna"
let v_evalIf = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__7) -> (if dtb__7 then mc1 else mc2)
  | _ -> (Core_dTerm.C_Value_VIf (mc0, mc1, mc2))
))

# 165 "Vuna/Compiler/Core/Eval.vuna"
let v_spineAppend = (fun (mc0 : Core_dTerm.t_Neutral) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__8, dtb__9) -> (Core_dTerm.C_Neutral_NGlobal (dtb__8, ((B_dData_dList.v_append dtb__9) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Neutral_NVar (dtb__10, dtb__11, dtb__12) -> (Core_dTerm.C_Neutral_NVar (dtb__10, dtb__11, ((B_dData_dList.v_append dtb__12) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vuna/Compiler/Core/Eval.vuna"
let v_asInt = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VInt (dtb__13) -> (B_dData_dMaybe.C_Maybe_Just (dtb__13))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 316 "Vuna/Compiler/Core/Eval.vuna"
let v_natMax = 4611686018427387903

# 319 "Vuna/Compiler/Core/Eval.vuna"
let v_natClamp = (fun (n : int) -> (if (n <= 0) then 0 else (if (n >= v_natMax) then v_natMax else n)))

# 322 "Vuna/Compiler/Core/Eval.vuna"
let v_natSatAdd = (fun (a : int) (b : int) -> (if (a > (v_natMax - b)) then v_natMax else (a + b)))

# 92 "Vuna/Compiler/Core/Eval.vuna"
let v_evalConValue = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VNat (0))
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut2 = args in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__15 with
  | B_dData_dList.C_List_Nil -> (match dtb__14 with
  | Core_dTerm.C_Value_VNat (dtb__16) -> (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__16) 1)))
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
)
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
)
  | _ -> (Core_dTerm.C_Value_VCon (c, args))
)) else (Core_dTerm.C_Value_VCon (c, args)))))

# 325 "Vuna/Compiler/Core/Eval.vuna"
let v_natSatMul = (fun (a : int) (b : int) -> (if (if (a <= 0) then true else (b <= 0)) then 0 else (if (a > (if b = 0 then failwith "division by zero" else v_natMax / b)) then v_natMax else (a * b))))

# 328 "Vuna/Compiler/Core/Eval.vuna"
let v_natTruncSub = (fun (a : int) (b : int) -> (if (a <= b) then 0 else (a - b)))

# 331 "Vuna/Compiler/Core/Eval.vuna"
let v_natValue = (fun (n : int) -> (Core_dTerm.C_Value_VNat ((v_natClamp n))))

# 334 "Vuna/Compiler/Core/Eval.vuna"
let v_natValueMaybe = (fun (n : int) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VNat ((v_natClamp n))))))

# 337 "Vuna/Compiler/Core/Eval.vuna"
let rec v_natValueToInt = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__17, dtb__18) -> ((v_natApplyInt dtb__17) dtb__18)
  | Core_dTerm.C_Value_VNeutral (dtb__19) -> (match dtb__19 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__20, dtb__21) -> ((v_natCtorInt dtb__20) dtb__21)
  | Core_dTerm.C_Neutral_NVar (dtb__22, dtb__23, dtb__24) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__25, dtb__26) -> ((v_natCtorInt dtb__25) dtb__26)
  | Core_dTerm.C_Value_VNat (dtb__27) -> (B_dData_dMaybe.C_Maybe_Just (dtb__27))
  | Core_dTerm.C_Value_VInt (dtb__28) -> (B_dData_dMaybe.C_Maybe_Just (dtb__28))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 348 "Vuna/Compiler/Core/Eval.vuna"
and v_natApplyInt = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__29) -> (match dtb__29 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__30, dtb__31) -> (match dtb__31 with
  | B_dData_dList.C_List_Nil -> (if (dtb__30 = Base_dIntrinsics.v_natSuccCtor) then (v_natSuccInt mc1) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VCon (dtb__32, dtb__33) -> (match dtb__33 with
  | B_dData_dList.C_List_Nil -> (if (dtb__32 = Base_dIntrinsics.v_natSuccCtor) then (v_natSuccInt mc1) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 353 "Vuna/Compiler/Core/Eval.vuna"
and v_natSuccInt = (fun (a : Core_dTerm.t_Value) -> (match (v_natValueToInt a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (B_dData_dMaybe.C_Maybe_Just (((v_natSatAdd dtb__34) 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 359 "Vuna/Compiler/Core/Eval.vuna"
and v_natCtorInt = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut2 = args in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (match dtb__36 with
  | B_dData_dList.C_List_Nil -> (match (v_natValueToInt dtb__35) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just (((v_natSatAdd dtb__37) 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 375 "Vuna/Compiler/Core/Eval.vuna"
let v_asNat = (fun (v : Core_dTerm.t_Value) -> (v_natValueToInt v))

# 431 "Vuna/Compiler/Core/Eval.vuna"
let rec v_floatMantissaGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : bool) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : bool) (mc6 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (dtb__38 = 46) then (((((((v_floatMantissaGo dtb__39) false) mc2) mc3) mc4) mc5) mc6) else (if (if (dtb__38 >= 48) then (dtb__38 <= 57) else false) then (if (if (B_dData_dBool.v_not mc5) then (dtb__38 = 48) else false) then (if mc1 then (((((((v_floatMantissaGo dtb__39) true) mc2) mc3) mc4) false) mc6) else (((((((v_floatMantissaGo dtb__39) false) mc2) (mc3 + 1)) mc4) false) mc6)) else (if (mc4 < 18) then (if mc1 then (((((((v_floatMantissaGo dtb__39) true) ((mc2 * 10) + (dtb__38 - 48))) mc3) (mc4 + 1)) true) mc6) else (((((((v_floatMantissaGo dtb__39) false) ((mc2 * 10) + (dtb__38 - 48))) (mc3 + 1)) (mc4 + 1)) true) mc6)) else (if mc1 then (((((((v_floatMantissaGo dtb__39) true) mc2) mc3) mc4) true) (mc6 + 1)) else (((((((v_floatMantissaGo dtb__39) false) mc2) (mc3 + 1)) mc4) true) (mc6 + 1))))) else (((((((v_floatMantissaGo dtb__39) mc1) mc2) mc3) mc4) mc5) mc6)))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = (mc3 - mc6) }
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Core/Eval.vuna"
let v_floatMantissaOf = (fun (cs : int B_dData_dList.t_List) -> (((((((v_floatMantissaGo cs) true) 0) 0) 0) false) 0))

# 466 "Vuna/Compiler/Core/Eval.vuna"
let rec v_charsAre = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> (if (dtb__40 = dtb__42) then ((v_charsAre dtb__41) dtb__43) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 471 "Vuna/Compiler/Core/Eval.vuna"
let rec v_digitsOfChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (if (if (dtb__44 >= 48) then (dtb__44 <= 57) else false) then ((v_digitsOfChars dtb__45) ((mc1 * 10) + (dtb__44 - 48))) else ((v_digitsOfChars dtb__45) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Core/Eval.vuna"
let v_expOfChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (if (dtb__46 = 45) then (0 - ((v_digitsOfChars dtb__47) 0)) else (if (dtb__46 = 43) then ((v_digitsOfChars dtb__47) 0) else ((v_digitsOfChars mc0) 0)))
  | _ -> ((v_digitsOfChars mc0) 0)
))

# 415 "Vuna/Compiler/Core/Eval.vuna"
let rec v_floatSplitExpGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (if (if (dtb__48 = 101) then true else (dtb__48 = 69)) then { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (v_expOfChars dtb__49) } else ((v_floatSplitExpGo dtb__49) (B_dData_dList.C_List__x58__x58_ (dtb__48, mc1))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Compiler/Core/Eval.vuna"
let v_floatSplitExp = (fun (cs : int B_dData_dList.t_List) -> ((v_floatSplitExpGo cs) B_dData_dList.C_List_Nil))

# 478 "Vuna/Compiler/Core/Eval.vuna"
let rec v_pow10Of = (fun (n : int) -> (if (n <= 0) then 1 else (if (n > 18) then 1000000000000000000 else ((v_pow10Of (n - 1)) * 10))))

# 456 "Vuna/Compiler/Core/Eval.vuna"
let rec v_pow10Float = (fun (n : int) -> (if (n <= 0) then 1.0 else (if (n <= 18) then (float_of_int (v_pow10Of n)) else ((float_of_int (v_pow10Of 18)) *. (v_pow10Float (n - 18))))))

# 462 "Vuna/Compiler/Core/Eval.vuna"
let v_scaleFloatPow10 = (fun (k : int) (x : float) -> (if (k = 0) then x else (if (k > 0) then (x *. (v_pow10Float k)) else (x /. (v_pow10Float (0 - k))))))

# 396 "Vuna/Compiler/Core/Eval.vuna"
let v_floatMagOfChars = (fun (cs : int B_dData_dList.t_List) -> (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (97, (B_dData_dList.C_List__x58__x58_ (110, B_dData_dList.C_List_Nil))))))) then (0.0 /. 0.0) else (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (102, (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (116, (B_dData_dList.C_List__x58__x58_ (121, B_dData_dList.C_List_Nil))))))))))))))))) then (1.0 /. 0.0) else (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (102, B_dData_dList.C_List_Nil))))))) then (1.0 /. 0.0) else (let p = (v_floatSplitExp cs) in (let q = (v_floatMantissaOf (B_dData_dTuple_dOps.v_firstOf p)) in (let k = ((B_dData_dTuple_dOps.v_secondOf p) - (B_dData_dTuple_dOps.v_secondOf q)) in ((v_scaleFloatPow10 k) (float_of_int (B_dData_dTuple_dOps.v_firstOf q))))))))))

# 388 "Vuna/Compiler/Core/Eval.vuna"
let v_floatOfRaw = (fun (raw : string) -> (let nd_uscrut1 = (B_dData_dList.dtp_unpack raw) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (if (dtb__50 = 45) then ((0.0 -. 1.0) *. (v_floatMagOfChars dtb__51)) else (if (dtb__50 = 43) then (v_floatMagOfChars dtb__51) else (v_floatMagOfChars nd_uscrut1)))
  | _ -> (v_floatMagOfChars nd_uscrut1)
)))

# 483 "Vuna/Compiler/Core/Eval.vuna"
let v_showFloatOf = (fun (x : float) -> (B_dData_dFloat.v_floatRender x))

# 486 "Vuna/Compiler/Core/Eval.vuna"
let v_asFloat = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VFloat (dtb__52) -> (B_dData_dMaybe.C_Maybe_Just (dtb__52))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 490 "Vuna/Compiler/Core/Eval.vuna"
let v_floatPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> float) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (match dtb__54 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__53) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VFloat ((mc1 dtb__55)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 497 "Vuna/Compiler/Core/Eval.vuna"
let v_floatPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> (float) -> float) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__57 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__59 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__56) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (match (v_asFloat dtb__58) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VFloat (((mc1 dtb__60) dtb__61)))))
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

# 507 "Vuna/Compiler/Core/Eval.vuna"
let v_floatBool2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> (float) -> bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__63 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__62) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (match (v_asFloat dtb__64) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool (((mc1 dtb__66) dtb__67)))))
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

# 517 "Vuna/Compiler/Core/Eval.vuna"
let v_asStr = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VStr (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (dtb__68))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 521 "Vuna/Compiler/Core/Eval.vuna"
let v_asBool = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__69) -> (B_dData_dMaybe.C_Maybe_Just (dtb__69))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 525 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> (int) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__71 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__70) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (match (v_asInt dtb__72) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__74) dtb__75)))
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

# 538 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim2Div = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__79 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__76) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (match (v_asInt dtb__78) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (if (dtb__81 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt ((if dtb__81 = 0 then failwith "division by zero" else dtb__80 / dtb__81))))))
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

# 548 "Vuna/Compiler/Core/Eval.vuna"
let v_boolPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (bool) -> (bool) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (match dtb__83 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__85 with
  | B_dData_dList.C_List_Nil -> (match (v_asBool dtb__82) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match (v_asBool dtb__84) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__86) dtb__87)))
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

# 559 "Vuna/Compiler/Core/Eval.vuna"
let v_primConst = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (mc1))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 563 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (match dtb__89 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match dtb__91 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__88) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (match (v_asStr dtb__90) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__92) dtb__93)))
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

# 573 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__95 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__94) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (B_dData_dMaybe.C_Maybe_Just ((mc1 dtb__96)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 580 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__98 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__97) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (mc1 dtb__99)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 587 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> (int) -> Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__101 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__103 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__100) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> (match (v_asNat dtb__102) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__105) -> ((mc1 dtb__104) dtb__105)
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

# 597 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim2Div = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__107 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__106) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (match (v_asNat dtb__108) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__111) -> (if (dtb__111 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (v_natValueMaybe (if dtb__111 = 0 then failwith "division by zero" else dtb__110 / dtb__111)))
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

# 607 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__112, dtb__113) -> (match dtb__113 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__112) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (B_dData_dMaybe.C_Maybe_Just ((mc1 dtb__114)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 615 "Vuna/Compiler/Core/Eval.vuna"
let v_strEq = (fun (a : string) (b : string) -> (a = b))

# 637 "Vuna/Compiler/Core/Eval.vuna"
let v_cmpInt = (fun (a : int) (b : int) -> (if (a = b) then 0 else (if (a < b) then (0 - 1) else 1)))

# 618 "Vuna/Compiler/Core/Eval.vuna"
let v_genericCmp = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNat (dtb__115) -> (match mc1 with
  | Core_dTerm.C_Value_VNat (dtb__116) -> (B_dData_dMaybe.C_Maybe_Just (((v_cmpInt dtb__115) dtb__116)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VBool (dtb__117) -> (match mc1 with
  | Core_dTerm.C_Value_VBool (dtb__118) -> (B_dData_dMaybe.C_Maybe_Just ((if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__117) dtb__118) then 0 else (if dtb__117 then 1 else (0 - 1)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VStr (dtb__119) -> (match mc1 with
  | Core_dTerm.C_Value_VStr (dtb__120) -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__119 = dtb__120) then 0 else (if (dtb__119 < dtb__120) then (0 - 1) else 1))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VInt (dtb__121) -> (match mc1 with
  | Core_dTerm.C_Value_VInt (dtb__122) -> (B_dData_dMaybe.C_Maybe_Just (((v_cmpInt dtb__121) dtb__122)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 640 "Vuna/Compiler/Core/Eval.vuna"
let v_genericPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__124 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__126 with
  | B_dData_dList.C_List_Nil -> (match ((v_genericCmp dtb__123) dtb__125) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool ((mc1 dtb__127)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 647 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim3 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> (string) -> (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__129 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__131 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (match dtb__133 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__128) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (match (v_asStr dtb__130) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (match (v_asStr dtb__132) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> (B_dData_dMaybe.C_Maybe_Just ((((mc1 dtb__134) dtb__135) dtb__136)))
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

# 664 "Vuna/Compiler/Core/Eval.vuna"
let rec v_valueEqFuel = (fun (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match a with
  | Core_dTerm.C_Value_VType (dtb__137) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__138) -> (B_dData_dMaybe.C_Maybe_Just (((Core_dTerm.v_levelEq dtb__137) dtb__138)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VInt (dtb__139) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__140) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__139 = dtb__140)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VNat (dtb__141) -> (match b with
  | Core_dTerm.C_Value_VNat (dtb__142) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__141 = dtb__142)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VStr (dtb__143) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__144) -> (B_dData_dMaybe.C_Maybe_Just (((v_strEq dtb__143) dtb__144)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VFloat (dtb__145) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__146) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__145 = dtb__146)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VBool (dtb__147) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__148) -> (B_dData_dMaybe.C_Maybe_Just ((((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__147) dtb__148)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VCon (dtb__149, dtb__150) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__151, dtb__152) -> (if (dtb__149 = dtb__151) then (((v_valueListEqFuel (fuel - 1)) dtb__150) dtb__152) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VNeutral (dtb__153) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__154) -> (((v_neutralEqFuel (fuel - 1)) dtb__153) dtb__154)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VPi (dtb__155, dtb__156, dtb__157, dtb__158, dtb__159) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VLam (dtb__160, dtb__161, dtb__162) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__163, dtb__164) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__165, dtb__166) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__167, dtb__168) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__169, dtb__170, dtb__171, dtb__172, dtb__173) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__174, dtb__175, dtb__176) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
# 710 "Vuna/Compiler/Core/Eval.vuna"
and v_neutralEqFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Neutral) (mc2 : Core_dTerm.t_Neutral) -> (match mc1 with
  | Core_dTerm.C_Neutral_NVar (dtb__177, dtb__178, dtb__179) -> (match mc2 with
  | Core_dTerm.C_Neutral_NVar (dtb__180, dtb__181, dtb__182) -> (if (if (dtb__177 = dtb__180) then (dtb__178 = dtb__181) else false) then (((v_valueListEqFuel (mc0 - 1)) dtb__179) dtb__182) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__183, dtb__184) -> (match mc2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__185, dtb__186) -> (if (dtb__183 = dtb__185) then (((v_valueListEqFuel (mc0 - 1)) dtb__184) dtb__186) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))
# 721 "Vuna/Compiler/Core/Eval.vuna"
and v_valueListEqFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (let nd_uscrut9 = (((v_valueEqFuel mc0) dtb__187) dtb__189) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (if dtb__191 then (((v_valueListEqFuel mc0) dtb__188) dtb__190) else (B_dData_dMaybe.C_Maybe_Just (false)))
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

# 745 "Vuna/Compiler/Core/Eval.vuna"
let rec v_isHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__192) -> (match dtb__192 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__193, dtb__194) -> (match dtb__194 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__196 with
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (if (dtb__193 = Base_dIntrinsics.v_effNamedName) then (v_isHostLabel dtb__197) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (dtb__193 = Base_dIntrinsics.v_effHostOpName)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 937 "Vuna/Compiler/Core/Eval.vuna"
let rec v_strHashChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> ((v_strHashChars dtb__200) ((mc1 * 131) + dtb__199))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 934 "Vuna/Compiler/Core/Eval.vuna"
let v_strHashOf = (fun (s : string) -> ((v_strHashChars (B_dData_dList.dtp_unpack s)) 0))

# 955 "Vuna/Compiler/Core/Eval.vuna"
let rec v_nthByte = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (if (mc1 <= 0) then dtb__201 else ((v_nthByte dtb__202) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 952 "Vuna/Compiler/Core/Eval.vuna"
let v_strAtBytes = (fun (s : string) (i : int) -> (if (if (i < 0) then true else (i >= (String.length s))) then (0 - 1) else ((v_nthByte (B_dData_dList.dtp_unpack s)) i)))

# 942 "Vuna/Compiler/Core/Eval.vuna"
let v_atPrim = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (match dtb__204 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (match dtb__206 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__203) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (match (v_asInt dtb__205) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (((v_strAtBytes dtb__207) dtb__208)))))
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

# 982 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_takeBytes = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (B_dData_dList.C_List__x58__x58_ (dtb__209, ((v_takeBytes (n - 1)) dtb__210)))
  | _ -> failwith "DT: impossible branch"
)))

# 991 "Vuna/Compiler/Core/Eval.vuna"
let rec v_dropBytes = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> ((v_dropBytes (n - 1)) dtb__212)
  | _ -> failwith "DT: impossible branch"
)))

# 974 "Vuna/Compiler/Core/Eval.vuna"
let v_substringBytes = (fun (start : int) (len : int) (s : string) -> (let n = (String.length s) in (let st = (if (start < 0) then 0 else (if (start > n) then n else start)) in (let ln = (if (len < 0) then 0 else (if ((st + len) > n) then (n - st) else len)) in (B_dData_dList.dtp_pack ((v_takeBytes ln) ((v_dropBytes st) (B_dData_dList.dtp_unpack s))))))))

# 961 "Vuna/Compiler/Core/Eval.vuna"
let v_substringPrim = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__213, dtb__214) -> (match dtb__214 with
  | B_dData_dList.C_List__x58__x58_ (dtb__215, dtb__216) -> (match dtb__216 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__218 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__213) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (match (v_asInt dtb__215) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (match (v_asStr dtb__217) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VStr ((((v_substringBytes dtb__219) dtb__220) dtb__221)))))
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

# 1009 "Vuna/Compiler/Core/Eval.vuna"
let rec v_argAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__222)) else ((v_argAt (mc0 - 1)) dtb__223))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1014 "Vuna/Compiler/Core/Eval.vuna"
let v_evalProjFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (i : int) (fi : int) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (match v with
  | Core_dTerm.C_Value_VCon (dtb__224, dtb__225) -> (match ((v_argAt i) dtb__225) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> dtb__226
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
)))

# 38 "Vuna/Compiler/Core/Eval.vuna"
let rec v_evalFuel = (fun (fuel : int) (env : Core_dTerm.t_Value B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__227, dtb__228, dtb__229) -> (match ((v_lookupEnv dtb__228) env) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> dtb__230
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__227, dtb__228, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TMeta (dtb__231) -> (Core_dTerm.C_Value_VMeta (dtb__231, B_dData_dList.C_List_Nil))
  | Core_dTerm.C_Term_TGlobal (dtb__232) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__232, B_dData_dList.C_List_Nil))))
  | Core_dTerm.C_Term_TType (dtb__233) -> (Core_dTerm.C_Value_VType (dtb__233))
  | Core_dTerm.C_Term_TPi (dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> (Core_dTerm.C_Value_VPi (dtb__234, dtb__235, dtb__236, (((v_evalFuel (fuel - 1)) env) dtb__237), { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__238 }))
  | Core_dTerm.C_Term_TLam (dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> (Core_dTerm.C_Value_VLam (dtb__239, dtb__240, { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__243 }))
  | Core_dTerm.C_Term_TApp (dtb__244, dtb__245, dtb__246) -> (((v_applyValueFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__244)) (((v_evalFuel (fuel - 1)) env) dtb__245))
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
  | Core_dTerm.C_Term_TIf (dtb__270, dtb__271, dtb__272) -> (((v_evalIf (((v_evalFuel (fuel - 1)) env) dtb__270)) (((v_evalFuel (fuel - 1)) env) dtb__271)) (((v_evalFuel (fuel - 1)) env) dtb__272))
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
  | _ -> (let nd_uscrut3 = (Core_dNat.v_natCtorOf (Core_dNat.v_natView scrut)) in (match nd_uscrut3 with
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
# 172 "Vuna/Compiler/Core/Eval.vuna"
and v_applyValueFuel = (fun (fuel : int) (f : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (let nd_uscrut3 = f in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__288) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VIf (dtb__289, dtb__290, dtb__291) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VBool (dtb__292) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VStr (dtb__293) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VNat (dtb__294) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VInt (dtb__295) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VProj (dtb__296, dtb__297, dtb__298, dtb__299, dtb__300) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VCase (dtb__301, dtb__302) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VCon (dtb__303, dtb__304) -> (match dtb__304 with
  | B_dData_dList.C_List_Nil -> (if (dtb__303 = Base_dIntrinsics.v_natSuccCtor) then (match a with
  | Core_dTerm.C_Value_VNat (dtb__305) -> (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__305) 1)))
  | _ -> (Core_dTerm.C_Value_VApp (f, a))
) else (Core_dTerm.C_Value_VApp (f, a)))
  | _ -> (Core_dTerm.C_Value_VApp (f, a))
)
  | Core_dTerm.C_Value_VApp (dtb__306, dtb__307) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VPi (dtb__308, dtb__309, dtb__310, dtb__311, dtb__312) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VType (dtb__313) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VMeta (dtb__314, dtb__315) -> (Core_dTerm.C_Value_VMeta (dtb__314, ((B_dData_dList.v_append dtb__315) (B_dData_dList.C_List__x58__x58_ (a, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Value_VNeutral (dtb__316) -> (match dtb__316 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__317, dtb__318) -> (match dtb__318 with
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (match dtb__320 with
  | B_dData_dList.C_List_Nil -> (if (dtb__317 = Base_dIntrinsics.v_primEraseName) then (((v_applyValueFuel (fuel - 1)) dtb__319) a) else (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__317, (B_dData_dList.C_List__x58__x58_ (dtb__319, B_dData_dList.C_List_Nil))))) a))))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__316) a)))
)
  | B_dData_dList.C_List_Nil -> (if (dtb__317 = Base_dIntrinsics.v_primEraseName) then a else (if (dtb__317 = Base_dIntrinsics.v_natSuccCtor) then (match a with
  | Core_dTerm.C_Value_VNat (dtb__321) -> (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__321) 1)))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__317, B_dData_dList.C_List_Nil))) a)))
) else (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__317, B_dData_dList.C_List_Nil))) a)))))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__316) a)))
)
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__316) a)))
)
  | Core_dTerm.C_Value_VLam (dtb__322, dtb__323, dtb__324) -> (match dtb__324 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__325; Core_dTerm.f_Closure_closureBody = dtb__326 } -> (((v_evalFuel (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (a, dtb__325))) dtb__326)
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

# 169 "Vuna/Compiler/Core/Eval.vuna"
let v_applyValue = (fun (f : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) -> (((v_applyValueFuel 128) f) a))

# 213 "Vuna/Compiler/Core/Eval.vuna"
let v_applyClosure = (fun (mc0 : Core_dTerm.t_Closure) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__327; Core_dTerm.f_Closure_closureBody = dtb__328 } -> ((v_eval (B_dData_dList.C_List__x58__x58_ (mc1, dtb__327))) dtb__328)
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Core/Eval.vuna"
let rec v_applySpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> ((v_applySpine ((v_applyValue mc0) dtb__329)) dtb__330)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 906 "Vuna/Compiler/Core/Eval.vuna"
let v_obsReduce = (fun (g : string) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (g = Base_dIntrinsics.v_obsLevelIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsCounterIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsMarkIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanBeginIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanEndIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSampleStartIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSampleStopIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanIntrinsicName) then (let nd_uscrut2 = sp in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> (match dtb__332 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (match dtb__334 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (B_dData_dMaybe.C_Maybe_Just (((v_applyValue dtb__335) (Core_dTerm.C_Value_VInt (0)))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)) else (if (g = Base_dIntrinsics.v_obsSpanLabIntrinsicName) then (let nd_uscrut2 = sp in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> (match dtb__338 with
  | B_dData_dList.C_List__x58__x58_ (dtb__339, dtb__340) -> (match dtb__340 with
  | B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__342) -> (match dtb__342 with
  | B_dData_dList.C_List__x58__x58_ (dtb__343, dtb__344) -> (B_dData_dMaybe.C_Maybe_Just (((v_applyValue dtb__343) (Core_dTerm.C_Value_VInt (0)))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)) else B_dData_dMaybe.C_Maybe_Nothing))))))))))

# 225 "Vuna/Compiler/Core/Eval.vuna"
let rec v_force = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then v else (match v with
  | Core_dTerm.C_Value_VMeta (dtb__345, dtb__346) -> (match ((Core_dTerm.v_solsLookup dtb__345) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__347) -> ((((v_force defs) sols) (fuel - 1)) ((v_applySpine dtb__347) dtb__346))
  | B_dData_dMaybe.C_Maybe_Nothing -> v
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VProj (dtb__348, dtb__349, dtb__350, dtb__351, dtb__352) -> (let b2 = ((((v_force defs) sols) (fuel - 1)) dtb__348) in (match b2 with
  | Core_dTerm.C_Value_VCon (dtb__353, dtb__354) -> (match ((v_argAt dtb__351) dtb__354) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__355) -> ((((v_force defs) sols) (fuel - 1)) dtb__355)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (b2, dtb__349, dtb__350, dtb__351, dtb__352))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (b2, dtb__349, dtb__350, dtb__351, dtb__352))
))
  | Core_dTerm.C_Value_VCase (dtb__356, dtb__357) -> (let s2 = ((((v_force defs) sols) (fuel - 1)) dtb__356) in (match s2 with
  | Core_dTerm.C_Value_VCon (dtb__358, dtb__359) -> (match dtb__357 with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase (s2, B_dData_dList.C_List_Nil))
  | _ -> ((((v_force defs) sols) (fuel - 1)) (((v_applyCaseAlt dtb__358) dtb__359) dtb__357))
)
  | _ -> (let nd_uscrut7 = (Core_dNat.v_natCtorOf (Core_dNat.v_natView s2)) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VCase (s2, dtb__357))
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (match dtb__360 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__361; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__362 } -> (match dtb__357 with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase (s2, B_dData_dList.C_List_Nil))
  | _ -> ((((v_force defs) sols) (fuel - 1)) ((((v_applyCaseAltScrut s2) dtb__361) dtb__362) dtb__357))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))
  | Core_dTerm.C_Value_VApp (dtb__363, dtb__364) -> (let f2 = ((((v_force defs) sols) (fuel - 1)) dtb__363) in (let nd_uscrut7 = f2 in (match nd_uscrut7 with
  | Core_dTerm.C_Value_VFloat (dtb__365) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VIf (dtb__366, dtb__367, dtb__368) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VBool (dtb__369) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VStr (dtb__370) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VNat (dtb__371) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VInt (dtb__372) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VProj (dtb__373, dtb__374, dtb__375, dtb__376, dtb__377) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VCase (dtb__378, dtb__379) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VCon (dtb__380, dtb__381) -> (match dtb__381 with
  | B_dData_dList.C_List_Nil -> (if (dtb__380 = Base_dIntrinsics.v_natSuccCtor) then (match dtb__364 with
  | Core_dTerm.C_Value_VNat (dtb__382) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VNat (((v_natSatAdd dtb__382) 1))))
  | _ -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
) else (Core_dTerm.C_Value_VApp (f2, dtb__364)))
  | _ -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
)
  | Core_dTerm.C_Value_VApp (dtb__383, dtb__384) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VPi (dtb__385, dtb__386, dtb__387, dtb__388, dtb__389) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VType (dtb__390) -> (Core_dTerm.C_Value_VApp (f2, dtb__364))
  | Core_dTerm.C_Value_VNeutral (dtb__391) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__391) dtb__364))))
  | Core_dTerm.C_Value_VMeta (dtb__392, dtb__393) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VMeta (dtb__392, ((B_dData_dList.v_append dtb__393) (B_dData_dList.C_List__x58__x58_ (dtb__364, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__394, dtb__395, dtb__396) -> ((((v_force defs) sols) (fuel - 1)) ((v_applyClosure dtb__396) dtb__364))
  | _ -> failwith "DT: impossible branch"
)))
  | Core_dTerm.C_Value_VNeutral (dtb__397) -> (match dtb__397 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__398, dtb__399) -> (match ((Core_dTerm.v_defLookup dtb__398) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.delta") 1) in ((((v_force defs) sols) (fuel - 1)) ((v_applySpine ((v_eval B_dData_dList.C_List_Nil) dtb__400)) dtb__399)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_primReduce defs) sols) (fuel - 1)) dtb__398) dtb__399) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> ((((v_force defs) sols) (fuel - 1)) dtb__401)
  | B_dData_dMaybe.C_Maybe_Nothing -> v
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> v
)
  | Core_dTerm.C_Value_VType (dtb__402) -> v
  | Core_dTerm.C_Value_VPi (dtb__403, dtb__404, dtb__405, dtb__406, dtb__407) -> v
  | Core_dTerm.C_Value_VLam (dtb__408, dtb__409, dtb__410) -> v
  | Core_dTerm.C_Value_VCon (dtb__411, dtb__412) -> v
  | Core_dTerm.C_Value_VInt (dtb__413) -> v
  | Core_dTerm.C_Value_VNat (dtb__414) -> v
  | Core_dTerm.C_Value_VStr (dtb__415) -> v
  | Core_dTerm.C_Value_VBool (dtb__416) -> v
  | Core_dTerm.C_Value_VIf (dtb__417, dtb__418, dtb__419) -> v
  | Core_dTerm.C_Value_VFloat (dtb__420) -> v
  | _ -> failwith "DT: impossible branch"
)))
# 752 "Vuna/Compiler/Core/Eval.vuna"
and v_rowRemReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (e : Core_dTerm.t_Value) (r : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (v_isHostLabel e) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((((v_force defs) sols) (fuel - 1)) r) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VCon (dtb__421, dtb__422) -> (match dtb__422 with
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (match dtb__424 with
  | B_dData_dList.C_List__x58__x58_ (dtb__425, dtb__426) -> (if (dtb__421 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut14 = (((v_valueEqFuel (fuel - 1)) e) dtb__423) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__427) -> (if dtb__427 then (B_dData_dMaybe.C_Maybe_Just (dtb__425)) else (match (((((v_rowRemReduce defs) sols) (fuel - 1)) e) dtb__425) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__428) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__421, (B_dData_dList.C_List__x58__x58_ (dtb__423, (B_dData_dList.C_List__x58__x58_ (dtb__428, B_dData_dList.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (if (dtb__421 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_effRowNilCtor, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (dtb__421 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_effRowNilCtor, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))))
# 777 "Vuna/Compiler/Core/Eval.vuna"
and v_appendReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((v_force defs) sols) (fuel - 1)) a) with
  | Core_dTerm.C_Value_VCon (dtb__429, dtb__430) -> (if (dtb__429 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (((((v_force defs) sols) (fuel - 1)) b))) else (if (dtb__429 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut7 = dtb__430 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__431, dtb__432) -> (match dtb__432 with
  | B_dData_dList.C_List__x58__x58_ (dtb__433, dtb__434) -> (match ((((v_force defs) sols) (fuel - 1)) b) with
  | Core_dTerm.C_Value_VCon (dtb__435, dtb__436) -> (if (dtb__435 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__429, (B_dData_dList.C_List__x58__x58_ (dtb__431, (B_dData_dList.C_List__x58__x58_ (dtb__433, B_dData_dList.C_List_Nil)))))))) else (match (((((v_appendReduce defs) sols) (fuel - 1)) dtb__433) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__437) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__429, (B_dData_dList.C_List__x58__x58_ (dtb__431, (B_dData_dList.C_List__x58__x58_ (dtb__437, B_dData_dList.C_List_Nil))))))))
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
# 803 "Vuna/Compiler/Core/Eval.vuna"
and v_primReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (g : string) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (g = Base_dIntrinsics.v_effRowRemName) then (let nd_uscrut5 = sp in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__438, dtb__439) -> (match dtb__439 with
  | B_dData_dList.C_List__x58__x58_ (dtb__440, dtb__441) -> (((((v_rowRemReduce defs) sols) (fuel - 1)) dtb__438) dtb__440)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_effRowAppendName) then (let nd_uscrut5 = sp in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__442, dtb__443) -> (match dtb__443 with
  | B_dData_dList.C_List__x58__x58_ (dtb__444, dtb__445) -> (((((v_appendReduce defs) sols) (fuel - 1)) dtb__442) dtb__444)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (match (Base_dIntrinsics.v_findIntrinsic g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__446) -> (match (dtb__446).Base_dIntrinsics.f_Intrinsic_intrinsicOp with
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
  | B_dData_dList.C_List__x58__x58_ (dtb__447, dtb__448) -> (match dtb__447 with
  | Core_dTerm.C_Value_VInt (dtb__449) -> (match dtb__448 with
  | B_dData_dList.C_List_Nil -> (v_natValueMaybe dtb__449)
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
  | B_dData_dList.C_List__x58__x58_ (dtb__450, dtb__451) -> (match dtb__450 with
  | Core_dTerm.C_Value_VFloat (dtb__452) -> (match dtb__451 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VStr ((v_showFloatOf dtb__452)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dIntrinsics.C_IntrinsicOp_OpFloatFromInt -> ((v_intPrim1 sp) (fun (n : int) -> (Core_dTerm.C_Value_VFloat ((float_of_int n)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpIntFromFloat -> (let nd_uscrut7 = sp in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__453, dtb__454) -> (match dtb__453 with
  | Core_dTerm.C_Value_VFloat (dtb__455) -> (match dtb__454 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt ((int_of_float dtb__455)))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__456, dtb__457) -> (match dtb__457 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__456))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__458) -> (B_dData_dMaybe.C_Maybe_Just (dtb__458))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (g = Base_dIntrinsics.v_logOnIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool (false)))) else (if (g = Base_dIntrinsics.v_logEmitIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 736 "Vuna/Compiler/Core/Eval.vuna"
let v_forceLabelArgs = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (v : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_force defs) sols) fuel) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VNeutral (dtb__459) -> (match dtb__459 with
  | Core_dTerm.C_Neutral_NVar (dtb__460, dtb__461, dtb__462) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__460, dtb__461, ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_force defs) sols) fuel) a))) dtb__462)))))
  | Core_dTerm.C_Neutral_NGlobal (dtb__463, dtb__464) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__463, ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_force defs) sols) fuel) a))) dtb__464)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> nd_uscrut4
)))

# 1026 "Vuna/Compiler/Core/Eval.vuna"
let rec v_normalizeFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then v else (if (evalFuel <= 0) then v else (match ((((v_force defs) sols) evalFuel) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__465) -> (((((v_normalizeNeutralFuel (fuel - 1)) defs) sols) evalFuel) dtb__465)
  | Core_dTerm.C_Value_VCon (dtb__466, dtb__467) -> ((v_evalConValue dtb__466) ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__467))
  | Core_dTerm.C_Value_VApp (dtb__468, dtb__469) -> (Core_dTerm.C_Value_VApp ((((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel) dtb__468), (((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel) dtb__469)))
  | Core_dTerm.C_Value_VIf (dtb__470, dtb__471, dtb__472) -> (((((((v_normalizeIfFuel (fuel - 1)) defs) sols) evalFuel) dtb__470) dtb__471) dtb__472)
  | Core_dTerm.C_Value_VCase (dtb__473, dtb__474) -> ((((((v_normalizeCaseFuel (fuel - 1)) defs) sols) evalFuel) dtb__473) dtb__474)
  | Core_dTerm.C_Value_VProj (dtb__475, dtb__476, dtb__477, dtb__478, dtb__479) -> (((((((((v_normalizeProjFuel (fuel - 1)) defs) sols) evalFuel) dtb__475) dtb__476) dtb__477) dtb__478) dtb__479)
  | Core_dTerm.C_Value_VType (dtb__480) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VPi (dtb__481, dtb__482, dtb__483, dtb__484, dtb__485) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VLam (dtb__486, dtb__487, dtb__488) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VMeta (dtb__489, dtb__490) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VInt (dtb__491) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VNat (dtb__492) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VStr (dtb__493) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VBool (dtb__494) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VFloat (dtb__495) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | _ -> failwith "DT: impossible branch"
))))
# 1053 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeCaseFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VCase (scrut, alts)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VCase (scrut, alts)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) scrut) with
  | Core_dTerm.C_Value_VCon (dtb__496, dtb__497) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) (((v_applyCaseAlt dtb__496) dtb__497) alts))
  | dtb__498 -> (let nd_uscrut7 = (Core_dNat.v_natCtorOf (Core_dNat.v_natView dtb__498)) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VCase (dtb__498, alts))
  | B_dData_dMaybe.C_Maybe_Just (dtb__499) -> (match dtb__499 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__500; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__501 } -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) ((((v_applyCaseAltScrut dtb__498) dtb__500) dtb__501) alts))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
))))
# 1068 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeProjFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (v : Core_dTerm.t_Value) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (i : int) (fi : int) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) v) with
  | Core_dTerm.C_Value_VCon (dtb__502, dtb__503) -> (match ((v_argAt i) dtb__503) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__504) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) dtb__504)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
  | _ -> failwith "DT: impossible branch"
)
  | dtb__505 -> (Core_dTerm.C_Value_VProj (dtb__505, c, tele, i, fi))
))))
# 1082 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeNeutralFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (n : Core_dTerm.t_Neutral) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VNeutral (n)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VNeutral (n)) else (match n with
  | Core_dTerm.C_Neutral_NVar (dtb__506, dtb__507, dtb__508) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__506, dtb__507, ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__508)))))
  | Core_dTerm.C_Neutral_NGlobal (dtb__509, dtb__510) -> (let sp2 = ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__510) in (match ((Core_dTerm.v_defLookup dtb__509) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__511) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) ((v_applySpine ((v_eval B_dData_dList.C_List_Nil) dtb__511)) sp2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_primReduce defs) sols) (evalFuel - 1)) dtb__509) sp2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__512) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) dtb__512)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__509, sp2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
# 1101 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeIfFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (c : Core_dTerm.t_Value) (th : Core_dTerm.t_Value) (el : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VIf (c, th, el)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VIf (c, th, el)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) c) with
  | Core_dTerm.C_Value_VBool (dtb__513) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) (if dtb__513 then th else el))
  | dtb__514 -> (Core_dTerm.C_Value_VIf (dtb__514, th, el))
))))

# 1120 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteFuelBound = 262144

# 1194 "Vuna/Compiler/Core/Eval.vuna"
let v_applyClosureBinder = (fun (mc0 : Core_dTerm.t_Closure) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__515; Core_dTerm.f_Closure_closureBody = dtb__516 } -> ((v_eval ((B_dData_dList.v_append (B_dData_dList.v_reverse mc1)) dtb__515)) dtb__516)
  | _ -> failwith "DT: impossible branch"
))

# 1197 "Vuna/Compiler/Core/Eval.vuna"
let v_freshVar = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1188 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_argValsAt = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__517, dtb__518) -> (match dtb__517 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__519; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__520 } -> (B_dData_dList.C_List__x58__x58_ (((v_freshVar dtb__519) (mc1 + mc2)), (((v_argValsAt dtb__518) mc1) (mc2 + 1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1226 "Vuna/Compiler/Core/Eval.vuna"
let v_varIndexM = (fun (depth : int) (level : int) -> (if (level < depth) then (B_dData_dMaybe.C_Maybe_Just (((depth - level) - 1))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1238 "Vuna/Compiler/Core/Eval.vuna"
let v_rigHead = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__521, dtb__522) -> dtb__521
  | B_dData_dList.C_List_Nil -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))

# 1242 "Vuna/Compiler/Core/Eval.vuna"
let v_rigTail = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__523, dtb__524) -> dtb__524
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1233 "Vuna/Compiler/Core/Eval.vuna"
let rec v_applyTermSpineWith = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__525, dtb__526) -> (((v_applyTermSpineWith (v_rigTail mc0)) (Core_dTerm.C_Term_TApp (mc1, dtb__525, (v_rigHead mc0)))) dtb__526)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1229 "Vuna/Compiler/Core/Eval.vuna"
let v_applyTermSpine = (v_applyTermSpineWith B_dData_dList.C_List_Nil)

# 1133 "Vuna/Compiler/Core/Eval.vuna"
let rec v_quoteFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (depth : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) else (match v with
  | Core_dTerm.C_Value_VType (dtb__527) -> (Core_dTerm.C_Term_TType (dtb__527))
  | Core_dTerm.C_Value_VPi (dtb__528, dtb__529, dtb__530, dtb__531, dtb__532) -> (Core_dTerm.C_Term_TPi (dtb__528, dtb__529, dtb__530, ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__531), ((((v_quoteFuelWith rigs) (fuel - 1)) (depth + 1)) ((v_applyClosure dtb__532) ((v_freshVar dtb__528) depth)))))
  | Core_dTerm.C_Value_VLam (dtb__533, dtb__534, dtb__535) -> (Core_dTerm.C_Term_TLam (dtb__533, dtb__534, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((((v_quoteFuelWith rigs) (fuel - 1)) (depth + 1)) ((v_applyClosure dtb__535) ((v_freshVar dtb__533) depth)))))
  | Core_dTerm.C_Value_VNeutral (dtb__536) -> ((((v_quoteNeutralFuelWith rigs) (fuel - 1)) depth) dtb__536)
  | Core_dTerm.C_Value_VMeta (dtb__537, dtb__538) -> ((v_applyTermSpine (Core_dTerm.C_Term_TMeta (dtb__537))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) (fuel - 1)) depth) a))) dtb__538))
  | Core_dTerm.C_Value_VCon (dtb__539, dtb__540) -> (Core_dTerm.C_Term_TCon (dtb__539, (((((v_quoteArgValuesWith rigs) ((Core_dTerm.v_argRigsFor rigs) dtb__539)) (fuel - 1)) depth) dtb__540)))
  | Core_dTerm.C_Value_VApp (dtb__541, dtb__542) -> (Core_dTerm.C_Term_TApp (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__541), ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__542), Core_dTerm.C_Rig_RigOmega))
  | Core_dTerm.C_Value_VCase (dtb__543, dtb__544) -> (Core_dTerm.C_Term_TCase (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__543), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_VCaseAlt) -> ((((v_quoteCaseAltFuelWith rigs) (fuel - 1)) depth) alt))) dtb__544)))
  | Core_dTerm.C_Value_VProj (dtb__545, dtb__546, dtb__547, dtb__548, dtb__549) -> (Core_dTerm.C_Term_TProj (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__545), dtb__546, dtb__547, dtb__548, dtb__549))
  | Core_dTerm.C_Value_VInt (dtb__550) -> (Core_dTerm.C_Term_TInt (dtb__550))
  | Core_dTerm.C_Value_VNat (dtb__551) -> (Core_dTerm.C_Term_TNat (dtb__551))
  | Core_dTerm.C_Value_VStr (dtb__552) -> (Core_dTerm.C_Term_TStr (dtb__552))
  | Core_dTerm.C_Value_VFloat (dtb__553) -> (Core_dTerm.C_Term_TFloat ((v_showFloatOf dtb__553)))
  | Core_dTerm.C_Value_VBool (dtb__554) -> (Core_dTerm.C_Term_TBool (dtb__554))
  | Core_dTerm.C_Value_VIf (dtb__555, dtb__556, dtb__557) -> (Core_dTerm.C_Term_TIf (((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__555), ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__556), ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__557)))
  | _ -> failwith "DT: impossible branch"
)))
# 1162 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteCaseAltFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (depth : int) (alt0 : Core_dTerm.t_VCaseAlt) -> (if (fuel <= 0) then { Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = B_dData_dList.C_List_Nil; Core_dTerm.f_CaseAlt_caseAltBody = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) } else (match alt0 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__558; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__559; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__560 } -> (let n = (B_dData_dList.v_length dtb__559) in (let argVals = (((v_argValsAt dtb__559) depth) 0) in (let body = ((((v_quoteFuelWith rigs) (fuel - 1)) (depth + n)) ((v_applyClosureBinder dtb__560) argVals)) in { Core_dTerm.f_CaseAlt_caseAltName = dtb__558; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__559); Core_dTerm.f_CaseAlt_caseAltBody = body })))
  | _ -> failwith "DT: impossible branch"
)))
# 1179 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteArgValuesWith = (fun (rigs : Core_dTerm.t_ArgRigs) (argRigs : Core_dTerm.t_Rig B_dData_dList.t_List) (fuel : int) (depth : int) (vs : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match vs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__561, dtb__562) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_quoteFuelWith rigs) (fuel - 1)) depth) dtb__561); B_dData_dTuple.f_Tuple2_t2_u1 = (v_rigHead argRigs) }, (((((v_quoteArgValuesWith rigs) (v_rigTail argRigs)) (fuel - 1)) depth) dtb__562)))
  | _ -> failwith "DT: impossible branch"
)))
# 1206 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteNeutralFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (depth : int) (n : Core_dTerm.t_Neutral) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) else (match n with
  | Core_dTerm.C_Neutral_NVar (dtb__563, dtb__564, dtb__565) -> (let idx = (match ((v_varIndexM depth) dtb__564) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__566) -> dtb__566
  | B_dData_dMaybe.C_Maybe_Nothing -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
) in (((v_applyTermSpineWith B_dData_dList.C_List_Nil) (Core_dTerm.C_Term_TVar (dtb__563, idx, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) (fuel - 1)) depth) a))) dtb__565)))
  | Core_dTerm.C_Neutral_NGlobal (dtb__567, dtb__568) -> (((v_applyTermSpineWith ((Core_dTerm.v_argRigsFor rigs) dtb__567)) (Core_dTerm.C_Term_TGlobal (dtb__567))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) (fuel - 1)) depth) a))) dtb__568))
  | _ -> failwith "DT: impossible branch"
)))

# 1130 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (v : Core_dTerm.t_Value) -> ((((v_quoteFuelWith rigs) v_quoteFuelBound) depth) v))

# 1125 "Vuna/Compiler/Core/Eval.vuna"
let v_quote = (v_quoteWith Core_dTerm.v_noArgRigs)

# 1159 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteCaseAltWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (alt : Core_dTerm.t_VCaseAlt) -> ((((v_quoteCaseAltFuelWith rigs) v_quoteFuelBound) depth) alt))

# 1156 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteCaseAlt = (v_quoteCaseAltWith Core_dTerm.v_noArgRigs)

# 1175 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteArgValues = (fun (depth : int) (vs : Core_dTerm.t_Value B_dData_dList.t_List) -> (((((v_quoteArgValuesWith Core_dTerm.v_noArgRigs) B_dData_dList.C_List_Nil) v_quoteFuelBound) depth) vs))

# 1203 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteNeutralWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (n : Core_dTerm.t_Neutral) -> ((((v_quoteNeutralFuelWith rigs) v_quoteFuelBound) depth) n))

# 1200 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteNeutral = (v_quoteNeutralWith Core_dTerm.v_noArgRigs)

# 1255 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (v : Core_dTerm.t_Value) -> (let q = (((v_quoteWith rigs) depth) v) in (if (Core_dTerm.v_hasNegativeVar q) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q)))))

# 1268 "Vuna/Compiler/Core/Eval.vuna"
let v_closedSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (_u : int) (m : int) -> (match ((Core_dTerm.v_metaLookupList m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__569) -> (let q = (((v_quoteWith rigs) 0) dtb__569) in (if (if (Core_dTerm.v_hasNegativeVar q) then true else ((Core_dTerm.v_hasFreeTermVar 0) q)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q))))
  | _ -> failwith "DT: impossible branch"
))

# 1265 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas ((v_closedSolvedWith rigs) sols)) 0) t))

# 1262 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetas = (v_substSolvedMetasWith Core_dTerm.v_noArgRigs)

# 1291 "Vuna/Compiler/Core/Eval.vuna"
let v_atSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (depth : int) (m : int) -> (match ((Core_dTerm.v_metaLookupList m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (((v_quoteSolvedWith rigs) depth) dtb__570)
  | _ -> failwith "DT: impossible branch"
))

# 1281 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtWith = (fun (mc0 : Core_dTerm.t_ArgRigs) (mc1 : int) (mc2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Core_dTerm.t_Term) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> (((Core_dTerm.v_substMetas ((v_atSolvedWith mc0) mc2)) mc1) mc3)
))

# 1278 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAt = (v_substSolvedMetasAtWith Core_dTerm.v_noArgRigs)

# 1288 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtGoWith = (fun (rigs : Core_dTerm.t_ArgRigs) (depth : int) (sols : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas ((v_atSolvedWith rigs) sols)) depth) t))

# 1285 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtGo = (v_substSolvedMetasAtGoWith Core_dTerm.v_noArgRigs)

# 1297 "Vuna/Compiler/Core/Eval.vuna"
let v_isNilList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 1303 "Vuna/Compiler/Core/Eval.vuna"
let v_showValueAt = (fun (depth : int) (v : Core_dTerm.t_Value) -> (match v with
  | Core_dTerm.C_Value_VType (dtb__571) -> (if ((Core_dTerm.v_levelToInt dtb__571) = 0) then "Type" else ("Type " ^ (string_of_int (Core_dTerm.v_levelToInt dtb__571))))
  | Core_dTerm.C_Value_VNeutral (dtb__572) -> (match dtb__572 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__573, dtb__574) -> (if (v_isNilList dtb__574) then dtb__573 else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | Core_dTerm.C_Neutral_NVar (dtb__575, dtb__576, dtb__577) -> (if (v_isNilList dtb__577) then dtb__575 else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VMeta (dtb__578, dtb__579) -> (if (v_isNilList dtb__579) then ("?" ^ (string_of_int dtb__578)) else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | Core_dTerm.C_Value_VCon (dtb__580, dtb__581) -> (match ((v_natCtorInt dtb__580) dtb__581) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (string_of_int dtb__582)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VNat (dtb__583) -> (string_of_int dtb__583)
  | Core_dTerm.C_Value_VPi (dtb__584, dtb__585, dtb__586, dtb__587, dtb__588) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VLam (dtb__589, dtb__590, dtb__591) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VApp (dtb__592, dtb__593) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VCase (dtb__594, dtb__595) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VProj (dtb__596, dtb__597, dtb__598, dtb__599, dtb__600) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VInt (dtb__601) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VStr (dtb__602) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VBool (dtb__603) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VIf (dtb__604, dtb__605, dtb__606) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VFloat (dtb__607) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | _ -> failwith "DT: impossible branch"
))

# 1331 "Vuna/Compiler/Core/Eval.vuna"
let v_showValue = (fun (v : Core_dTerm.t_Value) -> ((v_showValueAt 0) v))

# 1337 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeFuelBound = 262144

# 1340 "Vuna/Compiler/Core/Eval.vuna"
let v_normalize = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) -> (((((v_normalizeFuel a3) a1) a2) a3) a4))

# 1343 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeCase = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> ((((((v_normalizeCaseFuel a3) a1) a2) a3) a4) a5))

# 1346 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeNeutral = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Neutral) -> (((((v_normalizeNeutralFuel a3) a1) a2) a3) a4))

# 1349 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeIf = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) (a6 : Core_dTerm.t_Value) -> (((((((v_normalizeIfFuel a3) a1) a2) a3) a4) a5) a6))

# 1371 "Vuna/Compiler/Core/Eval.vuna"
let v_tblSolvedWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (m : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__608) -> (((v_quoteSolvedWith rigs) depth) dtb__608)
  | _ -> failwith "DT: impossible branch"
))

# 1360 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblWith = (fun (rigs : Core_dTerm.t_ArgRigs) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas ((v_tblSolvedWith rigs) sols)) depth) t))

# 1357 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTbl = (v_substSolvedMetasAtTblWith Core_dTerm.v_noArgRigs)

# 1367 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblFuelWith = (fun (rigs : Core_dTerm.t_ArgRigs) (fuel : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> ((((Core_dTerm.v_substMetasFuel fuel) ((v_tblSolvedWith rigs) sols)) depth) t))

# 1364 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblFuel = (v_substSolvedMetasAtTblFuelWith Core_dTerm.v_noArgRigs)
