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
  | _ -> failwith "DT: impossible branch"
)))
# 51 "Vuna/Ir/Direct.vuna"
and v_usesList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> ((((v_usesFuel (fuel - 1)) b) dtb__52) + (((v_usesList (fuel - 1)) b) dtb__53))
  | _ -> failwith "DT: impossible branch"
)))
# 60 "Vuna/Ir/Direct.vuna"
and v_usesFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> ((((v_usesFuel (fuel - 1)) b) (B_dData_dTuple_dOps.v_secondOf dtb__54)) + (((v_usesFields (fuel - 1)) b) dtb__55))
  | _ -> failwith "DT: impossible branch"
)))
# 69 "Vuna/Ir/Direct.vuna"
and v_usesAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | B_dData_dList.C_List_Nil -> 0
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> ((((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__56)) + (((v_usesAlts (fuel - 1)) b) dtb__57))
  | _ -> failwith "DT: impossible branch"
)))
# 78 "Vuna/Ir/Direct.vuna"
and v_usesAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> (((v_usesFuel (fuel - 1)) b) (Vuna_dIr_dModel.v_irAltBodyOf dtb__58))
  | _ -> failwith "DT: impossible branch"
)))

# 90 "Vuna/Ir/Direct.vuna"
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
# 118 "Vuna/Ir/Direct.vuna"
and v_substList = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (B_dData_dList.C_List__x58__x58_ (((((v_substFuel (fuel - 1)) b) arg) dtb__111), ((((v_substList (fuel - 1)) b) arg) dtb__112)))
  | _ -> failwith "DT: impossible branch"
)))
# 127 "Vuna/Ir/Direct.vuna"
and v_substFields = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__113); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_substFuel (fuel - 1)) b) arg) (B_dData_dTuple_dOps.v_secondOf dtb__113)) }, ((((v_substFields (fuel - 1)) b) arg) dtb__114)))
  | _ -> failwith "DT: impossible branch"
)))
# 136 "Vuna/Ir/Direct.vuna"
and v_substAlts = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__115).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__115).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__115).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((((v_substAlts (fuel - 1)) b) arg) dtb__116)))
  | _ -> failwith "DT: impossible branch"
)))
# 145 "Vuna/Ir/Direct.vuna"
and v_substAltM = (fun (fuel : int) (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__117).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__117).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_substFuel (fuel - 1)) b) arg) (dtb__117).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 87 "Vuna/Ir/Direct.vuna"
let v_substIr = (fun (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_substFuel (64 + (4 * (Vuna_dIr_dModel.v_irSize ir)))) b) arg) ir))

# 154 "Vuna/Ir/Direct.vuna"
let v_binderSafeName = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if ((b).Vuna_dIr_dModel.f_IrBinder_irBinderId < 0) then ("dtb__n" ^ (string_of_int (0 - (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))) else ("dtb__" ^ (string_of_int (b).Vuna_dIr_dModel.f_IrBinder_irBinderId))))

# 161 "Vuna/Ir/Direct.vuna"
let v_safeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ((v_binderSafeName b))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy })

# 164 "Vuna/Ir/Direct.vuna"
let v_isEffThunk = (fun (fam : string) (ctor : string) -> (if (fam = Vuna_dIr_dModel.v_irEffTypeName) then (ctor = Vuna_dIr_dModel.v_irEffMkCtor) else false))

# 167 "Vuna/Ir/Direct.vuna"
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

# 176 "Vuna/Ir/Direct.vuna"
let rec v_applyAll = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, dtb__124))) dtb__125)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Ir/Direct.vuna"
let rec v_listLen = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> (1 + (v_listLen dtb__127))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Ir/Direct.vuna"
let rec v_flattenCall = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__128, dtb__129, dtb__130) -> (match (v_flattenCall dtb__129) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__131; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__132 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__131; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__132) (B_dData_dList.C_List__x58__x58_ (dtb__130, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 190 "Vuna/Ir/Direct.vuna"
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

# 303 "Vuna/Ir/Direct.vuna"
let v_applyCont = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__137, dtb__138, dtb__139) -> (match dtb__137 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (match dtb__141 with
  | B_dData_dList.C_List_Nil -> (let v2 = (v_safeBinder dtb__140) in (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (v2, B_dData_dList.C_List_Nil)), mc1, (((v_substIr dtb__140) (Vuna_dIr_dModel.C_Ir_IrVar (v2))) dtb__139))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, mc1))
))

# 203 "Vuna/Ir/Direct.vuna"
let rec v_runAction = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (action : Vuna_dIr_dModel.t_Ir) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)) else (let nd_uscrut4 = action in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> ((((v_runAction eff) (fuel - 1)) dtb__147) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__148) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> ((((v_runAction eff) (fuel - 1)) dtb__149) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__150) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> ((((v_runAction eff) (fuel - 1)) dtb__151) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__152, dtb__153, dtb__154) -> (match dtb__153 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__155, dtb__156, dtb__157) -> (match dtb__155 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (match dtb__159 with
  | B_dData_dList.C_List_Nil -> (let b2 = (v_safeBinder dtb__158) in ((((v_runAction eff) (fuel - 1)) (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (b2, B_dData_dList.C_List_Nil)), dtb__154, (((v_substIr dtb__158) (Vuna_dIr_dModel.C_Ir_IrVar (b2))) dtb__157)))) token))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__160) -> ((((v_runAction eff) (fuel - 1)) dtb__160) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> ((((v_runAction eff) (fuel - 1)) dtb__161) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> ((((v_runAction eff) (fuel - 1)) dtb__162) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__163, dtb__164, dtb__165) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> ((((v_runAction eff) (fuel - 1)) dtb__166) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__167) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> ((((v_runAction eff) (fuel - 1)) dtb__168) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__169) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> ((((v_runAction eff) (fuel - 1)) dtb__170) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__171) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> ((((v_runAction eff) (fuel - 1)) dtb__172) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__173) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> ((((v_runAction eff) (fuel - 1)) dtb__174) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__175, dtb__176) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> ((((v_runAction eff) (fuel - 1)) dtb__177) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__178) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> ((((v_runAction eff) (fuel - 1)) dtb__179) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__180, dtb__181, dtb__182, dtb__183) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((((v_runAction eff) (fuel - 1)) dtb__184) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__185, dtb__186, dtb__187, dtb__188) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> ((((v_runAction eff) (fuel - 1)) dtb__189) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__190, dtb__191, dtb__192, dtb__193) -> (match dtb__193 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__194 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__196, dtb__197, dtb__198) -> (match dtb__196 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (match dtb__200 with
  | B_dData_dList.C_List_Nil -> (match dtb__195 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__190) dtb__191) then (((v_substIr dtb__199) token) dtb__198) else (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, action, token)))
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> ((((v_runAction eff) (fuel - 1)) dtb__201) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> ((((v_runAction eff) (fuel - 1)) dtb__202) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> ((((v_runAction eff) (fuel - 1)) dtb__203) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> ((((v_runAction eff) (fuel - 1)) dtb__204) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> ((((v_runAction eff) (fuel - 1)) dtb__205) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__206) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> ((((v_runAction eff) (fuel - 1)) dtb__207) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__208) -> (match (((v_matchBind eff) fuel) action) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> ((((v_runAction eff) (fuel - 1)) dtb__209) token)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), token))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__210, dtb__211, dtb__212) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__210, dtb__211, ((((v_runAction eff) (fuel - 1)) dtb__212) token)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__213, dtb__214, dtb__215, dtb__216, dtb__217) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__213, dtb__214, ((((v_runAltM eff) (fuel - 1)) dtb__215) token), ((((v_runAltM eff) (fuel - 1)) dtb__216) token), ((((v_runAltM eff) (fuel - 1)) dtb__217) token)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__218, dtb__219, dtb__220, dtb__221) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__218, dtb__219, dtb__220, ((((v_runAlt eff) (fuel - 1)) dtb__221) token)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__222, dtb__223, dtb__224) -> (Vuna_dIr_dModel.C_Ir_IrIf (dtb__222, ((((v_runAction eff) (fuel - 1)) dtb__223) token), ((((v_runAction eff) (fuel - 1)) dtb__224) token)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__225, dtb__226, dtb__227) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__225, dtb__226, ((((v_runAction eff) (fuel - 1)) dtb__227) token)))
  | _ -> failwith "DT: impossible branch"
))))
# 284 "Vuna/Ir/Direct.vuna"
and v_runAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__228).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__228).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__228).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }))
  | _ -> failwith "DT: impossible branch"
)))
# 293 "Vuna/Ir/Direct.vuna"
and v_runAlt = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (token : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__229, dtb__230) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__229).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__229).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_runAction eff) (fuel - 1)) (dtb__229).Vuna_dIr_dModel.f_IrAlt_irAltBody) token) }, ((((v_runAlt eff) (fuel - 1)) dtb__230) token)))
  | _ -> failwith "DT: impossible branch"
)))
# 311 "Vuna/Ir/Direct.vuna"
and v_matchBind = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ir in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__231, dtb__232, dtb__233) -> (match dtb__232 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__234, dtb__235, dtb__236) -> (match dtb__235 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__237, dtb__238, dtb__239) -> (match dtb__237 with
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> (match dtb__241 with
  | B_dData_dList.C_List__x58__x58_ (dtb__242, dtb__243) -> (match dtb__243 with
  | B_dData_dList.C_List_Nil -> (match dtb__239 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__244, dtb__245, dtb__246, dtb__247) -> (match dtb__247 with
  | B_dData_dList.C_List__x58__x58_ (dtb__248, dtb__249) -> (match dtb__248 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__250, dtb__251, dtb__252) -> (match dtb__250 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (match dtb__254 with
  | B_dData_dList.C_List_Nil -> (match dtb__249 with
  | B_dData_dList.C_List_Nil -> (if ((v_isEffThunk dtb__244) dtb__245) then (let nd_uscrut35 = dtb__252 in (match nd_uscrut35 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__255, dtb__256, dtb__257, dtb__258) -> (match dtb__257 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__259) -> (match dtb__258 with
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> (match dtb__261 with
  | B_dData_dList.C_List_Nil -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__240) dtb__259) then (let nd_uscrut45 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__260) in (match nd_uscrut45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (match dtb__263 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut50 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__260) in (match nd_uscrut50 with
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__264, dtb__265, dtb__266, dtb__267) -> (match dtb__266 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__268, dtb__269, dtb__270) -> (match dtb__269 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__271) -> (match dtb__270 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__272, dtb__273, dtb__274) -> (match dtb__273 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__275) -> (match dtb__274 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__276) -> (match dtb__267 with
  | B_dData_dList.C_List__x58__x58_ (dtb__277, dtb__278) -> (match dtb__278 with
  | B_dData_dList.C_List_Nil -> (if (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__242) dtb__271) then ((Vuna_dIr_dModel.v_sameBinderId dtb__262) dtb__275) else false) then ((Vuna_dIr_dModel.v_sameBinderId dtb__253) dtb__276) else false) then (let nd_uscrut68 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__277) in (match nd_uscrut68 with
  | B_dData_dList.C_List__x58__x58_ (dtb__279, dtb__280) -> (match dtb__280 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut73 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__277) in (match nd_uscrut73 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__281, dtb__282, dtb__283) -> (match dtb__282 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__284) -> (match dtb__283 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__285) -> (if (if ((Vuna_dIr_dModel.v_sameBinderId dtb__279) dtb__284) then ((Vuna_dIr_dModel.v_sameBinderId dtb__253) dtb__285) else false) then (B_dData_dMaybe.C_Maybe_Just (((((((((v_fuse eff) fuel) dtb__236) dtb__233) dtb__244) dtb__245) dtb__253) dtb__262))) else B_dData_dMaybe.C_Maybe_Nothing)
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
# 344 "Vuna/Ir/Direct.vuna"
and v_fuse = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (eAct : Vuna_dIr_dModel.t_Ir) (kAct : Vuna_dIr_dModel.t_Ir) (fam : string) (ctor : string) (u : Vuna_dIr_dModel.t_IrBinder) (a : Vuna_dIr_dModel.t_IrBinder) -> (let u2 = (v_safeBinder u) in (let a2 = (v_safeBinder a) in (let direct = (((v_directCallOf eff) eAct) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let arg = (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> dtb__288
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrVar (a2)), (Vuna_dIr_dModel.C_Ir_IrVar (u2))))
  | _ -> failwith "DT: impossible branch"
) in (let applied = ((v_applyCont kAct) arg) in (let body = ((((v_runAction eff) (fuel - 1)) applied) (Vuna_dIr_dModel.C_Ir_IrVar (u2))) in (let caseBody = (match (v_effFieldOf eAct) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)), dtb__286, body))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match direct with
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> body
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrCase (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, eAct, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (B_dData_dList.C_List__x58__x58_ (a2, B_dData_dList.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = body }, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, B_dData_dMaybe.C_Maybe_Nothing, (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (u2, B_dData_dList.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, caseBody)), B_dData_dList.C_List_Nil))))))))))))

# 369 "Vuna/Ir/Direct.vuna"
let rec v_directIr = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match (((v_matchBind eff) fuel) ir) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (((v_directIr eff) (fuel - 1)) dtb__289)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let ir1 = (((v_directChildren eff) (fuel - 1)) ir) in ir1)
  | _ -> failwith "DT: impossible branch"
)))
# 381 "Vuna/Ir/Direct.vuna"
and v_directChildren = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__290, dtb__291, dtb__292, dtb__293) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__290, dtb__291, dtb__292, (((v_directList eff) (fuel - 1)) dtb__293)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__294, dtb__295, dtb__296, dtb__297) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_directIr eff) (fuel - 1)) dtb__294), dtb__295, dtb__296, dtb__297))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__298, dtb__299, dtb__300, dtb__301) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_directIr eff) (fuel - 1)) dtb__298), dtb__299, (((v_directFields eff) (fuel - 1)) dtb__300), dtb__301))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__302, dtb__303) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__302, (((v_directList eff) (fuel - 1)) dtb__303)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__304, dtb__305, dtb__306) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__304, dtb__305, (((v_directIr eff) (fuel - 1)) dtb__306)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__307, dtb__308, dtb__309) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__307, (((v_directIr eff) (fuel - 1)) dtb__308), (((v_directIr eff) (fuel - 1)) dtb__309)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__310, dtb__311, dtb__312) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__310, dtb__311, (((v_directIr eff) (fuel - 1)) dtb__312)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__313, dtb__314, dtb__315) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__313, (((v_directIr eff) (fuel - 1)) dtb__314), (((v_directIr eff) (fuel - 1)) dtb__315)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__316) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_directIr eff) (fuel - 1)) dtb__316)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__317, dtb__318, dtb__319) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_directIr eff) (fuel - 1)) dtb__317), (((v_directIr eff) (fuel - 1)) dtb__318), (((v_directIr eff) (fuel - 1)) dtb__319)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__320, dtb__321, dtb__322, dtb__323) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__320, dtb__321, (((v_directIr eff) (fuel - 1)) dtb__322), (((v_directAlts eff) (fuel - 1)) dtb__323)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__324, dtb__325, dtb__326, dtb__327, dtb__328) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_directIr eff) (fuel - 1)) dtb__324), dtb__325, (((v_directAltM eff) (fuel - 1)) dtb__326), (((v_directAltM eff) (fuel - 1)) dtb__327), (((v_directAltM eff) (fuel - 1)) dtb__328)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__329) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_directList eff) (fuel - 1)) dtb__329)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__330, dtb__331, dtb__332, dtb__333, dtb__334) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__330, dtb__331, dtb__332, dtb__333, (((v_directIr eff) (fuel - 1)) dtb__334)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__335) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__336) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__337) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__338) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__339) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__340) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__341) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 409 "Vuna/Ir/Direct.vuna"
and v_directList = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__342, dtb__343) -> (B_dData_dList.C_List__x58__x58_ ((((v_directIr eff) (fuel - 1)) dtb__342), (((v_directList eff) (fuel - 1)) dtb__343)))
  | _ -> failwith "DT: impossible branch"
)))
# 418 "Vuna/Ir/Direct.vuna"
and v_directFields = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__344); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_directIr eff) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__344)) }, (((v_directFields eff) (fuel - 1)) dtb__345)))
  | _ -> failwith "DT: impossible branch"
)))
# 427 "Vuna/Ir/Direct.vuna"
and v_directAlts = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__346).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__346).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__346).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_directAlts eff) (fuel - 1)) dtb__347)))
  | _ -> failwith "DT: impossible branch"
)))
# 436 "Vuna/Ir/Direct.vuna"
and v_directAltM = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__348).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__348).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_directIr eff) (fuel - 1)) (dtb__348).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 484 "Vuna/Ir/Direct.vuna"
let rec v_renameAll = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__351, dtb__352) -> (((v_renameAll dtb__350) dtb__352) (((v_substIr dtb__349) (Vuna_dIr_dModel.C_Ir_IrVar (dtb__351))) mc2))
  | _ -> mc2
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 448 "Vuna/Ir/Direct.vuna"
let rec v_safeIr = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__353, dtb__354, dtb__355) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__353) in (let body2 = (((v_renameAll dtb__353) bs2) dtb__355) in (Vuna_dIr_dModel.C_Ir_IrLam (bs2, dtb__354, ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__356, dtb__357, dtb__358) -> (let bs2 = ((B_dData_dList.v_map v_safeBinder) dtb__356) in (let body2 = (((v_renameAll dtb__356) bs2) dtb__358) in (Vuna_dIr_dModel.C_Ir_IrLet (bs2, ((v_safeIr (fuel - 1)) dtb__357), ((v_safeIr (fuel - 1)) body2)))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__359, dtb__360, dtb__361, dtb__362) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__359, dtb__360, ((v_safeIr (fuel - 1)) dtb__361), ((v_safeAlts (fuel - 1)) dtb__362)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__363, dtb__364, dtb__365, dtb__366, dtb__367) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_safeIr (fuel - 1)) dtb__363), dtb__364, ((v_safeAltM (fuel - 1)) dtb__365), ((v_safeAltM (fuel - 1)) dtb__366), ((v_safeAltM (fuel - 1)) dtb__367)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__368, dtb__369, dtb__370, dtb__371) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__368, dtb__369, dtb__370, ((v_safeList (fuel - 1)) dtb__371)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__372, dtb__373, dtb__374, dtb__375) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_safeIr (fuel - 1)) dtb__372), dtb__373, dtb__374, dtb__375))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__376, dtb__377, dtb__378, dtb__379) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_safeIr (fuel - 1)) dtb__376), dtb__377, ((v_safeFields (fuel - 1)) dtb__378), dtb__379))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__380, dtb__381, dtb__382) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__380, dtb__381, ((v_safeIr (fuel - 1)) dtb__382)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__383, dtb__384, dtb__385) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__383, ((v_safeIr (fuel - 1)) dtb__384), ((v_safeIr (fuel - 1)) dtb__385)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__386) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_safeIr (fuel - 1)) dtb__386)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__387, dtb__388, dtb__389) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_safeIr (fuel - 1)) dtb__387), ((v_safeIr (fuel - 1)) dtb__388), ((v_safeIr (fuel - 1)) dtb__389)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__390) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_safeList (fuel - 1)) dtb__390)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__391, dtb__392, dtb__393, dtb__394, dtb__395) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__391, dtb__392, dtb__393, dtb__394, ((v_safeIr (fuel - 1)) dtb__395)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__396) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__397) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__398) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__399, dtb__400) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__401) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__402) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__403) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__404) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 489 "Vuna/Ir/Direct.vuna"
and v_safeList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__405, dtb__406) -> (B_dData_dList.C_List__x58__x58_ (((v_safeIr (fuel - 1)) dtb__405), ((v_safeList (fuel - 1)) dtb__406)))
  | _ -> failwith "DT: impossible branch"
)))
# 498 "Vuna/Ir/Direct.vuna"
and v_safeFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__407); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_safeIr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__407)) }, ((v_safeFields (fuel - 1)) dtb__408)))
  | _ -> failwith "DT: impossible branch"
)))
# 507 "Vuna/Ir/Direct.vuna"
and v_safeAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__409, dtb__410) -> (B_dData_dList.C_List__x58__x58_ (((v_safeAlt (fuel - 1)) dtb__409), ((v_safeAlts (fuel - 1)) dtb__410)))
  | _ -> failwith "DT: impossible branch"
)))
# 516 "Vuna/Ir/Direct.vuna"
and v_safeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__411) -> (B_dData_dMaybe.C_Maybe_Just (((v_safeAlt (fuel - 1)) dtb__411)))
  | _ -> failwith "DT: impossible branch"
)))
# 525 "Vuna/Ir/Direct.vuna"
and v_safeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (let bs = (a).Vuna_dIr_dModel.f_IrAlt_irAltBinders in (let bs2 = ((B_dData_dList.v_map v_safeBinder) bs) in (let body2 = (((v_renameAll bs) bs2) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (a).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = bs2; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_safeIr (fuel - 1)) body2) }))))

# 541 "Vuna/Ir/Direct.vuna"
let rec v_irTyPeel = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrTy) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__412, dtb__413) -> (if (dtb__412 = Vuna_dIr_dModel.v_irEffTypeName) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__414, dtb__415) -> ((v_irTyPeel (mc0 + 1)) dtb__415)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 537 "Vuna/Ir/Direct.vuna"
let v_irTyEffArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__416) -> ((v_irTyPeel 0) dtb__416)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 546 "Vuna/Ir/Direct.vuna"
let v_effPairOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (v_irTyEffArity (Vuna_dIr_dModel.v_irDefTy d)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__417) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__417 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Ir/Direct.vuna"
let[@tail_mod_cons] rec v_effPairsOfDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__418, dtb__419) -> (match (v_effPairOfDef dtb__418) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__420) -> (B_dData_dList.C_List__x58__x58_ (dtb__420, (v_effPairsOfDefs dtb__419)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_effPairsOfDefs dtb__419)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Ir/Direct.vuna"
let v_effPairsOfGroup = (fun (g : Vuna_dIr_dModel.t_IrGroup) -> (v_effPairsOfDefs (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs))

# 568 "Vuna/Ir/Direct.vuna"
let rec v_effArityLookup = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__421, dtb__422) -> (match dtb__421 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__423; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__424 } -> (if (dtb__423 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__424)) else ((v_effArityLookup mc0) dtb__422))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 562 "Vuna/Ir/Direct.vuna"
let v_effWithUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (pairs : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (n : string) -> (match (eff n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__425) -> (B_dData_dMaybe.C_Maybe_Just (dtb__425))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityLookup n) pairs)
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Ir/Direct.vuna"
let v_etaTwin = (fun (n : string) (ar0 : int) (u : Vuna_dIr_dModel.t_IrBinder) -> (let xs = ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (2200000000 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("__eta" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) ar0)) in (let argVars = ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (x)))) xs) in (let action = ((v_applyAll (Vuna_dIr_dModel.C_Ir_IrGlobal (n))) argVars) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append xs) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, (Vuna_dIr_dModel.C_Ir_IrCast (B_dData_dMaybe.C_Maybe_Nothing, B_dData_dMaybe.C_Maybe_Nothing, action)), (Vuna_dIr_dModel.C_Ir_IrVar (u))))))))))

# 587 "Vuna/Ir/Direct.vuna"
let rec v_anyHasEff = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match xs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (if ((v_hasEffNode (fuel - 1)) dtb__426) then true else ((v_anyHasEff (fuel - 1)) dtb__427))
  | _ -> failwith "DT: impossible branch"
)))
# 596 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeField = (fun (fuel : int) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> ((v_hasEffNode (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)))
# 599 "Vuna/Ir/Direct.vuna"
and v_anyHasEffField = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match fs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (if ((v_hasEffNodeField (fuel - 1)) dtb__428) then true else ((v_anyHasEffField (fuel - 1)) dtb__429))
  | _ -> failwith "DT: impossible branch"
)))
# 608 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAlt = (fun (fuel : int) (a : Vuna_dIr_dModel.t_IrAlt) -> ((v_hasEffNode (fuel - 1)) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 611 "Vuna/Ir/Direct.vuna"
and v_anyHasEffAlt = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then false else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__430, dtb__431) -> (if ((v_hasEffNodeAlt (fuel - 1)) dtb__430) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__431))
  | _ -> failwith "DT: impossible branch"
)))
# 620 "Vuna/Ir/Direct.vuna"
and v_hasEffNodeAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then false else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> ((v_hasEffNodeAlt (fuel - 1)) dtb__432)
  | _ -> failwith "DT: impossible branch"
)))
# 629 "Vuna/Ir/Direct.vuna"
and v_hasEffNode = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__433, dtb__434, dtb__435, dtb__436) -> (if ((v_isEffThunk dtb__433) dtb__434) then true else ((v_anyHasEff (fuel - 1)) dtb__436))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__437, dtb__438, dtb__439, dtb__440, dtb__441) -> true
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__442, dtb__443, dtb__444) -> ((v_hasEffNode (fuel - 1)) dtb__444)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__445, dtb__446, dtb__447) -> (if ((v_hasEffNode (fuel - 1)) dtb__446) then true else ((v_hasEffNode (fuel - 1)) dtb__447))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__448, dtb__449, dtb__450) -> (if ((v_hasEffNode (fuel - 1)) dtb__449) then true else ((v_hasEffNode (fuel - 1)) dtb__450))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__451, dtb__452) -> ((v_anyHasEff (fuel - 1)) dtb__452)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__453, dtb__454, dtb__455, dtb__456) -> (if ((v_hasEffNode (fuel - 1)) dtb__455) then true else ((v_anyHasEffAlt (fuel - 1)) dtb__456))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__457, dtb__458, dtb__459, dtb__460, dtb__461) -> (if (if (if ((v_hasEffNode (fuel - 1)) dtb__457) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__459)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__460)) then true else ((v_hasEffNodeAltM (fuel - 1)) dtb__461))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__462, dtb__463, dtb__464, dtb__465) -> ((v_hasEffNode (fuel - 1)) dtb__462)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__466, dtb__467, dtb__468, dtb__469) -> (if ((v_hasEffNode (fuel - 1)) dtb__466) then true else ((v_anyHasEffField (fuel - 1)) dtb__468))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__470, dtb__471, dtb__472) -> ((v_hasEffNode (fuel - 1)) dtb__472)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__473) -> ((v_hasEffNode (fuel - 1)) dtb__473)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__474, dtb__475, dtb__476) -> (if (if ((v_hasEffNode (fuel - 1)) dtb__474) then true else ((v_hasEffNode (fuel - 1)) dtb__475)) then true else ((v_hasEffNode (fuel - 1)) dtb__476))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__477) -> ((v_anyHasEff (fuel - 1)) dtb__477)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__478) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__479) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__480) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__481) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__482) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__483) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__484) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 658 "Vuna/Ir/Direct.vuna"
let v_directOriginal = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__485, dtb__486, dtb__487, dtb__488, dtb__489, dtb__490, dtb__491, dtb__492) -> (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__489)))) dtb__489) in (let body2 = (if ((v_hasEffNode (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__489)))) dtb__489) then ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) body1) else body1) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__485, dtb__486, dtb__487, dtb__488, body2, dtb__490, dtb__491, dtb__492))))
  | _ -> mc1
))

# 671 "Vuna/Ir/Direct.vuna"
let v_directTwin = (fun (mc0 : (string) -> int B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__493, dtb__494, dtb__495, dtb__496, dtb__497, dtb__498, dtb__499, dtb__500) -> (match (mc0 dtb__493) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__501) -> (if (dtb__501 > 0) then (let body1 = (((v_directIr mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__497)))) dtb__497) in (let u = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - 2100000000); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("__effTok")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (let twinBody = (match body1 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__502, dtb__503, dtb__504) -> (if ((v_listLen dtb__502) = dtb__501) then (let b2 = ((((v_runAction mc0) (128 + (8 * (Vuna_dIr_dModel.v_irSize dtb__504)))) dtb__504) (Vuna_dIr_dModel.C_Ir_IrVar (u))) in (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_append dtb__502) (B_dData_dList.C_List__x58__x58_ (u, B_dData_dList.C_List_Nil))), B_dData_dMaybe.C_Maybe_Nothing, ((v_safeIr (256 + (8 * (Vuna_dIr_dModel.v_irSize b2)))) b2)))) else (((v_etaTwin dtb__493) dtb__501) u))
  | _ -> (((v_etaTwin dtb__493) dtb__501) u)
) in (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef ((dtb__493 ^ "__direct"), (dtb__501 + 1), dtb__495, dtb__496, twinBody, dtb__498, dtb__499, dtb__500)), B_dData_dList.C_List_Nil))))) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 698 "Vuna/Ir/Direct.vuna"
let v_directGroup = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (g : Vuna_dIr_dModel.t_IrGroup) -> (let originals = ((B_dData_dList.v_map (v_directOriginal eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (let twins = ((B_dData_dList.v_concatMap (v_directTwin eff)) (g).Vuna_dIr_dModel.f_IrGroup_irGroupDefs) in (if (g).Vuna_dIr_dModel.f_IrGroup_irGroupIsRec then (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = true; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_append originals) twins) }, B_dData_dList.C_List_Nil)) else (match twins with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, B_dData_dList.C_List_Nil))
  | _ -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = originals }, (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = false; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = twins }, B_dData_dList.C_List_Nil))))
)))))

# 710 "Vuna/Ir/Direct.vuna"
let v_directUnit = (fun (eff : (string) -> int B_dData_dMaybe.t_Maybe) (u : Vuna_dIr_dModel.t_IrUnit) -> (let unitPairs = ((B_dData_dList.v_concatMap v_effPairsOfGroup) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let eff2 = ((v_effWithUnit eff) unitPairs) in { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = ((B_dData_dList.v_concatMap (v_directGroup eff2)) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups); Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (u).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (u).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry })))
