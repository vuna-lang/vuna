open Vuna_runtime
type t_CoverVerdict = C_CoverVerdict_CoverProved | C_CoverVerdict_CoverMissing | C_CoverVerdict_CoverUnknown
and t_CtorFamily = C_CtorFamily_CtorFamilyJudgeable of ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_CtorFamily_CtorFamilyIndexed of ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) | C_CtorFamily_CtorFamilyUnknown
and t_Witness = C_Witness_WitnessProved | C_Witness_WitnessMissing of (Frontend_dAst.t_Pat B_dData_dList.t_List) | C_Witness_WitnessUnknown

# 43 "Vuna/Compiler/Elab/Coverage.vuna"
let v_emptyPatSpan = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 59 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializationCover = (fun (mc0 : bool) -> (if mc0 then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing))

# 64 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_wilds = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), (v_wilds (n - 1))))))

# 68 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_patHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__0, dtb__1, dtb__2) -> (v_patHead dtb__1)
  | _ -> mc0
))

# 72 "Vuna/Compiler/Elab/Coverage.vuna"
let v_headCtorName = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (match (v_patHead dtb__3) with
  | Frontend_dAst.C_Pat_PCon (dtb__5, dtb__6, dtb__7) -> (B_dData_dMaybe.C_Maybe_Just (dtb__5))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorHeadsOf = (fun (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (B_dData_dList.v_nubNames ((B_dData_dList.v_mapMaybe v_headCtorName) rows)))

# 85 "Vuna/Compiler/Elab/Coverage.vuna"
let v_hasNatCtorHead = (fun (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (dtb__8 = Base_dIntrinsics.v_natZeroCtor) then true else (dtb__8 = Base_dIntrinsics.v_natSuccCtor))
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Elab/Coverage.vuna"
let v_patIsBinder = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__10, dtb__11, dtb__12) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__13, dtb__14) -> false
  | Frontend_dAst.C_Pat_PInt (dtb__15, dtb__16) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__17, dtb__18, dtb__19) -> false
  | Frontend_dAst.C_Pat_PAs (dtb__20, dtb__21, dtb__22) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__23) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__24, dtb__25) -> true
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Elab/Coverage.vuna"
let v_isWildHead = (fun (p : Frontend_dAst.t_Pat) -> (v_patIsBinder (v_patHead p)))

# 108 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_defaultRows = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__26 with
  | B_dData_dList.C_List_Nil -> (v_defaultRows dtb__27)
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (v_isWildHead dtb__28) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (v_defaultRows dtb__27))) else (v_defaultRows dtb__27))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_concatMapRow = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List) -> Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> ((B_dData_dList.v_append (mc0 dtb__30)) ((v_concatMapRow mc0) dtb__31))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializeRow = (fun (mc0 : int) (mc1 : string) (mc2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match (v_patHead dtb__32) with
  | Frontend_dAst.C_Pat_PCon (dtb__34, dtb__35, dtb__36) -> (if (dtb__34 = mc1) then (B_dData_dList.C_List__x58__x58_ (((B_dData_dList.v_append dtb__35) dtb__33), B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | Frontend_dAst.C_Pat_PVar (dtb__37, dtb__38) -> (B_dData_dList.C_List__x58__x58_ (((B_dData_dList.v_append (v_wilds mc0)) dtb__33), B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PWild (dtb__39) -> (B_dData_dList.C_List__x58__x58_ (((B_dData_dList.v_append (v_wilds mc0)) dtb__33), B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PAs (dtb__40, dtb__41, dtb__42) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__43, dtb__44) -> (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__43 = 0) then (B_dData_dList.C_List__x58__x58_ (dtb__33, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__43 > 0) then (B_dData_dList.C_List__x58__x58_ ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__43 - 1), dtb__44)), dtb__33)), B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil) else B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Pat_PStr (dtb__45, dtb__46) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PRecord (dtb__47, dtb__48, dtb__49) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializeCtor = (fun (ar : int) (cname : string) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> ((v_concatMapRow ((v_specializeRow ar) cname)) rows))

# 138 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasNilRow = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_hasNilRow dtb__51)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_lookupEntry = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__52 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 } -> (if (dtb__54 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__55)) else ((v_lookupEntry mc0) dtb__53))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Elab/Coverage.vuna"
let v_entryMatches = (fun (mc0 : string) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__56; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__57; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__58 } -> (((B_dClass_dEq.v__x47__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt)) ((v_lookupEntry mc0) dtb__58)) B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfEntry = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__59; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__60; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__61 } -> (if dtb__60 then (C_CtorFamily_CtorFamilyJudgeable (dtb__61)) else (C_CtorFamily_CtorFamilyIndexed (dtb__61)))
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorFamily = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (cname : string) -> (let nd_uscrut2 = ((B_dData_dList.v_filter (v_entryMatches cname)) table) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__63 with
  | B_dData_dList.C_List_Nil -> (v_familyOfEntry dtb__62)
  | _ -> C_CtorFamily_CtorFamilyUnknown
)
  | _ -> C_CtorFamily_CtorFamilyUnknown
)))

# 174 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorNeedsReachOracle = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__64) -> false
  | _ -> true
))

# 180 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyCtors = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__65) -> (B_dData_dMaybe.C_Maybe_Just (dtb__65))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 200 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfEntryMaybe = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__66; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__67; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__68 } -> (if dtb__67 then (B_dData_dMaybe.C_Maybe_Just (dtb__68)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasShortCtor = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (match dtb__69 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__71; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__72 } -> (if ((Frontend_dAst.v_ctorShortName dtb__71) = mc0) then true else ((v_hasShortCtor mc0) dtb__70))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_anyShortCtor = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (if ((v_hasShortCtor dtb__73) mc1) then true else ((v_anyShortCtor dtb__74) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 196 "Vuna/Compiler/Elab/Coverage.vuna"
let v_entryHasShort = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__75; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__76; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__77 } -> ((v_anyShortCtor mc0) dtb__77)
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfShortCtors = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (shorts : string B_dData_dList.t_List) -> (let nd_uscrut2 = ((B_dData_dList.v_filter (v_entryHasShort shorts)) table) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__79 with
  | B_dData_dList.C_List_Nil -> (v_familyOfEntryMaybe dtb__78)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 220 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_findShortCtor = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((B_dData_dList.v_memName (Frontend_dAst.v_ctorShortName (B_dData_dTuple_dOps.v_firstOf dtb__80))) mc1) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf dtb__80))) else ((v_findShortCtor dtb__81) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Elab/Coverage.vuna"
let v_sentinelCtorIn = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (h : string) -> (let nd_uscrut2 = (Frontend_dReserved.v_classify h) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (match dtb__82 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_findShortCtor ctors) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((v_findShortCtor ctors) (B_dData_dList.C_List__x58__x58_ ("Nil", B_dData_dList.C_List_Nil)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (h))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (h))
)))

# 226 "Vuna/Compiler/Elab/Coverage.vuna"
let v_orderedCtors = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (heads : string B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dTuple.t_Tuple2) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic e))) heads)))) ctors)) ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dTuple.t_Tuple2) -> ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf (Obj.magic e))) heads))) ctors)))

# 232 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_takePats = (fun (n : int) (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (B_dData_dList.C_List__x58__x58_ (dtb__83, ((v_takePats (n - 1)) dtb__84)))
  | _ -> failwith "DT: impossible branch"
)))

# 241 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_dropPats = (fun (n : int) (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> ((v_dropPats (n - 1)) dtb__86)
  | _ -> failwith "DT: impossible branch"
)))

# 264 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_coverageWitness = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (pending : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut5 = fuel in (let dtnat__87 = nd_uscrut5 in (if (dtnat__87 = 0) then C_Witness_WitnessUnknown else (let dtb__88 = (dtnat__87 - 1) in (match pending with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> ((((((v_coverageCtorTries table) dtb__88) dtb__89) rows) qs) false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match qs with
  | B_dData_dList.C_List_Nil -> (if (v_hasNilRow rows) then C_Witness_WitnessProved else (C_Witness_WitnessMissing (B_dData_dList.C_List_Nil)))
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> (match (((((v_coverageWitness table) dtb__88) B_dData_dMaybe.C_Maybe_Nothing) (v_defaultRows rows)) dtb__91) with
  | C_Witness_WitnessMissing (dtb__92) -> (C_Witness_WitnessMissing ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), dtb__92))))
  | dtb__93 -> dtb__93
)
  | B_dData_dList.C_List__x58__x58_ (dtb__94, dtb__95) -> (match ((v_familyCtors table) dtb__94) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_Witness_WitnessUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (((((v_coverageWitness table) dtb__88) (B_dData_dMaybe.C_Maybe_Just (((v_orderedCtors dtb__96) (v_ctorHeadsOf rows))))) rows) dtb__91)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 295 "Vuna/Compiler/Elab/Coverage.vuna"
and v_coverageCtorTries = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : bool) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (let ar = (B_dData_dTuple_dOps.v_secondOf dtb__97) in (let deeper = (((((v_coverageWitness mc0) mc1) B_dData_dMaybe.C_Maybe_Nothing) (((v_specializeCtor ar) (B_dData_dTuple_dOps.v_firstOf dtb__97)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) in (match deeper with
  | C_Witness_WitnessMissing (dtb__99) -> (C_Witness_WitnessMissing ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon ((B_dData_dTuple_dOps.v_firstOf dtb__97), ((v_takePats ar) dtb__99), (Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), ((v_dropPats ar) dtb__99)))))
  | C_Witness_WitnessProved -> ((((((v_coverageCtorTries mc0) mc1) dtb__98) mc3) mc4) mc5)
  | C_Witness_WitnessUnknown -> ((((((v_coverageCtorTries mc0) mc1) dtb__98) mc3) mc4) true)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (if mc5 then C_Witness_WitnessUnknown else C_Witness_WitnessProved)
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_clauseCover = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut4 = fuel in (let dtnat__100 = nd_uscrut4 in (if (dtnat__100 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__101 = (dtnat__100 - 1) in (match qs with
  | B_dData_dList.C_List_Nil -> (if (v_hasNilRow rows) then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing)
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (match (v_patHead dtb__102) with
  | Frontend_dAst.C_Pat_PCon (dtb__104, dtb__105, dtb__106) -> ((((v_clauseCover table) dtb__101) (((v_specializeCtor (B_dData_dList.v_length dtb__105)) dtb__104) rows)) ((B_dData_dList.v_append dtb__105) dtb__103))
  | Frontend_dAst.C_Pat_PRecord (dtb__107, dtb__108, dtb__109) -> C_CoverVerdict_CoverUnknown
  | Frontend_dAst.C_Pat_PInt (dtb__110, dtb__111) -> (if (v_hasNatCtorHead rows) then (if (dtb__110 = 0) then ((((v_clauseCover table) dtb__101) rows) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natZeroCtor, B_dData_dList.C_List_Nil, dtb__111)), dtb__103))) else ((((v_clauseCover table) dtb__101) rows) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natSuccCtor, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__110 - 1), dtb__111)), B_dData_dList.C_List_Nil)), dtb__111)), dtb__103)))) else ((((v_clauseCover table) dtb__101) (v_defaultRows rows)) dtb__103))
  | Frontend_dAst.C_Pat_PStr (dtb__112, dtb__113) -> ((((v_clauseCover table) dtb__101) (v_defaultRows rows)) dtb__103)
  | Frontend_dAst.C_Pat_PVar (dtb__114, dtb__115) -> ((((v_coverVarColumn table) dtb__101) rows) dtb__103)
  | Frontend_dAst.C_Pat_PWild (dtb__116) -> ((((v_coverVarColumn table) dtb__101) rows) dtb__103)
  | Frontend_dAst.C_Pat_PAs (dtb__117, dtb__118, dtb__119) -> ((((v_coverVarColumn table) dtb__101) rows) dtb__103)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 369 "Vuna/Compiler/Elab/Coverage.vuna"
and v_coverVarColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qsRest : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | B_dData_dList.C_List__x58__x58_ (dtb__120, dtb__121) -> (match ((v_familyCtors table) dtb__120) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__122) (v_ctorHeadsOf rows))) rows) qsRest) C_CoverVerdict_CoverProved)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 387 "Vuna/Compiler/Elab/Coverage.vuna"
and v_clauseCoverCtorsGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : t_CoverVerdict) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (let ar = (B_dData_dTuple_dOps.v_secondOf dtb__123) in (match ((((v_clauseCover mc0) mc1) (((v_specializeCtor ar) (B_dData_dTuple_dOps.v_firstOf dtb__123)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) with
  | C_CoverVerdict_CoverMissing -> C_CoverVerdict_CoverMissing
  | C_CoverVerdict_CoverUnknown -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__124) mc3) mc4) C_CoverVerdict_CoverUnknown)
  | C_CoverVerdict_CoverProved -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__124) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_filterReachable = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (if ((B_dData_dList.v_memName (B_dData_dTuple_dOps.v_firstOf dtb__125)) mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__125, ((v_filterReachable mc0) dtb__126))) else ((v_filterReachable mc0) dtb__126))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Compiler/Elab/Coverage.vuna"
let v_clauseCoverRootReach = (fun (ctors : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (reachable : string B_dData_dList.t_List) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qsRest : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | dtb__127 -> (match ((v_filterReachable reachable) ctors) with
  | B_dData_dList.C_List_Nil -> C_CoverVerdict_CoverUnknown
  | dtb__128 -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__128) dtb__127)) rows) qsRest) C_CoverVerdict_CoverProved)
)
))

# 422 "Vuna/Compiler/Elab/Coverage.vuna"
let v_clauseCoverWith = (fun (mc0 : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (match dtb__129 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 } -> (let nd_uscrut11 = mc2 in (let dtnat__132 = nd_uscrut11 in (if (dtnat__132 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__133 = (dtnat__132 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (match (v_patHead dtb__134) with
  | Frontend_dAst.C_Pat_PVar (dtb__136, dtb__137) -> ((((((v_clauseCoverRootReach dtb__130) dtb__131) mc1) dtb__133) mc3) dtb__135)
  | Frontend_dAst.C_Pat_PWild (dtb__138) -> ((((((v_clauseCoverRootReach dtb__130) dtb__131) mc1) dtb__133) mc3) dtb__135)
  | Frontend_dAst.C_Pat_PAs (dtb__139, dtb__140, dtb__141) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PCon (dtb__142, dtb__143, dtb__144) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PInt (dtb__145, dtb__146) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PStr (dtb__147, dtb__148) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PRecord (dtb__149, dtb__150, dtb__151) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_patNodes = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__152, dtb__153, dtb__154) -> (1 + (v_patNodesFields dtb__153))
  | Frontend_dAst.C_Pat_PAs (dtb__155, dtb__156, dtb__157) -> (1 + (v_patNodes dtb__156))
  | Frontend_dAst.C_Pat_PCon (dtb__158, dtb__159, dtb__160) -> (1 + (v_patNodesList dtb__159))
  | _ -> 1
))
# 447 "Vuna/Compiler/Elab/Coverage.vuna"
and v_patNodesList = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> ((v_patNodes dtb__161) + (v_patNodesList dtb__162))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 451 "Vuna/Compiler/Elab/Coverage.vuna"
and v_patNodesFields = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (match dtb__163 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 } -> ((v_patNodes dtb__166) + (v_patNodesFields dtb__164))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_matrixNodes = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> ((v_patNodesList dtb__167) + (v_matrixNodes dtb__168))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 466 "Vuna/Compiler/Elab/Coverage.vuna"
let v_coverageFuelMax = 1000000

# 460 "Vuna/Compiler/Elab/Coverage.vuna"
let v_coverageFuelFor = (fun (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (let scaled = (256 + (4 * (v_matrixNodes clauses))) in (if (scaled > v_coverageFuelMax) then v_coverageFuelMax else scaled)))

# 474 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_allSameLen = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if ((B_dData_dList.v_length dtb__169) = mc0) then ((v_allSameLen mc0) dtb__170) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Elab/Coverage.vuna"
let v_uniformArity = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> ((v_allSameLen (B_dData_dList.v_length dtb__171)) dtb__172)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Elab/Coverage.vuna"
let v_matrixArity = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.v_length dtb__173)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Elab/Coverage.vuna"
let v_matrixWitness = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (if (v_uniformArity clauses) then (((((v_coverageWitness table) (bi_natFromInt (v_coverageFuelFor clauses))) B_dData_dMaybe.C_Maybe_Nothing) clauses) (v_wilds (v_matrixArity clauses))) else C_Witness_WitnessUnknown))

# 511 "Vuna/Compiler/Elab/Coverage.vuna"
let v_witnessNamesCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (match (v_patHead dtb__175) with
  | Frontend_dAst.C_Pat_PCon (dtb__177, dtb__178, dtb__179) -> true
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 523 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_renderPatIn = (fun (fuel : int) (paren : bool) (p : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then "_" else (match (v_patHead p) with
  | Frontend_dAst.C_Pat_PCon (dtb__180, dtb__181, dtb__182) -> (if ((B_dData_dList.v_length dtb__181) = 0) then dtb__180 else (let body = (String.concat "" [dtb__180; " "; ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn (fuel - 1)) true)) dtb__181))]) in (if paren then (String.concat "" ["("; body; ")"]) else body)))
  | Frontend_dAst.C_Pat_PVar (dtb__183, dtb__184) -> "_"
  | Frontend_dAst.C_Pat_PWild (dtb__185) -> "_"
  | Frontend_dAst.C_Pat_PInt (dtb__186, dtb__187) -> (string_of_int dtb__186)
  | Frontend_dAst.C_Pat_PStr (dtb__188, dtb__189) -> (String.concat "" ["\""; dtb__188; "\""])
  | Frontend_dAst.C_Pat_PRecord (dtb__190, dtb__191, dtb__192) -> (String.concat "" ["{ "; dtb__190; " }"])
  | Frontend_dAst.C_Pat_PAs (dtb__193, dtb__194, dtb__195) -> (((v_renderPatIn (fuel - 1)) paren) dtb__194)
  | _ -> failwith "DT: impossible branch"
)))

# 520 "Vuna/Compiler/Elab/Coverage.vuna"
let v_renderPat = (fun (p : Frontend_dAst.t_Pat) -> (((v_renderPatIn 64) false) p))

# 543 "Vuna/Compiler/Elab/Coverage.vuna"
let v_renderWitness = (fun (ws : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn 64) true)) ws)))

# 494 "Vuna/Compiler/Elab/Coverage.vuna"
let v_improveDiag = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((d).Base_dDiag.f_Diagnostic_diagCode <> "TC_NotExhaustive") then d else (match ((v_matrixWitness table) clauses) with
  | C_Witness_WitnessMissing (dtb__196) -> (if (v_witnessNamesCtor dtb__196) then (let rx = (v_renderWitness dtb__196) in ((Base_dDiag.v_withFallbackSpan sp) ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive (rx))) (B_dData_dVec.C_Vec__x58__x58_ (rx, B_dData_dVec.C_Vec_Nil))))) else d)
  | _ -> d
)))

# 490 "Vuna/Compiler/Elab/Coverage.vuna"
let v_improveExhaustive = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : (int) -> Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc2 : Base_dSource.t_Span) mc3 -> (match mc3 with
  | Base_dDiag.C_Check_ErrC (dtb__197) -> (Base_dDiag.C_Check_ErrC (((((v_improveDiag mc0) (mc1 0)) mc2) dtb__197)))
  | Base_dDiag.C_Check_OkC (dtb__198) -> (Base_dDiag.C_Check_OkC (dtb__198))
  | _ -> failwith "DT: impossible branch"
))
