open Vuna_runtime
# 25 "Vuna/Ir/Direct.vuna"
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
  | _ -> failwith "DT: impossible branch"
)))
# 53 "Vuna/Ir/Direct.vuna"
and v_usesList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> ((((v_usesFuel (fuel - 1)) b) dtb__52) + (((v_usesList (fuel - 1)) b) dtb__53))
  | _ -> failwith "DT: impossible branch"
)))
# 62 "Vuna/Ir/Direct.vuna"
and v_usesFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> ((((v_usesFuel (fuel - 1)) b) (B_dData_dTuple_dOps.v_secondOf dtb__54)) + (((v_usesFields (fuel - 1)) b) dtb__55))
  | _ -> failwith "DT: impossible branch"
)))
# 71 "Vuna/Ir/Direct.vuna"
and v_usesAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> ((((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__56)) + (((v_usesAlts (fuel - 1)) b) dtb__57))
  | _ -> failwith "DT: impossible branch"
)))
# 80 "Vuna/Ir/Direct.vuna"
and v_usesAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> (((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__58))
  | _ -> failwith "DT: impossible branch"
)))

# 92 "Vuna/Ir/Direct.vuna"
let rec v_substFuel = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__59) -> (if ((Vuna_dIr_dModel.v_sameBinderId b) dtb__59) then arg else ir)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__60, dtb__61, dtb__62, dtb__63) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__60, dtb__61, dtb__62, ((((v_substList (fuel - 1)) b) arg) dtb__63)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__64, dtb__65, dtb__66, dtb__67) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_substFuel (fuel - 1)) b) arg) dtb__64), dtb__65, dtb__66, dtb__67))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__68, dtb__69, dtb__70, dtb__71) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_substFuel (fuel - 1)) b) arg) dtb__68), dtb__69, ((((v_substFields (fuel - 1)) b) arg) dtb__70), dtb__71))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__72, dtb__73) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__72, ((((v_substList (fuel - 1)) b) arg) dtb__73)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__74, dtb__75, dtb__76) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__74, dtb__75, ((((v_substFuel (fuel - 1)) b) arg) dtb__76)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__77, dtb__78, dtb__79) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__77, ((((v_substFuel (fuel - 1)) b) arg) dtb__78), ((((v_substFuel (fuel - 1)) b) arg) dtb__79)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__80, dtb__81, dtb__82) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__80, dtb__81, ((((v_substFuel (fuel - 1)) b) arg) dtb__82)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__83, dtb__84, dtb__85) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__83, ((((v_substFuel (fuel - 1)) b) arg) dtb__84), ((((v_substFuel (fuel - 1)) b) arg) dtb__85)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__86) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_substFuel (fuel - 1)) b) arg) dtb__86)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__87, dtb__88, dtb__89) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_substFuel (fuel - 1)) b) arg) dtb__87), ((((v_substFuel (fuel - 1)) b) arg) dtb__88), ((((v_substFuel (fuel - 1)) b) arg) dtb__89)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__90, dtb__91, dtb__92, dtb__93) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__90, dtb__91, ((((v_substFuel (fuel - 1)) b) arg) dtb__92), ((((v_substAlts (fuel - 1)) b) arg) dtb__93)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__94, dtb__95, dtb__96, dtb__97, dtb__98) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_substFuel (fuel - 1)) b) arg) dtb__94), dtb__95, ((((v_substAltM (fuel - 1)) b) arg) dtb__96), ((((v_substAltM (fuel - 1)) b) arg) dtb__97), ((((v_substAltM (fuel - 1)) b) arg) dtb__98)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__99) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((((v_substList (fuel - 1)) b) arg) dtb__99)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__100, dtb__101, dtb__102, dtb__103, ((((v_substFuel (fuel - 1)) b) arg) dtb__104)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__105) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__106) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__107) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__108) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__109) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__110) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 120 "Vuna/Ir/Direct.vuna"
and v_substList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (B_dData_dList.C_List__x58__x58_ (((((v_substFuel (fuel - 1)) b) arg) dtb__111), ((((v_substList (fuel - 1)) b) arg) dtb__112)))
  | _ -> failwith "DT: impossible branch"
)))
# 129 "Vuna/Ir/Direct.vuna"
and v_substFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__113); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_substFuel (fuel - 1)) b) arg) (B_dData_dTuple_dOps.v_secondOf dtb__113)) }, ((((v_substFields (fuel - 1)) b) arg) dtb__114)))
  | _ -> failwith "DT: impossible branch"
)))
# 138 "Vuna/Ir/Direct.vuna"
and v_substAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__115).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__115).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__115).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_substAlts (fuel - 1)) b) arg) dtb__116)))
  | _ -> failwith "DT: impossible branch"
)))
# 147 "Vuna/Ir/Direct.vuna"
and v_substAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__117).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__117).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__117).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 89 "Vuna/Ir/Direct.vuna"
let v_substIr = (fun (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_substFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) arg) ir))

# 156 "Vuna/Ir/Direct.vuna"
let v_binderSafeName = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((b).Vuna_dIr_dModel.f_IrBinder_irBinderId < 0) then ("dtb__n" ^ (string_of_int (0 - (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))) else ("dtb__" ^ (string_of_int (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))))

# 163 "Vuna/Ir/Direct.vuna"
let v_safeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ((v_binderSafeName b))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy })

# 166 "Vuna/Ir/Direct.vuna"
let v_isEffThunk = (fun (fam : string) (ctor : string) -> (if (fam = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false))

# 169 "Vuna/Ir/Direct.vuna"
let v_effFieldOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__118, dtb__119, dtb__120, dtb__121) -> (match dtb__121 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__123 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__118) dtb__119) then (B_dData_dMaybe.C_Maybe_Just (dtb__122)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 178 "Vuna/Ir/Direct.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, dtb__124))) dtb__125)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Ir/Direct.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> (1 + (v_listLen dtb__127))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Ir/Direct.vuna"
let rec v_flattenCall = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__128, dtb__129, dtb__130) -> (match (v_flattenCall dtb__129) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__131; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__132 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__131; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__132) (B_dData_dList.C_List__x58__x58_ (dtb__130, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 192 "Vuna/Ir/Direct.vuna"
let v_directCallOf = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_flattenCall action) in (match nd_uscrut3 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> (match dtb__133 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__135) -> (match (eff dtb__135) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> (if (if (dtb__136 > 0) then ((v_listLen dtb__134) = dtb__136) else false) then (B_dData_dMaybe.C_Maybe_Just (((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal ((dtb__135 ^ "__direct")))) ((B_dData_dList.v_append dtb__134) (B_dData_dList.C_List__x58__x58_ (token, B_dData_dList.C_List_Nil)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 206 "Vuna/Ir/Direct.vuna"
let v_runFallback = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (match (((v_directCallOf eff) action) token) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> dtb__137
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Ir/Direct.vuna"
let v_directThunkValue = (fun (action : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut1 = (v_flattenCall action) in (match nd_uscrut1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__138; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__139 } -> (match dtb__138 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> (if ((v_listLen dtb__139) = dtb__143) then (B_dData_dMaybe.C_Maybe_Just (((v_applyAll dtb__144) dtb__139))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)))

# 221 "Vuna/Ir/Direct.vuna"
let v_identityLiftOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__145, dtb__146, dtb__147) -> (match dtb__146 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__148) -> (if (dtb__148 = Vuna_dIr_dModel.v_irEffRaiseName) then (B_dData_dMaybe.C_Maybe_Just (dtb__147)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 283 "Vuna/Ir/Direct.vuna"
let v_applyCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__149, dtb__150, dtb__151) -> (match dtb__149 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__153 with
  | B_dData_dList.C_List_Nil -> (let v2 = (v_safeBinder dtb__152) in (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (v2, B_dData_dList.C_List_Nil)), mc1, (((v_substIr dtb__152) (Vuna_dIr_dModel.C_Ir_IrVar (v2))) dtb__151))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
))

# 225 "Vuna/Ir/Direct.vuna"
let rec v_runAction = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)) else (match (v_identityLiftOf action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> ((((v_runAction eff) (fuel - 1)) dtb__154) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_directThunkValue action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> dtb__155
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_runActionNode eff) fuel) action) token)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 238 "Vuna/Ir/Direct.vuna"
and v_runActionNode = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__156, dtb__157, dtb__158) -> (match dtb__157 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__159, dtb__160, dtb__161) -> (match dtb__159 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__163 with
  | B_dData_dList.C_List_Nil -> (let b2 = (v_safeBinder dtb__162) in ((((v_runAction mc0) (mc1 - 1)) (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (b2, B_dData_dList.C_List_Nil)), dtb__158, (((v_substIr dtb__162) (Vuna_dIr_dModel.C_Ir_IrVar (b2))) dtb__161)))) mc3))
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> ((((v_runAction mc0) (mc1 - 1)) dtb__164) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> ((((v_runAction mc0) (mc1 - 1)) dtb__165) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((((v_runAction mc0) (mc1 - 1)) dtb__166) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__167, dtb__168, dtb__169) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__167, dtb__168, ((((v_runAction mc0) (mc1 - 1)) dtb__169) mc3)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__170, dtb__171, dtb__172, dtb__173, dtb__174) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__170, dtb__171, ((((v_runAltM mc0) (mc1 - 1)) dtb__172) mc3), ((((v_runAltM mc0) (mc1 - 1)) dtb__173) mc3), ((((v_runAltM mc0) (mc1 - 1)) dtb__174) mc3)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__175, dtb__176, dtb__177, dtb__178) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__175, dtb__176, dtb__177, ((((v_runAlt mc0) (mc1 - 1)) dtb__178) mc3)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__179, dtb__180, dtb__181) -> (Vuna_dIr_dModel.C_Ir_IrIf (dtb__179, ((((v_runAction mc0) (mc1 - 1)) dtb__180) mc3), ((((v_runAction mc0) (mc1 - 1)) dtb__181) mc3)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__182, dtb__183, dtb__184) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__182, dtb__183, ((((v_runAction mc0) (mc1 - 1)) dtb__184) mc3)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__185, dtb__186, dtb__187, dtb__188) -> (match dtb__188 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__191, dtb__192, dtb__193) -> (match dtb__191 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__195 with
  | B_dData_dList.C_List_Nil -> (match dtb__190 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__185) dtb__186) then (((v_substIr dtb__194) mc3) dtb__193) else (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc2, mc3)))
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> ((((v_runAction mc0) (mc1 - 1)) dtb__196) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> ((((v_runAction mc0) (mc1 - 1)) dtb__197) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> ((((v_runAction mc0) (mc1 - 1)) dtb__198) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> ((((v_runAction mc0) (mc1 - 1)) dtb__199) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> ((((v_runAction mc0) (mc1 - 1)) dtb__200) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> ((((v_runAction mc0) (mc1 - 1)) dtb__201) mc3)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_runFallback mc0) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
))
# 264 "Vuna/Ir/Direct.vuna"
and v_runAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__202).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__202).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__202).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }))
  | _ -> failwith "DT: impossible branch"
)))
# 273 "Vuna/Ir/Direct.vuna"
and v_runAlt = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__203).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__203).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__203).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }, ((((v_runAlt eff) (fuel - 1)) dtb__204) token)))
  | _ -> failwith "DT: impossible branch"
)))
# 291 "Vuna/Ir/Direct.vuna"
and v_matchBind = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__205, dtb__206, dtb__207) -> (match dtb__206 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__208, dtb__209, dtb__210) -> (match dtb__209 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__211, dtb__212, dtb__213) -> (match dtb__211 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (match dtb__215 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (match dtb__217 with
  | B_dData_dList.C_List_Nil -> (match dtb__213 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__218, dtb__219, dtb__220, dtb__221) -> (match dtb__221 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__224, dtb__225, dtb__226) -> (match dtb__224 with
  | B_dData_dList.C_List__x58__x58_ (dtb__227, dtb__228) -> (match dtb__228 with
  | B_dData_dList.C_List_Nil -> (match dtb__223 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__218) dtb__219) then (let nd_uscrut35 = dtb__226 in (match nd_uscrut35 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__229, dtb__230, dtb__231, dtb__232) -> (match dtb__231 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__233) -> (match dtb__232 with
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (match dtb__235 with
  | B_dData_dList.C_List_Nil -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__214) dtb__233) then (let nd_uscrut45 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__234) in (match nd_uscrut45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__236, dtb__237) -> (match dtb__237 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut50 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__234) in (match nd_uscrut50 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__238, dtb__239, dtb__240, dtb__241) -> (match dtb__240 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__242, dtb__243, dtb__244) -> (match dtb__243 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__245) -> (match dtb__244 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__246, dtb__247, dtb__248) -> (match dtb__247 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__249) -> (match dtb__248 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__250) -> (match dtb__241 with
  | B_dData_dList.C_List__x58__x58_ (dtb__251, dtb__252) -> (match dtb__252 with
  | B_dData_dList.C_List_Nil -> (if (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__216) dtb__245) then ((Vuna_dIr_dModel.v_sameBinderId dtb__236) dtb__249) else false) then ((Vuna_dIr_dModel.v_sameBinderId dtb__227) dtb__250) else false) then (let nd_uscrut68 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__251) in (match nd_uscrut68 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (match dtb__254 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut73 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__251) in (match nd_uscrut73 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__255, dtb__256, dtb__257) -> (match dtb__256 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__258) -> (match dtb__257 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__259) -> (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__253) dtb__258) then ((Vuna_dIr_dModel.v_sameBinderId dtb__227) dtb__259) else false) then (B_dData_dMaybe.C_Maybe_Just (((((((((v_fuse eff) fuel) dtb__210) dtb__207) dtb__218) dtb__219) dtb__227) dtb__236))) else B_dData_dMaybe.C_Maybe_Nothing)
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
# 324 "Vuna/Ir/Direct.vuna"
and v_fuse = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (eAct0 : Vuna_dIr_dModel.t_Ir) (kAct : Vuna_dIr_dModel.t_Ir) (fam : string) (ctor : string) (u : Vuna_dIr_dModel.t_IrBinder) (a : Vuna_dIr_dModel.t_IrBinder) -> (let u2 = (v_safeBinder u) in (let a2 = (v_safeBinder a) in (let eAct = (match (v_identityLiftOf eAct0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> dtb__265
  | B_dData_dMaybe.C_Maybe_Nothing -> eAct0
  | _ -> failwith "DT: impossible branch"
) in (let thunkValue = (v_directThunkValue eAct) in (let direct = (((v_directCallOf eff) eAct) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let arg = (match thunkValue with
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> dtb__263
  | B_dData_dMaybe.C_Maybe_Nothing -> (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> dtb__264
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrVar (a2)), (Vuna_dIr_dModel.C_Ir_IrVar (u2))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (let applied = ((v_applyCont kAct) arg) in (let body = ((((v_runAction eff) (fuel - 1)) applied) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let caseBody = (match thunkValue with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> body
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_effFieldOf eAct) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)), dtb__261, body))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> body
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrCase (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, eAct, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = body }, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, B_dData_dMaybe.C_Maybe_Nothing, (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (u2, B_dData_dList.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, caseBody)), B_dData_dList.C_List_Nil))))))))))))))

# 360 "Vuna/Ir/Direct.vuna"
let rec v_directIr = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match (((v_matchBind eff) fuel) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (((v_directIr eff) (fuel - 1)) dtb__266)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ir1 = (((v_directChildren eff) (fuel - 1)) ir) in ir1)
  | _ -> failwith "DT: impossible branch"
)))
# 372 "Vuna/Ir/Direct.vuna"
and v_directChildren = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__267, dtb__268, dtb__269, dtb__270) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__267, dtb__268, dtb__269, (((v_directList eff) (fuel - 1)) dtb__270)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__271, dtb__272, dtb__273, dtb__274) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_directIr eff) (fuel - 1)) dtb__271), dtb__272, dtb__273, dtb__274))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__275, dtb__276, dtb__277, dtb__278) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_directIr eff) (fuel - 1)) dtb__275), dtb__276, (((v_directFields eff) (fuel - 1)) dtb__277), dtb__278))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__279, dtb__280) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__279, (((v_directList eff) (fuel - 1)) dtb__280)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__281, dtb__282, dtb__283) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__281, dtb__282, (((v_directIr eff) (fuel - 1)) dtb__283)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__284, dtb__285, dtb__286) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__284, (((v_directIr eff) (fuel - 1)) dtb__285), (((v_directIr eff) (fuel - 1)) dtb__286)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__287, dtb__288, dtb__289) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__287, dtb__288, (((v_directIr eff) (fuel - 1)) dtb__289)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__290, dtb__291, dtb__292) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__290, (((v_directIr eff) (fuel - 1)) dtb__291), (((v_directIr eff) (fuel - 1)) dtb__292)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__293) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_directIr eff) (fuel - 1)) dtb__293)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__294, dtb__295, dtb__296) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_directIr eff) (fuel - 1)) dtb__294), (((v_directIr eff) (fuel - 1)) dtb__295), (((v_directIr eff) (fuel - 1)) dtb__296)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__297, dtb__298, dtb__299, dtb__300) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__297, dtb__298, (((v_directIr eff) (fuel - 1)) dtb__299), (((v_directAlts eff) (fuel - 1)) dtb__300)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__301, dtb__302, dtb__303, dtb__304, dtb__305) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_directIr eff) (fuel - 1)) dtb__301), dtb__302, (((v_directAltM eff) (fuel - 1)) dtb__303), (((v_directAltM eff) (fuel - 1)) dtb__304), (((v_directAltM eff) (fuel - 1)) dtb__305)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__306) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_directList eff) (fuel - 1)) dtb__306)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__307, dtb__308, dtb__309, dtb__310, dtb__311) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__307, dtb__308, dtb__309, dtb__310, (((v_directIr eff) (fuel - 1)) dtb__311)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__312) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__313) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__314) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__315) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__316) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__317) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__318) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 400 "Vuna/Ir/Direct.vuna"
and v_directList = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (B_dData_dList.C_List__x58__x58_ ((((v_directIr eff) (fuel - 1)) dtb__319), (((v_directList eff) (fuel - 1)) dtb__320)))
  | _ -> failwith "DT: impossible branch"
)))
# 409 "Vuna/Ir/Direct.vuna"
and v_directFields = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__321, dtb__322) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__321); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_directIr eff) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__321)) }, (((v_directFields eff) (fuel - 1)) dtb__322)))
  | _ -> failwith "DT: impossible branch"
)))
# 418 "Vuna/Ir/Direct.vuna"
and v_directAlts = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__323, dtb__324) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__323).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__323).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__323).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_directAlts eff) (fuel - 1)) dtb__324)))
  | _ -> failwith "DT: impossible branch"
)))
# 427 "Vuna/Ir/Direct.vuna"
and v_directAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__325) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__325).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__325).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__325).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 475 "Vuna/Ir/Direct.vuna"
let rec v_renameAll = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (((v_renameAll dtb__327) dtb__329) (((v_substIr dtb__326) (Vuna_dIr_dModel.C_Ir_IrVar (dtb__328))) mc2))
  | _ -> mc2
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Ir/Direct.vuna"
let rec v_safeIr = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__330, dtb__331, dtb__332) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__330) in (let body2 = (((v_renameAll dtb__330) bs2) dtb__332) in (Vuna_dIr_dModel.C_Ir_IrLam (bs2, dtb__331, ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__333, dtb__334, dtb__335) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__333) in (let body2 = (((v_renameAll dtb__333) bs2) dtb__335) in (Vuna_dIr_dModel.C_Ir_IrLet (bs2, ((v_safeIr (fuel - 1)) dtb__334), ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__336, dtb__337, dtb__338, dtb__339) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__336, dtb__337, ((v_safeIr (fuel - 1)) dtb__338), ((v_safeAlts (fuel - 1)) dtb__339)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_safeIr (fuel - 1)) dtb__340), dtb__341, ((v_safeAltM (fuel - 1)) dtb__342), ((v_safeAltM (fuel - 1)) dtb__343), ((v_safeAltM (fuel - 1)) dtb__344)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__345, dtb__346, dtb__347, dtb__348) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__345, dtb__346, dtb__347, ((v_safeList (fuel - 1)) dtb__348)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__349, dtb__350, dtb__351, dtb__352) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_safeIr (fuel - 1)) dtb__349), dtb__350, dtb__351, dtb__352))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__353, dtb__354, dtb__355, dtb__356) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_safeIr (fuel - 1)) dtb__353), dtb__354, ((v_safeFields (fuel - 1)) dtb__355), dtb__356))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__357, dtb__358, dtb__359) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__357, dtb__358, ((v_safeIr (fuel - 1)) dtb__359)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__360, dtb__361, dtb__362) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__360, ((v_safeIr (fuel - 1)) dtb__361), ((v_safeIr (fuel - 1)) dtb__362)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__363) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_safeIr (fuel - 1)) dtb__363)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__364, dtb__365, dtb__366) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_safeIr (fuel - 1)) dtb__364), ((v_safeIr (fuel - 1)) dtb__365), ((v_safeIr (fuel - 1)) dtb__366)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__367) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_safeList (fuel - 1)) dtb__367)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__368, dtb__369, dtb__370, dtb__371, dtb__372) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__368, dtb__369, dtb__370, dtb__371, ((v_safeIr (fuel - 1)) dtb__372)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__373) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__374) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__375) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__376, dtb__377) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__378) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__379) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__380) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__381) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 480 "Vuna/Ir/Direct.vuna"
and v_safeList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (B_dData_dList.C_List__x58__x58_ (((v_safeIr (fuel - 1)) dtb__382), ((v_safeList (fuel - 1)) dtb__383)))
  | _ -> failwith "DT: impossible branch"
)))
# 489 "Vuna/Ir/Direct.vuna"
and v_safeFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__384); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_safeIr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__384)) }, ((v_safeFields (fuel - 1)) dtb__385)))
  | _ -> failwith "DT: impossible branch"
)))
# 498 "Vuna/Ir/Direct.vuna"
and v_safeAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__386, dtb__387) -> (B_dData_dList.C_List__x58__x58_ (((v_safeAlt (fuel - 1)) dtb__386), ((v_safeAlts (fuel - 1)) dtb__387)))
  | _ -> failwith "DT: impossible branch"
)))
# 507 "Vuna/Ir/Direct.vuna"
and v_safeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (B_dData_dMaybe.C_Maybe_Just (((v_safeAlt (fuel - 1)) dtb__388)))
  | _ -> failwith "DT: impossible branch"
)))
# 516 "Vuna/Ir/Direct.vuna"
and v_safeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (let bs = (a).Vuna_dIr_dModel.f_IrAlt_irAltBinders in (let bs2 = ((B_dData_dList.v_map v_safeBinder) bs) in (let body2 = (((v_renameAll bs) bs2) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (a).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = bs2; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_safeIr (fuel - 1)) body2) }))))

# 532 "Vuna/Ir/Direct.vuna"
let rec v_irTyPeel = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__389, dtb__390) -> (if (dtb__389 = Vuna_dIr_dModel.v_irEffTypeName) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__391, dtb__392) -> ((v_irTyPeel (mc0 + 1)) dtb__392)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 528 "Vuna/Ir/Direct.vuna"
let v_irTyEffArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__393) -> ((v_irTyPeel 0) dtb__393)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Ir/Direct.vuna"
let v_effPairOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (v_irTyEffArity (Vuna_dIr_dModel.v_irDefTy d)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__394 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 543 "Vuna/Ir/Direct.vuna"
let[@tail_mod_cons] rec v_effPairsOfDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__395, dtb__396) -> (match (v_effPairOfDef dtb__395) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> (B_dData_dList.C_List__x58__x58_ (dtb__397, (v_effPairsOfDefs dtb__396)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_effPairsOfDefs dtb__396)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Ir/Direct.vuna"
let v_effPairsOfGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (v_effPairsOfDefs (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs))

# 559 "Vuna/Ir/Direct.vuna"
let rec v_effArityLookup = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (match dtb__398 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__400; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 } -> (if (dtb__400 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__401)) else ((v_effArityLookup mc0) dtb__399))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vuna/Ir/Direct.vuna"
let v_effWithUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (pairs : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (n : string) -> (match (eff n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (B_dData_dMaybe.C_Maybe_Just (dtb__402))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityLookup n) pairs)
  | _ -> failwith "DT: impossible branch"
))

# 565 "Vuna/Ir/Direct.vuna"
let v_etaTwin = (fun (n : string) (ar0 : int) (u : Vuna_dIr_dModel.t_IrBinder) -> (let xs = ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (2200000000 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("__eta" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) ar0)) in (let argVars = ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (x)))) xs) in (let action = ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (n))) argVars) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), (Vuna_dIr_dModel.C_Ir_IrVar (u))))))))))

# 578 "Vuna/Ir/Direct.vuna"
let rec v_anyHasEff = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__403, dtb__404) -> (if ((v_hasEffNode (fuel - 1)) dtb__403) then true else ((v_anyHasEff (fuel - 1)) dtb__404))
  | _ -> failwith "DT: impossible branch"
)))
# 587 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> ((v_hasEffNode (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)))
# 590 "Vuna/Ir/Direct.vuna"
and v_anyHasEffField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match fs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__405, dtb__406) -> (if ((v_hasEffNodeField (fuel - 1)) dtb__405) then true else ((v_anyHasEffField (fuel - 1)) dtb__406))
  | _ -> failwith "DT: impossible branch"
)))
# 599 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> ((v_hasEffNode (fuel - 1)) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 602 "Vuna/Ir/Direct.vuna"
and v_anyHasEffAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (if ((v_hasEffNodeAlt (fuel - 1)) dtb__407) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__408))
  | _ -> failwith "DT: impossible branch"
)))
# 611 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> ((v_hasEffNodeAlt (fuel - 1)) dtb__409)
  | _ -> failwith "DT: impossible branch"
)))
# 620 "Vuna/Ir/Direct.vuna"
and v_hasEffNode = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__410, dtb__411, dtb__412, dtb__413) -> (if ((v_isEffThunk dtb__410) dtb__411) then true else ((v_anyHasEff (fuel - 1)) dtb__413))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__414, dtb__415, dtb__416, dtb__417, dtb__418) -> true
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__419, dtb__420, dtb__421) -> ((v_hasEffNode (fuel - 1)) dtb__421)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__422, dtb__423, dtb__424) -> (if ((v_hasEffNode (fuel - 1)) dtb__423) then true else ((v_hasEffNode (fuel - 1)) dtb__424))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__425, dtb__426, dtb__427) -> (if ((v_hasEffNode (fuel - 1)) dtb__426) then true else ((v_hasEffNode (fuel - 1)) dtb__427))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__428, dtb__429) -> ((v_anyHasEff (fuel - 1)) dtb__429)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__430, dtb__431, dtb__432, dtb__433) -> (if ((v_hasEffNode (fuel - 1)) dtb__432) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__433))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__434, dtb__435, dtb__436, dtb__437, dtb__438) -> (if (if (if ((v_hasEffNode (fuel - 1)) dtb__434) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__436)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__437)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__438))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__439, dtb__440, dtb__441, dtb__442) -> ((v_hasEffNode (fuel - 1)) dtb__439)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__443, dtb__444, dtb__445, dtb__446) -> (if ((v_hasEffNode (fuel - 1)) dtb__443) then true else ((v_anyHasEffField (fuel - 1)) dtb__445))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__447, dtb__448, dtb__449) -> ((v_hasEffNode (fuel - 1)) dtb__449)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__450) -> ((v_hasEffNode (fuel - 1)) dtb__450)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__451, dtb__452, dtb__453) -> (if (if ((v_hasEffNode (fuel - 1)) dtb__451) then true else ((v_hasEffNode (fuel - 1)) dtb__452)) then true else ((v_hasEffNode (fuel - 1)) dtb__453))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__454) -> ((v_anyHasEff (fuel - 1)) dtb__454)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__455) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__456) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__457) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__458) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__459) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__460) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__461) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 649 "Vuna/Ir/Direct.vuna"
let v_directOriginal = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__462, dtb__463, dtb__464, dtb__465, dtb__466, dtb__467, dtb__468, dtb__469) -> (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__466)))) dtb__466) in (let body2 = (if ((v_hasEffNode (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__466)))) dtb__466) then ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) body1) else body1) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__462, dtb__463, dtb__464, dtb__465, body2, dtb__467, dtb__468, dtb__469))))
  | _ -> mc1
))

# 662 "Vuna/Ir/Direct.vuna"
let v_directTwin = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__470, dtb__471, dtb__472, dtb__473, dtb__474, dtb__475, dtb__476, dtb__477) -> (match (mc0 dtb__470) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (if (dtb__478 > 0) then (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__474)))) dtb__474) in (let u = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - 2100000000); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("__effTok")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (let twinBody = (match body1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__479, dtb__480, dtb__481) -> (if ((v_listLen dtb__479) = dtb__478) then (let b2 = ((((v_runAction mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__481)))) dtb__481) (Vuna_dIr_dModel.C_Ir_IrVar (u))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__479) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize b2)))) b2)))) else (((v_etaTwin dtb__470) dtb__478) u))
  | _ -> (((v_etaTwin dtb__470) dtb__478) u)
) in (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef ((dtb__470 ^ "__direct"), (dtb__478 + 1), dtb__472, dtb__473, twinBody, dtb__475, dtb__476, dtb__477)), B_dData_dList.C_List_Nil))))) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 689 "Vuna/Ir/Direct.vuna"
let v_directGroup = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (g : Vuna_dIr_dModel.t_IrGroup) -> (let originals = ((B_dData_dList.v_map (v_directOriginal eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (let twins = ((B_dData_dList.v_concatMap (v_directTwin eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (if (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec then (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = true; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_append originals) twins) }, B_dData_dList.C_List_Nil)) else (match twins with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, B_dData_dList.C_List_Nil))
  | _ -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = twins }, B_dData_dList.C_List_Nil))))
)))))

# 701 "Vuna/Ir/Direct.vuna"
let v_directUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (u : Vuna_dIr_dModel.t_IrUnit) -> (let unitPairs = ((B_dData_dList.v_concatMap v_effPairsOfGroup) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let eff2 = ((v_effWithUnit eff) unitPairs) in { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = ((B_dData_dList.v_concatMap (v_directGroup eff2)) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups); Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
