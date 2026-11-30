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
  | Vuna_dIr_dModel.C_Ir_IrRecord (dtb__49, dtb__50, dtb__51) -> (((v_usesFields (fuel - 1)) b) dtb__51)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__52, dtb__53, dtb__54, dtb__55) -> (((v_usesList (fuel - 1)) b) dtb__55)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__56) -> 0
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__57) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__57) then 1 else 0)
  | _ -> failwith "DT: impossible branch"
))))
# 75 "Vuna/Ir/Direct.vuna"
and v_usesList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> ((((v_usesFuel (fuel - 1)) b) dtb__58) + (((v_usesList (fuel - 1)) b) dtb__59))
  | _ -> failwith "DT: impossible branch"
)))
# 84 "Vuna/Ir/Direct.vuna"
and v_usesFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> ((((v_usesFuel (fuel - 1)) b) (B_dData_dPair.v_secondOf dtb__60)) + (((v_usesFields (fuel - 1)) b) dtb__61))
  | _ -> failwith "DT: impossible branch"
)))
# 93 "Vuna/Ir/Direct.vuna"
and v_usesAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> ((((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__62)) + (((v_usesAlts (fuel - 1)) b) dtb__63))
  | _ -> failwith "DT: impossible branch"
)))
# 102 "Vuna/Ir/Direct.vuna"
and v_usesAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__64))
  | _ -> failwith "DT: impossible branch"
)))

# 26 "Vuna/Ir/Direct.vuna"
let v_usesOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) (ir : Vuna_dIr_dModel.t_Ir) -> (((v_usesFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) ir))

# 114 "Vuna/Ir/Direct.vuna"
let rec v_substFuel = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut4 = ir in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__65, dtb__66, dtb__67) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__68, dtb__69, dtb__70, dtb__71, dtb__72) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__68, dtb__69, dtb__70, dtb__71, ((((v_substFuel (fuel - 1)) b) arg) dtb__72)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__73) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_substList (fuel - 1)) b) arg) dtb__73)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_substFuel (fuel - 1)) b) arg) dtb__74), dtb__75, ((((v_substAltM (fuel - 1)) b) arg) dtb__76), ((((v_substAltM (fuel - 1)) b) arg) dtb__77), ((((v_substAltM (fuel - 1)) b) arg) dtb__78)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__79, dtb__80, dtb__81, dtb__82) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__79, dtb__80, ((((v_substFuel (fuel - 1)) b) arg) dtb__81), ((((v_substAlts (fuel - 1)) b) arg) dtb__82)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__83, dtb__84, dtb__85) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_substFuel (fuel - 1)) b) arg) dtb__83), ((((v_substFuel (fuel - 1)) b) arg) dtb__84), ((((v_substFuel (fuel - 1)) b) arg) dtb__85)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__86) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_substFuel (fuel - 1)) b) arg) dtb__86)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__87, dtb__88, dtb__89) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__87, ((((v_substFuel (fuel - 1)) b) arg) dtb__88), ((((v_substFuel (fuel - 1)) b) arg) dtb__89)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__90, dtb__91, dtb__92) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__90, dtb__91, ((((v_substFuel (fuel - 1)) b) arg) dtb__92)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__93, dtb__94, dtb__95) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__93, ((((v_substFuel (fuel - 1)) b) arg) dtb__94), ((((v_substFuel (fuel - 1)) b) arg) dtb__95)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__96) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__97) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__98) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__99) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__100, dtb__101, dtb__102) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__100, dtb__101, ((((v_substFuel (fuel - 1)) b) arg) dtb__102)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__103, dtb__104) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__103, ((((v_substList (fuel - 1)) b) arg) dtb__104)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__105) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__106, dtb__107, dtb__108, dtb__109) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_substFuel (fuel - 1)) b) arg) dtb__106), dtb__107, ((((v_substFields (fuel - 1)) b) arg) dtb__108), dtb__109))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__110, dtb__111, dtb__112, dtb__113) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_substFuel (fuel - 1)) b) arg) dtb__110), dtb__111, dtb__112, dtb__113))
  | Vuna_dIr_dModel.C_Ir_IrRecord (dtb__114, dtb__115, dtb__116) -> (Vuna_dIr_dModel.C_Ir_IrRecord (dtb__114, dtb__115, ((((v_substFields (fuel - 1)) b) arg) dtb__116)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__117, dtb__118, dtb__119, dtb__120) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__117, dtb__118, dtb__119, ((((v_substList (fuel - 1)) b) arg) dtb__120)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__121) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__122) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__122) then arg else ir)
  | _ -> failwith "DT: impossible branch"
))))
# 160 "Vuna/Ir/Direct.vuna"
and v_substList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (B_dData_dList.C_List__x58__x58_ (((((v_substFuel (fuel - 1)) b) arg) dtb__123), ((((v_substList (fuel - 1)) b) arg) dtb__124)))
  | _ -> failwith "DT: impossible branch"
)))
# 169 "Vuna/Ir/Direct.vuna"
and v_substFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__125); B_dData_dPair.f_Pair_second = ((((v_substFuel (fuel - 1)) b) arg) (B_dData_dPair.v_secondOf dtb__125)) }, ((((v_substFields (fuel - 1)) b) arg) dtb__126)))
  | _ -> failwith "DT: impossible branch"
)))
# 178 "Vuna/Ir/Direct.vuna"
and v_substAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__127, dtb__128) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__127).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__127).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__127).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_substAlts (fuel - 1)) b) arg) dtb__128)))
  | _ -> failwith "DT: impossible branch"
)))
# 187 "Vuna/Ir/Direct.vuna"
and v_substAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__129).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__129).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__129).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 111 "Vuna/Ir/Direct.vuna"
let v_substIr = (fun (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_substFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) arg) ir))

# 196 "Vuna/Ir/Direct.vuna"
let v_binderSafeName = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((b).Vuna_dIr_dModel.f_IrBinder_irBinderId < 0) then ("dtb__n" ^ (string_of_int (0 - (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))) else ("dtb__" ^ (string_of_int (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))))

# 203 "Vuna/Ir/Direct.vuna"
let v_safeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ((v_binderSafeName b))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy })

# 206 "Vuna/Ir/Direct.vuna"
let v_sameIr = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__130) -> ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__130)
  | _ -> false
))

# 210 "Vuna/Ir/Direct.vuna"
let v_isEffThunk = (fun (fam : string) (ctor : string) -> (if (fam = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false))

# 213 "Vuna/Ir/Direct.vuna"
let v_effFieldOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__131, dtb__132, dtb__133, dtb__134) -> (match dtb__134 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (match dtb__136 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__131) dtb__132) then (B_dData_dMaybe.C_Maybe_Just (dtb__135)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 222 "Vuna/Ir/Direct.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, dtb__137))) dtb__138)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Ir/Direct.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__139, dtb__140) -> (1 + (v_listLen dtb__140))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Ir/Direct.vuna"
let rec v_flattenCall = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__141, dtb__142, dtb__143) -> (match (v_flattenCall dtb__142) with
  | { B_dData_dPair.f_Pair_first = dtb__144; B_dData_dPair.f_Pair_second = dtb__145 } -> { B_dData_dPair.f_Pair_first = dtb__144; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__145) (B_dData_dList.C_List__x58__x58_ (dtb__143, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 236 "Vuna/Ir/Direct.vuna"
let v_directCallOf = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_flattenCall action) in (match nd_uscrut3 with
  | { B_dData_dPair.f_Pair_first = dtb__146; B_dData_dPair.f_Pair_second = dtb__147 } -> (match dtb__146 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__148) -> (match (eff dtb__148) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (if (if (dtb__149 > 0) then ((v_listLen dtb__147) = dtb__149) else false) then (B_dData_dMaybe.C_Maybe_Just (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal ((dtb__148 ^ "__direct")))) ((B_dData_dList.v_append dtb__147) (B_dData_dList.C_List__x58__x58_ (token, B_dData_dList.C_List_Nil)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 249 "Vuna/Ir/Direct.vuna"
let v_applyToken = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (match (((v_directCallOf eff) action) token) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> dtb__150
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Ir/Direct.vuna"
let v_applyCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__151, dtb__152, dtb__153) -> (match dtb__151 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (match dtb__155 with
  | B_dData_dList.C_List_Nil -> (let v2 = (v_safeBinder dtb__154) in (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (v2, B_dData_dList.C_List_Nil)), mc1, (((v_substIr dtb__154) (Vuna_dIr_dModel.C_Ir_IrVar (v2))) dtb__153))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
))

# 255 "Vuna/Ir/Direct.vuna"
let rec v_runAction = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)) else (let nd_uscrut4 = action in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__156, dtb__157, dtb__158) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> ((((v_runAction eff) (fuel - 1)) dtb__159) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> ((((v_runAction eff) (fuel - 1)) dtb__165) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__166) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> ((((v_runAction eff) (fuel - 1)) dtb__167) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__168, dtb__169, ((((v_runAltM eff) (fuel - 1)) dtb__170) token), ((((v_runAltM eff) (fuel - 1)) dtb__171) token), ((((v_runAltM eff) (fuel - 1)) dtb__172) token)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__173, dtb__174, dtb__175, dtb__176) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__173, dtb__174, dtb__175, ((((v_runAlt eff) (fuel - 1)) dtb__176) token)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__177, dtb__178, dtb__179) -> (Vuna_dIr_dModel.C_Ir_IrIf (dtb__177, ((((v_runAction eff) (fuel - 1)) dtb__178) token), ((((v_runAction eff) (fuel - 1)) dtb__179) token)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__180) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> ((((v_runAction eff) (fuel - 1)) dtb__181) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__182, dtb__183, dtb__184) -> (match dtb__183 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__185, dtb__186, dtb__187) -> (match dtb__185 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (match dtb__189 with
  | B_dData_dList.C_List_Nil -> (let b2 = (v_safeBinder dtb__188) in ((((v_runAction eff) (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (b2, B_dData_dList.C_List_Nil)), dtb__184, (((v_substIr dtb__188) (Vuna_dIr_dModel.C_Ir_IrVar (b2))) dtb__187)))) token))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> ((((v_runAction eff) (fuel - 1)) dtb__190) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> ((((v_runAction eff) (fuel - 1)) dtb__191) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> ((((v_runAction eff) (fuel - 1)) dtb__192) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__193, dtb__194, dtb__195) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> ((((v_runAction eff) (fuel - 1)) dtb__196) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__197, dtb__198, dtb__199) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__197, dtb__198, ((((v_runAction eff) (fuel - 1)) dtb__199) token)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__200) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> ((((v_runAction eff) (fuel - 1)) dtb__201) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__202) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> ((((v_runAction eff) (fuel - 1)) dtb__203) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__204) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> ((((v_runAction eff) (fuel - 1)) dtb__205) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__206) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> ((((v_runAction eff) (fuel - 1)) dtb__207) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__208, dtb__209, dtb__210) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__208, dtb__209, ((((v_runAction eff) (fuel - 1)) dtb__210) token)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__211, dtb__212) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> ((((v_runAction eff) (fuel - 1)) dtb__213) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__214) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> ((((v_runAction eff) (fuel - 1)) dtb__215) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__216, dtb__217, dtb__218, dtb__219) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> ((((v_runAction eff) (fuel - 1)) dtb__220) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__221, dtb__222, dtb__223, dtb__224) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> ((((v_runAction eff) (fuel - 1)) dtb__225) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecord (dtb__226, dtb__227, dtb__228) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> ((((v_runAction eff) (fuel - 1)) dtb__229) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__230, dtb__231, dtb__232, dtb__233) -> (match dtb__233 with
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (match dtb__234 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__236, dtb__237, dtb__238) -> (match dtb__236 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (match dtb__240 with
  | B_dData_dList.C_List_Nil -> (match dtb__235 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__230) dtb__231) then (((v_substIr dtb__239) token) dtb__238) else (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> ((((v_runAction eff) (fuel - 1)) dtb__241) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> ((((v_runAction eff) (fuel - 1)) dtb__242) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> ((((v_runAction eff) (fuel - 1)) dtb__243) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> ((((v_runAction eff) (fuel - 1)) dtb__244) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> ((((v_runAction eff) (fuel - 1)) dtb__245) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__246) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> ((((v_runAction eff) (fuel - 1)) dtb__247) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__248) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> ((((v_runAction eff) (fuel - 1)) dtb__249) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
# 364 "Vuna/Ir/Direct.vuna"
and v_runAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__250).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__250).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__250).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }))
  | _ -> failwith "DT: impossible branch"
)))
# 373 "Vuna/Ir/Direct.vuna"
and v_runAlt = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__251, dtb__252) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__251).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__251).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__251).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }, ((((v_runAlt eff) (fuel - 1)) dtb__252) token)))
  | _ -> failwith "DT: impossible branch"
)))
# 391 "Vuna/Ir/Direct.vuna"
and v_matchBind = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__253, dtb__254, dtb__255) -> (match dtb__254 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__256, dtb__257, dtb__258) -> (match dtb__257 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__259, dtb__260, dtb__261) -> (match dtb__259 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (match dtb__263 with
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> (match dtb__265 with
  | B_dData_dList.C_List_Nil -> (match dtb__261 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__266, dtb__267, dtb__268, dtb__269) -> (match dtb__269 with
  | B_dData_dList.C_List__x58__x58_ (dtb__270, dtb__271) -> (match dtb__270 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__272, dtb__273, dtb__274) -> (match dtb__272 with
  | B_dData_dList.C_List__x58__x58_ (dtb__275, dtb__276) -> (match dtb__276 with
  | B_dData_dList.C_List_Nil -> (match dtb__271 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__266) dtb__267) then (let nd_uscrut35 = dtb__274 in (match nd_uscrut35 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__277, dtb__278, dtb__279, dtb__280) -> (match dtb__279 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__281) -> (match dtb__280 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (match dtb__283 with
  | B_dData_dList.C_List_Nil -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__262) dtb__281) then (let nd_uscrut45 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__282) in (match nd_uscrut45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (match dtb__285 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut50 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__282) in (match nd_uscrut50 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__286, dtb__287, dtb__288, dtb__289) -> (match dtb__288 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__290, dtb__291, dtb__292) -> (match dtb__291 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__293) -> (match dtb__292 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__294, dtb__295, dtb__296) -> (match dtb__295 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__297) -> (match dtb__296 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__298) -> (match dtb__289 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__300 with
  | B_dData_dList.C_List_Nil -> (if (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__264) dtb__293) then ((Vuna_dIr_dModel.v_sameBinderId dtb__284) dtb__297) else false) then ((Vuna_dIr_dModel.v_sameBinderId dtb__275) dtb__298) else false) then (let nd_uscrut68 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__299) in (match nd_uscrut68 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__302 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut73 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__299) in (match nd_uscrut73 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__303, dtb__304, dtb__305) -> (match dtb__304 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__306) -> (match dtb__305 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__307) -> (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__301) dtb__306) then ((Vuna_dIr_dModel.v_sameBinderId dtb__275) dtb__307) else false) then (B_dData_dMaybe.C_Maybe_Just (((((((((v_fuse eff) fuel) dtb__258) dtb__255) dtb__266) dtb__267) dtb__275) dtb__284))) else B_dData_dMaybe.C_Maybe_Nothing)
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
# 424 "Vuna/Ir/Direct.vuna"
and v_fuse = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (eAct : Vuna_dIr_dModel.t_Ir) (kAct : Vuna_dIr_dModel.t_Ir) (fam : string) (ctor : string) (u : Vuna_dIr_dModel.t_IrBinder) (a : Vuna_dIr_dModel.t_IrBinder) -> (let u2 = (v_safeBinder u) in (let a2 = (v_safeBinder a) in (let direct = (((v_directCallOf eff) eAct) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let arg = (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__310) -> dtb__310
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrVar (a2)), (Vuna_dIr_dModel.C_Ir_IrVar (u2))))
  | _ -> failwith "DT: impossible branch"
) in (let applied = ((v_applyCont kAct) arg) in (let body = ((((v_runAction eff) (fuel - 1)) applied) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let caseBody = (match (v_effFieldOf eAct) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__308) -> (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)), dtb__308, body))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> body
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrCase (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, eAct, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dPair.f_Pair_second = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = body }, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, B_dData_dMaybe.C_Maybe_Nothing, (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (u2, B_dData_dList.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, caseBody)), B_dData_dList.C_List_Nil))))))))))))

# 449 "Vuna/Ir/Direct.vuna"
let rec v_directIr = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match (((v_matchBind eff) fuel) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (((v_directIr eff) (fuel - 1)) dtb__311)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ir1 = (((v_directChildren eff) (fuel - 1)) ir) in ir1)
  | _ -> failwith "DT: impossible branch"
)))
# 461 "Vuna/Ir/Direct.vuna"
and v_directChildren = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__312, dtb__313, dtb__314) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__315, dtb__316, dtb__317, dtb__318, dtb__319) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__315, dtb__316, dtb__317, dtb__318, (((v_directIr eff) (fuel - 1)) dtb__319)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__320) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_directList eff) (fuel - 1)) dtb__320)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__321, dtb__322, dtb__323, dtb__324, dtb__325) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_directIr eff) (fuel - 1)) dtb__321), dtb__322, (((v_directAltM eff) (fuel - 1)) dtb__323), (((v_directAltM eff) (fuel - 1)) dtb__324), (((v_directAltM eff) (fuel - 1)) dtb__325)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__326, dtb__327, dtb__328, dtb__329) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__326, dtb__327, (((v_directIr eff) (fuel - 1)) dtb__328), (((v_directAlts eff) (fuel - 1)) dtb__329)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__330, dtb__331, dtb__332) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_directIr eff) (fuel - 1)) dtb__330), (((v_directIr eff) (fuel - 1)) dtb__331), (((v_directIr eff) (fuel - 1)) dtb__332)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__333) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_directIr eff) (fuel - 1)) dtb__333)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__334, dtb__335, dtb__336) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__334, (((v_directIr eff) (fuel - 1)) dtb__335), (((v_directIr eff) (fuel - 1)) dtb__336)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__337, dtb__338, dtb__339) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__337, dtb__338, (((v_directIr eff) (fuel - 1)) dtb__339)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__340, dtb__341, dtb__342) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__340, (((v_directIr eff) (fuel - 1)) dtb__341), (((v_directIr eff) (fuel - 1)) dtb__342)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__343) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__344) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__345) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__346) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__347, dtb__348, dtb__349) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__347, dtb__348, (((v_directIr eff) (fuel - 1)) dtb__349)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__350, dtb__351) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__350, (((v_directList eff) (fuel - 1)) dtb__351)))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__352) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__353, dtb__354, dtb__355, dtb__356) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_directIr eff) (fuel - 1)) dtb__353), dtb__354, (((v_directFields eff) (fuel - 1)) dtb__355), dtb__356))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__357, dtb__358, dtb__359, dtb__360) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_directIr eff) (fuel - 1)) dtb__357), dtb__358, dtb__359, dtb__360))
  | Vuna_dIr_dModel.C_Ir_IrRecord (dtb__361, dtb__362, dtb__363) -> (Vuna_dIr_dModel.C_Ir_IrRecord (dtb__361, dtb__362, (((v_directFields eff) (fuel - 1)) dtb__363)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__364, dtb__365, dtb__366, dtb__367) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__364, dtb__365, dtb__366, (((v_directList eff) (fuel - 1)) dtb__367)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__368) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__369) -> ir
  | _ -> failwith "DT: impossible branch"
))))
# 506 "Vuna/Ir/Direct.vuna"
and v_directList = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__370, dtb__371) -> (B_dData_dList.C_List__x58__x58_ ((((v_directIr eff) (fuel - 1)) dtb__370), (((v_directList eff) (fuel - 1)) dtb__371)))
  | _ -> failwith "DT: impossible branch"
)))
# 515 "Vuna/Ir/Direct.vuna"
and v_directFields = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__372, dtb__373) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__372); B_dData_dPair.f_Pair_second = (((v_directIr eff) (fuel - 1)) (B_dData_dPair.v_secondOf dtb__372)) }, (((v_directFields eff) (fuel - 1)) dtb__373)))
  | _ -> failwith "DT: impossible branch"
)))
# 524 "Vuna/Ir/Direct.vuna"
and v_directAlts = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__374).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__374).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__374).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_directAlts eff) (fuel - 1)) dtb__375)))
  | _ -> failwith "DT: impossible branch"
)))
# 533 "Vuna/Ir/Direct.vuna"
and v_directAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__376).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__376).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__376).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 597 "Vuna/Ir/Direct.vuna"
let rec v_renameAll = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (((v_renameAll dtb__378) dtb__380) (((v_substIr dtb__377) (Vuna_dIr_dModel.C_Ir_IrVar (dtb__379))) mc2))
  | _ -> mc2
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Ir/Direct.vuna"
let rec v_safeIr = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut2 = ir in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__381, dtb__382, dtb__383) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__384, dtb__385, dtb__386, dtb__387, dtb__388) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__384, dtb__385, dtb__386, dtb__387, ((v_safeIr (fuel - 1)) dtb__388)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__389) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_safeList (fuel - 1)) dtb__389)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__390, dtb__391, dtb__392, dtb__393, dtb__394) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_safeIr (fuel - 1)) dtb__390), dtb__391, ((v_safeAltM (fuel - 1)) dtb__392), ((v_safeAltM (fuel - 1)) dtb__393), ((v_safeAltM (fuel - 1)) dtb__394)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__395, dtb__396, dtb__397, dtb__398) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__395, dtb__396, ((v_safeIr (fuel - 1)) dtb__397), ((v_safeAlts (fuel - 1)) dtb__398)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__399, dtb__400, dtb__401) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_safeIr (fuel - 1)) dtb__399), ((v_safeIr (fuel - 1)) dtb__400), ((v_safeIr (fuel - 1)) dtb__401)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__402) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_safeIr (fuel - 1)) dtb__402)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__403, dtb__404, dtb__405) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__403, ((v_safeIr (fuel - 1)) dtb__404), ((v_safeIr (fuel - 1)) dtb__405)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__406, dtb__407, dtb__408) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__406) in (let body2 = (((v_renameAll dtb__406) bs2) dtb__408) in (Vuna_dIr_dModel.C_Ir_IrLam (bs2, dtb__407, ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__409, dtb__410, dtb__411) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__409) in (let body2 = (((v_renameAll dtb__409) bs2) dtb__411) in (Vuna_dIr_dModel.C_Ir_IrLet (bs2, ((v_safeIr (fuel - 1)) dtb__410), ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__412) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__413) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__414) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__415) -> ir
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__416, dtb__417, dtb__418) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__416, dtb__417, ((v_safeIr (fuel - 1)) dtb__418)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__419, dtb__420) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__421) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__422, dtb__423, dtb__424, dtb__425) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_safeIr (fuel - 1)) dtb__422), dtb__423, ((v_safeFields (fuel - 1)) dtb__424), dtb__425))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__426, dtb__427, dtb__428, dtb__429) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_safeIr (fuel - 1)) dtb__426), dtb__427, dtb__428, dtb__429))
  | Vuna_dIr_dModel.C_Ir_IrRecord (dtb__430, dtb__431, dtb__432) -> (Vuna_dIr_dModel.C_Ir_IrRecord (dtb__430, dtb__431, ((v_safeFields (fuel - 1)) dtb__432)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__433, dtb__434, dtb__435, dtb__436) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__433, dtb__434, dtb__435, ((v_safeList (fuel - 1)) dtb__436)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__437) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__438) -> ir
  | _ -> failwith "DT: impossible branch"
))))
# 602 "Vuna/Ir/Direct.vuna"
and v_safeList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__439, dtb__440) -> (B_dData_dList.C_List__x58__x58_ (((v_safeIr (fuel - 1)) dtb__439), ((v_safeList (fuel - 1)) dtb__440)))
  | _ -> failwith "DT: impossible branch"
)))
# 611 "Vuna/Ir/Direct.vuna"
and v_safeFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__441, dtb__442) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__441); B_dData_dPair.f_Pair_second = ((v_safeIr (fuel - 1)) (B_dData_dPair.v_secondOf dtb__441)) }, ((v_safeFields (fuel - 1)) dtb__442)))
  | _ -> failwith "DT: impossible branch"
)))
# 620 "Vuna/Ir/Direct.vuna"
and v_safeAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__444) -> (B_dData_dList.C_List__x58__x58_ (((v_safeAlt (fuel - 1)) dtb__443), ((v_safeAlts (fuel - 1)) dtb__444)))
  | _ -> failwith "DT: impossible branch"
)))
# 629 "Vuna/Ir/Direct.vuna"
and v_safeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (B_dData_dMaybe.C_Maybe_Just (((v_safeAlt (fuel - 1)) dtb__445)))
  | _ -> failwith "DT: impossible branch"
)))
# 638 "Vuna/Ir/Direct.vuna"
and v_safeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (let bs = (a).Vuna_dIr_dModel.f_IrAlt_irAltBinders in (let bs2 = ((B_dData_dList.v_map v_safeBinder) bs) in (let body2 = (((v_renameAll bs) bs2) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (a).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = bs2; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_safeIr (fuel - 1)) body2) }))))

# 654 "Vuna/Ir/Direct.vuna"
let rec v_irTyPeel = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__446, dtb__447) -> (if (dtb__446 = Vuna_dIr_dModel.v_irEffTypeName) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__448, dtb__449) -> ((v_irTyPeel (mc0 + 1)) dtb__449)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 650 "Vuna/Ir/Direct.vuna"
let v_irTyEffArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__450) -> ((v_irTyPeel 0) dtb__450)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 659 "Vuna/Ir/Direct.vuna"
let v_effPairOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (v_irTyEffArity (Vuna_dIr_dModel.v_irDefTy d)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__451) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Vuna_dIr_dModel.v_irDefName d); B_dData_dPair.f_Pair_second = dtb__451 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Ir/Direct.vuna"
let[@tail_mod_cons] rec v_effPairsOfDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> (match (v_effPairOfDef dtb__452) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__454) -> (B_dData_dList.C_List__x58__x58_ (dtb__454, (v_effPairsOfDefs dtb__453)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_effPairsOfDefs dtb__453)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 672 "Vuna/Ir/Direct.vuna"
let v_effPairsOfGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (v_effPairsOfDefs (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs))

# 681 "Vuna/Ir/Direct.vuna"
let rec v_effArityLookup = (fun (mc0 : string) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__455, dtb__456) -> (match dtb__455 with
  | { B_dData_dPair.f_Pair_first = dtb__457; B_dData_dPair.f_Pair_second = dtb__458 } -> (if (dtb__457 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__458)) else ((v_effArityLookup mc0) dtb__456))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vuna/Ir/Direct.vuna"
let v_effWithUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (pairs : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (n : string) -> (match (eff n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__459) -> (B_dData_dMaybe.C_Maybe_Just (dtb__459))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityLookup n) pairs)
  | _ -> failwith "DT: impossible branch"
))

# 687 "Vuna/Ir/Direct.vuna"
let v_etaTwin = (fun (n : string) (ar0 : int) (u : Vuna_dIr_dModel.t_IrBinder) -> (let xs = ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (2200000000 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("__eta" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) ar0)) in (let argVars = ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (x)))) xs) in (let action = ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (n))) argVars) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), (Vuna_dIr_dModel.C_Ir_IrVar (u))))))))))

# 700 "Vuna/Ir/Direct.vuna"
let rec v_anyHasEff = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__460, dtb__461) -> (if ((v_hasEffNode (fuel - 1)) dtb__460) then true else ((v_anyHasEff (fuel - 1)) dtb__461))
  | _ -> failwith "DT: impossible branch"
)))
# 709 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> ((v_hasEffNode (fuel - 1)) (B_dData_dPair.v_secondOf p)))
# 712 "Vuna/Ir/Direct.vuna"
and v_anyHasEffField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match fs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> (if ((v_hasEffNodeField (fuel - 1)) dtb__462) then true else ((v_anyHasEffField (fuel - 1)) dtb__463))
  | _ -> failwith "DT: impossible branch"
)))
# 721 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> ((v_hasEffNode (fuel - 1)) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 724 "Vuna/Ir/Direct.vuna"
and v_anyHasEffAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__464, dtb__465) -> (if ((v_hasEffNodeAlt (fuel - 1)) dtb__464) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__465))
  | _ -> failwith "DT: impossible branch"
)))
# 733 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__466) -> ((v_hasEffNodeAlt (fuel - 1)) dtb__466)
  | _ -> failwith "DT: impossible branch"
)))
# 742 "Vuna/Ir/Direct.vuna"
and v_hasEffNode = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (let nd_uscrut2 = ir in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__467) -> ((v_anyHasEff (fuel - 1)) dtb__467)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__468, dtb__469, dtb__470, dtb__471, dtb__472) -> (if (if (if ((v_hasEffNode (fuel - 1)) dtb__468) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__470)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__471)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__472))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__473, dtb__474, dtb__475, dtb__476) -> (if ((v_hasEffNode (fuel - 1)) dtb__475) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__476))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__477, dtb__478, dtb__479) -> (if (if ((v_hasEffNode (fuel - 1)) dtb__477) then true else ((v_hasEffNode (fuel - 1)) dtb__478)) then true else ((v_hasEffNode (fuel - 1)) dtb__479))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__480) -> ((v_hasEffNode (fuel - 1)) dtb__480)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__481, dtb__482, dtb__483) -> (if ((v_hasEffNode (fuel - 1)) dtb__482) then true else ((v_hasEffNode (fuel - 1)) dtb__483))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__484, dtb__485, dtb__486) -> ((v_hasEffNode (fuel - 1)) dtb__486)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__487, dtb__488, dtb__489) -> (if ((v_hasEffNode (fuel - 1)) dtb__488) then true else ((v_hasEffNode (fuel - 1)) dtb__489))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__490) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__491) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__492) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__493) -> false
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__494, dtb__495, dtb__496) -> ((v_hasEffNode (fuel - 1)) dtb__496)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__497, dtb__498) -> ((v_anyHasEff (fuel - 1)) dtb__498)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__499) -> false
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__500, dtb__501, dtb__502, dtb__503) -> (if ((v_hasEffNode (fuel - 1)) dtb__500) then true else ((v_anyHasEffField (fuel - 1)) dtb__502))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__504, dtb__505, dtb__506, dtb__507) -> ((v_hasEffNode (fuel - 1)) dtb__504)
  | Vuna_dIr_dModel.C_Ir_IrRecord (dtb__508, dtb__509, dtb__510) -> ((v_anyHasEffField (fuel - 1)) dtb__510)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__511, dtb__512, dtb__513, dtb__514) -> (if ((v_isEffThunk dtb__511) dtb__512) then true else ((v_anyHasEff (fuel - 1)) dtb__514))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__515) -> false
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__516) -> false
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__517, dtb__518, dtb__519) -> true
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__520, dtb__521, dtb__522, dtb__523, dtb__524) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 787 "Vuna/Ir/Direct.vuna"
let v_directOriginal = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__525, dtb__526, dtb__527, dtb__528, dtb__529, dtb__530, dtb__531, dtb__532) -> (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__529)))) dtb__529) in (let body2 = (if ((v_hasEffNode (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__529)))) dtb__529) then ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) body1) else body1) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__525, dtb__526, dtb__527, dtb__528, body2, dtb__530, dtb__531, dtb__532))))
  | _ -> mc1
))

# 800 "Vuna/Ir/Direct.vuna"
let v_directTwin = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__533, dtb__534, dtb__535, dtb__536, dtb__537, dtb__538, dtb__539, dtb__540) -> (match (mc0 dtb__533) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__541) -> (if (dtb__541 > 0) then (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__537)))) dtb__537) in (let u = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - 2100000000); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("__effTok")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (let twinBody = (match body1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__542, dtb__543, dtb__544) -> (if ((v_listLen dtb__542) = dtb__541) then (let b2 = ((((v_runAction mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__544)))) dtb__544) (Vuna_dIr_dModel.C_Ir_IrVar (u))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__542) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize b2)))) b2)))) else (((v_etaTwin dtb__533) dtb__541) u))
  | _ -> (((v_etaTwin dtb__533) dtb__541) u)
) in (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef ((dtb__533 ^ "__direct"), (dtb__541 + 1), dtb__535, dtb__536, twinBody, dtb__538, dtb__539, dtb__540)), B_dData_dList.C_List_Nil))))) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 827 "Vuna/Ir/Direct.vuna"
let v_directGroup = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (g : Vuna_dIr_dModel.t_IrGroup) -> (let originals = ((B_dData_dList.v_map (v_directOriginal eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (let twins = ((B_dData_dList.v_concatMap (v_directTwin eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (if (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec then (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = true; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_append originals) twins) }, B_dData_dList.C_List_Nil)) else (match twins with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, B_dData_dList.C_List_Nil))
  | _ -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = twins }, B_dData_dList.C_List_Nil))))
)))))

# 839 "Vuna/Ir/Direct.vuna"
let v_directUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (u : Vuna_dIr_dModel.t_IrUnit) -> (let unitPairs = ((B_dData_dList.v_concatMap v_effPairsOfGroup) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let eff2 = ((v_effWithUnit eff) unitPairs) in { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = ((B_dData_dList.v_concatMap (v_directGroup eff2)) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups); Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
