open Vuna_runtime
# 21 "Vuna/Compiler/Core/Eval.vuna"
let rec v_lookupEnv = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_lookupEnv (mc0 - 1)) dtb__1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Core/Eval.vuna"
let v_evalFuelMax = 1000000

# 68 "Vuna/Compiler/Core/Eval.vuna"
let v_evalAlt = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_CaseAlt) -> (match mc1 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__2; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__3; Core_dTerm.f_CaseAlt_caseAltBody = dtb__4 } -> { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__2; Core_dTerm.f_VCaseAlt_vCaseAltBinders = (Core_dTerm.v_binderPairs dtb__3); Core_dTerm.f_VCaseAlt_vCaseAltClosure = { Core_dTerm.f_Closure_closureEnv = mc0; Core_dTerm.f_Closure_closureBody = dtb__4 } }
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_evalAlts = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (B_dData_dList.C_List__x58__x58_ (((v_evalAlt mc0) dtb__5), ((v_evalAlts mc0) dtb__6)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Core/Eval.vuna"
let v_catchAllEnv = (fun (alt : Core_dTerm.t_VCaseAlt) (scrut : Core_dTerm.t_Value) (env : Core_dTerm.t_Value B_dData_dList.t_List) -> (match (alt).Core_dTerm.f_VCaseAlt_vCaseAltBinders with
  | B_dData_dList.C_List_Nil -> env
  | _ -> (B_dData_dList.C_List__x58__x58_ (scrut, env))
))

# 131 "Vuna/Compiler/Core/Eval.vuna"
let v_evalIf = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__7) -> (if dtb__7 then mc1 else mc2)
  | _ -> (Core_dTerm.C_Value_VIf (mc0, mc1, mc2))
))

# 135 "Vuna/Compiler/Core/Eval.vuna"
let v_spineAppend = (fun (mc0 : Core_dTerm.t_Neutral) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__8, dtb__9) -> (Core_dTerm.C_Neutral_NGlobal (dtb__8, ((B_dData_dList.v_append dtb__9) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Neutral_NVar (dtb__10, dtb__11, dtb__12) -> (Core_dTerm.C_Neutral_NVar (dtb__10, dtb__11, ((B_dData_dList.v_append dtb__12) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Core/Eval.vuna"
let v_asInt = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VInt (dtb__13) -> (B_dData_dMaybe.C_Maybe_Just (dtb__13))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 255 "Vuna/Compiler/Core/Eval.vuna"
let v_natMax = 4611686018427387903

# 258 "Vuna/Compiler/Core/Eval.vuna"
let v_natClamp = (fun (n : int) -> (if (n <= 0) then 0 else (if (n >= v_natMax) then v_natMax else n)))

# 261 "Vuna/Compiler/Core/Eval.vuna"
let v_natSatAdd = (fun (a : int) (b : int) -> (if (a > (v_natMax - b)) then v_natMax else (a + b)))

# 264 "Vuna/Compiler/Core/Eval.vuna"
let v_natSatMul = (fun (a : int) (b : int) -> (if (if (a <= 0) then true else (b <= 0)) then 0 else (if (a > (if b = 0 then failwith "division by zero" else v_natMax / b)) then v_natMax else (a * b))))

# 267 "Vuna/Compiler/Core/Eval.vuna"
let v_natTruncSub = (fun (a : int) (b : int) -> (if (a <= b) then 0 else (a - b)))

# 270 "Vuna/Compiler/Core/Eval.vuna"
let rec v_natValueGo = (fun (n : int) (acc : Core_dTerm.t_Value) -> (if (n <= 0) then acc else ((v_natValueGo (n - 1)) (Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_natSuccCtor, (B_dData_dList.C_List__x58__x58_ (acc, B_dData_dList.C_List_Nil)))))))

# 273 "Vuna/Compiler/Core/Eval.vuna"
let v_natValue = (fun (n : int) -> ((v_natValueGo (v_natClamp n)) (Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_natZeroCtor, B_dData_dList.C_List_Nil))))

# 279 "Vuna/Compiler/Core/Eval.vuna"
let v_natChainLimit = 65536

# 283 "Vuna/Compiler/Core/Eval.vuna"
let v_natValueMaybe = (fun (n : int) -> (if ((v_natClamp n) > v_natChainLimit) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((v_natValue (v_natClamp n))))))

# 286 "Vuna/Compiler/Core/Eval.vuna"
let rec v_natValueToInt = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VCon (dtb__14, dtb__15) -> ((v_natCtorInt dtb__14) dtb__15)
  | Core_dTerm.C_Value_VInt (dtb__16) -> (B_dData_dMaybe.C_Maybe_Just (dtb__16))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 291 "Vuna/Compiler/Core/Eval.vuna"
and v_natCtorInt = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut2 = args in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__17, dtb__18) -> (match dtb__18 with
  | B_dData_dList.C_List_Nil -> (match (v_natValueToInt dtb__17) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (B_dData_dMaybe.C_Maybe_Just (((v_natSatAdd dtb__19) 1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 307 "Vuna/Compiler/Core/Eval.vuna"
let v_asNat = (fun (v : Core_dTerm.t_Value) -> (v_natValueToInt v))

# 363 "Vuna/Compiler/Core/Eval.vuna"
let rec v_floatMantissaGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : bool) (mc2 : int) (mc3 : int) (mc4 : int) (mc5 : bool) (mc6 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20 = 46) then (((((((v_floatMantissaGo dtb__21) false) mc2) mc3) mc4) mc5) mc6) else (if (if (dtb__20 >= 48) then (dtb__20 <= 57) else false) then (if (if (B_dData_dBool.v_not mc5) then (dtb__20 = 48) else false) then (if mc1 then (((((((v_floatMantissaGo dtb__21) true) mc2) mc3) mc4) false) mc6) else (((((((v_floatMantissaGo dtb__21) false) mc2) (mc3 + 1)) mc4) false) mc6)) else (if (mc4 < 18) then (if mc1 then (((((((v_floatMantissaGo dtb__21) true) ((mc2 * 10) + (dtb__20 - 48))) mc3) (mc4 + 1)) true) mc6) else (((((((v_floatMantissaGo dtb__21) false) ((mc2 * 10) + (dtb__20 - 48))) (mc3 + 1)) (mc4 + 1)) true) mc6)) else (if mc1 then (((((((v_floatMantissaGo dtb__21) true) mc2) mc3) mc4) true) (mc6 + 1)) else (((((((v_floatMantissaGo dtb__21) false) mc2) (mc3 + 1)) mc4) true) (mc6 + 1))))) else (((((((v_floatMantissaGo dtb__21) mc1) mc2) mc3) mc4) mc5) mc6)))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = (mc3 - mc6) }
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Core/Eval.vuna"
let v_floatMantissaOf = (fun (cs : int B_dData_dList.t_List) -> (((((((v_floatMantissaGo cs) true) 0) 0) 0) false) 0))

# 398 "Vuna/Compiler/Core/Eval.vuna"
let rec v_charsAre = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__22 = dtb__24) then ((v_charsAre dtb__23) dtb__25) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Core/Eval.vuna"
let rec v_digitsOfChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (if (dtb__26 >= 48) then (dtb__26 <= 57) else false) then ((v_digitsOfChars dtb__27) ((mc1 * 10) + (dtb__26 - 48))) else ((v_digitsOfChars dtb__27) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Core/Eval.vuna"
let v_expOfChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (dtb__28 = 45) then (0 - ((v_digitsOfChars dtb__29) 0)) else (if (dtb__28 = 43) then ((v_digitsOfChars dtb__29) 0) else ((v_digitsOfChars mc0) 0)))
  | _ -> ((v_digitsOfChars mc0) 0)
))

# 347 "Vuna/Compiler/Core/Eval.vuna"
let rec v_floatSplitExpGo = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (if (if (dtb__30 = 101) then true else (dtb__30 = 69)) then { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = (v_expOfChars dtb__31) } else ((v_floatSplitExpGo dtb__31) (B_dData_dList.C_List__x58__x58_ (dtb__30, mc1))))
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc1); B_dData_dPair.f_Pair_second = 0 }
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Core/Eval.vuna"
let v_floatSplitExp = (fun (cs : int B_dData_dList.t_List) -> ((v_floatSplitExpGo cs) B_dData_dList.C_List_Nil))

# 410 "Vuna/Compiler/Core/Eval.vuna"
let rec v_pow10Of = (fun (n : int) -> (if (n <= 0) then 1 else (if (n > 18) then 1000000000000000000 else ((v_pow10Of (n - 1)) * 10))))

# 388 "Vuna/Compiler/Core/Eval.vuna"
let rec v_pow10Float = (fun (n : int) -> (if (n <= 0) then 1.0 else (if (n <= 18) then (float_of_int (v_pow10Of n)) else ((float_of_int (v_pow10Of 18)) *. (v_pow10Float (n - 18))))))

# 394 "Vuna/Compiler/Core/Eval.vuna"
let v_scaleFloatPow10 = (fun (k : int) (x : float) -> (if (k = 0) then x else (if (k > 0) then (x *. (v_pow10Float k)) else (x /. (v_pow10Float (0 - k))))))

# 328 "Vuna/Compiler/Core/Eval.vuna"
let v_floatMagOfChars = (fun (cs : int B_dData_dList.t_List) -> (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (97, (B_dData_dList.C_List__x58__x58_ (110, B_dData_dList.C_List_Nil))))))) then (0.0 /. 0.0) else (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (102, (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (116, (B_dData_dList.C_List__x58__x58_ (121, B_dData_dList.C_List_Nil))))))))))))))))) then (1.0 /. 0.0) else (if ((v_charsAre cs) (B_dData_dList.C_List__x58__x58_ (105, (B_dData_dList.C_List__x58__x58_ (110, (B_dData_dList.C_List__x58__x58_ (102, B_dData_dList.C_List_Nil))))))) then (1.0 /. 0.0) else (let p = (v_floatSplitExp cs) in (let q = (v_floatMantissaOf (B_dData_dPair.v_firstOf p)) in (let k = ((B_dData_dPair.v_secondOf p) - (B_dData_dPair.v_secondOf q)) in ((v_scaleFloatPow10 k) (float_of_int (B_dData_dPair.v_firstOf q))))))))))

# 320 "Vuna/Compiler/Core/Eval.vuna"
let v_floatOfRaw = (fun (raw : string) -> (let nd_uscrut1 = (B_dData_dList.dtp_unpack raw) in (match nd_uscrut1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (dtb__32 = 45) then ((0.0 -. 1.0) *. (v_floatMagOfChars dtb__33)) else (if (dtb__32 = 43) then (v_floatMagOfChars dtb__33) else (v_floatMagOfChars nd_uscrut1)))
  | _ -> (v_floatMagOfChars nd_uscrut1)
)))

# 415 "Vuna/Compiler/Core/Eval.vuna"
let v_showFloatOf = (fun (x : float) -> (B_dData_dFloat.v_floatRender x))

# 418 "Vuna/Compiler/Core/Eval.vuna"
let v_asFloat = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VFloat (dtb__34) -> (B_dData_dMaybe.C_Maybe_Just (dtb__34))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 422 "Vuna/Compiler/Core/Eval.vuna"
let v_floatPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> float) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (match dtb__36 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__35) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VFloat ((mc1 dtb__37)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 429 "Vuna/Compiler/Core/Eval.vuna"
let v_floatPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> (float) -> float) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (match dtb__39 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__41 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__38) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (match (v_asFloat dtb__40) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VFloat (((mc1 dtb__42) dtb__43)))))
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

# 439 "Vuna/Compiler/Core/Eval.vuna"
let v_floatBool2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (float) -> (float) -> bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (match dtb__45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> (match dtb__47 with
  | B_dData_dList.C_List_Nil -> (match (v_asFloat dtb__44) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (match (v_asFloat dtb__46) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool (((mc1 dtb__48) dtb__49)))))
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

# 449 "Vuna/Compiler/Core/Eval.vuna"
let v_asStr = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VStr (dtb__50) -> (B_dData_dMaybe.C_Maybe_Just (dtb__50))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 453 "Vuna/Compiler/Core/Eval.vuna"
let v_asBool = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__51) -> (B_dData_dMaybe.C_Maybe_Just (dtb__51))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 457 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> (int) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__53 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__55 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__52) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match (v_asInt dtb__54) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__56) dtb__57)))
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

# 470 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim2Div = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__59 with
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> (match dtb__61 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__58) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (match (v_asInt dtb__60) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (if (dtb__63 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt ((if dtb__63 = 0 then failwith "division by zero" else dtb__62 / dtb__63))))))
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

# 480 "Vuna/Compiler/Core/Eval.vuna"
let v_boolPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (bool) -> (bool) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | B_dData_dList.C_List_Nil -> (match (v_asBool dtb__64) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (match (v_asBool dtb__66) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (B_dData_dMaybe.C_Maybe_Just (((mc1 dtb__68) dtb__69)))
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

# 491 "Vuna/Compiler/Core/Eval.vuna"
let v_primConst = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (mc1))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 495 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__71 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__70) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (match (v_asStr dtb__72) with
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

# 505 "Vuna/Compiler/Core/Eval.vuna"
let v_intPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__76) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> (B_dData_dMaybe.C_Maybe_Just ((mc1 dtb__78)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 512 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (match dtb__80 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__79) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (mc1 dtb__81)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 519 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> (int) -> Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (match dtb__83 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__85 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__82) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match (v_asNat dtb__84) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> ((mc1 dtb__86) dtb__87)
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

# 529 "Vuna/Compiler/Core/Eval.vuna"
let v_natPrim2Div = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__88, dtb__89) -> (match dtb__89 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match dtb__91 with
  | B_dData_dList.C_List_Nil -> (match (v_asNat dtb__88) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (match (v_asNat dtb__90) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (if (dtb__93 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (v_natValueMaybe (if dtb__93 = 0 then failwith "division by zero" else dtb__92 / dtb__93)))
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

# 539 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim1 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__95 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__94) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (B_dData_dMaybe.C_Maybe_Just ((mc1 dtb__96)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 547 "Vuna/Compiler/Core/Eval.vuna"
let v_strEq = (fun (a : string) (b : string) -> (a = b))

# 565 "Vuna/Compiler/Core/Eval.vuna"
let v_cmpInt = (fun (a : int) (b : int) -> (if (a = b) then 0 else (if (a < b) then (0 - 1) else 1)))

# 550 "Vuna/Compiler/Core/Eval.vuna"
let v_genericCmp = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__97) -> (match mc1 with
  | Core_dTerm.C_Value_VBool (dtb__98) -> (B_dData_dMaybe.C_Maybe_Just ((if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__97) dtb__98) then 0 else (if dtb__97 then 1 else (0 - 1)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VStr (dtb__99) -> (match mc1 with
  | Core_dTerm.C_Value_VStr (dtb__100) -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__99 = dtb__100) then 0 else (if (dtb__99 < dtb__100) then (0 - 1) else 1))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VInt (dtb__101) -> (match mc1 with
  | Core_dTerm.C_Value_VInt (dtb__102) -> (B_dData_dMaybe.C_Maybe_Just (((v_cmpInt dtb__101) dtb__102)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 568 "Vuna/Compiler/Core/Eval.vuna"
let v_genericPrim2 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (int) -> bool) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__104 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__106 with
  | B_dData_dList.C_List_Nil -> (match ((v_genericCmp dtb__103) dtb__105) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool ((mc1 dtb__107)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 575 "Vuna/Compiler/Core/Eval.vuna"
let v_strPrim3 = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) (mc1 : (string) -> (string) -> (string) -> Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__111 with
  | B_dData_dList.C_List__x58__x58_ (dtb__112, dtb__113) -> (match dtb__113 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__108) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match (v_asStr dtb__110) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match (v_asStr dtb__112) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (B_dData_dMaybe.C_Maybe_Just ((((mc1 dtb__114) dtb__115) dtb__116)))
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

# 592 "Vuna/Compiler/Core/Eval.vuna"
let rec v_valueEqFuel = (fun (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match a with
  | Core_dTerm.C_Value_VType (dtb__117) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__118) -> (B_dData_dMaybe.C_Maybe_Just (((Core_dTerm.v_levelEq dtb__117) dtb__118)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VInt (dtb__119) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__120) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__119 = dtb__120)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VStr (dtb__121) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__122) -> (B_dData_dMaybe.C_Maybe_Just (((v_strEq dtb__121) dtb__122)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VFloat (dtb__123) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__124) -> (B_dData_dMaybe.C_Maybe_Just ((dtb__123 = dtb__124)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VBool (dtb__125) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__126) -> (B_dData_dMaybe.C_Maybe_Just ((((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__125) dtb__126)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VCon (dtb__127, dtb__128) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__129, dtb__130) -> (if (dtb__127 = dtb__129) then (((v_valueListEqFuel (fuel - 1)) dtb__128) dtb__130) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VNeutral (dtb__131) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__132) -> (((v_neutralEqFuel (fuel - 1)) dtb__131) dtb__132)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Value_VPi (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VLam (dtb__138, dtb__139, dtb__140) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__141, dtb__142) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__143, dtb__144) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__145, dtb__146) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__152, dtb__153, dtb__154) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
# 634 "Vuna/Compiler/Core/Eval.vuna"
and v_neutralEqFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Neutral) (mc2 : Core_dTerm.t_Neutral) -> (match mc1 with
  | Core_dTerm.C_Neutral_NVar (dtb__155, dtb__156, dtb__157) -> (match mc2 with
  | Core_dTerm.C_Neutral_NVar (dtb__158, dtb__159, dtb__160) -> (if (if (dtb__155 = dtb__158) then (dtb__156 = dtb__159) else false) then (((v_valueListEqFuel (mc0 - 1)) dtb__157) dtb__160) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__161, dtb__162) -> (match mc2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__163, dtb__164) -> (if (dtb__161 = dtb__163) then (((v_valueListEqFuel (mc0 - 1)) dtb__162) dtb__164) else (B_dData_dMaybe.C_Maybe_Just (false)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (false))
)
  | _ -> failwith "DT: impossible branch"
))
# 645 "Vuna/Compiler/Core/Eval.vuna"
and v_valueListEqFuel = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (let nd_uscrut9 = (((v_valueEqFuel mc0) dtb__165) dtb__167) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> (if dtb__169 then (((v_valueListEqFuel mc0) dtb__166) dtb__168) else (B_dData_dMaybe.C_Maybe_Just (false)))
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

# 669 "Vuna/Compiler/Core/Eval.vuna"
let rec v_isHostLabel = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__170) -> (match dtb__170 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__171, dtb__172) -> (match dtb__172 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__174 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (if (dtb__171 = Base_dIntrinsics.v_effNamedName) then (v_isHostLabel dtb__175) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (dtb__171 = Base_dIntrinsics.v_effHostOpName)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 861 "Vuna/Compiler/Core/Eval.vuna"
let rec v_strHashChars = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> ((v_strHashChars dtb__178) (((mc1 * 33) + dtb__177) - ((if 1024 = 0 then failwith "division by zero" else ((mc1 * 33) + dtb__177) / 1024) * 1024)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 858 "Vuna/Compiler/Core/Eval.vuna"
let v_strHashOf = (fun (s : string) -> ((v_strHashChars (B_dData_dList.dtp_unpack s)) 0))

# 879 "Vuna/Compiler/Core/Eval.vuna"
let rec v_nthByte = (fun (mc0 : int B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (mc1 <= 0) then dtb__179 else ((v_nthByte dtb__180) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 876 "Vuna/Compiler/Core/Eval.vuna"
let v_strAtBytes = (fun (s : string) (i : int) -> (if (if (i < 0) then true else (i >= (String.length s))) then (0 - 1) else ((v_nthByte (B_dData_dList.dtp_unpack s)) i)))

# 866 "Vuna/Compiler/Core/Eval.vuna"
let v_atPrim = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (match dtb__182 with
  | B_dData_dList.C_List__x58__x58_ (dtb__183, dtb__184) -> (match dtb__184 with
  | B_dData_dList.C_List_Nil -> (match (v_asStr dtb__181) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (match (v_asInt dtb__183) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (((v_strAtBytes dtb__185) dtb__186)))))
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

# 906 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_takeBytes = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (B_dData_dList.C_List__x58__x58_ (dtb__187, ((v_takeBytes (n - 1)) dtb__188)))
  | _ -> failwith "DT: impossible branch"
)))

# 915 "Vuna/Compiler/Core/Eval.vuna"
let rec v_dropBytes = (fun (n : int) (xs : int B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> ((v_dropBytes (n - 1)) dtb__190)
  | _ -> failwith "DT: impossible branch"
)))

# 898 "Vuna/Compiler/Core/Eval.vuna"
let v_substringBytes = (fun (start : int) (len : int) (s : string) -> (let n = (String.length s) in (let st = (if (start < 0) then 0 else (if (start > n) then n else start)) in (let ln = (if (len < 0) then 0 else (if ((st + len) > n) then (n - st) else len)) in (B_dData_dList.dtp_pack ((v_takeBytes ln) ((v_dropBytes st) (B_dData_dList.dtp_unpack s))))))))

# 885 "Vuna/Compiler/Core/Eval.vuna"
let v_substringPrim = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (match dtb__192 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__194 with
  | B_dData_dList.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__196 with
  | B_dData_dList.C_List_Nil -> (match (v_asInt dtb__191) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> (match (v_asInt dtb__193) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (match (v_asStr dtb__195) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VStr ((((v_substringBytes dtb__197) dtb__198) dtb__199)))))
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

# 933 "Vuna/Compiler/Core/Eval.vuna"
let rec v_argAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__200)) else ((v_argAt (mc0 - 1)) dtb__201))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 938 "Vuna/Compiler/Core/Eval.vuna"
let v_evalProjFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (i : int) (fi : int) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (match v with
  | Core_dTerm.C_Value_VCon (dtb__202, dtb__203) -> (match ((v_argAt i) dtb__203) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> dtb__204
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
)))

# 37 "Vuna/Compiler/Core/Eval.vuna"
let rec v_evalFuel = (fun (fuel : int) (env : Core_dTerm.t_Value B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match t with
  | Core_dTerm.C_Term_TVar (dtb__205, dtb__206, dtb__207) -> (match ((v_lookupEnv dtb__206) env) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> dtb__208
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__205, dtb__206, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TMeta (dtb__209) -> (Core_dTerm.C_Value_VMeta (dtb__209, B_dData_dList.C_List_Nil))
  | Core_dTerm.C_Term_TGlobal (dtb__210) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__210, B_dData_dList.C_List_Nil))))
  | Core_dTerm.C_Term_TType (dtb__211) -> (Core_dTerm.C_Value_VType (dtb__211))
  | Core_dTerm.C_Term_TPi (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216) -> (Core_dTerm.C_Value_VPi (dtb__212, dtb__213, dtb__214, (((v_evalFuel (fuel - 1)) env) dtb__215), { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__216 }))
  | Core_dTerm.C_Term_TLam (dtb__217, dtb__218, dtb__219, dtb__220, dtb__221) -> (Core_dTerm.C_Value_VLam (dtb__217, dtb__218, { Core_dTerm.f_Closure_closureEnv = env; Core_dTerm.f_Closure_closureBody = dtb__221 }))
  | Core_dTerm.C_Term_TApp (dtb__222, dtb__223, dtb__224) -> (((v_applyValueFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__222)) (((v_evalFuel (fuel - 1)) env) dtb__223))
  | Core_dTerm.C_Term_TCon (dtb__225, dtb__226) -> (Core_dTerm.C_Value_VCon (dtb__225, (((v_evalArgTermsFuel (fuel - 1)) env) dtb__226)))
  | Core_dTerm.C_Term_TMk (dtb__227, dtb__228) -> (Core_dTerm.C_Value_VCon (dtb__227, (((v_evalArgTermsFuel (fuel - 1)) env) dtb__228)))
  | Core_dTerm.C_Term_TRecord (dtb__229, dtb__230) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__229, (((v_evalArgTermsFuel (fuel - 1)) env) dtb__230)))))
  | Core_dTerm.C_Term_TCase (dtb__231, dtb__232) -> (((v_evalCaseFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__231)) ((v_evalAlts env) dtb__232))
  | Core_dTerm.C_Term_TProj (dtb__233, dtb__234, dtb__235, dtb__236, dtb__237) -> ((((((v_evalProjFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__233)) dtb__234) dtb__235) dtb__236) dtb__237)
  | Core_dTerm.C_Term_TRecUpd (dtb__238, dtb__239, dtb__240, dtb__241, dtb__242) -> (((v_evalCaseFuel (fuel - 1)) (((v_evalFuel (fuel - 1)) env) dtb__238)) (B_dData_dList.C_List__x58__x58_ (((v_evalAlt env) { Core_dTerm.f_CaseAlt_caseAltName = dtb__239; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__240); Core_dTerm.f_CaseAlt_caseAltBody = dtb__242 }), B_dData_dList.C_List_Nil)))
  | Core_dTerm.C_Term_TInt (dtb__243) -> (Core_dTerm.C_Value_VInt (dtb__243))
  | Core_dTerm.C_Term_TStr (dtb__244) -> (Core_dTerm.C_Value_VStr (dtb__244))
  | Core_dTerm.C_Term_TFloat (dtb__245) -> (Core_dTerm.C_Value_VFloat ((v_floatOfRaw dtb__245)))
  | Core_dTerm.C_Term_TBool (dtb__246) -> (Core_dTerm.C_Value_VBool (dtb__246))
  | Core_dTerm.C_Term_TIf (dtb__247, dtb__248, dtb__249) -> (((v_evalIf (((v_evalFuel (fuel - 1)) env) dtb__247)) (((v_evalFuel (fuel - 1)) env) dtb__248)) (((v_evalFuel (fuel - 1)) env) dtb__249))
  | _ -> failwith "DT: impossible branch"
)))
# 80 "Vuna/Compiler/Core/Eval.vuna"
and v_evalArgTermsFuel = (fun (fuel : int) (env : Core_dTerm.t_Value B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (match dtb__250 with
  | { B_dData_dPair.f_Pair_first = dtb__252; B_dData_dPair.f_Pair_second = dtb__253 } -> (B_dData_dList.C_List__x58__x58_ ((((v_evalFuel v_evalFuelMax) env) dtb__252), (((v_evalArgTermsFuel (fuel - 1)) env) dtb__251)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 94 "Vuna/Compiler/Core/Eval.vuna"
and v_evalCaseFuel = (fun (fuel : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match scrut with
  | Core_dTerm.C_Value_VCon (dtb__254, dtb__255) -> ((((v_applyCaseAltFuel (fuel - 1)) dtb__254) dtb__255) alts)
  | _ -> (Core_dTerm.C_Value_VCase (scrut, alts))
)))
# 106 "Vuna/Compiler/Core/Eval.vuna"
and v_applyCaseAltFuel = (fun (fuel : int) (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (match alts with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase ((Core_dTerm.C_Value_VCon (c, args)), B_dData_dList.C_List_Nil))
  | B_dData_dList.C_List__x58__x58_ (dtb__256, dtb__257) -> (if ((dtb__256).Core_dTerm.f_VCaseAlt_vCaseAltName = c) then (match (dtb__256).Core_dTerm.f_VCaseAlt_vCaseAltClosure with
  | { Core_dTerm.f_Closure_closureEnv = dtb__258; Core_dTerm.f_Closure_closureBody = dtb__259 } -> (((v_evalFuel v_evalFuelMax) ((B_dData_dList.v_append (B_dData_dList.v_reverse args)) dtb__258)) dtb__259)
  | _ -> failwith "DT: impossible branch"
) else (if ((dtb__256).Core_dTerm.f_VCaseAlt_vCaseAltName = "") then (match (dtb__256).Core_dTerm.f_VCaseAlt_vCaseAltClosure with
  | { Core_dTerm.f_Closure_closureEnv = dtb__260; Core_dTerm.f_Closure_closureBody = dtb__261 } -> (((v_evalFuel v_evalFuelMax) (((v_catchAllEnv dtb__256) (Core_dTerm.C_Value_VCon (c, args))) dtb__260)) dtb__261)
  | _ -> failwith "DT: impossible branch"
) else ((((v_applyCaseAltFuel (fuel - 1)) c) args) dtb__257)))
  | _ -> failwith "DT: impossible branch"
)))
# 142 "Vuna/Compiler/Core/Eval.vuna"
and v_applyValueFuel = (fun (fuel : int) (f : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VType (Core_dTerm.v_levelZero)) else (let nd_uscrut3 = f in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__262) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VIf (dtb__263, dtb__264, dtb__265) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VBool (dtb__266) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VStr (dtb__267) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VInt (dtb__268) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VProj (dtb__269, dtb__270, dtb__271, dtb__272, dtb__273) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VCase (dtb__274, dtb__275) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VCon (dtb__276, dtb__277) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VApp (dtb__278, dtb__279) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VPi (dtb__280, dtb__281, dtb__282, dtb__283, dtb__284) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VType (dtb__285) -> (Core_dTerm.C_Value_VApp (f, a))
  | Core_dTerm.C_Value_VMeta (dtb__286, dtb__287) -> (Core_dTerm.C_Value_VMeta (dtb__286, ((B_dData_dList.v_append dtb__287) (B_dData_dList.C_List__x58__x58_ (a, B_dData_dList.C_List_Nil)))))
  | Core_dTerm.C_Value_VNeutral (dtb__288) -> (match dtb__288 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__289, dtb__290) -> (match dtb__290 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | B_dData_dList.C_List_Nil -> (if (dtb__289 = Base_dIntrinsics.v_primEraseName) then (((v_applyValueFuel (fuel - 1)) dtb__291) a) else (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__289, (B_dData_dList.C_List__x58__x58_ (dtb__291, B_dData_dList.C_List_Nil))))) a))))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__288) a)))
)
  | B_dData_dList.C_List_Nil -> (if (dtb__289 = Base_dIntrinsics.v_primEraseName) then a else (Core_dTerm.C_Value_VNeutral (((v_spineAppend (Core_dTerm.C_Neutral_NGlobal (dtb__289, B_dData_dList.C_List_Nil))) a))))
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__288) a)))
)
  | _ -> (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__288) a)))
)
  | Core_dTerm.C_Value_VLam (dtb__293, dtb__294, dtb__295) -> (match dtb__295 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__296; Core_dTerm.f_Closure_closureBody = dtb__297 } -> (((v_evalFuel (fuel - 1)) (B_dData_dList.C_List__x58__x58_ (a, dtb__296))) dtb__297)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 25 "Vuna/Compiler/Core/Eval.vuna"
let v_eval = (fun (env : Core_dTerm.t_Value B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.reduce") 1) in (((v_evalFuel v_evalFuelMax) env) t)))

# 77 "Vuna/Compiler/Core/Eval.vuna"
let v_evalArgTerms = (fun (env : Core_dTerm.t_Value B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_evalArgTermsFuel ((B_dData_dList.v_length args) + 1)) env) args))

# 91 "Vuna/Compiler/Core/Eval.vuna"
let v_evalCase = (fun (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((v_evalCaseFuel ((B_dData_dList.v_length alts) + 1)) scrut) alts))

# 103 "Vuna/Compiler/Core/Eval.vuna"
let v_applyCaseAlt = (fun (c : string) (args : Core_dTerm.t_Value B_dData_dList.t_List) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> ((((v_applyCaseAltFuel ((B_dData_dList.v_length alts) + 1)) c) args) alts))

# 139 "Vuna/Compiler/Core/Eval.vuna"
let v_applyValue = (fun (f : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) -> (((v_applyValueFuel 128) f) a))

# 167 "Vuna/Compiler/Core/Eval.vuna"
let v_applyClosure = (fun (mc0 : Core_dTerm.t_Closure) (mc1 : Core_dTerm.t_Value) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__298; Core_dTerm.f_Closure_closureBody = dtb__299 } -> ((v_eval (B_dData_dList.C_List__x58__x58_ (mc1, dtb__298))) dtb__299)
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Compiler/Core/Eval.vuna"
let rec v_applySpine = (fun (mc0 : Core_dTerm.t_Value) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__300, dtb__301) -> ((v_applySpine ((v_applyValue mc0) dtb__300)) dtb__301)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Core/Eval.vuna"
let v_obsReduce = (fun (g : string) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (g = Base_dIntrinsics.v_obsLevelIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsCounterIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsMarkIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanBeginIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanEndIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSampleStartIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSampleStopIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else (if (g = Base_dIntrinsics.v_obsSpanIntrinsicName) then (let nd_uscrut2 = sp in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (match dtb__303 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__305 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (B_dData_dMaybe.C_Maybe_Just (((v_applyValue dtb__306) (Core_dTerm.C_Value_VInt (0)))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)) else (if (g = Base_dIntrinsics.v_obsSpanLabIntrinsicName) then (let nd_uscrut2 = sp in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> (match dtb__309 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (match dtb__311 with
  | B_dData_dList.C_List__x58__x58_ (dtb__312, dtb__313) -> (match dtb__313 with
  | B_dData_dList.C_List__x58__x58_ (dtb__314, dtb__315) -> (B_dData_dMaybe.C_Maybe_Just (((v_applyValue dtb__314) (Core_dTerm.C_Value_VInt (0)))))
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0))))
)) else B_dData_dMaybe.C_Maybe_Nothing))))))))))

# 179 "Vuna/Compiler/Core/Eval.vuna"
let rec v_force = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then v else (match v with
  | Core_dTerm.C_Value_VMeta (dtb__316, dtb__317) -> (match ((Core_dTerm.v_solsLookup dtb__316) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> ((((v_force defs) sols) (fuel - 1)) ((v_applySpine dtb__318) dtb__317))
  | B_dData_dMaybe.C_Maybe_Nothing -> v
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VProj (dtb__319, dtb__320, dtb__321, dtb__322, dtb__323) -> (let b2 = ((((v_force defs) sols) (fuel - 1)) dtb__319) in (match b2 with
  | Core_dTerm.C_Value_VCon (dtb__324, dtb__325) -> (match ((v_argAt dtb__322) dtb__325) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> ((((v_force defs) sols) (fuel - 1)) dtb__326)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (b2, dtb__320, dtb__321, dtb__322, dtb__323))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core_dTerm.C_Value_VProj (b2, dtb__320, dtb__321, dtb__322, dtb__323))
))
  | Core_dTerm.C_Value_VCase (dtb__327, dtb__328) -> (let s2 = ((((v_force defs) sols) (fuel - 1)) dtb__327) in (match s2 with
  | Core_dTerm.C_Value_VCon (dtb__329, dtb__330) -> (match dtb__328 with
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Value_VCase (s2, B_dData_dList.C_List_Nil))
  | _ -> ((((v_force defs) sols) (fuel - 1)) (((v_applyCaseAlt dtb__329) dtb__330) dtb__328))
)
  | _ -> (Core_dTerm.C_Value_VCase (s2, dtb__328))
))
  | Core_dTerm.C_Value_VApp (dtb__331, dtb__332) -> (let f2 = ((((v_force defs) sols) (fuel - 1)) dtb__331) in (match f2 with
  | Core_dTerm.C_Value_VLam (dtb__333, dtb__334, dtb__335) -> ((((v_force defs) sols) (fuel - 1)) ((v_applyClosure dtb__335) dtb__332))
  | Core_dTerm.C_Value_VMeta (dtb__336, dtb__337) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VMeta (dtb__336, ((B_dData_dList.v_append dtb__337) (B_dData_dList.C_List__x58__x58_ (dtb__332, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VNeutral (dtb__338) -> ((((v_force defs) sols) (fuel - 1)) (Core_dTerm.C_Value_VNeutral (((v_spineAppend dtb__338) dtb__332))))
  | Core_dTerm.C_Value_VType (dtb__339) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VPi (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VApp (dtb__345, dtb__346) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VCon (dtb__347, dtb__348) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VCase (dtb__349, dtb__350) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VProj (dtb__351, dtb__352, dtb__353, dtb__354, dtb__355) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VInt (dtb__356) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VStr (dtb__357) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VBool (dtb__358) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VIf (dtb__359, dtb__360, dtb__361) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | Core_dTerm.C_Value_VFloat (dtb__362) -> (Core_dTerm.C_Value_VApp (f2, dtb__332))
  | _ -> failwith "DT: impossible branch"
))
  | Core_dTerm.C_Value_VNeutral (dtb__363) -> (match dtb__363 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__364, dtb__365) -> (match ((Core_dTerm.v_defLookup dtb__364) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__366) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.delta") 1) in ((((v_force defs) sols) (fuel - 1)) ((v_applySpine ((v_eval B_dData_dList.C_List_Nil) dtb__366)) dtb__365)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_primReduce defs) sols) (fuel - 1)) dtb__364) dtb__365) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> ((((v_force defs) sols) (fuel - 1)) dtb__367)
  | B_dData_dMaybe.C_Maybe_Nothing -> v
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> v
)
  | Core_dTerm.C_Value_VType (dtb__368) -> v
  | Core_dTerm.C_Value_VPi (dtb__369, dtb__370, dtb__371, dtb__372, dtb__373) -> v
  | Core_dTerm.C_Value_VLam (dtb__374, dtb__375, dtb__376) -> v
  | Core_dTerm.C_Value_VCon (dtb__377, dtb__378) -> v
  | Core_dTerm.C_Value_VInt (dtb__379) -> v
  | Core_dTerm.C_Value_VStr (dtb__380) -> v
  | Core_dTerm.C_Value_VBool (dtb__381) -> v
  | Core_dTerm.C_Value_VIf (dtb__382, dtb__383, dtb__384) -> v
  | Core_dTerm.C_Value_VFloat (dtb__385) -> v
  | _ -> failwith "DT: impossible branch"
)))
# 676 "Vuna/Compiler/Core/Eval.vuna"
and v_rowRemReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (e : Core_dTerm.t_Value) (r : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (v_isHostLabel e) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut5 = ((((v_force defs) sols) (fuel - 1)) r) in (match nd_uscrut5 with
  | Core_dTerm.C_Value_VCon (dtb__386, dtb__387) -> (match dtb__387 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (match dtb__389 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (if (dtb__386 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut14 = (((v_valueEqFuel (fuel - 1)) e) dtb__388) in (match nd_uscrut14 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (if dtb__392 then (B_dData_dMaybe.C_Maybe_Just (dtb__390)) else (match (((((v_rowRemReduce defs) sols) (fuel - 1)) e) dtb__390) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__393) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__386, (B_dData_dList.C_List__x58__x58_ (dtb__388, (B_dData_dList.C_List__x58__x58_ (dtb__393, B_dData_dList.C_List_Nil))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (if (dtb__386 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_effRowNilCtor, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> (if (dtb__386 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (Base_dIntrinsics.v_effRowNilCtor, B_dData_dList.C_List_Nil)))) else B_dData_dMaybe.C_Maybe_Nothing)
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))))
# 701 "Vuna/Compiler/Core/Eval.vuna"
and v_appendReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((v_force defs) sols) (fuel - 1)) a) with
  | Core_dTerm.C_Value_VCon (dtb__394, dtb__395) -> (if (dtb__394 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just (((((v_force defs) sols) (fuel - 1)) b))) else (if (dtb__394 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut7 = dtb__395 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> (match dtb__397 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (match ((((v_force defs) sols) (fuel - 1)) b) with
  | Core_dTerm.C_Value_VCon (dtb__400, dtb__401) -> (if (dtb__400 = Base_dIntrinsics.v_effRowNilCtor) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__394, (B_dData_dList.C_List__x58__x58_ (dtb__396, (B_dData_dList.C_List__x58__x58_ (dtb__398, B_dData_dList.C_List_Nil)))))))) else (match (((((v_appendReduce defs) sols) (fuel - 1)) dtb__398) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VCon (dtb__394, (B_dData_dList.C_List__x58__x58_ (dtb__396, (B_dData_dList.C_List__x58__x58_ (dtb__402, B_dData_dList.C_List_Nil))))))))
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
# 727 "Vuna/Compiler/Core/Eval.vuna"
and v_primReduce = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (g : string) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (g = Base_dIntrinsics.v_effRowRemName) then (let nd_uscrut5 = sp in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__403, dtb__404) -> (match dtb__404 with
  | B_dData_dList.C_List__x58__x58_ (dtb__405, dtb__406) -> (((((v_rowRemReduce defs) sols) (fuel - 1)) dtb__403) dtb__405)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (if (g = Base_dIntrinsics.v_effRowAppendName) then (let nd_uscrut5 = sp in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (match dtb__408 with
  | B_dData_dList.C_List__x58__x58_ (dtb__409, dtb__410) -> (((((v_appendReduce defs) sols) (fuel - 1)) dtb__407) dtb__409)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else (match (Base_dIntrinsics.v_findIntrinsic g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__411) -> (match (dtb__411).Base_dIntrinsics.f_Intrinsic_intrinsicOp with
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
  | B_dData_dList.C_List__x58__x58_ (dtb__412, dtb__413) -> (match dtb__412 with
  | Core_dTerm.C_Value_VInt (dtb__414) -> (match dtb__413 with
  | B_dData_dList.C_List_Nil -> (v_natValueMaybe dtb__414)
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
  | B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416) -> (match dtb__415 with
  | Core_dTerm.C_Value_VFloat (dtb__417) -> (match dtb__416 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VStr ((v_showFloatOf dtb__417)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dIntrinsics.C_IntrinsicOp_OpFloatFromInt -> ((v_intPrim1 sp) (fun (n : int) -> (Core_dTerm.C_Value_VFloat ((float_of_int n)))))
  | Base_dIntrinsics.C_IntrinsicOp_OpIntFromFloat -> (let nd_uscrut7 = sp in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__418, dtb__419) -> (match dtb__418 with
  | Core_dTerm.C_Value_VFloat (dtb__420) -> (match dtb__419 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt ((int_of_float dtb__420)))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__421, dtb__422) -> (match dtb__422 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__421))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__423) -> (B_dData_dMaybe.C_Maybe_Just (dtb__423))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (g = Base_dIntrinsics.v_logOnIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VBool (false)))) else (if (g = Base_dIntrinsics.v_logEmitIntrinsicName) then (B_dData_dMaybe.C_Maybe_Just ((Core_dTerm.C_Value_VInt (0)))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 660 "Vuna/Compiler/Core/Eval.vuna"
let v_forceLabelArgs = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (fuel : int) (v : Core_dTerm.t_Value) -> (let nd_uscrut4 = ((((v_force defs) sols) fuel) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VNeutral (dtb__424) -> (match dtb__424 with
  | Core_dTerm.C_Neutral_NVar (dtb__425, dtb__426, dtb__427) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__425, dtb__426, ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_force defs) sols) fuel) a))) dtb__427)))))
  | Core_dTerm.C_Neutral_NGlobal (dtb__428, dtb__429) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__428, ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> ((((v_force defs) sols) fuel) a))) dtb__429)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> nd_uscrut4
)))

# 950 "Vuna/Compiler/Core/Eval.vuna"
let rec v_normalizeFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then v else (if (evalFuel <= 0) then v else (match ((((v_force defs) sols) evalFuel) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__430) -> (((((v_normalizeNeutralFuel (fuel - 1)) defs) sols) evalFuel) dtb__430)
  | Core_dTerm.C_Value_VCon (dtb__431, dtb__432) -> (Core_dTerm.C_Value_VCon (dtb__431, ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__432)))
  | Core_dTerm.C_Value_VApp (dtb__433, dtb__434) -> (Core_dTerm.C_Value_VApp ((((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel) dtb__433), (((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel) dtb__434)))
  | Core_dTerm.C_Value_VIf (dtb__435, dtb__436, dtb__437) -> (((((((v_normalizeIfFuel (fuel - 1)) defs) sols) evalFuel) dtb__435) dtb__436) dtb__437)
  | Core_dTerm.C_Value_VCase (dtb__438, dtb__439) -> ((((((v_normalizeCaseFuel (fuel - 1)) defs) sols) evalFuel) dtb__438) dtb__439)
  | Core_dTerm.C_Value_VProj (dtb__440, dtb__441, dtb__442, dtb__443, dtb__444) -> (((((((((v_normalizeProjFuel (fuel - 1)) defs) sols) evalFuel) dtb__440) dtb__441) dtb__442) dtb__443) dtb__444)
  | Core_dTerm.C_Value_VType (dtb__445) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VPi (dtb__446, dtb__447, dtb__448, dtb__449, dtb__450) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VLam (dtb__451, dtb__452, dtb__453) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VMeta (dtb__454, dtb__455) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VInt (dtb__456) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VStr (dtb__457) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VBool (dtb__458) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | Core_dTerm.C_Value_VFloat (dtb__459) -> (let other = ((((v_force defs) sols) evalFuel) v) in other)
  | _ -> failwith "DT: impossible branch"
))))
# 977 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeCaseFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VCase (scrut, alts)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VCase (scrut, alts)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) scrut) with
  | Core_dTerm.C_Value_VCon (dtb__460, dtb__461) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) (((v_applyCaseAlt dtb__460) dtb__461) alts))
  | dtb__462 -> (Core_dTerm.C_Value_VCase (dtb__462, alts))
))))
# 989 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeProjFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (v : Core_dTerm.t_Value) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (i : int) (fi : int) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VProj (v, c, tele, i, fi)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) v) with
  | Core_dTerm.C_Value_VCon (dtb__463, dtb__464) -> (match ((v_argAt i) dtb__464) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) dtb__465)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VProj (v, c, tele, i, fi))
  | _ -> failwith "DT: impossible branch"
)
  | dtb__466 -> (Core_dTerm.C_Value_VProj (dtb__466, c, tele, i, fi))
))))
# 1003 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeNeutralFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (n : Core_dTerm.t_Neutral) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VNeutral (n)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VNeutral (n)) else (match n with
  | Core_dTerm.C_Neutral_NVar (dtb__467, dtb__468, dtb__469) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__467, dtb__468, ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__469)))))
  | Core_dTerm.C_Neutral_NGlobal (dtb__470, dtb__471) -> (let sp2 = ((B_dData_dList.v_map ((((v_normalizeFuel (fuel - 1)) defs) sols) evalFuel)) dtb__471) in (match ((Core_dTerm.v_defLookup dtb__470) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) ((v_applySpine ((v_eval B_dData_dList.C_List_Nil) dtb__472)) sp2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((((v_primReduce defs) sols) (evalFuel - 1)) dtb__470) sp2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__473) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) dtb__473)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__470, sp2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
# 1022 "Vuna/Compiler/Core/Eval.vuna"
and v_normalizeIfFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (evalFuel : int) (c : Core_dTerm.t_Value) (th : Core_dTerm.t_Value) (el : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Value_VIf (c, th, el)) else (if (evalFuel <= 0) then (Core_dTerm.C_Value_VIf (c, th, el)) else (match (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) c) with
  | Core_dTerm.C_Value_VBool (dtb__474) -> (((((v_normalizeFuel (fuel - 1)) defs) sols) (evalFuel - 1)) (if dtb__474 then th else el))
  | dtb__475 -> (Core_dTerm.C_Value_VIf (dtb__475, th, el))
))))

# 1041 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteFuelBound = 262144

# 1103 "Vuna/Compiler/Core/Eval.vuna"
let v_applyClosureBinder = (fun (mc0 : Core_dTerm.t_Closure) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | { Core_dTerm.f_Closure_closureEnv = dtb__476; Core_dTerm.f_Closure_closureBody = dtb__477 } -> ((v_eval ((B_dData_dList.v_append (B_dData_dList.v_reverse mc1)) dtb__476)) dtb__477)
  | _ -> failwith "DT: impossible branch"
))

# 1106 "Vuna/Compiler/Core/Eval.vuna"
let v_freshVar = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1097 "Vuna/Compiler/Core/Eval.vuna"
let[@tail_mod_cons] rec v_argValsAt = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__478, dtb__479) -> (match dtb__478 with
  | { B_dData_dPair.f_Pair_first = dtb__480; B_dData_dPair.f_Pair_second = dtb__481 } -> (B_dData_dList.C_List__x58__x58_ (((v_freshVar dtb__480) (mc1 + mc2)), (((v_argValsAt dtb__479) mc1) (mc2 + 1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1131 "Vuna/Compiler/Core/Eval.vuna"
let v_varIndexM = (fun (depth : int) (level : int) -> (if (level < depth) then (B_dData_dMaybe.C_Maybe_Just (((depth - level) - 1))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1134 "Vuna/Compiler/Core/Eval.vuna"
let rec v_applyTermSpine = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__482, dtb__483) -> ((v_applyTermSpine (Core_dTerm.C_Term_TApp (mc0, dtb__482, Core_dTerm.C_Rig_RigOmega))) dtb__483)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1047 "Vuna/Compiler/Core/Eval.vuna"
let rec v_quoteFuel = (fun (fuel : int) (depth : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) else (match v with
  | Core_dTerm.C_Value_VType (dtb__484) -> (Core_dTerm.C_Term_TType (dtb__484))
  | Core_dTerm.C_Value_VPi (dtb__485, dtb__486, dtb__487, dtb__488, dtb__489) -> (Core_dTerm.C_Term_TPi (dtb__485, dtb__486, dtb__487, (((v_quoteFuel (fuel - 1)) depth) dtb__488), (((v_quoteFuel (fuel - 1)) (depth + 1)) ((v_applyClosure dtb__489) ((v_freshVar dtb__485) depth)))))
  | Core_dTerm.C_Value_VLam (dtb__490, dtb__491, dtb__492) -> (Core_dTerm.C_Term_TLam (dtb__490, dtb__491, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_quoteFuel (fuel - 1)) (depth + 1)) ((v_applyClosure dtb__492) ((v_freshVar dtb__490) depth)))))
  | Core_dTerm.C_Value_VNeutral (dtb__493) -> (((v_quoteNeutralFuel (fuel - 1)) depth) dtb__493)
  | Core_dTerm.C_Value_VMeta (dtb__494, dtb__495) -> ((v_applyTermSpine (Core_dTerm.C_Term_TMeta (dtb__494))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> (((v_quoteFuel (fuel - 1)) depth) a))) dtb__495))
  | Core_dTerm.C_Value_VCon (dtb__496, dtb__497) -> (Core_dTerm.C_Term_TCon (dtb__496, (((v_quoteArgValuesFuel (fuel - 1)) depth) dtb__497)))
  | Core_dTerm.C_Value_VApp (dtb__498, dtb__499) -> (Core_dTerm.C_Term_TApp ((((v_quoteFuel (fuel - 1)) depth) dtb__498), (((v_quoteFuel (fuel - 1)) depth) dtb__499), Core_dTerm.C_Rig_RigOmega))
  | Core_dTerm.C_Value_VCase (dtb__500, dtb__501) -> (Core_dTerm.C_Term_TCase ((((v_quoteFuel (fuel - 1)) depth) dtb__500), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_VCaseAlt) -> (((v_quoteCaseAltFuel (fuel - 1)) depth) alt))) dtb__501)))
  | Core_dTerm.C_Value_VProj (dtb__502, dtb__503, dtb__504, dtb__505, dtb__506) -> (Core_dTerm.C_Term_TProj ((((v_quoteFuel (fuel - 1)) depth) dtb__502), dtb__503, dtb__504, dtb__505, dtb__506))
  | Core_dTerm.C_Value_VInt (dtb__507) -> (Core_dTerm.C_Term_TInt (dtb__507))
  | Core_dTerm.C_Value_VStr (dtb__508) -> (Core_dTerm.C_Term_TStr (dtb__508))
  | Core_dTerm.C_Value_VFloat (dtb__509) -> (Core_dTerm.C_Term_TFloat ((v_showFloatOf dtb__509)))
  | Core_dTerm.C_Value_VBool (dtb__510) -> (Core_dTerm.C_Term_TBool (dtb__510))
  | Core_dTerm.C_Value_VIf (dtb__511, dtb__512, dtb__513) -> (Core_dTerm.C_Term_TIf ((((v_quoteFuel (fuel - 1)) depth) dtb__511), (((v_quoteFuel (fuel - 1)) depth) dtb__512), (((v_quoteFuel (fuel - 1)) depth) dtb__513)))
  | _ -> failwith "DT: impossible branch"
)))
# 1072 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteCaseAltFuel = (fun (fuel : int) (depth : int) (alt0 : Core_dTerm.t_VCaseAlt) -> (if (fuel <= 0) then { Core_dTerm.f_CaseAlt_caseAltName = ""; Core_dTerm.f_CaseAlt_caseAltBinders = B_dData_dList.C_List_Nil; Core_dTerm.f_CaseAlt_caseAltBody = (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) } else (match alt0 with
  | { Core_dTerm.f_VCaseAlt_vCaseAltName = dtb__514; Core_dTerm.f_VCaseAlt_vCaseAltBinders = dtb__515; Core_dTerm.f_VCaseAlt_vCaseAltClosure = dtb__516 } -> (let n = (B_dData_dList.v_length dtb__515) in (let argVals = (((v_argValsAt dtb__515) depth) 0) in (let body = (((v_quoteFuel (fuel - 1)) (depth + n)) ((v_applyClosureBinder dtb__516) argVals)) in { Core_dTerm.f_CaseAlt_caseAltName = dtb__514; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__515); Core_dTerm.f_CaseAlt_caseAltBody = body })))
  | _ -> failwith "DT: impossible branch"
)))
# 1088 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteArgValuesFuel = (fun (fuel : int) (depth : int) (vs : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dList.C_List_Nil else (match vs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__517, dtb__518) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (((v_quoteFuel (fuel - 1)) depth) dtb__517); B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_RigOmega }, (((v_quoteArgValuesFuel (fuel - 1)) depth) dtb__518)))
  | _ -> failwith "DT: impossible branch"
)))
# 1112 "Vuna/Compiler/Core/Eval.vuna"
and v_quoteNeutralFuel = (fun (fuel : int) (depth : int) (n : Core_dTerm.t_Neutral) -> (if (fuel <= 0) then (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)) else (match n with
  | Core_dTerm.C_Neutral_NVar (dtb__519, dtb__520, dtb__521) -> (let idx = (match ((v_varIndexM depth) dtb__520) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__522) -> dtb__522
  | B_dData_dMaybe.C_Maybe_Nothing -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
) in ((v_applyTermSpine (Core_dTerm.C_Term_TVar (dtb__519, idx, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> (((v_quoteFuel (fuel - 1)) depth) a))) dtb__521)))
  | Core_dTerm.C_Neutral_NGlobal (dtb__523, dtb__524) -> ((v_applyTermSpine (Core_dTerm.C_Term_TGlobal (dtb__523))) ((B_dData_dList.v_map (fun (a : Core_dTerm.t_Value) -> (((v_quoteFuel (fuel - 1)) depth) a))) dtb__524))
  | _ -> failwith "DT: impossible branch"
)))

# 1044 "Vuna/Compiler/Core/Eval.vuna"
let v_quote = (fun (depth : int) (v : Core_dTerm.t_Value) -> (((v_quoteFuel v_quoteFuelBound) depth) v))

# 1069 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteCaseAlt = (fun (depth : int) (alt : Core_dTerm.t_VCaseAlt) -> (((v_quoteCaseAltFuel v_quoteFuelBound) depth) alt))

# 1085 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteArgValues = (fun (depth : int) (vs : Core_dTerm.t_Value B_dData_dList.t_List) -> (((v_quoteArgValuesFuel v_quoteFuelBound) depth) vs))

# 1109 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteNeutral = (fun (depth : int) (n : Core_dTerm.t_Neutral) -> (((v_quoteNeutralFuel v_quoteFuelBound) depth) n))

# 1147 "Vuna/Compiler/Core/Eval.vuna"
let v_quoteSolvedAt = (fun (depth : int) (v : Core_dTerm.t_Value) -> (let q = ((v_quote depth) v) in (if (Core_dTerm.v_hasNegativeVar q) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q)))))

# 1157 "Vuna/Compiler/Core/Eval.vuna"
let v_closedSolved = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (_u : int) (m : int) -> (match ((Core_dTerm.v_metaLookupList m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__525) -> (let q = ((v_quote 0) dtb__525) in (if (if (Core_dTerm.v_hasNegativeVar q) then true else ((Core_dTerm.v_hasFreeTermVar 0) q)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (q))))
  | _ -> failwith "DT: impossible branch"
))

# 1154 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetas = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas (v_closedSolved sols)) 0) t))

# 1174 "Vuna/Compiler/Core/Eval.vuna"
let v_atSolved = (fun (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (depth : int) (m : int) -> (match ((Core_dTerm.v_metaLookupList m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> ((v_quoteSolvedAt depth) dtb__526)
  | _ -> failwith "DT: impossible branch"
))

# 1167 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAt = (fun (mc0 : int) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : Core_dTerm.t_Term) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> (((Core_dTerm.v_substMetas (v_atSolved mc1)) mc0) mc2)
))

# 1171 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtGo = (fun (depth : int) (sols : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas (v_atSolved sols)) depth) t))

# 1180 "Vuna/Compiler/Core/Eval.vuna"
let v_isNilList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 1186 "Vuna/Compiler/Core/Eval.vuna"
let v_showValueAt = (fun (depth : int) (v : Core_dTerm.t_Value) -> (match v with
  | Core_dTerm.C_Value_VType (dtb__527) -> (if ((Core_dTerm.v_levelToInt dtb__527) = 0) then "Type" else ("Type " ^ (string_of_int (Core_dTerm.v_levelToInt dtb__527))))
  | Core_dTerm.C_Value_VNeutral (dtb__528) -> (match dtb__528 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__529, dtb__530) -> (if (v_isNilList dtb__530) then dtb__529 else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | Core_dTerm.C_Neutral_NVar (dtb__531, dtb__532, dtb__533) -> (if (v_isNilList dtb__533) then dtb__531 else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VMeta (dtb__534, dtb__535) -> (if (v_isNilList dtb__535) then ("?" ^ (string_of_int dtb__534)) else (Core_dTerm.v_showTerm ((v_quote depth) v)))
  | Core_dTerm.C_Value_VCon (dtb__536, dtb__537) -> (match ((v_natCtorInt dtb__536) dtb__537) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__538) -> (string_of_int dtb__538)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__539, dtb__540, dtb__541, dtb__542, dtb__543) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VLam (dtb__544, dtb__545, dtb__546) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VApp (dtb__547, dtb__548) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VCase (dtb__549, dtb__550) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VProj (dtb__551, dtb__552, dtb__553, dtb__554, dtb__555) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VInt (dtb__556) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VStr (dtb__557) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VBool (dtb__558) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VIf (dtb__559, dtb__560, dtb__561) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | Core_dTerm.C_Value_VFloat (dtb__562) -> (Core_dTerm.v_showTerm ((v_quote depth) v))
  | _ -> failwith "DT: impossible branch"
))

# 1213 "Vuna/Compiler/Core/Eval.vuna"
let v_showValue = (fun (v : Core_dTerm.t_Value) -> ((v_showValueAt 0) v))

# 1219 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeFuelBound = 262144

# 1222 "Vuna/Compiler/Core/Eval.vuna"
let v_normalize = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) -> (((((v_normalizeFuel a3) a1) a2) a3) a4))

# 1225 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeCase = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> ((((((v_normalizeCaseFuel a3) a1) a2) a3) a4) a5))

# 1228 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeNeutral = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Neutral) -> (((((v_normalizeNeutralFuel a3) a1) a2) a3) a4))

# 1231 "Vuna/Compiler/Core/Eval.vuna"
let v_normalizeIf = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) (a6 : Core_dTerm.t_Value) -> (((((((v_normalizeIfFuel a3) a1) a2) a3) a4) a5) a6))

# 1246 "Vuna/Compiler/Core/Eval.vuna"
let v_tblSolved = (fun (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (m : int) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) m) sols) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__563) -> ((v_quoteSolvedAt depth) dtb__563)
  | _ -> failwith "DT: impossible branch"
))

# 1239 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTbl = (fun (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> (((Core_dTerm.v_substMetas (v_tblSolved sols)) depth) t))

# 1243 "Vuna/Compiler/Core/Eval.vuna"
let v_substSolvedMetasAtTblFuel = (fun (fuel : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) (depth : int) (t : Core_dTerm.t_Term) -> ((((Core_dTerm.v_substMetasFuel fuel) (v_tblSolved sols)) depth) t))
