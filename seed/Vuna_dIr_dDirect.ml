open Vuna_runtime
# 29 "Vuna/Ir/Direct.vuna"
let rec v_usesFuel = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then 0 else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__0, dtb__1, dtb__2) -> 0
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__3, dtb__4, dtb__5, dtb__6, dtb__7) -> (((v_usesFuel (fuel - 1)) b) dtb__7)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__8) -> (((v_usesList (fuel - 1)) b) dtb__8)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__9, dtb__10, dtb__11, dtb__12, dtb__13) -> ((((((v_usesFuel (fuel - 1)) b) dtb__9) + (((v_usesAltM (fuel - 1)) b) dtb__11)) + (((v_usesAltM (fuel - 1)) b) dtb__12)) + (((v_usesAltM (fuel - 1)) b) dtb__13))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__14, dtb__15, dtb__16, dtb__17) -> ((((v_usesFuel (fuel - 1)) b) dtb__16) + (((v_usesAlts (fuel - 1)) b) dtb__17))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__18, dtb__19, dtb__20) -> (((((v_usesFuel (fuel - 1)) b) dtb__18) + (((v_usesFuel (fuel - 1)) b) dtb__19)) + (((v_usesFuel (fuel - 1)) b) dtb__20))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__21) -> (((v_usesFuel (fuel - 1)) b) dtb__21)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__22, dtb__23, dtb__24) -> ((((v_usesFuel (fuel - 1)) b) dtb__23) + (((v_usesFuel (fuel - 1)) b) dtb__24))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__25, dtb__26, dtb__27) -> (((v_usesFuel (fuel - 1)) b) dtb__27)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__28, dtb__29, dtb__30) -> ((((v_usesFuel (fuel - 1)) b) dtb__29) + (((v_usesFuel (fuel - 1)) b) dtb__30))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__31) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__32) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__33) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__34) -> 0
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__35, dtb__36, dtb__37) -> (((v_usesFuel (fuel - 1)) b) dtb__37)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__38, dtb__39) -> (((v_usesList (fuel - 1)) b) dtb__39)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__40) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__41, dtb__42, dtb__43, dtb__44) -> ((((v_usesFuel (fuel - 1)) b) dtb__41) + (((v_usesFields (fuel - 1)) b) dtb__43))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__45, dtb__46, dtb__47, dtb__48) -> (((v_usesFuel (fuel - 1)) b) dtb__45)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__49, dtb__50, dtb__51, dtb__52) -> (((v_usesList (fuel - 1)) b) dtb__52)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__53) -> 0
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__54) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__54) then 1 else 0)
  | _ -> failwith "DT: impossible branch"
))))
# 73 "Vuna/Ir/Direct.vuna"
and v_usesList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> ((((v_usesFuel (fuel - 1)) b) dtb__55) + (((v_usesList (fuel - 1)) b) dtb__56))
  | _ -> failwith "DT: impossible branch"
)))
# 82 "Vuna/Ir/Direct.vuna"
and v_usesFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> ((((v_usesFuel (fuel - 1)) b) (B_dData_dPair.v_secondOf dtb__57)) + (((v_usesFields (fuel - 1)) b) dtb__58))
  | _ -> failwith "DT: impossible branch"
)))
# 91 "Vuna/Ir/Direct.vuna"
and v_usesAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> ((((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__59)) + (((v_usesAlts (fuel - 1)) b) dtb__60))
  | _ -> failwith "DT: impossible branch"
)))
# 100 "Vuna/Ir/Direct.vuna"
and v_usesAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__61))
  | _ -> failwith "DT: impossible branch"
)))

# 26 "Vuna/Ir/Direct.vuna"
let v_usesOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) (ir : Vuna_dIr_dModel.t_Ir) -> (((v_usesFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) ir))

# 112 "Vuna/Ir/Direct.vuna"
let rec v_substFuel = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut4 = ir in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__62, dtb__63, dtb__64) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__65, dtb__66, dtb__67, dtb__68, dtb__69) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__65, dtb__66, dtb__67, dtb__68, ((((v_substFuel (fuel - 1)) b) arg) dtb__69)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__70) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_substList (fuel - 1)) b) arg) dtb__70)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_substFuel (fuel - 1)) b) arg) dtb__71), dtb__72, ((((v_substAltM (fuel - 1)) b) arg) dtb__73), ((((v_substAltM (fuel - 1)) b) arg) dtb__74), ((((v_substAltM (fuel - 1)) b) arg) dtb__75)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__76, dtb__77, dtb__78, dtb__79) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__76, dtb__77, ((((v_substFuel (fuel - 1)) b) arg) dtb__78), ((((v_substAlts (fuel - 1)) b) arg) dtb__79)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__80, dtb__81, dtb__82) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_substFuel (fuel - 1)) b) arg) dtb__80), ((((v_substFuel (fuel - 1)) b) arg) dtb__81), ((((v_substFuel (fuel - 1)) b) arg) dtb__82)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__83) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_substFuel (fuel - 1)) b) arg) dtb__83)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__84, dtb__85, dtb__86) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__84, ((((v_substFuel (fuel - 1)) b) arg) dtb__85), ((((v_substFuel (fuel - 1)) b) arg) dtb__86)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__87, dtb__88, dtb__89) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__87, dtb__88, ((((v_substFuel (fuel - 1)) b) arg) dtb__89)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__90, dtb__91, dtb__92) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__90, ((((v_substFuel (fuel - 1)) b) arg) dtb__91), ((((v_substFuel (fuel - 1)) b) arg) dtb__92)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__93) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__94) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__95) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__96) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__97, dtb__98, dtb__99) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__97, dtb__98, ((((v_substFuel (fuel - 1)) b) arg) dtb__99)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__100, dtb__101) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__100, ((((v_substList (fuel - 1)) b) arg) dtb__101)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__102) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__103, dtb__104, dtb__105, dtb__106) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_substFuel (fuel - 1)) b) arg) dtb__103), dtb__104, ((((v_substFields (fuel - 1)) b) arg) dtb__105), dtb__106))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__107, dtb__108, dtb__109, dtb__110) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_substFuel (fuel - 1)) b) arg) dtb__107), dtb__108, dtb__109, dtb__110))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__111, dtb__112, dtb__113, dtb__114) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__111, dtb__112, dtb__113, ((((v_substList (fuel - 1)) b) arg) dtb__114)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__115) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__116) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__116) then arg else ir)
  | _ -> failwith "DT: impossible branch"
))))
# 156 "Vuna/Ir/Direct.vuna"
and v_substList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (B_dData_dList.C_List__x58__x58_ (((((v_substFuel (fuel - 1)) b) arg) dtb__117), ((((v_substList (fuel - 1)) b) arg) dtb__118)))
  | _ -> failwith "DT: impossible branch"
)))
# 165 "Vuna/Ir/Direct.vuna"
and v_substFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__119); B_dData_dPair.f_Pair_second = ((((v_substFuel (fuel - 1)) b) arg) (B_dData_dPair.v_secondOf dtb__119)) }, ((((v_substFields (fuel - 1)) b) arg) dtb__120)))
  | _ -> failwith "DT: impossible branch"
)))
# 174 "Vuna/Ir/Direct.vuna"
and v_substAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__121).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__121).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__121).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_substAlts (fuel - 1)) b) arg) dtb__122)))
  | _ -> failwith "DT: impossible branch"
)))
# 183 "Vuna/Ir/Direct.vuna"
and v_substAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__123).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__123).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__123).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 109 "Vuna/Ir/Direct.vuna"
let v_substIr = (fun (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_substFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) arg) ir))

# 192 "Vuna/Ir/Direct.vuna"
let v_binderSafeName = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((b).Vuna_dIr_dModel.f_IrBinder_irBinderId < 0) then ("dtb__n" ^ (string_of_int (0 - (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))) else ("dtb__" ^ (string_of_int (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))))

# 199 "Vuna/Ir/Direct.vuna"
let v_safeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ((v_binderSafeName b))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy })

# 202 "Vuna/Ir/Direct.vuna"
let v_sameIr = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__124) -> ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__124)
  | _ -> false
))

# 206 "Vuna/Ir/Direct.vuna"
let v_isEffThunk = (fun (fam : string) (ctor : string) -> (if (fam = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false))

# 209 "Vuna/Ir/Direct.vuna"
let v_effFieldOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__125, dtb__126, dtb__127, dtb__128) -> (match dtb__128 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (match dtb__130 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__125) dtb__126) then (B_dData_dMaybe.C_Maybe_Just (dtb__129)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 218 "Vuna/Ir/Direct.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, dtb__131))) dtb__132)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Ir/Direct.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (1 + (v_listLen dtb__134))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Ir/Direct.vuna"
let rec v_flattenCall = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__135, dtb__136, dtb__137) -> (match (v_flattenCall dtb__136) with
  | { B_dData_dPair.f_Pair_first = dtb__138; B_dData_dPair.f_Pair_second = dtb__139 } -> { B_dData_dPair.f_Pair_first = dtb__138; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__139) (B_dData_dList.C_List__x58__x58_ (dtb__137, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 232 "Vuna/Ir/Direct.vuna"
let v_directCallOf = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_flattenCall action) in (match nd_uscrut3 with
  | { B_dData_dPair.f_Pair_first = dtb__140; B_dData_dPair.f_Pair_second = dtb__141 } -> (match dtb__140 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__142) -> (match (eff dtb__142) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> (if (if (dtb__143 > 0) then ((v_listLen dtb__141) = dtb__143) else false) then (B_dData_dMaybe.C_Maybe_Just (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal ((dtb__142 ^ "__direct")))) ((B_dData_dList.v_append dtb__141) (B_dData_dList.C_List__x58__x58_ (token, B_dData_dList.C_List_Nil)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 245 "Vuna/Ir/Direct.vuna"
let v_applyToken = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (match (((v_directCallOf eff) action) token) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> dtb__144
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Ir/Direct.vuna"
let v_applyCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__145, dtb__146, dtb__147) -> (match dtb__145 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (match dtb__149 with
  | B_dData_dList.C_List_Nil -> (let v2 = (v_safeBinder dtb__148) in (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (v2, B_dData_dList.C_List_Nil)), mc1, (((v_substIr dtb__148) (Vuna_dIr_dModel.C_Ir_IrVar (v2))) dtb__147))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
))

# 251 "Vuna/Ir/Direct.vuna"
let rec v_runAction = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)) else (let nd_uscrut4 = action in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__150, dtb__151, dtb__152) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> ((((v_runAction eff) (fuel - 1)) dtb__153) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> ((((v_runAction eff) (fuel - 1)) dtb__159) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__160) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> ((((v_runAction eff) (fuel - 1)) dtb__161) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__162, dtb__163, ((((v_runAltM eff) (fuel - 1)) dtb__164) token), ((((v_runAltM eff) (fuel - 1)) dtb__165) token), ((((v_runAltM eff) (fuel - 1)) dtb__166) token)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__167, dtb__168, dtb__169, dtb__170) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__167, dtb__168, dtb__169, ((((v_runAlt eff) (fuel - 1)) dtb__170) token)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__171, dtb__172, dtb__173) -> (Vuna_dIr_dModel.C_Ir_IrIf (dtb__171, ((((v_runAction eff) (fuel - 1)) dtb__172) token), ((((v_runAction eff) (fuel - 1)) dtb__173) token)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__174) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> ((((v_runAction eff) (fuel - 1)) dtb__175) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__176, dtb__177, dtb__178) -> (match dtb__177 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__179, dtb__180, dtb__181) -> (match dtb__179 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__183 with
  | B_dData_dList.C_List_Nil -> (let b2 = (v_safeBinder dtb__182) in ((((v_runAction eff) (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (b2, B_dData_dList.C_List_Nil)), dtb__178, (((v_substIr dtb__182) (Vuna_dIr_dModel.C_Ir_IrVar (b2))) dtb__181)))) token))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((((v_runAction eff) (fuel - 1)) dtb__184) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> ((((v_runAction eff) (fuel - 1)) dtb__185) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> ((((v_runAction eff) (fuel - 1)) dtb__186) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__187, dtb__188, dtb__189) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> ((((v_runAction eff) (fuel - 1)) dtb__190) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__191, dtb__192, dtb__193) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__191, dtb__192, ((((v_runAction eff) (fuel - 1)) dtb__193) token)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__194) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> ((((v_runAction eff) (fuel - 1)) dtb__195) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__196) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> ((((v_runAction eff) (fuel - 1)) dtb__197) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__198) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> ((((v_runAction eff) (fuel - 1)) dtb__199) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__200) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> ((((v_runAction eff) (fuel - 1)) dtb__201) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__202, dtb__203, dtb__204) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__202, dtb__203, ((((v_runAction eff) (fuel - 1)) dtb__204) token)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__205, dtb__206) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> ((((v_runAction eff) (fuel - 1)) dtb__207) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__208) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> ((((v_runAction eff) (fuel - 1)) dtb__209) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__210, dtb__211, dtb__212, dtb__213) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> ((((v_runAction eff) (fuel - 1)) dtb__214) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__215, dtb__216, dtb__217, dtb__218) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> ((((v_runAction eff) (fuel - 1)) dtb__219) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__220, dtb__221, dtb__222, dtb__223) -> (match dtb__223 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (match dtb__224 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__226, dtb__227, dtb__228) -> (match dtb__226 with
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__230 with
  | B_dData_dList.C_List_Nil -> (match dtb__225 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__220) dtb__221) then (((v_substIr dtb__229) token) dtb__228) else (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> ((((v_runAction eff) (fuel - 1)) dtb__231) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> ((((v_runAction eff) (fuel - 1)) dtb__232) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> ((((v_runAction eff) (fuel - 1)) dtb__233) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__234) -> ((((v_runAction eff) (fuel - 1)) dtb__234) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> ((((v_runAction eff) (fuel - 1)) dtb__235) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__236) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> ((((v_runAction eff) (fuel - 1)) dtb__237) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__238) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> ((((v_runAction eff) (fuel - 1)) dtb__239) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 356 "Vuna/Ir/Direct.vuna"
and v_runAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__240).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__240).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__240).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }))
  | _ -> failwith "DT: impossible branch"
)))
# 365 "Vuna/Ir/Direct.vuna"
and v_runAlt = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__241).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__241).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__241).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }, ((((v_runAlt eff) (fuel - 1)) dtb__242) token)))
  | _ -> failwith "DT: impossible branch"
)))
# 383 "Vuna/Ir/Direct.vuna"
and v_matchBind = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__243, dtb__244, dtb__245) -> (match dtb__244 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__246, dtb__247, dtb__248) -> (match dtb__247 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__249, dtb__250, dtb__251) -> (match dtb__249 with
  | B_dData_dList.C_List__x58__x58_ (dtb__252, dtb__253) -> (match dtb__253 with
  | B_dData_dList.C_List__x58__x58_ (dtb__254, dtb__255) -> (match dtb__255 with
  | B_dData_dList.C_List_Nil -> (match dtb__251 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__256, dtb__257, dtb__258, dtb__259) -> (match dtb__259 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (match dtb__260 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__262, dtb__263, dtb__264) -> (match dtb__262 with
  | B_dData_dList.C_List__x58__x58_ (dtb__265, dtb__266) -> (match dtb__266 with
  | B_dData_dList.C_List_Nil -> (match dtb__261 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__256) dtb__257) then (let nd_uscrut35 = dtb__264 in (match nd_uscrut35 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__267, dtb__268, dtb__269, dtb__270) -> (match dtb__269 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__271) -> (match dtb__270 with
  | B_dData_dList.C_List__x58__x58_ (dtb__272, dtb__273) -> (match dtb__273 with
  | B_dData_dList.C_List_Nil -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__252) dtb__271) then (let nd_uscrut45 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__272) in (match nd_uscrut45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__274, dtb__275) -> (match dtb__275 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut50 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__272) in (match nd_uscrut50 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__276, dtb__277, dtb__278, dtb__279) -> (match dtb__278 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__280, dtb__281, dtb__282) -> (match dtb__281 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__283) -> (match dtb__282 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__284, dtb__285, dtb__286) -> (match dtb__285 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__287) -> (match dtb__286 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__288) -> (match dtb__279 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (match dtb__290 with
  | B_dData_dList.C_List_Nil -> (if (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__254) dtb__283) then ((Vuna_dIr_dModel.v_sameBinderId dtb__274) dtb__287) else false) then ((Vuna_dIr_dModel.v_sameBinderId dtb__265) dtb__288) else false) then (let nd_uscrut68 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__289) in (match nd_uscrut68 with
  | B_dData_dList.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut73 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__289) in (match nd_uscrut73 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__293, dtb__294, dtb__295) -> (match dtb__294 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__296) -> (match dtb__295 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__297) -> (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__291) dtb__296) then ((Vuna_dIr_dModel.v_sameBinderId dtb__265) dtb__297) else false) then (B_dData_dMaybe.C_Maybe_Just (((((((((v_fuse eff) fuel) dtb__248) dtb__245) dtb__256) dtb__257) dtb__265) dtb__274))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))
# 416 "Vuna/Ir/Direct.vuna"
and v_fuse = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (eAct : Vuna_dIr_dModel.t_Ir) (kAct : Vuna_dIr_dModel.t_Ir) (fam : string) (ctor : string) (u : Vuna_dIr_dModel.t_IrBinder) (a : Vuna_dIr_dModel.t_IrBinder) -> (let u2 = (v_safeBinder u) in (let a2 = (v_safeBinder a) in (let direct = (((v_directCallOf eff) eAct) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let arg = (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__300) -> dtb__300
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrVar (a2)), (Vuna_dIr_dModel.C_Ir_IrVar (u2))))
  | _ -> failwith "DT: impossible branch"
) in (let applied = ((v_applyCont kAct) arg) in (let body = ((((v_runAction eff) (fuel - 1)) applied) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let caseBody = (match (v_effFieldOf eAct) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__298) -> (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)), dtb__298, body))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__299) -> body
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrCase (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, eAct, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dPair.f_Pair_second = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = body }, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, B_dData_dMaybe.C_Maybe_Nothing, (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (u2, B_dData_dList.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, caseBody)), B_dData_dList.C_List_Nil))))))))))))

# 441 "Vuna/Ir/Direct.vuna"
let rec v_directIr = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match (((v_matchBind eff) fuel) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__301) -> (((v_directIr eff) (fuel - 1)) dtb__301)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ir1 = (((v_directChildren eff) (fuel - 1)) ir) in ir1)
  | _ -> failwith "DT: impossible branch"
)))
# 453 "Vuna/Ir/Direct.vuna"
and v_directChildren = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__302, dtb__303, dtb__304) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__305, dtb__306, dtb__307, dtb__308, dtb__309) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__305, dtb__306, dtb__307, dtb__308, (((v_directIr eff) (fuel - 1)) dtb__309)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__310) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_directList eff) (fuel - 1)) dtb__310)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__311, dtb__312, dtb__313, dtb__314, dtb__315) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_directIr eff) (fuel - 1)) dtb__311), dtb__312, (((v_directAltM eff) (fuel - 1)) dtb__313), (((v_directAltM eff) (fuel - 1)) dtb__314), (((v_directAltM eff) (fuel - 1)) dtb__315)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__316, dtb__317, dtb__318, dtb__319) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__316, dtb__317, (((v_directIr eff) (fuel - 1)) dtb__318), (((v_directAlts eff) (fuel - 1)) dtb__319)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__320, dtb__321, dtb__322) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_directIr eff) (fuel - 1)) dtb__320), (((v_directIr eff) (fuel - 1)) dtb__321), (((v_directIr eff) (fuel - 1)) dtb__322)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__323) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_directIr eff) (fuel - 1)) dtb__323)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__324, dtb__325, dtb__326) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__324, (((v_directIr eff) (fuel - 1)) dtb__325), (((v_directIr eff) (fuel - 1)) dtb__326)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__327, dtb__328, dtb__329) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__327, dtb__328, (((v_directIr eff) (fuel - 1)) dtb__329)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__330, dtb__331, dtb__332) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__330, (((v_directIr eff) (fuel - 1)) dtb__331), (((v_directIr eff) (fuel - 1)) dtb__332)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__333) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__334) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__335) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__336) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__337, dtb__338, dtb__339) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__337, dtb__338, (((v_directIr eff) (fuel - 1)) dtb__339)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__340, dtb__341) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__340, (((v_directList eff) (fuel - 1)) dtb__341)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__342) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__343, dtb__344, dtb__345, dtb__346) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_directIr eff) (fuel - 1)) dtb__343), dtb__344, (((v_directFields eff) (fuel - 1)) dtb__345), dtb__346))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__347, dtb__348, dtb__349, dtb__350) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_directIr eff) (fuel - 1)) dtb__347), dtb__348, dtb__349, dtb__350))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__351, dtb__352, dtb__353, dtb__354) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__351, dtb__352, dtb__353, (((v_directList eff) (fuel - 1)) dtb__354)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__355) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__356) -> ir
  | _ -> failwith "DT: impossible branch"
))))
# 496 "Vuna/Ir/Direct.vuna"
and v_directList = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__357, dtb__358) -> (B_dData_dList.C_List__x58__x58_ ((((v_directIr eff) (fuel - 1)) dtb__357), (((v_directList eff) (fuel - 1)) dtb__358)))
  | _ -> failwith "DT: impossible branch"
)))
# 505 "Vuna/Ir/Direct.vuna"
and v_directFields = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__359); B_dData_dPair.f_Pair_second = (((v_directIr eff) (fuel - 1)) (B_dData_dPair.v_secondOf dtb__359)) }, (((v_directFields eff) (fuel - 1)) dtb__360)))
  | _ -> failwith "DT: impossible branch"
)))
# 514 "Vuna/Ir/Direct.vuna"
and v_directAlts = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__361).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__361).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__361).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_directAlts eff) (fuel - 1)) dtb__362)))
  | _ -> failwith "DT: impossible branch"
)))
# 523 "Vuna/Ir/Direct.vuna"
and v_directAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__363) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__363).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__363).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__363).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 585 "Vuna/Ir/Direct.vuna"
let rec v_renameAll = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__364, dtb__365) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__366, dtb__367) -> (((v_renameAll dtb__365) dtb__367) (((v_substIr dtb__364) (Vuna_dIr_dModel.C_Ir_IrVar (dtb__366))) mc2))
  | _ -> mc2
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Ir/Direct.vuna"
let rec v_safeIr = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut2 = ir in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__368, dtb__369, dtb__370) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__371, dtb__372, dtb__373, dtb__374, dtb__375) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__371, dtb__372, dtb__373, dtb__374, ((v_safeIr (fuel - 1)) dtb__375)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__376) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_safeList (fuel - 1)) dtb__376)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__377, dtb__378, dtb__379, dtb__380, dtb__381) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_safeIr (fuel - 1)) dtb__377), dtb__378, ((v_safeAltM (fuel - 1)) dtb__379), ((v_safeAltM (fuel - 1)) dtb__380), ((v_safeAltM (fuel - 1)) dtb__381)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__382, dtb__383, dtb__384, dtb__385) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__382, dtb__383, ((v_safeIr (fuel - 1)) dtb__384), ((v_safeAlts (fuel - 1)) dtb__385)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__386, dtb__387, dtb__388) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_safeIr (fuel - 1)) dtb__386), ((v_safeIr (fuel - 1)) dtb__387), ((v_safeIr (fuel - 1)) dtb__388)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__389) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_safeIr (fuel - 1)) dtb__389)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__390, dtb__391, dtb__392) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__390, ((v_safeIr (fuel - 1)) dtb__391), ((v_safeIr (fuel - 1)) dtb__392)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__393, dtb__394, dtb__395) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__393) in (let body2 = (((v_renameAll dtb__393) bs2) dtb__395) in (Vuna_dIr_dModel.C_Ir_IrLam (bs2, dtb__394, ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__396, dtb__397, dtb__398) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__396) in (let body2 = (((v_renameAll dtb__396) bs2) dtb__398) in (Vuna_dIr_dModel.C_Ir_IrLet (bs2, ((v_safeIr (fuel - 1)) dtb__397), ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__399) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__400) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__401) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__402) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__403, dtb__404, dtb__405) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__403, dtb__404, ((v_safeIr (fuel - 1)) dtb__405)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__406, dtb__407) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__408) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__409, dtb__410, dtb__411, dtb__412) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_safeIr (fuel - 1)) dtb__409), dtb__410, ((v_safeFields (fuel - 1)) dtb__411), dtb__412))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__413, dtb__414, dtb__415, dtb__416) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_safeIr (fuel - 1)) dtb__413), dtb__414, dtb__415, dtb__416))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__417, dtb__418, dtb__419, dtb__420) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__417, dtb__418, dtb__419, ((v_safeList (fuel - 1)) dtb__420)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__421) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__422) -> ir
  | _ -> failwith "DT: impossible branch"
))))
# 590 "Vuna/Ir/Direct.vuna"
and v_safeList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (B_dData_dList.C_List__x58__x58_ (((v_safeIr (fuel - 1)) dtb__423), ((v_safeList (fuel - 1)) dtb__424)))
  | _ -> failwith "DT: impossible branch"
)))
# 599 "Vuna/Ir/Direct.vuna"
and v_safeFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__425, dtb__426) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__425); B_dData_dPair.f_Pair_second = ((v_safeIr (fuel - 1)) (B_dData_dPair.v_secondOf dtb__425)) }, ((v_safeFields (fuel - 1)) dtb__426)))
  | _ -> failwith "DT: impossible branch"
)))
# 608 "Vuna/Ir/Direct.vuna"
and v_safeAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__427, dtb__428) -> (B_dData_dList.C_List__x58__x58_ (((v_safeAlt (fuel - 1)) dtb__427), ((v_safeAlts (fuel - 1)) dtb__428)))
  | _ -> failwith "DT: impossible branch"
)))
# 617 "Vuna/Ir/Direct.vuna"
and v_safeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__429) -> (B_dData_dMaybe.C_Maybe_Just (((v_safeAlt (fuel - 1)) dtb__429)))
  | _ -> failwith "DT: impossible branch"
)))
# 626 "Vuna/Ir/Direct.vuna"
and v_safeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (let bs = (a).Vuna_dIr_dModel.f_IrAlt_irAltBinders in (let bs2 = ((B_dData_dList.v_map v_safeBinder) bs) in (let body2 = (((v_renameAll bs) bs2) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (a).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = bs2; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_safeIr (fuel - 1)) body2) }))))

# 642 "Vuna/Ir/Direct.vuna"
let rec v_irTyPeel = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__430, dtb__431) -> (if (dtb__430 = Vuna_dIr_dModel.v_irEffTypeName) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__432, dtb__433) -> ((v_irTyPeel (mc0 + 1)) dtb__433)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 638 "Vuna/Ir/Direct.vuna"
let v_irTyEffArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> ((v_irTyPeel 0) dtb__434)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 647 "Vuna/Ir/Direct.vuna"
let v_effPairOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (v_irTyEffArity (Vuna_dIr_dModel.v_irDefTy d)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__435) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Vuna_dIr_dModel.v_irDefName d); B_dData_dPair.f_Pair_second = dtb__435 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 653 "Vuna/Ir/Direct.vuna"
let[@tail_mod_cons] rec v_effPairsOfDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__436, dtb__437) -> (match (v_effPairOfDef dtb__436) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__438) -> (B_dData_dList.C_List__x58__x58_ (dtb__438, (v_effPairsOfDefs dtb__437)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_effPairsOfDefs dtb__437)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Ir/Direct.vuna"
let v_effPairsOfGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (v_effPairsOfDefs (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs))

# 669 "Vuna/Ir/Direct.vuna"
let rec v_effArityLookup = (fun (mc0 : string) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__439, dtb__440) -> (match dtb__439 with
  | { B_dData_dPair.f_Pair_first = dtb__441; B_dData_dPair.f_Pair_second = dtb__442 } -> (if (dtb__441 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__442)) else ((v_effArityLookup mc0) dtb__440))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Ir/Direct.vuna"
let v_effWithUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (pairs : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (n : string) -> (match (eff n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__443) -> (B_dData_dMaybe.C_Maybe_Just (dtb__443))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityLookup n) pairs)
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vuna/Ir/Direct.vuna"
let v_etaTwin = (fun (n : string) (ar0 : int) (u : Vuna_dIr_dModel.t_IrBinder) -> (let xs = ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (2200000000 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("__eta" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) ar0)) in (let argVars = ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (x)))) xs) in (let action = ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (n))) argVars) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), (Vuna_dIr_dModel.C_Ir_IrVar (u))))))))))

# 688 "Vuna/Ir/Direct.vuna"
let rec v_anyHasEff = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__444, dtb__445) -> (if ((v_hasEffNode (fuel - 1)) dtb__444) then true else ((v_anyHasEff (fuel - 1)) dtb__445))
  | _ -> failwith "DT: impossible branch"
)))
# 697 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> ((v_hasEffNode (fuel - 1)) (B_dData_dPair.v_secondOf p)))
# 700 "Vuna/Ir/Direct.vuna"
and v_anyHasEffField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match fs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (if ((v_hasEffNodeField (fuel - 1)) dtb__446) then true else ((v_anyHasEffField (fuel - 1)) dtb__447))
  | _ -> failwith "DT: impossible branch"
)))
# 709 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> ((v_hasEffNode (fuel - 1)) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 712 "Vuna/Ir/Direct.vuna"
and v_anyHasEffAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__448, dtb__449) -> (if ((v_hasEffNodeAlt (fuel - 1)) dtb__448) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__449))
  | _ -> failwith "DT: impossible branch"
)))
# 721 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__450) -> ((v_hasEffNodeAlt (fuel - 1)) dtb__450)
  | _ -> failwith "DT: impossible branch"
)))
# 730 "Vuna/Ir/Direct.vuna"
and v_hasEffNode = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (let nd_uscrut2 = ir in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__451) -> ((v_anyHasEff (fuel - 1)) dtb__451)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__452, dtb__453, dtb__454, dtb__455, dtb__456) -> (if (if (if ((v_hasEffNode (fuel - 1)) dtb__452) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__454)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__455)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__456))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__457, dtb__458, dtb__459, dtb__460) -> (if ((v_hasEffNode (fuel - 1)) dtb__459) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__460))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__461, dtb__462, dtb__463) -> (if (if ((v_hasEffNode (fuel - 1)) dtb__461) then true else ((v_hasEffNode (fuel - 1)) dtb__462)) then true else ((v_hasEffNode (fuel - 1)) dtb__463))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__464) -> ((v_hasEffNode (fuel - 1)) dtb__464)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__465, dtb__466, dtb__467) -> (if ((v_hasEffNode (fuel - 1)) dtb__466) then true else ((v_hasEffNode (fuel - 1)) dtb__467))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__468, dtb__469, dtb__470) -> ((v_hasEffNode (fuel - 1)) dtb__470)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__471, dtb__472, dtb__473) -> (if ((v_hasEffNode (fuel - 1)) dtb__472) then true else ((v_hasEffNode (fuel - 1)) dtb__473))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__474) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__475) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__476) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__477) -> false
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__478, dtb__479, dtb__480) -> ((v_hasEffNode (fuel - 1)) dtb__480)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__481, dtb__482) -> ((v_anyHasEff (fuel - 1)) dtb__482)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__483) -> false
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__484, dtb__485, dtb__486, dtb__487) -> (if ((v_hasEffNode (fuel - 1)) dtb__484) then true else ((v_anyHasEffField (fuel - 1)) dtb__486))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__488, dtb__489, dtb__490, dtb__491) -> ((v_hasEffNode (fuel - 1)) dtb__488)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__492, dtb__493, dtb__494, dtb__495) -> (if ((v_isEffThunk dtb__492) dtb__493) then true else ((v_anyHasEff (fuel - 1)) dtb__495))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__496) -> false
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__497) -> false
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__498, dtb__499, dtb__500) -> true
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__501, dtb__502, dtb__503, dtb__504, dtb__505) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 773 "Vuna/Ir/Direct.vuna"
let v_directOriginal = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__506, dtb__507, dtb__508, dtb__509, dtb__510, dtb__511, dtb__512, dtb__513) -> (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__510)))) dtb__510) in (let body2 = (if ((v_hasEffNode (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__510)))) dtb__510) then ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) body1) else body1) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__506, dtb__507, dtb__508, dtb__509, body2, dtb__511, dtb__512, dtb__513))))
  | _ -> mc1
))

# 786 "Vuna/Ir/Direct.vuna"
let v_directTwin = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__514, dtb__515, dtb__516, dtb__517, dtb__518, dtb__519, dtb__520, dtb__521) -> (match (mc0 dtb__514) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__522) -> (if (dtb__522 > 0) then (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__518)))) dtb__518) in (let u = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - 2100000000); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("__effTok")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (let twinBody = (match body1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__523, dtb__524, dtb__525) -> (if ((v_listLen dtb__523) = dtb__522) then (let b2 = ((((v_runAction mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__525)))) dtb__525) (Vuna_dIr_dModel.C_Ir_IrVar (u))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__523) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize b2)))) b2)))) else (((v_etaTwin dtb__514) dtb__522) u))
  | _ -> (((v_etaTwin dtb__514) dtb__522) u)
) in (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef ((dtb__514 ^ "__direct"), (dtb__522 + 1), dtb__516, dtb__517, twinBody, dtb__519, dtb__520, dtb__521)), B_dData_dList.C_List_Nil))))) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 813 "Vuna/Ir/Direct.vuna"
let v_directGroup = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (g : Vuna_dIr_dModel.t_IrGroup) -> (let originals = ((B_dData_dList.v_map (v_directOriginal eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (let twins = ((B_dData_dList.v_concatMap (v_directTwin eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (if (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec then (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = true; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_append originals) twins) }, B_dData_dList.C_List_Nil)) else (match twins with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, B_dData_dList.C_List_Nil))
  | _ -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = twins }, B_dData_dList.C_List_Nil))))
)))))

# 825 "Vuna/Ir/Direct.vuna"
let v_directUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (u : Vuna_dIr_dModel.t_IrUnit) -> (let unitPairs = ((B_dData_dList.v_concatMap v_effPairsOfGroup) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let eff2 = ((v_effWithUnit eff) unitPairs) in { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = ((B_dData_dList.v_concatMap (v_directGroup eff2)) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups); Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
