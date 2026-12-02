open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_Term_TNat of (int)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Value) * (t_Value) | C_Value_VFloat of (float) | C_Value_VNat of (int)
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

# 170 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__8; f_Binder_binderRig = dtb__9; f_Binder_binderSpan = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__11; f_Binder_binderRig = dtb__12; f_Binder_binderSpan = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__14; f_Binder_binderRig = dtb__15; f_Binder_binderSpan = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dPair.f_Pair_first = (v_binderNameOf b); B_dData_dPair.f_Pair_second = (v_binderRigOf b) })

# 183 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__17; B_dData_dPair.f_Pair_second = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 236 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 243 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dPair.f_Pair_first = (C_Term_TGlobal (dtb__19)); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__22; B_dData_dPair.f_Pair_second = dtb__23 }, mc1)))
  | _ -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }
))

# 240 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 260 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 291 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (match dtb__24 with
  | { B_dData_dPair.f_Pair_first = dtb__26; B_dData_dPair.f_Pair_second = dtb__27 } -> (B_dData_dList.C_List__x58__x58_ (dtb__26, (v_termSizeArgTerms dtb__25)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (B_dData_dList.C_List__x58__x58_ (dtb__28, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> ((B_dData_dList.v_append (v_termSizeMaybeTerms (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__29)))) (v_termSizeMaybeTerms (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__29))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__30 with
  | { B_dData_dPair.f_Pair_first = dtb__32; B_dData_dPair.f_Pair_second = dtb__33 } -> (B_dData_dList.C_List__x58__x58_ (dtb__32, (v_termValueArgTerms dtb__31)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 360 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__34 with
  | { B_dData_dPair.f_Pair_first = dtb__36; B_dData_dPair.f_Pair_second = dtb__37 } -> (if (mc0 = dtb__36) then (B_dData_dMaybe.C_Maybe_Just (dtb__37)) else ((v_metaLookupList mc0) dtb__35))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 382 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) })

# 386 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 390 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__38; f_Sols_solsList = dtb__39; f_Sols_solsDepth = dtb__40 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__40)
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__41; f_Sols_solsList = dtb__42; f_Sols_solsDepth = dtb__43 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__41)
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__44; f_Sols_solsList = dtb__45; f_Sols_solsDepth = dtb__46 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__44); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 }, dtb__45)); f_Sols_solsDepth = dtb__46 }
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 475 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__47, dtb__48, dtb__49) -> false
  | C_Term_TBool (dtb__50) -> false
  | C_Term_TStr (dtb__51) -> false
  | C_Term_TInt (dtb__52) -> false
  | C_Term_TCase (dtb__53, dtb__54) -> false
  | C_Term_TRecUpd (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> false
  | C_Term_TProj (dtb__60, dtb__61, dtb__62, dtb__63, dtb__64) -> false
  | C_Term_TRecord (dtb__65, dtb__66) -> false
  | C_Term_TMk (dtb__67, dtb__68) -> false
  | C_Term_TNat (dtb__69) -> false
  | C_Term_TCon (dtb__70, dtb__71) -> false
  | C_Term_TApp (dtb__72, dtb__73, dtb__74) -> false
  | C_Term_TLam (dtb__75, dtb__76, dtb__77, dtb__78, dtb__79) -> false
  | C_Term_TPi (dtb__80, dtb__81, dtb__82, dtb__83, dtb__84) -> false
  | C_Term_TType (dtb__85) -> false
  | C_Term_TMeta (dtb__86) -> false
  | C_Term_TVar (dtb__87, dtb__88, dtb__89) -> false
  | C_Term_TGlobal (dtb__90) -> ((B_dData_dList.v_memName dtb__90) mc0)
  | C_Term_TFloat (dtb__91) -> true
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Core/Term.vuna"
let v_globalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TFloat (dtb__92) -> mc0
  | C_Term_TIf (dtb__93, dtb__94, dtb__95) -> mc0
  | C_Term_TBool (dtb__96) -> mc0
  | C_Term_TStr (dtb__97) -> mc0
  | C_Term_TInt (dtb__98) -> mc0
  | C_Term_TCase (dtb__99, dtb__100) -> mc0
  | C_Term_TRecUpd (dtb__101, dtb__102, dtb__103, dtb__104, dtb__105) -> mc0
  | C_Term_TProj (dtb__106, dtb__107, dtb__108, dtb__109, dtb__110) -> mc0
  | C_Term_TMk (dtb__111, dtb__112) -> mc0
  | C_Term_TNat (dtb__113) -> mc0
  | C_Term_TCon (dtb__114, dtb__115) -> mc0
  | C_Term_TApp (dtb__116, dtb__117, dtb__118) -> mc0
  | C_Term_TLam (dtb__119, dtb__120, dtb__121, dtb__122, dtb__123) -> mc0
  | C_Term_TPi (dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> mc0
  | C_Term_TType (dtb__129) -> mc0
  | C_Term_TMeta (dtb__130) -> mc0
  | C_Term_TVar (dtb__131, dtb__132, dtb__133) -> mc0
  | C_Term_TRecord (dtb__134, dtb__135) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__134, B_dData_dList.C_List_Nil)))
  | C_Term_TGlobal (dtb__136) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__136, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 583 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__137) -> (mc0 = dtb__137)
  | _ -> false
))

# 588 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__138)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> (B_dData_dPair.v_firstOf dtb__139)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__140)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__141) -> (B_dData_dPair.v_firstOf dtb__141)
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (B_dData_dPair.v_secondOf dtb__142)
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamPlain; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = mc1 } }))
))

# 626 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dPair.f_Pair_first = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dPair.f_Pair_second = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> dtb__143
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = C_LamMark_LamLinearClosure; B_dData_dPair.f_Pair_second = tys }))))

# 635 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 638 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 742 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__144) -> (match ((resolve depth) dtb__144) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__145)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__146, dtb__147, dtb__148, dtb__149, dtb__150) -> (C_Term_TPi (dtb__146, dtb__147, dtb__148, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__149), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__150)))
  | C_Term_TLam (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (C_Term_TLam (dtb__151, dtb__152, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__153), dtb__154, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__155)))
  | C_Term_TApp (dtb__156, dtb__157, dtb__158) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__156), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__157), dtb__158))
  | C_Term_TCon (dtb__159, dtb__160) -> (C_Term_TCon (dtb__159, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__160)))
  | C_Term_TMk (dtb__161, dtb__162) -> (C_Term_TMk (dtb__161, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__162)))
  | C_Term_TRecord (dtb__163, dtb__164) -> (C_Term_TRecord (dtb__163, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__164)))
  | C_Term_TProj (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__165), dtb__166, dtb__167, dtb__168, dtb__169))
  | C_Term_TRecUpd (dtb__170, dtb__171, dtb__172, dtb__173, dtb__174) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__170), dtb__171, dtb__172, dtb__173, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__172))) dtb__174)))
  | C_Term_TCase (dtb__175, dtb__176) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__175), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__176)))
  | C_Term_TIf (dtb__177, dtb__178, dtb__179) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__177), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__178), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__179)))
  | C_Term_TInt (dtb__180) -> t
  | C_Term_TNat (dtb__181) -> t
  | C_Term_TStr (dtb__182) -> t
  | C_Term_TBool (dtb__183) -> t
  | C_Term_TFloat (dtb__184) -> t
  | C_Term_TVar (dtb__185, dtb__186, dtb__187) -> t
  | C_Term_TGlobal (dtb__188) -> t
  | C_Term_TType (dtb__189) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 771 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (match dtb__190 with
  | { B_dData_dPair.f_Pair_first = dtb__192; B_dData_dPair.f_Pair_second = dtb__193 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((((v_substMetasFuel mc0) mc1) mc2) dtb__192); B_dData_dPair.f_Pair_second = dtb__193 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__191)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 776 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (let tys = (B_dData_dPair.v_secondOf dtb__194) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf dtb__194); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) (B_dData_dPair.v_firstOf tys)); B_dData_dPair.f_Pair_second = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) (B_dData_dPair.v_secondOf tys)) } })))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 784 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__195; f_CaseAlt_caseAltBinders = dtb__196; f_CaseAlt_caseAltBody = dtb__197 } -> { f_CaseAlt_caseAltName = dtb__195; f_CaseAlt_caseAltBinders = dtb__196; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__196))) dtb__197) }
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 831 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 834 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> (1 + (v_countPis dtb__202))
  | _ -> 0
))

# 854 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__203, dtb__204, dtb__205, dtb__206, dtb__207) -> (1 + (v_countLams dtb__207))
  | _ -> 0
))

# 862 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__208, dtb__209, dtb__210) -> (dtb__209 >= mc0)
  | _ -> false
))

# 877 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__211, dtb__212, dtb__213) -> (dtb__212 < 0)
  | _ -> false
))

# 960 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__214) -> true
  | _ -> false
))

# 964 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__215) -> (B_dData_dMaybe.C_Maybe_Just (dtb__215))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1088 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (match dtb__216 with
  | { B_dData_dPair.f_Pair_first = dtb__218; B_dData_dPair.f_Pair_second = dtb__219 } -> (String.concat "" [" "; dtb__218; (v_showBinders dtb__217)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1095 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (if (dtb__220 = 34) then ("\\\"" ^ (v_showCoreChars dtb__221)) else (if (dtb__220 = 92) then ("\\\\" ^ (v_showCoreChars dtb__221)) else (if (dtb__220 = 10) then ("\\n" ^ (v_showCoreChars dtb__221)) else (if (dtb__220 = 9) then ("\\t" ^ (v_showCoreChars dtb__221)) else (if (dtb__220 = 13) then ("\\r" ^ (v_showCoreChars dtb__221)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__220, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__221)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1092 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 165 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__222; f_Binder_binderRig = dtb__223; f_Binder_binderSpan = dtb__224 } -> dtb__222
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__225; f_Binder_binderRig = dtb__226; f_Binder_binderSpan = dtb__227 } -> dtb__226
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__228; f_Binder_binderRig = dtb__229; f_Binder_binderSpan = dtb__230 } -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__231; f_CaseAlt_caseAltBinders = dtb__232; f_CaseAlt_caseAltBody = dtb__233 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__234; f_CaseAlt_caseAltBinders = dtb__235; f_CaseAlt_caseAltBody = dtb__236 } -> dtb__235
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__237; f_CaseAlt_caseAltBinders = dtb__238; f_CaseAlt_caseAltBody = dtb__239 } -> dtb__239
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__240), (v_termSizeAltTerms dtb__241)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 270 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__242, dtb__243, dtb__244) -> (B_dData_dList.C_List__x58__x58_ (dtb__242, (B_dData_dList.C_List__x58__x58_ (dtb__243, (B_dData_dList.C_List__x58__x58_ (dtb__244, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__245, dtb__246, dtb__247, dtb__248, dtb__249) -> (B_dData_dList.C_List__x58__x58_ (dtb__245, (B_dData_dList.C_List__x58__x58_ (dtb__249, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__250, dtb__251, dtb__252, dtb__253, dtb__254) -> (B_dData_dList.C_List__x58__x58_ (dtb__250, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__255, dtb__256) -> (B_dData_dList.C_List__x58__x58_ (dtb__255, (v_termSizeAltTerms dtb__256)))
  | C_Term_TRecord (dtb__257, dtb__258) -> (v_termSizeArgTerms dtb__258)
  | C_Term_TMk (dtb__259, dtb__260) -> (v_termSizeArgTerms dtb__260)
  | C_Term_TNat (dtb__261) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__262, dtb__263) -> (v_termSizeArgTerms dtb__263)
  | C_Term_TApp (dtb__264, dtb__265, dtb__266) -> (B_dData_dList.C_List__x58__x58_ (dtb__264, (B_dData_dList.C_List__x58__x58_ (dtb__265, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__267, dtb__268, dtb__269, dtb__270, dtb__271) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__269)) (B_dData_dList.C_List__x58__x58_ (dtb__271, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__272, dtb__273, dtb__274, dtb__275, dtb__276) -> (B_dData_dList.C_List__x58__x58_ (dtb__275, (B_dData_dList.C_List__x58__x58_ (dtb__276, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__277) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__278) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__279) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__280) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__281) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__282) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__283) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__284, dtb__285, dtb__286) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__287, dtb__288) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__287)) dtb__288))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 313 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__289, dtb__290, dtb__291) -> (B_dData_dList.C_List__x58__x58_ (dtb__289, (B_dData_dList.C_List__x58__x58_ (dtb__290, (B_dData_dList.C_List__x58__x58_ (dtb__291, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__292, dtb__293, dtb__294, dtb__295, dtb__296) -> (B_dData_dList.C_List__x58__x58_ (dtb__292, (B_dData_dList.C_List__x58__x58_ (dtb__296, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__297, dtb__298, dtb__299, dtb__300, dtb__301) -> (B_dData_dList.C_List__x58__x58_ (dtb__297, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__302, dtb__303) -> (B_dData_dList.C_List__x58__x58_ (dtb__302, ((B_dData_dList.v_map v_caseAltBody) dtb__303)))
  | C_Term_TRecord (dtb__304, dtb__305) -> (v_termValueArgTerms dtb__305)
  | C_Term_TMk (dtb__306, dtb__307) -> (v_termValueArgTerms dtb__307)
  | C_Term_TNat (dtb__308) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__309, dtb__310) -> (v_termValueArgTerms dtb__310)
  | C_Term_TApp (dtb__311, dtb__312, dtb__313) -> (B_dData_dList.C_List__x58__x58_ (dtb__311, (B_dData_dList.C_List__x58__x58_ (dtb__312, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__314, dtb__315, dtb__316, dtb__317, dtb__318) -> (B_dData_dList.C_List__x58__x58_ (dtb__318, B_dData_dList.C_List_Nil))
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

# 338 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 341 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__334, dtb__335) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__334)) dtb__335)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 348 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> (if ((v_termAnyPlain mc0) dtb__336) then true else ((v_termAnyPlainList mc0) dtb__337))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__338) -> (match ((v_solsLookup dtb__338) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__340, dtb__341, dtb__342) -> false
  | C_Term_TGlobal (dtb__343) -> false
  | C_Term_TType (dtb__344) -> false
  | C_Term_TPi (dtb__345, dtb__346, dtb__347, dtb__348, dtb__349) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__348) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__349))
  | C_Term_TLam (dtb__350, dtb__351, dtb__352, dtb__353, dtb__354) -> (let tys = (let nd_uscrut8 = dtb__352 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__355) -> (match dtb__355 with
  | { B_dData_dPair.f_Pair_first = dtb__356; B_dData_dPair.f_Pair_second = dtb__357 } -> (match dtb__357 with
  | { B_dData_dPair.f_Pair_first = dtb__358; B_dData_dPair.f_Pair_second = dtb__359 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__358) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__359))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__354)))
  | C_Term_TApp (dtb__360, dtb__361, dtb__362) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__360) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__361))
  | C_Term_TCon (dtb__363, dtb__364) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__364)
  | C_Term_TNat (dtb__365) -> false
  | C_Term_TMk (dtb__366, dtb__367) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__367)
  | C_Term_TRecord (dtb__368, dtb__369) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__369)
  | C_Term_TProj (dtb__370, dtb__371, dtb__372, dtb__373, dtb__374) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__370)
  | C_Term_TRecUpd (dtb__375, dtb__376, dtb__377, dtb__378, dtb__379) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__375) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__379))
  | C_Term_TCase (dtb__380, dtb__381) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__380) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__381))
  | C_Term_TInt (dtb__382) -> false
  | C_Term_TStr (dtb__383) -> false
  | C_Term_TFloat (dtb__384) -> false
  | C_Term_TBool (dtb__385) -> false
  | C_Term_TIf (dtb__386, dtb__387, dtb__388) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__386) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__387)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__388))
  | _ -> failwith "DT: impossible branch"
)))
# 448 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__389)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 452 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (match dtb__390 with
  | { B_dData_dPair.f_Pair_first = dtb__392; B_dData_dPair.f_Pair_second = dtb__393 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__392) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__391))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 461 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__394)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__395))
  | _ -> failwith "DT: impossible branch"
)))

# 409 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 472 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 496 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 530 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 533 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__396) -> false
  | C_Term_TIf (dtb__397, dtb__398, dtb__399) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__397) then true else (((v_termAnyScoped mc0) mc1) dtb__398)) then true else (((v_termAnyScoped mc0) mc1) dtb__399))
  | C_Term_TBool (dtb__400) -> false
  | C_Term_TStr (dtb__401) -> false
  | C_Term_TInt (dtb__402) -> false
  | C_Term_TCase (dtb__403, dtb__404) -> (if (((v_termAnyScoped mc0) mc1) dtb__403) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__404))
  | C_Term_TRecUpd (dtb__405, dtb__406, dtb__407, dtb__408, dtb__409) -> (if (((v_termAnyScoped mc0) mc1) dtb__405) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__407))) dtb__409))
  | C_Term_TProj (dtb__410, dtb__411, dtb__412, dtb__413, dtb__414) -> (((v_termAnyScoped mc0) mc1) dtb__410)
  | C_Term_TRecord (dtb__415, dtb__416) -> (((v_termAnyScopedArgs mc0) mc1) dtb__416)
  | C_Term_TMk (dtb__417, dtb__418) -> (((v_termAnyScopedArgs mc0) mc1) dtb__418)
  | C_Term_TNat (dtb__419) -> false
  | C_Term_TCon (dtb__420, dtb__421) -> (((v_termAnyScopedArgs mc0) mc1) dtb__421)
  | C_Term_TApp (dtb__422, dtb__423, dtb__424) -> (if (((v_termAnyScoped mc0) mc1) dtb__422) then true else (((v_termAnyScoped mc0) mc1) dtb__423))
  | C_Term_TLam (dtb__425, dtb__426, dtb__427, dtb__428, dtb__429) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__427) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__429))
  | C_Term_TPi (dtb__430, dtb__431, dtb__432, dtb__433, dtb__434) -> (if (((v_termAnyScoped mc0) mc1) dtb__433) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__434))
  | C_Term_TType (dtb__435) -> false
  | C_Term_TGlobal (dtb__436) -> false
  | C_Term_TMeta (dtb__437) -> false
  | C_Term_TVar (dtb__438, dtb__439, dtb__440) -> false
  | _ -> failwith "DT: impossible branch"
))
# 559 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, (t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__441) -> (if (((v_termAnyScopedMaybe mc0) mc1) (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__441))) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__441))))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 565 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__442) -> (((v_termAnyScoped mc0) mc1) dtb__442)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 569 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__443, dtb__444) -> (match dtb__443 with
  | { B_dData_dPair.f_Pair_first = dtb__445; B_dData_dPair.f_Pair_second = dtb__446 } -> (if (((v_termAnyScoped mc0) mc1) dtb__445) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__444))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 574 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__447, dtb__448) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__447)))) (v_caseAltBody dtb__447)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__448))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 654 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__449, dtb__450) -> (match mc2 with
  | C_Term_TFloat (dtb__451) -> (C_Term_TFloat (dtb__451))
  | C_Term_TIf (dtb__452, dtb__453, dtb__454) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__452), (((v_mapTermScoped mc0) mc1) dtb__453), (((v_mapTermScoped mc0) mc1) dtb__454)))
  | C_Term_TBool (dtb__455) -> (C_Term_TBool (dtb__455))
  | C_Term_TStr (dtb__456) -> (C_Term_TStr (dtb__456))
  | C_Term_TInt (dtb__457) -> (C_Term_TInt (dtb__457))
  | C_Term_TCase (dtb__458, dtb__459) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__458), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__459)))
  | C_Term_TRecUpd (dtb__460, dtb__461, dtb__462, dtb__463, dtb__464) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__460), dtb__461, dtb__462, dtb__463, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__462))) dtb__464)))
  | C_Term_TProj (dtb__465, dtb__466, dtb__467, dtb__468, dtb__469) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__465), dtb__466, dtb__467, dtb__468, dtb__469))
  | C_Term_TRecord (dtb__470, dtb__471) -> (C_Term_TRecord (dtb__470, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__471)))
  | C_Term_TMk (dtb__472, dtb__473) -> (C_Term_TMk (dtb__472, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__473)))
  | C_Term_TNat (dtb__474) -> (C_Term_TNat (dtb__474))
  | C_Term_TCon (dtb__475, dtb__476) -> (C_Term_TCon (dtb__475, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__476)))
  | C_Term_TApp (dtb__477, dtb__478, dtb__479) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__477), (((v_mapTermScoped mc0) mc1) dtb__478), dtb__479))
  | C_Term_TLam (dtb__480, dtb__481, dtb__482, dtb__483, dtb__484) -> (let slot2 = (let nd_uscrut10 = dtb__482 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__485) -> (match dtb__485 with
  | { B_dData_dPair.f_Pair_first = dtb__486; B_dData_dPair.f_Pair_second = dtb__487 } -> (match dtb__487 with
  | { B_dData_dPair.f_Pair_first = dtb__488; B_dData_dPair.f_Pair_second = dtb__489 } -> (let bt2 = (match dtb__488 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__491) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__491)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__489 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__490)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__486; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__480, dtb__481, slot2, dtb__483, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__484))))
  | C_Term_TPi (dtb__492, dtb__493, dtb__494, dtb__495, dtb__496) -> (C_Term_TPi (dtb__492, dtb__493, dtb__494, (((v_mapTermScoped mc0) mc1) dtb__495), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__496)))
  | C_Term_TType (dtb__497) -> (C_Term_TType (dtb__497))
  | C_Term_TGlobal (dtb__498) -> (C_Term_TGlobal (dtb__498))
  | C_Term_TMeta (dtb__499) -> (C_Term_TMeta (dtb__499))
  | C_Term_TVar (dtb__500, dtb__501, dtb__502) -> (if (dtb__501 = (dtb__449 + mc1)) then dtb__450 else (C_Term_TVar (dtb__500, dtb__501, dtb__502)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__503) -> (match mc2 with
  | C_Term_TFloat (dtb__504) -> (C_Term_TFloat (dtb__504))
  | C_Term_TIf (dtb__505, dtb__506, dtb__507) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__505), (((v_mapTermScoped mc0) mc1) dtb__506), (((v_mapTermScoped mc0) mc1) dtb__507)))
  | C_Term_TBool (dtb__508) -> (C_Term_TBool (dtb__508))
  | C_Term_TStr (dtb__509) -> (C_Term_TStr (dtb__509))
  | C_Term_TInt (dtb__510) -> (C_Term_TInt (dtb__510))
  | C_Term_TCase (dtb__511, dtb__512) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__511), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__512)))
  | C_Term_TRecUpd (dtb__513, dtb__514, dtb__515, dtb__516, dtb__517) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__513), dtb__514, dtb__515, dtb__516, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__515))) dtb__517)))
  | C_Term_TProj (dtb__518, dtb__519, dtb__520, dtb__521, dtb__522) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__518), dtb__519, dtb__520, dtb__521, dtb__522))
  | C_Term_TRecord (dtb__523, dtb__524) -> (C_Term_TRecord (dtb__523, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__524)))
  | C_Term_TMk (dtb__525, dtb__526) -> (C_Term_TMk (dtb__525, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__526)))
  | C_Term_TNat (dtb__527) -> (C_Term_TNat (dtb__527))
  | C_Term_TCon (dtb__528, dtb__529) -> (C_Term_TCon (dtb__528, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (((v_mapTermScoped mc0) mc1) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__529)))
  | C_Term_TApp (dtb__530, dtb__531, dtb__532) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__530), (((v_mapTermScoped mc0) mc1) dtb__531), dtb__532))
  | C_Term_TLam (dtb__533, dtb__534, dtb__535, dtb__536, dtb__537) -> (let slot2 = (let nd_uscrut9 = dtb__535 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__538) -> (match dtb__538 with
  | { B_dData_dPair.f_Pair_first = dtb__539; B_dData_dPair.f_Pair_second = dtb__540 } -> (match dtb__540 with
  | { B_dData_dPair.f_Pair_first = dtb__541; B_dData_dPair.f_Pair_second = dtb__542 } -> (let bt2 = (match dtb__541 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__544)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__542 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__543)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__539; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__533, dtb__534, slot2, dtb__536, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__537))))
  | C_Term_TPi (dtb__545, dtb__546, dtb__547, dtb__548, dtb__549) -> (C_Term_TPi (dtb__545, dtb__546, dtb__547, (((v_mapTermScoped mc0) mc1) dtb__548), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__549)))
  | C_Term_TType (dtb__550) -> (C_Term_TType (dtb__550))
  | C_Term_TGlobal (dtb__551) -> (C_Term_TGlobal (dtb__551))
  | C_Term_TMeta (dtb__552) -> (C_Term_TMeta (dtb__552))
  | C_Term_TVar (dtb__553, dtb__554, dtb__555) -> (if (dtb__554 >= mc1) then (C_Term_TVar (dtb__553, (dtb__554 + dtb__503), dtb__555)) else (C_Term_TVar (dtb__553, dtb__554, dtb__555)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 713 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 789 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 799 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 723 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 720 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 810 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__556, dtb__557, dtb__558, dtb__559, dtb__560) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__556, dtb__557, dtb__558, dtb__559, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__560))))) else (C_Term_TPi (dtb__556, dtb__557, dtb__558, dtb__559, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__560))))
  | _ -> mc4
))

# 804 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 822 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__561, dtb__562, dtb__563, dtb__564, dtb__565) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__561, dtb__562, dtb__563, dtb__564, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__565))))) else (C_Term_TPi (dtb__561, dtb__562, dtb__563, dtb__564, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__565))))
  | _ -> mc5
))

# 819 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 846 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__566, dtb__567, dtb__568, dtb__569, dtb__570) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__566, dtb__567, dtb__568, dtb__569, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__570))))) else (C_Term_TLam (dtb__566, dtb__567, dtb__568, dtb__569, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__570))))
  | _ -> mc3
))

# 843 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 859 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 867 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 874 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 881 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__571, dtb__572) -> (match dtb__571 with
  | { B_dData_dPair.f_Pair_first = dtb__573; B_dData_dPair.f_Pair_second = dtb__574 } -> (if (v_hasNegativeVar dtb__573) then true else (v_anyNegativeVarArgs dtb__572))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 885 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__575, dtb__576) -> (if (v_hasNegativeVar (v_caseAltBody dtb__575)) then true else (v_anyNegativeVarAlts dtb__576))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1010 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__577, dtb__578, dtb__579) -> (String.concat "" ["if "; (v_showTerm dtb__577); " then "; (v_showTerm dtb__578); " else "; (v_showTerm dtb__579)])
  | C_Term_TBool (dtb__580) -> (if dtb__580 then "True" else "False")
  | C_Term_TFloat (dtb__581) -> dtb__581
  | C_Term_TStr (dtb__582) -> (v_showCoreString dtb__582)
  | C_Term_TNat (dtb__583) -> (string_of_int dtb__583)
  | C_Term_TInt (dtb__584) -> (string_of_int dtb__584)
  | C_Term_TCase (dtb__585, dtb__586) -> (String.concat "" ["case "; (v_showTerm dtb__585); " of "; (v_showCoreAlts dtb__586)])
  | C_Term_TRecUpd (dtb__587, dtb__588, dtb__589, dtb__590, dtb__591) -> (String.concat "" [(v_showTerm dtb__587); " with "; dtb__588; " "; (v_showTerm dtb__591)])
  | C_Term_TProj (dtb__592, dtb__593, dtb__594, dtb__595, dtb__596) -> (String.concat "" [(v_showTerm dtb__592); "."; dtb__593; "#"; (string_of_int dtb__596)])
  | C_Term_TRecord (dtb__597, dtb__598) -> ((v_recordAppShow dtb__597) dtb__598)
  | C_Term_TMk (dtb__599, dtb__600) -> (String.concat "" ["("; dtb__599; (v_showArgTerms dtb__600); ")"])
  | C_Term_TCon (dtb__601, dtb__602) -> (String.concat "" ["("; dtb__601; (v_showArgTerms dtb__602); ")"])
  | C_Term_TApp (dtb__603, dtb__604, dtb__605) -> (String.concat "" ["("; (v_showTerm dtb__603); " "; (v_showTerm dtb__604); ")"])
  | C_Term_TLam (dtb__606, dtb__607, dtb__608, dtb__609, dtb__610) -> (String.concat "" ["\\"; dtb__606; " => "; (v_showTerm dtb__610)])
  | C_Term_TPi (dtb__611, dtb__612, dtb__613, dtb__614, dtb__615) -> (if (dtb__611 = "_") then (String.concat "" [(v_showTerm dtb__614); " -> "; (v_showTerm dtb__615)]) else (if dtb__612 then (String.concat "" ["{"; dtb__611; " : "; (v_showTerm dtb__614); "} -> "; (v_showTerm dtb__615)]) else (String.concat "" ["("; dtb__611; " : "; (v_showTerm dtb__614); ") -> "; (v_showTerm dtb__615)])))
  | C_Term_TType (dtb__616) -> (if ((v_levelToInt dtb__616) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__616))))
  | C_Term_TGlobal (dtb__617) -> dtb__617
  | C_Term_TMeta (dtb__618) -> ("?" ^ (string_of_int dtb__618))
  | C_Term_TVar (dtb__619, dtb__620, dtb__621) -> dtb__619
  | _ -> failwith "DT: impossible branch"
))
# 1068 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (match dtb__622 with
  | { B_dData_dPair.f_Pair_first = dtb__624; B_dData_dPair.f_Pair_second = dtb__625 } -> (String.concat "" [" "; (v_showTerm dtb__624); (v_showArgTerms dtb__623)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1073 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__626, dtb__627) -> (match dtb__626 with
  | { B_dData_dPair.f_Pair_first = dtb__628; B_dData_dPair.f_Pair_second = dtb__629 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__628); ")"])) dtb__627)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1083 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__630, dtb__631) -> (String.concat "" [(v_caseAltName dtb__630); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__630))); " => "; (v_showTerm (v_caseAltBody dtb__630)); " | "; (v_showCoreAlts dtb__631)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1043 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1052 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__632, dtb__633) -> ((v_showSigAppText dtb__632) dtb__633)
  | C_Term_TCon (dtb__634, dtb__635) -> (match dtb__635 with
  | B_dData_dList.C_List_Nil -> dtb__634
  | _ -> (String.concat "" ["("; dtb__634; (v_showSigArgs dtb__635); ")"])
)
  | C_Term_TApp (dtb__636, dtb__637, dtb__638) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__636); " "; (v_showSigParenIfPi dtb__637); ")"])
  | C_Term_TPi (dtb__639, dtb__640, dtb__641, dtb__642, dtb__643) -> ((((v_showPiSig dtb__639) dtb__640) dtb__642) dtb__643)
  | _ -> (v_showTerm mc0)
))
# 1060 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__644, dtb__645, dtb__646, dtb__647, dtb__648) -> (String.concat "" ["("; ((((v_showPiSig dtb__644) dtb__645) dtb__647) dtb__648); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1064 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__649, dtb__650) -> (match dtb__649 with
  | { B_dData_dPair.f_Pair_first = dtb__651; B_dData_dPair.f_Pair_second = dtb__652 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__651); (v_showSigArgs dtb__650)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1078 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__653, dtb__654) -> (match dtb__653 with
  | { B_dData_dPair.f_Pair_first = dtb__655; B_dData_dPair.f_Pair_second = dtb__656 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__655); ")"])) dtb__654)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__657; f_Closure_closureBody = dtb__658 } -> dtb__657
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__659; f_Closure_closureBody = dtb__660 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__661; f_VCaseAlt_vCaseAltBinders = dtb__662; f_VCaseAlt_vCaseAltClosure = dtb__663 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__664; f_VCaseAlt_vCaseAltBinders = dtb__665; f_VCaseAlt_vCaseAltClosure = dtb__666 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__667; f_VCaseAlt_vCaseAltBinders = dtb__668; f_VCaseAlt_vCaseAltClosure = dtb__669 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 894 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__670, dtb__671) -> (match ((v_solsLookup dtb__670) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__672) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__672)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__673) -> (match dtb__673 with
  | C_Neutral_NVar (dtb__674, dtb__675, dtb__676) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__676)
  | C_Neutral_NGlobal (dtb__677, dtb__678) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__678)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__679, dtb__680, dtb__681, dtb__682, dtb__683) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__682) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__683))
  | C_Value_VLam (dtb__684, dtb__685, dtb__686) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__686)
  | C_Value_VCon (dtb__687, dtb__688) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__688)
  | C_Value_VNat (dtb__689) -> false
  | C_Value_VApp (dtb__690, dtb__691) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__690) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__691))
  | C_Value_VCase (dtb__692, dtb__693) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__692) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__693))
  | C_Value_VProj (dtb__694, dtb__695, dtb__696, dtb__697, dtb__698) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__694)
  | C_Value_VIf (dtb__699, dtb__700, dtb__701) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__699) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__700)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__701))
  | C_Value_VType (dtb__702) -> false
  | C_Value_VInt (dtb__703) -> false
  | C_Value_VStr (dtb__704) -> false
  | C_Value_VBool (dtb__705) -> false
  | C_Value_VFloat (dtb__706) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 927 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__707, dtb__708) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__707) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__708))
  | _ -> failwith "DT: impossible branch"
)))
# 936 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__709, dtb__710) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__709)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__710))
  | _ -> failwith "DT: impossible branch"
)))
# 948 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__711; f_Closure_closureBody = dtb__712 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__711) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__712))
  | _ -> failwith "DT: impossible branch"
)))

# 891 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 924 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 945 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 972 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__713) -> false
  | C_Value_VFloat (dtb__714) -> false
  | C_Value_VStr (dtb__715) -> false
  | C_Value_VNat (dtb__716) -> false
  | C_Value_VInt (dtb__717) -> false
  | C_Value_VType (dtb__718) -> false
  | C_Value_VIf (dtb__719, dtb__720, dtb__721) -> (if (if (((v_levelEscapes mc0) mc1) dtb__719) then true else (((v_levelEscapes mc0) mc1) dtb__720)) then true else (((v_levelEscapes mc0) mc1) dtb__721))
  | C_Value_VProj (dtb__722, dtb__723, dtb__724, dtb__725, dtb__726) -> (((v_levelEscapes mc0) mc1) dtb__722)
  | C_Value_VCase (dtb__727, dtb__728) -> (if (((v_levelEscapes mc0) mc1) dtb__727) then true else ((v_levelEscapesAlts mc0) dtb__728))
  | C_Value_VApp (dtb__729, dtb__730) -> (if (((v_levelEscapes mc0) mc1) dtb__729) then true else (((v_levelEscapes mc0) mc1) dtb__730))
  | C_Value_VCon (dtb__731, dtb__732) -> ((v_levelEscapesList mc0) dtb__732)
  | C_Value_VMeta (dtb__733, dtb__734) -> ((v_levelEscapesList mc0) dtb__734)
  | C_Value_VLam (dtb__735, dtb__736, dtb__737) -> ((v_levelEscapesClo mc0) dtb__737)
  | C_Value_VPi (dtb__738, dtb__739, dtb__740, dtb__741, dtb__742) -> (if (((v_levelEscapes mc0) mc1) dtb__741) then true else ((v_levelEscapesClo mc0) dtb__742))
  | C_Value_VNeutral (dtb__743) -> (match dtb__743 with
  | C_Neutral_NVar (dtb__744, dtb__745, dtb__746) -> (if (dtb__745 >= mc0) then true else ((v_levelEscapesList mc0) dtb__746))
  | C_Neutral_NGlobal (dtb__747, dtb__748) -> ((v_levelEscapesList mc0) dtb__748)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 996 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__749, dtb__750) -> (if (((v_levelEscapes mc0) 0) dtb__749) then true else ((v_levelEscapesList mc0) dtb__750))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1000 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__751; f_Closure_closureBody = dtb__752 } -> ((v_levelEscapesList mc0) dtb__751)
  | _ -> failwith "DT: impossible branch"
))
# 1005 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__753, dtb__754) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__753)) then true else ((v_levelEscapesAlts mc0) dtb__754))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__755; f_Sols_solsList = dtb__756; f_Sols_solsDepth = dtb__757 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__758; f_Sols_solsList = dtb__759; f_Sols_solsDepth = dtb__760 } -> dtb__759
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__761; f_Sols_solsList = dtb__762; f_Sols_solsDepth = dtb__763 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))
