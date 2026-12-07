open Vuna_runtime
# 29 "Vuna/Ir/FloatLiteral.vuna"
let v_irFloatLitNegative = (fun (s : string) -> ((let b = s in let k = 0 in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) = 45))

# 44 "Vuna/Ir/FloatLiteral.vuna"
let v_irDropFirstChar = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> dtb__1
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Ir/FloatLiteral.vuna"
let v_irStrDropFirst = (fun (s : string) -> (Core.dtp_pack (v_irDropFirstChar (Core.dtp_unpack s))))

# 51 "Vuna/Ir/FloatLiteral.vuna"
let rec v_irStripZerosGo = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (dtb__2 = 48) then (v_irStripZerosGo dtb__3) else (Core.C_List__x58__x58_ (dtb__2, dtb__3)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Ir/FloatLiteral.vuna"
let v_irStripLeadingZeros = (fun (s : string) -> (Core.dtp_pack (v_irStripZerosGo (Core.dtp_unpack s))))

# 33 "Vuna/Ir/FloatLiteral.vuna"
let v_irFloatIntDigitsOf = (fun (raw : string) -> (let body = (if (v_irFloatLitNegative raw) then (v_irStrDropFirst raw) else raw) in (let nd_uscrut2 = ((B_dData_dString.v_split ".") body) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (match dtb__5 with
  | Core.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__7 with
  | Core.C_List_Nil -> (v_irStripLeadingZeros dtb__4)
  | _ -> (v_irStripLeadingZeros body)
)
  | _ -> (v_irStripLeadingZeros body)
)
  | _ -> (v_irStripLeadingZeros body)
))))

# 63 "Vuna/Ir/FloatLiteral.vuna"
let rec v_irDigitGeGo = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (match mc1 with
  | Core.C_List_Nil -> true
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (if (dtb__8 <> dtb__10) then (dtb__8 > dtb__10) else ((v_irDigitGeGo dtb__9) dtb__11))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> false
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Ir/FloatLiteral.vuna"
let v_irDigitsGe = (fun (a : string) (b : string) -> (if ((String.length a) <> (String.length b)) then ((String.length a) > (String.length b)) else ((v_irDigitGeGo (Core.dtp_unpack a)) (Core.dtp_unpack b))))

# 71 "Vuna/Ir/FloatLiteral.vuna"
let v_irFloatOverflowMidDigits = "179769313486231580793728971405303415079934132710037826936173778980444968292764750946649017977587207096330286416692887910946555547851940402630657488671505820681908902000708383676273854845817711531764475730270069855571366959622842914819860834936475292719074168444365510704342711559699508093042880177904174497792"

# 76 "Vuna/Ir/FloatLiteral.vuna"
let v_irFloatLitOverflows = (fun (raw : string) -> ((v_irDigitsGe (v_irFloatIntDigitsOf raw)) v_irFloatOverflowMidDigits))

# 24 "Vuna/Ir/FloatLiteral.vuna"
let v_irFloatLitText = (fun (raw : string) -> (if (v_irFloatLitOverflows raw) then (if (v_irFloatLitNegative raw) then "-inf" else "inf") else raw))
