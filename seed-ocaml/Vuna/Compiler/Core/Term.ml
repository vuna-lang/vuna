open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_ArgRigs = { f_ArgRigs_argRigsFor : (string) -> t_Rig B_dData_dList.t_List }
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) * (Base_dSource.t_Span) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TNat of (int)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Closure) * (t_Closure) | C_Value_VFloat of (float) | C_Value_VNat of (int)
and t_VCaseAlt = { f_VCaseAlt_vCaseAltName : string; f_VCaseAlt_vCaseAltBinders : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_VCaseAlt_vCaseAltClosure : t_Closure }
and t_Sols = { f_Sols_solsTbl : (int, t_Value) B_dContainer_dHashMap.t_HashMap; f_Sols_solsList : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Sols_solsDepth : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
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

# 100 "Vuna/Compiler/Core/Term.vuna"
let v_noArgRigs = { f_ArgRigs_argRigsFor = (fun (_ug : string) -> B_dData_dList.C_List_Nil) }

# 110 "Vuna/Compiler/Core/Term.vuna"
let v_levelToInt = (fun (mc0 : t_Level) -> (let dtb__0 = mc0 in dtb__0))

# 113 "Vuna/Compiler/Core/Term.vuna"
let v_levelZero = 0

# 116 "Vuna/Compiler/Core/Term.vuna"
let v_levelSucc = (fun (mc0 : t_Level) -> (let dtb__1 = mc0 in (dtb__1 + 1)))

# 119 "Vuna/Compiler/Core/Term.vuna"
let v_levelMax = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__2 = mc0 in (let dtb__3 = mc1 in (if (dtb__2 >= dtb__3) then dtb__2 else dtb__3))))

# 123 "Vuna/Compiler/Core/Term.vuna"
let v_levelOfInt = (fun (n : int) -> n)

# 126 "Vuna/Compiler/Core/Term.vuna"
let v_levelEq = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__4 = mc0 in (let dtb__5 = mc1 in (dtb__4 = dtb__5))))

# 129 "Vuna/Compiler/Core/Term.vuna"
let v_levelLt = (fun (mc0 : t_Level) (mc1 : t_Level) -> (let dtb__6 = mc0 in (let dtb__7 = mc1 in (dtb__6 < dtb__7))))

# 181 "Vuna/Compiler/Core/Term.vuna"
let v_binderNameOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__8; f_Binder_binderRig = dtb__9; f_Binder_binderSpan = dtb__10 } -> dtb__8
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Core/Term.vuna"
let v_binderRigOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__11; f_Binder_binderRig = dtb__12; f_Binder_binderSpan = dtb__13 } -> dtb__12
  | _ -> failwith "DT: impossible branch"
))

# 187 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpanOf = (fun (mc0 : t_Binder) -> (match mc0 with
  | { f_Binder_binderName = dtb__14; f_Binder_binderRig = dtb__15; f_Binder_binderSpan = dtb__16 } -> dtb__16
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Core/Term.vuna"
let v_binderPair = (fun (b : t_Binder) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_binderNameOf b); B_dData_dTuple.f_Tuple2_t2_u1 = (v_binderRigOf b) })

# 194 "Vuna/Compiler/Core/Term.vuna"
let v_binderPairs = (fun (bs : t_Binder B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderPair) bs))

# 198 "Vuna/Compiler/Core/Term.vuna"
let v_binderOfPair = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__18 } -> { f_Binder_binderName = dtb__17; f_Binder_binderRig = dtb__18; f_Binder_binderSpan = Base_dSource.v_spanEmpty }
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Compiler/Core/Term.vuna"
let v_bindersOfPairs = (fun (ps : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map v_binderOfPair) ps))

# 249 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 256 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (C_Term_TGlobal (dtb__19)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23, dtb__24) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 253 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 262 "Vuna/Compiler/Core/Term.vuna"
let rec v_spineOfType = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TGlobal (dtb__25) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | C_Term_TRecord (dtb__26, dtb__27) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__27) }
  | C_Term_TApp (dtb__28, dtb__29, dtb__30, dtb__31) -> (match (v_spineOfType dtb__28) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__33 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__33) (B_dData_dList.C_List__x58__x58_ (dtb__29, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 271 "Vuna/Compiler/Core/Term.vuna"
let rec v_resultSpine = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (v_resultSpine dtb__38)
  | _ -> (v_spineOfType mc0)
))

# 287 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 318 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> (B_dData_dList.C_List__x58__x58_ (dtb__41, (v_termSizeArgTerms dtb__40)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (B_dData_dList.C_List__x58__x58_ (dtb__43, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (match dtb__44 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__45; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__46; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__47 } -> ((B_dData_dList.v_append (v_termSizeMaybeTerms dtb__46)) (v_termSizeMaybeTerms dtb__47))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Core/Term.vuna"
let v_collectChildren = (fun (mc0 : (bool, t_Term B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (mc1 : t_Term) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__48; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } -> (if dtb__48 then { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__49 } else { B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (mc1, dtb__49)) })
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 397 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__52; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 } -> (if (mc0 = dtb__52) then (B_dData_dMaybe.C_Maybe_Just (dtb__53)) else ((v_metaLookupList mc0) dtb__51))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = B_dData_dList.C_List_Nil }

# 429 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = B_dData_dList.C_List_Nil })

# 433 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (d : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 442 "Vuna/Compiler/Core/Term.vuna"
let rec v_depthInRuns = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__56; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__57 } -> (if (dtb__56 <= mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__57)) else ((v_depthInRuns mc0) dtb__55))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__58; f_Sols_solsList = dtb__59; f_Sols_solsDepth = dtb__60 } -> ((v_depthInRuns mc0) dtb__60)
  | _ -> failwith "DT: impossible branch"
))

# 448 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__61; f_Sols_solsList = dtb__62; f_Sols_solsDepth = dtb__63 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__61)
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__64; f_Sols_solsList = dtb__65; f_Sols_solsDepth = dtb__66 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__64); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__65)); f_Sols_solsDepth = dtb__66 }
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 528 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__67, dtb__68, dtb__69) -> false
  | C_Term_TBool (dtb__70) -> false
  | C_Term_TStr (dtb__71) -> false
  | C_Term_TInt (dtb__72) -> false
  | C_Term_TCase (dtb__73, dtb__74) -> false
  | C_Term_TRecUpd (dtb__75, dtb__76, dtb__77, dtb__78, dtb__79) -> false
  | C_Term_TProj (dtb__80, dtb__81, dtb__82, dtb__83, dtb__84) -> false
  | C_Term_TRecord (dtb__85, dtb__86) -> false
  | C_Term_TMk (dtb__87, dtb__88) -> false
  | C_Term_TNat (dtb__89) -> false
  | C_Term_TCon (dtb__90, dtb__91) -> false
  | C_Term_TApp (dtb__92, dtb__93, dtb__94, dtb__95) -> false
  | C_Term_TLam (dtb__96, dtb__97, dtb__98, dtb__99, dtb__100) -> false
  | C_Term_TPi (dtb__101, dtb__102, dtb__103, dtb__104, dtb__105) -> false
  | C_Term_TType (dtb__106) -> false
  | C_Term_TMeta (dtb__107) -> false
  | C_Term_TVar (dtb__108, dtb__109, dtb__110) -> false
  | C_Term_TGlobal (dtb__111) -> ((B_dData_dList.v_memName dtb__111) mc0)
  | C_Term_TFloat (dtb__112) -> true
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TRecord (dtb__113, dtb__114) -> (B_dData_dList.C_List__x58__x58_ (dtb__113, mc0))
  | C_Term_TGlobal (dtb__115) -> (B_dData_dList.C_List__x58__x58_ (dtb__115, mc0))
  | _ -> mc0
))

# 558 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 621 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__116) -> (mc0 = dtb__116)
  | _ -> false
))

# 626 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__117)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (match dtb__118 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__119; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__120; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__121 } -> dtb__119
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> (match dtb__122 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__123; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__124; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__125 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__125 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 648 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (B_dData_dTuple_dOps.v_firstOf dtb__126)
  | _ -> failwith "DT: impossible branch"
))

# 654 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (B_dData_dTuple_dOps.v_secondOf dtb__127)
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
))

# 664 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> dtb__128
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamLinearClosure; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf tys); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf tys) }))))

# 673 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 676 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 780 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__129) -> (match ((resolve depth) dtb__129) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__130)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__131, dtb__132, dtb__133, dtb__134, dtb__135) -> (C_Term_TPi (dtb__131, dtb__132, dtb__133, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__134), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__135)))
  | C_Term_TLam (dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> (C_Term_TLam (dtb__136, dtb__137, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__138), dtb__139, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__140)))
  | C_Term_TApp (dtb__141, dtb__142, dtb__143, dtb__144) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__141), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__142), dtb__143, dtb__144))
  | C_Term_TCon (dtb__145, dtb__146) -> (C_Term_TCon (dtb__145, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__146)))
  | C_Term_TMk (dtb__147, dtb__148) -> (C_Term_TMk (dtb__147, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__148)))
  | C_Term_TRecord (dtb__149, dtb__150) -> (C_Term_TRecord (dtb__149, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__150)))
  | C_Term_TProj (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__151), dtb__152, dtb__153, dtb__154, dtb__155))
  | C_Term_TRecUpd (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__156), dtb__157, dtb__158, dtb__159, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__158))) dtb__160)))
  | C_Term_TCase (dtb__161, dtb__162) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__161), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__162)))
  | C_Term_TIf (dtb__163, dtb__164, dtb__165) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__163), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__164), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__165)))
  | C_Term_TInt (dtb__166) -> t
  | C_Term_TNat (dtb__167) -> t
  | C_Term_TStr (dtb__168) -> t
  | C_Term_TBool (dtb__169) -> t
  | C_Term_TFloat (dtb__170) -> t
  | C_Term_TVar (dtb__171, dtb__172, dtb__173) -> t
  | C_Term_TGlobal (dtb__174) -> t
  | C_Term_TType (dtb__175) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 809 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (match dtb__176 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetasFuel mc0) mc1) mc2) dtb__178); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__177)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 814 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (match dtb__180 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__181; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__182; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__183 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__181; B_dData_dTuple.f_Tuple3_t3_u1 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) dtb__182); B_dData_dTuple.f_Tuple3_t3_u2 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) dtb__183) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 820 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__184; f_CaseAlt_caseAltBinders = dtb__185; f_CaseAlt_caseAltBody = dtb__186 } -> { f_CaseAlt_caseAltName = dtb__184; f_CaseAlt_caseAltBinders = dtb__185; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__185))) dtb__186) }
  | _ -> failwith "DT: impossible branch"
))

# 831 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 867 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 870 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (1 + (v_countPis dtb__191))
  | _ -> 0
))

# 890 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (1 + (v_countLams dtb__196))
  | _ -> 0
))

# 898 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__197, dtb__198, dtb__199) -> (dtb__198 >= mc0)
  | _ -> false
))

# 913 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__200, dtb__201, dtb__202) -> (dtb__201 < 0)
  | _ -> false
))

# 996 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__203) -> true
  | _ -> false
))

# 1000 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__204) -> (B_dData_dMaybe.C_Maybe_Just (dtb__204))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1124 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (match dtb__205 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 } -> (String.concat "" [" "; dtb__207; (v_showBinders dtb__206)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1131 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__209, dtb__210) -> (if (dtb__209 = 34) then ("\\\"" ^ (v_showCoreChars dtb__210)) else (if (dtb__209 = 92) then ("\\\\" ^ (v_showCoreChars dtb__210)) else (if (dtb__209 = 10) then ("\\n" ^ (v_showCoreChars dtb__210)) else (if (dtb__209 = 9) then ("\\t" ^ (v_showCoreChars dtb__210)) else (if (dtb__209 = 13) then ("\\r" ^ (v_showCoreChars dtb__210)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__209, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__210)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1128 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 97 "Vuna/Compiler/Core/Term.vuna"
let v_argRigsFor = (fun p -> (match p with
  | { f_ArgRigs_argRigsFor = dtb__211 } -> dtb__211
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__212; f_Binder_binderRig = dtb__213; f_Binder_binderSpan = dtb__214 } -> dtb__212
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__215; f_Binder_binderRig = dtb__216; f_Binder_binderSpan = dtb__217 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__218; f_Binder_binderRig = dtb__219; f_Binder_binderSpan = dtb__220 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__221; f_CaseAlt_caseAltBinders = dtb__222; f_CaseAlt_caseAltBody = dtb__223 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__224; f_CaseAlt_caseAltBinders = dtb__225; f_CaseAlt_caseAltBody = dtb__226 } -> dtb__225
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__227; f_CaseAlt_caseAltBinders = dtb__228; f_CaseAlt_caseAltBody = dtb__229 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__230), (v_termSizeAltTerms dtb__231)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__232, dtb__233, dtb__234) -> (B_dData_dList.C_List__x58__x58_ (dtb__232, (B_dData_dList.C_List__x58__x58_ (dtb__233, (B_dData_dList.C_List__x58__x58_ (dtb__234, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__235, dtb__236, dtb__237, dtb__238, dtb__239) -> (B_dData_dList.C_List__x58__x58_ (dtb__235, (B_dData_dList.C_List__x58__x58_ (dtb__239, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__240, dtb__241, dtb__242, dtb__243, dtb__244) -> (B_dData_dList.C_List__x58__x58_ (dtb__240, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__245, dtb__246) -> (B_dData_dList.C_List__x58__x58_ (dtb__245, (v_termSizeAltTerms dtb__246)))
  | C_Term_TRecord (dtb__247, dtb__248) -> (v_termSizeArgTerms dtb__248)
  | C_Term_TMk (dtb__249, dtb__250) -> (v_termSizeArgTerms dtb__250)
  | C_Term_TNat (dtb__251) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__252, dtb__253) -> (v_termSizeArgTerms dtb__253)
  | C_Term_TApp (dtb__254, dtb__255, dtb__256, dtb__257) -> (B_dData_dList.C_List__x58__x58_ (dtb__254, (B_dData_dList.C_List__x58__x58_ (dtb__255, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__258, dtb__259, dtb__260, dtb__261, dtb__262) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__260)) (B_dData_dList.C_List__x58__x58_ (dtb__262, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__263, dtb__264, dtb__265, dtb__266, dtb__267) -> (B_dData_dList.C_List__x58__x58_ (dtb__266, (B_dData_dList.C_List__x58__x58_ (dtb__267, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__268) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__269) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__270) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__271) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__272) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__273) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__274) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__275, dtb__276, dtb__277) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__278)) dtb__279))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 342 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (let acc1 = ((f acc) t) in (match t with
  | C_Term_TVar (dtb__280, dtb__281, dtb__282) -> acc1
  | C_Term_TMeta (dtb__283) -> acc1
  | C_Term_TGlobal (dtb__284) -> acc1
  | C_Term_TType (dtb__285) -> acc1
  | C_Term_TInt (dtb__286) -> acc1
  | C_Term_TStr (dtb__287) -> acc1
  | C_Term_TFloat (dtb__288) -> acc1
  | C_Term_TBool (dtb__289) -> acc1
  | C_Term_TNat (dtb__290) -> acc1
  | C_Term_TPi (dtb__291, dtb__292, dtb__293, dtb__294, dtb__295) -> (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__294)) dtb__295)
  | C_Term_TLam (dtb__296, dtb__297, dtb__298, dtb__299, dtb__300) -> (((v_foldTermPlain f) acc1) dtb__300)
  | C_Term_TApp (dtb__301, dtb__302, dtb__303, dtb__304) -> (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__301)) dtb__302)
  | C_Term_TCon (dtb__305, dtb__306) -> (((v_foldTermArgs f) acc1) dtb__306)
  | C_Term_TMk (dtb__307, dtb__308) -> (((v_foldTermArgs f) acc1) dtb__308)
  | C_Term_TRecord (dtb__309, dtb__310) -> (((v_foldTermArgs f) acc1) dtb__310)
  | C_Term_TCase (dtb__311, dtb__312) -> (((v_foldTermAlts f) (((v_foldTermPlain f) acc1) dtb__311)) dtb__312)
  | C_Term_TProj (dtb__313, dtb__314, dtb__315, dtb__316, dtb__317) -> (((v_foldTermPlain f) acc1) dtb__313)
  | C_Term_TRecUpd (dtb__318, dtb__319, dtb__320, dtb__321, dtb__322) -> (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__318)) dtb__322)
  | C_Term_TIf (dtb__323, dtb__324, dtb__325) -> (((v_foldTermPlain f) (((v_foldTermPlain f) (((v_foldTermPlain f) acc1) dtb__323)) dtb__324)) dtb__325)
  | _ -> failwith "DT: impossible branch"
)))
# 368 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermArgs = (fun mc0 mc1 (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (match dtb__326 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__328; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__329 } -> (((v_foldTermArgs mc0) (((v_foldTermPlain mc0) mc1) dtb__328)) dtb__327)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 373 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermAlts = (fun mc0 mc1 (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__330, dtb__331) -> (((v_foldTermAlts mc0) (((v_foldTermPlain mc0) mc1) (v_caseAltBody dtb__330))) dtb__331)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (t : t_Term) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((v_foldTermPlain v_collectChildren) { B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }) t))))

# 386 "Vuna/Compiler/Core/Term.vuna"
let v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (((v_foldTermPlain (fun (acc : bool) (c : t_Term) -> (if acc then true else (pred c)))) false) t))

# 466 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__332) -> (match ((v_solsLookup dtb__332) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__334, dtb__335, dtb__336) -> false
  | C_Term_TGlobal (dtb__337) -> false
  | C_Term_TType (dtb__338) -> false
  | C_Term_TPi (dtb__339, dtb__340, dtb__341, dtb__342, dtb__343) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__342) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__343))
  | C_Term_TLam (dtb__344, dtb__345, dtb__346, dtb__347, dtb__348) -> (let tys = (let nd_uscrut8 = dtb__346 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (match dtb__349 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__350; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__351; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__352 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__351) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__352))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__348)))
  | C_Term_TApp (dtb__353, dtb__354, dtb__355, dtb__356) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__353) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__354))
  | C_Term_TCon (dtb__357, dtb__358) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__358)
  | C_Term_TNat (dtb__359) -> false
  | C_Term_TMk (dtb__360, dtb__361) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__361)
  | C_Term_TRecord (dtb__362, dtb__363) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__363)
  | C_Term_TProj (dtb__364, dtb__365, dtb__366, dtb__367, dtb__368) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__364)
  | C_Term_TRecUpd (dtb__369, dtb__370, dtb__371, dtb__372, dtb__373) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__369) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__373))
  | C_Term_TCase (dtb__374, dtb__375) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__374) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__375))
  | C_Term_TInt (dtb__376) -> false
  | C_Term_TStr (dtb__377) -> false
  | C_Term_TFloat (dtb__378) -> false
  | C_Term_TBool (dtb__379) -> false
  | C_Term_TIf (dtb__380, dtb__381, dtb__382) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__380) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__381)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__382))
  | _ -> failwith "DT: impossible branch"
)))
# 501 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__383) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__383)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 505 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (match dtb__384 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__386; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__386) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__385))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 514 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__388)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__389))
  | _ -> failwith "DT: impossible branch"
)))

# 462 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 525 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 549 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (B_dData_dList.v_reverse (((v_foldTermPlain v_termGlobalNameAt) B_dData_dList.C_List_Nil) t)))

# 568 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 571 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__390) -> false
  | C_Term_TIf (dtb__391, dtb__392, dtb__393) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__391) then true else (((v_termAnyScoped mc0) mc1) dtb__392)) then true else (((v_termAnyScoped mc0) mc1) dtb__393))
  | C_Term_TBool (dtb__394) -> false
  | C_Term_TStr (dtb__395) -> false
  | C_Term_TInt (dtb__396) -> false
  | C_Term_TCase (dtb__397, dtb__398) -> (if (((v_termAnyScoped mc0) mc1) dtb__397) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__398))
  | C_Term_TRecUpd (dtb__399, dtb__400, dtb__401, dtb__402, dtb__403) -> (if (((v_termAnyScoped mc0) mc1) dtb__399) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__401))) dtb__403))
  | C_Term_TProj (dtb__404, dtb__405, dtb__406, dtb__407, dtb__408) -> (((v_termAnyScoped mc0) mc1) dtb__404)
  | C_Term_TRecord (dtb__409, dtb__410) -> (((v_termAnyScopedArgs mc0) mc1) dtb__410)
  | C_Term_TMk (dtb__411, dtb__412) -> (((v_termAnyScopedArgs mc0) mc1) dtb__412)
  | C_Term_TNat (dtb__413) -> false
  | C_Term_TCon (dtb__414, dtb__415) -> (((v_termAnyScopedArgs mc0) mc1) dtb__415)
  | C_Term_TApp (dtb__416, dtb__417, dtb__418, dtb__419) -> (if (((v_termAnyScoped mc0) mc1) dtb__416) then true else (((v_termAnyScoped mc0) mc1) dtb__417))
  | C_Term_TLam (dtb__420, dtb__421, dtb__422, dtb__423, dtb__424) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__422) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__424))
  | C_Term_TPi (dtb__425, dtb__426, dtb__427, dtb__428, dtb__429) -> (if (((v_termAnyScoped mc0) mc1) dtb__428) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__429))
  | C_Term_TType (dtb__430) -> false
  | C_Term_TGlobal (dtb__431) -> false
  | C_Term_TMeta (dtb__432) -> false
  | C_Term_TVar (dtb__433, dtb__434, dtb__435) -> false
  | _ -> failwith "DT: impossible branch"
))
# 598 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (match dtb__436 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__437; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__438; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__439 } -> (if (((v_termAnyScopedMaybe mc0) mc1) dtb__438) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) dtb__439))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 603 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__440) -> (((v_termAnyScoped mc0) mc1) dtb__440)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 607 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__441, dtb__442) -> (match dtb__441 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__443; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__444 } -> (if (((v_termAnyScoped mc0) mc1) dtb__443) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__442))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 612 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__445, dtb__446) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__445)))) (v_caseAltBody dtb__445)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__446))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 618 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 692 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__447, dtb__448) -> (match mc2 with
  | C_Term_TFloat (dtb__449) -> (C_Term_TFloat (dtb__449))
  | C_Term_TIf (dtb__450, dtb__451, dtb__452) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__450), (((v_mapTermScoped mc0) mc1) dtb__451), (((v_mapTermScoped mc0) mc1) dtb__452)))
  | C_Term_TBool (dtb__453) -> (C_Term_TBool (dtb__453))
  | C_Term_TStr (dtb__454) -> (C_Term_TStr (dtb__454))
  | C_Term_TInt (dtb__455) -> (C_Term_TInt (dtb__455))
  | C_Term_TCase (dtb__456, dtb__457) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__456), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__457)))
  | C_Term_TRecUpd (dtb__458, dtb__459, dtb__460, dtb__461, dtb__462) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__458), dtb__459, dtb__460, dtb__461, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__460))) dtb__462)))
  | C_Term_TProj (dtb__463, dtb__464, dtb__465, dtb__466, dtb__467) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__463), dtb__464, dtb__465, dtb__466, dtb__467))
  | C_Term_TRecord (dtb__468, dtb__469) -> (C_Term_TRecord (dtb__468, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__469)))
  | C_Term_TMk (dtb__470, dtb__471) -> (C_Term_TMk (dtb__470, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__471)))
  | C_Term_TNat (dtb__472) -> (C_Term_TNat (dtb__472))
  | C_Term_TCon (dtb__473, dtb__474) -> (C_Term_TCon (dtb__473, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__474)))
  | C_Term_TApp (dtb__475, dtb__476, dtb__477, dtb__478) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__475), (((v_mapTermScoped mc0) mc1) dtb__476), dtb__477, dtb__478))
  | C_Term_TLam (dtb__479, dtb__480, dtb__481, dtb__482, dtb__483) -> (let slot2 = (let nd_uscrut10 = dtb__481 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__484) -> (match dtb__484 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__485; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__486; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__487 } -> (let bt2 = (match dtb__486 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__489)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__487 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__488) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__488)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__485; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__479, dtb__480, slot2, dtb__482, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__483))))
  | C_Term_TPi (dtb__490, dtb__491, dtb__492, dtb__493, dtb__494) -> (C_Term_TPi (dtb__490, dtb__491, dtb__492, (((v_mapTermScoped mc0) mc1) dtb__493), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__494)))
  | C_Term_TType (dtb__495) -> (C_Term_TType (dtb__495))
  | C_Term_TGlobal (dtb__496) -> (C_Term_TGlobal (dtb__496))
  | C_Term_TMeta (dtb__497) -> (C_Term_TMeta (dtb__497))
  | C_Term_TVar (dtb__498, dtb__499, dtb__500) -> (if (dtb__499 = (dtb__447 + mc1)) then dtb__448 else (C_Term_TVar (dtb__498, dtb__499, dtb__500)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__501) -> (match mc2 with
  | C_Term_TFloat (dtb__502) -> (C_Term_TFloat (dtb__502))
  | C_Term_TIf (dtb__503, dtb__504, dtb__505) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__503), (((v_mapTermScoped mc0) mc1) dtb__504), (((v_mapTermScoped mc0) mc1) dtb__505)))
  | C_Term_TBool (dtb__506) -> (C_Term_TBool (dtb__506))
  | C_Term_TStr (dtb__507) -> (C_Term_TStr (dtb__507))
  | C_Term_TInt (dtb__508) -> (C_Term_TInt (dtb__508))
  | C_Term_TCase (dtb__509, dtb__510) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__509), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__510)))
  | C_Term_TRecUpd (dtb__511, dtb__512, dtb__513, dtb__514, dtb__515) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__511), dtb__512, dtb__513, dtb__514, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__513))) dtb__515)))
  | C_Term_TProj (dtb__516, dtb__517, dtb__518, dtb__519, dtb__520) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__516), dtb__517, dtb__518, dtb__519, dtb__520))
  | C_Term_TRecord (dtb__521, dtb__522) -> (C_Term_TRecord (dtb__521, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__522)))
  | C_Term_TMk (dtb__523, dtb__524) -> (C_Term_TMk (dtb__523, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__524)))
  | C_Term_TNat (dtb__525) -> (C_Term_TNat (dtb__525))
  | C_Term_TCon (dtb__526, dtb__527) -> (C_Term_TCon (dtb__526, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__527)))
  | C_Term_TApp (dtb__528, dtb__529, dtb__530, dtb__531) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__528), (((v_mapTermScoped mc0) mc1) dtb__529), dtb__530, dtb__531))
  | C_Term_TLam (dtb__532, dtb__533, dtb__534, dtb__535, dtb__536) -> (let slot2 = (let nd_uscrut9 = dtb__534 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__537) -> (match dtb__537 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__538; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__539; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__540 } -> (let bt2 = (match dtb__539 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__542) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__542)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__540 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__541) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__541)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__538; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__532, dtb__533, slot2, dtb__535, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__536))))
  | C_Term_TPi (dtb__543, dtb__544, dtb__545, dtb__546, dtb__547) -> (C_Term_TPi (dtb__543, dtb__544, dtb__545, (((v_mapTermScoped mc0) mc1) dtb__546), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__547)))
  | C_Term_TType (dtb__548) -> (C_Term_TType (dtb__548))
  | C_Term_TGlobal (dtb__549) -> (C_Term_TGlobal (dtb__549))
  | C_Term_TMeta (dtb__550) -> (C_Term_TMeta (dtb__550))
  | C_Term_TVar (dtb__551, dtb__552, dtb__553) -> (if (dtb__552 >= mc1) then (C_Term_TVar (dtb__551, (dtb__552 + dtb__501), dtb__553)) else (C_Term_TVar (dtb__551, dtb__552, dtb__553)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 748 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 751 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 825 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 835 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 761 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 758 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 846 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__554, dtb__555, dtb__556, dtb__557, dtb__558) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__554, dtb__555, dtb__556, dtb__557, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__558))))) else (C_Term_TPi (dtb__554, dtb__555, dtb__556, dtb__557, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__558))))
  | _ -> mc4
))

# 840 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 858 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__559, dtb__560, dtb__561, dtb__562, dtb__563) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__559, dtb__560, dtb__561, dtb__562, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__563))))) else (C_Term_TPi (dtb__559, dtb__560, dtb__561, dtb__562, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__563))))
  | _ -> mc5
))

# 855 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 882 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__564, dtb__565, dtb__566, dtb__567, dtb__568) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__564, dtb__565, dtb__566, dtb__567, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__568))))) else (C_Term_TLam (dtb__564, dtb__565, dtb__566, dtb__567, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__568))))
  | _ -> mc3
))

# 879 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 895 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 903 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 910 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 917 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__569, dtb__570) -> (match dtb__569 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__571; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__572 } -> (if (v_hasNegativeVar dtb__571) then true else (v_anyNegativeVarArgs dtb__570))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 921 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__573, dtb__574) -> (if (v_hasNegativeVar (v_caseAltBody dtb__573)) then true else (v_anyNegativeVarAlts dtb__574))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1046 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__575, dtb__576, dtb__577) -> (String.concat "" ["if "; (v_showTerm dtb__575); " then "; (v_showTerm dtb__576); " else "; (v_showTerm dtb__577)])
  | C_Term_TBool (dtb__578) -> (if dtb__578 then "True" else "False")
  | C_Term_TFloat (dtb__579) -> dtb__579
  | C_Term_TStr (dtb__580) -> (v_showCoreString dtb__580)
  | C_Term_TNat (dtb__581) -> (string_of_int dtb__581)
  | C_Term_TInt (dtb__582) -> (string_of_int dtb__582)
  | C_Term_TCase (dtb__583, dtb__584) -> (String.concat "" ["case "; (v_showTerm dtb__583); " of "; (v_showCoreAlts dtb__584)])
  | C_Term_TRecUpd (dtb__585, dtb__586, dtb__587, dtb__588, dtb__589) -> (String.concat "" [(v_showTerm dtb__585); " with "; dtb__586; " "; (v_showTerm dtb__589)])
  | C_Term_TProj (dtb__590, dtb__591, dtb__592, dtb__593, dtb__594) -> (String.concat "" [(v_showTerm dtb__590); "."; dtb__591; "#"; (string_of_int dtb__594)])
  | C_Term_TRecord (dtb__595, dtb__596) -> ((v_recordAppShow dtb__595) dtb__596)
  | C_Term_TMk (dtb__597, dtb__598) -> (String.concat "" ["("; dtb__597; (v_showArgTerms dtb__598); ")"])
  | C_Term_TCon (dtb__599, dtb__600) -> (String.concat "" ["("; dtb__599; (v_showArgTerms dtb__600); ")"])
  | C_Term_TApp (dtb__601, dtb__602, dtb__603, dtb__604) -> (String.concat "" ["("; (v_showTerm dtb__601); " "; (v_showTerm dtb__602); ")"])
  | C_Term_TLam (dtb__605, dtb__606, dtb__607, dtb__608, dtb__609) -> (String.concat "" ["\\"; dtb__605; " => "; (v_showTerm dtb__609)])
  | C_Term_TPi (dtb__610, dtb__611, dtb__612, dtb__613, dtb__614) -> (if (dtb__610 = "_") then (String.concat "" [(v_showTerm dtb__613); " -> "; (v_showTerm dtb__614)]) else (if dtb__611 then (String.concat "" ["{"; dtb__610; " : "; (v_showTerm dtb__613); "} -> "; (v_showTerm dtb__614)]) else (String.concat "" ["("; dtb__610; " : "; (v_showTerm dtb__613); ") -> "; (v_showTerm dtb__614)])))
  | C_Term_TType (dtb__615) -> (if ((v_levelToInt dtb__615) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__615))))
  | C_Term_TGlobal (dtb__616) -> dtb__616
  | C_Term_TMeta (dtb__617) -> ("?" ^ (string_of_int dtb__617))
  | C_Term_TVar (dtb__618, dtb__619, dtb__620) -> dtb__618
  | _ -> failwith "DT: impossible branch"
))
# 1104 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__621, dtb__622) -> (match dtb__621 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__623; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__624 } -> (String.concat "" [" "; (v_showTerm dtb__623); (v_showArgTerms dtb__622)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1109 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__625, dtb__626) -> (match dtb__625 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__627; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__628 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__627); ")"])) dtb__626)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1119 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__629, dtb__630) -> (String.concat "" [(v_caseAltName dtb__629); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__629))); " => "; (v_showTerm (v_caseAltBody dtb__629)); " | "; (v_showCoreAlts dtb__630)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1079 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1088 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__631, dtb__632) -> ((v_showSigAppText dtb__631) dtb__632)
  | C_Term_TCon (dtb__633, dtb__634) -> (match dtb__634 with
  | B_dData_dList.C_List_Nil -> dtb__633
  | _ -> (String.concat "" ["("; dtb__633; (v_showSigArgs dtb__634); ")"])
)
  | C_Term_TApp (dtb__635, dtb__636, dtb__637, dtb__638) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__635); " "; (v_showSigParenIfPi dtb__636); ")"])
  | C_Term_TPi (dtb__639, dtb__640, dtb__641, dtb__642, dtb__643) -> ((((v_showPiSig dtb__639) dtb__640) dtb__642) dtb__643)
  | _ -> (v_showTerm mc0)
))
# 1096 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__644, dtb__645, dtb__646, dtb__647, dtb__648) -> (String.concat "" ["("; ((((v_showPiSig dtb__644) dtb__645) dtb__647) dtb__648); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1100 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__649, dtb__650) -> (match dtb__649 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__651; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__652 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__651); (v_showSigArgs dtb__650)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1114 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__653, dtb__654) -> (match dtb__653 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__655; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__656 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__655); ")"])) dtb__654)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__657; f_Closure_closureBody = dtb__658 } -> dtb__657
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__659; f_Closure_closureBody = dtb__660 } -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__661; f_VCaseAlt_vCaseAltBinders = dtb__662; f_VCaseAlt_vCaseAltClosure = dtb__663 } -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 245 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__664; f_VCaseAlt_vCaseAltBinders = dtb__665; f_VCaseAlt_vCaseAltClosure = dtb__666 } -> dtb__665
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__667; f_VCaseAlt_vCaseAltBinders = dtb__668; f_VCaseAlt_vCaseAltClosure = dtb__669 } -> dtb__669
  | _ -> failwith "DT: impossible branch"
))

# 930 "Vuna/Compiler/Core/Term.vuna"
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
  | C_Value_VIf (dtb__699, dtb__700, dtb__701) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__699) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__700)) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__701))
  | C_Value_VType (dtb__702) -> false
  | C_Value_VInt (dtb__703) -> false
  | C_Value_VStr (dtb__704) -> false
  | C_Value_VBool (dtb__705) -> false
  | C_Value_VFloat (dtb__706) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 963 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__707, dtb__708) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__707) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__708))
  | _ -> failwith "DT: impossible branch"
)))
# 972 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__709, dtb__710) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__709)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__710))
  | _ -> failwith "DT: impossible branch"
)))
# 984 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__711; f_Closure_closureBody = dtb__712 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__711) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__712))
  | _ -> failwith "DT: impossible branch"
)))

# 927 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 960 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 981 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 1008 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__713) -> false
  | C_Value_VFloat (dtb__714) -> false
  | C_Value_VStr (dtb__715) -> false
  | C_Value_VNat (dtb__716) -> false
  | C_Value_VInt (dtb__717) -> false
  | C_Value_VType (dtb__718) -> false
  | C_Value_VIf (dtb__719, dtb__720, dtb__721) -> (if (if (((v_levelEscapes mc0) mc1) dtb__719) then true else ((v_levelEscapesClo mc0) dtb__720)) then true else ((v_levelEscapesClo mc0) dtb__721))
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
# 1032 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__749, dtb__750) -> (if (((v_levelEscapes mc0) 0) dtb__749) then true else ((v_levelEscapesList mc0) dtb__750))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1036 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__751; f_Closure_closureBody = dtb__752 } -> ((v_levelEscapesList mc0) dtb__751)
  | _ -> failwith "DT: impossible branch"
))
# 1041 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__753, dtb__754) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__753)) then true else ((v_levelEscapesAlts mc0) dtb__754))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__755; f_Sols_solsList = dtb__756; f_Sols_solsDepth = dtb__757 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__758; f_Sols_solsList = dtb__759; f_Sols_solsDepth = dtb__760 } -> dtb__759
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__761; f_Sols_solsList = dtb__762; f_Sols_solsDepth = dtb__763 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))
