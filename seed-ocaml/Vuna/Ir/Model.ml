open Vuna_runtime
type t_IrTy = C_IrTy_IrTyVar of (int) | C_IrTy_IrTyInt | C_IrTy_IrTyStr | C_IrTy_IrTyBool | C_IrTy_IrTyFloat | C_IrTy_IrTyOpaque | C_IrTy_IrTyArray of (t_IrTy) | C_IrTy_IrTyRef of (t_IrTy) | C_IrTy_IrTyData of (string) * (t_IrTy B_dData_dList.t_List) | C_IrTy_IrTyFun of (t_IrTy) * (t_IrTy)
and t_IrBName = C_IrBName_IrBUser of (string) | C_IrBName_IrBArm of (int) | C_IrBName_IrBNat of (int) | C_IrBName_IrBWild
and t_IrBinder = { f_IrBinder_irBinderId : int; f_IrBinder_irBinderName : t_IrBName; f_IrBinder_irBinderErased : bool; f_IrBinder_irBinderTy : t_IrTy B_dData_dMaybe.t_Maybe }
and t_IrAlt = { f_IrAlt_irAltCtor : (string, string) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe; f_IrAlt_irAltBinders : t_IrBinder B_dData_dList.t_List; f_IrAlt_irAltBody : t_Ir }
and t_Ir = C_Ir_IrVar of (t_IrBinder) | C_Ir_IrGlobal of (string) | C_Ir_IrCtor of (string) * (string) * (t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) * (t_Ir B_dData_dList.t_List) | C_Ir_IrProj of (t_Ir) * (string) * (string) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRecUpd of (t_Ir) * (string) * ((string, t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRt of (Vuna_dIr_dSym.t_IrRtSym) | C_Ir_IrRtApp of (Vuna_dIr_dSym.t_IrRtSym) * (t_Ir B_dData_dList.t_List) | C_Ir_IrCast of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrInt of (int) | C_Ir_IrStr of (string) | C_Ir_IrBool of (bool) | C_Ir_IrFloatLit of (string) | C_Ir_IrLet of (t_IrBinder B_dData_dList.t_List) * (t_Ir) * (t_Ir) | C_Ir_IrLam of (t_IrBinder B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrApp of ((t_IrTy, t_IrTy) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_Ir) | C_Ir_IrTail of (t_Ir) | C_Ir_IrIf of (t_Ir) * (t_Ir) * (t_Ir) | C_Ir_IrCase of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_IrAlt B_dData_dList.t_List) | C_Ir_IrNatCase of (t_Ir) * (int) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) | C_Ir_IrConcatMany of (t_Ir B_dData_dList.t_List) | C_Ir_IrEffThunk of (string) * (string) * (t_IrTy) * (int) * (t_Ir)
and t_IrTyDecl = C_IrTyDecl_IrVariantDecl of (string) * (int) * ((string, t_IrTy B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_IrTyDecl_IrRecordDecl of (string) * (int) * ((int, string) B_dData_dPair.t_Pair B_dData_dList.t_List) * (t_IrTy B_dData_dList.t_List) | C_IrTyDecl_IrUnboxedDecl of (string) * (int) * (t_IrTy)
and t_IrDef = C_IrDef_IrDef of (string) * (int) * (string B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (bool) * (bool) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe) | C_IrDef_IrExternDef of (string) * (t_IrTy) * (string) * (Base_dSource.t_Span B_dData_dMaybe.t_Maybe)
and t_IrGroup = { f_IrGroup_irGroupIsRec : bool; f_IrGroup_irGroupDefs : t_IrDef B_dData_dList.t_List }
and t_IrEntry = { f_IrEntry_irEntryShow : t_Ir; f_IrEntry_irEntryMain : string; f_IrEntry_irEntryIsAction : bool; f_IrEntry_irEntryRunMain : string B_dData_dMaybe.t_Maybe; f_IrEntry_irEntryHandlers : string B_dData_dList.t_List; f_IrEntry_irEntryRowTags : string B_dData_dList.t_List }
and t_IrListFam = { f_IrListFam_irListFamily : string; f_IrListFam_irListNil : string; f_IrListFam_irListCons : string }
and t_IrShared = { f_IrShared_irSharedRecordFields : (string, (int, string) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List; f_IrShared_irSharedListFam : t_IrListFam B_dData_dMaybe.t_Maybe; f_IrShared_irSharedUsesFloat : bool; f_IrShared_irSharedUsesTrace : bool; f_IrShared_irSharedUsesObs : bool; f_IrShared_irSharedDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List; f_IrShared_irSharedCtorShapes : (string, (string, bool B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List; f_IrShared_irSharedUsesHost : bool; f_IrShared_irSharedUsesSched : bool; f_IrShared_irSharedUsesEff : bool }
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__52)))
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

# 326 "Vuna/Ir/Model.vuna"
let v_irDefName = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__81, dtb__82, dtb__83, dtb__84) -> dtb__81
  | C_IrDef_IrDef (dtb__85, dtb__86, dtb__87, dtb__88, dtb__89, dtb__90, dtb__91, dtb__92) -> dtb__85
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Ir/Model.vuna"
let v_irDefArity = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__93, dtb__94, dtb__95, dtb__96) -> 0
  | C_IrDef_IrDef (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103, dtb__104) -> dtb__98
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Ir/Model.vuna"
let v_irDefDeps = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__105, dtb__106, dtb__107, dtb__108) -> B_dData_dList.C_List_Nil
  | C_IrDef_IrDef (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113, dtb__114, dtb__115, dtb__116) -> dtb__111
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Ir/Model.vuna"
let v_irDefTy = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__117, dtb__118, dtb__119, dtb__120) -> (B_dData_dMaybe.C_Maybe_Just (dtb__118))
  | C_IrDef_IrDef (dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> dtb__124
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Ir/Model.vuna"
let v_irDefBody = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__129, dtb__130, dtb__131, dtb__132) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_IrDef_IrDef (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> (B_dData_dMaybe.C_Maybe_Just (dtb__137))
  | _ -> failwith "DT: impossible branch"
))

# 346 "Vuna/Ir/Model.vuna"
let v_irDefExtern = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__141, dtb__142, dtb__143, dtb__144) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__142; B_dData_dPair.f_Pair_second = dtb__143 }))
  | C_IrDef_IrDef (dtb__145, dtb__146, dtb__147, dtb__148, dtb__149, dtb__150, dtb__151, dtb__152) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 351 "Vuna/Ir/Model.vuna"
let v_irDefRecValueOk = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__153, dtb__154, dtb__155, dtb__156) -> true
  | C_IrDef_IrDef (dtb__157, dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> dtb__162
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Ir/Model.vuna"
let v_irDefInitGuard = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__165, dtb__166, dtb__167, dtb__168) -> false
  | C_IrDef_IrDef (dtb__169, dtb__170, dtb__171, dtb__172, dtb__173, dtb__174, dtb__175, dtb__176) -> dtb__175
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Ir/Model.vuna"
let v_irDefSpan = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__177, dtb__178, dtb__179, dtb__180) -> dtb__180
  | C_IrDef_IrDef (dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188) -> dtb__188
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Ir/Model.vuna"
let rec v_irSharedCtorShapeOf = (fun (mc0 : string) (mc1 : (string, (string, bool B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (if ((B_dData_dPair.v_firstOf dtb__189) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__189))) else ((v_irSharedCtorShapeOf mc0) dtb__190))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Ir/Model.vuna"
let rec v_irSharedRecordFieldsOf = (fun (mc0 : string) (mc1 : (string, (int, string) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__191, dtb__192) -> (if ((B_dData_dPair.v_firstOf dtb__191) = mc0) then (B_dData_dPair.v_secondOf dtb__191) else ((v_irSharedRecordFieldsOf mc0) dtb__192))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vuna/Ir/Model.vuna"
let v_irInlineArity = (fun (mc0 : string) -> (if (mc0 = "+") then 2 else (if (mc0 = "-") then 2 else (if (mc0 = "*") then 2 else (if (mc0 = "/") then 2 else (if (mc0 = "&&") then 2 else (if (mc0 = "||") then 2 else (if (mc0 = "bitAnd") then 2 else (if (mc0 = "bitOr") then 2 else (if (mc0 = "bitXor") then 2 else (if (mc0 = "bitNot") then 1 else (if (mc0 = "bitShl") then 2 else (if (mc0 = "bitShr") then 2 else (if (mc0 = "++") then 2 else (if (mc0 = "strLength") then 1 else (if (mc0 = "strAt") then 2 else (if (mc0 = "strFromInt") then 1 else (if (mc0 = "bi_eq_int") then 2 else (if (mc0 = "bi_neq_int") then 2 else (if (mc0 = "effectId") then 1 else (if (mc0 = "bi_eq_str") then 2 else (if (mc0 = "bi_neq_str") then 2 else (if (mc0 = "bi_lt_int") then 2 else (if (mc0 = "bi_le_int") then 2 else (if (mc0 = "bi_gt_int") then 2 else (if (mc0 = "bi_ge_int") then 2 else (if (mc0 = "bi_lt_str") then 2 else (if (mc0 = "bi_le_str") then 2 else (if (mc0 = "bi_gt_str") then 2 else (if (mc0 = "bi_ge_str") then 2 else (if (mc0 = "bi_lt_bool") then 2 else (if (mc0 = "bi_le_bool") then 2 else (if (mc0 = "bi_gt_bool") then 2 else (if (mc0 = "bi_ge_bool") then 2 else (if (mc0 = "bi_add_float") then 2 else (if (mc0 = "bi_sub_float") then 2 else (if (mc0 = "bi_mul_float") then 2 else (if (mc0 = "bi_div_float") then 2 else (if (mc0 = "bi_eq_float") then 2 else (if (mc0 = "bi_neq_float") then 2 else (if (mc0 = "bi_lt_float") then 2 else (if (mc0 = "bi_le_float") then 2 else (if (mc0 = "bi_gt_float") then 2 else (if (mc0 = "bi_ge_float") then 2 else (if (mc0 = "@ir@m@runEff") then 2 else (if (mc0 = "natToInt") then 1 else (if (mc0 = "natFromInt") then 1 else (if (mc0 = "natAdd") then 2 else (if (mc0 = "natSub") then 2 else (if (mc0 = "natMul") then 2 else (if (mc0 = "natDiv") then 2 else 0)))))))))))))))))))))))))))))))))))))))))))))))))))

# 519 "Vuna/Ir/Model.vuna"
let v_irListFamilyOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__193; f_IrListFam_irListNil = dtb__194; f_IrListFam_irListCons = dtb__195 } -> dtb__193
  | _ -> failwith "DT: impossible branch"
))

# 523 "Vuna/Ir/Model.vuna"
let v_irListNilOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__196; f_IrListFam_irListNil = dtb__197; f_IrListFam_irListCons = dtb__198 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Ir/Model.vuna"
let v_irListConsOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__199; f_IrListFam_irListNil = dtb__200; f_IrListFam_irListCons = dtb__201 } -> dtb__201
  | _ -> failwith "DT: impossible branch"
))

# 531 "Vuna/Ir/Model.vuna"
let v_irAltCtorOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__202; f_IrAlt_irAltBinders = dtb__203; f_IrAlt_irAltBody = dtb__204 } -> dtb__202
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Ir/Model.vuna"
let v_irAltBindersOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__205; f_IrAlt_irAltBinders = dtb__206; f_IrAlt_irAltBody = dtb__207 } -> dtb__206
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Ir/Model.vuna"
let v_irAltBodyOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__208; f_IrAlt_irAltBinders = dtb__209; f_IrAlt_irAltBody = dtb__210 } -> dtb__210
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Ir/Model.vuna"
let[@tail_mod_cons] rec v_altBodies = (fun (mc0 : t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (B_dData_dList.C_List__x58__x58_ ((v_irAltBodyOf dtb__211), (v_altBodies dtb__212)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Ir/Model.vuna"
let v_maybeAltBodies = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> (B_dData_dList.C_List__x58__x58_ ((v_irAltBodyOf dtb__213), B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vuna/Ir/Model.vuna"
let v_irChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrFloatLit (dtb__214) -> B_dData_dList.C_List_Nil
  | C_Ir_IrBool (dtb__215) -> B_dData_dList.C_List_Nil
  | C_Ir_IrStr (dtb__216) -> B_dData_dList.C_List_Nil
  | C_Ir_IrInt (dtb__217) -> B_dData_dList.C_List_Nil
  | C_Ir_IrRt (dtb__218) -> B_dData_dList.C_List_Nil
  | C_Ir_IrGlobal (dtb__219) -> B_dData_dList.C_List_Nil
  | C_Ir_IrVar (dtb__220) -> B_dData_dList.C_List_Nil
  | C_Ir_IrTail (dtb__221) -> (B_dData_dList.C_List__x58__x58_ (dtb__221, B_dData_dList.C_List_Nil))
  | C_Ir_IrEffThunk (dtb__222, dtb__223, dtb__224, dtb__225, dtb__226) -> (B_dData_dList.C_List__x58__x58_ (dtb__226, B_dData_dList.C_List_Nil))
  | C_Ir_IrConcatMany (dtb__227) -> dtb__227
  | C_Ir_IrNatCase (dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (dtb__228, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append (v_maybeAltBodies dtb__230)) ((B_dData_dList.v_append (v_maybeAltBodies dtb__231)) (v_maybeAltBodies dtb__232))))
  | C_Ir_IrCase (dtb__233, dtb__234, dtb__235, dtb__236) -> (B_dData_dList.C_List__x58__x58_ (dtb__235, (v_altBodies dtb__236)))
  | C_Ir_IrIf (dtb__237, dtb__238, dtb__239) -> (B_dData_dList.C_List__x58__x58_ (dtb__237, (B_dData_dList.C_List__x58__x58_ (dtb__238, (B_dData_dList.C_List__x58__x58_ (dtb__239, B_dData_dList.C_List_Nil))))))
  | C_Ir_IrApp (dtb__240, dtb__241, dtb__242) -> (B_dData_dList.C_List__x58__x58_ (dtb__241, (B_dData_dList.C_List__x58__x58_ (dtb__242, B_dData_dList.C_List_Nil))))
  | C_Ir_IrLam (dtb__243, dtb__244, dtb__245) -> (B_dData_dList.C_List__x58__x58_ (dtb__245, B_dData_dList.C_List_Nil))
  | C_Ir_IrLet (dtb__246, dtb__247, dtb__248) -> (B_dData_dList.C_List__x58__x58_ (dtb__247, (B_dData_dList.C_List__x58__x58_ (dtb__248, B_dData_dList.C_List_Nil))))
  | C_Ir_IrCast (dtb__249, dtb__250, dtb__251) -> (B_dData_dList.C_List__x58__x58_ (dtb__251, B_dData_dList.C_List_Nil))
  | C_Ir_IrRtApp (dtb__252, dtb__253) -> dtb__253
  | C_Ir_IrRecUpd (dtb__254, dtb__255, dtb__256, dtb__257) -> (B_dData_dList.C_List__x58__x58_ (dtb__254, ((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb__256)))
  | C_Ir_IrProj (dtb__258, dtb__259, dtb__260, dtb__261) -> (B_dData_dList.C_List__x58__x58_ (dtb__258, B_dData_dList.C_List_Nil))
  | C_Ir_IrCtor (dtb__262, dtb__263, dtb__264, dtb__265) -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 579 "Vuna/Ir/Model.vuna"
let v_irEntryShowOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__266; f_IrEntry_irEntryMain = dtb__267; f_IrEntry_irEntryIsAction = dtb__268; f_IrEntry_irEntryRunMain = dtb__269; f_IrEntry_irEntryHandlers = dtb__270; f_IrEntry_irEntryRowTags = dtb__271 } -> dtb__266
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Ir/Model.vuna"
let v_irEntryMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__272; f_IrEntry_irEntryMain = dtb__273; f_IrEntry_irEntryIsAction = dtb__274; f_IrEntry_irEntryRunMain = dtb__275; f_IrEntry_irEntryHandlers = dtb__276; f_IrEntry_irEntryRowTags = dtb__277 } -> dtb__273
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Ir/Model.vuna"
let v_irEntryIsActionOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__278; f_IrEntry_irEntryMain = dtb__279; f_IrEntry_irEntryIsAction = dtb__280; f_IrEntry_irEntryRunMain = dtb__281; f_IrEntry_irEntryHandlers = dtb__282; f_IrEntry_irEntryRowTags = dtb__283 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 591 "Vuna/Ir/Model.vuna"
let v_irEntryRunMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__284; f_IrEntry_irEntryMain = dtb__285; f_IrEntry_irEntryIsAction = dtb__286; f_IrEntry_irEntryRunMain = dtb__287; f_IrEntry_irEntryHandlers = dtb__288; f_IrEntry_irEntryRowTags = dtb__289 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Ir/Model.vuna"
let v_irEntryHandlersOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__290; f_IrEntry_irEntryMain = dtb__291; f_IrEntry_irEntryIsAction = dtb__292; f_IrEntry_irEntryRunMain = dtb__293; f_IrEntry_irEntryHandlers = dtb__294; f_IrEntry_irEntryRowTags = dtb__295 } -> dtb__294
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Ir/Model.vuna"
let v_irEntryRowTagsOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__296; f_IrEntry_irEntryMain = dtb__297; f_IrEntry_irEntryIsAction = dtb__298; f_IrEntry_irEntryRunMain = dtb__299; f_IrEntry_irEntryHandlers = dtb__300; f_IrEntry_irEntryRowTags = dtb__301 } -> dtb__301
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Ir/Model.vuna"
let v_irProgSharedOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__302; f_IrProgram_irProgUnit = dtb__303 } -> dtb__302
  | _ -> failwith "DT: impossible branch"
))

# 607 "Vuna/Ir/Model.vuna"
let v_irProgUnitOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__304; f_IrProgram_irProgUnit = dtb__305 } -> dtb__305
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Ir/Model.vuna"
let rec v_irSize = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrTail (dtb__306) -> (v_irSize dtb__306)
  | _ -> (1 + (v_irSizeChildren mc0))
))
# 618 "Vuna/Ir/Model.vuna"
and v_irSizeChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrFloatLit (dtb__307) -> 0
  | C_Ir_IrBool (dtb__308) -> 0
  | C_Ir_IrStr (dtb__309) -> 0
  | C_Ir_IrInt (dtb__310) -> 0
  | C_Ir_IrRt (dtb__311) -> 0
  | C_Ir_IrGlobal (dtb__312) -> 0
  | C_Ir_IrVar (dtb__313) -> 0
  | C_Ir_IrEffThunk (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (v_irSize dtb__318)
  | C_Ir_IrConcatMany (dtb__319) -> (v_irSizeList dtb__319)
  | C_Ir_IrNatCase (dtb__320, dtb__321, dtb__322, dtb__323, dtb__324) -> ((((v_irSize dtb__320) + (v_irSizeAlt dtb__322)) + (v_irSizeAlt dtb__323)) + (v_irSizeAlt dtb__324))
  | C_Ir_IrCase (dtb__325, dtb__326, dtb__327, dtb__328) -> ((v_irSize dtb__327) + (v_irSizeAlts dtb__328))
  | C_Ir_IrIf (dtb__329, dtb__330, dtb__331) -> (((v_irSize dtb__329) + (v_irSize dtb__330)) + (v_irSize dtb__331))
  | C_Ir_IrTail (dtb__332) -> (v_irSize dtb__332)
  | C_Ir_IrApp (dtb__333, dtb__334, dtb__335) -> ((v_irSize dtb__334) + (v_irSize dtb__335))
  | C_Ir_IrLam (dtb__336, dtb__337, dtb__338) -> (v_irSize dtb__338)
  | C_Ir_IrLet (dtb__339, dtb__340, dtb__341) -> ((v_irSize dtb__340) + (v_irSize dtb__341))
  | C_Ir_IrCast (dtb__342, dtb__343, dtb__344) -> (v_irSize dtb__344)
  | C_Ir_IrRtApp (dtb__345, dtb__346) -> (v_irSizeList dtb__346)
  | C_Ir_IrRecUpd (dtb__347, dtb__348, dtb__349, dtb__350) -> ((v_irSize dtb__347) + (v_irSizeFields dtb__349))
  | C_Ir_IrProj (dtb__351, dtb__352, dtb__353, dtb__354) -> (v_irSize dtb__351)
  | C_Ir_IrCtor (dtb__355, dtb__356, dtb__357, dtb__358) -> (v_irSizeList dtb__358)
  | _ -> failwith "DT: impossible branch"
))
# 642 "Vuna/Ir/Model.vuna"
and v_irSizeList = (fun (mc0 : t_Ir B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> ((v_irSize dtb__359) + (v_irSizeList dtb__360))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 646 "Vuna/Ir/Model.vuna"
and v_irSizeFields = (fun (mc0 : (string, t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> (match dtb__361 with
  | { B_dData_dPair.f_Pair_first = dtb__363; B_dData_dPair.f_Pair_second = dtb__364 } -> ((v_irSize dtb__364) + (v_irSizeFields dtb__362))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 650 "Vuna/Ir/Model.vuna"
and v_irSizeAlts = (fun (mc0 : t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__365, dtb__366) -> ((v_irSize (v_irAltBodyOf dtb__365)) + (v_irSizeAlts dtb__366))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 654 "Vuna/Ir/Model.vuna"
and v_irSizeAlt = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (v_irSize (v_irAltBodyOf dtb__367))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Ir/Model.vuna"
let v_irBinderId = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__368; f_IrBinder_irBinderName = dtb__369; f_IrBinder_irBinderErased = dtb__370; f_IrBinder_irBinderTy = dtb__371 } -> dtb__368
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Ir/Model.vuna"
let v_irBinderName = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__372; f_IrBinder_irBinderName = dtb__373; f_IrBinder_irBinderErased = dtb__374; f_IrBinder_irBinderTy = dtb__375 } -> dtb__373
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Ir/Model.vuna"
let v_irBinderErased = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__376; f_IrBinder_irBinderName = dtb__377; f_IrBinder_irBinderErased = dtb__378; f_IrBinder_irBinderTy = dtb__379 } -> dtb__378
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Ir/Model.vuna"
let v_irBinderTy = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__380; f_IrBinder_irBinderName = dtb__381; f_IrBinder_irBinderErased = dtb__382; f_IrBinder_irBinderTy = dtb__383 } -> dtb__383
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Ir/Model.vuna"
let v_irAltCtor = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__384; f_IrAlt_irAltBinders = dtb__385; f_IrAlt_irAltBody = dtb__386 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Ir/Model.vuna"
let v_irAltBinders = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__387; f_IrAlt_irAltBinders = dtb__388; f_IrAlt_irAltBody = dtb__389 } -> dtb__388
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Ir/Model.vuna"
let v_irAltBody = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__390; f_IrAlt_irAltBinders = dtb__391; f_IrAlt_irAltBody = dtb__392 } -> dtb__392
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Ir/Model.vuna"
let v_irGroupIsRec = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__393; f_IrGroup_irGroupDefs = dtb__394 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Ir/Model.vuna"
let v_irGroupDefs = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__395; f_IrGroup_irGroupDefs = dtb__396 } -> dtb__396
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Ir/Model.vuna"
let v_irEntryShow = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__397; f_IrEntry_irEntryMain = dtb__398; f_IrEntry_irEntryIsAction = dtb__399; f_IrEntry_irEntryRunMain = dtb__400; f_IrEntry_irEntryHandlers = dtb__401; f_IrEntry_irEntryRowTags = dtb__402 } -> dtb__397
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Ir/Model.vuna"
let v_irEntryMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__403; f_IrEntry_irEntryMain = dtb__404; f_IrEntry_irEntryIsAction = dtb__405; f_IrEntry_irEntryRunMain = dtb__406; f_IrEntry_irEntryHandlers = dtb__407; f_IrEntry_irEntryRowTags = dtb__408 } -> dtb__404
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Ir/Model.vuna"
let v_irEntryIsAction = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__409; f_IrEntry_irEntryMain = dtb__410; f_IrEntry_irEntryIsAction = dtb__411; f_IrEntry_irEntryRunMain = dtb__412; f_IrEntry_irEntryHandlers = dtb__413; f_IrEntry_irEntryRowTags = dtb__414 } -> dtb__411
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Ir/Model.vuna"
let v_irEntryRunMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__415; f_IrEntry_irEntryMain = dtb__416; f_IrEntry_irEntryIsAction = dtb__417; f_IrEntry_irEntryRunMain = dtb__418; f_IrEntry_irEntryHandlers = dtb__419; f_IrEntry_irEntryRowTags = dtb__420 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Ir/Model.vuna"
let v_irEntryHandlers = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__421; f_IrEntry_irEntryMain = dtb__422; f_IrEntry_irEntryIsAction = dtb__423; f_IrEntry_irEntryRunMain = dtb__424; f_IrEntry_irEntryHandlers = dtb__425; f_IrEntry_irEntryRowTags = dtb__426 } -> dtb__425
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Ir/Model.vuna"
let v_irEntryRowTags = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__427; f_IrEntry_irEntryMain = dtb__428; f_IrEntry_irEntryIsAction = dtb__429; f_IrEntry_irEntryRunMain = dtb__430; f_IrEntry_irEntryHandlers = dtb__431; f_IrEntry_irEntryRowTags = dtb__432 } -> dtb__432
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Ir/Model.vuna"
let v_irListFamily = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__433; f_IrListFam_irListNil = dtb__434; f_IrListFam_irListCons = dtb__435 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Ir/Model.vuna"
let v_irListNil = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__436; f_IrListFam_irListNil = dtb__437; f_IrListFam_irListCons = dtb__438 } -> dtb__437
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Ir/Model.vuna"
let v_irListCons = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__439; f_IrListFam_irListNil = dtb__440; f_IrListFam_irListCons = dtb__441 } -> dtb__441
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Ir/Model.vuna"
let v_irSharedRecordFields = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__442; f_IrShared_irSharedListFam = dtb__443; f_IrShared_irSharedUsesFloat = dtb__444; f_IrShared_irSharedUsesTrace = dtb__445; f_IrShared_irSharedUsesObs = dtb__446; f_IrShared_irSharedDefLocs = dtb__447; f_IrShared_irSharedCtorShapes = dtb__448; f_IrShared_irSharedUsesHost = dtb__449; f_IrShared_irSharedUsesSched = dtb__450; f_IrShared_irSharedUsesEff = dtb__451 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 407 "Vuna/Ir/Model.vuna"
let v_irSharedListFam = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__452; f_IrShared_irSharedListFam = dtb__453; f_IrShared_irSharedUsesFloat = dtb__454; f_IrShared_irSharedUsesTrace = dtb__455; f_IrShared_irSharedUsesObs = dtb__456; f_IrShared_irSharedDefLocs = dtb__457; f_IrShared_irSharedCtorShapes = dtb__458; f_IrShared_irSharedUsesHost = dtb__459; f_IrShared_irSharedUsesSched = dtb__460; f_IrShared_irSharedUsesEff = dtb__461 } -> dtb__453
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Ir/Model.vuna"
let v_irSharedUsesFloat = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__462; f_IrShared_irSharedListFam = dtb__463; f_IrShared_irSharedUsesFloat = dtb__464; f_IrShared_irSharedUsesTrace = dtb__465; f_IrShared_irSharedUsesObs = dtb__466; f_IrShared_irSharedDefLocs = dtb__467; f_IrShared_irSharedCtorShapes = dtb__468; f_IrShared_irSharedUsesHost = dtb__469; f_IrShared_irSharedUsesSched = dtb__470; f_IrShared_irSharedUsesEff = dtb__471 } -> dtb__464
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Ir/Model.vuna"
let v_irSharedUsesTrace = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__472; f_IrShared_irSharedListFam = dtb__473; f_IrShared_irSharedUsesFloat = dtb__474; f_IrShared_irSharedUsesTrace = dtb__475; f_IrShared_irSharedUsesObs = dtb__476; f_IrShared_irSharedDefLocs = dtb__477; f_IrShared_irSharedCtorShapes = dtb__478; f_IrShared_irSharedUsesHost = dtb__479; f_IrShared_irSharedUsesSched = dtb__480; f_IrShared_irSharedUsesEff = dtb__481 } -> dtb__475
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Ir/Model.vuna"
let v_irSharedUsesObs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__482; f_IrShared_irSharedListFam = dtb__483; f_IrShared_irSharedUsesFloat = dtb__484; f_IrShared_irSharedUsesTrace = dtb__485; f_IrShared_irSharedUsesObs = dtb__486; f_IrShared_irSharedDefLocs = dtb__487; f_IrShared_irSharedCtorShapes = dtb__488; f_IrShared_irSharedUsesHost = dtb__489; f_IrShared_irSharedUsesSched = dtb__490; f_IrShared_irSharedUsesEff = dtb__491 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Ir/Model.vuna"
let v_irSharedDefLocs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__492; f_IrShared_irSharedListFam = dtb__493; f_IrShared_irSharedUsesFloat = dtb__494; f_IrShared_irSharedUsesTrace = dtb__495; f_IrShared_irSharedUsesObs = dtb__496; f_IrShared_irSharedDefLocs = dtb__497; f_IrShared_irSharedCtorShapes = dtb__498; f_IrShared_irSharedUsesHost = dtb__499; f_IrShared_irSharedUsesSched = dtb__500; f_IrShared_irSharedUsesEff = dtb__501 } -> dtb__497
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Ir/Model.vuna"
let v_irSharedCtorShapes = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__502; f_IrShared_irSharedListFam = dtb__503; f_IrShared_irSharedUsesFloat = dtb__504; f_IrShared_irSharedUsesTrace = dtb__505; f_IrShared_irSharedUsesObs = dtb__506; f_IrShared_irSharedDefLocs = dtb__507; f_IrShared_irSharedCtorShapes = dtb__508; f_IrShared_irSharedUsesHost = dtb__509; f_IrShared_irSharedUsesSched = dtb__510; f_IrShared_irSharedUsesEff = dtb__511 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Ir/Model.vuna"
let v_irSharedUsesHost = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__512; f_IrShared_irSharedListFam = dtb__513; f_IrShared_irSharedUsesFloat = dtb__514; f_IrShared_irSharedUsesTrace = dtb__515; f_IrShared_irSharedUsesObs = dtb__516; f_IrShared_irSharedDefLocs = dtb__517; f_IrShared_irSharedCtorShapes = dtb__518; f_IrShared_irSharedUsesHost = dtb__519; f_IrShared_irSharedUsesSched = dtb__520; f_IrShared_irSharedUsesEff = dtb__521 } -> dtb__519
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Ir/Model.vuna"
let v_irSharedUsesSched = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__522; f_IrShared_irSharedListFam = dtb__523; f_IrShared_irSharedUsesFloat = dtb__524; f_IrShared_irSharedUsesTrace = dtb__525; f_IrShared_irSharedUsesObs = dtb__526; f_IrShared_irSharedDefLocs = dtb__527; f_IrShared_irSharedCtorShapes = dtb__528; f_IrShared_irSharedUsesHost = dtb__529; f_IrShared_irSharedUsesSched = dtb__530; f_IrShared_irSharedUsesEff = dtb__531 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Ir/Model.vuna"
let v_irSharedUsesEff = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__532; f_IrShared_irSharedListFam = dtb__533; f_IrShared_irSharedUsesFloat = dtb__534; f_IrShared_irSharedUsesTrace = dtb__535; f_IrShared_irSharedUsesObs = dtb__536; f_IrShared_irSharedDefLocs = dtb__537; f_IrShared_irSharedCtorShapes = dtb__538; f_IrShared_irSharedUsesHost = dtb__539; f_IrShared_irSharedUsesSched = dtb__540; f_IrShared_irSharedUsesEff = dtb__541 } -> dtb__541
  | _ -> failwith "DT: impossible branch"
))

# 445 "Vuna/Ir/Model.vuna"
let v_irUnitTyDecls = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__542; f_IrUnit_irUnitGroups = dtb__543; f_IrUnit_irUnitHasListFamily = dtb__544; f_IrUnit_irUnitTypeRefs = dtb__545; f_IrUnit_irUnitEntry = dtb__546 } -> dtb__542
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Ir/Model.vuna"
let v_irUnitGroups = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__547; f_IrUnit_irUnitGroups = dtb__548; f_IrUnit_irUnitHasListFamily = dtb__549; f_IrUnit_irUnitTypeRefs = dtb__550; f_IrUnit_irUnitEntry = dtb__551 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 449 "Vuna/Ir/Model.vuna"
let v_irUnitHasListFamily = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__552; f_IrUnit_irUnitGroups = dtb__553; f_IrUnit_irUnitHasListFamily = dtb__554; f_IrUnit_irUnitTypeRefs = dtb__555; f_IrUnit_irUnitEntry = dtb__556 } -> dtb__554
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Ir/Model.vuna"
let v_irUnitTypeRefs = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__557; f_IrUnit_irUnitGroups = dtb__558; f_IrUnit_irUnitHasListFamily = dtb__559; f_IrUnit_irUnitTypeRefs = dtb__560; f_IrUnit_irUnitEntry = dtb__561 } -> dtb__560
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Ir/Model.vuna"
let v_irUnitEntry = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__562; f_IrUnit_irUnitGroups = dtb__563; f_IrUnit_irUnitHasListFamily = dtb__564; f_IrUnit_irUnitTypeRefs = dtb__565; f_IrUnit_irUnitEntry = dtb__566 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Ir/Model.vuna"
let v_irProgShared = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__567; f_IrProgram_irProgUnit = dtb__568 } -> dtb__567
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Ir/Model.vuna"
let v_irProgUnit = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__569; f_IrProgram_irProgUnit = dtb__570 } -> dtb__570
  | _ -> failwith "DT: impossible branch"
))
