open Vuna_runtime
type t_IrTy = C_IrTy_IrTyVar of (int) | C_IrTy_IrTyInt | C_IrTy_IrTyStr | C_IrTy_IrTyBool | C_IrTy_IrTyFloat | C_IrTy_IrTyOpaque | C_IrTy_IrTyArray of (t_IrTy) | C_IrTy_IrTyRef of (t_IrTy) | C_IrTy_IrTyData of (string) * (t_IrTy B_dData_dList.t_List) | C_IrTy_IrTyFun of (t_IrTy) * (t_IrTy)
and t_IrBName = C_IrBName_IrBUser of (string) | C_IrBName_IrBArm of (int) | C_IrBName_IrBNat of (int) | C_IrBName_IrBWild
and t_IrBinder = { f_IrBinder_irBinderId : int; f_IrBinder_irBinderName : t_IrBName; f_IrBinder_irBinderErased : bool; f_IrBinder_irBinderTy : t_IrTy B_dData_dMaybe.t_Maybe }
and t_IrAlt = { f_IrAlt_irAltCtor : (string, string) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe; f_IrAlt_irAltBinders : t_IrBinder B_dData_dList.t_List; f_IrAlt_irAltBody : t_Ir }
and t_Ir = C_Ir_IrVar of (t_IrBinder) | C_Ir_IrGlobal of (string) | C_Ir_IrCtor of (string) * (string) * (t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) * (t_Ir B_dData_dList.t_List) | C_Ir_IrProj of (t_Ir) * (string) * (string) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRecUpd of (t_Ir) * (string) * ((string, t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) | C_Ir_IrRt of (Vuna_dIr_dSym.t_IrRtSym) | C_Ir_IrRtApp of (Vuna_dIr_dSym.t_IrRtSym) * (t_Ir B_dData_dList.t_List) | C_Ir_IrCast of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrInt of (int) | C_Ir_IrStr of (string) | C_Ir_IrBool of (bool) | C_Ir_IrFloatLit of (string) | C_Ir_IrLet of (t_IrBinder B_dData_dList.t_List) * (t_Ir) * (t_Ir) | C_Ir_IrLam of (t_IrBinder B_dData_dList.t_List) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) | C_Ir_IrApp of ((t_IrTy, t_IrTy) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_Ir) | C_Ir_IrTail of (t_Ir) | C_Ir_IrIf of (t_Ir) * (t_Ir) * (t_Ir) | C_Ir_IrCase of (t_IrTy B_dData_dMaybe.t_Maybe) * (t_IrTy B_dData_dMaybe.t_Maybe) * (t_Ir) * (t_IrAlt B_dData_dList.t_List) | C_Ir_IrNatCase of (t_Ir) * (int) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) * (t_IrAlt B_dData_dMaybe.t_Maybe) | C_Ir_IrConcatMany of (t_Ir B_dData_dList.t_List) | C_Ir_IrEffThunk of (string) * (string) * (t_IrTy) * (int) * (t_Ir) | C_Ir_IrEffBind of (string) * (string) * (t_IrTy)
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

# 277 "Vuna/Ir/Model.vuna"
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

# 240 "Vuna/Ir/Model.vuna"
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
  | C_Ir_IrEffBind (dtb__81, dtb__82, dtb__83) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 237 "Vuna/Ir/Model.vuna"
let v_irResultTyOf = (fun (ir : t_Ir) -> ((v_irResultTyFuel 256) ir))

# 296 "Vuna/Ir/Model.vuna"
let v_irEffTypeName = "Base.Effect.Core.Eff"

# 299 "Vuna/Ir/Model.vuna"
let v_irEffMkCtor = "Base.Effect.Core.Eff.MkEff"

# 329 "Vuna/Ir/Model.vuna"
let v_irDefName = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__84, dtb__85, dtb__86, dtb__87) -> dtb__84
  | C_IrDef_IrDef (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> dtb__88
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Ir/Model.vuna"
let v_irDefArity = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__96, dtb__97, dtb__98, dtb__99) -> 0
  | C_IrDef_IrDef (dtb__100, dtb__101, dtb__102, dtb__103, dtb__104, dtb__105, dtb__106, dtb__107) -> dtb__101
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vuna/Ir/Model.vuna"
let v_irDefDeps = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__108, dtb__109, dtb__110, dtb__111) -> B_dData_dList.C_List_Nil
  | C_IrDef_IrDef (dtb__112, dtb__113, dtb__114, dtb__115, dtb__116, dtb__117, dtb__118, dtb__119) -> dtb__114
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vuna/Ir/Model.vuna"
let v_irDefTy = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__120, dtb__121, dtb__122, dtb__123) -> (B_dData_dMaybe.C_Maybe_Just (dtb__121))
  | C_IrDef_IrDef (dtb__124, dtb__125, dtb__126, dtb__127, dtb__128, dtb__129, dtb__130, dtb__131) -> dtb__127
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Ir/Model.vuna"
let v_irDefBody = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__132, dtb__133, dtb__134, dtb__135) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_IrDef_IrDef (dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143) -> (B_dData_dMaybe.C_Maybe_Just (dtb__140))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Ir/Model.vuna"
let v_irDefExtern = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__144, dtb__145, dtb__146, dtb__147) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__145; B_dData_dPair.f_Pair_second = dtb__146 }))
  | C_IrDef_IrDef (dtb__148, dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vuna/Ir/Model.vuna"
let v_irDefRecValueOk = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__156, dtb__157, dtb__158, dtb__159) -> true
  | C_IrDef_IrDef (dtb__160, dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> dtb__165
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Ir/Model.vuna"
let v_irDefInitGuard = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__168, dtb__169, dtb__170, dtb__171) -> false
  | C_IrDef_IrDef (dtb__172, dtb__173, dtb__174, dtb__175, dtb__176, dtb__177, dtb__178, dtb__179) -> dtb__178
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Ir/Model.vuna"
let v_irDefSpan = (fun (mc0 : t_IrDef) -> (match mc0 with
  | C_IrDef_IrExternDef (dtb__180, dtb__181, dtb__182, dtb__183) -> dtb__183
  | C_IrDef_IrDef (dtb__184, dtb__185, dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> dtb__191
  | _ -> failwith "DT: impossible branch"
))

# 436 "Vuna/Ir/Model.vuna"
let rec v_irSharedCtorShapeOf = (fun (mc0 : string) (mc1 : (string, (string, bool B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> (if ((B_dData_dPair.v_firstOf dtb__192) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__192))) else ((v_irSharedCtorShapeOf mc0) dtb__193))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Ir/Model.vuna"
let rec v_irSharedRecordFieldsOf = (fun (mc0 : string) (mc1 : (string, (int, string) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (if ((B_dData_dPair.v_firstOf dtb__194) = mc0) then (B_dData_dPair.v_secondOf dtb__194) else ((v_irSharedRecordFieldsOf mc0) dtb__195))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Ir/Model.vuna"
let v_irInlineArity = (fun (mc0 : string) -> (if (mc0 = "+") then 2 else (if (mc0 = "-") then 2 else (if (mc0 = "*") then 2 else (if (mc0 = "/") then 2 else (if (mc0 = "&&") then 2 else (if (mc0 = "||") then 2 else (if (mc0 = "bitAnd") then 2 else (if (mc0 = "bitOr") then 2 else (if (mc0 = "bitXor") then 2 else (if (mc0 = "bitNot") then 1 else (if (mc0 = "bitShl") then 2 else (if (mc0 = "bitShr") then 2 else (if (mc0 = "++") then 2 else (if (mc0 = "strLength") then 1 else (if (mc0 = "strAt") then 2 else (if (mc0 = "strFromInt") then 1 else (if (mc0 = "bi_eq_int") then 2 else (if (mc0 = "bi_neq_int") then 2 else (if (mc0 = "effectId") then 1 else (if (mc0 = "bi_eq_str") then 2 else (if (mc0 = "bi_neq_str") then 2 else (if (mc0 = "bi_lt_int") then 2 else (if (mc0 = "bi_le_int") then 2 else (if (mc0 = "bi_gt_int") then 2 else (if (mc0 = "bi_ge_int") then 2 else (if (mc0 = "bi_lt_str") then 2 else (if (mc0 = "bi_le_str") then 2 else (if (mc0 = "bi_gt_str") then 2 else (if (mc0 = "bi_ge_str") then 2 else (if (mc0 = "bi_lt_bool") then 2 else (if (mc0 = "bi_le_bool") then 2 else (if (mc0 = "bi_gt_bool") then 2 else (if (mc0 = "bi_ge_bool") then 2 else (if (mc0 = "bi_add_float") then 2 else (if (mc0 = "bi_sub_float") then 2 else (if (mc0 = "bi_mul_float") then 2 else (if (mc0 = "bi_div_float") then 2 else (if (mc0 = "bi_eq_float") then 2 else (if (mc0 = "bi_neq_float") then 2 else (if (mc0 = "bi_lt_float") then 2 else (if (mc0 = "bi_le_float") then 2 else (if (mc0 = "bi_gt_float") then 2 else (if (mc0 = "bi_ge_float") then 2 else (if (mc0 = "@ir@m@runEff") then 2 else (if (mc0 = "natToInt") then 1 else (if (mc0 = "natFromInt") then 1 else (if (mc0 = "natAdd") then 2 else (if (mc0 = "natSub") then 2 else (if (mc0 = "natMul") then 2 else (if (mc0 = "natDiv") then 2 else 0)))))))))))))))))))))))))))))))))))))))))))))))))))

# 522 "Vuna/Ir/Model.vuna"
let v_irListFamilyOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__196; f_IrListFam_irListNil = dtb__197; f_IrListFam_irListCons = dtb__198 } -> dtb__196
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Ir/Model.vuna"
let v_irListNilOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__199; f_IrListFam_irListNil = dtb__200; f_IrListFam_irListCons = dtb__201 } -> dtb__200
  | _ -> failwith "DT: impossible branch"
))

# 530 "Vuna/Ir/Model.vuna"
let v_irListConsOf = (fun (mc0 : t_IrListFam) -> (match mc0 with
  | { f_IrListFam_irListFamily = dtb__202; f_IrListFam_irListNil = dtb__203; f_IrListFam_irListCons = dtb__204 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vuna/Ir/Model.vuna"
let v_irAltCtorOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__205; f_IrAlt_irAltBinders = dtb__206; f_IrAlt_irAltBody = dtb__207 } -> dtb__205
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Ir/Model.vuna"
let v_irAltBindersOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__208; f_IrAlt_irAltBinders = dtb__209; f_IrAlt_irAltBody = dtb__210 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 542 "Vuna/Ir/Model.vuna"
let v_irAltBodyOf = (fun (mc0 : t_IrAlt) -> (match mc0 with
  | { f_IrAlt_irAltCtor = dtb__211; f_IrAlt_irAltBinders = dtb__212; f_IrAlt_irAltBody = dtb__213 } -> dtb__213
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Ir/Model.vuna"
let[@tail_mod_cons] rec v_altBodies = (fun (mc0 : t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (B_dData_dList.C_List__x58__x58_ ((v_irAltBodyOf dtb__214), (v_altBodies dtb__215)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vuna/Ir/Model.vuna"
let v_maybeAltBodies = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (B_dData_dList.C_List__x58__x58_ ((v_irAltBodyOf dtb__216), B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Ir/Model.vuna"
let v_irChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrEffBind (dtb__217, dtb__218, dtb__219) -> B_dData_dList.C_List_Nil
  | C_Ir_IrFloatLit (dtb__220) -> B_dData_dList.C_List_Nil
  | C_Ir_IrBool (dtb__221) -> B_dData_dList.C_List_Nil
  | C_Ir_IrStr (dtb__222) -> B_dData_dList.C_List_Nil
  | C_Ir_IrInt (dtb__223) -> B_dData_dList.C_List_Nil
  | C_Ir_IrRt (dtb__224) -> B_dData_dList.C_List_Nil
  | C_Ir_IrGlobal (dtb__225) -> B_dData_dList.C_List_Nil
  | C_Ir_IrVar (dtb__226) -> B_dData_dList.C_List_Nil
  | C_Ir_IrTail (dtb__227) -> (B_dData_dList.C_List__x58__x58_ (dtb__227, B_dData_dList.C_List_Nil))
  | C_Ir_IrEffThunk (dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> (B_dData_dList.C_List__x58__x58_ (dtb__232, B_dData_dList.C_List_Nil))
  | C_Ir_IrConcatMany (dtb__233) -> dtb__233
  | C_Ir_IrNatCase (dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (dtb__234, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append (v_maybeAltBodies dtb__236)) ((B_dData_dList.v_append (v_maybeAltBodies dtb__237)) (v_maybeAltBodies dtb__238))))
  | C_Ir_IrCase (dtb__239, dtb__240, dtb__241, dtb__242) -> (B_dData_dList.C_List__x58__x58_ (dtb__241, (v_altBodies dtb__242)))
  | C_Ir_IrIf (dtb__243, dtb__244, dtb__245) -> (B_dData_dList.C_List__x58__x58_ (dtb__243, (B_dData_dList.C_List__x58__x58_ (dtb__244, (B_dData_dList.C_List__x58__x58_ (dtb__245, B_dData_dList.C_List_Nil))))))
  | C_Ir_IrApp (dtb__246, dtb__247, dtb__248) -> (B_dData_dList.C_List__x58__x58_ (dtb__247, (B_dData_dList.C_List__x58__x58_ (dtb__248, B_dData_dList.C_List_Nil))))
  | C_Ir_IrLam (dtb__249, dtb__250, dtb__251) -> (B_dData_dList.C_List__x58__x58_ (dtb__251, B_dData_dList.C_List_Nil))
  | C_Ir_IrLet (dtb__252, dtb__253, dtb__254) -> (B_dData_dList.C_List__x58__x58_ (dtb__253, (B_dData_dList.C_List__x58__x58_ (dtb__254, B_dData_dList.C_List_Nil))))
  | C_Ir_IrCast (dtb__255, dtb__256, dtb__257) -> (B_dData_dList.C_List__x58__x58_ (dtb__257, B_dData_dList.C_List_Nil))
  | C_Ir_IrRtApp (dtb__258, dtb__259) -> dtb__259
  | C_Ir_IrRecUpd (dtb__260, dtb__261, dtb__262, dtb__263) -> (B_dData_dList.C_List__x58__x58_ (dtb__260, ((B_dData_dList.v_map B_dData_dPair.v_secondOf) dtb__262)))
  | C_Ir_IrProj (dtb__264, dtb__265, dtb__266, dtb__267) -> (B_dData_dList.C_List__x58__x58_ (dtb__264, B_dData_dList.C_List_Nil))
  | C_Ir_IrCtor (dtb__268, dtb__269, dtb__270, dtb__271) -> dtb__271
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Ir/Model.vuna"
let v_irEntryShowOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__272; f_IrEntry_irEntryMain = dtb__273; f_IrEntry_irEntryIsAction = dtb__274; f_IrEntry_irEntryRunMain = dtb__275; f_IrEntry_irEntryHandlers = dtb__276; f_IrEntry_irEntryRowTags = dtb__277 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Ir/Model.vuna"
let v_irEntryMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__278; f_IrEntry_irEntryMain = dtb__279; f_IrEntry_irEntryIsAction = dtb__280; f_IrEntry_irEntryRunMain = dtb__281; f_IrEntry_irEntryHandlers = dtb__282; f_IrEntry_irEntryRowTags = dtb__283 } -> dtb__279
  | _ -> failwith "DT: impossible branch"
))

# 591 "Vuna/Ir/Model.vuna"
let v_irEntryIsActionOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__284; f_IrEntry_irEntryMain = dtb__285; f_IrEntry_irEntryIsAction = dtb__286; f_IrEntry_irEntryRunMain = dtb__287; f_IrEntry_irEntryHandlers = dtb__288; f_IrEntry_irEntryRowTags = dtb__289 } -> dtb__286
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Ir/Model.vuna"
let v_irEntryRunMainOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__290; f_IrEntry_irEntryMain = dtb__291; f_IrEntry_irEntryIsAction = dtb__292; f_IrEntry_irEntryRunMain = dtb__293; f_IrEntry_irEntryHandlers = dtb__294; f_IrEntry_irEntryRowTags = dtb__295 } -> dtb__293
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Ir/Model.vuna"
let v_irEntryHandlersOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__296; f_IrEntry_irEntryMain = dtb__297; f_IrEntry_irEntryIsAction = dtb__298; f_IrEntry_irEntryRunMain = dtb__299; f_IrEntry_irEntryHandlers = dtb__300; f_IrEntry_irEntryRowTags = dtb__301 } -> dtb__300
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Ir/Model.vuna"
let v_irEntryRowTagsOf = (fun (mc0 : t_IrEntry) -> (match mc0 with
  | { f_IrEntry_irEntryShow = dtb__302; f_IrEntry_irEntryMain = dtb__303; f_IrEntry_irEntryIsAction = dtb__304; f_IrEntry_irEntryRunMain = dtb__305; f_IrEntry_irEntryHandlers = dtb__306; f_IrEntry_irEntryRowTags = dtb__307 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
))

# 607 "Vuna/Ir/Model.vuna"
let v_irProgSharedOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__308; f_IrProgram_irProgUnit = dtb__309 } -> dtb__308
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Ir/Model.vuna"
let v_irProgUnitOf = (fun (mc0 : t_IrProgram) -> (match mc0 with
  | { f_IrProgram_irProgShared = dtb__310; f_IrProgram_irProgUnit = dtb__311 } -> dtb__311
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Ir/Model.vuna"
let rec v_irSize = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrTail (dtb__312) -> (v_irSize dtb__312)
  | _ -> (1 + (v_irSizeChildren mc0))
))
# 622 "Vuna/Ir/Model.vuna"
and v_irSizeChildren = (fun (mc0 : t_Ir) -> (match mc0 with
  | C_Ir_IrEffBind (dtb__313, dtb__314, dtb__315) -> 0
  | C_Ir_IrFloatLit (dtb__316) -> 0
  | C_Ir_IrBool (dtb__317) -> 0
  | C_Ir_IrStr (dtb__318) -> 0
  | C_Ir_IrInt (dtb__319) -> 0
  | C_Ir_IrRt (dtb__320) -> 0
  | C_Ir_IrGlobal (dtb__321) -> 0
  | C_Ir_IrVar (dtb__322) -> 0
  | C_Ir_IrEffThunk (dtb__323, dtb__324, dtb__325, dtb__326, dtb__327) -> (v_irSize dtb__327)
  | C_Ir_IrConcatMany (dtb__328) -> (v_irSizeList dtb__328)
  | C_Ir_IrNatCase (dtb__329, dtb__330, dtb__331, dtb__332, dtb__333) -> ((((v_irSize dtb__329) + (v_irSizeAlt dtb__331)) + (v_irSizeAlt dtb__332)) + (v_irSizeAlt dtb__333))
  | C_Ir_IrCase (dtb__334, dtb__335, dtb__336, dtb__337) -> ((v_irSize dtb__336) + (v_irSizeAlts dtb__337))
  | C_Ir_IrIf (dtb__338, dtb__339, dtb__340) -> (((v_irSize dtb__338) + (v_irSize dtb__339)) + (v_irSize dtb__340))
  | C_Ir_IrTail (dtb__341) -> (v_irSize dtb__341)
  | C_Ir_IrApp (dtb__342, dtb__343, dtb__344) -> ((v_irSize dtb__343) + (v_irSize dtb__344))
  | C_Ir_IrLam (dtb__345, dtb__346, dtb__347) -> (v_irSize dtb__347)
  | C_Ir_IrLet (dtb__348, dtb__349, dtb__350) -> ((v_irSize dtb__349) + (v_irSize dtb__350))
  | C_Ir_IrCast (dtb__351, dtb__352, dtb__353) -> (v_irSize dtb__353)
  | C_Ir_IrRtApp (dtb__354, dtb__355) -> (v_irSizeList dtb__355)
  | C_Ir_IrRecUpd (dtb__356, dtb__357, dtb__358, dtb__359) -> ((v_irSize dtb__356) + (v_irSizeFields dtb__358))
  | C_Ir_IrProj (dtb__360, dtb__361, dtb__362, dtb__363) -> (v_irSize dtb__360)
  | C_Ir_IrCtor (dtb__364, dtb__365, dtb__366, dtb__367) -> (v_irSizeList dtb__367)
  | _ -> failwith "DT: impossible branch"
))
# 647 "Vuna/Ir/Model.vuna"
and v_irSizeList = (fun (mc0 : t_Ir B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> ((v_irSize dtb__368) + (v_irSizeList dtb__369))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 651 "Vuna/Ir/Model.vuna"
and v_irSizeFields = (fun (mc0 : (string, t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__370, dtb__371) -> (match dtb__370 with
  | { B_dData_dPair.f_Pair_first = dtb__372; B_dData_dPair.f_Pair_second = dtb__373 } -> ((v_irSize dtb__373) + (v_irSizeFields dtb__371))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 655 "Vuna/Ir/Model.vuna"
and v_irSizeAlts = (fun (mc0 : t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> ((v_irSize (v_irAltBodyOf dtb__374)) + (v_irSizeAlts dtb__375))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 659 "Vuna/Ir/Model.vuna"
and v_irSizeAlt = (fun (mc0 : t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> (v_irSize (v_irAltBodyOf dtb__376))
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Ir/Model.vuna"
let v_irBinderId = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__377; f_IrBinder_irBinderName = dtb__378; f_IrBinder_irBinderErased = dtb__379; f_IrBinder_irBinderTy = dtb__380 } -> dtb__377
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Ir/Model.vuna"
let v_irBinderName = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__381; f_IrBinder_irBinderName = dtb__382; f_IrBinder_irBinderErased = dtb__383; f_IrBinder_irBinderTy = dtb__384 } -> dtb__382
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Ir/Model.vuna"
let v_irBinderErased = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__385; f_IrBinder_irBinderName = dtb__386; f_IrBinder_irBinderErased = dtb__387; f_IrBinder_irBinderTy = dtb__388 } -> dtb__387
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Ir/Model.vuna"
let v_irBinderTy = (fun (p : t_IrBinder) -> (match p with
  | { f_IrBinder_irBinderId = dtb__389; f_IrBinder_irBinderName = dtb__390; f_IrBinder_irBinderErased = dtb__391; f_IrBinder_irBinderTy = dtb__392 } -> dtb__392
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Ir/Model.vuna"
let v_irAltCtor = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__393; f_IrAlt_irAltBinders = dtb__394; f_IrAlt_irAltBody = dtb__395 } -> dtb__393
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Ir/Model.vuna"
let v_irAltBinders = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__396; f_IrAlt_irAltBinders = dtb__397; f_IrAlt_irAltBody = dtb__398 } -> dtb__397
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Ir/Model.vuna"
let v_irAltBody = (fun (p : t_IrAlt) -> (match p with
  | { f_IrAlt_irAltCtor = dtb__399; f_IrAlt_irAltBinders = dtb__400; f_IrAlt_irAltBody = dtb__401 } -> dtb__401
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Ir/Model.vuna"
let v_irGroupIsRec = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__402; f_IrGroup_irGroupDefs = dtb__403 } -> dtb__402
  | _ -> failwith "DT: impossible branch"
))

# 369 "Vuna/Ir/Model.vuna"
let v_irGroupDefs = (fun (p : t_IrGroup) -> (match p with
  | { f_IrGroup_irGroupIsRec = dtb__404; f_IrGroup_irGroupDefs = dtb__405 } -> dtb__405
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Ir/Model.vuna"
let v_irEntryShow = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__406; f_IrEntry_irEntryMain = dtb__407; f_IrEntry_irEntryIsAction = dtb__408; f_IrEntry_irEntryRunMain = dtb__409; f_IrEntry_irEntryHandlers = dtb__410; f_IrEntry_irEntryRowTags = dtb__411 } -> dtb__406
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vuna/Ir/Model.vuna"
let v_irEntryMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__412; f_IrEntry_irEntryMain = dtb__413; f_IrEntry_irEntryIsAction = dtb__414; f_IrEntry_irEntryRunMain = dtb__415; f_IrEntry_irEntryHandlers = dtb__416; f_IrEntry_irEntryRowTags = dtb__417 } -> dtb__413
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Ir/Model.vuna"
let v_irEntryIsAction = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__418; f_IrEntry_irEntryMain = dtb__419; f_IrEntry_irEntryIsAction = dtb__420; f_IrEntry_irEntryRunMain = dtb__421; f_IrEntry_irEntryHandlers = dtb__422; f_IrEntry_irEntryRowTags = dtb__423 } -> dtb__420
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vuna/Ir/Model.vuna"
let v_irEntryRunMain = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__424; f_IrEntry_irEntryMain = dtb__425; f_IrEntry_irEntryIsAction = dtb__426; f_IrEntry_irEntryRunMain = dtb__427; f_IrEntry_irEntryHandlers = dtb__428; f_IrEntry_irEntryRowTags = dtb__429 } -> dtb__427
  | _ -> failwith "DT: impossible branch"
))

# 387 "Vuna/Ir/Model.vuna"
let v_irEntryHandlers = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__430; f_IrEntry_irEntryMain = dtb__431; f_IrEntry_irEntryIsAction = dtb__432; f_IrEntry_irEntryRunMain = dtb__433; f_IrEntry_irEntryHandlers = dtb__434; f_IrEntry_irEntryRowTags = dtb__435 } -> dtb__434
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Ir/Model.vuna"
let v_irEntryRowTags = (fun (p : t_IrEntry) -> (match p with
  | { f_IrEntry_irEntryShow = dtb__436; f_IrEntry_irEntryMain = dtb__437; f_IrEntry_irEntryIsAction = dtb__438; f_IrEntry_irEntryRunMain = dtb__439; f_IrEntry_irEntryHandlers = dtb__440; f_IrEntry_irEntryRowTags = dtb__441 } -> dtb__441
  | _ -> failwith "DT: impossible branch"
))

# 396 "Vuna/Ir/Model.vuna"
let v_irListFamily = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__442; f_IrListFam_irListNil = dtb__443; f_IrListFam_irListCons = dtb__444 } -> dtb__442
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Ir/Model.vuna"
let v_irListNil = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__445; f_IrListFam_irListNil = dtb__446; f_IrListFam_irListCons = dtb__447 } -> dtb__446
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Ir/Model.vuna"
let v_irListCons = (fun (p : t_IrListFam) -> (match p with
  | { f_IrListFam_irListFamily = dtb__448; f_IrListFam_irListNil = dtb__449; f_IrListFam_irListCons = dtb__450 } -> dtb__450
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Ir/Model.vuna"
let v_irSharedRecordFields = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__451; f_IrShared_irSharedListFam = dtb__452; f_IrShared_irSharedUsesFloat = dtb__453; f_IrShared_irSharedUsesTrace = dtb__454; f_IrShared_irSharedUsesObs = dtb__455; f_IrShared_irSharedDefLocs = dtb__456; f_IrShared_irSharedCtorShapes = dtb__457; f_IrShared_irSharedUsesHost = dtb__458; f_IrShared_irSharedUsesSched = dtb__459; f_IrShared_irSharedUsesEff = dtb__460 } -> dtb__451
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vuna/Ir/Model.vuna"
let v_irSharedListFam = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__461; f_IrShared_irSharedListFam = dtb__462; f_IrShared_irSharedUsesFloat = dtb__463; f_IrShared_irSharedUsesTrace = dtb__464; f_IrShared_irSharedUsesObs = dtb__465; f_IrShared_irSharedDefLocs = dtb__466; f_IrShared_irSharedCtorShapes = dtb__467; f_IrShared_irSharedUsesHost = dtb__468; f_IrShared_irSharedUsesSched = dtb__469; f_IrShared_irSharedUsesEff = dtb__470 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Ir/Model.vuna"
let v_irSharedUsesFloat = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__471; f_IrShared_irSharedListFam = dtb__472; f_IrShared_irSharedUsesFloat = dtb__473; f_IrShared_irSharedUsesTrace = dtb__474; f_IrShared_irSharedUsesObs = dtb__475; f_IrShared_irSharedDefLocs = dtb__476; f_IrShared_irSharedCtorShapes = dtb__477; f_IrShared_irSharedUsesHost = dtb__478; f_IrShared_irSharedUsesSched = dtb__479; f_IrShared_irSharedUsesEff = dtb__480 } -> dtb__473
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Ir/Model.vuna"
let v_irSharedUsesTrace = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__481; f_IrShared_irSharedListFam = dtb__482; f_IrShared_irSharedUsesFloat = dtb__483; f_IrShared_irSharedUsesTrace = dtb__484; f_IrShared_irSharedUsesObs = dtb__485; f_IrShared_irSharedDefLocs = dtb__486; f_IrShared_irSharedCtorShapes = dtb__487; f_IrShared_irSharedUsesHost = dtb__488; f_IrShared_irSharedUsesSched = dtb__489; f_IrShared_irSharedUsesEff = dtb__490 } -> dtb__484
  | _ -> failwith "DT: impossible branch"
))

# 417 "Vuna/Ir/Model.vuna"
let v_irSharedUsesObs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__491; f_IrShared_irSharedListFam = dtb__492; f_IrShared_irSharedUsesFloat = dtb__493; f_IrShared_irSharedUsesTrace = dtb__494; f_IrShared_irSharedUsesObs = dtb__495; f_IrShared_irSharedDefLocs = dtb__496; f_IrShared_irSharedCtorShapes = dtb__497; f_IrShared_irSharedUsesHost = dtb__498; f_IrShared_irSharedUsesSched = dtb__499; f_IrShared_irSharedUsesEff = dtb__500 } -> dtb__495
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Ir/Model.vuna"
let v_irSharedDefLocs = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__501; f_IrShared_irSharedListFam = dtb__502; f_IrShared_irSharedUsesFloat = dtb__503; f_IrShared_irSharedUsesTrace = dtb__504; f_IrShared_irSharedUsesObs = dtb__505; f_IrShared_irSharedDefLocs = dtb__506; f_IrShared_irSharedCtorShapes = dtb__507; f_IrShared_irSharedUsesHost = dtb__508; f_IrShared_irSharedUsesSched = dtb__509; f_IrShared_irSharedUsesEff = dtb__510 } -> dtb__506
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Ir/Model.vuna"
let v_irSharedCtorShapes = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__511; f_IrShared_irSharedListFam = dtb__512; f_IrShared_irSharedUsesFloat = dtb__513; f_IrShared_irSharedUsesTrace = dtb__514; f_IrShared_irSharedUsesObs = dtb__515; f_IrShared_irSharedDefLocs = dtb__516; f_IrShared_irSharedCtorShapes = dtb__517; f_IrShared_irSharedUsesHost = dtb__518; f_IrShared_irSharedUsesSched = dtb__519; f_IrShared_irSharedUsesEff = dtb__520 } -> dtb__517
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Ir/Model.vuna"
let v_irSharedUsesHost = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__521; f_IrShared_irSharedListFam = dtb__522; f_IrShared_irSharedUsesFloat = dtb__523; f_IrShared_irSharedUsesTrace = dtb__524; f_IrShared_irSharedUsesObs = dtb__525; f_IrShared_irSharedDefLocs = dtb__526; f_IrShared_irSharedCtorShapes = dtb__527; f_IrShared_irSharedUsesHost = dtb__528; f_IrShared_irSharedUsesSched = dtb__529; f_IrShared_irSharedUsesEff = dtb__530 } -> dtb__528
  | _ -> failwith "DT: impossible branch"
))

# 429 "Vuna/Ir/Model.vuna"
let v_irSharedUsesSched = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__531; f_IrShared_irSharedListFam = dtb__532; f_IrShared_irSharedUsesFloat = dtb__533; f_IrShared_irSharedUsesTrace = dtb__534; f_IrShared_irSharedUsesObs = dtb__535; f_IrShared_irSharedDefLocs = dtb__536; f_IrShared_irSharedCtorShapes = dtb__537; f_IrShared_irSharedUsesHost = dtb__538; f_IrShared_irSharedUsesSched = dtb__539; f_IrShared_irSharedUsesEff = dtb__540 } -> dtb__539
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Ir/Model.vuna"
let v_irSharedUsesEff = (fun (p : t_IrShared) -> (match p with
  | { f_IrShared_irSharedRecordFields = dtb__541; f_IrShared_irSharedListFam = dtb__542; f_IrShared_irSharedUsesFloat = dtb__543; f_IrShared_irSharedUsesTrace = dtb__544; f_IrShared_irSharedUsesObs = dtb__545; f_IrShared_irSharedDefLocs = dtb__546; f_IrShared_irSharedCtorShapes = dtb__547; f_IrShared_irSharedUsesHost = dtb__548; f_IrShared_irSharedUsesSched = dtb__549; f_IrShared_irSharedUsesEff = dtb__550 } -> dtb__550
  | _ -> failwith "DT: impossible branch"
))

# 448 "Vuna/Ir/Model.vuna"
let v_irUnitTyDecls = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__551; f_IrUnit_irUnitGroups = dtb__552; f_IrUnit_irUnitHasListFamily = dtb__553; f_IrUnit_irUnitTypeRefs = dtb__554; f_IrUnit_irUnitEntry = dtb__555 } -> dtb__551
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Ir/Model.vuna"
let v_irUnitGroups = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__556; f_IrUnit_irUnitGroups = dtb__557; f_IrUnit_irUnitHasListFamily = dtb__558; f_IrUnit_irUnitTypeRefs = dtb__559; f_IrUnit_irUnitEntry = dtb__560 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Ir/Model.vuna"
let v_irUnitHasListFamily = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__561; f_IrUnit_irUnitGroups = dtb__562; f_IrUnit_irUnitHasListFamily = dtb__563; f_IrUnit_irUnitTypeRefs = dtb__564; f_IrUnit_irUnitEntry = dtb__565 } -> dtb__563
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vuna/Ir/Model.vuna"
let v_irUnitTypeRefs = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__566; f_IrUnit_irUnitGroups = dtb__567; f_IrUnit_irUnitHasListFamily = dtb__568; f_IrUnit_irUnitTypeRefs = dtb__569; f_IrUnit_irUnitEntry = dtb__570 } -> dtb__569
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Ir/Model.vuna"
let v_irUnitEntry = (fun (p : t_IrUnit) -> (match p with
  | { f_IrUnit_irUnitTyDecls = dtb__571; f_IrUnit_irUnitGroups = dtb__572; f_IrUnit_irUnitHasListFamily = dtb__573; f_IrUnit_irUnitTypeRefs = dtb__574; f_IrUnit_irUnitEntry = dtb__575 } -> dtb__575
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Ir/Model.vuna"
let v_irProgShared = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__576; f_IrProgram_irProgUnit = dtb__577 } -> dtb__576
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Ir/Model.vuna"
let v_irProgUnit = (fun (p : t_IrProgram) -> (match p with
  | { f_IrProgram_irProgShared = dtb__578; f_IrProgram_irProgUnit = dtb__579 } -> dtb__579
  | _ -> failwith "DT: impossible branch"
))
