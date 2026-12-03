open Vuna_runtime
type t_Cur = { f_Cur_curS : string; f_Cur_curI : int }

# 47 "Vuna/Compiler/Base/Bytes.vuna"
let v_curOf = (fun (s : string) -> { f_Cur_curS = s; f_Cur_curI = 0 })

# 51 "Vuna/Compiler/Base/Bytes.vuna"
let v_curAtEnd = (fun (c : t_Cur) -> ((c).f_Cur_curI >= (String.length (c).f_Cur_curS)))

# 55 "Vuna/Compiler/Base/Bytes.vuna"
let v_curChar = (fun (c : t_Cur) -> (if ((c).f_Cur_curI < (String.length (c).f_Cur_curS)) then (B_dData_dMaybe.C_Maybe_Just ((let b = (c).f_Cur_curS in let k = (c).f_Cur_curI in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)))) else B_dData_dMaybe.C_Maybe_Nothing))

# 59 "Vuna/Compiler/Base/Bytes.vuna"
let v_curSkip = (fun (c : t_Cur) -> { f_Cur_curS = (c).f_Cur_curS; f_Cur_curI = ((c).f_Cur_curI + 1) })

# 63 "Vuna/Compiler/Base/Bytes.vuna"
let v_curSlice = (fun (c : t_Cur) (start : int) (len : int) -> (((dtp_substring start) len) (c).f_Cur_curS))

# 67 "Vuna/Compiler/Base/Bytes.vuna"
let rec v_lenOf = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (1 + (v_lenOf dtb__1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Base/Bytes.vuna"
let v_encConcat = (fun (parts : string B_dData_dList.t_List) -> (B_dData_dList.dtp_concatMany parts))

# 76 "Vuna/Compiler/Base/Bytes.vuna"
let v_encTop = (fun f x -> (v_encConcat ((f x) B_dData_dList.C_List_Nil)))

# 80 "Vuna/Compiler/Base/Bytes.vuna"
let v_encTag = (fun (n : int) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("#", (B_dData_dList.C_List__x58__x58_ ((string_of_int n), (B_dData_dList.C_List__x58__x58_ (";", acc)))))))

# 84 "Vuna/Compiler/Base/Bytes.vuna"
let v_encInt = (fun (n : int) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("i", (B_dData_dList.C_List__x58__x58_ ((string_of_int n), (B_dData_dList.C_List__x58__x58_ (";", acc)))))))

# 88 "Vuna/Compiler/Base/Bytes.vuna"
let v_encStr = (fun (s : string) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("s", (B_dData_dList.C_List__x58__x58_ ((string_of_int (String.length s)), (B_dData_dList.C_List__x58__x58_ (":", (B_dData_dList.C_List__x58__x58_ (s, acc)))))))))

# 92 "Vuna/Compiler/Base/Bytes.vuna"
let v_encBool = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) -> (if mc0 then (B_dData_dList.C_List__x58__x58_ ("b1", mc1)) else (B_dData_dList.C_List__x58__x58_ ("b0", mc1))))

# 101 "Vuna/Compiler/Base/Bytes.vuna"
let rec v_encListGo = (fun mc0 mc1 (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> ((mc0 dtb__2) (((v_encListGo mc0) dtb__3) mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Base/Bytes.vuna"
let v_encList = (fun f xs (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", (((v_encListGo f) xs) acc))))))))

# 106 "Vuna/Compiler/Base/Bytes.vuna"
let v_encMaybe = (fun mc0 mc1 (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (B_dData_dList.C_List__x58__x58_ ("1", ((mc0 dtb__4) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", mc2))
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Base/Bytes.vuna"
let v_encPair = (fun mc0 mc1 mc2 (mc3 : string B_dData_dList.t_List) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__5; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__6 } -> ((mc0 dtb__5) ((mc1 dtb__6) mc3))
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Base/Bytes.vuna"
let v_thenPair = (fun mc0 mc1 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (match dtb__7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> ((mc1 dtb__8) dtb__9)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Base/Bytes.vuna"
let v_isDigit = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 125 "Vuna/Compiler/Base/Bytes.vuna"
let rec v_decNumStop = (fun (fuel : int) (stop : int) (acc : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_curChar c) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (if (dtb__10 = stop) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = (v_curSkip c) })) else (if (v_isDigit dtb__10) then ((((v_decNumStop (fuel - 1)) stop) ((acc * 10) + (dtb__10 - 48))) (v_curSkip c)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 135 "Vuna/Compiler/Base/Bytes.vuna"
let v_decTag = (fun (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = (v_curChar c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (if (dtb__11 = 35) then ((((v_decNumStop (fuel - 1)) 59) 0) (v_curSkip c)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 145 "Vuna/Compiler/Base/Bytes.vuna"
let v_decInt = (fun (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = (v_curChar c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__12) -> (if (dtb__12 = 105) then (let nd_uscrut5 = (v_curChar (v_curSkip c)) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (if (dtb__13 = 45) then ((v_thenPair ((((v_decNumStop (fuel - 1)) 59) 0) (v_curSkip (v_curSkip c)))) (fun (n : int) (b : t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (0 - n); B_dData_dTuple.f_Tuple2_t2_u1 = b })))) else ((v_thenPair ((((v_decNumStop (fuel - 1)) 59) 0) (v_curSkip c))) (fun (n : int) (b : t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = b })))))
  | _ -> ((v_thenPair ((((v_decNumStop (fuel - 1)) 59) 0) (v_curSkip c))) (fun (n : int) (b : t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = b }))))
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 158 "Vuna/Compiler/Base/Bytes.vuna"
let v_decBool = (fun (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = (v_curChar c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (if (dtb__14 = 98) then (let nd_uscrut5 = (v_curChar (v_curSkip c)) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (if (dtb__15 = 49) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = (v_curSkip (v_curSkip c)) })) else (if (dtb__15 = 48) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (v_curSkip (v_curSkip c)) })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 172 "Vuna/Compiler/Base/Bytes.vuna"
let v_decStr = (fun (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = (v_curChar c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> (if (dtb__16 = 115) then ((v_thenPair ((((v_decNumStop (fuel - 1)) 58) 0) (v_curSkip c))) (fun (n : int) (b : t_Cur) -> (if (if (n < 0) then true else (((b).f_Cur_curI + n) > (String.length (b).f_Cur_curS))) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_curSlice b) (b).f_Cur_curI) n); B_dData_dTuple.f_Tuple2_t2_u1 = { f_Cur_curS = (b).f_Cur_curS; f_Cur_curI = ((b).f_Cur_curI + n) } }))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 192 "Vuna/Compiler/Base/Bytes.vuna"
let rec v_decItems = (fun fp (n : int) (fuel : int) (c : t_Cur) acc -> (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = c })) else (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((v_thenPair ((fp fuel) c)) (fun x (b : t_Cur) -> (((((v_decItems fp) (n - 1)) (fuel - 1)) b) (B_dData_dList.C_List__x58__x58_ (x, acc))))))))

# 182 "Vuna/Compiler/Base/Bytes.vuna"
let v_decList = (fun fp (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = (v_curChar c) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__17) -> (if (dtb__17 = 91) then ((v_thenPair ((((v_decNumStop (fuel - 1)) 58) 0) (v_curSkip c))) (fun (n : int) (b : t_Cur) -> (((((v_decItems fp) n) (fuel - 1)) b) B_dData_dList.C_List_Nil))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 202 "Vuna/Compiler/Base/Bytes.vuna"
let v_decMaybe = (fun fp (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = (v_curChar c) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (if (dtb__18 = 48) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = (v_curSkip c) })) else (if (dtb__18 = 49) then ((v_thenPair ((fp (fuel - 1)) (v_curSkip c))) (fun x (b : t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just (x)); B_dData_dTuple.f_Tuple2_t2_u1 = b })))) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 213 "Vuna/Compiler/Base/Bytes.vuna"
let v_decPair = (fun fa fb (fuel : int) (c : t_Cur) -> ((v_thenPair ((fa (fuel - 1)) c)) (fun x (b1 : t_Cur) -> ((v_thenPair ((fb (fuel - 1)) b1)) (fun y (b2 : t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = x; B_dData_dTuple.f_Tuple2_t2_u1 = y }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 220 "Vuna/Compiler/Base/Bytes.vuna"
let v_decListHead = (fun (fuel : int) (c : t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = (v_curChar c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (if (dtb__19 = 91) then ((v_thenPair ((((v_decNumStop (fuel - 1)) 58) 0) (v_curSkip c))) (fun (n : int) (b : t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = n; B_dData_dTuple.f_Tuple2_t2_u1 = b })))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 42 "Vuna/Compiler/Base/Bytes.vuna"
let v_curS = (fun (p : t_Cur) -> (match p with
  | { f_Cur_curS = dtb__20; f_Cur_curI = dtb__21 } -> dtb__20
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Base/Bytes.vuna"
let v_curI = (fun (p : t_Cur) -> (match p with
  | { f_Cur_curS = dtb__22; f_Cur_curI = dtb__23 } -> dtb__23
  | _ -> failwith "DT: impossible branch"
))
