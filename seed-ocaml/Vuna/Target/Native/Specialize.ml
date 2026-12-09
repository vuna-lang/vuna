open Vuna_runtime
type t_Sp = { f_Sp_spDefs : Vuna_dIr_dModel.t_IrDef Core.t_List; f_Sp_spClones : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_Sp_spNext : int; f_Sp_spCount : int; f_Sp_spPerDef : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List }

# 32 "app/Vuna/Target/Native/Specialize.vuna"
let[@tail_mod_cons] rec v_idsOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (Core.C_List__x58__x58_ ((dtb__0).Vuna_dIr_dModel.f_IrBinder_irBinderId, (v_idsOf dtb__1)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vuna/Target/Native/Specialize.vuna"
let v_wrapKey = (fun (s : string) -> (String.concat "" [(string_of_int (String.length s)); ":"; s]))

# 149 "app/Vuna/Target/Native/Specialize.vuna"
let v_ctorKeyOf = (fun (mc0 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (String.concat "" ["1"; (v_wrapKey (B_dData_dTuple_dOps.v_firstOf dtb__2)); (v_wrapKey (B_dData_dTuple_dOps.v_secondOf dtb__2))])
  | B_dData_dMaybe.C_Maybe_Nothing -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 161 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_tysKey = (fun (mc0 : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (String.concat "" ["1"; (v_tyKey1 dtb__3); (v_tysKey dtb__4)])
  | Core.C_List_Nil -> "0"
  | _ -> failwith "DT: impossible branch"
))
# 165 "app/Vuna/Target/Native/Specialize.vuna"
and v_tyKey1 = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__5, dtb__6) -> (String.concat "" ["F"; (v_wrapKey (v_tyKey1 dtb__5)); (v_wrapKey (v_tyKey1 dtb__6))])
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__7, dtb__8) -> (String.concat "" ["d"; (v_wrapKey dtb__7); (v_tysKey dtb__8)])
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__9) -> ("r" ^ (v_wrapKey (v_tyKey1 dtb__9)))
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__10) -> ("a" ^ (v_wrapKey (v_tyKey1 dtb__10)))
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> "x"
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> "o"
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> "f"
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> "b"
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> "s"
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> "i"
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__11) -> ("v" ^ (v_wrapKey (string_of_int dtb__11)))
  | _ -> failwith "DT: impossible branch"
))

# 153 "app/Vuna/Target/Native/Specialize.vuna"
let v_tyKey = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__12) -> ("1" ^ (v_tyKey1 dtb__12))
  | B_dData_dMaybe.C_Maybe_Nothing -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 134 "app/Vuna/Target/Native/Specialize.vuna"
let v_binderKey = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (String.concat "" [(v_wrapKey (string_of_int (b).Vuna_dIr_dModel.f_IrBinder_irBinderId)); (if (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased then "e" else "r"); (v_tyKey (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy)]))

# 138 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_bindersKey = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (String.concat "" ["1"; (v_binderKey dtb__13); (v_bindersKey dtb__14)])
  | Core.C_List_Nil -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 157 "app/Vuna/Target/Native/Specialize.vuna"
let v_tyListKey = (fun (mc0 : Vuna_dIr_dModel.t_IrTy Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ("1" ^ (v_tysKey dtb__15))
  | B_dData_dMaybe.C_Maybe_Nothing -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 90 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_irKey = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (v_wrapKey (v_irKeyBody ir)))
# 93 "app/Vuna/Target/Native/Specialize.vuna"
and v_irKeyBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__16, dtb__17, dtb__18, dtb__19, dtb__20) -> (String.concat "" ["h"; (v_wrapKey dtb__16); (v_wrapKey dtb__17); (v_tyKey (B_dData_dMaybe.C_Maybe_Just (dtb__18))); (v_wrapKey (string_of_int dtb__19)); (v_irKey dtb__20)])
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__21) -> ("y" ^ (v_irsKey dtb__21))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> (String.concat "" ["N"; (v_irKey dtb__22); (v_wrapKey (string_of_int dtb__23)); (v_altMaybeKey dtb__24); (v_altMaybeKey dtb__25); (v_altMaybeKey dtb__26)])
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__27, dtb__28, dtb__29, dtb__30) -> (String.concat "" ["K"; (v_tyKey dtb__27); (v_tyKey dtb__28); (v_irKey dtb__29); (v_altsKey dtb__30)])
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__31, dtb__32, dtb__33) -> (String.concat "" ["I"; (v_irKey dtb__31); (v_irKey dtb__32); (v_irKey dtb__33)])
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__34) -> ("e" ^ (v_irKey dtb__34))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__35, dtb__36, dtb__37) -> (String.concat "" ["a"; (v_irKey dtb__36); (v_irKey dtb__37)])
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__38, dtb__39, dtb__40) -> (String.concat "" ["L"; (v_bindersKey dtb__38); (v_tyKey dtb__39); (v_irKey dtb__40)])
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__41, dtb__42, dtb__43) -> (String.concat "" ["l"; (v_bindersKey dtb__41); (v_irKey dtb__42); (v_irKey dtb__43)])
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__44) -> ("f" ^ (v_wrapKey dtb__44))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__45) -> (if dtb__45 then "B1" else "B0")
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__46) -> ("s" ^ (v_wrapKey dtb__46))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__47) -> ("i" ^ (v_wrapKey (string_of_int dtb__47)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__48, dtb__49, dtb__50) -> (String.concat "" ["C"; (v_tyKey dtb__48); (v_tyKey dtb__49); (v_irKey dtb__50)])
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__51, dtb__52) -> (String.concat "" ["T"; (v_wrapKey (Vuna_dIr_dSym.v_irRtSymText dtb__51)); (v_irsKey dtb__52)])
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__53) -> ("t" ^ (v_wrapKey (Vuna_dIr_dSym.v_irRtSymText dtb__53)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__54, dtb__55, dtb__56, dtb__57) -> (String.concat "" ["u"; (v_irKey dtb__54); (v_wrapKey dtb__55); (v_fieldsKey dtb__56); (v_tyKey dtb__57)])
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__58, dtb__59, dtb__60, dtb__61) -> (String.concat "" ["j"; (v_irKey dtb__58); (v_wrapKey dtb__59); (v_wrapKey dtb__60); (v_tyKey dtb__61)])
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__62, dtb__63, dtb__64, dtb__65) -> (String.concat "" ["c"; (v_wrapKey dtb__62); (v_wrapKey dtb__63); (v_tyListKey dtb__64); (v_irsKey dtb__65)])
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__66) -> ("g" ^ (v_wrapKey dtb__66))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__67) -> ("v" ^ (v_binderKey dtb__67))
  | _ -> failwith "DT: impossible branch"
))
# 122 "app/Vuna/Target/Native/Specialize.vuna"
and v_irsKey = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (String.concat "" ["1"; (v_irKey dtb__68); (v_irsKey dtb__69)])
  | Core.C_List_Nil -> "0"
  | _ -> failwith "DT: impossible branch"
))
# 126 "app/Vuna/Target/Native/Specialize.vuna"
and v_fieldsKey = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__70, dtb__71) -> (String.concat "" ["1"; (v_wrapKey (B_dData_dTuple_dOps.v_firstOf dtb__70)); (v_irKey (B_dData_dTuple_dOps.v_secondOf dtb__70)); (v_fieldsKey dtb__71)])
  | Core.C_List_Nil -> "0"
  | _ -> failwith "DT: impossible branch"
))
# 130 "app/Vuna/Target/Native/Specialize.vuna"
and v_altsKey = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (String.concat "" ["1"; (v_altKey dtb__72); (v_altsKey dtb__73)])
  | Core.C_List_Nil -> "0"
  | _ -> failwith "DT: impossible branch"
))
# 142 "app/Vuna/Target/Native/Specialize.vuna"
and v_altKey = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> (String.concat "" [(v_wrapKey (v_ctorKeyOf (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor)); (v_bindersKey (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders); (v_irKey (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody)]))
# 145 "app/Vuna/Target/Native/Specialize.vuna"
and v_altMaybeKey = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> ("1" ^ (v_altKey dtb__74))
  | B_dData_dMaybe.C_Maybe_Nothing -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 254 "app/Vuna/Target/Native/Specialize.vuna"
let v_scalarArgSyms = (Core.C_List__x58__x58_ ("+", (Core.C_List__x58__x58_ ("-", (Core.C_List__x58__x58_ ("*", (Core.C_List__x58__x58_ ("bitAnd", (Core.C_List__x58__x58_ ("bitOr", (Core.C_List__x58__x58_ ("bitXor", (Core.C_List__x58__x58_ ("bitNot", (Core.C_List__x58__x58_ ("bitShl", (Core.C_List__x58__x58_ ("bitShr", (Core.C_List__x58__x58_ ("bi_eq_int", (Core.C_List__x58__x58_ ("bi_neq_int", (Core.C_List__x58__x58_ ("bi_lt_int", (Core.C_List__x58__x58_ ("bi_le_int", (Core.C_List__x58__x58_ ("bi_gt_int", (Core.C_List__x58__x58_ ("bi_ge_int", (Core.C_List__x58__x58_ ("bi_eq_bool", (Core.C_List__x58__x58_ ("bi_neq_bool", (Core.C_List__x58__x58_ ("bi_lt_bool", (Core.C_List__x58__x58_ ("bi_le_bool", (Core.C_List__x58__x58_ ("bi_gt_bool", (Core.C_List__x58__x58_ ("bi_ge_bool", (Core.C_List__x58__x58_ ("natAdd", (Core.C_List__x58__x58_ ("natSub", (Core.C_List__x58__x58_ ("natMul", (Core.C_List__x58__x58_ ("natToInt", (Core.C_List__x58__x58_ ("natFromInt", Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))

# 285 "app/Vuna/Target/Native/Specialize.vuna"
let v_isDivLike = (fun (mc0 : string) -> (if (mc0 = "/") then true else (if (mc0 = "%") then true else (if (mc0 = "mod") then true else false))))

# 291 "app/Vuna/Target/Native/Specialize.vuna"
let v_divisorSafe = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__76 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__77 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__79) -> (match dtb__78 with
  | Core.C_List_Nil -> (dtb__79 <> 0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 296 "app/Vuna/Target/Native/Specialize.vuna"
let[@tail_mod_cons] rec v_runtimeBindersOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if (dtb__80).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_runtimeBindersOf dtb__81) else (Core.C_List__x58__x58_ (dtb__80, (v_runtimeBindersOf dtb__81))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 301 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_existsDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__82) = mc0) then true else ((v_existsDef mc0) dtb__83))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 305 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_findDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__84) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__84)) else ((v_findDef mc0) dtb__85))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "app/Vuna/Target/Native/Specialize.vuna"
let v_partialArity = (fun (n : string) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let nd_uscrut2 = ((v_findDef n) defs) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match dtb__86 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__87, dtb__88, dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94) -> (match dtb__91 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__95, dtb__96, dtb__97) -> (B_dData_dMaybe.C_Maybe_Just ((Core.v_toInt (B_dData_dList.v_length (v_runtimeBindersOf dtb__95)))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 312 "app/Vuna/Target/Native/Specialize.vuna"
let v_isFunTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (match dtb__98 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__99, dtb__100) -> true
  | _ -> false
)
  | _ -> false
))

# 319 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_substIr = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__101, dtb__102, dtb__103, dtb__104, dtb__105) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__101, dtb__102, dtb__103, dtb__104, (((v_substIr mc0) mc1) dtb__105)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__106) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_substIr mc0) mc1) x))) dtb__106)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__107) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_substIr mc0) mc1) dtb__107)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__108, dtb__109, dtb__110) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__108, dtb__109, (((v_substIr mc0) mc1) dtb__110)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__111, dtb__112) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__111, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_substIr mc0) mc1) x))) dtb__112)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__113, dtb__114, dtb__115, dtb__116) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_substIr mc0) mc1) dtb__113), dtb__114, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_substIr mc0) mc1) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__115), dtb__116))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__117, dtb__118, dtb__119, dtb__120) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_substIr mc0) mc1) dtb__117), dtb__118, dtb__119, dtb__120))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__121, dtb__122, dtb__123, dtb__124) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__121, dtb__122, dtb__123, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_substIr mc0) mc1) x))) dtb__124)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_substIr mc0) mc1) dtb__125), dtb__126, (((v_substAltMaybe mc0) mc1) dtb__127), (((v_substAltMaybe mc0) mc1) dtb__128), (((v_substAltMaybe mc0) mc1) dtb__129)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__130, dtb__131, dtb__132, dtb__133) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__130, dtb__131, (((v_substIr mc0) mc1) dtb__132), ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_IrAlt) -> (((v_substAlt mc0) mc1) a))) dtb__133)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__134, dtb__135, dtb__136) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_substIr mc0) mc1) dtb__134), (((v_substIr mc0) mc1) dtb__135), (((v_substIr mc0) mc1) dtb__136)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__137, dtb__138, dtb__139) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__137, (((v_substIr mc0) mc1) dtb__138), (((v_substIr mc0) mc1) dtb__139)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__140, dtb__141, dtb__142) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__140, (((v_substIr mc0) mc1) dtb__141), (((v_substIr mc0) mc1) dtb__142)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__143, dtb__144, dtb__145) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__143, dtb__144, (((v_substIr mc0) mc1) dtb__145)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__146) -> (if ((dtb__146).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then mc1 else (Vuna_dIr_dModel.C_Ir_IrVar (dtb__146)))
  | _ -> mc2
))
# 350 "app/Vuna/Target/Native/Specialize.vuna"
and v_substAlt = (fun (id : int) (repl : Vuna_dIr_dModel.t_Ir) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substIr id) repl) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 353 "app/Vuna/Target/Native/Specialize.vuna"
and v_substAltMaybe = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (B_dData_dMaybe.C_Maybe_Just ((((v_substAlt mc0) mc1) dtb__147)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 407 "app/Vuna/Target/Native/Specialize.vuna"
let v_dropOne = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> dtb__149
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 411 "app/Vuna/Target/Native/Specialize.vuna"
let[@tail_mod_cons] rec v_dropOneAt = (fun (mc0 : int) mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (if (mc0 <= 0) then dtb__151 else (Core.C_List__x58__x58_ (dtb__150, ((v_dropOneAt (mc0 - 1)) dtb__151))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 404 "app/Vuna/Target/Native/Specialize.vuna"
let v_dropAt = (fun (n : int) xs -> (if (n <= 0) then (v_dropOne xs) else ((v_dropOneAt n) xs)))

# 419 "app/Vuna/Target/Native/Specialize.vuna"
let[@tail_mod_cons] rec v_dropRuntimeGo = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__152, dtb__153) -> (if (dtb__152).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (Core.C_List__x58__x58_ (dtb__152, ((v_dropRuntimeGo mc0) dtb__153))) else (if (mc0 <= 0) then dtb__153 else (Core.C_List__x58__x58_ (dtb__152, ((v_dropRuntimeGo (mc0 - 1)) dtb__153)))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 416 "app/Vuna/Target/Native/Specialize.vuna"
let v_dropRuntimeBinderAt = (fun (pos : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((v_dropRuntimeGo pos) bs))

# 426 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_callKeyAt = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just ((v_irKey dtb__154))) else ((v_callKeyAt (mc0 - 1)) dtb__155))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 360 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_rewriteSelf = (fun (fuel : int) (orig : string) (clone : string) (pos : int) (key : string) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__156, dtb__157, dtb__158) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp ir) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let args2 = ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) a))) args) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__159) -> (if (if (dtb__159 = orig) then (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) ((v_callKeyAt pos) args2)) (B_dData_dMaybe.C_Maybe_Just (key))) else false) then ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (clone))) ((v_dropAt pos) args2)) else ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__159))) args2))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) head)) args2)
)))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__160, dtb__161, dtb__162) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__160, dtb__161, ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__162)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__163, dtb__164, dtb__165) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__163, ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__164), ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__165)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__166, dtb__167, dtb__168) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__166), ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__167), ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__168)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__169, dtb__170, dtb__171, dtb__172) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__169, dtb__170, ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__171), ((B_dData_dList.v_map (((((v_rewriteAlt (fuel - 1)) orig) clone) pos) key)) dtb__172)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__173), dtb__174, ((((((v_rewriteAltM (fuel - 1)) orig) clone) pos) key) dtb__175), ((((((v_rewriteAltM (fuel - 1)) orig) clone) pos) key) dtb__176), ((((((v_rewriteAltM (fuel - 1)) orig) clone) pos) key) dtb__177)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__178, dtb__179, dtb__180, dtb__181) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__178, dtb__179, dtb__180, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) x))) dtb__181)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__182, dtb__183, dtb__184, dtb__185) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__182), dtb__183, dtb__184, dtb__185))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__186, dtb__187, dtb__188, dtb__189) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__186), dtb__187, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__188), dtb__189))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__190, dtb__191) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__190, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) x))) dtb__191)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__192, dtb__193, dtb__194) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__192, dtb__193, ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__194)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__195) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__195)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__196) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) x))) dtb__196)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__197, dtb__198, dtb__199, dtb__200, ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) dtb__201)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__202) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__203) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__204) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__205) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__206) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__207) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__208) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 396 "app/Vuna/Target/Native/Specialize.vuna"
and v_rewriteAlt = (fun (fuel : int) (orig : string) (clone : string) (pos : int) (key : string) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((((v_rewriteSelf (fuel - 1)) orig) clone) pos) key) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 400 "app/Vuna/Target/Native/Specialize.vuna"
and v_rewriteAltM = (fun (mc0 : int) (mc1 : string) (mc2 : string) (mc3 : int) (mc4 : string) (mc5 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_rewriteAlt (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__209)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 430 "app/Vuna/Target/Native/Specialize.vuna"
let v_isEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List_Nil -> true
  | _ -> false
))

# 434 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__210, dtb__211) -> (if (mc0 = dtb__210) then true else ((v_memInt mc0) dtb__211))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 39 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_freeVarsIn = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__212) -> ((B_dData_dList.v_concatMap (v_freeVarsIn mc0)) dtb__212)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__213, dtb__214, dtb__215) -> ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__213)) ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__214)) ((v_freeVarsIn mc0) dtb__215)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__216) -> ((v_freeVarsIn mc0) dtb__216)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__217, dtb__218, dtb__219) -> ((v_freeVarsIn mc0) dtb__219)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__220, dtb__221) -> ((B_dData_dList.v_concatMap (v_freeVarsIn mc0)) dtb__221)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__222, dtb__223, dtb__224, dtb__225) -> ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__222)) ((B_dData_dList.v_concatMap (v_freeVarsField mc0)) dtb__224))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__226, dtb__227, dtb__228, dtb__229) -> ((v_freeVarsIn mc0) dtb__226)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__230, dtb__231, dtb__232, dtb__233) -> ((B_dData_dList.v_concatMap (v_freeVarsIn mc0)) dtb__233)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> ((v_freeVarsIn mc0) dtb__238)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__239)) ((B_dData_dList.v_append ((v_freeVarsAltMaybe mc0) dtb__241)) ((B_dData_dList.v_append ((v_freeVarsAltMaybe mc0) dtb__242)) ((v_freeVarsAltMaybe mc0) dtb__243))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__244, dtb__245, dtb__246, dtb__247) -> ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__246)) ((B_dData_dList.v_concatMap (v_freeVarsAlt mc0)) dtb__247))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__248, dtb__249, dtb__250) -> ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__249)) ((v_freeVarsIn mc0) dtb__250))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__251, dtb__252, dtb__253) -> ((B_dData_dList.v_append ((v_freeVarsIn mc0) dtb__252)) ((v_freeVarsIn ((B_dData_dList.v_append (v_idsOf dtb__251)) mc0)) dtb__253))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__254, dtb__255, dtb__256) -> ((v_freeVarsIn ((B_dData_dList.v_append (v_idsOf dtb__254)) mc0)) dtb__256)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__257) -> (if ((v_memInt (dtb__257).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((dtb__257).Vuna_dIr_dModel.f_IrBinder_irBinderId, Core.C_List_Nil)))
  | _ -> Core.C_List_Nil
))
# 64 "app/Vuna/Target/Native/Specialize.vuna"
and v_freeVarsField = (fun (env : int Core.t_List) (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> ((v_freeVarsIn env) (B_dData_dTuple_dOps.v_secondOf p)))
# 67 "app/Vuna/Target/Native/Specialize.vuna"
and v_freeVarsAlt = (fun (env : int Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) -> ((v_freeVarsIn ((B_dData_dList.v_append (v_idsOf (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders)) env)) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 70 "app/Vuna/Target/Native/Specialize.vuna"
and v_freeVarsAltMaybe = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> ((v_freeVarsAlt mc0) dtb__258)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 36 "app/Vuna/Target/Native/Specialize.vuna"
let v_freeVarsOf = (fun (ir : Vuna_dIr_dModel.t_Ir) -> ((v_freeVarsIn Core.C_List_Nil) ir))

# 438 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__259, dtb__260) -> (if (mc0 = dtb__259) then true else ((v_memStr mc0) dtb__260))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 234 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_allSimpleArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__261, dtb__262) -> (if (v_simpleArg dtb__261) then (v_allSimpleArg dtb__262) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 238 "app/Vuna/Target/Native/Specialize.vuna"
and v_simpleArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__263, dtb__264) -> (if (v_isDivLike (Vuna_dIr_dSym.v_irRtSymText dtb__263)) then (if (v_divisorSafe dtb__264) then (v_allSimpleArg dtb__264) else false) else (if ((v_memStr (Vuna_dIr_dSym.v_irRtSymText dtb__263)) v_scalarArgSyms) then (v_allSimpleArg dtb__264) else false))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__265) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__266) -> true
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__267) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__268) -> true
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__269) -> true
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__270) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__271) -> true
  | _ -> false
))

# 183 "app/Vuna/Target/Native/Specialize.vuna"
let v_fnKeyOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (match ir with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__272) -> (if ((v_existsDef dtb__272) defs) then (B_dData_dMaybe.C_Maybe_Just ((v_irKey ir))) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__273) -> (B_dData_dMaybe.C_Maybe_Just ((v_irKey ir)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__274, dtb__275, dtb__276) -> (if (v_isEmptyList ((v_freeVarsIn (v_idsOf dtb__274)) dtb__276)) then (B_dData_dMaybe.C_Maybe_Just ((v_irKey ir))) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__277, dtb__278, dtb__279) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp ir) in (match (B_dData_dTuple_dOps.v_firstOf p) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__280) -> (match ((v_partialArity dtb__280) defs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (let args = (B_dData_dTuple_dOps.v_secondOf p) in (if (if (if (if (Core.v_not (v_isEmptyList args)) then ((B_dData_dList.v_length args) < dtb__281) else false) then (v_allSimpleArg args) else false) then (v_isEmptyList (v_freeVarsOf ir)) else false) then (B_dData_dMaybe.C_Maybe_Just ((v_irKey ir))) else B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__282) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__283, dtb__284, dtb__285, dtb__286) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__287, dtb__288, dtb__289, dtb__290) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__291, dtb__292, dtb__293, dtb__294) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__295, dtb__296) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__297, dtb__298, dtb__299) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__300) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__301) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__302) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__303) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__304, dtb__305, dtb__306) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__307) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__308, dtb__309, dtb__310) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__311, dtb__312, dtb__313, dtb__314) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__315, dtb__316, dtb__317, dtb__318, dtb__319) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__320) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__321, dtb__322, dtb__323, dtb__324, dtb__325) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 454 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_perDefOf = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__326, dtb__327) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__326) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__326) else ((v_perDefOf mc0) dtb__327))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 458 "app/Vuna/Target/Native/Specialize.vuna"
let[@tail_mod_cons] rec v_bumpPerDef = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__328, dtb__329) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__328) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dTuple_dOps.v_secondOf dtb__328) + 1) }, dtb__329)) else (Core.C_List__x58__x58_ (dtb__328, ((v_bumpPerDef mc0) dtb__329))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = 1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 463 "app/Vuna/Target/Native/Specialize.vuna"
let v_cloneBudget = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocSpecClonesPerProgram

# 466 "app/Vuna/Target/Native/Specialize.vuna"
let v_perDefBudget = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocSpecClonesPerDef

# 513 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_allErasedBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__330, dtb__331) -> (if (dtb__330).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_allErasedBinders dtb__331) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 506 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_stripDictBody = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__332, dtb__333, dtb__334) -> (if (v_allErasedBinders dtb__332) then (v_stripDictBody dtb__334) else (Vuna_dIr_dModel.C_Ir_IrLam (dtb__332, dtb__333, dtb__334)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__335) -> (v_stripDictBody dtb__335)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__336, dtb__337, dtb__338) -> (v_stripDictBody dtb__338)
  | _ -> mc0
))

# 492 "app/Vuna/Target/Native/Specialize.vuna"
let v_isDictGlobalArg = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__339) -> (match ((v_findDef dtb__339) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__340) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> (match (v_stripDictBody dtb__341) with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__342, dtb__343, dtb__344, dtb__345) -> ((B_dData_dString.v_startsWith "Dict_") dtb__342)
  | _ -> false
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 476 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_firstSpecGo = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> (match ((v_fnKeyOf mc0) dtb__348) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> (if (v_isFunTy (dtb__346).Vuna_dIr_dModel.f_IrBinder_irBinderTy) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__346; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 })) else (if ((v_isDictGlobalArg mc0) dtb__348) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__346; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 })) else ((((v_firstSpecGo mc0) dtb__347) mc2) dtb__349)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_firstSpecGo mc0) dtb__347) mc2) dtb__349)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 520 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_indexOfId = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__351, dtb__352) -> (if ((dtb__351).Vuna_dIr_dModel.f_IrBinder_irBinderId = (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderId) then mc2 else (((v_indexOfId mc0) dtb__352) (mc2 + 1)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 517 "app/Vuna/Target/Native/Specialize.vuna"
let v_indexOfBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (((v_indexOfId b) bs) 0))

# 470 "app/Vuna/Target/Native/Specialize.vuna"
let v_firstSpecializable = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (rbs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (inner : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (let nd_uscrut4 = ((((v_firstSpecGo defs) rbs) inner) args) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__353) -> (match dtb__353 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__354; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_indexOfBinder dtb__354) rbs); B_dData_dTuple.f_Tuple3_t3_u1 = (dtb__354).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__355 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 564 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_lookupClone = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__356) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__356))) else ((v_lookupClone mc0) dtb__357))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 526 "app/Vuna/Target/Native/Specialize.vuna"
let v_specializeCall = (fun (st : t_Sp) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match ((v_findDef name) (st).f_Sp_spDefs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__358) -> (match dtb__358 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__359, dtb__360, dtb__361, dtb__362, dtb__363, dtb__364, dtb__365, dtb__366) -> (match dtb__363 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__367, dtb__368, dtb__369) -> (let rbs = (v_runtimeBindersOf dtb__367) in (if ((B_dData_dList.v_length rbs) <> (B_dData_dList.v_length args)) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut17 = ((((v_firstSpecializable (st).f_Sp_spDefs) rbs) dtb__369) args) in (match nd_uscrut17 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (match dtb__370 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__371; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__372; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__373 } -> (let key = (String.concat "" [name; "@"; (string_of_int dtb__371); "@"; (v_irKey dtb__373)]) in (match ((v_lookupClone key) (st).f_Sp_spClones) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__374) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__374; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__371; B_dData_dTuple.f_Tuple3_t3_u2 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((st).f_Sp_spCount >= v_cloneBudget) then true else (((v_perDefOf name) (st).f_Sp_spPerDef) >= v_perDefBudget)) then B_dData_dMaybe.C_Maybe_Nothing else (let cn = (String.concat "" [name; "$s"; (string_of_int (st).f_Sp_spNext)]) in (let body1 = (((v_substIr dtb__372) dtb__373) dtb__369) in (let body2 = ((((((v_rewriteSelf (64 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) name) cn) dtb__371) (v_irKey dtb__373)) body1) in (let cloneBs = ((v_dropRuntimeBinderAt dtb__371) dtb__367) in (let cloneArity = (bi_natSub (B_dData_dList.v_length (v_runtimeBindersOf dtb__367)) 1) in (let clone = (Vuna_dIr_dModel.C_IrDef_IrDef (cn, cloneArity, (Vuna_dIr_dModel.v_irDefDeps dtb__358), (Vuna_dIr_dModel.v_irDefTy dtb__358), (Vuna_dIr_dModel.C_Ir_IrLam (cloneBs, dtb__368, body2)), (Vuna_dIr_dModel.v_irDefRecValueOk dtb__358), (Vuna_dIr_dModel.v_irDefInitGuard dtb__358), (Vuna_dIr_dModel.v_irDefSpan dtb__358))) in (let st1 = { f_Sp_spDefs = ((B_dData_dList.v_append (st).f_Sp_spDefs) (Core.C_List__x58__x58_ (clone, Core.C_List_Nil))); f_Sp_spClones = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = key; B_dData_dTuple.f_Tuple2_t2_u1 = cn }, (st).f_Sp_spClones)); f_Sp_spNext = ((st).f_Sp_spNext + 1); f_Sp_spCount = ((st).f_Sp_spCount + 1); f_Sp_spPerDef = ((v_bumpPerDef name) (st).f_Sp_spPerDef) } in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = cn; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__371; B_dData_dTuple.f_Tuple3_t3_u2 = st1 }))))))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 571 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_rwIr = (fun (fuel : int) (st : t_Sp) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__375, dtb__376, dtb__377) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp ir) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__378) -> (let nd_uscrut10 = (((v_specializeCall st) dtb__378) args) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let hP = (((v_rwIr (fuel - 1)) st) head) in (let aP = (((v_rwList (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf hP)) args) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf hP)) (B_dData_dTuple_dOps.v_firstOf aP)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf aP) }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (match dtb__379 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__380; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__381; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__382 } -> (let argsP = (((v_rwList (fuel - 1)) dtb__382) args) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__380))) ((v_dropAt dtb__381) (B_dData_dTuple_dOps.v_firstOf argsP))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf argsP) })
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (let hP = (((v_rwIr (fuel - 1)) st) head) in (let aP = (((v_rwList (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf hP)) args) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf hP)) (B_dData_dTuple_dOps.v_firstOf aP)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf aP) }))
))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__383, dtb__384, dtb__385) -> (let p = (((v_rwIr (fuel - 1)) st) dtb__385) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__383, dtb__384, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__386, dtb__387, dtb__388) -> (let s = (((v_rwIr (fuel - 1)) st) dtb__387) in (let b = (((v_rwIr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf s)) dtb__388) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__386, (B_dData_dTuple_dOps.v_firstOf s), (B_dData_dTuple_dOps.v_firstOf b))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf b) }))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__389, dtb__390, dtb__391) -> (let pc = (((v_rwIr (fuel - 1)) st) dtb__389) in (let pt = (((v_rwIr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf pc)) dtb__390) in (let pe = (((v_rwIr (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf pt)) dtb__391) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf pc), (B_dData_dTuple_dOps.v_firstOf pt), (B_dData_dTuple_dOps.v_firstOf pe))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pe) })))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__392, dtb__393, dtb__394, dtb__395) -> (let ps = (((v_rwIr (fuel - 1)) st) dtb__394) in (let pa = (((v_rwAlts (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf ps)) dtb__395) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__392, dtb__393, (B_dData_dTuple_dOps.v_firstOf ps), (B_dData_dTuple_dOps.v_firstOf pa))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pa) }))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__396, dtb__397, dtb__398, dtb__399, dtb__400) -> (let ps = (((v_rwIr (fuel - 1)) st) dtb__396) in (let pz = (((v_rwAltM (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf ps)) dtb__398) in (let psm = (((v_rwAltM (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf pz)) dtb__399) in (let pc = (((v_rwAltM (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf psm)) dtb__400) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf ps), dtb__397, (B_dData_dTuple_dOps.v_firstOf pz), (B_dData_dTuple_dOps.v_firstOf psm), (B_dData_dTuple_dOps.v_firstOf pc))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pc) }))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__401, dtb__402, dtb__403, dtb__404) -> (let p = (((v_rwList (fuel - 1)) st) dtb__404) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__401, dtb__402, dtb__403, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__405, dtb__406, dtb__407, dtb__408) -> (let p = (((v_rwIr (fuel - 1)) st) dtb__405) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf p), dtb__406, dtb__407, dtb__408)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__409, dtb__410, dtb__411, dtb__412) -> (let b = (((v_rwIr (fuel - 1)) st) dtb__409) in (let f = (((v_rwFields (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf b)) dtb__411) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf b), dtb__410, (B_dData_dTuple_dOps.v_firstOf f), dtb__412)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf f) }))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__413, dtb__414) -> (let p = (((v_rwList (fuel - 1)) st) dtb__414) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__413, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__415, dtb__416, dtb__417) -> (let p = (((v_rwIr (fuel - 1)) st) dtb__417) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__415, dtb__416, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__418) -> (let p = (((v_rwIr (fuel - 1)) st) dtb__418) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__419) -> (let p = (((v_rwList (fuel - 1)) st) dtb__419) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__420, dtb__421, dtb__422, dtb__423, dtb__424) -> (let p = (((v_rwIr (fuel - 1)) st) dtb__424) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__420, dtb__421, dtb__422, dtb__423, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__425) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__426) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__427) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__428) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__429) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__430) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__431) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | _ -> failwith "DT: impossible branch"
)))
# 667 "app/Vuna/Target/Native/Specialize.vuna"
and v_rwList = (fun (mc0 : int) (mc1 : t_Sp) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__432, dtb__433) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__432, dtb__433)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 } else (let px = (((v_rwIr (mc0 - 1)) mc1) dtb__432) in (let pr = (((v_rwList (mc0 - 1)) (B_dData_dTuple_dOps.v_secondOf px)) dtb__433) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf px), (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) })))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))
# 678 "app/Vuna/Target/Native/Specialize.vuna"
and v_rwFields = (fun (mc0 : int) (mc1 : t_Sp) (mc2 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__434, dtb__435) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__434, dtb__435)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 } else (let pv = (((v_rwIr (mc0 - 1)) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__434)) in (let pr = (((v_rwFields (mc0 - 1)) (B_dData_dTuple_dOps.v_secondOf pv)) dtb__435) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__434); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf pv) }, (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) })))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))
# 689 "app/Vuna/Target/Native/Specialize.vuna"
and v_rwAlt = (fun (fuel : int) (st : t_Sp) (alt : Vuna_dIr_dModel.t_IrAlt) -> (let p = (((v_rwIr (fuel - 1)) st) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }))
# 695 "app/Vuna/Target/Native/Specialize.vuna"
and v_rwAltM = (fun (mc0 : int) (mc1 : t_Sp) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (let p = (((v_rwAlt mc0) mc1) dtb__436) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))
# 702 "app/Vuna/Target/Native/Specialize.vuna"
and v_rwAlts = (fun (mc0 : int) (mc1 : t_Sp) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__437, dtb__438) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__437, dtb__438)); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 } else (let pa = (((v_rwAlt (mc0 - 1)) mc1) dtb__437) in (let pr = (((v_rwAlts (mc0 - 1)) (B_dData_dTuple_dOps.v_secondOf pa)) dtb__438) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf pa), (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) })))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 729 "app/Vuna/Target/Native/Specialize.vuna"
let v_replaceDefBody = (fun (n : string) (body : Vuna_dIr_dModel.t_Ir) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> (if ((Vuna_dIr_dModel.v_irDefName d) = n) then (match d with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__439, dtb__440, dtb__441, dtb__442, dtb__443, dtb__444, dtb__445, dtb__446) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__439, dtb__440, dtb__441, dtb__442, body, dtb__444, dtb__445, dtb__446))
  | _ -> d
) else d))) ds))

# 714 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_drain = (fun (mc0 : int) (mc1 : t_Sp) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__447, dtb__448) -> (if (mc0 <= 0) then mc1 else (match dtb__447 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__449, dtb__450, dtb__451, dtb__452, dtb__453, dtb__454, dtb__455, dtb__456) -> (let before = (B_dData_dList.v_length (mc1).f_Sp_spDefs) in (let p = (((v_rwIr (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__453)))) mc1) dtb__453) in (let st1 = (B_dData_dTuple_dOps.v_secondOf p) in (let st2 = { st1 with f_Sp_spDefs = (((v_replaceDefBody (Vuna_dIr_dModel.v_irDefName dtb__447)) (B_dData_dTuple_dOps.v_firstOf p)) (st1).f_Sp_spDefs) } in (((v_drain (mc0 - 1)) st2) ((B_dData_dList.v_append dtb__448) ((B_dData_dList.v_drop before) (st2).f_Sp_spDefs)))))))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 748 "app/Vuna/Target/Native/Specialize.vuna"
let rec v_specializeRounds = (fun (n : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (n <= 0) then defs else (let ds = ((((v_drain (((B_dData_dList.v_length defs) + v_cloneBudget) + 16)) { f_Sp_spDefs = defs; f_Sp_spClones = Core.C_List_Nil; f_Sp_spNext = (B_dData_dList.v_length defs); f_Sp_spCount = 0; f_Sp_spPerDef = Core.C_List_Nil }) defs)).f_Sp_spDefs in (if ((B_dData_dList.v_length ds) = (B_dData_dList.v_length defs)) then defs else ((v_specializeRounds (n - 1)) ds)))))

# 742 "app/Vuna/Target/Native/Specialize.vuna"
let v_specializeDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((v_specializeRounds 1) defs))

# 759 "app/Vuna/Target/Native/Specialize.vuna"
let v_originOf = (fun (name : string) -> (let nd_uscrut1 = ((B_dData_dString.v_split "$s") name) in (match nd_uscrut1 with
  | Core.C_List__x58__x58_ (dtb__457, dtb__458) -> (match dtb__458 with
  | Core.C_List__x58__x58_ (dtb__459, dtb__460) -> (B_dData_dMaybe.C_Maybe_Just (dtb__457))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 778 "app/Vuna/Target/Native/Specialize.vuna"
let v_putIfNew = (fun (s : string) (xs : string Core.t_List) -> (if ((v_memStr s) xs) then xs else (Core.C_List__x58__x58_ (s, xs))))

# 767 "app/Vuna/Target/Native/Specialize.vuna"
let v_recursiveNamesWithClones = (fun (recNames : string Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : string Core.t_List) (d : Vuna_dIr_dModel.t_IrDef) -> (let name = (Vuna_dIr_dModel.v_irDefName d) in (match (v_originOf name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__461) -> (if ((v_memStr dtb__461) recNames) then ((v_putIfNew name) acc) else acc)
  | B_dData_dMaybe.C_Maybe_Nothing -> acc
  | _ -> failwith "DT: impossible branch"
)))) recNames) defs))

# 445 "app/Vuna/Target/Native/Specialize.vuna"
let v_spDefs = (fun (p : t_Sp) -> (match p with
  | { f_Sp_spDefs = dtb__462; f_Sp_spClones = dtb__463; f_Sp_spNext = dtb__464; f_Sp_spCount = dtb__465; f_Sp_spPerDef = dtb__466 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 447 "app/Vuna/Target/Native/Specialize.vuna"
let v_spClones = (fun (p : t_Sp) -> (match p with
  | { f_Sp_spDefs = dtb__467; f_Sp_spClones = dtb__468; f_Sp_spNext = dtb__469; f_Sp_spCount = dtb__470; f_Sp_spPerDef = dtb__471 } -> dtb__468
  | _ -> failwith "DT: impossible branch"
))

# 448 "app/Vuna/Target/Native/Specialize.vuna"
let v_spNext = (fun (p : t_Sp) -> (match p with
  | { f_Sp_spDefs = dtb__472; f_Sp_spClones = dtb__473; f_Sp_spNext = dtb__474; f_Sp_spCount = dtb__475; f_Sp_spPerDef = dtb__476 } -> dtb__474
  | _ -> failwith "DT: impossible branch"
))

# 449 "app/Vuna/Target/Native/Specialize.vuna"
let v_spCount = (fun (p : t_Sp) -> (match p with
  | { f_Sp_spDefs = dtb__477; f_Sp_spClones = dtb__478; f_Sp_spNext = dtb__479; f_Sp_spCount = dtb__480; f_Sp_spPerDef = dtb__481 } -> dtb__480
  | _ -> failwith "DT: impossible branch"
))

# 451 "app/Vuna/Target/Native/Specialize.vuna"
let v_spPerDef = (fun (p : t_Sp) -> (match p with
  | { f_Sp_spDefs = dtb__482; f_Sp_spClones = dtb__483; f_Sp_spNext = dtb__484; f_Sp_spCount = dtb__485; f_Sp_spPerDef = dtb__486 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))
