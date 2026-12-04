open Vuna_runtime
type t_Rig = C_Rig_Rig0 | C_Rig_Rig1 | C_Rig_RigOmega
and t_ArgRigs = { f_ArgRigs_argRigsFor : (string) -> t_Rig B_dData_dList.t_List }
and t_Level = int
and t_Term = C_Term_TVar of (string) * (int) * (Base_dSource.t_Span) | C_Term_TMeta of (int) | C_Term_TGlobal of (string) | C_Term_TType of (t_Level) | C_Term_TPi of (string) * (bool) * (t_Rig) * (t_Term) * (t_Term) | C_Term_TLam of (string) * (t_Rig) * ((t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) * (Base_dSource.t_Span) * (t_Term) | C_Term_TApp of (t_Term) * (t_Term) * (t_Rig) * (Base_dSource.t_Span) | C_Term_TCon of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TMk of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TCase of (t_Term) * (t_CaseAlt B_dData_dList.t_List) | C_Term_TProj of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Term_TRecUpd of (t_Term) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int B_dData_dList.t_List) * (t_Term) | C_Term_TInt of (int) | C_Term_TStr of (string) | C_Term_TBool of (bool) | C_Term_TIf of (t_Term) * (t_Term) * (t_Term) | C_Term_TFloat of (string) | C_Term_TRecord of (string) * ((t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_Term_TNat of (int)
and t_Binder = { f_Binder_binderName : string; f_Binder_binderRig : t_Rig; f_Binder_binderSpan : Base_dSource.t_Span }
and t_CaseAlt = { f_CaseAlt_caseAltName : string; f_CaseAlt_caseAltBinders : t_Binder B_dData_dList.t_List; f_CaseAlt_caseAltBody : t_Term }
and t_Closure = { f_Closure_closureEnv : t_Value B_dData_dList.t_List; f_Closure_closureBody : t_Term }
and t_Neutral = C_Neutral_NVar of (string) * (int) * (t_Value B_dData_dList.t_List) | C_Neutral_NGlobal of (string) * (t_Value B_dData_dList.t_List)
and t_Value = C_Value_VType of (t_Level) | C_Value_VPi of (string) * (bool) * (t_Rig) * (t_Value) * (t_Closure) | C_Value_VLam of (string) * (t_Rig) * (t_Closure) | C_Value_VNeutral of (t_Neutral) | C_Value_VMeta of (int) * (t_Value B_dData_dList.t_List) | C_Value_VApp of (t_Value) * (t_Value) | C_Value_VCon of (string) * (t_Value B_dData_dList.t_List) | C_Value_VCase of (t_Value) * (t_VCaseAlt B_dData_dList.t_List) | C_Value_VProj of (t_Value) * (string) * ((string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) * (int) * (int) | C_Value_VInt of (int) | C_Value_VStr of (string) | C_Value_VBool of (bool) | C_Value_VIf of (t_Value) * (t_Value) * (t_Value) | C_Value_VFloat of (float) | C_Value_VNat of (int)
and t_VCaseAlt = { f_VCaseAlt_vCaseAltName : string; f_VCaseAlt_vCaseAltBinders : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_VCaseAlt_vCaseAltClosure : t_Closure }
and t_Sols = { f_Sols_solsTbl : (int, t_Value) B_dContainer_dHashMap.t_HashMap; f_Sols_solsList : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_Sols_solsDepth : (int, int) B_dContainer_dHashMap.t_HashMap }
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

# 247 "Vuna/Compiler/Core/Term.vuna"
let v_defaultFuel = 512

# 254 "Vuna/Compiler/Core/Term.vuna"
let rec v_flattenTermAppGo = (fun (mc0 : t_Term) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | C_Term_TRecord (dtb__19, dtb__20) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (C_Term_TGlobal (dtb__19)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__20) mc1) }
  | C_Term_TApp (dtb__21, dtb__22, dtb__23, dtb__24) -> ((v_flattenTermAppGo dtb__21) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__22; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__23 }, mc1)))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 251 "Vuna/Compiler/Core/Term.vuna"
let v_flattenTermApp = (fun (t : t_Term) -> ((v_flattenTermAppGo t) B_dData_dList.C_List_Nil))

# 260 "Vuna/Compiler/Core/Term.vuna"
let rec v_spineOfType = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TGlobal (dtb__25) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | C_Term_TRecord (dtb__26, dtb__27) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__26; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__27) }
  | C_Term_TApp (dtb__28, dtb__29, dtb__30, dtb__31) -> (match (v_spineOfType dtb__28) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__33 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__32; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__33) (B_dData_dList.C_List__x58__x58_ (dtb__29, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ""; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
))

# 269 "Vuna/Compiler/Core/Term.vuna"
let rec v_resultSpine = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (v_resultSpine dtb__38)
  | _ -> (v_spineOfType mc0)
))

# 285 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeCap = 1000000

# 316 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__41; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__42 } -> (B_dData_dList.C_List__x58__x58_ (dtb__41, (v_termSizeArgTerms dtb__40)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeMaybeTerms = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (B_dData_dList.C_List__x58__x58_ (dtb__43, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 324 "Vuna/Compiler/Core/Term.vuna"
let v_termSizeSlotTerms = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__44) -> (match dtb__44 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__45; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__46; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__47 } -> ((B_dData_dList.v_append (v_termSizeMaybeTerms dtb__46)) (v_termSizeMaybeTerms dtb__47))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termValueArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (B_dData_dList.C_List__x58__x58_ (dtb__50, (v_termValueArgTerms dtb__49)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Core/Term.vuna"
let v_metaLookup = (fun (i : int) (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) i) t))

# 384 "Vuna/Compiler/Core/Term.vuna"
let rec v_metaLookupList = (fun (mc0 : int) (mc1 : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__52 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (if (mc0 = dtb__54) then (B_dData_dMaybe.C_Maybe_Just (dtb__55)) else ((v_metaLookupList mc0) dtb__53))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Core/Term.vuna"
let v_solsEmpty = { f_Sols_solsTbl = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil); f_Sols_solsList = B_dData_dList.C_List_Nil; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) }

# 412 "Vuna/Compiler/Core/Term.vuna"
let v_solsFromList = (fun (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> { f_Sols_solsTbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) xs) (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil)); f_Sols_solsList = xs; f_Sols_solsDepth = (((B_dContainer_dHashMap.v_fromList B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) B_dData_dList.C_List_Nil) })

# 416 "Vuna/Compiler/Core/Term.vuna"
let v_solsOf = (fun (t : (int, t_Value) B_dContainer_dHashMap.t_HashMap) (xs : (int, t_Value) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (d : (int, int) B_dContainer_dHashMap.t_HashMap) -> { f_Sols_solsTbl = t; f_Sols_solsList = xs; f_Sols_solsDepth = d })

# 420 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepthAt = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__56; f_Sols_solsList = dtb__57; f_Sols_solsDepth = dtb__58 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__58)
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Core/Term.vuna"
let v_solsLookup = (fun (mc0 : int) (mc1 : t_Sols) -> (match mc1 with
  | { f_Sols_solsTbl = dtb__59; f_Sols_solsList = dtb__60; f_Sols_solsDepth = dtb__61 } -> ((((B_dContainer_dHashMap.v_lookup B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) dtb__59)
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Core/Term.vuna"
let v_solsCons = (fun (mc0 : int) (mc1 : t_Value) (mc2 : t_Sols) -> (match mc2 with
  | { f_Sols_solsTbl = dtb__62; f_Sols_solsList = dtb__63; f_Sols_solsDepth = dtb__64 } -> { f_Sols_solsTbl = (((((B_dContainer_dHashMap.v_insert B_dData_dInt.v_Hashable_u6a959e8f52297980_uInt) B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt) mc0) mc1) dtb__62); f_Sols_solsList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__63)); f_Sols_solsDepth = dtb__64 }
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Core/Term.vuna"
let v_metaScanBound = 262144

# 505 "Vuna/Compiler/Core/Term.vuna"
let v_usesFloatAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TIf (dtb__65, dtb__66, dtb__67) -> false
  | C_Term_TBool (dtb__68) -> false
  | C_Term_TStr (dtb__69) -> false
  | C_Term_TInt (dtb__70) -> false
  | C_Term_TCase (dtb__71, dtb__72) -> false
  | C_Term_TRecUpd (dtb__73, dtb__74, dtb__75, dtb__76, dtb__77) -> false
  | C_Term_TProj (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> false
  | C_Term_TRecord (dtb__83, dtb__84) -> false
  | C_Term_TMk (dtb__85, dtb__86) -> false
  | C_Term_TNat (dtb__87) -> false
  | C_Term_TCon (dtb__88, dtb__89) -> false
  | C_Term_TApp (dtb__90, dtb__91, dtb__92, dtb__93) -> false
  | C_Term_TLam (dtb__94, dtb__95, dtb__96, dtb__97, dtb__98) -> false
  | C_Term_TPi (dtb__99, dtb__100, dtb__101, dtb__102, dtb__103) -> false
  | C_Term_TType (dtb__104) -> false
  | C_Term_TMeta (dtb__105) -> false
  | C_Term_TVar (dtb__106, dtb__107, dtb__108) -> false
  | C_Term_TGlobal (dtb__109) -> ((B_dData_dList.v_memName dtb__109) mc0)
  | C_Term_TFloat (dtb__110) -> true
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vuna/Compiler/Core/Term.vuna"
let v_globalNameAt = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TFloat (dtb__111) -> mc0
  | C_Term_TIf (dtb__112, dtb__113, dtb__114) -> mc0
  | C_Term_TBool (dtb__115) -> mc0
  | C_Term_TStr (dtb__116) -> mc0
  | C_Term_TInt (dtb__117) -> mc0
  | C_Term_TCase (dtb__118, dtb__119) -> mc0
  | C_Term_TRecUpd (dtb__120, dtb__121, dtb__122, dtb__123, dtb__124) -> mc0
  | C_Term_TProj (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> mc0
  | C_Term_TMk (dtb__130, dtb__131) -> mc0
  | C_Term_TNat (dtb__132) -> mc0
  | C_Term_TCon (dtb__133, dtb__134) -> mc0
  | C_Term_TApp (dtb__135, dtb__136, dtb__137, dtb__138) -> mc0
  | C_Term_TLam (dtb__139, dtb__140, dtb__141, dtb__142, dtb__143) -> mc0
  | C_Term_TPi (dtb__144, dtb__145, dtb__146, dtb__147, dtb__148) -> mc0
  | C_Term_TType (dtb__149) -> mc0
  | C_Term_TMeta (dtb__150) -> mc0
  | C_Term_TVar (dtb__151, dtb__152, dtb__153) -> mc0
  | C_Term_TRecord (dtb__154, dtb__155) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__154, B_dData_dList.C_List_Nil)))
  | C_Term_TGlobal (dtb__156) -> ((B_dData_dList.v_append mc0) (B_dData_dList.C_List__x58__x58_ (dtb__156, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Core/Term.vuna"
let v_defLookup = (fun (name : string) (tbl : (string, t_Term) B_dContainer_dHashMap.t_HashMap) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 613 "Vuna/Compiler/Core/Term.vuna"
let v_metaAt = (fun (mc0 : int) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TMeta (dtb__157) -> (mc0 = dtb__157)
  | _ -> false
))

# 618 "Vuna/Compiler/Core/Term.vuna"
let v_mapTermMaybe = (fun (mc0 : (t_Term) -> t_Term) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (B_dData_dMaybe.C_Maybe_Just ((mc0 dtb__158)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 632 "Vuna/Compiler/Core/Term.vuna"
let v_lamMarkOf = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (match dtb__159 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__160; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__161; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__162 } -> dtb__160
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> C_LamMark_LamPlain
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vuna/Compiler/Core/Term.vuna"
let v_lamSlotTys = (fun (mc0 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (match dtb__163 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__164; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__165; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__166 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Core/Term.vuna"
let v_lamBinderTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (B_dData_dTuple_dOps.v_firstOf dtb__167)
  | _ -> failwith "DT: impossible branch"
))

# 646 "Vuna/Compiler/Core/Term.vuna"
let v_lamResultTyOf = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (B_dData_dTuple_dOps.v_secondOf dtb__168)
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyOf = (fun (mc0 : t_Term B_dData_dMaybe.t_Maybe) (mc1 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamPlain; B_dData_dTuple.f_Tuple3_t3_u1 = mc0; B_dData_dTuple.f_Tuple3_t3_u2 = mc1 }))
))

# 656 "Vuna/Compiler/Core/Term.vuna"
let v_markLamLinear = (fun (slot : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (let tys = (match (v_lamSlotTys slot) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dMaybe.C_Maybe_Nothing })
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> dtb__169
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = C_LamMark_LamLinearClosure; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf tys); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf tys) }))))

# 665 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithBinder = (fun (binderTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf binderTy) B_dData_dMaybe.C_Maybe_Nothing))

# 668 "Vuna/Compiler/Core/Term.vuna"
let v_lamTyWithResult = (fun (resultTy : t_Term B_dData_dMaybe.t_Maybe) -> ((v_lamTyOf B_dData_dMaybe.C_Maybe_Nothing) resultTy))

# 772 "Vuna/Compiler/Core/Term.vuna"
let rec v_substMetasFuel = (fun (fuel : int) (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> (if (fuel <= 0) then t else (match t with
  | C_Term_TMeta (dtb__170) -> (match ((resolve depth) dtb__170) with
  | B_dData_dMaybe.C_Maybe_Nothing -> t
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__171)
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TPi (dtb__172, dtb__173, dtb__174, dtb__175, dtb__176) -> (C_Term_TPi (dtb__172, dtb__173, dtb__174, ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__175), ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__176)))
  | C_Term_TLam (dtb__177, dtb__178, dtb__179, dtb__180, dtb__181) -> (C_Term_TLam (dtb__177, dtb__178, ((((v_substMetasSlot (fuel - 1)) resolve) depth) dtb__179), dtb__180, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + 1)) dtb__181)))
  | C_Term_TApp (dtb__182, dtb__183, dtb__184, dtb__185) -> (C_Term_TApp (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__182), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__183), dtb__184, dtb__185))
  | C_Term_TCon (dtb__186, dtb__187) -> (C_Term_TCon (dtb__186, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__187)))
  | C_Term_TMk (dtb__188, dtb__189) -> (C_Term_TMk (dtb__188, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__189)))
  | C_Term_TRecord (dtb__190, dtb__191) -> (C_Term_TRecord (dtb__190, ((((v_substMetasArgs (fuel - 1)) resolve) depth) dtb__191)))
  | C_Term_TProj (dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (C_Term_TProj (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__192), dtb__193, dtb__194, dtb__195, dtb__196))
  | C_Term_TRecUpd (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> (C_Term_TRecUpd (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__197), dtb__198, dtb__199, dtb__200, ((((v_substMetasFuel (fuel - 1)) resolve) (depth + (B_dData_dList.v_length dtb__199))) dtb__201)))
  | C_Term_TCase (dtb__202, dtb__203) -> (C_Term_TCase (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__202), ((B_dData_dList.v_map (((v_substMetasAlt (fuel - 1)) resolve) depth)) dtb__203)))
  | C_Term_TIf (dtb__204, dtb__205, dtb__206) -> (C_Term_TIf (((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__204), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__205), ((((v_substMetasFuel (fuel - 1)) resolve) depth) dtb__206)))
  | C_Term_TInt (dtb__207) -> t
  | C_Term_TNat (dtb__208) -> t
  | C_Term_TStr (dtb__209) -> t
  | C_Term_TBool (dtb__210) -> t
  | C_Term_TFloat (dtb__211) -> t
  | C_Term_TVar (dtb__212, dtb__213, dtb__214) -> t
  | C_Term_TGlobal (dtb__215) -> t
  | C_Term_TType (dtb__216) -> t
  | _ -> failwith "DT: impossible branch"
)))
# 801 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasArgs = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__217 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__219; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__220 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_substMetasFuel mc0) mc1) mc2) dtb__219); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__220 }, ((((v_substMetasArgs mc0) mc1) mc2) dtb__218)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 806 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasSlot = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (match dtb__221 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__222; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__223; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__224 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__222; B_dData_dTuple.f_Tuple3_t3_u1 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) mc2)) dtb__223); B_dData_dTuple.f_Tuple3_t3_u2 = ((v_mapTermMaybe (((v_substMetasFuel mc0) mc1) (mc2 + 1))) dtb__224) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 812 "Vuna/Compiler/Core/Term.vuna"
and v_substMetasAlt = (fun (mc0 : int) (mc1 : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (mc2 : int) (mc3 : t_CaseAlt) -> (match mc3 with
  | { f_CaseAlt_caseAltName = dtb__225; f_CaseAlt_caseAltBinders = dtb__226; f_CaseAlt_caseAltBody = dtb__227 } -> { f_CaseAlt_caseAltName = dtb__225; f_CaseAlt_caseAltBinders = dtb__226; f_CaseAlt_caseAltBody = ((((v_substMetasFuel mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__226))) dtb__227) }
  | _ -> failwith "DT: impossible branch"
))

# 823 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelMax = 1000000

# 859 "Vuna/Compiler/Core/Term.vuna"
let v_cutoffOf = (fun (total : int) (idx : int) -> (if ((total - (idx + 1)) <= 0) then 0 else (total - (idx + 1))))

# 862 "Vuna/Compiler/Core/Term.vuna"
let rec v_countPis = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> (1 + (v_countPis dtb__232))
  | _ -> 0
))

# 882 "Vuna/Compiler/Core/Term.vuna"
let rec v_countLams = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TLam (dtb__233, dtb__234, dtb__235, dtb__236, dtb__237) -> (1 + (v_countLams dtb__237))
  | _ -> 0
))

# 890 "Vuna/Compiler/Core/Term.vuna"
let v_freeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__238, dtb__239, dtb__240) -> (dtb__239 >= mc0)
  | _ -> false
))

# 905 "Vuna/Compiler/Core/Term.vuna"
let v_negativeVarAt = (fun (mc0 : int) (mc1 : t_Term) -> (match mc1 with
  | C_Term_TVar (dtb__241, dtb__242, dtb__243) -> (dtb__242 < 0)
  | _ -> false
))

# 988 "Vuna/Compiler/Core/Term.vuna"
let v_isTypeValue = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__244) -> true
  | _ -> false
))

# 992 "Vuna/Compiler/Core/Term.vuna"
let v_typeLevelOf = (fun (mc0 : t_Value) -> (match mc0 with
  | C_Value_VType (dtb__245) -> (B_dData_dMaybe.C_Maybe_Just (dtb__245))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1116 "Vuna/Compiler/Core/Term.vuna"
let rec v_showBinders = (fun (mc0 : (string, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (match dtb__246 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__248; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__249 } -> (String.concat "" [" "; dtb__248; (v_showBinders dtb__247)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1123 "Vuna/Compiler/Core/Term.vuna"
let rec v_showCoreChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (if (dtb__250 = 34) then ("\\\"" ^ (v_showCoreChars dtb__251)) else (if (dtb__250 = 92) then ("\\\\" ^ (v_showCoreChars dtb__251)) else (if (dtb__250 = 10) then ("\\n" ^ (v_showCoreChars dtb__251)) else (if (dtb__250 = 9) then ("\\t" ^ (v_showCoreChars dtb__251)) else (if (dtb__250 = 13) then ("\\r" ^ (v_showCoreChars dtb__251)) else ((B_dData_dList.dtp_pack (B_dData_dList.C_List__x58__x58_ (dtb__250, B_dData_dList.C_List_Nil))) ^ (v_showCoreChars dtb__251)))))))
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1120 "Vuna/Compiler/Core/Term.vuna"
let v_showCoreString = (fun (s : string) -> (String.concat "" ["\""; (v_showCoreChars (B_dData_dList.dtp_unpack s)); "\""]))

# 97 "Vuna/Compiler/Core/Term.vuna"
let v_argRigsFor = (fun p -> (match p with
  | { f_ArgRigs_argRigsFor = dtb__252 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Core/Term.vuna"
let v_binderName = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__253; f_Binder_binderRig = dtb__254; f_Binder_binderSpan = dtb__255 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vuna/Compiler/Core/Term.vuna"
let v_binderRig = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__256; f_Binder_binderRig = dtb__257; f_Binder_binderSpan = dtb__258 } -> dtb__257
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Core/Term.vuna"
let v_binderSpan = (fun (p : t_Binder) -> (match p with
  | { f_Binder_binderName = dtb__259; f_Binder_binderRig = dtb__260; f_Binder_binderSpan = dtb__261 } -> dtb__261
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltName = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__262; f_CaseAlt_caseAltBinders = dtb__263; f_CaseAlt_caseAltBody = dtb__264 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBinders = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__265; f_CaseAlt_caseAltBinders = dtb__266; f_CaseAlt_caseAltBody = dtb__267 } -> dtb__266
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Core/Term.vuna"
let v_caseAltBody = (fun (p : t_CaseAlt) -> (match p with
  | { f_CaseAlt_caseAltName = dtb__268; f_CaseAlt_caseAltBinders = dtb__269; f_CaseAlt_caseAltBody = dtb__270 } -> dtb__270
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_termSizeAltTerms = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> (B_dData_dList.C_List__x58__x58_ ((v_caseAltBody dtb__271), (v_termSizeAltTerms dtb__272)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vuna/Compiler/Core/Term.vuna"
let v_termAllChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__273, dtb__274, dtb__275) -> (B_dData_dList.C_List__x58__x58_ (dtb__273, (B_dData_dList.C_List__x58__x58_ (dtb__274, (B_dData_dList.C_List__x58__x58_ (dtb__275, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__276, dtb__277, dtb__278, dtb__279, dtb__280) -> (B_dData_dList.C_List__x58__x58_ (dtb__276, (B_dData_dList.C_List__x58__x58_ (dtb__280, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__281, dtb__282, dtb__283, dtb__284, dtb__285) -> (B_dData_dList.C_List__x58__x58_ (dtb__281, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__286, dtb__287) -> (B_dData_dList.C_List__x58__x58_ (dtb__286, (v_termSizeAltTerms dtb__287)))
  | C_Term_TRecord (dtb__288, dtb__289) -> (v_termSizeArgTerms dtb__289)
  | C_Term_TMk (dtb__290, dtb__291) -> (v_termSizeArgTerms dtb__291)
  | C_Term_TNat (dtb__292) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__293, dtb__294) -> (v_termSizeArgTerms dtb__294)
  | C_Term_TApp (dtb__295, dtb__296, dtb__297, dtb__298) -> (B_dData_dList.C_List__x58__x58_ (dtb__295, (B_dData_dList.C_List__x58__x58_ (dtb__296, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__299, dtb__300, dtb__301, dtb__302, dtb__303) -> ((B_dData_dList.v_append (v_termSizeSlotTerms dtb__301)) (B_dData_dList.C_List__x58__x58_ (dtb__303, B_dData_dList.C_List_Nil)))
  | C_Term_TPi (dtb__304, dtb__305, dtb__306, dtb__307, dtb__308) -> (B_dData_dList.C_List__x58__x58_ (dtb__307, (B_dData_dList.C_List__x58__x58_ (dtb__308, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__309) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__310) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__311) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__312) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__313) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__314) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__315) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__316, dtb__317, dtb__318) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Compiler/Core/Term.vuna"
let rec v_termSizeGo = (fun (mc0 : int) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (if (mc0 <= 0) then 0 else (1 + ((v_termSizeGo (mc0 - 1)) ((B_dData_dList.v_append (v_termAllChildren dtb__319)) dtb__320))))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Core/Term.vuna"
let v_termSize = (fun (t : t_Term) -> ((v_termSizeGo v_termSizeCap) (B_dData_dList.C_List__x58__x58_ (t, B_dData_dList.C_List_Nil))))

# 337 "Vuna/Compiler/Core/Term.vuna"
let v_termValueChildren = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__321, dtb__322, dtb__323) -> (B_dData_dList.C_List__x58__x58_ (dtb__321, (B_dData_dList.C_List__x58__x58_ (dtb__322, (B_dData_dList.C_List__x58__x58_ (dtb__323, B_dData_dList.C_List_Nil))))))
  | C_Term_TRecUpd (dtb__324, dtb__325, dtb__326, dtb__327, dtb__328) -> (B_dData_dList.C_List__x58__x58_ (dtb__324, (B_dData_dList.C_List__x58__x58_ (dtb__328, B_dData_dList.C_List_Nil))))
  | C_Term_TProj (dtb__329, dtb__330, dtb__331, dtb__332, dtb__333) -> (B_dData_dList.C_List__x58__x58_ (dtb__329, B_dData_dList.C_List_Nil))
  | C_Term_TCase (dtb__334, dtb__335) -> (B_dData_dList.C_List__x58__x58_ (dtb__334, ((B_dData_dList.v_map v_caseAltBody) dtb__335)))
  | C_Term_TRecord (dtb__336, dtb__337) -> (v_termValueArgTerms dtb__337)
  | C_Term_TMk (dtb__338, dtb__339) -> (v_termValueArgTerms dtb__339)
  | C_Term_TNat (dtb__340) -> B_dData_dList.C_List_Nil
  | C_Term_TCon (dtb__341, dtb__342) -> (v_termValueArgTerms dtb__342)
  | C_Term_TApp (dtb__343, dtb__344, dtb__345, dtb__346) -> (B_dData_dList.C_List__x58__x58_ (dtb__343, (B_dData_dList.C_List__x58__x58_ (dtb__344, B_dData_dList.C_List_Nil))))
  | C_Term_TLam (dtb__347, dtb__348, dtb__349, dtb__350, dtb__351) -> (B_dData_dList.C_List__x58__x58_ (dtb__351, B_dData_dList.C_List_Nil))
  | C_Term_TPi (dtb__352, dtb__353, dtb__354, dtb__355, dtb__356) -> (B_dData_dList.C_List__x58__x58_ (dtb__355, (B_dData_dList.C_List__x58__x58_ (dtb__356, B_dData_dList.C_List_Nil))))
  | C_Term_TBool (dtb__357) -> B_dData_dList.C_List_Nil
  | C_Term_TFloat (dtb__358) -> B_dData_dList.C_List_Nil
  | C_Term_TStr (dtb__359) -> B_dData_dList.C_List_Nil
  | C_Term_TInt (dtb__360) -> B_dData_dList.C_List_Nil
  | C_Term_TType (dtb__361) -> B_dData_dList.C_List_Nil
  | C_Term_TGlobal (dtb__362) -> B_dData_dList.C_List_Nil
  | C_Term_TMeta (dtb__363) -> B_dData_dList.C_List_Nil
  | C_Term_TVar (dtb__364, dtb__365, dtb__366) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Core/Term.vuna"
let rec v_foldTermPlain = (fun f acc (t : t_Term) -> (((v_foldTermPlainGo f) ((f acc) t)) (v_termValueChildren t)))
# 365 "Vuna/Compiler/Core/Term.vuna"
and v_foldTermPlainGo = (fun mc0 mc1 (mc2 : t_Term B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__367, dtb__368) -> (((v_foldTermPlainGo mc0) (((v_foldTermPlain mc0) mc1) dtb__367)) dtb__368)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 369 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyPlain = (fun (pred : (t_Term) -> bool) (t : t_Term) -> (if (pred t) then true else ((v_termAnyPlainList pred) (v_termValueChildren t))))
# 372 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyPlainList = (fun (mc0 : (t_Term) -> bool) (mc1 : t_Term B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (if ((v_termAnyPlain mc0) dtb__369) then true else ((v_termAnyPlainList mc0) dtb__370))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Compiler/Core/Term.vuna"
let rec v_termHasUnsolvedMetaFuel = (fun (fuel : int) (sols : t_Sols) (t : t_Term) -> (if (fuel <= 0) then true else (match t with
  | C_Term_TMeta (dtb__371) -> (match ((v_solsLookup dtb__371) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> false
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Term_TVar (dtb__373, dtb__374, dtb__375) -> false
  | C_Term_TGlobal (dtb__376) -> false
  | C_Term_TType (dtb__377) -> false
  | C_Term_TPi (dtb__378, dtb__379, dtb__380, dtb__381, dtb__382) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__381) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__382))
  | C_Term_TLam (dtb__383, dtb__384, dtb__385, dtb__386, dtb__387) -> (let tys = (let nd_uscrut8 = dtb__385 in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match dtb__388 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__389; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__390; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__391 } -> (if (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__390) then true else (((v_termHasUnsolvedMetaMaybeFuel (fuel - 1)) sols) dtb__391))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)) in (if tys then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__387)))
  | C_Term_TApp (dtb__392, dtb__393, dtb__394, dtb__395) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__392) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__393))
  | C_Term_TCon (dtb__396, dtb__397) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__397)
  | C_Term_TNat (dtb__398) -> false
  | C_Term_TMk (dtb__399, dtb__400) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__400)
  | C_Term_TRecord (dtb__401, dtb__402) -> (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__402)
  | C_Term_TProj (dtb__403, dtb__404, dtb__405, dtb__406, dtb__407) -> (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__403)
  | C_Term_TRecUpd (dtb__408, dtb__409, dtb__410, dtb__411, dtb__412) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__408) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__412))
  | C_Term_TCase (dtb__413, dtb__414) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__413) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__414))
  | C_Term_TInt (dtb__415) -> false
  | C_Term_TStr (dtb__416) -> false
  | C_Term_TFloat (dtb__417) -> false
  | C_Term_TBool (dtb__418) -> false
  | C_Term_TIf (dtb__419, dtb__420, dtb__421) -> (if (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__419) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__420)) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__421))
  | _ -> failwith "DT: impossible branch"
)))
# 478 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaMaybeFuel = (fun (mc0 : int) (mc1 : t_Sols) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__422) -> (((v_termHasUnsolvedMetaFuel mc0) mc1) dtb__422)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 482 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaArgsFuel = (fun (fuel : int) (sols : t_Sols) (args : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then true else (let nd_uscrut3 = args in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (match dtb__423 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__425; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 } -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__425) then true else (((v_termHasUnsolvedMetaArgsFuel (fuel - 1)) sols) dtb__424))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))))
# 491 "Vuna/Compiler/Core/Term.vuna"
and v_termHasUnsolvedMetaAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__427, dtb__428) -> (if (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) (v_caseAltBody dtb__427)) then true else (((v_termHasUnsolvedMetaAltsFuel (fuel - 1)) sols) dtb__428))
  | _ -> failwith "DT: impossible branch"
)))

# 439 "Vuna/Compiler/Core/Term.vuna"
let v_termHasUnsolvedMeta = (fun (sols : t_Sols) (t : t_Term) -> (((v_termHasUnsolvedMetaFuel v_metaScanBound) sols) t))

# 502 "Vuna/Compiler/Core/Term.vuna"
let v_termUsesFloat = (fun (names : string B_dData_dList.t_List) (t : t_Term) -> ((v_termAnyPlain (v_usesFloatAt names)) t))

# 526 "Vuna/Compiler/Core/Term.vuna"
let v_termGlobalNames = (fun (t : t_Term) -> (((v_foldTermPlain v_globalNameAt) B_dData_dList.C_List_Nil) t))

# 560 "Vuna/Compiler/Core/Term.vuna"
let rec v_termAnyScoped = (fun (pred : (int) -> (t_Term) -> bool) (depth : int) (t : t_Term) -> (if ((pred depth) t) then true else (((v_termAnyScopedKids pred) depth) t)))
# 563 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedKids = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term) -> (match mc2 with
  | C_Term_TFloat (dtb__429) -> false
  | C_Term_TIf (dtb__430, dtb__431, dtb__432) -> (if (if (((v_termAnyScoped mc0) mc1) dtb__430) then true else (((v_termAnyScoped mc0) mc1) dtb__431)) then true else (((v_termAnyScoped mc0) mc1) dtb__432))
  | C_Term_TBool (dtb__433) -> false
  | C_Term_TStr (dtb__434) -> false
  | C_Term_TInt (dtb__435) -> false
  | C_Term_TCase (dtb__436, dtb__437) -> (if (((v_termAnyScoped mc0) mc1) dtb__436) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__437))
  | C_Term_TRecUpd (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (if (((v_termAnyScoped mc0) mc1) dtb__438) then true else (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length dtb__440))) dtb__442))
  | C_Term_TProj (dtb__443, dtb__444, dtb__445, dtb__446, dtb__447) -> (((v_termAnyScoped mc0) mc1) dtb__443)
  | C_Term_TRecord (dtb__448, dtb__449) -> (((v_termAnyScopedArgs mc0) mc1) dtb__449)
  | C_Term_TMk (dtb__450, dtb__451) -> (((v_termAnyScopedArgs mc0) mc1) dtb__451)
  | C_Term_TNat (dtb__452) -> false
  | C_Term_TCon (dtb__453, dtb__454) -> (((v_termAnyScopedArgs mc0) mc1) dtb__454)
  | C_Term_TApp (dtb__455, dtb__456, dtb__457, dtb__458) -> (if (((v_termAnyScoped mc0) mc1) dtb__455) then true else (((v_termAnyScoped mc0) mc1) dtb__456))
  | C_Term_TLam (dtb__459, dtb__460, dtb__461, dtb__462, dtb__463) -> (if (((v_termAnyScopedSlot mc0) mc1) dtb__461) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__463))
  | C_Term_TPi (dtb__464, dtb__465, dtb__466, dtb__467, dtb__468) -> (if (((v_termAnyScoped mc0) mc1) dtb__467) then true else (((v_termAnyScoped mc0) (mc1 + 1)) dtb__468))
  | C_Term_TType (dtb__469) -> false
  | C_Term_TGlobal (dtb__470) -> false
  | C_Term_TMeta (dtb__471) -> false
  | C_Term_TVar (dtb__472, dtb__473, dtb__474) -> false
  | _ -> failwith "DT: impossible branch"
))
# 590 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedSlot = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_LamMark, t_Term B_dData_dMaybe.t_Maybe, t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (match dtb__475 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__476; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__477; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__478 } -> (if (((v_termAnyScopedMaybe mc0) mc1) dtb__477) then true else (((v_termAnyScopedMaybe mc0) (mc1 + 1)) dtb__478))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 595 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedMaybe = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_Term B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (((v_termAnyScoped mc0) mc1) dtb__479)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 599 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedArgs = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__480, dtb__481) -> (match dtb__480 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__482; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__483 } -> (if (((v_termAnyScoped mc0) mc1) dtb__482) then true else (((v_termAnyScopedArgs mc0) mc1) dtb__481))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 604 "Vuna/Compiler/Core/Term.vuna"
and v_termAnyScopedAlts = (fun (mc0 : (int) -> (t_Term) -> bool) (mc1 : int) (mc2 : t_CaseAlt B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__484, dtb__485) -> (if (((v_termAnyScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders dtb__484)))) (v_caseAltBody dtb__484)) then true else (((v_termAnyScopedAlts mc0) mc1) dtb__485))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Core/Term.vuna"
let v_hasMeta = (fun (m : int) (depth : int) (t : t_Term) -> (((v_termAnyScoped (v_metaAt m)) depth) t))

# 684 "Vuna/Compiler/Core/Term.vuna"
let rec v_mapTermScoped = (fun (mc0 : t_TermMapMode) (mc1 : int) (mc2 : t_Term) -> (match mc0 with
  | C_TermMapMode_MapSubstVar (dtb__486, dtb__487) -> (match mc2 with
  | C_Term_TFloat (dtb__488) -> (C_Term_TFloat (dtb__488))
  | C_Term_TIf (dtb__489, dtb__490, dtb__491) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__489), (((v_mapTermScoped mc0) mc1) dtb__490), (((v_mapTermScoped mc0) mc1) dtb__491)))
  | C_Term_TBool (dtb__492) -> (C_Term_TBool (dtb__492))
  | C_Term_TStr (dtb__493) -> (C_Term_TStr (dtb__493))
  | C_Term_TInt (dtb__494) -> (C_Term_TInt (dtb__494))
  | C_Term_TCase (dtb__495, dtb__496) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__495), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__496)))
  | C_Term_TRecUpd (dtb__497, dtb__498, dtb__499, dtb__500, dtb__501) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__497), dtb__498, dtb__499, dtb__500, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__499))) dtb__501)))
  | C_Term_TProj (dtb__502, dtb__503, dtb__504, dtb__505, dtb__506) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__502), dtb__503, dtb__504, dtb__505, dtb__506))
  | C_Term_TRecord (dtb__507, dtb__508) -> (C_Term_TRecord (dtb__507, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__508)))
  | C_Term_TMk (dtb__509, dtb__510) -> (C_Term_TMk (dtb__509, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__510)))
  | C_Term_TNat (dtb__511) -> (C_Term_TNat (dtb__511))
  | C_Term_TCon (dtb__512, dtb__513) -> (C_Term_TCon (dtb__512, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__513)))
  | C_Term_TApp (dtb__514, dtb__515, dtb__516, dtb__517) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__514), (((v_mapTermScoped mc0) mc1) dtb__515), dtb__516, dtb__517))
  | C_Term_TLam (dtb__518, dtb__519, dtb__520, dtb__521, dtb__522) -> (let slot2 = (let nd_uscrut10 = dtb__520 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__523) -> (match dtb__523 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__524; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__525; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__526 } -> (let bt2 = (match dtb__525 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__528)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__526 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__527) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__527)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__524; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__518, dtb__519, slot2, dtb__521, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__522))))
  | C_Term_TPi (dtb__529, dtb__530, dtb__531, dtb__532, dtb__533) -> (C_Term_TPi (dtb__529, dtb__530, dtb__531, (((v_mapTermScoped mc0) mc1) dtb__532), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__533)))
  | C_Term_TType (dtb__534) -> (C_Term_TType (dtb__534))
  | C_Term_TGlobal (dtb__535) -> (C_Term_TGlobal (dtb__535))
  | C_Term_TMeta (dtb__536) -> (C_Term_TMeta (dtb__536))
  | C_Term_TVar (dtb__537, dtb__538, dtb__539) -> (if (dtb__538 = (dtb__486 + mc1)) then dtb__487 else (C_Term_TVar (dtb__537, dtb__538, dtb__539)))
  | _ -> failwith "DT: impossible branch"
)
  | C_TermMapMode_MapShift (dtb__540) -> (match mc2 with
  | C_Term_TFloat (dtb__541) -> (C_Term_TFloat (dtb__541))
  | C_Term_TIf (dtb__542, dtb__543, dtb__544) -> (C_Term_TIf ((((v_mapTermScoped mc0) mc1) dtb__542), (((v_mapTermScoped mc0) mc1) dtb__543), (((v_mapTermScoped mc0) mc1) dtb__544)))
  | C_Term_TBool (dtb__545) -> (C_Term_TBool (dtb__545))
  | C_Term_TStr (dtb__546) -> (C_Term_TStr (dtb__546))
  | C_Term_TInt (dtb__547) -> (C_Term_TInt (dtb__547))
  | C_Term_TCase (dtb__548, dtb__549) -> (C_Term_TCase ((((v_mapTermScoped mc0) mc1) dtb__548), ((B_dData_dList.v_map (fun (alt : t_CaseAlt) -> { f_CaseAlt_caseAltName = (v_caseAltName alt); f_CaseAlt_caseAltBinders = (v_caseAltBinders alt); f_CaseAlt_caseAltBody = (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length (v_caseAltBinders alt)))) (v_caseAltBody alt)) })) dtb__549)))
  | C_Term_TRecUpd (dtb__550, dtb__551, dtb__552, dtb__553, dtb__554) -> (C_Term_TRecUpd ((((v_mapTermScoped mc0) mc1) dtb__550), dtb__551, dtb__552, dtb__553, (((v_mapTermScoped mc0) (mc1 + (B_dData_dList.v_length dtb__552))) dtb__554)))
  | C_Term_TProj (dtb__555, dtb__556, dtb__557, dtb__558, dtb__559) -> (C_Term_TProj ((((v_mapTermScoped mc0) mc1) dtb__555), dtb__556, dtb__557, dtb__558, dtb__559))
  | C_Term_TRecord (dtb__560, dtb__561) -> (C_Term_TRecord (dtb__560, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__561)))
  | C_Term_TMk (dtb__562, dtb__563) -> (C_Term_TMk (dtb__562, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__563)))
  | C_Term_TNat (dtb__564) -> (C_Term_TNat (dtb__564))
  | C_Term_TCon (dtb__565, dtb__566) -> (C_Term_TCon (dtb__565, ((B_dData_dList.v_map (fun (p : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (((v_mapTermScoped mc0) mc1) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__566)))
  | C_Term_TApp (dtb__567, dtb__568, dtb__569, dtb__570) -> (C_Term_TApp ((((v_mapTermScoped mc0) mc1) dtb__567), (((v_mapTermScoped mc0) mc1) dtb__568), dtb__569, dtb__570))
  | C_Term_TLam (dtb__571, dtb__572, dtb__573, dtb__574, dtb__575) -> (let slot2 = (let nd_uscrut9 = dtb__573 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__576) -> (match dtb__576 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__577; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__578; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__579 } -> (let bt2 = (match dtb__578 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__581) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) mc1) dtb__581)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__579 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__580) -> (B_dData_dMaybe.C_Maybe_Just ((((v_mapTermScoped mc0) (mc1 + 1)) dtb__580)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__577; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (C_Term_TLam (dtb__571, dtb__572, slot2, dtb__574, (((v_mapTermScoped mc0) (mc1 + 1)) dtb__575))))
  | C_Term_TPi (dtb__582, dtb__583, dtb__584, dtb__585, dtb__586) -> (C_Term_TPi (dtb__582, dtb__583, dtb__584, (((v_mapTermScoped mc0) mc1) dtb__585), (((v_mapTermScoped mc0) (mc1 + 1)) dtb__586)))
  | C_Term_TType (dtb__587) -> (C_Term_TType (dtb__587))
  | C_Term_TGlobal (dtb__588) -> (C_Term_TGlobal (dtb__588))
  | C_Term_TMeta (dtb__589) -> (C_Term_TMeta (dtb__589))
  | C_Term_TVar (dtb__590, dtb__591, dtb__592) -> (if (dtb__591 >= mc1) then (C_Term_TVar (dtb__590, (dtb__591 + dtb__540), dtb__592)) else (C_Term_TVar (dtb__590, dtb__591, dtb__592)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Core/Term.vuna"
let v_shift = (fun (depth : int) (amount : int) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapShift (amount))) depth) t))

# 743 "Vuna/Compiler/Core/Term.vuna"
let v_substVarAt = (fun (idx : int) (arg : t_Term) (t : t_Term) -> (((v_mapTermScoped (C_TermMapMode_MapSubstVar (idx, arg))) 0) t))

# 817 "Vuna/Compiler/Core/Term.vuna"
let v_substMetasFuelFor = (fun (t : t_Term) -> (let need = (128 + (4 * (v_termSize t))) in (if (need > v_substMetasFuelMax) then v_substMetasFuelMax else need)))

# 827 "Vuna/Compiler/Core/Term.vuna"
let v_substMetas = (fun (resolve : (int) -> (int) -> t_Term B_dData_dMaybe.t_Maybe) (depth : int) (t : t_Term) -> ((((v_substMetasFuel (v_substMetasFuelFor t)) resolve) depth) t))

# 753 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVarGo = (fun (m : int) (name : string) (q : int) (depth : int) (t : t_Term) -> (((v_substMetas (fun (d : int) (n : int) -> (if (n = m) then (B_dData_dMaybe.C_Maybe_Just ((C_Term_TVar (name, (d - q), Base_dSource.v_spanEmpty)))) else B_dData_dMaybe.C_Maybe_Nothing))) depth) t))

# 750 "Vuna/Compiler/Core/Term.vuna"
let v_substMetaVar = (fun (m : int) (name : string) (q : int) (t : t_Term) -> (((((v_substMetaVarGo m) name) q) 0) t))

# 838 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertDictBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Term) (mc3 : int) (mc4 : t_Term) -> (match mc4 with
  | C_Term_TPi (dtb__593, dtb__594, dtb__595, dtb__596, dtb__597) -> (if (mc3 = mc1) then (C_Term_TPi (dtb__593, dtb__594, dtb__595, dtb__596, (C_Term_TPi (mc0, true, C_Rig_RigOmega, mc2, (((v_shift 0) 1) dtb__597))))) else (C_Term_TPi (dtb__593, dtb__594, dtb__595, dtb__596, (((((v_insertDictBinderGo mc0) mc1) mc2) (mc3 + 1)) dtb__597))))
  | _ -> mc4
))

# 832 "Vuna/Compiler/Core/Term.vuna"
let v_insertDictBinder = (fun (name : string) (idx : int) (dictDom : t_Term) (t : t_Term) -> (((((v_insertDictBinderGo name) idx) dictDom) 0) t))

# 850 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertImplicitBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : t_Rig) (mc3 : t_Term) (mc4 : int) (mc5 : t_Term) -> (match mc5 with
  | C_Term_TPi (dtb__598, dtb__599, dtb__600, dtb__601, dtb__602) -> (if (mc4 = mc1) then (C_Term_TPi (dtb__598, dtb__599, dtb__600, dtb__601, (C_Term_TPi (mc0, true, mc2, mc3, (((v_shift 0) 1) dtb__602))))) else (C_Term_TPi (dtb__598, dtb__599, dtb__600, dtb__601, ((((((v_insertImplicitBinderGo mc0) mc1) mc2) mc3) (mc4 + 1)) dtb__602))))
  | _ -> mc5
))

# 847 "Vuna/Compiler/Core/Term.vuna"
let v_insertImplicitBinder = (fun (name : string) (idx : int) (rig : t_Rig) (dom : t_Term) (t : t_Term) -> ((((((v_insertImplicitBinderGo name) idx) rig) dom) 0) t))

# 874 "Vuna/Compiler/Core/Term.vuna"
let[@tail_mod_cons] rec v_insertLamBinderGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : t_Term) -> (match mc3 with
  | C_Term_TLam (dtb__603, dtb__604, dtb__605, dtb__606, dtb__607) -> (if (mc2 = mc1) then (C_Term_TLam (dtb__603, dtb__604, dtb__605, dtb__606, (C_Term_TLam (mc0, C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_shift 0) 1) dtb__607))))) else (C_Term_TLam (dtb__603, dtb__604, dtb__605, dtb__606, ((((v_insertLamBinderGo mc0) mc1) (mc2 + 1)) dtb__607))))
  | _ -> mc3
))

# 871 "Vuna/Compiler/Core/Term.vuna"
let v_insertLamBinder = (fun (name : string) (idx : int) (t : t_Term) -> ((((v_insertLamBinderGo name) idx) 0) t))

# 887 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeTermVar = (fun (depth : int) (t : t_Term) -> (((v_termAnyScoped v_freeVarAt) depth) t))

# 895 "Vuna/Compiler/Core/Term.vuna"
let v_hasFreeVar = v_hasFreeTermVar

# 902 "Vuna/Compiler/Core/Term.vuna"
let v_hasNegativeVar = (fun (t : t_Term) -> (((v_termAnyScoped v_negativeVarAt) 0) t))

# 909 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__608, dtb__609) -> (match dtb__608 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__610; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__611 } -> (if (v_hasNegativeVar dtb__610) then true else (v_anyNegativeVarArgs dtb__609))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 913 "Vuna/Compiler/Core/Term.vuna"
let rec v_anyNegativeVarAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__612, dtb__613) -> (if (v_hasNegativeVar (v_caseAltBody dtb__612)) then true else (v_anyNegativeVarAlts dtb__613))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1038 "Vuna/Compiler/Core/Term.vuna"
let rec v_showTerm = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TIf (dtb__614, dtb__615, dtb__616) -> (String.concat "" ["if "; (v_showTerm dtb__614); " then "; (v_showTerm dtb__615); " else "; (v_showTerm dtb__616)])
  | C_Term_TBool (dtb__617) -> (if dtb__617 then "True" else "False")
  | C_Term_TFloat (dtb__618) -> dtb__618
  | C_Term_TStr (dtb__619) -> (v_showCoreString dtb__619)
  | C_Term_TNat (dtb__620) -> (string_of_int dtb__620)
  | C_Term_TInt (dtb__621) -> (string_of_int dtb__621)
  | C_Term_TCase (dtb__622, dtb__623) -> (String.concat "" ["case "; (v_showTerm dtb__622); " of "; (v_showCoreAlts dtb__623)])
  | C_Term_TRecUpd (dtb__624, dtb__625, dtb__626, dtb__627, dtb__628) -> (String.concat "" [(v_showTerm dtb__624); " with "; dtb__625; " "; (v_showTerm dtb__628)])
  | C_Term_TProj (dtb__629, dtb__630, dtb__631, dtb__632, dtb__633) -> (String.concat "" [(v_showTerm dtb__629); "."; dtb__630; "#"; (string_of_int dtb__633)])
  | C_Term_TRecord (dtb__634, dtb__635) -> ((v_recordAppShow dtb__634) dtb__635)
  | C_Term_TMk (dtb__636, dtb__637) -> (String.concat "" ["("; dtb__636; (v_showArgTerms dtb__637); ")"])
  | C_Term_TCon (dtb__638, dtb__639) -> (String.concat "" ["("; dtb__638; (v_showArgTerms dtb__639); ")"])
  | C_Term_TApp (dtb__640, dtb__641, dtb__642, dtb__643) -> (String.concat "" ["("; (v_showTerm dtb__640); " "; (v_showTerm dtb__641); ")"])
  | C_Term_TLam (dtb__644, dtb__645, dtb__646, dtb__647, dtb__648) -> (String.concat "" ["\\"; dtb__644; " => "; (v_showTerm dtb__648)])
  | C_Term_TPi (dtb__649, dtb__650, dtb__651, dtb__652, dtb__653) -> (if (dtb__649 = "_") then (String.concat "" [(v_showTerm dtb__652); " -> "; (v_showTerm dtb__653)]) else (if dtb__650 then (String.concat "" ["{"; dtb__649; " : "; (v_showTerm dtb__652); "} -> "; (v_showTerm dtb__653)]) else (String.concat "" ["("; dtb__649; " : "; (v_showTerm dtb__652); ") -> "; (v_showTerm dtb__653)])))
  | C_Term_TType (dtb__654) -> (if ((v_levelToInt dtb__654) = 0) then "Type" else ("Type " ^ (string_of_int (v_levelToInt dtb__654))))
  | C_Term_TGlobal (dtb__655) -> dtb__655
  | C_Term_TMeta (dtb__656) -> ("?" ^ (string_of_int dtb__656))
  | C_Term_TVar (dtb__657, dtb__658, dtb__659) -> dtb__657
  | _ -> failwith "DT: impossible branch"
))
# 1096 "Vuna/Compiler/Core/Term.vuna"
and v_showArgTerms = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__660, dtb__661) -> (match dtb__660 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__662; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__663 } -> (String.concat "" [" "; (v_showTerm dtb__662); (v_showArgTerms dtb__661)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1101 "Vuna/Compiler/Core/Term.vuna"
and v_recordAppShow = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__664, dtb__665) -> (match dtb__664 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__666; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__667 } -> ((v_recordAppShow (String.concat "" ["("; mc0; " "; (v_showTerm dtb__666); ")"])) dtb__665)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))
# 1111 "Vuna/Compiler/Core/Term.vuna"
and v_showCoreAlts = (fun (mc0 : t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__668, dtb__669) -> (String.concat "" [(v_caseAltName dtb__668); (v_showBinders (v_binderPairs (v_caseAltBinders dtb__668))); " => "; (v_showTerm (v_caseAltBody dtb__668)); " | "; (v_showCoreAlts dtb__669)])
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1071 "Vuna/Compiler/Core/Term.vuna"
let rec v_showPiSig = (fun (name : string) (implicit : bool) (dom : t_Term) (cod : t_Term) -> (if (name = "_") then (String.concat "" [(v_showSigParenIfPi dom); " -> "; (v_showTypeSig cod)]) else (if implicit then (String.concat "" ["{"; name; " : "; (v_showTypeSig dom); "} -> "; (v_showTypeSig cod)]) else (String.concat "" ["("; name; " : "; (v_showTypeSig dom); ") -> "; (v_showTypeSig cod)]))))
# 1080 "Vuna/Compiler/Core/Term.vuna"
and v_showTypeSig = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TRecord (dtb__670, dtb__671) -> ((v_showSigAppText dtb__670) dtb__671)
  | C_Term_TCon (dtb__672, dtb__673) -> (match dtb__673 with
  | B_dData_dList.C_List_Nil -> dtb__672
  | _ -> (String.concat "" ["("; dtb__672; (v_showSigArgs dtb__673); ")"])
)
  | C_Term_TApp (dtb__674, dtb__675, dtb__676, dtb__677) -> (String.concat "" ["("; (v_showSigParenIfPi dtb__674); " "; (v_showSigParenIfPi dtb__675); ")"])
  | C_Term_TPi (dtb__678, dtb__679, dtb__680, dtb__681, dtb__682) -> ((((v_showPiSig dtb__678) dtb__679) dtb__681) dtb__682)
  | _ -> (v_showTerm mc0)
))
# 1088 "Vuna/Compiler/Core/Term.vuna"
and v_showSigParenIfPi = (fun (mc0 : t_Term) -> (match mc0 with
  | C_Term_TPi (dtb__683, dtb__684, dtb__685, dtb__686, dtb__687) -> (String.concat "" ["("; ((((v_showPiSig dtb__683) dtb__684) dtb__686) dtb__687); ")"])
  | _ -> (v_showTypeSig mc0)
))
# 1092 "Vuna/Compiler/Core/Term.vuna"
and v_showSigArgs = (fun (mc0 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__688, dtb__689) -> (match dtb__688 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__690; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__691 } -> (String.concat "" [" "; (v_showSigParenIfPi dtb__690); (v_showSigArgs dtb__689)])
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))
# 1106 "Vuna/Compiler/Core/Term.vuna"
and v_showSigAppText = (fun (mc0 : string) (mc1 : (t_Term, t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__692, dtb__693) -> (match dtb__692 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__694; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__695 } -> ((v_showSigAppText (String.concat "" ["("; mc0; " "; (v_showSigParenIfPi dtb__694); ")"])) dtb__693)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Core/Term.vuna"
let v_closureEnv = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__696; f_Closure_closureBody = dtb__697 } -> dtb__696
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Core/Term.vuna"
let v_closureBody = (fun (p : t_Closure) -> (match p with
  | { f_Closure_closureEnv = dtb__698; f_Closure_closureBody = dtb__699 } -> dtb__699
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltName = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__700; f_VCaseAlt_vCaseAltBinders = dtb__701; f_VCaseAlt_vCaseAltClosure = dtb__702 } -> dtb__700
  | _ -> failwith "DT: impossible branch"
))

# 243 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltBinders = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__703; f_VCaseAlt_vCaseAltBinders = dtb__704; f_VCaseAlt_vCaseAltClosure = dtb__705 } -> dtb__704
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Core/Term.vuna"
let v_vCaseAltClosure = (fun (p : t_VCaseAlt) -> (match p with
  | { f_VCaseAlt_vCaseAltName = dtb__706; f_VCaseAlt_vCaseAltBinders = dtb__707; f_VCaseAlt_vCaseAltClosure = dtb__708 } -> dtb__708
  | _ -> failwith "DT: impossible branch"
))

# 922 "Vuna/Compiler/Core/Term.vuna"
let rec v_hasUnsolvedMetaValueFuel = (fun (fuel : int) (sols : t_Sols) (v : t_Value) -> (if (fuel <= 0) then true else (match v with
  | C_Value_VMeta (dtb__709, dtb__710) -> (match ((v_solsLookup dtb__709) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__711) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__711)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VNeutral (dtb__712) -> (match dtb__712 with
  | C_Neutral_NVar (dtb__713, dtb__714, dtb__715) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__715)
  | C_Neutral_NGlobal (dtb__716, dtb__717) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__717)
  | _ -> failwith "DT: impossible branch"
)
  | C_Value_VPi (dtb__718, dtb__719, dtb__720, dtb__721, dtb__722) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__721) then true else (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__722))
  | C_Value_VLam (dtb__723, dtb__724, dtb__725) -> (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) dtb__725)
  | C_Value_VCon (dtb__726, dtb__727) -> (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__727)
  | C_Value_VNat (dtb__728) -> false
  | C_Value_VApp (dtb__729, dtb__730) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__729) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__730))
  | C_Value_VCase (dtb__731, dtb__732) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__731) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__732))
  | C_Value_VProj (dtb__733, dtb__734, dtb__735, dtb__736, dtb__737) -> (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__733)
  | C_Value_VIf (dtb__738, dtb__739, dtb__740) -> (if (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__738) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__739)) then true else (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__740))
  | C_Value_VType (dtb__741) -> false
  | C_Value_VInt (dtb__742) -> false
  | C_Value_VStr (dtb__743) -> false
  | C_Value_VBool (dtb__744) -> false
  | C_Value_VFloat (dtb__745) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 955 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaListFuel = (fun (fuel : int) (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match vs with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__746, dtb__747) -> (if (((v_hasUnsolvedMetaValueFuel (fuel - 1)) sols) dtb__746) then true else (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__747))
  | _ -> failwith "DT: impossible branch"
)))
# 964 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCaseAltsFuel = (fun (fuel : int) (sols : t_Sols) (alts : t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match alts with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__748, dtb__749) -> (if (((v_hasUnsolvedMetaCloFuel (fuel - 1)) sols) (v_vCaseAltClosure dtb__748)) then true else (((v_hasUnsolvedMetaCaseAltsFuel (fuel - 1)) sols) dtb__749))
  | _ -> failwith "DT: impossible branch"
)))
# 976 "Vuna/Compiler/Core/Term.vuna"
and v_hasUnsolvedMetaCloFuel = (fun (fuel : int) (sols : t_Sols) (clo : t_Closure) -> (if (fuel <= 0) then true else (match clo with
  | { f_Closure_closureEnv = dtb__750; f_Closure_closureBody = dtb__751 } -> (if (((v_hasUnsolvedMetaListFuel (fuel - 1)) sols) dtb__750) then true else (((v_termHasUnsolvedMetaFuel (fuel - 1)) sols) dtb__751))
  | _ -> failwith "DT: impossible branch"
)))

# 919 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaValue = (fun (sols : t_Sols) (v : t_Value) -> (((v_hasUnsolvedMetaValueFuel v_metaScanBound) sols) v))

# 952 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaList = (fun (sols : t_Sols) (vs : t_Value B_dData_dList.t_List) -> (((v_hasUnsolvedMetaListFuel v_metaScanBound) sols) vs))

# 973 "Vuna/Compiler/Core/Term.vuna"
let v_hasUnsolvedMetaClo = (fun (sols : t_Sols) (clo : t_Closure) -> (((v_hasUnsolvedMetaCloFuel v_metaScanBound) sols) clo))

# 1000 "Vuna/Compiler/Core/Term.vuna"
let rec v_levelEscapes = (fun (mc0 : int) (mc1 : int) (mc2 : t_Value) -> (match mc2 with
  | C_Value_VBool (dtb__752) -> false
  | C_Value_VFloat (dtb__753) -> false
  | C_Value_VStr (dtb__754) -> false
  | C_Value_VNat (dtb__755) -> false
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
# 1024 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesList = (fun (mc0 : int) (mc1 : t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__788, dtb__789) -> (if (((v_levelEscapes mc0) 0) dtb__788) then true else ((v_levelEscapesList mc0) dtb__789))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1028 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesClo = (fun (mc0 : int) (mc1 : t_Closure) -> (match mc1 with
  | { f_Closure_closureEnv = dtb__790; f_Closure_closureBody = dtb__791 } -> ((v_levelEscapesList mc0) dtb__790)
  | _ -> failwith "DT: impossible branch"
))
# 1033 "Vuna/Compiler/Core/Term.vuna"
and v_levelEscapesAlts = (fun (mc0 : int) (mc1 : t_VCaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__792, dtb__793) -> (if ((v_levelEscapesClo mc0) (v_vCaseAltClosure dtb__792)) then true else ((v_levelEscapesAlts mc0) dtb__793))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 403 "Vuna/Compiler/Core/Term.vuna"
let v_solsTbl = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__794; f_Sols_solsList = dtb__795; f_Sols_solsDepth = dtb__796 } -> dtb__794
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Compiler/Core/Term.vuna"
let v_solsList = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__797; f_Sols_solsList = dtb__798; f_Sols_solsDepth = dtb__799 } -> dtb__798
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Core/Term.vuna"
let v_solsDepth = (fun (p : t_Sols) -> (match p with
  | { f_Sols_solsTbl = dtb__800; f_Sols_solsList = dtb__801; f_Sols_solsDepth = dtb__802 } -> dtb__802
  | _ -> failwith "DT: impossible branch"
))
