open Vuna_runtime
type t_IrTy = C_IrTy_IrTyVar of (int) | C_IrTy_IrTyInt | C_IrTy_IrTyStr | C_IrTy_IrTyBool | C_IrTy_IrTyFloat | C_IrTy_IrTyOpaque | C_IrTy_IrTyArray of (t_IrTy) | C_IrTy_IrTyRef of (t_IrTy) | C_IrTy_IrTyData of (string) * (t_IrTy B_dData_dList.t_List) | C_IrTy_IrTyFun of (t_IrTy) * (t_IrTy)
and t_IrBName = C_IrBName_IrBUser of (string) | C_IrBName_IrBArm of (int) | C_IrBName_IrBNat of (int) | C_IrBName_IrBWild
and t_IrBinder = { f_IrBinder_irBinderId : int; f_IrBinder_irBinderName : t_IrBName; f_IrBinder_irBinderErased : bool; f_IrBinder_irBinderTy : t_IrTy B_dData_dMaybe.t_Maybe }
and t_IrAlt = { f_IrAlt_irAltCtor : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe; f_IrAlt_irAltBinders : t_IrBinder B_dData_dList.t_List; f_IrAlt_irAltBody : t_Ir }
and t_Ir = C_Ir_IrVar of (t_IrBinder) | C_Ir_IrGlobal of (string) | C_Ir_IrCtor of (string) * (string) * (t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) * (t_Ir B_dData_dList.t_List) | C_Ir_IrProj of (t_Ir) * (string) * (string) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRecUpd of (t_Ir) * (string) * ((string, t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRt of (Vuna_dIr_dSym.t_IrRtSym) | C_Ir_IrRtApp of (Vuna_dIr_dSym.t_IrRtSym) * (t_Ir B_dData_dList.t_List) | C_Ir_IrCast of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrInt of (int) | C_Ir_IrStr of (string) | C_Ir_IrBool of (bool) | C_Ir_IrFloatLit of (string) | C_Ir_IrLet of (t_IrBinder B_dData_dList.t_List) * (t_Ir) * (t_Ir) | C_Ir_IrLam of (t_IrBinder B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrApp of ((t_IrTy, t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_Ir) | C_Ir_IrTail of (t_Ir) | C_Ir_IrIf of (t_Ir) * (t_Ir) * (t_Ir) | C_Ir_IrCase of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_IrAlt B_dData_dList.t_List) | C_Ir_IrNatCase of (t_Ir) * (int) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) | C_Ir_IrConcatMany of (t_Ir B_dData_dList.t_List) | C_Ir_IrEffThunk of (string) * (string) * (t_IrTy) * (int) * (t_Ir)
and t_IrTyDecl = C_IrTyDecl_IrVariantDecl of (string) * (int) * ((string, t_IrTy B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_IrTyDecl_IrRecordDecl of (string) * (int) * ((int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (t_IrTy B_dData_dList.t_List) | C_IrTyDecl_IrUnboxedDecl of (string) * (int) * (t_IrTy)
and t_IrDef = C_IrDef_IrDef of (string) * (int) * (string B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (bool) * (bool) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) | C_IrDef_IrExternDef of (string) * (t_IrTy) * (string) * (Base_dLoc.t_Span B_dData_dMaybe.t_Maybe)
and t_IrGroup = { f_IrGroup_irGroupIsRec : bool; f_IrGroup_irGroupDefs : t_IrDef B_dData_dList.t_List }
and t_IrEntry = { f_IrEntry_irEntryShow : t_Ir; f_IrEntry_irEntryMain : string; f_IrEntry_irEntryIsAction : bool; f_IrEntry_irEntryRunMain : string B_dData_dMaybe.t_Maybe; f_IrEntry_irEntryHandlers : string B_dData_dList.t_List; f_IrEntry_irEntryRowTags : string B_dData_dList.t_List }
and t_IrListFam = { f_IrListFam_irListFamily : string; f_IrListFam_irListNil : string; f_IrListFam_irListCons : string }
and t_IrShared = { f_IrShared_irSharedRecordFields : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_IrShared_irSharedListFam : t_IrListFam B_dData_dMaybe.t_Maybe; f_IrShared_irSharedUsesFloat : bool; f_IrShared_irSharedUsesTrace : bool; f_IrShared_irSharedUsesObs : bool; f_IrShared_irSharedDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List; f_IrShared_irSharedCtorShapes : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List; f_IrShared_irSharedUsesHost : bool; f_IrShared_irSharedUsesEff : bool; f_IrShared_irSharedVecFlat : bool }
and t_IrUnit = { f_IrUnit_irUnitTyDecls : t_IrTyDecl B_dData_dList.t_List; f_IrUnit_irUnitGroups : t_IrGroup B_dData_dList.t_List; f_IrUnit_irUnitHasListFamily : bool; f_IrUnit_irUnitTypeRefs : string B_dData_dList.t_List; f_IrUnit_irUnitEntry : t_IrEntry B_dData_dMaybe.t_Maybe }
and t_IrProgram = { f_IrProgram_irProgShared : t_IrShared; f_IrProgram_irProgUnit : t_IrUnit }

# 69 "Vuna/Ir/Model.vuna"
let rec v_irTyVarAt = (fun (mc0 : t_IrTy B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (mc1 <= 0) then dtb__0 else ((v_irTyVarAt dtb__1) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> C_IrTy_IrTyOpaque
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Ir/Model.vuna"
let rec v_irTySubstVars = (fun (mc0 : t_IrTy B_dData_dList.t_List) (mc1 : t_IrTy) -> (match mc1 with
  | C_IrTy_IrTyFun (dtb__2, dtb__3) -> (C_IrTy_IrTyFun (((v_irTySubstVars mc0) dtb__2), ((v_irTySubstVars mc0) dtb__3)))
  | C_IrTy_IrTyData (dtb__4, dtb__5) -> (C_IrTy_IrTyData (dtb__4, ((B_dData_dList.v_map (fun (x : t_IrTy) -> ((v_irTySubstVars mc0) x))) dtb__5)))
  | C_IrTy_IrTyRef (dtb__6) -> (C_IrTy_IrTyRef (((v_irTySubstVars mc0) dtb__6)))
  | C_IrTy_IrTyArray (dtb__7) -> (C_IrTy_IrTyArray (((v_irTySubstVars mc0) dtb__7)))
  | C_IrTy_IrTyOpaque -> C_IrTy_IrTyOpaque
  | C_IrTy_IrTyFloat -> C_IrTy_IrTyFloat
  | C_IrTy_IrTyBool -> C_IrTy_IrTyBool
  | C_IrTy_IrTyStr -> C_IrTy_IrTyStr
  | C_IrTy_IrTyInt -> C_IrTy_IrTyInt
  | C_IrTy_IrTyVar (dtb__8) -> ((v_irTyVarAt mc0) dtb__8)
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Ir/Model.vuna"
let v_irTyDataArgsOf = (fun (mc0 : t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (match dtb__9 with
  | C_IrTy_IrTyData (dtb__10, dtb__11) -> dtb__11
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 79 "Vuna/Ir/Model.vuna"
let rec v_irTyAt = (fun (mc0 : t_IrTy B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__12, dtb__13) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__12)) else ((v_irTyAt dtb__13) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Ir/Model.vuna"
let rec v_irTyAnnotatable = (fun (mc0 : t_IrTy) -> (match mc0 with
  | C_IrTy_IrTyFun (dtb__14, dtb__15) -> (if (v_irTyAnnotatable dtb__14) then (v_irTyAnnotatable dtb__15) else false)
  | C_IrTy_IrTyData (dtb__16, dtb__17) -> (v_allAnnotatableIrTys dtb__17)
  | C_IrTy_IrTyRef (dtb__18) -> (v_irTyAnnotatable dtb__18)
  | C_IrTy_IrTyArray (dtb__19) -> (v_irTyAnnotatable dtb__19)
  | C_IrTy_IrTyOpaque -> false
  | C_IrTy_IrTyFloat -> true
  | C_IrTy_IrTyBool -> true
  | C_IrTy_IrTyStr -> true
  | C_IrTy_IrTyInt -> true
  | C_IrTy_IrTyVar (dtb__20) -> false
  | _ -> failwith "DT: impossible branch"
))
# 98 "Vuna/Ir/Model.vuna"
and v_allAnnotatableIrTys = (fun (mc0 : t_IrTy B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (if (v_irTyAnnotatable dtb__21) then (v_allAnnotatableIrTys dtb__22) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Ir/Model.vuna"
let v_sameBinderId = (fun (a : t_IrBinder) (b : t_IrBinder) -> ((a).f_IrBinder_irBinderId = (b).f_IrBinder_irBinderId))

# 135 "Vuna/Ir/Model.vuna"
let v_mkIrBinder = (fun (id : int) (name : string) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBUser (name)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 139 "Vuna/Ir/Model.vuna"
let v_mkIrBinderTyped = (fun (id : int) (name : string) (ty : t_IrTy) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBUser (name)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (ty)) })

# 143 "Vuna/Ir/Model.vuna"
let v_mkIrBinderOpaque = (fun (id : int) (name : string) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBUser (name)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (C_IrTy_IrTyOpaque)) })

# 147 "Vuna/Ir/Model.vuna"
let v_mkIrBinderErased = { f_IrBinder_irBinderId = 0; f_IrBinder_irBinderName = C_IrBName_IrBWild; f_IrBinder_irBinderErased = true; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing }

# 151 "Vuna/Ir/Model.vuna"
let v_mkIrBinderArm = (fun (id : int) (n : int) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBArm (n)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 155 "Vuna/Ir/Model.vuna"
let v_mkIrBinderNat = (fun (id : int) (n : int) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = (C_IrBName_IrBNat (n)); f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 159 "Vuna/Ir/Model.vuna"
let v_mkIrBinderWild = (fun (id : int) -> { f_IrBinder_irBinderId = id; f_IrBinder_irBinderName = C_IrBName_IrBWild; f_IrBinder_irBinderErased = false; f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })

# 274 "Vuna/Ir/Model.vuna"
let rec v_irLamTyFuel = (fun (fuel : int) (bodyTy : t_IrTy B_dData_dMaybe.t_Maybe) (bs : t_IrBinder B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match bs with
  | B_dData_dList.C_List_Nil -> bodyTy
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (match (((v_irLamTyFuel (fuel - 1)) bodyTy) dtb__24) with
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

# 238 "Vuna/Ir/Model.vuna"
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
  | C_Ir_IrCtor (dtb__64, dtb__65, dtb__66, dtb__67) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrRt (dtb__68) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrRtApp (dtb__69, dtb__70) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrNatCase (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Ir_IrEffThunk (dtb__76, dtb__77, dtb__78, dtb__79, dtb__80) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 235 "Vuna/Ir/Model.vuna"
let v_irResultTyOf = (fun (ir : t_Ir) -> ((v_irResultTyFuel 256) ir))

# 293 "Vuna/Ir/Model.vuna"
let v_irEffTypeName = "Base.Effect.Core.Eff"

# 296 "Vuna/Ir/Model.vuna"
let v_irEffMkCtor = "Base.Effect.Core.Eff.MkEff"

# 300 "Vuna/Ir/Model.vuna"
let v_irEffRaiseName = "Base.Effect.Core.raise"

# 330 "Vuna/Ir/Model.vuna"
let v_irDefName = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__81, dtb__82, dtb__83, dtb__84) -> dtb__81
  | C_IrDef_IrDef (dtb__85, dtb__86, dtb__87, dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> dtb__85
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Ir/Model.vuna"
let v_irDefArity = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__93, dtb__94, dtb__95, dtb__96) -> 0
  | C_IrDef_IrDef (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> dtb__98
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Ir/Model.vuna"
let v_irDefDeps = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__105, dtb__106, dtb__107, dtb__108) -> B_dData_dList.C_List_Nil
  | C_IrDef_IrDef (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113, dtb__114, dtb__115, dtb__116) -> dtb__111
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Ir/Model.vuna"
let v_irDefTy = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__117, dtb__118, dtb__119, dtb__120) -> (B_dData_dMaybe.C_Maybe_Just (dtb__118))
  | C_IrDef_IrDef (dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> dtb__124
  | _ -> failwith "DT: impossible branch"
))

# 346 "Vuna/Ir/Model.vuna"
let v_irDefBody = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__129, dtb__130, dtb__131, dtb__132) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_IrDef_IrDef (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> (B_dData_dMaybe.C_Maybe_Just (dtb__137))
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Ir/Model.vuna"
let v_irDefExtern = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__141, dtb__142, dtb__143, dtb__144) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__143 }))
  | C_IrDef_IrDef (dtb__145, dtb__146, dtb__147, dtb__148, dtb__149, dtb__150, dtb__151, dtb__152) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vuna/Ir/Model.vuna"
let v_irDefRecValueOk = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__153, dtb__154, dtb__155, dtb__156) -> true
  | C_IrDef_IrDef (dtb__157, dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> dtb__162
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Ir/Model.vuna"
let v_irDefInitGuard = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__165, dtb__166, dtb__167, dtb__168) -> false
  | C_IrDef_IrDef (dtb__169, dtb__170, dtb__171, dtb__172, dtb__173, dtb__174, dtb__175, dtb__176) -> dtb__175
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Ir/Model.vuna"
let v_irDefSpan = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__177, dtb__178, dtb__179, dtb__180) -> dtb__180
  | C_IrDef_IrDef (dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188) -> dtb__188
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Ir/Model.vuna"
let rec v_irSharedCtorShapeOf = (fun (mc0 : string) (mc1 : (string, string, bool B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__191; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__192; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__193 } -> (if (dtb__191 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 })) else ((v_irSharedCtorShapeOf mc0) dtb__190))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Ir/Model.vuna"
let rec v_irSharedRecordFieldsOf = (fun (mc0 : string) (mc1 : (string, (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__194) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__194) else ((v_irSharedRecordFieldsOf mc0) dtb__195))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Ir/Model.vuna"
let v_irInlineArity = (fun (mc0 : string) -> (if (mc0 = "+") then 2 else (if (mc0 = "-") then 2 else (if (mc0 = "*") then 2 else (if (mc0 = "/") then 2 else (if (mc0 = "&&") then 2 else (if (mc0 = "||") then 2 else (if (mc0 = "bitAnd") then 2 else (if (mc0 = "bitOr") then 2 else (if (mc0 = "bitXor") then 2 else (if (mc0 = "bitNot") then 1 else (if (mc0 = "bitShl") then 2 else (if (mc0 = "bitShr") then 2 else (if (mc0 = "++") then 2 else (if (mc0 = "strLength") then 1 else (if (mc0 = "strAt") then 2 else (if (mc0 = "strFromInt") then 1 else (if (mc0 = "bi_eq_int") then 2 else (if (mc0 = "bi_neq_int") then 2 else (if (mc0 = "effectId") then 1 else (if (mc0 = "bi_eq_str") then 2 else (if (mc0 = "bi_neq_str") then 2 else (if (mc0 = "bi_lt_int") then 2 else (if (mc0 = "bi_le_int") then 2 else (if (mc0 = "bi_gt_int") then 2 else (if (mc0 = "bi_ge_int") then 2 else (if (mc0 = "bi_lt_str") then 2 else (if (mc0 = "bi_le_str") then 2 else (if (mc0 = "bi_gt_str") then 2 else (if (mc0 = "bi_ge_str") then 2 else (if (mc0 = "bi_lt_bool") then 2 else (if (mc0 = "bi_le_bool") then 2 else (if (mc0 = "bi_gt_bool") then 2 else (if (mc0 = "bi_ge_bool") then 2 else (if (mc0 = "bi_add_float") then 2 else (if (mc0 = "bi_sub_float") then 2 else (if (mc0 = "bi_mul_float") then 2 else (if (mc0 = "bi_div_float") then 2 else (if (mc0 = "bi_eq_float") then 2 else (if (mc0 = "bi_neq_float") then 2 else (if (mc0 = "bi_lt_float") then 2 else (if (mc0 = "bi_le_float") then 2 else (if (mc0 = "bi_gt_float") then 2 else (if (mc0 = "bi_ge_float") then 2 else (if (mc0 = "@ir@m@runEff") then 2 else (if (mc0 = "@ir@d@perform") then 3 else (if (mc0 = "@ir@d@handle") then 5 else (if (mc0 = "@ir@d@resume") then 2 else (if (mc0 = "@ir@d@resumeNt") then 2 else (if (mc0 = "@ir@d@handleA") then 5 else (if (mc0 = "@ir@d@self") then 1 else (if (mc0 = "natToInt") then 1 else (if (mc0 = "natFromInt") then 1 else (if (mc0 = "natAdd") then 2 else (if (mc0 = "natSub") then 2 else (if (mc0 = "natMul") then 2 else (if (mc0 = "natDiv") then 2 else 0)))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 529 "Vuna/Ir/Model.vuna"
let v_irListFamilyOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__196; f_IrListFam_irListNil = dtb__197; f_IrListFam_irListCons = dtb__198 } -> dtb__196
  | _ -> failwith "DT: impossible branch"
))

# 533 "Vuna/Ir/Model.vuna"
let v_irListNilOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__199; f_IrListFam_irListNil = dtb__200; f_IrListFam_irListCons = dtb__201 } -> dtb__200
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Ir/Model.vuna"
let v_irListConsOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__202; f_IrListFam_irListNil = dtb__203; f_IrListFam_irListCons = dtb__204 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 541 "Vuna/Ir/Model.vuna"
let v_irAltCtorOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__205; f_IrAlt_irAltBinders = dtb__206; f_IrAlt_irAltBody = dtb__207 } -> dtb__205
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Ir/Model.vuna"
let v_irAltBindersOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__208; f_IrAlt_irAltBinders = dtb__209; f_IrAlt_irAltBody = dtb__210 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Ir/Model.vuna"
let v_irAltBodyOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__211; f_IrAlt_irAltBinders = dtb__212; f_IrAlt_irAltBody = dtb__213 } -> dtb__213
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vuna/Ir/Model.vuna"
let[@tail_mod_cons] rec v_altBodies = (fun (mc0 : t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (B_dData_dList.C_List__x58__x58_ ((v_irAltBodyOf dtb__214), (v_altBodies dtb__215)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Ir/Model.vuna"
let v_maybeAltBodies = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (B_dData_dList.C_List__x58__x58_ ((v_irAltBodyOf dtb__216), B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 554 "Vuna/Ir/Model.vuna"
let v_irChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrFloatLit (dtb__217) -> B_dData_dList.C_List_Nil
  | C_Ir_IrBool (dtb__218) -> B_dData_dList.C_List_Nil
  | C_Ir_IrStr (dtb__219) -> B_dData_dList.C_List_Nil
  | C_Ir_IrInt (dtb__220) -> B_dData_dList.C_List_Nil
  | C_Ir_IrRt (dtb__221) -> B_dData_dList.C_List_Nil
  | C_Ir_IrGlobal (dtb__222) -> B_dData_dList.C_List_Nil
  | C_Ir_IrVar (dtb__223) -> B_dData_dList.C_List_Nil
  | C_Ir_IrTail (dtb__224) -> (B_dData_dList.C_List__x58__x58_ (dtb__224, B_dData_dList.C_List_Nil))
  | C_Ir_IrEffThunk (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229) -> (B_dData_dList.C_List__x58__x58_ (dtb__229, B_dData_dList.C_List_Nil))
  | C_Ir_IrConcatMany (dtb__230) -> dtb__230
  | C_Ir_IrNatCase (dtb__231, dtb__232, dtb__233, dtb__234, dtb__235) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (dtb__231, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append (v_maybeAltBodies dtb__233)) ((B_dData_dList.v_append (v_maybeAltBodies dtb__234)) (v_maybeAltBodies dtb__235))))
  | C_Ir_IrCase (dtb__236, dtb__237, dtb__238, dtb__239) -> (B_dData_dList.C_List__x58__x58_ (dtb__238, (v_altBodies dtb__239)))
  | C_Ir_IrIf (dtb__240, dtb__241, dtb__242) -> (B_dData_dList.C_List__x58__x58_ (dtb__240, (B_dData_dList.C_List__x58__x58_ (dtb__241, (B_dData_dList.C_List__x58__x58_ (dtb__242, B_dData_dList.C_List_Nil))))))
  | C_Ir_IrApp (dtb__243, dtb__244, dtb__245) -> (B_dData_dList.C_List__x58__x58_ (dtb__244, (B_dData_dList.C_List__x58__x58_ (dtb__245, B_dData_dList.C_List_Nil))))
  | C_Ir_IrLam (dtb__246, dtb__247, dtb__248) -> (B_dData_dList.C_List__x58__x58_ (dtb__248, B_dData_dList.C_List_Nil))
  | C_Ir_IrLet (dtb__249, dtb__250, dtb__251) -> (B_dData_dList.C_List__x58__x58_ (dtb__250, (B_dData_dList.C_List__x58__x58_ (dtb__251, B_dData_dList.C_List_Nil))))
  | C_Ir_IrCast (dtb__252, dtb__253, dtb__254) -> (B_dData_dList.C_List__x58__x58_ (dtb__254, B_dData_dList.C_List_Nil))
  | C_Ir_IrRtApp (dtb__255, dtb__256) -> dtb__256
  | C_Ir_IrRecUpd (dtb__257, dtb__258, dtb__259, dtb__260) -> (B_dData_dList.C_List__x58__x58_ (dtb__257, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__259)))
  | C_Ir_IrProj (dtb__261, dtb__262, dtb__263, dtb__264) -> (B_dData_dList.C_List__x58__x58_ (dtb__261, B_dData_dList.C_List_Nil))
  | C_Ir_IrCtor (dtb__265, dtb__266, dtb__267, dtb__268) -> dtb__268
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vuna/Ir/Model.vuna"
let v_irEntryShowOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__269; f_IrEntry_irEntryMain = dtb__270; f_IrEntry_irEntryIsAction = dtb__271; f_IrEntry_irEntryRunMain = dtb__272; f_IrEntry_irEntryHandlers = dtb__273; f_IrEntry_irEntryRowTags = dtb__274 } -> dtb__269
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Ir/Model.vuna"
let v_irEntryMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__275; f_IrEntry_irEntryMain = dtb__276; f_IrEntry_irEntryIsAction = dtb__277; f_IrEntry_irEntryRunMain = dtb__278; f_IrEntry_irEntryHandlers = dtb__279; f_IrEntry_irEntryRowTags = dtb__280 } -> dtb__276
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Ir/Model.vuna"
let v_irEntryIsActionOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__281; f_IrEntry_irEntryMain = dtb__282; f_IrEntry_irEntryIsAction = dtb__283; f_IrEntry_irEntryRunMain = dtb__284; f_IrEntry_irEntryHandlers = dtb__285; f_IrEntry_irEntryRowTags = dtb__286 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Ir/Model.vuna"
let v_irEntryRunMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__287; f_IrEntry_irEntryMain = dtb__288; f_IrEntry_irEntryIsAction = dtb__289; f_IrEntry_irEntryRunMain = dtb__290; f_IrEntry_irEntryHandlers = dtb__291; f_IrEntry_irEntryRowTags = dtb__292 } -> dtb__290
  | _ -> failwith "DT: impossible branch"
))

# 605 "Vuna/Ir/Model.vuna"
let v_irEntryHandlersOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__293; f_IrEntry_irEntryMain = dtb__294; f_IrEntry_irEntryIsAction = dtb__295; f_IrEntry_irEntryRunMain = dtb__296; f_IrEntry_irEntryHandlers = dtb__297; f_IrEntry_irEntryRowTags = dtb__298 } -> dtb__297
  | _ -> failwith "DT: impossible branch"
))

# 609 "Vuna/Ir/Model.vuna"
let v_irEntryRowTagsOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__299; f_IrEntry_irEntryMain = dtb__300; f_IrEntry_irEntryIsAction = dtb__301; f_IrEntry_irEntryRunMain = dtb__302; f_IrEntry_irEntryHandlers = dtb__303; f_IrEntry_irEntryRowTags = dtb__304 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 613 "Vuna/Ir/Model.vuna"
let v_irProgSharedOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__305; f_IrProgram_irProgUnit = dtb__306 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 617 "Vuna/Ir/Model.vuna"
let v_irProgUnitOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__307; f_IrProgram_irProgUnit = dtb__308 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Ir/Model.vuna"
let rec v_irSize = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrTail (dtb__309) -> (v_irSize dtb__309)
  | _ -> (1 + (v_irSizeChildren mc0))
))
# 628 "Vuna/Ir/Model.vuna"
and v_irSizeChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrFloatLit (dtb__310) -> 0
  | C_Ir_IrBool (dtb__311) -> 0
  | C_Ir_IrStr (dtb__312) -> 0
  | C_Ir_IrInt (dtb__313) -> 0
  | C_Ir_IrRt (dtb__314) -> 0
  | C_Ir_IrGlobal (dtb__315) -> 0
  | C_Ir_IrVar (dtb__316) -> 0
  | C_Ir_IrEffThunk (dtb__317, dtb__318, dtb__319, dtb__320, dtb__321) -> (v_irSize dtb__321)
  | C_Ir_IrConcatMany (dtb__322) -> (v_irSizeList dtb__322)
  | C_Ir_IrNatCase (dtb__323, dtb__324, dtb__325, dtb__326, dtb__327) -> ((((v_irSize dtb__323) + (v_irSizeAlt dtb__325)) + (v_irSizeAlt dtb__326)) + (v_irSizeAlt dtb__327))
  | C_Ir_IrCase (dtb__328, dtb__329, dtb__330, dtb__331) -> ((v_irSize dtb__330) + (v_irSizeAlts dtb__331))
  | C_Ir_IrIf (dtb__332, dtb__333, dtb__334) -> (((v_irSize dtb__332) + (v_irSize dtb__333)) + (v_irSize dtb__334))
  | C_Ir_IrTail (dtb__335) -> (v_irSize dtb__335)
  | C_Ir_IrApp (dtb__336, dtb__337, dtb__338) -> ((v_irSize dtb__337) + (v_irSize dtb__338))
  | C_Ir_IrLam (dtb__339, dtb__340, dtb__341) -> (v_irSize dtb__341)
  | C_Ir_IrLet (dtb__342, dtb__343, dtb__344) -> ((v_irSize dtb__343) + (v_irSize dtb__344))
  | C_Ir_IrCast (dtb__345, dtb__346, dtb__347) -> (v_irSize dtb__347)
  | C_Ir_IrRtApp (dtb__348, dtb__349) -> (v_irSizeList dtb__349)
  | C_Ir_IrRecUpd (dtb__350, dtb__351, dtb__352, dtb__353) -> ((v_irSize dtb__350) + (v_irSizeFields dtb__352))
  | C_Ir_IrProj (dtb__354, dtb__355, dtb__356, dtb__357) -> (v_irSize dtb__354)
  | C_Ir_IrCtor (dtb__358, dtb__359, dtb__360, dtb__361) -> (v_irSizeList dtb__361)
  | _ -> failwith "DT: impossible branch"
))
# 652 "Vuna/Ir/Model.vuna"
and v_irSizeList = (fun (mc0 : t_Ir B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__362, dtb__363) -> ((v_irSize dtb__362) + (v_irSizeList dtb__363))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 656 "Vuna/Ir/Model.vuna"
and v_irSizeFields = (fun (mc0 : (string, t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__364, dtb__365) -> (match dtb__364 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__366; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__367 } -> ((v_irSize dtb__367) + (v_irSizeFields dtb__365))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 660 "Vuna/Ir/Model.vuna"
and v_irSizeAlts = (fun (mc0 : t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> ((v_irSize (v_irAltBodyOf dtb__368)) + (v_irSizeAlts dtb__369))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 664 "Vuna/Ir/Model.vuna"
and v_irSizeAlt = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (v_irSize (v_irAltBodyOf dtb__370))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Ir/Model.vuna"
let v_irBinderId = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__371; f_IrBinder_irBinderName = dtb__372; f_IrBinder_irBinderErased = dtb__373; f_IrBinder_irBinderTy = dtb__374 } -> dtb__371
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Ir/Model.vuna"
let v_irBinderName = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__375; f_IrBinder_irBinderName = dtb__376; f_IrBinder_irBinderErased = dtb__377; f_IrBinder_irBinderTy = dtb__378 } -> dtb__376
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Ir/Model.vuna"
let v_irBinderErased = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__379; f_IrBinder_irBinderName = dtb__380; f_IrBinder_irBinderErased = dtb__381; f_IrBinder_irBinderTy = dtb__382 } -> dtb__381
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Ir/Model.vuna"
let v_irBinderTy = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__383; f_IrBinder_irBinderName = dtb__384; f_IrBinder_irBinderErased = dtb__385; f_IrBinder_irBinderTy = dtb__386 } -> dtb__386
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Ir/Model.vuna"
let v_irAltCtor = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__387; f_IrAlt_irAltBinders = dtb__388; f_IrAlt_irAltBody = dtb__389 } -> dtb__387
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Ir/Model.vuna"
let v_irAltBinders = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__390; f_IrAlt_irAltBinders = dtb__391; f_IrAlt_irAltBody = dtb__392 } -> dtb__391
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Ir/Model.vuna"
let v_irAltBody = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__393; f_IrAlt_irAltBinders = dtb__394; f_IrAlt_irAltBody = dtb__395 } -> dtb__395
  | _ -> failwith "DT: impossible branch"
))

# 369 "Vuna/Ir/Model.vuna"
let v_irGroupIsRec = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__396; f_IrGroup_irGroupDefs = dtb__397 } -> dtb__396
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Ir/Model.vuna"
let v_irGroupDefs = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__398; f_IrGroup_irGroupDefs = dtb__399 } -> dtb__399
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Ir/Model.vuna"
let v_irEntryShow = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__400; f_IrEntry_irEntryMain = dtb__401; f_IrEntry_irEntryIsAction = dtb__402; f_IrEntry_irEntryRunMain = dtb__403; f_IrEntry_irEntryHandlers = dtb__404; f_IrEntry_irEntryRowTags = dtb__405 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Ir/Model.vuna"
let v_irEntryMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__406; f_IrEntry_irEntryMain = dtb__407; f_IrEntry_irEntryIsAction = dtb__408; f_IrEntry_irEntryRunMain = dtb__409; f_IrEntry_irEntryHandlers = dtb__410; f_IrEntry_irEntryRowTags = dtb__411 } -> dtb__407
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Ir/Model.vuna"
let v_irEntryIsAction = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__412; f_IrEntry_irEntryMain = dtb__413; f_IrEntry_irEntryIsAction = dtb__414; f_IrEntry_irEntryRunMain = dtb__415; f_IrEntry_irEntryHandlers = dtb__416; f_IrEntry_irEntryRowTags = dtb__417 } -> dtb__414
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Ir/Model.vuna"
let v_irEntryRunMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__418; f_IrEntry_irEntryMain = dtb__419; f_IrEntry_irEntryIsAction = dtb__420; f_IrEntry_irEntryRunMain = dtb__421; f_IrEntry_irEntryHandlers = dtb__422; f_IrEntry_irEntryRowTags = dtb__423 } -> dtb__421
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vuna/Ir/Model.vuna"
let v_irEntryHandlers = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__424; f_IrEntry_irEntryMain = dtb__425; f_IrEntry_irEntryIsAction = dtb__426; f_IrEntry_irEntryRunMain = dtb__427; f_IrEntry_irEntryHandlers = dtb__428; f_IrEntry_irEntryRowTags = dtb__429 } -> dtb__428
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Ir/Model.vuna"
let v_irEntryRowTags = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__430; f_IrEntry_irEntryMain = dtb__431; f_IrEntry_irEntryIsAction = dtb__432; f_IrEntry_irEntryRunMain = dtb__433; f_IrEntry_irEntryHandlers = dtb__434; f_IrEntry_irEntryRowTags = dtb__435 } -> dtb__435
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Ir/Model.vuna"
let v_irListFamily = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__436; f_IrListFam_irListNil = dtb__437; f_IrListFam_irListCons = dtb__438 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Ir/Model.vuna"
let v_irListNil = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__439; f_IrListFam_irListNil = dtb__440; f_IrListFam_irListCons = dtb__441 } -> dtb__440
  | _ -> failwith "DT: impossible branch"
))

# 399 "Vuna/Ir/Model.vuna"
let v_irListCons = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__442; f_IrListFam_irListNil = dtb__443; f_IrListFam_irListCons = dtb__444 } -> dtb__444
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Ir/Model.vuna"
let v_irSharedRecordFields = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__445; f_IrShared_irSharedListFam = dtb__446; f_IrShared_irSharedUsesFloat = dtb__447; f_IrShared_irSharedUsesTrace = dtb__448; f_IrShared_irSharedUsesObs = dtb__449; f_IrShared_irSharedDefLocs = dtb__450; f_IrShared_irSharedCtorShapes = dtb__451; f_IrShared_irSharedUsesHost = dtb__452; f_IrShared_irSharedUsesEff = dtb__453; f_IrShared_irSharedVecFlat = dtb__454 } -> dtb__445
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Ir/Model.vuna"
let v_irSharedListFam = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__455; f_IrShared_irSharedListFam = dtb__456; f_IrShared_irSharedUsesFloat = dtb__457; f_IrShared_irSharedUsesTrace = dtb__458; f_IrShared_irSharedUsesObs = dtb__459; f_IrShared_irSharedDefLocs = dtb__460; f_IrShared_irSharedCtorShapes = dtb__461; f_IrShared_irSharedUsesHost = dtb__462; f_IrShared_irSharedUsesEff = dtb__463; f_IrShared_irSharedVecFlat = dtb__464 } -> dtb__456
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Ir/Model.vuna"
let v_irSharedUsesFloat = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__465; f_IrShared_irSharedListFam = dtb__466; f_IrShared_irSharedUsesFloat = dtb__467; f_IrShared_irSharedUsesTrace = dtb__468; f_IrShared_irSharedUsesObs = dtb__469; f_IrShared_irSharedDefLocs = dtb__470; f_IrShared_irSharedCtorShapes = dtb__471; f_IrShared_irSharedUsesHost = dtb__472; f_IrShared_irSharedUsesEff = dtb__473; f_IrShared_irSharedVecFlat = dtb__474 } -> dtb__467
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vuna/Ir/Model.vuna"
let v_irSharedUsesTrace = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__475; f_IrShared_irSharedListFam = dtb__476; f_IrShared_irSharedUsesFloat = dtb__477; f_IrShared_irSharedUsesTrace = dtb__478; f_IrShared_irSharedUsesObs = dtb__479; f_IrShared_irSharedDefLocs = dtb__480; f_IrShared_irSharedCtorShapes = dtb__481; f_IrShared_irSharedUsesHost = dtb__482; f_IrShared_irSharedUsesEff = dtb__483; f_IrShared_irSharedVecFlat = dtb__484 } -> dtb__478
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Ir/Model.vuna"
let v_irSharedUsesObs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__485; f_IrShared_irSharedListFam = dtb__486; f_IrShared_irSharedUsesFloat = dtb__487; f_IrShared_irSharedUsesTrace = dtb__488; f_IrShared_irSharedUsesObs = dtb__489; f_IrShared_irSharedDefLocs = dtb__490; f_IrShared_irSharedCtorShapes = dtb__491; f_IrShared_irSharedUsesHost = dtb__492; f_IrShared_irSharedUsesEff = dtb__493; f_IrShared_irSharedVecFlat = dtb__494 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Ir/Model.vuna"
let v_irSharedDefLocs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__495; f_IrShared_irSharedListFam = dtb__496; f_IrShared_irSharedUsesFloat = dtb__497; f_IrShared_irSharedUsesTrace = dtb__498; f_IrShared_irSharedUsesObs = dtb__499; f_IrShared_irSharedDefLocs = dtb__500; f_IrShared_irSharedCtorShapes = dtb__501; f_IrShared_irSharedUsesHost = dtb__502; f_IrShared_irSharedUsesEff = dtb__503; f_IrShared_irSharedVecFlat = dtb__504 } -> dtb__500
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Ir/Model.vuna"
let v_irSharedCtorShapes = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__505; f_IrShared_irSharedListFam = dtb__506; f_IrShared_irSharedUsesFloat = dtb__507; f_IrShared_irSharedUsesTrace = dtb__508; f_IrShared_irSharedUsesObs = dtb__509; f_IrShared_irSharedDefLocs = dtb__510; f_IrShared_irSharedCtorShapes = dtb__511; f_IrShared_irSharedUsesHost = dtb__512; f_IrShared_irSharedUsesEff = dtb__513; f_IrShared_irSharedVecFlat = dtb__514 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Ir/Model.vuna"
let v_irSharedUsesHost = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__515; f_IrShared_irSharedListFam = dtb__516; f_IrShared_irSharedUsesFloat = dtb__517; f_IrShared_irSharedUsesTrace = dtb__518; f_IrShared_irSharedUsesObs = dtb__519; f_IrShared_irSharedDefLocs = dtb__520; f_IrShared_irSharedCtorShapes = dtb__521; f_IrShared_irSharedUsesHost = dtb__522; f_IrShared_irSharedUsesEff = dtb__523; f_IrShared_irSharedVecFlat = dtb__524 } -> dtb__522
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Ir/Model.vuna"
let v_irSharedUsesEff = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__525; f_IrShared_irSharedListFam = dtb__526; f_IrShared_irSharedUsesFloat = dtb__527; f_IrShared_irSharedUsesTrace = dtb__528; f_IrShared_irSharedUsesObs = dtb__529; f_IrShared_irSharedDefLocs = dtb__530; f_IrShared_irSharedCtorShapes = dtb__531; f_IrShared_irSharedUsesHost = dtb__532; f_IrShared_irSharedUsesEff = dtb__533; f_IrShared_irSharedVecFlat = dtb__534 } -> dtb__533
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Ir/Model.vuna"
let v_irSharedVecFlat = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__535; f_IrShared_irSharedListFam = dtb__536; f_IrShared_irSharedUsesFloat = dtb__537; f_IrShared_irSharedUsesTrace = dtb__538; f_IrShared_irSharedUsesObs = dtb__539; f_IrShared_irSharedDefLocs = dtb__540; f_IrShared_irSharedCtorShapes = dtb__541; f_IrShared_irSharedUsesHost = dtb__542; f_IrShared_irSharedUsesEff = dtb__543; f_IrShared_irSharedVecFlat = dtb__544 } -> dtb__544
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Ir/Model.vuna"
let v_irUnitTyDecls = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__545; f_IrUnit_irUnitGroups = dtb__546; f_IrUnit_irUnitHasListFamily = dtb__547; f_IrUnit_irUnitTypeRefs = dtb__548; f_IrUnit_irUnitEntry = dtb__549 } -> dtb__545
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Ir/Model.vuna"
let v_irUnitGroups = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__550; f_IrUnit_irUnitGroups = dtb__551; f_IrUnit_irUnitHasListFamily = dtb__552; f_IrUnit_irUnitTypeRefs = dtb__553; f_IrUnit_irUnitEntry = dtb__554 } -> dtb__551
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Ir/Model.vuna"
let v_irUnitHasListFamily = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__555; f_IrUnit_irUnitGroups = dtb__556; f_IrUnit_irUnitHasListFamily = dtb__557; f_IrUnit_irUnitTypeRefs = dtb__558; f_IrUnit_irUnitEntry = dtb__559 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Ir/Model.vuna"
let v_irUnitTypeRefs = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__560; f_IrUnit_irUnitGroups = dtb__561; f_IrUnit_irUnitHasListFamily = dtb__562; f_IrUnit_irUnitTypeRefs = dtb__563; f_IrUnit_irUnitEntry = dtb__564 } -> dtb__563
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Ir/Model.vuna"
let v_irUnitEntry = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__565; f_IrUnit_irUnitGroups = dtb__566; f_IrUnit_irUnitHasListFamily = dtb__567; f_IrUnit_irUnitTypeRefs = dtb__568; f_IrUnit_irUnitEntry = dtb__569 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Ir/Model.vuna"
let v_irProgShared = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__570; f_IrProgram_irProgUnit = dtb__571 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))

# 462 "Vuna/Ir/Model.vuna"
let v_irProgUnit = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__572; f_IrProgram_irProgUnit = dtb__573 } -> dtb__573
  | _ -> failwith "DT: impossible branch"
))
