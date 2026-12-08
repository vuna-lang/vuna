open Vuna_runtime
# 45 "app/Vuna/Target/Native/Devirt.vuna"
let v_devirtDepth = 8

# 89 "app/Vuna/Target/Native/Devirt.vuna"
let v_markChanged = (fun (p : (Vuna_dIr_dModel.t_Ir, bool) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = true })

# 240 "app/Vuna/Target/Native/Devirt.vuna"
let v_isDictFam = (fun (fam : string) -> ((B_dData_dString.v_startsWith "Dict_") fam))

# 244 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_findCtorAlt = (fun (mc0 : string) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match (dtb__0).Vuna_dIr_dModel.f_IrAlt_irAltCtor with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (if (if ((B_dData_dTuple_dOps.v_firstOf dtb__2) = mc0) then ((B_dData_dTuple_dOps.v_secondOf dtb__2) = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else (((v_findCtorAlt mc0) mc1) dtb__1))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCtorAlt mc0) mc1) dtb__1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 259 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_zipKept = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (if (dtb__3).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((v_zipKept dtb__4) mc1) else (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (match ((v_zipKept dtb__4) dtb__6) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__3; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__5 }, dtb__7))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 281 "app/Vuna/Target/Native/Devirt.vuna"
let v_isTrivialIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__10) -> true
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__11) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__12) -> true
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__13) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__14) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__15) -> true
  | _ -> false
))

# 291 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_isValueIr = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (if (v_isTrivialIr ir) then true else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__16, dtb__17, dtb__18) -> true
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__19) -> true
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__20, dtb__21, dtb__22) -> (v_isValueIr dtb__22)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__23, dtb__24, dtb__25, dtb__26) -> (v_allValueIr dtb__26)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__27, dtb__28, dtb__29, dtb__30) -> (v_isValueIr dtb__27)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__31) -> (v_isValueIr dtb__31)
  | _ -> false
)))
# 307 "app/Vuna/Target/Native/Devirt.vuna"
and v_allValueIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__32, dtb__33) -> (if (v_isValueIr dtb__32) then (v_allValueIr dtb__33) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 314 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_substOne = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__34, dtb__35, dtb__36, dtb__37, (((v_substOne mc0) mc1) dtb__38)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__39) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_substOne mc0) mc1) x))) dtb__39)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__40) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_substOne mc0) mc1) dtb__40)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__41, dtb__42, dtb__43) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__41, dtb__42, (((v_substOne mc0) mc1) dtb__43)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__44, dtb__45) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__44, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_substOne mc0) mc1) x))) dtb__45)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__46, dtb__47, dtb__48, dtb__49) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_substOne mc0) mc1) dtb__46), dtb__47, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_substOne mc0) mc1) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__48), dtb__49))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__50, dtb__51, dtb__52, dtb__53) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_substOne mc0) mc1) dtb__50), dtb__51, dtb__52, dtb__53))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__54, dtb__55, dtb__56, dtb__57) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__54, dtb__55, dtb__56, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_substOne mc0) mc1) x))) dtb__57)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__58, dtb__59, dtb__60, dtb__61, dtb__62) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_substOne mc0) mc1) dtb__58), dtb__59, (((v_substAltM mc0) mc1) dtb__60), (((v_substAltM mc0) mc1) dtb__61), (((v_substAltM mc0) mc1) dtb__62)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__63, dtb__64, dtb__65, dtb__66) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__63, dtb__64, (((v_substOne mc0) mc1) dtb__65), ((B_dData_dList.v_map ((v_substAltOne mc0) mc1)) dtb__66)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__67, dtb__68, dtb__69) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_substOne mc0) mc1) dtb__67), (((v_substOne mc0) mc1) dtb__68), (((v_substOne mc0) mc1) dtb__69)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__70, dtb__71, dtb__72) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__70, (((v_substOne mc0) mc1) dtb__71), (((v_substOne mc0) mc1) dtb__72)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__73, dtb__74, dtb__75) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__73, (((v_substOne mc0) mc1) dtb__74), (((v_substOne mc0) mc1) dtb__75)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__76, dtb__77, dtb__78) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__76, dtb__77, (((v_substOne mc0) mc1) dtb__78)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__79) -> (if ((dtb__79).Vuna_dIr_dModel.f_IrBinder_irBinderId = (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderId) then mc1 else (Vuna_dIr_dModel.C_Ir_IrVar (dtb__79)))
  | _ -> mc2
))
# 340 "app/Vuna/Target/Native/Devirt.vuna"
and v_substAltOne = (fun (b : Vuna_dIr_dModel.t_IrBinder) (repl : Vuna_dIr_dModel.t_Ir) (a : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (a).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (a).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substOne b) repl) (a).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 343 "app/Vuna/Target/Native/Devirt.vuna"
and v_substAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__80).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__80).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substOne mc0) mc1) (dtb__80).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 311 "app/Vuna/Target/Native/Devirt.vuna"
let v_substPairs = (fun (pairs : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (((B_dData_dList.v_foldl (fun (b : Vuna_dIr_dModel.t_Ir) (p : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> (((v_substOne (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_secondOf p)) b))) body) pairs))

# 348 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_usesBinderValue = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__81) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__82) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__83) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__84) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__85) -> 0
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__86) -> 0
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__87, dtb__88, dtb__89, dtb__90, dtb__91) -> ((v_usesBinderValue mc0) dtb__91)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__92) -> ((v_usesListValue mc0) dtb__92)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__93, dtb__94, dtb__95, dtb__96, dtb__97) -> (((v_usesBinderValue mc0) dtb__93) + (((v_usesAltMValue mc0) dtb__95) + (((v_usesAltMValue mc0) dtb__96) + ((v_usesAltMValue mc0) dtb__97))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__98, dtb__99, dtb__100, dtb__101) -> (((v_usesBinderValue mc0) dtb__100) + ((v_sumAltsValue mc0) dtb__101))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__102, dtb__103, dtb__104) -> (((v_usesBinderValue mc0) dtb__102) + (((v_usesBinderValue mc0) dtb__103) + ((v_usesBinderValue mc0) dtb__104)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__105) -> ((v_usesBinderValue mc0) dtb__105)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__106, dtb__107, dtb__108) -> (((v_usesBinderValue mc0) dtb__107) + ((v_usesBinderValue mc0) dtb__108))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__109, dtb__110, dtb__111) -> ((v_usesBinderValue mc0) dtb__111)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__112, dtb__113, dtb__114) -> (((v_usesBinderValue mc0) dtb__113) + ((v_usesBinderValue mc0) dtb__114))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__115, dtb__116, dtb__117) -> ((v_usesBinderValue mc0) dtb__117)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__118, dtb__119) -> ((v_usesListValue mc0) dtb__119)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__120, dtb__121, dtb__122, dtb__123) -> (((v_usesBinderValue mc0) dtb__120) + ((v_sumFieldsValue mc0) dtb__122))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__124, dtb__125, dtb__126, dtb__127) -> ((v_usesBinderValue mc0) dtb__124)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__128, dtb__129, dtb__130, dtb__131) -> ((v_usesListValue mc0) dtb__131)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__132) -> (if ((dtb__132).Vuna_dIr_dModel.f_IrBinder_irBinderId = (mc0).Vuna_dIr_dModel.f_IrBinder_irBinderId) then 1 else 0)
  | _ -> failwith "DT: impossible branch"
))
# 372 "app/Vuna/Target/Native/Devirt.vuna"
and v_usesListValue = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__133, dtb__134) -> (((v_usesBinderValue mc0) dtb__133) + ((v_usesListValue mc0) dtb__134))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 376 "app/Vuna/Target/Native/Devirt.vuna"
and v_sumFieldsValue = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__135, dtb__136) -> (((v_usesBinderValue mc0) (B_dData_dTuple_dOps.v_secondOf dtb__135)) + ((v_sumFieldsValue mc0) dtb__136))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 380 "app/Vuna/Target/Native/Devirt.vuna"
and v_sumAltsValue = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__137, dtb__138) -> (((v_usesBinderValue mc0) (dtb__137).Vuna_dIr_dModel.f_IrAlt_irAltBody) + ((v_sumAltsValue mc0) dtb__138))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 384 "app/Vuna/Target/Native/Devirt.vuna"
and v_usesAltMValue = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> ((v_usesBinderValue mc0) (dtb__139).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 273 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_pairsValueOk = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__140, dtb__141) -> (let b = (B_dData_dTuple_dOps.v_firstOf dtb__140) in (let a = (B_dData_dTuple_dOps.v_secondOf dtb__140) in (if (if (v_isTrivialIr a) then true else (if (v_isValueIr a) then (((v_usesBinderValue b) mc0) <= 1) else false)) then ((v_pairsValueOk mc0) dtb__141) else false)))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 252 "app/Vuna/Target/Native/Devirt.vuna"
let v_substAltValue = (fun (_u : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (alt : Vuna_dIr_dModel.t_IrAlt) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match ((v_zipKept (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (if ((v_pairsValueOk (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) dtb__142) then (B_dData_dMaybe.C_Maybe_Just (((v_substPairs dtb__142) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 407 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_allErased = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__143, dtb__144) -> (if (dtb__143).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_allErased dtb__144) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 401 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_stripCaf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__145, dtb__146, dtb__147) -> (if (v_allErased dtb__145) then (v_stripCaf dtb__147) else (Vuna_dIr_dModel.C_Ir_IrLam (dtb__145, dtb__146, dtb__147)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__148) -> (v_stripCaf dtb__148)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__149, dtb__150, dtb__151) -> (v_stripCaf dtb__151)
  | _ -> mc0
))

# 389 "app/Vuna/Target/Native/Devirt.vuna"
let v_cafCtorOf = (fun (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (g : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) g) tbl) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__152) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (match (v_stripCaf dtb__153) with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__154, dtb__155, dtb__156, dtb__157) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__154; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__155; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__157 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 223 "app/Vuna/Target/Native/Devirt.vuna"
let v_foldGlobalCase = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__158) -> (let nd_uscrut4 = ((v_cafCtorOf mc0) dtb__158) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (match dtb__159 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__160; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__161; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__162 } -> (if (Core.v_not (v_isDictFam dtb__160)) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_findCtorAlt dtb__160) dtb__161) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (((v_substAltValue mc0) dtb__163) dtb__162)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 412 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_stripEraseCasts = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__164) -> (v_stripEraseCasts dtb__164)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__165, dtb__166, dtb__167) -> (v_stripEraseCasts dtb__167)
  | _ -> mc0
))

# 417 "app/Vuna/Target/Native/Devirt.vuna"
let v_isEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List_Nil -> true
  | _ -> false
))

# 421 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_pickArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__168)) else ((v_pickArg dtb__169) (mc1 - 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 207 "app/Vuna/Target/Native/Devirt.vuna"
let v_resolveProj = (fun (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (g : string) (fam : string) (field : string) -> (let nd_uscrut5 = ((v_cafCtorOf tbl) g) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (match dtb__170 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__171; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__172; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__173 } -> (if (if (dtb__171 <> fam) then true else (Core.v_not (v_isDictFam dtb__171))) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Vuna_dIr_dFamilyShape.v_irRecordPosOf ((Vuna_dIr_dModel.v_irSharedRecordFieldsOf fam) recs)) field) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (match ((v_pickArg dtb__173) dtb__174) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (if (v_isValueIr dtb__175) then (B_dData_dMaybe.C_Maybe_Just (dtb__175)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 50 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_devirtIr = (fun (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (depth : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (if (depth <= 0) then (((((v_devirtKids tbl) recs) (fuel - 1)) 0) e) else (let nd_uscrut5 = e in (match nd_uscrut5 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__176, dtb__177) -> (match dtb__176 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__178) -> (match dtb__178 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match dtb__177 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (v_isEmptyList dtb__180) then (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e) else (v_markChanged (((((v_devirtIr tbl) recs) (fuel - 1)) (depth - 1)) ((Vuna_dIr_dSynthetic.v_applyAllIr (v_stripEraseCasts dtb__179)) dtb__180))))
  | Core.C_List_Nil -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__181, dtb__182, dtb__183) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut12 = head in (match nd_uscrut12 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__184) -> (match dtb__184 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__185) -> (match dtb__185 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match args with
  | Core.C_List__x58__x58_ (dtb__186, dtb__187) -> (if (v_isEmptyList dtb__187) then (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e) else (v_markChanged (((((v_devirtIr tbl) recs) (fuel - 1)) (depth - 1)) ((Vuna_dIr_dSynthetic.v_applyAllIr (v_stripEraseCasts dtb__186)) dtb__187))))
  | Core.C_List_Nil -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__188, dtb__189, dtb__190, dtb__191) -> (match (((v_foldGlobalCase tbl) dtb__190) dtb__191) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> (v_markChanged (((((v_devirtIr tbl) recs) (fuel - 1)) (depth - 1)) dtb__192))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_devirtCaseKids tbl) recs) (fuel - 1)) depth) dtb__188) dtb__189) dtb__190) dtb__191)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__193, dtb__194, dtb__195, dtb__196) -> (match dtb__193 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__197) -> (match (((((v_resolveProj tbl) recs) dtb__197) dtb__194) dtb__195) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (v_markChanged (((((v_devirtIr tbl) recs) (fuel - 1)) (depth - 1)) dtb__198))
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__197)), dtb__194, dtb__195, dtb__196)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)
  | _ -> (((((v_devirtKids tbl) recs) (fuel - 1)) depth) e)
)))))
# 93 "app/Vuna/Target/Native/Devirt.vuna"
and v_devirtKids = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc4 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__199) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__199)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__200) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrBool (dtb__200)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__201) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrStr (dtb__201)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__202) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (dtb__202)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__203) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRt (dtb__203)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__204) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__204)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__205) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrVar (dtb__205)); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__206, dtb__207, dtb__208, dtb__209, dtb__210) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__210) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__206, dtb__207, dtb__208, dtb__209, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__211) -> (let p = (((((v_devirtList mc0) mc1) mc2) mc3) dtb__211) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216) -> (let ps = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__212) in (let pz = (((((v_devirtAltM mc0) mc1) mc2) mc3) dtb__214) in (let psu = (((((v_devirtAltM mc0) mc1) mc2) mc3) dtb__215) in (let pca = (((((v_devirtAltM mc0) mc1) mc2) mc3) dtb__216) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf ps), dtb__213, (B_dData_dTuple_dOps.v_firstOf pz), (B_dData_dTuple_dOps.v_firstOf psu), (B_dData_dTuple_dOps.v_firstOf pca))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf ps) then true else (if (B_dData_dTuple_dOps.v_secondOf pz) then true else (if (B_dData_dTuple_dOps.v_secondOf psu) then true else (B_dData_dTuple_dOps.v_secondOf pca)))) }))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__217, dtb__218, dtb__219, dtb__220) -> ((((((((v_devirtCaseKids mc0) mc1) mc2) mc3) dtb__217) dtb__218) dtb__219) dtb__220)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__221, dtb__222, dtb__223) -> (let pc = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__221) in (let pt = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__222) in (let pe = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__223) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf pc), (B_dData_dTuple_dOps.v_firstOf pt), (B_dData_dTuple_dOps.v_firstOf pe))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf pc) then true else (if (B_dData_dTuple_dOps.v_secondOf pt) then true else (B_dData_dTuple_dOps.v_secondOf pe))) })))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__224) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__224) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__225, dtb__226, dtb__227) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__226) in (let q = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__227) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrApp (dtb__225, (B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__228, dtb__229, dtb__230) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__230) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__228, dtb__229, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__231, dtb__232, dtb__233) -> (let s = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__232) in (let b = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__233) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__231, (B_dData_dTuple_dOps.v_firstOf s), (B_dData_dTuple_dOps.v_firstOf b))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf s) then true else (B_dData_dTuple_dOps.v_secondOf b)) }))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__234, dtb__235, dtb__236) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__236) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__234, dtb__235, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__237, dtb__238) -> (let p = (((((v_devirtList mc0) mc1) mc2) mc3) dtb__238) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__237, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__239, dtb__240, dtb__241, dtb__242) -> (let b = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__239) in (let f = (((((v_devirtFields mc0) mc1) mc2) mc3) dtb__241) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf b), dtb__240, (B_dData_dTuple_dOps.v_firstOf f), dtb__242)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf b) then true else (B_dData_dTuple_dOps.v_secondOf f)) }))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__243, dtb__244, dtb__245, dtb__246) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__243) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf p), dtb__244, dtb__245, dtb__246)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__247, dtb__248, dtb__249, dtb__250) -> (let p = (((((v_devirtList mc0) mc1) mc2) mc3) dtb__250) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__247, dtb__248, dtb__249, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
))
# 165 "app/Vuna/Target/Native/Devirt.vuna"
and v_devirtCaseKids = (fun (tbl : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (depth : int) (ct : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (sc : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (let ps = (((((v_devirtIr tbl) recs) fuel) depth) sc) in (let pa = (((((v_devirtAlts tbl) recs) fuel) depth) alts) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (ct, rt, (B_dData_dTuple_dOps.v_firstOf ps), (B_dData_dTuple_dOps.v_firstOf pa))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf ps) then true else (B_dData_dTuple_dOps.v_secondOf pa)) })))
# 172 "app/Vuna/Target/Native/Devirt.vuna"
and v_devirtList = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) (mc4 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__251, dtb__252) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) dtb__251) in (let q = (((((v_devirtList mc0) mc1) mc2) mc3) dtb__252) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))
# 180 "app/Vuna/Target/Native/Devirt.vuna"
and v_devirtFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) (mc4 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__253, dtb__254) -> (let q = (((((v_devirtIr mc0) mc1) mc2) mc3) (B_dData_dTuple_dOps.v_secondOf dtb__253)) in (let r = (((((v_devirtFields mc0) mc1) mc2) mc3) dtb__254) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__253); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf q) }, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))
# 188 "app/Vuna/Target/Native/Devirt.vuna"
and v_devirtAlts = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) (mc4 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__255, dtb__256) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) (dtb__255).Vuna_dIr_dModel.f_IrAlt_irAltBody) in (let q = (((((v_devirtAlts mc0) mc1) mc2) mc3) dtb__256) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__255).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__255).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf p) }, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))
# 196 "app/Vuna/Target/Native/Devirt.vuna"
and v_devirtAltM = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) (mc4 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (let p = (((((v_devirtIr mc0) mc1) mc2) mc3) (dtb__257).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__257).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__257).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf p) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 37 "app/Vuna/Target/Native/Devirt.vuna"
let v_devirtDef = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__258, dtb__259, dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265) -> (let p = (((((v_devirtIr mc0) mc1) (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__262)))) v_devirtDepth) dtb__262) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__258, dtb__259, dtb__260, dtb__261, (B_dData_dTuple_dOps.v_firstOf p), dtb__263, dtb__264, dtb__265)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
))

# 30 "app/Vuna/Target/Native/Devirt.vuna"
let rec v_devirtDefsGo = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc3 : bool) (mc4 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__266, dtb__267) -> (let p = (((v_devirtDef mc0) mc1) dtb__266) in (((((v_devirtDefsGo mc0) mc1) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), mc2))) (if mc3 then true else (B_dData_dTuple_dOps.v_secondOf p))) dtb__267))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc2); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))

# 24 "app/Vuna/Target/Native/Devirt.vuna"
let v_devirtualizeDefs = (fun (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let tbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (((((v_devirtDefsGo tbl) recs) Core.C_List_Nil) false) defs)))
