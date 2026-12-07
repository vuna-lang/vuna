open Vuna_runtime
# 25 "Base/Data/Float.vuna"
let v_abs = abs_float

# 29 "Base/Data/Float.vuna"
let v_sqrt = sqrt

# 33 "Base/Data/Float.vuna"
let v_intToFloat = float_of_int

# 38 "Base/Data/Float.vuna"
let v_floatToIntTrunc = int_of_float

# 42 "Base/Data/Float.vuna"
let v_floatToIntSat = (fun (x : float) -> (if (x <> x) then 0 else (if (x >= 4611686018427387903.0) then 4611686018427387903 else (if (x < (0.0 -. 4611686018427387903.0)) then ((0 - 4611686018427387903) - 1) else (v_floatToIntTrunc x)))))

# 51 "Base/Data/Float.vuna"
let v_floatToIntMaybe = (fun (x : float) -> (if (x <> x) then B_dData_dMaybe.C_Maybe_Nothing else (if (x >= 4611686018427387903.0) then B_dData_dMaybe.C_Maybe_Nothing else (if (x < (0.0 -. 4611686018427387903.0)) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((v_floatToIntTrunc x)))))))

# 60 "Base/Data/Float.vuna"
let v_floatToNat = (fun (x : float) -> (bi_natFromInt (v_floatToIntSat x)))

# 64 "Base/Data/Float.vuna"
let v_floatToNatMaybe = (fun (x : float) -> (if (x < 0.0) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_floatToIntMaybe x) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (B_dData_dMaybe.C_Maybe_Just ((bi_natFromInt dtb__0)))
  | _ -> failwith "DT: impossible branch"
)))

# 74 "Base/Data/Float.vuna"
let v_isNaN = (fun (x : float) -> (x <> x))

# 78 "Base/Data/Float.vuna"
let v_isInfinite = (fun (x : float) -> ((v_abs x) = (1.0 /. 0.0)))

# 82 "Base/Data/Float.vuna"
let v_isFinite = (fun (x : float) -> (if (Vuna_dCore.v_not (v_isNaN x)) then (Vuna_dCore.v_not (v_isInfinite x)) else false))

# 89 "Base/Data/Float.vuna"
let v__uintegralLimit = 4503599627370496.0

# 93 "Base/Data/Float.vuna"
let v__unegZero = ((0.0 -. 1.0) *. 0.0)

# 97 "Base/Data/Float.vuna"
let v__ukeepZeroSign = (fun (x : float) (y : float) -> (if (if (y = 0.0) then ((1.0 /. x) < 0.0) else false) then v__unegZero else y))

# 101 "Base/Data/Float.vuna"
let v_trunc = (fun (x : float) -> (if (x <> x) then x else (if ((v_abs x) >= v__uintegralLimit) then x else ((v__ukeepZeroSign x) (v_intToFloat (v_floatToIntTrunc x))))))

# 108 "Base/Data/Float.vuna"
let v_floor = (fun (x : float) -> (if (x <> x) then x else (if ((v_abs x) >= v__uintegralLimit) then x else (let t = (v_trunc x) in ((v__ukeepZeroSign x) (if (t > x) then (t -. 1.0) else t))))))

# 120 "Base/Data/Float.vuna"
let v_ceil = (fun (x : float) -> (if (x <> x) then x else (if ((v_abs x) >= v__uintegralLimit) then x else (let t = (v_trunc x) in ((v__ukeepZeroSign x) (if (t < x) then (t +. 1.0) else t))))))

# 132 "Base/Data/Float.vuna"
let v_round = (fun (x : float) -> (if (x <> x) then x else (if ((v_abs x) >= v__uintegralLimit) then x else (let t = (v_trunc x) in (let d = (x -. t) in ((v__ukeepZeroSign x) (if (d >= 0.5) then (t +. 1.0) else (if (d <= (0.0 -. 0.5)) then (t -. 1.0) else t))))))))

# 145 "Base/Data/Float.vuna"
let v_floorToInt = (fun (x : float) -> (v_floatToIntMaybe (v_floor x)))

# 149 "Base/Data/Float.vuna"
let v_ceilToInt = (fun (x : float) -> (v_floatToIntMaybe (v_ceil x)))

# 153 "Base/Data/Float.vuna"
let v_roundToInt = (fun (x : float) -> (v_floatToIntMaybe (v_round x)))

# 161 "Base/Data/Float.vuna"
let v_normStep = (fun (p : (int, float) B_dData_dTuple.t_Tuple2) (_u : int) -> (let e = (B_dData_dTuple_dOps.v_firstOf p) in (let m = (B_dData_dTuple_dOps.v_secondOf p) in (if (m >= 10.0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (e + 1); B_dData_dTuple.f_Tuple2_t2_u1 = (m /. 10.0) } else (if (m < 1.0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (e - 1); B_dData_dTuple.f_Tuple2_t2_u1 = (m *. 10.0) } else p)))))

# 169 "Base/Data/Float.vuna"
let v_digStep = (fun (p : (float, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) (_u : int) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let ds = (B_dData_dTuple_dOps.v_secondOf p) in (let d = (v_floatToIntTrunc m) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((m -. (v_intToFloat d)) *. 10.0); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append ds) (Vuna_dCore.C_List__x58__x58_ (d, Vuna_dCore.C_List_Nil))) }))))

# 178 "Base/Data/Float.vuna"
let rec v_carryRev = (fun (mc0 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__1, dtb__2) -> (if (dtb__1 = 9) then (match (v_carryRev dtb__2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ (0, dtb__3))))
  | _ -> failwith "DT: impossible branch"
) else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ ((dtb__1 + 1), dtb__2)))))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 189 "Base/Data/Float.vuna"
let rec v_trimZerosRev = (fun (mc0 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__4, dtb__5) -> (if (dtb__4 = 0) then (v_trimZerosRev dtb__5) else (Vuna_dCore.C_List__x58__x58_ (dtb__4, dtb__5)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 194 "Base/Data/Float.vuna"
let v_trimZeros = (fun (ds : int Vuna_dCore.t_List) -> (match (B_dData_dList.v_reverse (v_trimZerosRev (B_dData_dList.v_reverse ds))) with
  | Vuna_dCore.C_List_Nil -> (Vuna_dCore.C_List__x58__x58_ (0, Vuna_dCore.C_List_Nil))
  | dtb__6 -> dtb__6
))

# 201 "Base/Data/Float.vuna"
let rec v_dsLen = (fun (mc0 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__7, dtb__8) -> (1 + (v_dsLen dtb__8))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 206 "Base/Data/Float.vuna"
let v_digitsText = (fun (ds : int Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl (fun (acc : string) (d : int) -> (acc ^ (string_of_int d)))) "") ds))

# 210 "Base/Data/Float.vuna"
let v_zerosText = (fun (n : int) -> (v_digitsText ((B_dData_dList.v_map (fun (_u : int) -> 0)) ((B_dData_dList.v_range 0) n))))

# 214 "Base/Data/Float.vuna"
let v_expSuffix = (fun (e : int) -> (let n = (if (e < 0) then (0 - e) else e) in (let sign = (if (e < 0) then "-" else "+") in (sign ^ (if (n < 10) then ("0" ^ (string_of_int n)) else (string_of_int n))))))

# 222 "Base/Data/Float.vuna"
let v_expForm = (fun (mc0 : int) (mc1 : int Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> "0e+00"
  | Vuna_dCore.C_List__x58__x58_ (dtb__9, dtb__10) -> (match dtb__10 with
  | Vuna_dCore.C_List_Nil -> (String.concat "" [(string_of_int dtb__9); "e"; (v_expSuffix mc0)])
  | _ -> (String.concat "" [(string_of_int dtb__9); "."; (v_digitsText dtb__10); "e"; (v_expSuffix mc0)])
)
  | _ -> failwith "DT: impossible branch"
))

# 230 "Base/Data/Float.vuna"
let v_fixedForm = (fun (e : int) (ds : int Vuna_dCore.t_List) -> (if (e >= 0) then (let intLen = (e + 1) in (let len = (v_dsLen ds) in (if (len <= intLen) then (String.concat "" [(v_digitsText ds); (v_zerosText (intLen - len)); "."]) else (String.concat "" [(v_digitsText ((B_dData_dList.v_take intLen) ds)); "."; (v_digitsText ((B_dData_dList.v_drop intLen) ds))])))) else (String.concat "" ["0."; (v_zerosText ((0 - e) - 1)); (v_digitsText ds)])))

# 241 "Base/Data/Float.vuna"
let v_floatRender = (fun (x : float) -> (if (x <> x) then "nan" else (let inf = (1.0 /. 0.0) in (if (x = inf) then "inf" else (if (x = (0.0 -. inf)) then "-inf" else (if (x = 0.0) then (if ((1.0 /. x) < 0.0) then "-0." else "0.") else (let neg = (x < 0.0) in (let a = (if neg then (0.0 -. x) else x) in (let p = (((B_dData_dList.v_foldl (fun (q : (int, float) B_dData_dTuple.t_Tuple2) (i : int) -> ((v_normStep q) i))) { B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = a }) ((B_dData_dList.v_range 0) 700)) in (let e0 = (B_dData_dTuple_dOps.v_firstOf p) in (let m0 = (B_dData_dTuple_dOps.v_secondOf p) in (let dp = (((B_dData_dList.v_foldl (fun (q : (float, int Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) (i : int) -> ((v_digStep q) i))) { B_dData_dTuple.f_Tuple2_t2_u0 = m0; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }) ((B_dData_dList.v_range 0) 12)) in (let d13 = (v_floatToIntTrunc (B_dData_dTuple_dOps.v_firstOf dp)) in (let raw = (B_dData_dTuple_dOps.v_secondOf dp) in (let ed = (if (d13 >= 5) then (match (v_carryRev (B_dData_dList.v_reverse raw)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e0; B_dData_dTuple.f_Tuple2_t2_u1 = (v_trimZeros (B_dData_dList.v_reverse dtb__11)) }
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (e0 + 1); B_dData_dTuple.f_Tuple2_t2_u1 = (v_trimZeros (Vuna_dCore.C_List__x58__x58_ (1, ((B_dData_dList.v_map (fun (_u : int) -> 0)) ((B_dData_dList.v_range 0) 11))))) }
  | _ -> failwith "DT: impossible branch"
) else { B_dData_dTuple.f_Tuple2_t2_u0 = e0; B_dData_dTuple.f_Tuple2_t2_u1 = (v_trimZeros raw) }) in (let e = (B_dData_dTuple_dOps.v_firstOf ed) in (let ds = (B_dData_dTuple_dOps.v_secondOf ed) in (let body = (if (if (e < (0 - 4)) then true else (e >= 12)) then ((v_expForm e) ds) else ((v_fixedForm e) ds)) in (if neg then ("-" ^ body) else body)))))))))))))))))))

# 20 "Base/Data/Float.vuna"
let v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Core_x36_46_x36_Float = (Vuna_dCore.C_Show_Show ((fun x -> (v_floatRender x))))
