open Vuna_runtime
type t_IrTy = C_IrTy_IrTyVar of (int) | C_IrTy_IrTyInt | C_IrTy_IrTyStr | C_IrTy_IrTyBool | C_IrTy_IrTyFloat | C_IrTy_IrTyOpaque | C_IrTy_IrTyBoxed | C_IrTy_IrTyArray of (t_IrTy) | C_IrTy_IrTyRef of (t_IrTy) | C_IrTy_IrTyData of (string) * (t_IrTy Core.t_List) | C_IrTy_IrTyFun of (t_IrTy) * (t_IrTy)
and t_IrBName = C_IrBName_IrBUser of (string) | C_IrBName_IrBArm of (int) | C_IrBName_IrBNat of (int) | C_IrBName_IrBWild
and t_IrBinder = { f_IrBinder_irBinderId : int; f_IrBinder_irBinderName : t_IrBName; f_IrBinder_irBinderErased : bool; f_IrBinder_irBinderTy : t_IrTy B_dData_dMaybe.t_Maybe }
and t_IrAlt = { f_IrAlt_irAltCtor : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe; f_IrAlt_irAltBinders : t_IrBinder Core.t_List; f_IrAlt_irAltBody : t_Ir }
and t_Ir = C_Ir_IrVar of (t_IrBinder) | C_Ir_IrGlobal of (string) | C_Ir_IrCtor of (string) * (string) * (t_IrTy Core.t_List B_dData_dMaybe.t_Maybe) * (t_Ir Core.t_List) | C_Ir_IrProj of (t_Ir) * (string) * (string) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRecUpd of (t_Ir) * (string) * ((string, t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRt of (Vuna_dIr_dSym.t_IrRtSym) | C_Ir_IrRtApp of (Vuna_dIr_dSym.t_IrRtSym) * (t_Ir Core.t_List) | C_Ir_IrCast of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrInt of (int) | C_Ir_IrStr of (string) | C_Ir_IrBool of (bool) | C_Ir_IrFloatLit of (string) | C_Ir_IrLet of (t_IrBinder Core.t_List) * (t_Ir) * (t_Ir) | C_Ir_IrLam of (t_IrBinder Core.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrApp of ((t_IrTy, t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_Ir) | C_Ir_IrTail of (t_Ir) | C_Ir_IrIf of (t_Ir) * (t_Ir) * (t_Ir) | C_Ir_IrCase of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_IrAlt Core.t_List) | C_Ir_IrNatCase of (t_Ir) * (int) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) | C_Ir_IrConcatMany of (t_Ir Core.t_List) | C_Ir_IrEffThunk of (string) * (string) * (t_IrTy) * (int) * (t_Ir)
and t_IrTyDecl = C_IrTyDecl_IrVariantDecl of (string) * (int) * ((string, t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) | C_IrTyDecl_IrRecordDecl of (string) * (int) * ((int, string) B_dData_dTuple.t_Tuple2 Core.t_List) * (t_IrTy Core.t_List) | C_IrTyDecl_IrUnboxedDecl of (string) * (int) * (t_IrTy)
and t_IrDef = C_IrDef_IrDef of (string) * (int) * (string Core.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (bool) * (bool) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe)
and t_IrGroup = { f_IrGroup_irGroupIsRec : bool; f_IrGroup_irGroupDefs : t_IrDef Core.t_List }
and t_IrEntry = { f_IrEntry_irEntryShow : t_Ir; f_IrEntry_irEntryMain : string; f_IrEntry_irEntryIsAction : bool; f_IrEntry_irEntryRunMain : string B_dData_dMaybe.t_Maybe; f_IrEntry_irEntryHandlers : string Core.t_List; f_IrEntry_irEntryRowTags : string Core.t_List }
and t_IrListFam = { f_IrListFam_irListFamily : string; f_IrListFam_irListNil : string; f_IrListFam_irListCons : string }
and t_IrShared = { f_IrShared_irSharedRecordFields : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List; f_IrShared_irSharedListFam : t_IrListFam B_dData_dMaybe.t_Maybe; f_IrShared_irSharedUsesFloat : bool; f_IrShared_irSharedUsesTrace : bool; f_IrShared_irSharedUsesObs : bool; f_IrShared_irSharedDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List; f_IrShared_irSharedCtorShapes : (string, string, bool Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List; f_IrShared_irSharedUsesHost : bool; f_IrShared_irSharedUsesEff : bool; f_IrShared_irSharedVecFlat : bool }
and t_IrUnit = { f_IrUnit_irUnitTyDecls : t_IrTyDecl Core.t_List; f_IrUnit_irUnitGroups : t_IrGroup Core.t_List; f_IrUnit_irUnitHasListFamily : bool; f_IrUnit_irUnitTypeRefs : string Core.t_List; f_IrUnit_irUnitEntry : t_IrEntry B_dData_dMaybe.t_Maybe }
and t_IrProgram = { f_IrProgram_irProgShared : t_IrShared; f_IrProgram_irProgUnit : t_IrUnit }

# 74 "Vuna/Ir/Model.vuna"
let rec v_irTyVarAt = (fun (mc0 : t_IrTy Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc1 <= 0) then dtb__0 else ((v_irTyVarAt dtb__1) (mc1 - 1)))
  | Core.C_List_Nil -> C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vuna/Ir/Model.vuna"
let rec v_irTySubstVars = (fun (mc0 : t_IrTy Core.t_List) (mc1 : t_IrTy) -> (match mc1 with
  | C_IrTy_IrTyFun (dtb__2, dtb__3) -> (C_IrTy_IrTyFun (((v_irTySubstVars mc0) dtb__2), ((v_irTySubstVars mc0) dtb__3)))
  | C_IrTy_IrTyData (dtb__4, dtb__5) -> (C_IrTy_IrTyData (dtb__4, ((B_dData_dList.v_map (fun (x : t_IrTy) -> ((v_irTySubstVars mc0) x))) dtb__5)))
  | C_IrTy_IrTyRef (dtb__6) -> (C_IrTy_IrTyRef (((v_irTySubstVars mc0) dtb__6)))
  | C_IrTy_IrTyArray (dtb__7) -> (C_IrTy_IrTyArray (((v_irTySubstVars mc0) dtb__7)))
  | C_IrTy_IrTyBoxed -> C_IrTy_IrTyBoxed
  | C_IrTy_IrTyOpaque -> C_IrTy_IrTyOpaque
  | C_IrTy_IrTyFloat -> C_IrTy_IrTyFloat
  | C_IrTy_IrTyBool -> C_IrTy_IrTyBool
  | C_IrTy_IrTyStr -> C_IrTy_IrTyStr
  | C_IrTy_IrTyInt -> C_IrTy_IrTyInt
  | C_IrTy_IrTyVar (dtb__8) -> ((v_irTyVarAt mc0) dtb__8)
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Ir/Model.vuna"
let v_irTyDataArgsOf = (fun (mc0 : t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (match dtb__9 with
  | C_IrTy_IrTyData (dtb__10, dtb__11) -> dtb__11
  | _ -> Core.C_List_Nil
)
  | _ -> Core.C_List_Nil
))

# 84 "Vuna/Ir/Model.vuna"
let rec v_irTyAt = (fun (mc0 : t_IrTy Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__12)) else ((v_irTyAt dtb__13) (mc1 - 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Ir/Model.vuna"
let rec v_irTyAnnotatable = (fun (mc0 : t_IrTy) -> (match mc0 with
  | C_IrTy_IrTyFun (dtb__14, dtb__15) -> (if (v_irTyAnnotatable dtb__14) then (v_irTyAnnotatable dtb__15) else false)
  | C_IrTy_IrTyData (dtb__16, dtb__17) -> (v_allAnnotatableIrTys dtb__17)
  | C_IrTy_IrTyRef (dtb__18) -> (v_irTyAnnotatable dtb__18)
  | C_IrTy_IrTyArray (dtb__19) -> (v_irTyAnnotatable dtb__19)
  | C_IrTy_IrTyBoxed -> false
  | C_IrTy_IrTyOpaque -> false
  | C_IrTy_IrTyFloat -> true
  | C_IrTy_IrTyBool -> true
  | C_IrTy_IrTyStr -> true
  | C_IrTy_IrTyInt -> true
  | C_IrTy_IrTyVar (dtb__20) -> false
  | _ -> failwith "DT: impossible branch"
))
# 104 "Vuna/Ir/Model.vuna"
and v_allAnnotatableIrTys = (fun (mc0 : t_IrTy Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__21, dtb__22) -> (if (v_irTyAnnotatable dtb__21) then (v_allAnnotatableIrTys dtb__22) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Ir/Model.vuna"
let v_sameBinderId = (fun (a : t_IrBinder) (b : t_IrBinder) -> ((a).f_IrBinder_irBinderId = (b).f_IrBinder_irBinderId))

# 141 "Vuna/Ir/Model.vuna"
let v_mkIrBinder = (fun (id : int) (name : string) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBUser (name)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 145 "Vuna/Ir/Model.vuna"
let v_mkIrBinderTyped = (fun (id : int) (name : string) (ty : t_IrTy) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBUser (name)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (ty)) })

# 149 "Vuna/Ir/Model.vuna"
let v_mkIrBinderOpaque = (fun (id : int) (name : string) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBUser (name)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyOpaque)) })

# 153 "Vuna/Ir/Model.vuna"
let v_mkIrBinderErased = { f_IrBinder_irBinderId = 0; f_IrBinder_irBinderName = C_IrBName_IrBWild; f_IrBinder_irBinderErased = true; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing }

# 157 "Vuna/Ir/Model.vuna"
let v_mkIrBinderArm = (fun (id : int) (n : int) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBArm (n)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 161 "Vuna/Ir/Model.vuna"
let v_mkIrBinderNat = (fun (id : int) (n : int) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBNat (n)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 165 "Vuna/Ir/Model.vuna"
let v_mkIrBinderWild = (fun (id : int) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = C_IrBName_IrBWild; f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 281 "Vuna/Ir/Model.vuna"
let rec v_irLamTyFuel = (fun (fuel : int) (bodyTy : t_IrTy B_dData_dMaybe.t_Maybe) (bs : t_IrBinder Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match bs with
  | Core.C_List_Nil -> bodyTy
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (match (((v_irLamTyFuel (fuel - 1)) bodyTy) dtb__24) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (if (dtb__23).f_IrBinder_irBinderErased then (B_dData_dMaybe.C_Maybe_Just (dtb__25)) else (match (dtb__23).f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (B_dData_dMaybe.C_Maybe_Just ((C_IrTy_IrTyFun (dtb__26, dtb__25))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ((C_IrTy_IrTyFun (C_IrTy_IrTyOpaque, dtb__25))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 244 "Vuna/Ir/Model.vuna"
let rec v_irResultTyFuel = (fun (fuel : int) (ir : t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ir with
  | C_Ir_IrVar (dtb__27) -> (if (dtb__27).f_IrBinder_irBinderErased then B_dData_dMaybe.C_Maybe_Nothing else (dtb__27).f_IrBinder_irBinderTy)
  | C_Ir_IrProj (dtb__28, dtb__29, dtb__30, dtb__31) -> dtb__31
  | C_Ir_IrRecUpd (dtb__32, dtb__33, dtb__34, dtb__35) -> dtb__35
  | C_Ir_IrCast (dtb__36, dtb__37, dtb__38) -> dtb__37
  | C_Ir_IrInt (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyInt))
  | C_Ir_IrStr (dtb__40) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyStr))
  | C_Ir_IrBool (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyBool))
  | C_Ir_IrFloatLit (dtb__42) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyFloat))
  | C_Ir_IrLet (dtb__43, dtb__44, dtb__45) -> ((v_irResultTyFuel (fuel - 1)) dtb__45)
  | C_Ir_IrLam (dtb__46, dtb__47, dtb__48) -> (((v_irLamTyFuel (fuel - 1)) dtb__47) dtb__46)
  | C_Ir_IrApp (dtb__49, dtb__50, dtb__51) -> (match dtb__49 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__52)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | C_Ir_IrTail (dtb__53) -> ((v_irResultTyFuel (fuel - 1)) dtb__53)
  | C_Ir_IrIf (dtb__54, dtb__55, dtb__56) -> (match ((v_irResultTyFuel (fuel - 1)) dtb__55) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> (B_dData_dMaybe.C_Maybe_Just (dtb__57))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_irResultTyFuel (fuel - 1)) dtb__56)
  | _ -> failwith "DT: impossible branch"
)
  | C_Ir_IrCase (dtb__58, dtb__59, dtb__60, dtb__61) -> dtb__59
  | C_Ir_IrConcatMany (dtb__62) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyStr))
  | C_Ir_IrGlobal (dtb__63) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrCtor (dtb__64, dtb__65, dtb__66, dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyBoxed))
  | C_Ir_IrRt (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyBoxed))
  | C_Ir_IrRtApp (dtb__69, dtb__70) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrNatCase (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrEffThunk (dtb__76, dtb__77, dtb__78, dtb__79, dtb__80) -> (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyBoxed))
  | _ -> failwith "DT: impossible branch"
)))

# 241 "Vuna/Ir/Model.vuna"
let v_irResultTyOf = (fun (ir : t_Ir) -> ((v_irResultTyFuel 256) ir))

# 300 "Vuna/Ir/Model.vuna"
let v_irEffTypeName = "Core.Eff"

# 303 "Vuna/Ir/Model.vuna"
let v_irEffMkCtor = "Core.Eff.MkEff"

# 307 "Vuna/Ir/Model.vuna"
let v_irEffRaiseName = "Core.raise"

# 336 "Vuna/Ir/Model.vuna"
let v_irDefName = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__81, dtb__82, dtb__83, dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> dtb__81
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Ir/Model.vuna"
let v_irDefArity = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> dtb__90
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Ir/Model.vuna"
let v_irDefDeps = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> dtb__99
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Ir/Model.vuna"
let v_irDefTy = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__105, dtb__106, dtb__107, dtb__108, dtb__109, dtb__110, dtb__111, dtb__112) -> dtb__108
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Ir/Model.vuna"
let v_irDefBody = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__113, dtb__114, dtb__115, dtb__116, dtb__117, dtb__118, dtb__119, dtb__120) -> (B_dData_dMaybe.C_Maybe_Just (dtb__117))
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Ir/Model.vuna"
let v_irDefRecValueOk = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> dtb__126
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Ir/Model.vuna"
let v_irDefInitGuard = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> dtb__135
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Ir/Model.vuna"
let v_irDefSpan = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrDef (dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> dtb__144
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Ir/Model.vuna"
let rec v_irSharedCtorShapeOf = (fun (mc0 : string) (mc1 : (string, string, bool Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__145, dtb__146) -> (match dtb__145 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__147; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__148; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__149 } -> (if (dtb__147 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 })) else ((v_irSharedCtorShapeOf mc0) dtb__146))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 436 "Vuna/Ir/Model.vuna"
let rec v_irSharedRecordFieldsOf = (fun (mc0 : string) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__150) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__150) else ((v_irSharedRecordFieldsOf mc0) dtb__151))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Ir/Model.vuna"
let v_irInlineArity = (fun (mc0 : string) -> (if (mc0 = "+") then 2 else (if (mc0 = "-") then 2 else (if (mc0 = "*") then 2 else (if (mc0 = "/") then 2 else (if (mc0 = "&&") then 2 else (if (mc0 = "||") then 2 else (if (mc0 = "bitAnd") then 2 else (if (mc0 = "bitOr") then 2 else (if (mc0 = "bitXor") then 2 else (if (mc0 = "bitNot") then 1 else (if (mc0 = "bitShl") then 2 else (if (mc0 = "bitShr") then 2 else (if (mc0 = "++") then 2 else (if (mc0 = "strLength") then 1 else (if (mc0 = "strAt") then 2 else (if (mc0 = "strFromInt") then 1 else (if (mc0 = "bi_eq_int") then 2 else (if (mc0 = "bi_neq_int") then 2 else (if (mc0 = "effectId") then 1 else (if (mc0 = "bi_eq_str") then 2 else (if (mc0 = "bi_neq_str") then 2 else (if (mc0 = "bi_lt_int") then 2 else (if (mc0 = "bi_le_int") then 2 else (if (mc0 = "bi_gt_int") then 2 else (if (mc0 = "bi_ge_int") then 2 else (if (mc0 = "bi_lt_str") then 2 else (if (mc0 = "bi_le_str") then 2 else (if (mc0 = "bi_gt_str") then 2 else (if (mc0 = "bi_ge_str") then 2 else (if (mc0 = "bi_lt_bool") then 2 else (if (mc0 = "bi_le_bool") then 2 else (if (mc0 = "bi_gt_bool") then 2 else (if (mc0 = "bi_ge_bool") then 2 else (if (mc0 = "bi_add_float") then 2 else (if (mc0 = "bi_sub_float") then 2 else (if (mc0 = "bi_mul_float") then 2 else (if (mc0 = "bi_div_float") then 2 else (if (mc0 = "bi_eq_float") then 2 else (if (mc0 = "bi_neq_float") then 2 else (if (mc0 = "bi_lt_float") then 2 else (if (mc0 = "bi_le_float") then 2 else (if (mc0 = "bi_gt_float") then 2 else (if (mc0 = "bi_ge_float") then 2 else (if (mc0 = "@ir@m@runEff") then 2 else (if (mc0 = "@ir@d@perform") then 3 else (if (mc0 = "@ir@d@handle") then 5 else (if (mc0 = "@ir@d@resume") then 2 else (if (mc0 = "@ir@d@resumeNt") then 2 else (if (mc0 = "@ir@d@handleA") then 5 else (if (mc0 = "@ir@d@handleInline") then 5 else (if (mc0 = "@ir@d@self") then 1 else (if (mc0 = "natToInt") then 1 else (if (mc0 = "natFromInt") then 1 else (if (mc0 = "natAdd") then 2 else (if (mc0 = "natSub") then 2 else (if (mc0 = "natMul") then 2 else (if (mc0 = "natDiv") then 2 else 0))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 524 "Vuna/Ir/Model.vuna"
let v_irListFamilyOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__152; f_IrListFam_irListNil = dtb__153; f_IrListFam_irListCons = dtb__154 } -> dtb__152
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Ir/Model.vuna"
let v_irListNilOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__155; f_IrListFam_irListNil = dtb__156; f_IrListFam_irListCons = dtb__157 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Ir/Model.vuna"
let v_irListConsOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__158; f_IrListFam_irListNil = dtb__159; f_IrListFam_irListCons = dtb__160 } -> dtb__160
  | _ -> failwith "DT: impossible branch"
))

# 536 "Vuna/Ir/Model.vuna"
let v_irAltCtorOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__161; f_IrAlt_irAltBinders = dtb__162; f_IrAlt_irAltBody = dtb__163 } -> dtb__161
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vuna/Ir/Model.vuna"
let v_irAltBindersOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__164; f_IrAlt_irAltBinders = dtb__165; f_IrAlt_irAltBody = dtb__166 } -> dtb__165
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Ir/Model.vuna"
let v_irAltBodyOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__167; f_IrAlt_irAltBinders = dtb__168; f_IrAlt_irAltBody = dtb__169 } -> dtb__169
  | _ -> failwith "DT: impossible branch"
))

# 575 "Vuna/Ir/Model.vuna"
let[@tail_mod_cons] rec v_altBodies = (fun (mc0 : t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__170, dtb__171) -> (Core.C_List__x58__x58_ ((v_irAltBodyOf dtb__170), (v_altBodies dtb__171)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 579 "Vuna/Ir/Model.vuna"
let v_maybeAltBodies = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> (Core.C_List__x58__x58_ ((v_irAltBodyOf dtb__172), Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Ir/Model.vuna"
let v_irChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrFloatLit (dtb__173) -> Core.C_List_Nil
  | C_Ir_IrBool (dtb__174) -> Core.C_List_Nil
  | C_Ir_IrStr (dtb__175) -> Core.C_List_Nil
  | C_Ir_IrInt (dtb__176) -> Core.C_List_Nil
  | C_Ir_IrRt (dtb__177) -> Core.C_List_Nil
  | C_Ir_IrGlobal (dtb__178) -> Core.C_List_Nil
  | C_Ir_IrVar (dtb__179) -> Core.C_List_Nil
  | C_Ir_IrTail (dtb__180) -> (Core.C_List__x58__x58_ (dtb__180, Core.C_List_Nil))
  | C_Ir_IrEffThunk (dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> (Core.C_List__x58__x58_ (dtb__185, Core.C_List_Nil))
  | C_Ir_IrConcatMany (dtb__186) -> dtb__186
  | C_Ir_IrNatCase (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__187, Core.C_List_Nil))) ((B_dData_dList.v_append (v_maybeAltBodies dtb__189)) ((B_dData_dList.v_append (v_maybeAltBodies dtb__190)) (v_maybeAltBodies dtb__191))))
  | C_Ir_IrCase (dtb__192, dtb__193, dtb__194, dtb__195) -> (Core.C_List__x58__x58_ (dtb__194, (v_altBodies dtb__195)))
  | C_Ir_IrIf (dtb__196, dtb__197, dtb__198) -> (Core.C_List__x58__x58_ (dtb__196, (Core.C_List__x58__x58_ (dtb__197, (Core.C_List__x58__x58_ (dtb__198, Core.C_List_Nil))))))
  | C_Ir_IrApp (dtb__199, dtb__200, dtb__201) -> (Core.C_List__x58__x58_ (dtb__200, (Core.C_List__x58__x58_ (dtb__201, Core.C_List_Nil))))
  | C_Ir_IrLam (dtb__202, dtb__203, dtb__204) -> (Core.C_List__x58__x58_ (dtb__204, Core.C_List_Nil))
  | C_Ir_IrLet (dtb__205, dtb__206, dtb__207) -> (Core.C_List__x58__x58_ (dtb__206, (Core.C_List__x58__x58_ (dtb__207, Core.C_List_Nil))))
  | C_Ir_IrCast (dtb__208, dtb__209, dtb__210) -> (Core.C_List__x58__x58_ (dtb__210, Core.C_List_Nil))
  | C_Ir_IrRtApp (dtb__211, dtb__212) -> dtb__212
  | C_Ir_IrRecUpd (dtb__213, dtb__214, dtb__215, dtb__216) -> (Core.C_List__x58__x58_ (dtb__213, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__215)))
  | C_Ir_IrProj (dtb__217, dtb__218, dtb__219, dtb__220) -> (Core.C_List__x58__x58_ (dtb__217, Core.C_List_Nil))
  | C_Ir_IrCtor (dtb__221, dtb__222, dtb__223, dtb__224) -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Ir/Model.vuna"
let v_irEntryShowOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__225; f_IrEntry_irEntryMain = dtb__226; f_IrEntry_irEntryIsAction = dtb__227; f_IrEntry_irEntryRunMain = dtb__228; f_IrEntry_irEntryHandlers = dtb__229; f_IrEntry_irEntryRowTags = dtb__230 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 588 "Vuna/Ir/Model.vuna"
let v_irEntryMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__231; f_IrEntry_irEntryMain = dtb__232; f_IrEntry_irEntryIsAction = dtb__233; f_IrEntry_irEntryRunMain = dtb__234; f_IrEntry_irEntryHandlers = dtb__235; f_IrEntry_irEntryRowTags = dtb__236 } -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 592 "Vuna/Ir/Model.vuna"
let v_irEntryIsActionOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__237; f_IrEntry_irEntryMain = dtb__238; f_IrEntry_irEntryIsAction = dtb__239; f_IrEntry_irEntryRunMain = dtb__240; f_IrEntry_irEntryHandlers = dtb__241; f_IrEntry_irEntryRowTags = dtb__242 } -> dtb__239
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Ir/Model.vuna"
let v_irEntryRunMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__243; f_IrEntry_irEntryMain = dtb__244; f_IrEntry_irEntryIsAction = dtb__245; f_IrEntry_irEntryRunMain = dtb__246; f_IrEntry_irEntryHandlers = dtb__247; f_IrEntry_irEntryRowTags = dtb__248 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Ir/Model.vuna"
let v_irEntryHandlersOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__249; f_IrEntry_irEntryMain = dtb__250; f_IrEntry_irEntryIsAction = dtb__251; f_IrEntry_irEntryRunMain = dtb__252; f_IrEntry_irEntryHandlers = dtb__253; f_IrEntry_irEntryRowTags = dtb__254 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))

# 604 "Vuna/Ir/Model.vuna"
let v_irEntryRowTagsOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__255; f_IrEntry_irEntryMain = dtb__256; f_IrEntry_irEntryIsAction = dtb__257; f_IrEntry_irEntryRunMain = dtb__258; f_IrEntry_irEntryHandlers = dtb__259; f_IrEntry_irEntryRowTags = dtb__260 } -> dtb__260
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Ir/Model.vuna"
let v_irProgSharedOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__261; f_IrProgram_irProgUnit = dtb__262 } -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vuna/Ir/Model.vuna"
let v_irProgUnitOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__263; f_IrProgram_irProgUnit = dtb__264 } -> dtb__264
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Ir/Model.vuna"
let rec v_irSize = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrTail (dtb__265) -> (v_irSize dtb__265)
  | _ -> (1 + (v_irSizeChildren mc0))
))
# 623 "Vuna/Ir/Model.vuna"
and v_irSizeChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrFloatLit (dtb__266) -> 0
  | C_Ir_IrBool (dtb__267) -> 0
  | C_Ir_IrStr (dtb__268) -> 0
  | C_Ir_IrInt (dtb__269) -> 0
  | C_Ir_IrRt (dtb__270) -> 0
  | C_Ir_IrGlobal (dtb__271) -> 0
  | C_Ir_IrVar (dtb__272) -> 0
  | C_Ir_IrEffThunk (dtb__273, dtb__274, dtb__275, dtb__276, dtb__277) -> (v_irSize dtb__277)
  | C_Ir_IrConcatMany (dtb__278) -> (v_irSizeList dtb__278)
  | C_Ir_IrNatCase (dtb__279, dtb__280, dtb__281, dtb__282, dtb__283) -> ((((v_irSize dtb__279) + (v_irSizeAlt dtb__281)) + (v_irSizeAlt dtb__282)) + (v_irSizeAlt dtb__283))
  | C_Ir_IrCase (dtb__284, dtb__285, dtb__286, dtb__287) -> ((v_irSize dtb__286) + (v_irSizeAlts dtb__287))
  | C_Ir_IrIf (dtb__288, dtb__289, dtb__290) -> (((v_irSize dtb__288) + (v_irSize dtb__289)) + (v_irSize dtb__290))
  | C_Ir_IrTail (dtb__291) -> (v_irSize dtb__291)
  | C_Ir_IrApp (dtb__292, dtb__293, dtb__294) -> ((v_irSize dtb__293) + (v_irSize dtb__294))
  | C_Ir_IrLam (dtb__295, dtb__296, dtb__297) -> (v_irSize dtb__297)
  | C_Ir_IrLet (dtb__298, dtb__299, dtb__300) -> ((v_irSize dtb__299) + (v_irSize dtb__300))
  | C_Ir_IrCast (dtb__301, dtb__302, dtb__303) -> (v_irSize dtb__303)
  | C_Ir_IrRtApp (dtb__304, dtb__305) -> (v_irSizeList dtb__305)
  | C_Ir_IrRecUpd (dtb__306, dtb__307, dtb__308, dtb__309) -> ((v_irSize dtb__306) + (v_irSizeFields dtb__308))
  | C_Ir_IrProj (dtb__310, dtb__311, dtb__312, dtb__313) -> (v_irSize dtb__310)
  | C_Ir_IrCtor (dtb__314, dtb__315, dtb__316, dtb__317) -> (v_irSizeList dtb__317)
  | _ -> failwith "DT: impossible branch"
))
# 647 "Vuna/Ir/Model.vuna"
and v_irSizeList = (fun (mc0 : t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__318, dtb__319) -> ((v_irSize dtb__318) + (v_irSizeList dtb__319))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 651 "Vuna/Ir/Model.vuna"
and v_irSizeFields = (fun (mc0 : (string, t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__320, dtb__321) -> (match dtb__320 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__322; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__323 } -> ((v_irSize dtb__323) + (v_irSizeFields dtb__321))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 655 "Vuna/Ir/Model.vuna"
and v_irSizeAlts = (fun (mc0 : t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> ((v_irSize (v_irAltBodyOf dtb__324)) + (v_irSizeAlts dtb__325))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 659 "Vuna/Ir/Model.vuna"
and v_irSizeAlt = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (v_irSize (v_irAltBodyOf dtb__326))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Ir/Model.vuna"
let v_irBinderId = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__327; f_IrBinder_irBinderName = dtb__328; f_IrBinder_irBinderErased = dtb__329; f_IrBinder_irBinderTy = dtb__330 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 129 "Vuna/Ir/Model.vuna"
let v_irBinderName = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__331; f_IrBinder_irBinderName = dtb__332; f_IrBinder_irBinderErased = dtb__333; f_IrBinder_irBinderTy = dtb__334 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Ir/Model.vuna"
let v_irBinderErased = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__335; f_IrBinder_irBinderName = dtb__336; f_IrBinder_irBinderErased = dtb__337; f_IrBinder_irBinderTy = dtb__338 } -> dtb__337
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Ir/Model.vuna"
let v_irBinderTy = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__339; f_IrBinder_irBinderName = dtb__340; f_IrBinder_irBinderErased = dtb__341; f_IrBinder_irBinderTy = dtb__342 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vuna/Ir/Model.vuna"
let v_irAltCtor = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__343; f_IrAlt_irAltBinders = dtb__344; f_IrAlt_irAltBody = dtb__345 } -> dtb__343
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Ir/Model.vuna"
let v_irAltBinders = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__346; f_IrAlt_irAltBinders = dtb__347; f_IrAlt_irAltBody = dtb__348 } -> dtb__347
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Ir/Model.vuna"
let v_irAltBody = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__349; f_IrAlt_irAltBinders = dtb__350; f_IrAlt_irAltBody = dtb__351 } -> dtb__351
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Ir/Model.vuna"
let v_irGroupIsRec = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__352; f_IrGroup_irGroupDefs = dtb__353 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Ir/Model.vuna"
let v_irGroupDefs = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__354; f_IrGroup_irGroupDefs = dtb__355 } -> dtb__355
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Ir/Model.vuna"
let v_irEntryShow = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__356; f_IrEntry_irEntryMain = dtb__357; f_IrEntry_irEntryIsAction = dtb__358; f_IrEntry_irEntryRunMain = dtb__359; f_IrEntry_irEntryHandlers = dtb__360; f_IrEntry_irEntryRowTags = dtb__361 } -> dtb__356
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Ir/Model.vuna"
let v_irEntryMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__362; f_IrEntry_irEntryMain = dtb__363; f_IrEntry_irEntryIsAction = dtb__364; f_IrEntry_irEntryRunMain = dtb__365; f_IrEntry_irEntryHandlers = dtb__366; f_IrEntry_irEntryRowTags = dtb__367 } -> dtb__363
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Ir/Model.vuna"
let v_irEntryIsAction = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__368; f_IrEntry_irEntryMain = dtb__369; f_IrEntry_irEntryIsAction = dtb__370; f_IrEntry_irEntryRunMain = dtb__371; f_IrEntry_irEntryHandlers = dtb__372; f_IrEntry_irEntryRowTags = dtb__373 } -> dtb__370
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Ir/Model.vuna"
let v_irEntryRunMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__374; f_IrEntry_irEntryMain = dtb__375; f_IrEntry_irEntryIsAction = dtb__376; f_IrEntry_irEntryRunMain = dtb__377; f_IrEntry_irEntryHandlers = dtb__378; f_IrEntry_irEntryRowTags = dtb__379 } -> dtb__377
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Ir/Model.vuna"
let v_irEntryHandlers = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__380; f_IrEntry_irEntryMain = dtb__381; f_IrEntry_irEntryIsAction = dtb__382; f_IrEntry_irEntryRunMain = dtb__383; f_IrEntry_irEntryHandlers = dtb__384; f_IrEntry_irEntryRowTags = dtb__385 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Ir/Model.vuna"
let v_irEntryRowTags = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__386; f_IrEntry_irEntryMain = dtb__387; f_IrEntry_irEntryIsAction = dtb__388; f_IrEntry_irEntryRunMain = dtb__389; f_IrEntry_irEntryHandlers = dtb__390; f_IrEntry_irEntryRowTags = dtb__391 } -> dtb__391
  | _ -> failwith "DT: impossible branch"
))

# 391 "Vuna/Ir/Model.vuna"
let v_irListFamily = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__392; f_IrListFam_irListNil = dtb__393; f_IrListFam_irListCons = dtb__394 } -> dtb__392
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Ir/Model.vuna"
let v_irListNil = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__395; f_IrListFam_irListNil = dtb__396; f_IrListFam_irListCons = dtb__397 } -> dtb__396
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Ir/Model.vuna"
let v_irListCons = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__398; f_IrListFam_irListNil = dtb__399; f_IrListFam_irListCons = dtb__400 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Ir/Model.vuna"
let v_irSharedRecordFields = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__401; f_IrShared_irSharedListFam = dtb__402; f_IrShared_irSharedUsesFloat = dtb__403; f_IrShared_irSharedUsesTrace = dtb__404; f_IrShared_irSharedUsesObs = dtb__405; f_IrShared_irSharedDefLocs = dtb__406; f_IrShared_irSharedCtorShapes = dtb__407; f_IrShared_irSharedUsesHost = dtb__408; f_IrShared_irSharedUsesEff = dtb__409; f_IrShared_irSharedVecFlat = dtb__410 } -> dtb__401
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Ir/Model.vuna"
let v_irSharedListFam = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__411; f_IrShared_irSharedListFam = dtb__412; f_IrShared_irSharedUsesFloat = dtb__413; f_IrShared_irSharedUsesTrace = dtb__414; f_IrShared_irSharedUsesObs = dtb__415; f_IrShared_irSharedDefLocs = dtb__416; f_IrShared_irSharedCtorShapes = dtb__417; f_IrShared_irSharedUsesHost = dtb__418; f_IrShared_irSharedUsesEff = dtb__419; f_IrShared_irSharedVecFlat = dtb__420 } -> dtb__412
  | _ -> failwith "DT: impossible branch"
))

# 407 "Vuna/Ir/Model.vuna"
let v_irSharedUsesFloat = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__421; f_IrShared_irSharedListFam = dtb__422; f_IrShared_irSharedUsesFloat = dtb__423; f_IrShared_irSharedUsesTrace = dtb__424; f_IrShared_irSharedUsesObs = dtb__425; f_IrShared_irSharedDefLocs = dtb__426; f_IrShared_irSharedCtorShapes = dtb__427; f_IrShared_irSharedUsesHost = dtb__428; f_IrShared_irSharedUsesEff = dtb__429; f_IrShared_irSharedVecFlat = dtb__430 } -> dtb__423
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Ir/Model.vuna"
let v_irSharedUsesTrace = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__431; f_IrShared_irSharedListFam = dtb__432; f_IrShared_irSharedUsesFloat = dtb__433; f_IrShared_irSharedUsesTrace = dtb__434; f_IrShared_irSharedUsesObs = dtb__435; f_IrShared_irSharedDefLocs = dtb__436; f_IrShared_irSharedCtorShapes = dtb__437; f_IrShared_irSharedUsesHost = dtb__438; f_IrShared_irSharedUsesEff = dtb__439; f_IrShared_irSharedVecFlat = dtb__440 } -> dtb__434
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Ir/Model.vuna"
let v_irSharedUsesObs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__441; f_IrShared_irSharedListFam = dtb__442; f_IrShared_irSharedUsesFloat = dtb__443; f_IrShared_irSharedUsesTrace = dtb__444; f_IrShared_irSharedUsesObs = dtb__445; f_IrShared_irSharedDefLocs = dtb__446; f_IrShared_irSharedCtorShapes = dtb__447; f_IrShared_irSharedUsesHost = dtb__448; f_IrShared_irSharedUsesEff = dtb__449; f_IrShared_irSharedVecFlat = dtb__450 } -> dtb__445
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vuna/Ir/Model.vuna"
let v_irSharedDefLocs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__451; f_IrShared_irSharedListFam = dtb__452; f_IrShared_irSharedUsesFloat = dtb__453; f_IrShared_irSharedUsesTrace = dtb__454; f_IrShared_irSharedUsesObs = dtb__455; f_IrShared_irSharedDefLocs = dtb__456; f_IrShared_irSharedCtorShapes = dtb__457; f_IrShared_irSharedUsesHost = dtb__458; f_IrShared_irSharedUsesEff = dtb__459; f_IrShared_irSharedVecFlat = dtb__460 } -> dtb__456
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Ir/Model.vuna"
let v_irSharedCtorShapes = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__461; f_IrShared_irSharedListFam = dtb__462; f_IrShared_irSharedUsesFloat = dtb__463; f_IrShared_irSharedUsesTrace = dtb__464; f_IrShared_irSharedUsesObs = dtb__465; f_IrShared_irSharedDefLocs = dtb__466; f_IrShared_irSharedCtorShapes = dtb__467; f_IrShared_irSharedUsesHost = dtb__468; f_IrShared_irSharedUsesEff = dtb__469; f_IrShared_irSharedVecFlat = dtb__470 } -> dtb__467
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Ir/Model.vuna"
let v_irSharedUsesHost = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__471; f_IrShared_irSharedListFam = dtb__472; f_IrShared_irSharedUsesFloat = dtb__473; f_IrShared_irSharedUsesTrace = dtb__474; f_IrShared_irSharedUsesObs = dtb__475; f_IrShared_irSharedDefLocs = dtb__476; f_IrShared_irSharedCtorShapes = dtb__477; f_IrShared_irSharedUsesHost = dtb__478; f_IrShared_irSharedUsesEff = dtb__479; f_IrShared_irSharedVecFlat = dtb__480 } -> dtb__478
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Ir/Model.vuna"
let v_irSharedUsesEff = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__481; f_IrShared_irSharedListFam = dtb__482; f_IrShared_irSharedUsesFloat = dtb__483; f_IrShared_irSharedUsesTrace = dtb__484; f_IrShared_irSharedUsesObs = dtb__485; f_IrShared_irSharedDefLocs = dtb__486; f_IrShared_irSharedCtorShapes = dtb__487; f_IrShared_irSharedUsesHost = dtb__488; f_IrShared_irSharedUsesEff = dtb__489; f_IrShared_irSharedVecFlat = dtb__490 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Ir/Model.vuna"
let v_irSharedVecFlat = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__491; f_IrShared_irSharedListFam = dtb__492; f_IrShared_irSharedUsesFloat = dtb__493; f_IrShared_irSharedUsesTrace = dtb__494; f_IrShared_irSharedUsesObs = dtb__495; f_IrShared_irSharedDefLocs = dtb__496; f_IrShared_irSharedCtorShapes = dtb__497; f_IrShared_irSharedUsesHost = dtb__498; f_IrShared_irSharedUsesEff = dtb__499; f_IrShared_irSharedVecFlat = dtb__500 } -> dtb__500
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Ir/Model.vuna"
let v_irUnitTyDecls = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__501; f_IrUnit_irUnitGroups = dtb__502; f_IrUnit_irUnitHasListFamily = dtb__503; f_IrUnit_irUnitTypeRefs = dtb__504; f_IrUnit_irUnitEntry = dtb__505 } -> dtb__501
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Ir/Model.vuna"
let v_irUnitGroups = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__506; f_IrUnit_irUnitGroups = dtb__507; f_IrUnit_irUnitHasListFamily = dtb__508; f_IrUnit_irUnitTypeRefs = dtb__509; f_IrUnit_irUnitEntry = dtb__510 } -> dtb__507
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Ir/Model.vuna"
let v_irUnitHasListFamily = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__511; f_IrUnit_irUnitGroups = dtb__512; f_IrUnit_irUnitHasListFamily = dtb__513; f_IrUnit_irUnitTypeRefs = dtb__514; f_IrUnit_irUnitEntry = dtb__515 } -> dtb__513
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Ir/Model.vuna"
let v_irUnitTypeRefs = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__516; f_IrUnit_irUnitGroups = dtb__517; f_IrUnit_irUnitHasListFamily = dtb__518; f_IrUnit_irUnitTypeRefs = dtb__519; f_IrUnit_irUnitEntry = dtb__520 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Ir/Model.vuna"
let v_irUnitEntry = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__521; f_IrUnit_irUnitGroups = dtb__522; f_IrUnit_irUnitHasListFamily = dtb__523; f_IrUnit_irUnitTypeRefs = dtb__524; f_IrUnit_irUnitEntry = dtb__525 } -> dtb__525
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Ir/Model.vuna"
let v_irProgShared = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__526; f_IrProgram_irProgUnit = dtb__527 } -> dtb__526
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Ir/Model.vuna"
let v_irProgUnit = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__528; f_IrProgram_irProgUnit = dtb__529 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))
