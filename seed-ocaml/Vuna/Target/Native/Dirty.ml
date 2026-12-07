open Vuna_runtime
# 85 "app/Vuna/Target/Native/Dirty.vuna"
let v_mayDirtyAdd = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__2) -> (match dtb__1 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (match dtb__3 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__5) -> (match dtb__4 with
  | Core.C_List_Nil -> false
  | _ -> true
)
  | _ -> true
)
  | _ -> true
)
  | _ -> true
)
  | _ -> true
))

# 139 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_selfHead = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__6, dtb__7, dtb__8) -> ((v_selfHead mc0) dtb__7)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__9) -> (dtb__9 = mc0)
  | _ -> false
))

# 144 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_appArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__10, dtb__11, dtb__12) -> ((B_dData_dList.v_append (v_appArgs dtb__11)) (Core.C_List__x58__x58_ (dtb__12, Core.C_List_Nil)))
  | _ -> Core.C_List_Nil
))

# 99 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_selfArgLists = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__13, dtb__14, dtb__15, dtb__16) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__13)) ((v_selfArgListFields mc0) dtb__15))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__17, dtb__18, dtb__19, dtb__20) -> ((v_selfArgLists mc0) dtb__17)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__21, dtb__22, dtb__23, dtb__24) -> ((v_selfArgListMany mc0) dtb__24)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__25) -> ((v_selfArgListMany mc0) dtb__25)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__26)) ((B_dData_dList.v_append ((v_selfArgListAltM mc0) dtb__28)) ((B_dData_dList.v_append ((v_selfArgListAltM mc0) dtb__29)) ((v_selfArgListAltM mc0) dtb__30))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__31, dtb__32, dtb__33, dtb__34) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__33)) ((v_selfArgListAlts mc0) dtb__34))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__35, dtb__36, dtb__37) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__35)) ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__36)) ((v_selfArgLists mc0) dtb__37)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__38, dtb__39) -> ((v_selfArgListMany mc0) dtb__39)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__40, dtb__41, dtb__42) -> ((v_selfArgLists mc0) dtb__42)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__43, dtb__44, dtb__45) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__44)) ((v_selfArgLists mc0) dtb__45))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__46, dtb__47, dtb__48) -> ((v_selfArgLists mc0) dtb__48)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__49) -> ((v_selfArgLists mc0) dtb__49)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__50, dtb__51, dtb__52) -> (if ((v_selfHead mc0) dtb__51) then (Core.C_List__x58__x58_ ((v_appArgs mc1), Core.C_List_Nil)) else ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__51)) ((v_selfArgLists mc0) dtb__52)))
  | _ -> Core.C_List_Nil
))
# 121 "app/Vuna/Target/Native/Dirty.vuna"
and v_selfArgListMany = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__53, dtb__54) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__53)) ((v_selfArgListMany mc0) dtb__54))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 125 "app/Vuna/Target/Native/Dirty.vuna"
and v_selfArgListFields = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__55, dtb__56) -> ((B_dData_dList.v_append ((v_selfArgLists mc0) (B_dData_dTuple_dOps.v_secondOf dtb__55))) ((v_selfArgListFields mc0) dtb__56))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 130 "app/Vuna/Target/Native/Dirty.vuna"
and v_selfArgListAlts = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__57 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__59; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__60; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__61 } -> ((B_dData_dList.v_append ((v_selfArgLists mc0) dtb__61)) ((v_selfArgListAlts mc0) dtb__58))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 135 "app/Vuna/Target/Native/Dirty.vuna"
and v_selfArgListAltM = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (match dtb__62 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__63; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__64; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__65 } -> ((v_selfArgLists mc0) dtb__65)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 148 "app/Vuna/Target/Native/Dirty.vuna"
let v_binderIdOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderId)

# 193 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_containsSelf = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__66, dtb__67, dtb__68, dtb__69) -> (if ((v_containsSelf mc0) dtb__66) then true else ((v_anyFieldsSelf mc0) dtb__68))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__70, dtb__71, dtb__72, dtb__73) -> ((v_containsSelf mc0) dtb__70)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__74, dtb__75, dtb__76, dtb__77) -> ((v_anySelf mc0) dtb__77)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__78) -> ((v_anySelf mc0) dtb__78)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> (if (if (if ((v_containsSelf mc0) dtb__79) then true else ((v_anySelfAltM mc0) dtb__81)) then true else ((v_anySelfAltM mc0) dtb__82)) then true else ((v_anySelfAltM mc0) dtb__83))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__84, dtb__85, dtb__86, dtb__87) -> (if ((v_containsSelf mc0) dtb__86) then true else ((v_anySelfAlt mc0) dtb__87))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__88, dtb__89, dtb__90) -> (if (if ((v_containsSelf mc0) dtb__88) then true else ((v_containsSelf mc0) dtb__89)) then true else ((v_containsSelf mc0) dtb__90))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__91, dtb__92) -> ((v_anySelf mc0) dtb__92)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__93, dtb__94, dtb__95) -> (if ((v_containsSelf mc0) dtb__94) then true else ((v_containsSelf mc0) dtb__95))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__96, dtb__97, dtb__98) -> ((v_containsSelf mc0) dtb__98)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__99, dtb__100, dtb__101) -> (if ((v_containsSelf mc0) dtb__100) then true else ((v_containsSelf mc0) dtb__101))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__102, dtb__103, dtb__104) -> ((v_containsSelf mc0) dtb__104)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__105) -> ((v_containsSelf mc0) dtb__105)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__106) -> (dtb__106 = mc0)
  | _ -> false
))
# 211 "app/Vuna/Target/Native/Dirty.vuna"
and v_anySelf = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((v_containsSelf mc0) dtb__107) then true else ((v_anySelf mc0) dtb__108))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 215 "app/Vuna/Target/Native/Dirty.vuna"
and v_anyFieldsSelf = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__109, dtb__110) -> (if ((v_containsSelf mc0) (B_dData_dTuple_dOps.v_secondOf dtb__109)) then true else ((v_anyFieldsSelf mc0) dtb__110))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 219 "app/Vuna/Target/Native/Dirty.vuna"
and v_anySelfAlt = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__111 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__113; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__114; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__115 } -> (if ((v_containsSelf mc0) dtb__115) then true else ((v_anySelfAlt mc0) dtb__112))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 223 "app/Vuna/Target/Native/Dirty.vuna"
and v_anySelfAltM = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match dtb__116 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__117; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__118; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__119 } -> ((v_containsSelf mc0) dtb__119)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 261 "app/Vuna/Target/Native/Dirty.vuna"
let v_isBoolConnective = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__120) -> (match dtb__120 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtOrElse -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtAndThen -> true
  | _ -> false
)
  | _ -> false
))

# 270 "app/Vuna/Target/Native/Dirty.vuna"
let v_scalarChainSym = (fun (sym : string) -> (if (if (if (if (if (if (sym = "+") then true else (sym = "-")) then true else (sym = "*")) then true else (sym = "bitAnd")) then true else (sym = "bitOr")) then true else (sym = "bitXor")) then true else (sym = "bitNot")))

# 277 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_binderIdsOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__121, dtb__122, dtb__123) -> ((B_dData_dList.v_append (v_binderIdsOf dtb__121)) ((B_dData_dList.v_append (v_binderIdsOf dtb__122)) (v_binderIdsOf dtb__123)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__124, dtb__125) -> (v_anyBinderIds dtb__125)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__126) -> (v_binderIdsOf dtb__126)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__127, dtb__128, dtb__129) -> (v_binderIdsOf dtb__129)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__130) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__131) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__132) -> (Core.C_List__x58__x58_ ((v_binderIdOf dtb__132), Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))
# 287 "app/Vuna/Target/Native/Dirty.vuna"
and v_anyBinderIds = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__133, dtb__134) -> ((B_dData_dList.v_append (v_binderIdsOf dtb__133)) (v_anyBinderIds dtb__134))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 153 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_guardIds = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__135, dtb__136, dtb__137, dtb__138) -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__135)) ((v_anyGuardFields mc0) dtb__137))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__139, dtb__140, dtb__141, dtb__142) -> ((v_guardIds mc0) dtb__139)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__143, dtb__144, dtb__145, dtb__146) -> ((v_anyGuardIds mc0) dtb__146)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__147) -> ((v_anyGuardIds mc0) dtb__147)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__148, dtb__149, dtb__150, dtb__151, dtb__152) -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__148)) ((B_dData_dList.v_append ((v_anyGuardAltM mc0) dtb__150)) ((B_dData_dList.v_append ((v_anyGuardAltM mc0) dtb__151)) ((v_anyGuardAltM mc0) dtb__152))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__153, dtb__154, dtb__155, dtb__156) -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__155)) ((v_anyGuardAlts mc0) dtb__156))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__157, dtb__158) -> ((v_anyGuardIds mc0) dtb__158)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__159, dtb__160, dtb__161) -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__160)) ((v_guardIds mc0) dtb__161))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__162, dtb__163, dtb__164) -> ((v_guardIds mc0) dtb__164)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__165, dtb__166, dtb__167) -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__166)) ((v_guardIds mc0) dtb__167))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__168, dtb__169, dtb__170) -> ((v_guardIds mc0) dtb__170)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__171) -> ((v_guardIds mc0) dtb__171)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__172, dtb__173, dtb__174) -> (let st = ((v_containsSelf mc0) dtb__173) in (let se = ((v_containsSelf mc0) dtb__174) in (let here = (if (((Core.v__x47__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) st) se) then (v_binderIdsOf dtb__172) else Core.C_List_Nil) in ((B_dData_dList.v_append here) ((B_dData_dList.v_append ((v_guardIds mc0) dtb__172)) ((B_dData_dList.v_append ((v_guardIds mc0) dtb__173)) ((v_guardIds mc0) dtb__174)))))))
  | _ -> Core.C_List_Nil
))
# 177 "app/Vuna/Target/Native/Dirty.vuna"
and v_anyGuardIds = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__175, dtb__176) -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__175)) ((v_anyGuardIds mc0) dtb__176))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 181 "app/Vuna/Target/Native/Dirty.vuna"
and v_anyGuardFields = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__177, dtb__178) -> ((B_dData_dList.v_append ((v_guardIds mc0) (B_dData_dTuple_dOps.v_secondOf dtb__177))) ((v_anyGuardFields mc0) dtb__178))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 185 "app/Vuna/Target/Native/Dirty.vuna"
and v_anyGuardAlts = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (match dtb__179 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__181; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__182; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__183 } -> ((B_dData_dList.v_append ((v_guardIds mc0) dtb__183)) ((v_anyGuardAlts mc0) dtb__180))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 189 "app/Vuna/Target/Native/Dirty.vuna"
and v_anyGuardAltM = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (match dtb__184 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__185; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__186; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__187 } -> ((v_guardIds mc0) dtb__187)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 291 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__188, dtb__189) -> (if (mc0 = dtb__188) then true else ((v_memInt mc0) dtb__189))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 50 "app/Vuna/Target/Native/Dirty.vuna"
let v_addId = (fun (id : int) (ids : int Core.t_List) -> (if ((v_memInt id) ids) then ids else ((B_dData_dList.v_append ids) (Core.C_List__x58__x58_ (id, Core.C_List_Nil)))))

# 56 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_allIn = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__190, dtb__191) -> (if ((v_memInt dtb__190) mc1) then ((v_allIn dtb__191) mc1) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 53 "app/Vuna/Target/Native/Dirty.vuna"
let v_sameIds = (fun (a : int Core.t_List) (b : int Core.t_List) -> (if ((B_dData_dList.v_length a) = (B_dData_dList.v_length b)) then ((v_allIn a) b) else false))

# 89 "app/Vuna/Target/Native/Dirty.vuna"
let v_isGuardVar = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__192) -> ((v_memInt (v_binderIdOf dtb__192)) mc0)
  | _ -> false
))

# 81 "app/Vuna/Target/Native/Dirty.vuna"
let v_mayDirtySub = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__194 with
  | Core.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__195 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__197) -> (if (dtb__197 = 1) then (match dtb__196 with
  | Core.C_List_Nil -> (if ((v_isGuardVar mc0) dtb__193) then false else true)
  | _ -> true
) else true)
  | _ -> true
)
  | _ -> true
)
  | _ -> true
))

# 61 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_mayDirty = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__198, dtb__199, dtb__200) -> true
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__201, dtb__202, dtb__203) -> (if (((v_mayDirty mc0) mc1) dtb__202) then true else (((v_mayDirty mc0) mc1) dtb__203))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__204, dtb__205) -> (let name = (Vuna_dIr_dSym.v_irRtSymText dtb__204) in (if (name = "-") then (((v_mayDirtySub mc0) mc1) dtb__205) else (if (if (name = "+") then true else (name = "*")) then (((v_mayDirtyAdd mc0) mc1) dtb__205) else false)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__206) -> (((v_mayDirty mc0) mc1) dtb__206)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__207, dtb__208, dtb__209) -> (((v_mayDirty mc0) mc1) dtb__209)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__210) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__211) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__212) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__213) -> false
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__214) -> (if ((v_memInt (v_binderIdOf dtb__214)) mc1) then (Core.v_not ((v_memInt (v_binderIdOf dtb__214)) mc0)) else false)
  | _ -> false
))

# 44 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_extendDirty = (fun (mc0 : int Core.t_List) (mc1 : int Core.t_List) (mc2 : int Core.t_List) (mc3 : int Core.t_List) (mc4 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc3 with
  | Core.C_List_Nil -> (match mc4 with
  | Core.C_List_Nil -> mc2
  | _ -> mc2
)
  | Core.C_List__x58__x58_ (dtb__215, dtb__216) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__217, dtb__218) -> (((((v_extendDirty mc0) mc1) (if (((v_mayDirty mc0) mc1) dtb__217) then ((v_addId dtb__215) mc2) else mc2)) dtb__216) dtb__218)
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 35 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_dirtyFix = (fun (guards : int Core.t_List) (pids : int Core.t_List) (calls : Vuna_dIr_dModel.t_Ir Core.t_List Core.t_List) (dirty : int Core.t_List) (fuel : int) -> (if (fuel <= 0) then dirty else (let dirty2 = (((B_dData_dList.v_foldl (fun (acc : int Core.t_List) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((((v_extendDirty guards) dirty) acc) pids) args))) dirty) calls) in (if ((v_sameIds dirty2) dirty) then dirty else (((((v_dirtyFix guards) pids) calls) dirty2) (fuel - 1))))))

# 26 "app/Vuna/Target/Native/Dirty.vuna"
let v_dirtyParamIds = (fun (name : string) (params : Vuna_dIr_dModel.t_IrBinder Core.t_List) (body : Vuna_dIr_dModel.t_Ir) -> (let guards = ((v_guardIds name) body) in (let pids = ((B_dData_dList.v_map v_binderIdOf) params) in (let calls = ((v_selfArgLists name) body) in (let dirty = (((((v_dirtyFix guards) pids) calls) Core.C_List_Nil) ((B_dData_dList.v_length params) + 1)) in ((B_dData_dList.v_filter (fun (id : int) -> (Core.v_not ((v_memInt id) guards)))) dirty))))))

# 295 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__219, dtb__220) -> (if (mc0 = dtb__219) then true else ((v_memStr mc0) dtb__220))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 93 "app/Vuna/Target/Native/Dirty.vuna"
let v_isCmpSym = (fun (sym : string) -> ((v_memStr sym) (Core.C_List__x58__x58_ ("bi_eq_int", (Core.C_List__x58__x58_ ("bi_neq_int", (Core.C_List__x58__x58_ ("bi_lt_int", (Core.C_List__x58__x58_ ("bi_le_int", (Core.C_List__x58__x58_ ("bi_gt_int", (Core.C_List__x58__x58_ ("bi_ge_int", (Core.C_List__x58__x58_ ("bi_eq_bool", (Core.C_List__x58__x58_ ("bi_neq_bool", (Core.C_List__x58__x58_ ("bi_lt_bool", (Core.C_List__x58__x58_ ("bi_le_bool", (Core.C_List__x58__x58_ ("bi_gt_bool", (Core.C_List__x58__x58_ ("bi_ge_bool", (Core.C_List__x58__x58_ ("bi_eq_str", (Core.C_List__x58__x58_ ("bi_neq_str", Core.C_List_Nil))))))))))))))))))))))))))))))

# 237 "app/Vuna/Target/Native/Dirty.vuna"
let rec v_dirtySafeArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__221, dtb__222, dtb__223) -> (if (if (v_dirtyCondArg dtb__221) then (v_dirtySafeArg dtb__222) else false) then (v_dirtySafeArg dtb__223) else false)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__224, dtb__225) -> (match dtb__224 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__226) -> (match dtb__226 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtDiv -> (match dtb__225 with
  | Core.C_List__x58__x58_ (dtb__227, dtb__228) -> (match dtb__228 with
  | Core.C_List__x58__x58_ (dtb__229, dtb__230) -> (match dtb__229 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__231) -> (match dtb__230 with
  | Core.C_List_Nil -> (v_dirtySafeArg dtb__227)
  | _ -> (if (if (v_scalarChainSym (Vuna_dIr_dSym.v_irRtSymText dtb__224)) then true else (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__224))) then (v_allDirtySafe dtb__225) else false)
)
  | _ -> (if (if (v_scalarChainSym (Vuna_dIr_dSym.v_irRtSymText dtb__224)) then true else (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__224))) then (v_allDirtySafe dtb__225) else false)
)
  | _ -> (if (if (v_scalarChainSym (Vuna_dIr_dSym.v_irRtSymText dtb__224)) then true else (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__224))) then (v_allDirtySafe dtb__225) else false)
)
  | _ -> (if (if (v_scalarChainSym (Vuna_dIr_dSym.v_irRtSymText dtb__224)) then true else (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__224))) then (v_allDirtySafe dtb__225) else false)
)
  | _ -> (if (if (v_scalarChainSym (Vuna_dIr_dSym.v_irRtSymText dtb__224)) then true else (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__224))) then (v_allDirtySafe dtb__225) else false)
)
  | _ -> (if (if (v_scalarChainSym (Vuna_dIr_dSym.v_irRtSymText dtb__224)) then true else (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__224))) then (v_allDirtySafe dtb__225) else false)
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__232) -> (v_dirtySafeArg dtb__232)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__233, dtb__234, dtb__235) -> (v_dirtySafeArg dtb__235)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__236) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__237) -> true
  | _ -> false
))
# 249 "app/Vuna/Target/Native/Dirty.vuna"
and v_dirtyCondArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__238, dtb__239) -> (if (if (v_isCmpSym (Vuna_dIr_dSym.v_irRtSymText dtb__238)) then true else (v_isBoolConnective dtb__238)) then (v_allDirtySafe dtb__239) else false)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__240, dtb__241, dtb__242) -> (v_dirtyCondArg dtb__242)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__243) -> (let nd_uscrut2 = (dtb__243).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> true
  | _ -> false
)
  | _ -> false
))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__245) -> true
  | _ -> false
))
# 266 "app/Vuna/Target/Native/Dirty.vuna"
and v_allDirtySafe = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__246, dtb__247) -> (if (v_dirtySafeArg dtb__246) then (v_allDirtySafe dtb__247) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
