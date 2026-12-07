open Vuna_runtime
# 269 "Base/Data/String.vuna"
let v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String = (Vuna_dCore.C_Eq_Eq ((fun x y -> (x = y)), (fun x y -> (x <> y))))

# 273 "Base/Data/String.vuna"
let v_Ord_ue1b91898e9633cdf_uVuna_x36_46_x36_Core_x36_46_x36_String = (Vuna_dCore.C_Ord_Ord ((fun x y -> (x < y)), (fun x y -> (x <= y)), (fun x y -> (x > y)), (fun x y -> (x >= y))))

# 280 "Base/Data/String.vuna"
let v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String = (B_dClass_dHashable.C_Hashable_Hashable ((fun s -> (B_dClass_dHashable.v_hashStr s))))

# 283 "Base/Data/String.vuna"
let v_Semigroup_u21c0490139bd4559_uVuna_x36_46_x36_Core_x36_46_x36_String = (B_dClass_dMonoid.C_Semigroup_Semigroup ((fun x y -> (x ^ y))))

# 286 "Base/Data/String.vuna"
let v_Monoid_ud4aafb6b5f0fb215_uVuna_x36_46_x36_Core_x36_46_x36_String = (B_dClass_dMonoid.C_Monoid_Monoid (""))

# 23 "Base/Data/String.vuna"
let v_byteLength = (fun (s : string) -> (bi_natFromInt (String.length s)))

# 39 "Base/Data/String.vuna"
let rec v_splitChars = (fun (s : string) (i : int) (n : int) (fuel : int) (acc : string Vuna_dCore.t_List) -> (if (fuel <= 0) then (B_dData_dList.v_reverse acc) else (if (i >= n) then (B_dData_dList.v_reverse acc) else (((((v_splitChars s) (i + 1)) n) (fuel - 1)) (Vuna_dCore.C_List__x58__x58_ ((((dtp_substring i) 1) s), acc))))))

# 67 "Base/Data/String.vuna"
let[@tail_mod_cons] rec v__uinterleave = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__1 with
  | Vuna_dCore.C_List_Nil -> (Vuna_dCore.C_List__x58__x58_ (dtb__0, Vuna_dCore.C_List_Nil))
  | _ -> (Vuna_dCore.C_List__x58__x58_ (dtb__0, (Vuna_dCore.C_List__x58__x58_ (mc0, ((v__uinterleave mc0) dtb__1)))))
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 63 "Base/Data/String.vuna"
let v_join = (fun (sep : string) (xs : string Vuna_dCore.t_List) -> (Vuna_dCore.dtp_concatMany ((v__uinterleave sep) xs)))

# 77 "Base/Data/String.vuna"
let v_unlines = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> (Vuna_dCore.dtp_concatMany ((B_dData_dList.v_map (fun (x : string) -> (((Vuna_dCore.v_interp Vuna_dCore.v_Interp_u3c3051b2959760c5_uVuna_x36_46_x36_Core_x36_46_x36_String) (Obj.magic x)) ^ "\n"))) mc0))
))

# 147 "Base/Data/String.vuna"
let rec v_sameBytes = (fun (off : int) (pat : string) (text : string) (i : int) (n : int) (fuel : int) -> (if (fuel <= 0) then true else (if (i >= n) then true else (if ((let b = pat in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = (let b = text in let k = (off + i) in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then ((((((v_sameBytes off) pat) text) (i + 1)) n) (fuel - 1)) else false))))

# 59 "Base/Data/String.vuna"
let v__usepAt = (fun (sep : string) (text : string) (i : int) (n : int) (ls : int) -> (if ((i + ls) <= n) then ((((((v_sameBytes i) sep) text) 0) ls) ls) else false))

# 47 "Base/Data/String.vuna"
let rec v_splitSep = (fun (sep : string) (text : string) (start : int) (i : int) (n : int) (ls : int) (fuel : int) (acc : string Vuna_dCore.t_List) -> (if (fuel <= 0) then (B_dData_dList.v_reverse (Vuna_dCore.C_List__x58__x58_ ((((dtp_substring start) (n - start)) text), acc))) else (if (i >= n) then (B_dData_dList.v_reverse (Vuna_dCore.C_List__x58__x58_ ((((dtp_substring start) (n - start)) text), acc))) else (if (((((v__usepAt sep) text) i) n) ls) then ((((((((v_splitSep sep) text) (i + ls)) (i + ls)) n) ls) (fuel - 1)) (Vuna_dCore.C_List__x58__x58_ ((((dtp_substring start) (i - start)) text), acc))) else ((((((((v_splitSep sep) text) start) (i + 1)) n) ls) (fuel - 1)) acc)))))

# 28 "Base/Data/String.vuna"
let v_split = (fun (sep : string) (text : string) -> (let lt = (String.length text) in (let ls = (String.length sep) in (if (ls = 0) then (((((v_splitChars text) 0) lt) ((2 * lt) + 2)) Vuna_dCore.C_List_Nil) else ((((((((v_splitSep sep) text) 0) 0) lt) ls) (((2 * lt) + ls) + 2)) Vuna_dCore.C_List_Nil)))))

# 73 "Base/Data/String.vuna"
let v_lines = (fun (s : string) -> ((v_split "\n") s))

# 120 "Base/Data/String.vuna"
let rec v__ucontainsAt = (fun (needle : string) (text : string) (i : int) (ln : int) (lt : int) (fuel : int) -> (if (fuel <= 0) then false else (if ((i + ln) > lt) then false else (if ((((((v_sameBytes i) needle) text) 0) ln) ln) then true else ((((((v__ucontainsAt needle) text) (i + 1)) ln) lt) (fuel - 1))))))

# 112 "Base/Data/String.vuna"
let v_contains = (fun (needle : string) (text : string) -> (let ln = (String.length needle) in (let lt = (String.length text) in ((((((v__ucontainsAt needle) text) 0) ln) lt) (lt + 1)))))

# 132 "Base/Data/String.vuna"
let v_startsWith = (fun (prefix : string) (text : string) -> (let lp = (String.length prefix) in (if (lp > (String.length text)) then false else ((((((v_sameBytes 0) prefix) text) 0) lp) lp))))

# 139 "Base/Data/String.vuna"
let v_endsWith = (fun (suffix : string) (text : string) -> (let ls = (String.length suffix) in (let ltLen = (String.length text) in (if (ls > ltLen) then false else ((((((v_sameBytes (ltLen - ls)) suffix) text) 0) ls) ls)))))

# 166 "Base/Data/String.vuna"
let rec v_repeatGo = (fun (k : int) (block : string) (acc : string) (fuel : int) -> (if (fuel <= 0) then acc else (if (k <= 0) then acc else (if ((k - ((if 2 = 0 then failwith "division by zero" else k / 2) * 2)) = 1) then ((((v_repeatGo (if 2 = 0 then failwith "division by zero" else k / 2)) (block ^ block)) (block ^ acc)) (fuel - 1)) else ((((v_repeatGo (if 2 = 0 then failwith "division by zero" else k / 2)) (block ^ block)) acc) (fuel - 1))))))

# 159 "Base/Data/String.vuna"
let v_repeat = (fun (n : int) (s : string) -> (let k = n in (if (k <= 0) then "" else ((((v_repeatGo k) s) "") (k + 1)))))

# 178 "Base/Data/String.vuna"
let v_substring = (fun (start : int) (len : int) (s : string) -> (((dtp_substring start) len) s))

# 228 "Base/Data/String.vuna"
let v__uminInt = ((0 - 4611686018427387903) - 1)

# 232 "Base/Data/String.vuna"
let rec v__udigitsToInt = (fun (s : string) (i : int) (n : int) (acc : int) (fuel : int) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (i >= n) then (B_dData_dMaybe.C_Maybe_Just (acc)) else (let c = (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (if (c < 48) then true else (c > 57)) then B_dData_dMaybe.C_Maybe_Nothing else (let d = (c - 48) in (if (acc > (if 10 = 0 then failwith "division by zero" else (4611686018427387903 - d) / 10)) then B_dData_dMaybe.C_Maybe_Nothing else (((((v__udigitsToInt s) (i + 1)) n) ((acc * 10) + d)) (fuel - 1)))))))))

# 194 "Base/Data/String.vuna"
let v__unatDigits = (fun (s : string) (i : int) (n : int) (fuel : int) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (i >= n) then B_dData_dMaybe.C_Maybe_Nothing else (match (((((v__udigitsToInt s) i) n) 0) ((n - i) + 1)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (B_dData_dMaybe.C_Maybe_Just ((bi_natFromInt dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))

# 182 "Base/Data/String.vuna"
let v_parseNat = (fun (s : string) -> (let n = (String.length s) in (if (n = 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((let b = s in let k = 0 in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 43) then (if (n = 1) then B_dData_dMaybe.C_Maybe_Nothing else ((((v__unatDigits s) 1) n) (n + 1))) else ((((v__unatDigits s) 0) n) (n + 1))))))

# 249 "Base/Data/String.vuna"
let rec v__udigitsToNegInt = (fun (s : string) (i : int) (n : int) (acc : int) (fuel : int) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (i >= n) then (B_dData_dMaybe.C_Maybe_Just (acc)) else (let c = (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (if (c < 48) then true else (c > 57)) then B_dData_dMaybe.C_Maybe_Nothing else (let d = (c - 48) in (if (acc < (if 10 = 0 then failwith "division by zero" else (v__uminInt + d) / 10)) then B_dData_dMaybe.C_Maybe_Nothing else (((((v__udigitsToNegInt s) (i + 1)) n) ((acc * 10) - d)) (fuel - 1)))))))))

# 206 "Base/Data/String.vuna"
let v_parseInt = (fun (s : string) -> (let n = (String.length s) in (if (n = 0) then B_dData_dMaybe.C_Maybe_Nothing else (let c = (let b = s in let k = 0 in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (c = 45) then (if (n = 1) then B_dData_dMaybe.C_Maybe_Nothing else (((((v__udigitsToNegInt s) 1) n) 0) (n + 1))) else (if (c = 43) then (if (n = 1) then B_dData_dMaybe.C_Maybe_Nothing else (((((v__udigitsToInt s) 1) n) 0) (n + 1))) else (((((v__udigitsToInt s) 0) n) 0) (n + 1))))))))

# 221 "Base/Data/String.vuna"
let v_parseIntOr = (fun (d : int) (s : string) -> (match (v_parseInt s) with
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | _ -> failwith "DT: impossible branch"
))

# 266 "Base/Data/String.vuna"
let v__uisSpace = (fun (c : int) -> (if (if (if (c = 32) then true else (c = 9)) then true else (c = 10)) then true else (c = 13)))

# 86 "Base/Data/String.vuna"
let rec v_trimLeftGo = (fun (s : string) (i : int) (n : int) (fuel : int) -> (if (fuel <= 0) then (((dtp_substring i) (n - i)) s) else (if (i >= n) then (((dtp_substring i) (n - i)) s) else (if (v__uisSpace (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then ((((v_trimLeftGo s) (i + 1)) n) (fuel - 1)) else (((dtp_substring i) (n - i)) s)))))

# 82 "Base/Data/String.vuna"
let v_trimLeft = (fun (s : string) -> ((((v_trimLeftGo s) 0) (String.length s)) ((String.length s) + 1)))

# 99 "Base/Data/String.vuna"
let rec v_trimRightGo = (fun (s : string) (i : int) (fuel : int) -> (if (fuel <= 0) then (((dtp_substring 0) (i + 1)) s) else (if (i < 0) then (((dtp_substring 0) (i + 1)) s) else (if (v__uisSpace (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k))) then (((v_trimRightGo s) (i - 1)) (fuel - 1)) else (((dtp_substring 0) (i + 1)) s)))))

# 95 "Base/Data/String.vuna"
let v_trimRight = (fun (s : string) -> (((v_trimRightGo s) ((String.length s) - 1)) ((String.length s) + 1)))

# 108 "Base/Data/String.vuna"
let v_trim = (fun (s : string) -> (v_trimLeft (v_trimRight s)))
