open Vuna_runtime
# 23 "Vuna/Ir/Direct.vuna"
let rec v_usesFuel = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then 0 else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__0) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__0) then 1 else 0)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1, dtb__2, dtb__3, dtb__4) -> (((v_usesList (fuel - 1)) b) dtb__4)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__5, dtb__6, dtb__7, dtb__8) -> (((v_usesFuel (fuel - 1)) b) dtb__5)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__9, dtb__10, dtb__11, dtb__12) -> ((((v_usesFuel (fuel - 1)) b) dtb__9) + (((v_usesFields (fuel - 1)) b) dtb__11))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__13, dtb__14) -> (((v_usesList (fuel - 1)) b) dtb__14)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__15, dtb__16, dtb__17) -> (((v_usesFuel (fuel - 1)) b) dtb__17)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__18, dtb__19, dtb__20) -> ((((v_usesFuel (fuel - 1)) b) dtb__19) + (((v_usesFuel (fuel - 1)) b) dtb__20))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__21, dtb__22, dtb__23) -> (((v_usesFuel (fuel - 1)) b) dtb__23)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__24, dtb__25, dtb__26) -> ((((v_usesFuel (fuel - 1)) b) dtb__25) + (((v_usesFuel (fuel - 1)) b) dtb__26))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__27) -> (((v_usesFuel (fuel - 1)) b) dtb__27)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__28, dtb__29, dtb__30) -> (((((v_usesFuel (fuel - 1)) b) dtb__28) + (((v_usesFuel (fuel - 1)) b) dtb__29)) + (((v_usesFuel (fuel - 1)) b) dtb__30))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__31, dtb__32, dtb__33, dtb__34) -> ((((v_usesFuel (fuel - 1)) b) dtb__33) + (((v_usesAlts (fuel - 1)) b) dtb__34))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__35, dtb__36, dtb__37, dtb__38, dtb__39) -> ((((((v_usesFuel (fuel - 1)) b) dtb__35) + (((v_usesAltM (fuel - 1)) b) dtb__37)) + (((v_usesAltM (fuel - 1)) b) dtb__38)) + (((v_usesAltM (fuel - 1)) b) dtb__39))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__40) -> (((v_usesList (fuel - 1)) b) dtb__40)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45) -> (((v_usesFuel (fuel - 1)) b) dtb__45)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__46) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__47) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__48) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__49) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__50) -> 0
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__51) -> 0
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__52, dtb__53, dtb__54) -> 0
  | _ -> failwith "DT: impossible branch"
)))
# 52 "Vuna/Ir/Direct.vuna"
and v_usesList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> ((((v_usesFuel (fuel - 1)) b) dtb__55) + (((v_usesList (fuel - 1)) b) dtb__56))
  | _ -> failwith "DT: impossible branch"
)))
# 61 "Vuna/Ir/Direct.vuna"
and v_usesFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> ((((v_usesFuel (fuel - 1)) b) (B_dData_dPair.v_secondOf dtb__57)) + (((v_usesFields (fuel - 1)) b) dtb__58))
  | _ -> failwith "DT: impossible branch"
)))
# 70 "Vuna/Ir/Direct.vuna"
and v_usesAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> ((((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__59)) + (((v_usesAlts (fuel - 1)) b) dtb__60))
  | _ -> failwith "DT: impossible branch"
)))
# 79 "Vuna/Ir/Direct.vuna"
and v_usesAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__61))
  | _ -> failwith "DT: impossible branch"
)))

# 91 "Vuna/Ir/Direct.vuna"
let rec v_substFuel = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__62) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__62) then arg else ir)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__63, dtb__64, dtb__65, dtb__66) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__63, dtb__64, dtb__65, ((((v_substList (fuel - 1)) b) arg) dtb__66)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__67, dtb__68, dtb__69, dtb__70) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_substFuel (fuel - 1)) b) arg) dtb__67), dtb__68, dtb__69, dtb__70))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__71, dtb__72, dtb__73, dtb__74) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_substFuel (fuel - 1)) b) arg) dtb__71), dtb__72, ((((v_substFields (fuel - 1)) b) arg) dtb__73), dtb__74))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__75, dtb__76) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__75, ((((v_substList (fuel - 1)) b) arg) dtb__76)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__77, dtb__78, dtb__79) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__77, dtb__78, ((((v_substFuel (fuel - 1)) b) arg) dtb__79)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__80, dtb__81, dtb__82) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__80, ((((v_substFuel (fuel - 1)) b) arg) dtb__81), ((((v_substFuel (fuel - 1)) b) arg) dtb__82)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__83, dtb__84, dtb__85) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__83, dtb__84, ((((v_substFuel (fuel - 1)) b) arg) dtb__85)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__86, dtb__87, dtb__88) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__86, ((((v_substFuel (fuel - 1)) b) arg) dtb__87), ((((v_substFuel (fuel - 1)) b) arg) dtb__88)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__89) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_substFuel (fuel - 1)) b) arg) dtb__89)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__90, dtb__91, dtb__92) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_substFuel (fuel - 1)) b) arg) dtb__90), ((((v_substFuel (fuel - 1)) b) arg) dtb__91), ((((v_substFuel (fuel - 1)) b) arg) dtb__92)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__93, dtb__94, dtb__95, dtb__96) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__93, dtb__94, ((((v_substFuel (fuel - 1)) b) arg) dtb__95), ((((v_substAlts (fuel - 1)) b) arg) dtb__96)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_substFuel (fuel - 1)) b) arg) dtb__97), dtb__98, ((((v_substAltM (fuel - 1)) b) arg) dtb__99), ((((v_substAltM (fuel - 1)) b) arg) dtb__100), ((((v_substAltM (fuel - 1)) b) arg) dtb__101)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__102) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_substList (fuel - 1)) b) arg) dtb__102)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__103, dtb__104, dtb__105, dtb__106, dtb__107) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__103, dtb__104, dtb__105, dtb__106, ((((v_substFuel (fuel - 1)) b) arg) dtb__107)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__108) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__109) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__110) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__111) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__112) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__113) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__114, dtb__115, dtb__116) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 120 "Vuna/Ir/Direct.vuna"
and v_substList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (B_dData_dList.C_List__x58__x58_ (((((v_substFuel (fuel - 1)) b) arg) dtb__117), ((((v_substList (fuel - 1)) b) arg) dtb__118)))
  | _ -> failwith "DT: impossible branch"
)))
# 129 "Vuna/Ir/Direct.vuna"
and v_substFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__119); B_dData_dPair.f_Pair_second = ((((v_substFuel (fuel - 1)) b) arg) (B_dData_dPair.v_secondOf dtb__119)) }, ((((v_substFields (fuel - 1)) b) arg) dtb__120)))
  | _ -> failwith "DT: impossible branch"
)))
# 138 "Vuna/Ir/Direct.vuna"
and v_substAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__121).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__121).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__121).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_substAlts (fuel - 1)) b) arg) dtb__122)))
  | _ -> failwith "DT: impossible branch"
)))
# 147 "Vuna/Ir/Direct.vuna"
and v_substAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__123).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__123).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__123).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 88 "Vuna/Ir/Direct.vuna"
let v_substIr = (fun (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_substFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) arg) ir))

# 156 "Vuna/Ir/Direct.vuna"
let v_binderSafeName = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((b).Vuna_dIr_dModel.f_IrBinder_irBinderId < 0) then ("dtb__n" ^ (string_of_int (0 - (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))) else ("dtb__" ^ (string_of_int (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))))

# 163 "Vuna/Ir/Direct.vuna"
let v_safeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ((v_binderSafeName b))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy })

# 166 "Vuna/Ir/Direct.vuna"
let v_isEffThunk = (fun (fam : string) (ctor : string) -> (if (fam = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false))

# 169 "Vuna/Ir/Direct.vuna"
let v_effFieldOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__124, dtb__125, dtb__126, dtb__127) -> (match dtb__127 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__129 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__124) dtb__125) then (B_dData_dMaybe.C_Maybe_Just (dtb__128)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 178 "Vuna/Ir/Direct.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, dtb__130))) dtb__131)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Ir/Direct.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (1 + (v_listLen dtb__133))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Ir/Direct.vuna"
let rec v_flattenCall = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__134, dtb__135, dtb__136) -> (match (v_flattenCall dtb__135) with
  | { B_dData_dPair.f_Pair_first = dtb__137; B_dData_dPair.f_Pair_second = dtb__138 } -> { B_dData_dPair.f_Pair_first = dtb__137; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__138) (B_dData_dList.C_List__x58__x58_ (dtb__136, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 192 "Vuna/Ir/Direct.vuna"
let v_directCallOf = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_flattenCall action) in (match nd_uscrut3 with
  | { B_dData_dPair.f_Pair_first = dtb__139; B_dData_dPair.f_Pair_second = dtb__140 } -> (match dtb__139 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__141) -> (match (eff dtb__141) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (if (if (dtb__142 > 0) then ((v_listLen dtb__140) = dtb__142) else false) then (B_dData_dMaybe.C_Maybe_Just (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal ((dtb__141 ^ "__direct")))) ((B_dData_dList.v_append dtb__140) (B_dData_dList.C_List__x58__x58_ (token, B_dData_dList.C_List_Nil)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 309 "Vuna/Ir/Direct.vuna"
let v_applyCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__143, dtb__144, dtb__145) -> (match dtb__143 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> (match dtb__147 with
  | B_dData_dList.C_List_Nil -> (let v2 = (v_safeBinder dtb__146) in (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (v2, B_dData_dList.C_List_Nil)), mc1, (((v_substIr dtb__146) (Vuna_dIr_dModel.C_Ir_IrVar (v2))) dtb__145))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
))

# 205 "Vuna/Ir/Direct.vuna"
let rec v_runAction = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)) else (let nd_uscrut4 = action in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__148, dtb__149, dtb__150) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> ((((v_runAction eff) (fuel - 1)) dtb__151) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> ((((v_runAction eff) (fuel - 1)) dtb__157) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__158) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> ((((v_runAction eff) (fuel - 1)) dtb__159) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__160) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> ((((v_runAction eff) (fuel - 1)) dtb__161) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__162, dtb__163, dtb__164) -> (match dtb__163 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__165, dtb__166, dtb__167) -> (match dtb__165 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (match dtb__169 with
  | B_dData_dList.C_List_Nil -> (let b2 = (v_safeBinder dtb__168) in ((((v_runAction eff) (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (b2, B_dData_dList.C_List_Nil)), dtb__164, (((v_substIr dtb__168) (Vuna_dIr_dModel.C_Ir_IrVar (b2))) dtb__167)))) token))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> ((((v_runAction eff) (fuel - 1)) dtb__170) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> ((((v_runAction eff) (fuel - 1)) dtb__171) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> ((((v_runAction eff) (fuel - 1)) dtb__172) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__173, dtb__174, dtb__175) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> ((((v_runAction eff) (fuel - 1)) dtb__176) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__177) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> ((((v_runAction eff) (fuel - 1)) dtb__178) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__179) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> ((((v_runAction eff) (fuel - 1)) dtb__180) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__181) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> ((((v_runAction eff) (fuel - 1)) dtb__182) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__183) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((((v_runAction eff) (fuel - 1)) dtb__184) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__185, dtb__186) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> ((((v_runAction eff) (fuel - 1)) dtb__187) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__188) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> ((((v_runAction eff) (fuel - 1)) dtb__189) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__190, dtb__191, dtb__192, dtb__193) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> ((((v_runAction eff) (fuel - 1)) dtb__194) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__195, dtb__196, dtb__197, dtb__198) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> ((((v_runAction eff) (fuel - 1)) dtb__199) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__200, dtb__201, dtb__202, dtb__203) -> (match dtb__203 with
  | B_dData_dList.C_List__x58__x58_ (dtb__204, dtb__205) -> (match dtb__204 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__206, dtb__207, dtb__208) -> (match dtb__206 with
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (match dtb__210 with
  | B_dData_dList.C_List_Nil -> (match dtb__205 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__200) dtb__201) then (((v_substIr dtb__209) token) dtb__208) else (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> ((((v_runAction eff) (fuel - 1)) dtb__211) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> ((((v_runAction eff) (fuel - 1)) dtb__212) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> ((((v_runAction eff) (fuel - 1)) dtb__213) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> ((((v_runAction eff) (fuel - 1)) dtb__214) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> ((((v_runAction eff) (fuel - 1)) dtb__215) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__216) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> ((((v_runAction eff) (fuel - 1)) dtb__217) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__218) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> ((((v_runAction eff) (fuel - 1)) dtb__219) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__220, dtb__221, dtb__222) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__220, dtb__221, ((((v_runAction eff) (fuel - 1)) dtb__222) token)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__223, dtb__224, ((((v_runAltM eff) (fuel - 1)) dtb__225) token), ((((v_runAltM eff) (fuel - 1)) dtb__226) token), ((((v_runAltM eff) (fuel - 1)) dtb__227) token)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__228, dtb__229, dtb__230, dtb__231) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__228, dtb__229, dtb__230, ((((v_runAlt eff) (fuel - 1)) dtb__231) token)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__232, dtb__233, dtb__234) -> (Vuna_dIr_dModel.C_Ir_IrIf (dtb__232, ((((v_runAction eff) (fuel - 1)) dtb__233) token), ((((v_runAction eff) (fuel - 1)) dtb__234) token)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__235, dtb__236, dtb__237) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__235, dtb__236, ((((v_runAction eff) (fuel - 1)) dtb__237) token)))
  | _ -> failwith "DT: impossible branch"
))))
# 290 "Vuna/Ir/Direct.vuna"
and v_runAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__238).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__238).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__238).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }))
  | _ -> failwith "DT: impossible branch"
)))
# 299 "Vuna/Ir/Direct.vuna"
and v_runAlt = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__239).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__239).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__239).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }, ((((v_runAlt eff) (fuel - 1)) dtb__240) token)))
  | _ -> failwith "DT: impossible branch"
)))
# 317 "Vuna/Ir/Direct.vuna"
and v_matchBind = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__241, dtb__242, dtb__243) -> (match dtb__242 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__244, dtb__245, dtb__246) -> (match dtb__245 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__247, dtb__248, dtb__249) -> (match dtb__247 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (match dtb__251 with
  | B_dData_dList.C_List__x58__x58_ (dtb__252, dtb__253) -> (match dtb__253 with
  | B_dData_dList.C_List_Nil -> (match dtb__249 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__254, dtb__255, dtb__256, dtb__257) -> (match dtb__257 with
  | B_dData_dList.C_List__x58__x58_ (dtb__258, dtb__259) -> (match dtb__258 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__260, dtb__261, dtb__262) -> (match dtb__260 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> (match dtb__264 with
  | B_dData_dList.C_List_Nil -> (match dtb__259 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__254) dtb__255) then (let nd_uscrut35 = dtb__262 in (match nd_uscrut35 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__265, dtb__266, dtb__267, dtb__268) -> (match dtb__267 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__269) -> (match dtb__268 with
  | B_dData_dList.C_List__x58__x58_ (dtb__270, dtb__271) -> (match dtb__271 with
  | B_dData_dList.C_List_Nil -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__250) dtb__269) then (let nd_uscrut45 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__270) in (match nd_uscrut45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__272, dtb__273) -> (match dtb__273 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut50 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__270) in (match nd_uscrut50 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__274, dtb__275, dtb__276, dtb__277) -> (match dtb__276 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__278, dtb__279, dtb__280) -> (match dtb__279 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__281) -> (match dtb__280 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__282, dtb__283, dtb__284) -> (match dtb__283 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__285) -> (match dtb__284 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__286) -> (match dtb__277 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (match dtb__288 with
  | B_dData_dList.C_List_Nil -> (if (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__252) dtb__281) then ((Vuna_dIr_dModel.v_sameBinderId dtb__272) dtb__285) else false) then ((Vuna_dIr_dModel.v_sameBinderId dtb__263) dtb__286) else false) then (let nd_uscrut68 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__287) in (match nd_uscrut68 with
  | B_dData_dList.C_List__x58__x58_ (dtb__289, dtb__290) -> (match dtb__290 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut73 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__287) in (match nd_uscrut73 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__291, dtb__292, dtb__293) -> (match dtb__292 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__294) -> (match dtb__293 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__295) -> (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__289) dtb__294) then ((Vuna_dIr_dModel.v_sameBinderId dtb__263) dtb__295) else false) then (B_dData_dMaybe.C_Maybe_Just (((((((((v_fuse eff) fuel) dtb__246) dtb__243) dtb__254) dtb__255) dtb__263) dtb__272))) else B_dData_dMaybe.C_Maybe_Nothing)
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
# 350 "Vuna/Ir/Direct.vuna"
and v_fuse = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (eAct : Vuna_dIr_dModel.t_Ir) (kAct : Vuna_dIr_dModel.t_Ir) (fam : string) (ctor : string) (u : Vuna_dIr_dModel.t_IrBinder) (a : Vuna_dIr_dModel.t_IrBinder) -> (let u2 = (v_safeBinder u) in (let a2 = (v_safeBinder a) in (let direct = (((v_directCallOf eff) eAct) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let arg = (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__298) -> dtb__298
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrVar (a2)), (Vuna_dIr_dModel.C_Ir_IrVar (u2))))
  | _ -> failwith "DT: impossible branch"
) in (let applied = ((v_applyCont kAct) arg) in (let body = ((((v_runAction eff) (fuel - 1)) applied) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let caseBody = (match (v_effFieldOf eAct) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__296) -> (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)), dtb__296, body))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__297) -> body
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrCase (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, eAct, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dPair.f_Pair_second = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = body }, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, B_dData_dMaybe.C_Maybe_Nothing, (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (u2, B_dData_dList.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, caseBody)), B_dData_dList.C_List_Nil))))))))))))

# 375 "Vuna/Ir/Direct.vuna"
let rec v_directIr = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match (((v_matchBind eff) fuel) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__299) -> (((v_directIr eff) (fuel - 1)) dtb__299)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ir1 = (((v_directChildren eff) (fuel - 1)) ir) in ir1)
  | _ -> failwith "DT: impossible branch"
)))
# 387 "Vuna/Ir/Direct.vuna"
and v_directChildren = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__300, dtb__301, dtb__302, dtb__303) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__300, dtb__301, dtb__302, (((v_directList eff) (fuel - 1)) dtb__303)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__304, dtb__305, dtb__306, dtb__307) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_directIr eff) (fuel - 1)) dtb__304), dtb__305, dtb__306, dtb__307))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__308, dtb__309, dtb__310, dtb__311) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_directIr eff) (fuel - 1)) dtb__308), dtb__309, (((v_directFields eff) (fuel - 1)) dtb__310), dtb__311))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__312, dtb__313) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__312, (((v_directList eff) (fuel - 1)) dtb__313)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__314, dtb__315, dtb__316) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__314, dtb__315, (((v_directIr eff) (fuel - 1)) dtb__316)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__317, dtb__318, dtb__319) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__317, (((v_directIr eff) (fuel - 1)) dtb__318), (((v_directIr eff) (fuel - 1)) dtb__319)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__320, dtb__321, dtb__322) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__320, dtb__321, (((v_directIr eff) (fuel - 1)) dtb__322)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__323, dtb__324, dtb__325) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__323, (((v_directIr eff) (fuel - 1)) dtb__324), (((v_directIr eff) (fuel - 1)) dtb__325)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__326) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_directIr eff) (fuel - 1)) dtb__326)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__327, dtb__328, dtb__329) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_directIr eff) (fuel - 1)) dtb__327), (((v_directIr eff) (fuel - 1)) dtb__328), (((v_directIr eff) (fuel - 1)) dtb__329)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__330, dtb__331, dtb__332, dtb__333) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__330, dtb__331, (((v_directIr eff) (fuel - 1)) dtb__332), (((v_directAlts eff) (fuel - 1)) dtb__333)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__334, dtb__335, dtb__336, dtb__337, dtb__338) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_directIr eff) (fuel - 1)) dtb__334), dtb__335, (((v_directAltM eff) (fuel - 1)) dtb__336), (((v_directAltM eff) (fuel - 1)) dtb__337), (((v_directAltM eff) (fuel - 1)) dtb__338)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__339) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_directList eff) (fuel - 1)) dtb__339)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__340, dtb__341, dtb__342, dtb__343, (((v_directIr eff) (fuel - 1)) dtb__344)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__345) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__346) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__347) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__348) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__349) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__350) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__351) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__352, dtb__353, dtb__354) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 416 "Vuna/Ir/Direct.vuna"
and v_directList = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__355, dtb__356) -> (B_dData_dList.C_List__x58__x58_ ((((v_directIr eff) (fuel - 1)) dtb__355), (((v_directList eff) (fuel - 1)) dtb__356)))
  | _ -> failwith "DT: impossible branch"
)))
# 425 "Vuna/Ir/Direct.vuna"
and v_directFields = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__357, dtb__358) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__357); B_dData_dPair.f_Pair_second = (((v_directIr eff) (fuel - 1)) (B_dData_dPair.v_secondOf dtb__357)) }, (((v_directFields eff) (fuel - 1)) dtb__358)))
  | _ -> failwith "DT: impossible branch"
)))
# 434 "Vuna/Ir/Direct.vuna"
and v_directAlts = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__359).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__359).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__359).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_directAlts eff) (fuel - 1)) dtb__360)))
  | _ -> failwith "DT: impossible branch"
)))
# 443 "Vuna/Ir/Direct.vuna"
and v_directAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__361) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__361).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__361).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__361).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 492 "Vuna/Ir/Direct.vuna"
let rec v_renameAll = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__362, dtb__363) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__364, dtb__365) -> (((v_renameAll dtb__363) dtb__365) (((v_substIr dtb__362) (Vuna_dIr_dModel.C_Ir_IrVar (dtb__364))) mc2))
  | _ -> mc2
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Ir/Direct.vuna"
let rec v_safeIr = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__366, dtb__367, dtb__368) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__366) in (let body2 = (((v_renameAll dtb__366) bs2) dtb__368) in (Vuna_dIr_dModel.C_Ir_IrLam (bs2, dtb__367, ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__369, dtb__370, dtb__371) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__369) in (let body2 = (((v_renameAll dtb__369) bs2) dtb__371) in (Vuna_dIr_dModel.C_Ir_IrLet (bs2, ((v_safeIr (fuel - 1)) dtb__370), ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__372, dtb__373, dtb__374, dtb__375) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__372, dtb__373, ((v_safeIr (fuel - 1)) dtb__374), ((v_safeAlts (fuel - 1)) dtb__375)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__376, dtb__377, dtb__378, dtb__379, dtb__380) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_safeIr (fuel - 1)) dtb__376), dtb__377, ((v_safeAltM (fuel - 1)) dtb__378), ((v_safeAltM (fuel - 1)) dtb__379), ((v_safeAltM (fuel - 1)) dtb__380)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__381, dtb__382, dtb__383, dtb__384) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__381, dtb__382, dtb__383, ((v_safeList (fuel - 1)) dtb__384)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__385, dtb__386, dtb__387, dtb__388) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_safeIr (fuel - 1)) dtb__385), dtb__386, dtb__387, dtb__388))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__389, dtb__390, dtb__391, dtb__392) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_safeIr (fuel - 1)) dtb__389), dtb__390, ((v_safeFields (fuel - 1)) dtb__391), dtb__392))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__393, dtb__394, dtb__395) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__393, dtb__394, ((v_safeIr (fuel - 1)) dtb__395)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__396, dtb__397, dtb__398) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__396, ((v_safeIr (fuel - 1)) dtb__397), ((v_safeIr (fuel - 1)) dtb__398)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__399) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_safeIr (fuel - 1)) dtb__399)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__400, dtb__401, dtb__402) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_safeIr (fuel - 1)) dtb__400), ((v_safeIr (fuel - 1)) dtb__401), ((v_safeIr (fuel - 1)) dtb__402)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__403) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_safeList (fuel - 1)) dtb__403)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__404, dtb__405, dtb__406, dtb__407, dtb__408) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__404, dtb__405, dtb__406, dtb__407, ((v_safeIr (fuel - 1)) dtb__408)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__409) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__410) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__411) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__412, dtb__413) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__414) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__415) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__416) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__417) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__418, dtb__419, dtb__420) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 497 "Vuna/Ir/Direct.vuna"
and v_safeList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__421, dtb__422) -> (B_dData_dList.C_List__x58__x58_ (((v_safeIr (fuel - 1)) dtb__421), ((v_safeList (fuel - 1)) dtb__422)))
  | _ -> failwith "DT: impossible branch"
)))
# 506 "Vuna/Ir/Direct.vuna"
and v_safeFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__423); B_dData_dPair.f_Pair_second = ((v_safeIr (fuel - 1)) (B_dData_dPair.v_secondOf dtb__423)) }, ((v_safeFields (fuel - 1)) dtb__424)))
  | _ -> failwith "DT: impossible branch"
)))
# 515 "Vuna/Ir/Direct.vuna"
and v_safeAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__425, dtb__426) -> (B_dData_dList.C_List__x58__x58_ (((v_safeAlt (fuel - 1)) dtb__425), ((v_safeAlts (fuel - 1)) dtb__426)))
  | _ -> failwith "DT: impossible branch"
)))
# 524 "Vuna/Ir/Direct.vuna"
and v_safeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__427) -> (B_dData_dMaybe.C_Maybe_Just (((v_safeAlt (fuel - 1)) dtb__427)))
  | _ -> failwith "DT: impossible branch"
)))
# 533 "Vuna/Ir/Direct.vuna"
and v_safeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (let bs = (a).Vuna_dIr_dModel.f_IrAlt_irAltBinders in (let bs2 = ((B_dData_dList.v_map v_safeBinder) bs) in (let body2 = (((v_renameAll bs) bs2) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (a).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = bs2; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_safeIr (fuel - 1)) body2) }))))

# 549 "Vuna/Ir/Direct.vuna"
let rec v_irTyPeel = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__428, dtb__429) -> (if (dtb__428 = Vuna_dIr_dModel.v_irEffTypeName) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__430, dtb__431) -> ((v_irTyPeel (mc0 + 1)) dtb__431)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 545 "Vuna/Ir/Direct.vuna"
let v_irTyEffArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> ((v_irTyPeel 0) dtb__432)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vuna/Ir/Direct.vuna"
let v_effPairOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (v_irTyEffArity (Vuna_dIr_dModel.v_irDefTy d)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Vuna_dIr_dModel.v_irDefName d); B_dData_dPair.f_Pair_second = dtb__433 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Ir/Direct.vuna"
let[@tail_mod_cons] rec v_effPairsOfDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__434, dtb__435) -> (match (v_effPairOfDef dtb__434) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (B_dData_dList.C_List__x58__x58_ (dtb__436, (v_effPairsOfDefs dtb__435)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_effPairsOfDefs dtb__435)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vuna/Ir/Direct.vuna"
let v_effPairsOfGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (v_effPairsOfDefs (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs))

# 576 "Vuna/Ir/Direct.vuna"
let rec v_effArityLookup = (fun (mc0 : string) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__437, dtb__438) -> (match dtb__437 with
  | { B_dData_dPair.f_Pair_first = dtb__439; B_dData_dPair.f_Pair_second = dtb__440 } -> (if (dtb__439 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__440)) else ((v_effArityLookup mc0) dtb__438))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Ir/Direct.vuna"
let v_effWithUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (pairs : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (n : string) -> (match (eff n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__441) -> (B_dData_dMaybe.C_Maybe_Just (dtb__441))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityLookup n) pairs)
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Ir/Direct.vuna"
let v_etaTwin = (fun (n : string) (ar0 : int) (u : Vuna_dIr_dModel.t_IrBinder) -> (let xs = ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (2200000000 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("__eta" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) ar0)) in (let argVars = ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (x)))) xs) in (let action = ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (n))) argVars) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), (Vuna_dIr_dModel.C_Ir_IrVar (u))))))))))

# 595 "Vuna/Ir/Direct.vuna"
let rec v_anyHasEff = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__442, dtb__443) -> (if ((v_hasEffNode (fuel - 1)) dtb__442) then true else ((v_anyHasEff (fuel - 1)) dtb__443))
  | _ -> failwith "DT: impossible branch"
)))
# 604 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> ((v_hasEffNode (fuel - 1)) (B_dData_dPair.v_secondOf p)))
# 607 "Vuna/Ir/Direct.vuna"
and v_anyHasEffField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match fs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__444, dtb__445) -> (if ((v_hasEffNodeField (fuel - 1)) dtb__444) then true else ((v_anyHasEffField (fuel - 1)) dtb__445))
  | _ -> failwith "DT: impossible branch"
)))
# 616 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> ((v_hasEffNode (fuel - 1)) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 619 "Vuna/Ir/Direct.vuna"
and v_anyHasEffAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (if ((v_hasEffNodeAlt (fuel - 1)) dtb__446) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__447))
  | _ -> failwith "DT: impossible branch"
)))
# 628 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__448) -> ((v_hasEffNodeAlt (fuel - 1)) dtb__448)
  | _ -> failwith "DT: impossible branch"
)))
# 637 "Vuna/Ir/Direct.vuna"
and v_hasEffNode = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__449, dtb__450, dtb__451, dtb__452) -> (if ((v_isEffThunk dtb__449) dtb__450) then true else ((v_anyHasEff (fuel - 1)) dtb__452))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__453, dtb__454, dtb__455, dtb__456, dtb__457) -> true
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__458, dtb__459, dtb__460) -> true
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__461, dtb__462, dtb__463) -> ((v_hasEffNode (fuel - 1)) dtb__463)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__464, dtb__465, dtb__466) -> (if ((v_hasEffNode (fuel - 1)) dtb__465) then true else ((v_hasEffNode (fuel - 1)) dtb__466))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__467, dtb__468, dtb__469) -> (if ((v_hasEffNode (fuel - 1)) dtb__468) then true else ((v_hasEffNode (fuel - 1)) dtb__469))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__470, dtb__471) -> ((v_anyHasEff (fuel - 1)) dtb__471)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__472, dtb__473, dtb__474, dtb__475) -> (if ((v_hasEffNode (fuel - 1)) dtb__474) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__475))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__476, dtb__477, dtb__478, dtb__479, dtb__480) -> (if (if (if ((v_hasEffNode (fuel - 1)) dtb__476) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__478)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__479)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__480))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__481, dtb__482, dtb__483, dtb__484) -> ((v_hasEffNode (fuel - 1)) dtb__481)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__485, dtb__486, dtb__487, dtb__488) -> (if ((v_hasEffNode (fuel - 1)) dtb__485) then true else ((v_anyHasEffField (fuel - 1)) dtb__487))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__489, dtb__490, dtb__491) -> ((v_hasEffNode (fuel - 1)) dtb__491)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__492) -> ((v_hasEffNode (fuel - 1)) dtb__492)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__493, dtb__494, dtb__495) -> (if (if ((v_hasEffNode (fuel - 1)) dtb__493) then true else ((v_hasEffNode (fuel - 1)) dtb__494)) then true else ((v_hasEffNode (fuel - 1)) dtb__495))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__496) -> ((v_anyHasEff (fuel - 1)) dtb__496)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__497) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__498) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__499) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__500) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__501) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__502) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__503) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 667 "Vuna/Ir/Direct.vuna"
let v_directOriginal = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__504, dtb__505, dtb__506, dtb__507, dtb__508, dtb__509, dtb__510, dtb__511) -> (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__508)))) dtb__508) in (let body2 = (if ((v_hasEffNode (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__508)))) dtb__508) then ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) body1) else body1) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__504, dtb__505, dtb__506, dtb__507, body2, dtb__509, dtb__510, dtb__511))))
  | _ -> mc1
))

# 680 "Vuna/Ir/Direct.vuna"
let v_directTwin = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__512, dtb__513, dtb__514, dtb__515, dtb__516, dtb__517, dtb__518, dtb__519) -> (match (mc0 dtb__512) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (if (dtb__520 > 0) then (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__516)))) dtb__516) in (let u = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - 2100000000); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("__effTok")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (let twinBody = (match body1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__521, dtb__522, dtb__523) -> (if ((v_listLen dtb__521) = dtb__520) then (let b2 = ((((v_runAction mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__523)))) dtb__523) (Vuna_dIr_dModel.C_Ir_IrVar (u))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__521) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize b2)))) b2)))) else (((v_etaTwin dtb__512) dtb__520) u))
  | _ -> (((v_etaTwin dtb__512) dtb__520) u)
) in (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef ((dtb__512 ^ "__direct"), (dtb__520 + 1), dtb__514, dtb__515, twinBody, dtb__517, dtb__518, dtb__519)), B_dData_dList.C_List_Nil))))) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 707 "Vuna/Ir/Direct.vuna"
let v_directGroup = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (g : Vuna_dIr_dModel.t_IrGroup) -> (let originals = ((B_dData_dList.v_map (v_directOriginal eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (let twins = ((B_dData_dList.v_concatMap (v_directTwin eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (if (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec then (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = true; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_append originals) twins) }, B_dData_dList.C_List_Nil)) else (match twins with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, B_dData_dList.C_List_Nil))
  | _ -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = twins }, B_dData_dList.C_List_Nil))))
)))))

# 719 "Vuna/Ir/Direct.vuna"
let v_directUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (u : Vuna_dIr_dModel.t_IrUnit) -> (let unitPairs = ((B_dData_dList.v_concatMap v_effPairsOfGroup) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let eff2 = ((v_effWithUnit eff) unitPairs) in { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = ((B_dData_dList.v_concatMap (v_directGroup eff2)) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups); Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
