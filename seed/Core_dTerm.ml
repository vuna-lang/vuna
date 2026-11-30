open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Value) * (t_Value) | C_Value_VFloat of (float)
and t_VCaseAlt = { f_VCaseAlt_vCaseAltName : string; f_VCaseAlt_vCaseAltBinders : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List; f_VCaseAlt_vCaseAltClosure : t_Closure }
and t_Sols = { f_Sols_solsTbl : (int, t_Value) B_dContainer_dHashMap.t_HashMap; f_Sols_solsList : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List; f_Sols_solsDepth : (int, int) B_dContainer_dHashMap.t_HashMap }
and t_LamMark = C_LamMark_LamPlain | C_LamMark_LamLinearClosure
and t_TermMapMode = C_TermMapMode_MapShift of (int) | C_TermMapMode_MapSubstVar of (int) * (t_Term)

# 35 "Vuna/Compiler/Core/Term.vuna"
let v_rigIsErased = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> false
  | C_Rig_Rig1 -> false
  | C_Rig_Rig0 -> true
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Core/Term.vuna"
let v_rigIsLinear = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_Rig1 -> true
  | _ -> false
))

# 44 "Vuna/Compiler/Core/Term.vuna"
let v_rigIsOmega = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> true
  | _ -> false
))

# 50 "Vuna/Compiler/Core/Term.vuna"
let v_rigOfBinder = (fun (mc0 : bool) (mc1 : bool) -> (if mc0 then C_Rig_Rig0 else (if mc1 then C_Rig_Rig0 else C_Rig_RigOmega)))

# 55 "Vuna/Compiler/Core/Term.vuna"
let v_defaultExplicitRig = C_Rig_RigOmega

# 62 "Vuna/Compiler/Core/Term.vuna"
let v_rigAdd = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_Rig1 -> C_Rig_RigOmega
  | C_Rig_Rig0 -> mc0
  | _ -> C_Rig_RigOmega
)
  | C_Rig_Rig0 -> mc1
  | _ -> (match mc1 with
  | C_Rig_Rig0 -> mc0
  | _ -> C_Rig_RigOmega
)
))

# 68 "Vuna/Compiler/Core/Term.vuna"
let v_rigScale = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> (match mc1 with
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> C_Rig_RigOmega
)
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> mc1
)
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Core/Term.vuna"
let v_rigJoin = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> C_Rig_RigOmega
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_RigOmega -> C_Rig_RigOmega
  | C_Rig_Rig1 -> C_Rig_Rig1
  | _ -> C_Rig_RigOmega
)
  | C_Rig_Rig0 -> (match mc1 with
  | C_Rig_RigOmega -> C_Rig_RigOmega
  | C_Rig_Rig0 -> C_Rig_Rig0
  | _ -> C_Rig_RigOmega
)
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Core/Term.vuna"
let v_rigExact = (fun (mc0 : t_Rig) (mc1 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> true
  | C_Rig_Rig1 -> (match mc1 with
  | C_Rig_Rig1 -> true
  | _ -> false
)
  | C_Rig_Rig0 -> (match mc1 with
  | C_Rig_Rig0 -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vuna/Compiler/Core/Term.vuna"
let v_showRig = (fun (mc0 : t_Rig) -> (match mc0 with
  | C_Rig_RigOmega -> "\207\137"
  | C_Rig_Rig1 -> "1"
  | C_Rig_Rig0 -> "0"
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Core/Term.vuna"
let v_levelToInt = (fun (mc0 : t_Level) -> (let dtb__0 = mc0 in dtb__0))

# 104 "Vuna/Compiler/Core/Term.vuna"
let v_levelZero = 0

# 107 "Vuna/Compiler/Core/Term.vuna"
let v_levelSucc = (fun (mc0 : t_Level) -> (let dtb__1 = mc0 in (dtb__1 + 1)))

# 110 "Vuna/Compiler/Core/Term.vuna"
let v_levelMax = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__2 = mc0 in (let dtb__3 = mc1 in (if (dtb__2 >= dtb__3) then dtb__2 else dtb__3))))

# 114 "Vuna/Compiler/Core/Term.vuna"
let v_levelOfInt = (fun (n : int) -> n)

# 117 "Vuna/Compiler/Core/Term.vuna"
let v_levelEq = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__4 = mc0 in (let dtb__5 = mc1 in (dtb__4 = dtb__5))))

# 120 "Vuna/Compiler/Core/Term.vuna"
let v_levelLt = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__6 = mc0 in (let dtb__7 = mc1 in (dtb__6 < dtb__7))))

# 167 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__8; f_Binder_binderRig = dtb__9; f_Binder_binderSpan = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__11; f_Binder_binderRig = dtb__12; f_Binder_binderSpan = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__14; f_Binder_binderRig = dtb__15; f_Binder_binderSpan = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dPair.f_Pair_first = (v_binderNameOf b); B_dData_dPair.f_Pair_second = (v_binderRigOf b) })

# 180 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 184 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__17; B_dData_dPair.f_Pair_second = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 231 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 245 "Vuna/Compiler/Core/Term.vuna"
let v_natChainMax = 4611686018427387903

# 301 "Vuna/Compiler/Core/Term.vuna"
let v_natChainNext = (fun (n : int) -> (if (n >= v_natChainMax) then v_natChainMax else (n + 1)))

# 308 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dPair.f_Pair_first = (C_Term_TGlobal (dtb__19)); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__22; B_dData_dPair.f_Pair_second = dtb__23 }, mc1)))
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
))

# 305 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 255 "Vuna/Compiler/Core/Term.vuna"
let rec v_natChainGo = (fun (fuel : int) (t : t_Term) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match (v_flattenTermApp t) with
  | { B_dData_dPair.f_Pair_first = dtb__24; B_dData_dPair.f_Pair_second = dtb__25 } -> (let nd_uscrut6 = dtb__24 in (match nd_uscrut6 with
  | C_Term_TRecord (dtb__26, dtb__27) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TFloat (dtb__28) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TIf (dtb__29, dtb__30, dtb__31) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TBool (dtb__32) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TStr (dtb__33) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TInt (dtb__34) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TRecUpd (dtb__35, dtb__36, dtb__37, dtb__38, dtb__39) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TProj (dtb__40, dtb__41, dtb__42, dtb__43, dtb__44) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TCase (dtb__45, dtb__46) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TMk (dtb__47, dtb__48) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TCon (dtb__49, dtb__50) -> (((v_natChainArgs (fuel - 1)) dtb__49) ((B_dData_dList.v_append dtb__50) dtb__25))
  | C_Term_TApp (dtb__51, dtb__52, dtb__53) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TLam (dtb__54, dtb__55, dtb__56, dtb__57, dtb__58) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TPi (dtb__59, dtb__60, dtb__61, dtb__62, dtb__63) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TType (dtb__64) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TGlobal (dtb__65) -> (((v_natChainArgs (fuel - 1)) dtb__65) dtb__25)
  | C_Term_TMeta (dtb__66) -> B_dData_dMaybe.C_Maybe_Nothing
  | C_Term_TVar (dtb__67, dtb__68, dtb__69) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 284 "Vuna/Compiler/Core/Term.vuna"
and v_natChainArgs = (fun (fuel : int) (c : string) (args : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then (match args with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__70 with
  | { B_dData_dPair.f_Pair_first = dtb__72; B_dData_dPair.f_Pair_second = dtb__73 } -> (match dtb__71 with
  | B_dData_dList.C_List_Nil -> (match ((v_natChainGo fuel) dtb__72) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (B_dData_dMaybe.C_Maybe_Just ((v_natChainNext dtb__74)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 252 "Vuna/Compiler/Core/Term.vuna"
let v_natChainValue = (fun (t : t_Term) -> ((v_natChainGo 1000000) t))

# 325 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 355 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__75 with
  | { B_dData_dPair.f_Pair_first = dtb__77; B_dData_dPair.f_Pair_second = dtb__78 } -> (B_dData_dList.C_List__x58__x58_ (dtb__77, (v_termSizeArgTerms dtb__76)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__79) -> (B_dData_dList.C_List__x58__x58_ (dtb__79, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> ((B_dData_dList.v_append (v_termSizeMaybeTerms (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__80)))) (v_termSizeMaybeTerms (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__80))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__81 with
  | { B_dData_dPair.f_Pair_first = dtb__83; B_dData_dPair.f_Pair_second = dtb__84 } -> (B_dData_dList.C_List__x58__x58_ (dtb__83, (v_termValueArgTerms dtb__82)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) i) t))

# 423 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (match dtb__85 with
  | { B_dData_dPair.f_Pair_first = dtb__87; B_dData_dPair.f_Pair_second = dtb__88 } -> (if (mc0 = dtb__87) then (B_dData_dMaybe.C_Maybe_Just (dtb__88)) else ((v_metaLookupList mc0) dtb__86))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil) }

# 445 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) B_dData_dList.C_List_Nil) })

# 449 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 453 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__89; f_Sols_solsList = dtb__90; f_Sols_solsDepth = dtb__91 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) mc0) dtb__91)
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__92; f_Sols_solsList = dtb__93; f_Sols_solsDepth = dtb__94 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) mc0) dtb__92)
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__95; f_Sols_solsList = dtb__96; f_Sols_solsDepth = dtb__97 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_ue4b0f10b020a5e82_uInt) B_dData_dInt.v_Eq_u018fc178ff3df1b4_uInt) mc0) mc1) dtb__95); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__96)); f_Sols_solsDepth = dtb__97 }
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 537 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__98, dtb__99, dtb__100) -> false
  | C_Term_TBool (dtb__101) -> false
  | C_Term_TStr (dtb__102) -> false
  | C_Term_TInt (dtb__103) -> false
  | C_Term_TCase (dtb__104, dtb__105) -> false
  | C_Term_TRecUpd (dtb__106, dtb__107, dtb__108, dtb__109, dtb__110) -> false
  | C_Term_TProj (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> false
  | C_Term_TRecord (dtb__116, dtb__117) -> false
  | C_Term_TMk (dtb__118, dtb__119) -> false
  | C_Term_TCon (dtb__120, dtb__121) -> false
  | C_Term_TApp (dtb__122, dtb__123, dtb__124) -> false
  | C_Term_TLam (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> false
  | C_Term_TPi (dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> false
  | C_Term_TType (dtb__135) -> false
  | C_Term_TMeta (dtb__136) -> false
  | C_Term_TVar (dtb__137, dtb__138, dtb__139) -> false
  | C_Term_TGlobal (dtb__140) -> ((B_dData_dList.v_memName dtb__140) mc0)
  | C_Term_TFloat (dtb__141) -> true
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Core/Term.vuna"
let v_globalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TFloat (dtb__142) -> mc0
  | C_Term_TIf (dtb__143, dtb__144, dtb__145) -> mc0
  | C_Term_TBool (dtb__146) -> mc0
  | C_Term_TStr (dtb__147) -> mc0
  | C_Term_TInt (dtb__148) -> mc0
  | C_Term_TCase (dtb__149, dtb__150) -> mc0
  | C_Term_TRecUpd (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> mc0
  | C_Term_TProj (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> mc0
  | C_Term_TMk (dtb__161, dtb__162) -> mc0
  | C_Term_TCon (dtb__163, dtb__164) -> mc0
  | C_Term_TApp (dtb__165, dtb__166, dtb__167) -> mc0
  | C_Term_TLam (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> mc0
  | C_Term_TPi (dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> mc0
  | C_Term_TType (dtb__178) -> mc0
  | C_Term_TMeta (dtb__179) -> mc0
  | C_Term_TVar (dtb__180, dtb__181, dtb__182) -> mc0
  | C_Term_TRecord (dtb__183, dtb__184) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__183, B_dData_dList.C_List_Nil)))
  | C_Term_TGlobal (dtb__185) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__185, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) name) tbl))

# 642 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__186) -> (mc0 = dtb__186)
  | _ -> false
))

# 647 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__187)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 661 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (B_dData_dPair.v_firstOf dtb__188)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__189)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (B_dData_dPair.v_firstOf dtb__190)
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (B_dData_dPair.v_secondOf dtb__191)
  | _ -> failwith "DT: impossible branch"
))

# 681 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
))

# 685 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> dtb__192
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamLinearClosure; B_dData_dPair.f_Pair_second = tys }))))

# 694 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 697 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 800 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__193) -> (match ((resolve depth) dtb__193) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__194)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__195, dtb__196, dtb__197, dtb__198, dtb__199) -> (C_Term_TPi (dtb__195, dtb__196, dtb__197, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__198), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__199)))
  | C_Term_TLam (dtb__200, dtb__201, dtb__202, dtb__203, dtb__204) -> (C_Term_TLam (dtb__200, dtb__201, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__202), dtb__203, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__204)))
  | C_Term_TApp (dtb__205, dtb__206, dtb__207) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__205), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__206), dtb__207))
  | C_Term_TCon (dtb__208, dtb__209) -> (C_Term_TCon (dtb__208, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__209)))
  | C_Term_TMk (dtb__210, dtb__211) -> (C_Term_TMk (dtb__210, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__211)))
  | C_Term_TRecord (dtb__212, dtb__213) -> (C_Term_TRecord (dtb__212, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__213)))
  | C_Term_TProj (dtb__214, dtb__215, dtb__216, dtb__217, dtb__218) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__214), dtb__215, dtb__216, dtb__217, dtb__218))
  | C_Term_TRecUpd (dtb__219, dtb__220, dtb__221, dtb__222, dtb__223) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__219), dtb__220, dtb__221, dtb__222, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__221))) dtb__223)))
  | C_Term_TCase (dtb__224, dtb__225) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__224), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__225)))
  | C_Term_TIf (dtb__226, dtb__227, dtb__228) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__226), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__227), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__228)))
  | C_Term_TInt (dtb__229) -> t
  | C_Term_TStr (dtb__230) -> t
  | C_Term_TBool (dtb__231) -> t
  | C_Term_TFloat (dtb__232) -> t
  | C_Term_TVar (dtb__233, dtb__234, dtb__235) -> t
  | C_Term_TGlobal (dtb__236) -> t
  | C_Term_TType (dtb__237) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 828 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> (match dtb__238 with
  | { B_dData_dPair.f_Pair_first = dtb__240; B_dData_dPair.f_Pair_second = dtb__241 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((((v_substMetasFuel mc0) mc1) mc2) dtb__240); B_dData_dPair.f_Pair_second = dtb__241 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__239)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 833 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (let tys = (B_dData_dPair.v_secondOf dtb__242) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__242); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) (B_dData_dPair.v_firstOf tys)); B_dData_dPair.f_Pair_second = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) (B_dData_dPair.v_secondOf tys)) } })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 841 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__243; f_CaseAlt_caseAltBinders = dtb__244; f_CaseAlt_caseAltBody = dtb__245 } -> { f_CaseAlt_caseAltName = dtb__243; f_CaseAlt_caseAltBinders = dtb__244; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__244))) dtb__245) }
  | _ -> failwith "DT: impossible branch"
))

# 852 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 888 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 891 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__246, dtb__247, dtb__248, dtb__249, dtb__250) -> (1 + (v_countPis dtb__250))
  | _ -> 0
))

# 911 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__251, dtb__252, dtb__253, dtb__254, dtb__255) -> (1 + (v_countLams dtb__255))
  | _ -> 0
))

# 919 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__256, dtb__257, dtb__258) -> (dtb__257 >= mc0)
  | _ -> false
))

# 934 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__259, dtb__260, dtb__261) -> (dtb__260 < 0)
  | _ -> false
))

# 1016 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__262) -> true
  | _ -> false
))

# 1020 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__263) -> (B_dData_dMaybe.C_Maybe_Just (dtb__263))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1142 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> (match dtb__264 with
  | { B_dData_dPair.f_Pair_first = dtb__266; B_dData_dPair.f_Pair_second = dtb__267 } -> (String.concat "" [" "; dtb__266; (v_showBinders dtb__265)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1149 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> (if (dtb__268 = 34) then ("\\\"" ^ (v_showCoreChars dtb__269)) else (if (dtb__268 = 92) then ("\\\\" ^ (v_showCoreChars dtb__269)) else (if (dtb__268 = 10) then ("\\n" ^ (v_showCoreChars dtb__269)) else (if (dtb__268 = 9) then ("\\t" ^ (v_showCoreChars dtb__269)) else (if (dtb__268 = 13) then ("\\r" ^ (v_showCoreChars dtb__269)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__268, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__269)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1146 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 162 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__270; f_Binder_binderRig = dtb__271; f_Binder_binderSpan = dtb__272 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__273; f_Binder_binderRig = dtb__274; f_Binder_binderSpan = dtb__275 } -> dtb__274
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__276; f_Binder_binderRig = dtb__277; f_Binder_binderSpan = dtb__278 } -> dtb__278
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__279; f_CaseAlt_caseAltBinders = dtb__280; f_CaseAlt_caseAltBody = dtb__281 } -> dtb__279
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__282; f_CaseAlt_caseAltBinders = dtb__283; f_CaseAlt_caseAltBody = dtb__284 } -> dtb__283
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__285; f_CaseAlt_caseAltBinders = dtb__286; f_CaseAlt_caseAltBody = dtb__287 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__288), (v_termSizeAltTerms dtb__289)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__290, dtb__291, dtb__292) -> (B_dData_dList.C_List__x58__x58_ (dtb__290, (B_dData_dList.C_List__x58__x58_ (dtb__291, (B_dData_dList.C_List__x58__x58_ (dtb__292, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__293, dtb__294, dtb__295, dtb__296, dtb__297) -> (B_dData_dList.C_List__x58__x58_ (dtb__293, (B_dData_dList.C_List__x58__x58_ (dtb__297, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__298, dtb__299, dtb__300, dtb__301, dtb__302) -> (B_dData_dList.C_List__x58__x58_ (dtb__298, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__303, dtb__304) -> (B_dData_dList.C_List__x58__x58_ (dtb__303, (v_termSizeAltTerms dtb__304)))
  | C_Term_TRecord (dtb__305, dtb__306) -> (v_termSizeArgTerms dtb__306)
  | C_Term_TMk (dtb__307, dtb__308) -> (v_termSizeArgTerms dtb__308)
  | C_Term_TCon (dtb__309, dtb__310) -> (v_termSizeArgTerms dtb__310)
  | C_Term_TApp (dtb__311, dtb__312, dtb__313) -> (B_dData_dList.C_List__x58__x58_ (dtb__311, (B_dData_dList.C_List__x58__x58_ (dtb__312, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__316)) (B_dData_dList.C_List__x58__x58_ (dtb__318, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__319, dtb__320, dtb__321, dtb__322, dtb__323) -> (B_dData_dList.C_List__x58__x58_ (dtb__322, (B_dData_dList.C_List__x58__x58_ (dtb__323, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__324) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__325) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__326) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__327) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__328) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__329) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__330) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__331, dtb__332, dtb__333) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__334, dtb__335) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__334)) dtb__335))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 377 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__336, dtb__337, dtb__338) -> (B_dData_dList.C_List__x58__x58_ (dtb__336, (B_dData_dList.C_List__x58__x58_ (dtb__337, (B_dData_dList.C_List__x58__x58_ (dtb__338, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__339, dtb__340, dtb__341, dtb__342, dtb__343) -> (B_dData_dList.C_List__x58__x58_ (dtb__339, (B_dData_dList.C_List__x58__x58_ (dtb__343, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__344, dtb__345, dtb__346, dtb__347, dtb__348) -> (B_dData_dList.C_List__x58__x58_ (dtb__344, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__349, dtb__350) -> (B_dData_dList.C_List__x58__x58_ (dtb__349, ((B_dData_dList.v_map v_caseAltBody) dtb__350)))
  | C_Term_TRecord (dtb__351, dtb__352) -> (v_termValueArgTerms dtb__352)
  | C_Term_TMk (dtb__353, dtb__354) -> (v_termValueArgTerms dtb__354)
  | C_Term_TCon (dtb__355, dtb__356) -> (v_termValueArgTerms dtb__356)
  | C_Term_TApp (dtb__357, dtb__358, dtb__359) -> (B_dData_dList.C_List__x58__x58_ (dtb__357, (B_dData_dList.C_List__x58__x58_ (dtb__358, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__360, dtb__361, dtb__362, dtb__363, dtb__364) -> (B_dData_dList.C_List__x58__x58_ (dtb__364, B_dData_dList.C_List_Nil))
  | C_Term_TPi (dtb__365, dtb__366, dtb__367, dtb__368, dtb__369) -> (B_dData_dList.C_List__x58__x58_ (dtb__368, (B_dData_dList.C_List__x58__x58_ (dtb__369, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__370) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__371) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__372) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__373) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__374) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__375) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__376) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__377, dtb__378, dtb__379) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 404 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__380)) dtb__381)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 411 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (if ((v_termAnyPlain mc0) dtb__382) then true else ((v_termAnyPlainList mc0) dtb__383))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__384) -> (match ((v_solsLookup dtb__384) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__385) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__386, dtb__387, dtb__388) -> false
  | C_Term_TGlobal (dtb__389) -> false
  | C_Term_TType (dtb__390) -> false
  | C_Term_TPi (dtb__391, dtb__392, dtb__393, dtb__394, dtb__395) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__394) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__395))
  | C_Term_TLam (dtb__396, dtb__397, dtb__398, dtb__399, dtb__400) -> (let tys = (let nd_uscrut8 = dtb__398 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> (match dtb__401 with
  | { B_dData_dPair.f_Pair_first = dtb__402; B_dData_dPair.f_Pair_second = dtb__403 } -> (match dtb__403 with
  | { B_dData_dPair.f_Pair_first = dtb__404; B_dData_dPair.f_Pair_second = dtb__405 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__404) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__405))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__400)))
  | C_Term_TApp (dtb__406, dtb__407, dtb__408) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__406) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__407))
  | C_Term_TCon (dtb__409, dtb__410) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__410)
  | C_Term_TMk (dtb__411, dtb__412) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__412)
  | C_Term_TRecord (dtb__413, dtb__414) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__414)
  | C_Term_TProj (dtb__415, dtb__416, dtb__417, dtb__418, dtb__419) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__415)
  | C_Term_TRecUpd (dtb__420, dtb__421, dtb__422, dtb__423, dtb__424) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__420) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__424))
  | C_Term_TCase (dtb__425, dtb__426) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__425) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__426))
  | C_Term_TInt (dtb__427) -> false
  | C_Term_TStr (dtb__428) -> false
  | C_Term_TFloat (dtb__429) -> false
  | C_Term_TBool (dtb__430) -> false
  | C_Term_TIf (dtb__431, dtb__432, dtb__433) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__431) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__432)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__433))
  | _ -> failwith "DT: impossible branch"
)))
# 510 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__434) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__434)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 514 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__435, dtb__436) -> (match dtb__435 with
  | { B_dData_dPair.f_Pair_first = dtb__437; B_dData_dPair.f_Pair_second = dtb__438 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__437) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__436))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 523 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__439, dtb__440) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__439)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__440))
  | _ -> failwith "DT: impossible branch"
)))

# 472 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 534 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 557 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 590 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 593 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__441) -> false
  | C_Term_TIf (dtb__442, dtb__443, dtb__444) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__442) then true else (((v_termAnyScoped mc0) mc1) dtb__443)) then true else (((v_termAnyScoped mc0) mc1) dtb__444))
  | C_Term_TBool (dtb__445) -> false
  | C_Term_TStr (dtb__446) -> false
  | C_Term_TInt (dtb__447) -> false
  | C_Term_TCase (dtb__448, dtb__449) -> (if (((v_termAnyScoped mc0) mc1) dtb__448) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__449))
  | C_Term_TRecUpd (dtb__450, dtb__451, dtb__452, dtb__453, dtb__454) -> (if (((v_termAnyScoped mc0) mc1) dtb__450) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__452))) dtb__454))
  | C_Term_TProj (dtb__455, dtb__456, dtb__457, dtb__458, dtb__459) -> (((v_termAnyScoped mc0) mc1) dtb__455)
  | C_Term_TRecord (dtb__460, dtb__461) -> (((v_termAnyScopedArgs mc0) mc1) dtb__461)
  | C_Term_TMk (dtb__462, dtb__463) -> (((v_termAnyScopedArgs mc0) mc1) dtb__463)
  | C_Term_TCon (dtb__464, dtb__465) -> (((v_termAnyScopedArgs mc0) mc1) dtb__465)
  | C_Term_TApp (dtb__466, dtb__467, dtb__468) -> (if (((v_termAnyScoped mc0) mc1) dtb__466) then true else (((v_termAnyScoped mc0) mc1) dtb__467))
  | C_Term_TLam (dtb__469, dtb__470, dtb__471, dtb__472, dtb__473) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__471) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__473))
  | C_Term_TPi (dtb__474, dtb__475, dtb__476, dtb__477, dtb__478) -> (if (((v_termAnyScoped mc0) mc1) dtb__477) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__478))
  | C_Term_TType (dtb__479) -> false
  | C_Term_TGlobal (dtb__480) -> false
  | C_Term_TMeta (dtb__481) -> false
  | C_Term_TVar (dtb__482, dtb__483, dtb__484) -> false
  | _ -> failwith "DT: impossible branch"
))
# 618 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__485) -> (if (((v_termAnyScopedMaybe mc0) mc1) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__485))) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__485))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 624 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__486) -> (((v_termAnyScoped mc0) mc1) dtb__486)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 628 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__487, dtb__488) -> (match dtb__487 with
  | { B_dData_dPair.f_Pair_first = dtb__489; B_dData_dPair.f_Pair_second = dtb__490 } -> (if (((v_termAnyScoped mc0) mc1) dtb__489) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__488))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 633 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__491, dtb__492) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__491)))) (v_caseAltBody dtb__491)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__492))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 713 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__493, dtb__494) -> (match mc2 with
  | C_Term_TFloat (dtb__495) -> (C_Term_TFloat (dtb__495))
  | C_Term_TIf (dtb__496, dtb__497, dtb__498) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__496), (((v_mapTermScoped mc0) mc1) dtb__497), (((v_mapTermScoped mc0) mc1) dtb__498)))
  | C_Term_TBool (dtb__499) -> (C_Term_TBool (dtb__499))
  | C_Term_TStr (dtb__500) -> (C_Term_TStr (dtb__500))
  | C_Term_TInt (dtb__501) -> (C_Term_TInt (dtb__501))
  | C_Term_TCase (dtb__502, dtb__503) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__502), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__503)))
  | C_Term_TRecUpd (dtb__504, dtb__505, dtb__506, dtb__507, dtb__508) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__504), dtb__505, dtb__506, dtb__507, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__506))) dtb__508)))
  | C_Term_TProj (dtb__509, dtb__510, dtb__511, dtb__512, dtb__513) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__509), dtb__510, dtb__511, dtb__512, dtb__513))
  | C_Term_TRecord (dtb__514, dtb__515) -> (C_Term_TRecord (dtb__514, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__515)))
  | C_Term_TMk (dtb__516, dtb__517) -> (C_Term_TMk (dtb__516, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__517)))
  | C_Term_TCon (dtb__518, dtb__519) -> (C_Term_TCon (dtb__518, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__519)))
  | C_Term_TApp (dtb__520, dtb__521, dtb__522) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__520), (((v_mapTermScoped mc0) mc1) dtb__521), dtb__522))
  | C_Term_TLam (dtb__523, dtb__524, dtb__525, dtb__526, dtb__527) -> (let slot2 = (let nd_uscrut10 = dtb__525 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (match dtb__528 with
  | { B_dData_dPair.f_Pair_first = dtb__529; B_dData_dPair.f_Pair_second = dtb__530 } -> (match dtb__530 with
  | { B_dData_dPair.f_Pair_first = dtb__531; B_dData_dPair.f_Pair_second = dtb__532 } -> (let bt2 = (match dtb__531 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__534) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__534)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__532 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__533) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__533)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__529; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__523, dtb__524, slot2, dtb__526, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__527))))
  | C_Term_TPi (dtb__535, dtb__536, dtb__537, dtb__538, dtb__539) -> (C_Term_TPi (dtb__535, dtb__536, dtb__537, (((v_mapTermScoped mc0) mc1) dtb__538), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__539)))
  | C_Term_TType (dtb__540) -> (C_Term_TType (dtb__540))
  | C_Term_TGlobal (dtb__541) -> (C_Term_TGlobal (dtb__541))
  | C_Term_TMeta (dtb__542) -> (C_Term_TMeta (dtb__542))
  | C_Term_TVar (dtb__543, dtb__544, dtb__545) -> (if (dtb__544 = (dtb__493 + mc1)) then dtb__494 else (C_Term_TVar (dtb__543, dtb__544, dtb__545)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__546) -> (match mc2 with
  | C_Term_TFloat (dtb__547) -> (C_Term_TFloat (dtb__547))
  | C_Term_TIf (dtb__548, dtb__549, dtb__550) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__548), (((v_mapTermScoped mc0) mc1) dtb__549), (((v_mapTermScoped mc0) mc1) dtb__550)))
  | C_Term_TBool (dtb__551) -> (C_Term_TBool (dtb__551))
  | C_Term_TStr (dtb__552) -> (C_Term_TStr (dtb__552))
  | C_Term_TInt (dtb__553) -> (C_Term_TInt (dtb__553))
  | C_Term_TCase (dtb__554, dtb__555) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__554), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__555)))
  | C_Term_TRecUpd (dtb__556, dtb__557, dtb__558, dtb__559, dtb__560) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__556), dtb__557, dtb__558, dtb__559, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__558))) dtb__560)))
  | C_Term_TProj (dtb__561, dtb__562, dtb__563, dtb__564, dtb__565) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__561), dtb__562, dtb__563, dtb__564, dtb__565))
  | C_Term_TRecord (dtb__566, dtb__567) -> (C_Term_TRecord (dtb__566, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__567)))
  | C_Term_TMk (dtb__568, dtb__569) -> (C_Term_TMk (dtb__568, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__569)))
  | C_Term_TCon (dtb__570, dtb__571) -> (C_Term_TCon (dtb__570, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__571)))
  | C_Term_TApp (dtb__572, dtb__573, dtb__574) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__572), (((v_mapTermScoped mc0) mc1) dtb__573), dtb__574))
  | C_Term_TLam (dtb__575, dtb__576, dtb__577, dtb__578, dtb__579) -> (let slot2 = (let nd_uscrut9 = dtb__577 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__580) -> (match dtb__580 with
  | { B_dData_dPair.f_Pair_first = dtb__581; B_dData_dPair.f_Pair_second = dtb__582 } -> (match dtb__582 with
  | { B_dData_dPair.f_Pair_first = dtb__583; B_dData_dPair.f_Pair_second = dtb__584 } -> (let bt2 = (match dtb__583 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__586) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__586)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__584 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__585) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__585)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__581; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__575, dtb__576, slot2, dtb__578, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__579))))
  | C_Term_TPi (dtb__587, dtb__588, dtb__589, dtb__590, dtb__591) -> (C_Term_TPi (dtb__587, dtb__588, dtb__589, (((v_mapTermScoped mc0) mc1) dtb__590), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__591)))
  | C_Term_TType (dtb__592) -> (C_Term_TType (dtb__592))
  | C_Term_TGlobal (dtb__593) -> (C_Term_TGlobal (dtb__593))
  | C_Term_TMeta (dtb__594) -> (C_Term_TMeta (dtb__594))
  | C_Term_TVar (dtb__595, dtb__596, dtb__597) -> (if (dtb__596 >= mc1) then (C_Term_TVar (dtb__595, (dtb__596 + dtb__546), dtb__597)) else (C_Term_TVar (dtb__595, dtb__596, dtb__597)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 771 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 846 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 856 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 781 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 778 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 867 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__598, dtb__599, dtb__600, dtb__601, dtb__602) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__598, dtb__599, dtb__600, dtb__601, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__602))))) else (C_Term_TPi (dtb__598, dtb__599, dtb__600, dtb__601, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__602))))
  | _ -> mc4
))

# 861 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 879 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__603, dtb__604, dtb__605, dtb__606, dtb__607) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__603, dtb__604, dtb__605, dtb__606, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__607))))) else (C_Term_TPi (dtb__603, dtb__604, dtb__605, dtb__606, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__607))))
  | _ -> mc5
))

# 876 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 903 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__608, dtb__609, dtb__610, dtb__611, dtb__612) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__608, dtb__609, dtb__610, dtb__611, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__612))))) else (C_Term_TLam (dtb__608, dtb__609, dtb__610, dtb__611, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__612))))
  | _ -> mc3
))

# 900 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 916 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 924 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 931 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 938 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__613, dtb__614) -> (match dtb__613 with
  | { B_dData_dPair.f_Pair_first = dtb__615; B_dData_dPair.f_Pair_second = dtb__616 } -> (if (v_hasNegativeVar dtb__615) then true else (v_anyNegativeVarArgs dtb__614))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 942 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__617, dtb__618) -> (if (v_hasNegativeVar (v_caseAltBody dtb__617)) then true else (v_anyNegativeVarAlts dtb__618))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1065 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__619, dtb__620, dtb__621) -> (String.concat "" ["if "; (v_showTerm dtb__619); " then "; (v_showTerm dtb__620); " else "; (v_showTerm dtb__621)])
  | C_Term_TBool (dtb__622) -> (if dtb__622 then "True" else "False")
  | C_Term_TFloat (dtb__623) -> dtb__623
  | C_Term_TStr (dtb__624) -> (v_showCoreString dtb__624)
  | C_Term_TInt (dtb__625) -> (string_of_int dtb__625)
  | C_Term_TCase (dtb__626, dtb__627) -> (String.concat "" ["case "; (v_showTerm dtb__626); " of "; (v_showCoreAlts dtb__627)])
  | C_Term_TRecUpd (dtb__628, dtb__629, dtb__630, dtb__631, dtb__632) -> (String.concat "" [(v_showTerm dtb__628); " with "; dtb__629; " "; (v_showTerm dtb__632)])
  | C_Term_TProj (dtb__633, dtb__634, dtb__635, dtb__636, dtb__637) -> (String.concat "" [(v_showTerm dtb__633); "."; dtb__634; "#"; (string_of_int dtb__637)])
  | C_Term_TRecord (dtb__638, dtb__639) -> ((v_recordAppShow dtb__638) dtb__639)
  | C_Term_TMk (dtb__640, dtb__641) -> (String.concat "" ["("; dtb__640; (v_showArgTerms dtb__641); ")"])
  | C_Term_TCon (dtb__642, dtb__643) -> (String.concat "" ["("; dtb__642; (v_showArgTerms dtb__643); ")"])
  | C_Term_TApp (dtb__644, dtb__645, dtb__646) -> (String.concat "" ["("; (v_showTerm dtb__644); " "; (v_showTerm dtb__645); ")"])
  | C_Term_TLam (dtb__647, dtb__648, dtb__649, dtb__650, dtb__651) -> (String.concat "" ["\\"; dtb__647; " => "; (v_showTerm dtb__651)])
  | C_Term_TPi (dtb__652, dtb__653, dtb__654, dtb__655, dtb__656) -> (if (dtb__652 = "_") then (String.concat "" [(v_showTerm dtb__655); " -> "; (v_showTerm dtb__656)]) else (if dtb__653 then (String.concat "" ["{"; dtb__652; " : "; (v_showTerm dtb__655); "} -> "; (v_showTerm dtb__656)]) else (String.concat "" ["("; dtb__652; " : "; (v_showTerm dtb__655); ") -> "; (v_showTerm dtb__656)])))
  | C_Term_TType (dtb__657) -> (if ((v_levelToInt dtb__657) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__657))))
  | C_Term_TGlobal (dtb__658) -> dtb__658
  | C_Term_TMeta (dtb__659) -> ("?" ^ (string_of_int dtb__659))
  | C_Term_TVar (dtb__660, dtb__661, dtb__662) -> dtb__660
  | _ -> failwith "DT: impossible branch"
))
# 1122 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__663, dtb__664) -> (match dtb__663 with
  | { B_dData_dPair.f_Pair_first = dtb__665; B_dData_dPair.f_Pair_second = dtb__666 } -> (String.concat "" [" "; (v_showTerm dtb__665); (v_showArgTerms dtb__664)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1127 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__667, dtb__668) -> (match dtb__667 with
  | { B_dData_dPair.f_Pair_first = dtb__669; B_dData_dPair.f_Pair_second = dtb__670 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__669); ")"])) dtb__668)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1137 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__671, dtb__672) -> (String.concat "" [(v_caseAltName dtb__671); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__671))); " => "; (v_showTerm (v_caseAltBody dtb__671)); " | "; (v_showCoreAlts dtb__672)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1097 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1106 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__673, dtb__674) -> ((v_showSigAppText dtb__673) dtb__674)
  | C_Term_TCon (dtb__675, dtb__676) -> (match dtb__676 with
  | B_dData_dList.C_List_Nil -> dtb__675
  | _ -> (String.concat "" ["("; dtb__675; (v_showSigArgs dtb__676); ")"])
)
  | C_Term_TApp (dtb__677, dtb__678, dtb__679) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__677); " "; (v_showSigParenIfPi dtb__678); ")"])
  | C_Term_TPi (dtb__680, dtb__681, dtb__682, dtb__683, dtb__684) -> ((((v_showPiSig dtb__680) dtb__681) dtb__683) dtb__684)
  | _ -> (v_showTerm mc0)
))
# 1114 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__685, dtb__686, dtb__687, dtb__688, dtb__689) -> (String.concat "" ["("; ((((v_showPiSig dtb__685) dtb__686) dtb__688) dtb__689); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1118 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__690, dtb__691) -> (match dtb__690 with
  | { B_dData_dPair.f_Pair_first = dtb__692; B_dData_dPair.f_Pair_second = dtb__693 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__692); (v_showSigArgs dtb__691)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1132 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__694, dtb__695) -> (match dtb__694 with
  | { B_dData_dPair.f_Pair_first = dtb__696; B_dData_dPair.f_Pair_second = dtb__697 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__696); ")"])) dtb__695)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__698; f_Closure_closureBody = dtb__699 } -> dtb__698
  | _ -> failwith "DT: impossible branch"
))

# 197 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__700; f_Closure_closureBody = dtb__701 } -> dtb__701
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__702; f_VCaseAlt_vCaseAltBinders = dtb__703; f_VCaseAlt_vCaseAltClosure = dtb__704 } -> dtb__702
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__705; f_VCaseAlt_vCaseAltBinders = dtb__706; f_VCaseAlt_vCaseAltClosure = dtb__707 } -> dtb__706
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__708; f_VCaseAlt_vCaseAltBinders = dtb__709; f_VCaseAlt_vCaseAltClosure = dtb__710 } -> dtb__710
  | _ -> failwith "DT: impossible branch"
))

# 951 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__711, dtb__712) -> (match ((v_solsLookup dtb__711) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__713) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__713)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__714) -> (match dtb__714 with
  | C_Neutral_NVar (dtb__715, dtb__716, dtb__717) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__717)
  | C_Neutral_NGlobal (dtb__718, dtb__719) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__719)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__720, dtb__721, dtb__722, dtb__723, dtb__724) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__723) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__724))
  | C_Value_VLam (dtb__725, dtb__726, dtb__727) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__727)
  | C_Value_VCon (dtb__728, dtb__729) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__729)
  | C_Value_VApp (dtb__730, dtb__731) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__730) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__731))
  | C_Value_VCase (dtb__732, dtb__733) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__732) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__733))
  | C_Value_VProj (dtb__734, dtb__735, dtb__736, dtb__737, dtb__738) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__734)
  | C_Value_VIf (dtb__739, dtb__740, dtb__741) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__739) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__740)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__741))
  | C_Value_VType (dtb__742) -> false
  | C_Value_VInt (dtb__743) -> false
  | C_Value_VStr (dtb__744) -> false
  | C_Value_VBool (dtb__745) -> false
  | C_Value_VFloat (dtb__746) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 983 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__747, dtb__748) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__747) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__748))
  | _ -> failwith "DT: impossible branch"
)))
# 992 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__749, dtb__750) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__749)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__750))
  | _ -> failwith "DT: impossible branch"
)))
# 1004 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__751; f_Closure_closureBody = dtb__752 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__751) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__752))
  | _ -> failwith "DT: impossible branch"
)))

# 948 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 980 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 1001 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 1028 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__753) -> false
  | C_Value_VFloat (dtb__754) -> false
  | C_Value_VStr (dtb__755) -> false
  | C_Value_VInt (dtb__756) -> false
  | C_Value_VType (dtb__757) -> false
  | C_Value_VIf (dtb__758, dtb__759, dtb__760) -> (if (if (((v_levelEscapes mc0) mc1) dtb__758) then true else (((v_levelEscapes mc0) mc1) dtb__759)) then true else (((v_levelEscapes mc0) mc1) dtb__760))
  | C_Value_VProj (dtb__761, dtb__762, dtb__763, dtb__764, dtb__765) -> (((v_levelEscapes mc0) mc1) dtb__761)
  | C_Value_VCase (dtb__766, dtb__767) -> (if (((v_levelEscapes mc0) mc1) dtb__766) then true else ((v_levelEscapesAlts mc0) dtb__767))
  | C_Value_VApp (dtb__768, dtb__769) -> (if (((v_levelEscapes mc0) mc1) dtb__768) then true else (((v_levelEscapes mc0) mc1) dtb__769))
  | C_Value_VCon (dtb__770, dtb__771) -> ((v_levelEscapesList mc0) dtb__771)
  | C_Value_VMeta (dtb__772, dtb__773) -> ((v_levelEscapesList mc0) dtb__773)
  | C_Value_VLam (dtb__774, dtb__775, dtb__776) -> ((v_levelEscapesClo mc0) dtb__776)
  | C_Value_VPi (dtb__777, dtb__778, dtb__779, dtb__780, dtb__781) -> (if (((v_levelEscapes mc0) mc1) dtb__780) then true else ((v_levelEscapesClo mc0) dtb__781))
  | C_Value_VNeutral (dtb__782) -> (match dtb__782 with
  | C_Neutral_NVar (dtb__783, dtb__784, dtb__785) -> (if (dtb__784 >= mc0) then true else ((v_levelEscapesList mc0) dtb__785))
  | C_Neutral_NGlobal (dtb__786, dtb__787) -> ((v_levelEscapesList mc0) dtb__787)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1051 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__788, dtb__789) -> (if (((v_levelEscapes mc0) 0) dtb__788) then true else ((v_levelEscapesList mc0) dtb__789))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1055 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__790; f_Closure_closureBody = dtb__791 } -> ((v_levelEscapesList mc0) dtb__790)
  | _ -> failwith "DT: impossible branch"
))
# 1060 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__792, dtb__793) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__792)) then true else ((v_levelEscapesAlts mc0) dtb__793))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__794; f_Sols_solsList = dtb__795; f_Sols_solsDepth = dtb__796 } -> dtb__794
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__797; f_Sols_solsList = dtb__798; f_Sols_solsDepth = dtb__799 } -> dtb__798
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__800; f_Sols_solsList = dtb__801; f_Sols_solsDepth = dtb__802 } -> dtb__802
  | _ -> failwith "DT: impossible branch"
))
