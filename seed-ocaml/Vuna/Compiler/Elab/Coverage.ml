open Vuna_runtime
type t_CoverVerdict = C_CoverVerdict_CoverProved | C_CoverVerdict_CoverMissing | C_CoverVerdict_CoverUnknown
and t_CtorFamily = C_CtorFamily_CtorFamilyJudgeable of ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_CtorFamily_CtorFamilyIndexed of ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) | C_CtorFamily_CtorFamilyUnknown
and t_Witness = C_Witness_WitnessProved | C_Witness_WitnessMissing of (Frontend_dAst.t_Pat B_dData_dList.t_List) | C_Witness_WitnessUnknown

# 44 "Vuna/Compiler/Elab/Coverage.vuna"
let v_emptyPatSpan = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 60 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializationCover = (fun (mc0 : bool) -> (if mc0 then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing))

# 65 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_wilds = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), (v_wilds (n - 1))))))

# 69 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_patHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__0, dtb__1, dtb__2) -> (v_patHead dtb__1)
  | _ -> mc0
))

# 73 "Vuna/Compiler/Elab/Coverage.vuna"
let v_headCtorName = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (match (v_patHead dtb__3) with
  | Frontend_dAst.C_Pat_PCon (dtb__5, dtb__6, dtb__7) -> (B_dData_dMaybe.C_Maybe_Just (dtb__5))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorHeadsOf = (fun (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (B_dData_dList.v_nubNames ((B_dData_dList.v_mapMaybe v_headCtorName) rows)))

# 86 "Vuna/Compiler/Elab/Coverage.vuna"
let v_hasNatCtorHead = (fun (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (dtb__8 = Base_dIntrinsics.v_natZeroCtor) then true else (dtb__8 = Base_dIntrinsics.v_natSuccCtor))
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Elab/Coverage.vuna"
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

# 105 "Vuna/Compiler/Elab/Coverage.vuna"
let v_isWildHead = (fun (p : Frontend_dAst.t_Pat) -> (v_patIsBinder (v_patHead p)))

# 109 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_defaultRows = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__26 with
  | B_dData_dList.C_List_Nil -> (v_defaultRows dtb__27)
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if (v_isWildHead dtb__28) then (B_dData_dList.C_List__x58__x58_ (dtb__29, (v_defaultRows dtb__27))) else (v_defaultRows dtb__27))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_concatMapRow = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List) -> Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> ((B_dData_dList.v_append (mc0 dtb__30)) ((v_concatMapRow mc0) dtb__31))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Elab/Coverage.vuna"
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

# 117 "Vuna/Compiler/Elab/Coverage.vuna"
let v_specializeCtor = (fun (ar : int) (cname : string) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> ((v_concatMapRow ((v_specializeRow ar) cname)) rows))

# 139 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasNilRow = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> (v_hasNilRow dtb__51)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_lookupEntry = (fun (mc0 : string) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (match dtb__52 with
  | { B_dData_dPair.f_Pair_first = dtb__54; B_dData_dPair.f_Pair_second = dtb__55 } -> (if (dtb__54 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__55)) else ((v_lookupEntry mc0) dtb__53))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorFamily = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (cname : string) -> (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (e : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (((B_dClass_dEq.v__x47__x61_ (B_dData_dMaybe.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dInt.v_Eq_u3a1097edcb32d251_uInt)) ((v_lookupEntry cname) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf (Obj.magic e))))) B_dData_dMaybe.C_Maybe_Nothing))) table) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__57 with
  | B_dData_dList.C_List_Nil -> (if (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__56)) then (C_CtorFamily_CtorFamilyJudgeable ((B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__56)))) else (C_CtorFamily_CtorFamilyIndexed ((B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__56)))))
  | _ -> C_CtorFamily_CtorFamilyUnknown
)
  | _ -> C_CtorFamily_CtorFamilyUnknown
)))

# 170 "Vuna/Compiler/Elab/Coverage.vuna"
let v_ctorNeedsReachOracle = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__58) -> false
  | _ -> true
))

# 176 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyCtors = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (cname : string) -> (match ((v_ctorFamily table) cname) with
  | C_CtorFamily_CtorFamilyJudgeable (dtb__59) -> (B_dData_dMaybe.C_Maybe_Just (dtb__59))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 195 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_hasShortCtor = (fun (mc0 : string) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__60, dtb__61) -> (match dtb__60 with
  | { B_dData_dPair.f_Pair_first = dtb__62; B_dData_dPair.f_Pair_second = dtb__63 } -> (if ((Frontend_dAst.v_ctorShortName dtb__62) = mc0) then true else ((v_hasShortCtor mc0) dtb__61))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_anyShortCtor = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (if ((v_hasShortCtor dtb__64) mc1) then true else ((v_anyShortCtor dtb__65) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Elab/Coverage.vuna"
let v_familyOfShortCtors = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (shorts : string B_dData_dList.t_List) -> (let nd_uscrut2 = ((B_dData_dList.v_filter (fun (e : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((v_anyShortCtor shorts) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf (Obj.magic e)))))) table) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | B_dData_dList.C_List_Nil -> (if (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf dtb__66)) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__66)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 207 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_findShortCtor = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__68, dtb__69) -> (if ((B_dData_dList.v_memName (Frontend_dAst.v_ctorShortName (B_dData_dPair.v_firstOf dtb__68))) mc1) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_firstOf dtb__68))) else ((v_findShortCtor dtb__69) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 200 "Vuna/Compiler/Elab/Coverage.vuna"
let v_sentinelCtorIn = (fun (ctors : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (h : string) -> (let nd_uscrut2 = (Frontend_dReserved.v_classify h) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (match dtb__70 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((v_findShortCtor ctors) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((v_findShortCtor ctors) (B_dData_dList.C_List__x58__x58_ ("Nil", B_dData_dList.C_List_Nil)))
  | _ -> (B_dData_dMaybe.C_Maybe_Just (h))
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (h))
)))

# 213 "Vuna/Compiler/Elab/Coverage.vuna"
let v_orderedCtors = (fun (ctors : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (heads : string B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dPair.t_Pair) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf (Obj.magic e))) heads)))) ctors)) ((B_dData_dList.v_filter (fun (e : (string, int) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf (Obj.magic e))) heads))) ctors)))

# 219 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_takePats = (fun (n : int) (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (B_dData_dList.C_List__x58__x58_ (dtb__71, ((v_takePats (n - 1)) dtb__72)))
  | _ -> failwith "DT: impossible branch"
)))

# 228 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_dropPats = (fun (n : int) (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> ((v_dropPats (n - 1)) dtb__74)
  | _ -> failwith "DT: impossible branch"
)))

# 251 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_coverageWitness = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (pending : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut5 = fuel in (let dtnat__75 = nd_uscrut5 in (if (dtnat__75 = 0) then C_Witness_WitnessUnknown else (let dtb__76 = (dtnat__75 - 1) in (match pending with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> ((((((v_coverageCtorTries table) dtb__76) dtb__77) rows) qs) false)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match qs with
  | B_dData_dList.C_List_Nil -> (if (v_hasNilRow rows) then C_Witness_WitnessProved else (C_Witness_WitnessMissing (B_dData_dList.C_List_Nil)))
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> (match (((((v_coverageWitness table) dtb__76) B_dData_dMaybe.C_Maybe_Nothing) (v_defaultRows rows)) dtb__79) with
  | C_Witness_WitnessMissing (dtb__80) -> (C_Witness_WitnessMissing ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), dtb__80))))
  | dtb__81 -> dtb__81
)
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (match ((v_familyCtors table) dtb__82) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_Witness_WitnessUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (((((v_coverageWitness table) dtb__76) (B_dData_dMaybe.C_Maybe_Just (((v_orderedCtors dtb__84) (v_ctorHeadsOf rows))))) rows) dtb__79)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 282 "Vuna/Compiler/Elab/Coverage.vuna"
and v_coverageCtorTries = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : bool) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__85, dtb__86) -> (let ar = (B_dData_dPair.v_secondOf dtb__85) in (let deeper = (((((v_coverageWitness mc0) mc1) B_dData_dMaybe.C_Maybe_Nothing) (((v_specializeCtor ar) (B_dData_dPair.v_firstOf dtb__85)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) in (match deeper with
  | C_Witness_WitnessMissing (dtb__87) -> (C_Witness_WitnessMissing ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon ((B_dData_dPair.v_firstOf dtb__85), ((v_takePats ar) dtb__87), (Frontend_dAst.v_detachedNodeRef v_emptyPatSpan))), ((v_dropPats ar) dtb__87)))))
  | C_Witness_WitnessProved -> ((((((v_coverageCtorTries mc0) mc1) dtb__86) mc3) mc4) mc5)
  | C_Witness_WitnessUnknown -> ((((((v_coverageCtorTries mc0) mc1) dtb__86) mc3) mc4) true)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (if mc5 then C_Witness_WitnessUnknown else C_Witness_WitnessProved)
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_clauseCover = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qs : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (let nd_uscrut4 = fuel in (let dtnat__88 = nd_uscrut4 in (if (dtnat__88 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__89 = (dtnat__88 - 1) in (match qs with
  | B_dData_dList.C_List_Nil -> (if (v_hasNilRow rows) then C_CoverVerdict_CoverProved else C_CoverVerdict_CoverMissing)
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match (v_patHead dtb__90) with
  | Frontend_dAst.C_Pat_PCon (dtb__92, dtb__93, dtb__94) -> ((((v_clauseCover table) dtb__89) (((v_specializeCtor (B_dData_dList.v_length dtb__93)) dtb__92) rows)) ((B_dData_dList.v_append dtb__93) dtb__91))
  | Frontend_dAst.C_Pat_PRecord (dtb__95, dtb__96, dtb__97) -> C_CoverVerdict_CoverUnknown
  | Frontend_dAst.C_Pat_PInt (dtb__98, dtb__99) -> (if (v_hasNatCtorHead rows) then (if (dtb__98 = 0) then ((((v_clauseCover table) dtb__89) rows) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natZeroCtor, B_dData_dList.C_List_Nil, dtb__99)), dtb__91))) else ((((v_clauseCover table) dtb__89) rows) (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PCon (Base_dIntrinsics.v_natSuccCtor, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__98 - 1), dtb__99)), B_dData_dList.C_List_Nil)), dtb__99)), dtb__91)))) else ((((v_clauseCover table) dtb__89) (v_defaultRows rows)) dtb__91))
  | Frontend_dAst.C_Pat_PStr (dtb__100, dtb__101) -> ((((v_clauseCover table) dtb__89) (v_defaultRows rows)) dtb__91)
  | Frontend_dAst.C_Pat_PVar (dtb__102, dtb__103) -> ((((v_coverVarColumn table) dtb__89) rows) dtb__91)
  | Frontend_dAst.C_Pat_PWild (dtb__104) -> ((((v_coverVarColumn table) dtb__89) rows) dtb__91)
  | Frontend_dAst.C_Pat_PAs (dtb__105, dtb__106, dtb__107) -> ((((v_coverVarColumn table) dtb__89) rows) dtb__91)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))
# 356 "Vuna/Compiler/Elab/Coverage.vuna"
and v_coverVarColumn = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qsRest : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match ((v_familyCtors table) dtb__108) with
  | B_dData_dMaybe.C_Maybe_Nothing -> C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__110) (v_ctorHeadsOf rows))) rows) qsRest) C_CoverVerdict_CoverProved)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 374 "Vuna/Compiler/Elab/Coverage.vuna"
and v_clauseCoverCtorsGo = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc5 : t_CoverVerdict) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (let ar = (B_dData_dPair.v_secondOf dtb__111) in (match ((((v_clauseCover mc0) mc1) (((v_specializeCtor ar) (B_dData_dPair.v_firstOf dtb__111)) mc3)) ((B_dData_dList.v_append (v_wilds ar)) mc4)) with
  | C_CoverVerdict_CoverMissing -> C_CoverVerdict_CoverMissing
  | C_CoverVerdict_CoverUnknown -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__112) mc3) mc4) C_CoverVerdict_CoverUnknown)
  | C_CoverVerdict_CoverProved -> ((((((v_clauseCoverCtorsGo mc0) mc1) dtb__112) mc3) mc4) mc5)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc5
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Elab/Coverage.vuna"
let[@tail_mod_cons] rec v_filterReachable = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (if ((B_dData_dList.v_memName (B_dData_dPair.v_firstOf dtb__113)) mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__113, ((v_filterReachable mc0) dtb__114))) else ((v_filterReachable mc0) dtb__114))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 391 "Vuna/Compiler/Elab/Coverage.vuna"
let v_clauseCoverRootReach = (fun (ctors : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (reachable : string B_dData_dList.t_List) (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (fuel : int) (rows : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (qsRest : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match (v_ctorHeadsOf rows) with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover table) fuel) (v_defaultRows rows)) qsRest)
  | dtb__115 -> (match ((v_filterReachable reachable) ctors) with
  | B_dData_dList.C_List_Nil -> C_CoverVerdict_CoverUnknown
  | dtb__116 -> ((((((v_clauseCoverCtorsGo table) fuel) ((v_orderedCtors dtb__116) dtb__115)) rows) qsRest) C_CoverVerdict_CoverProved)
)
))

# 409 "Vuna/Compiler/Elab/Coverage.vuna"
let v_clauseCoverWith = (fun (mc0 : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (mc1 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match dtb__117 with
  | { B_dData_dPair.f_Pair_first = dtb__118; B_dData_dPair.f_Pair_second = dtb__119 } -> (let nd_uscrut11 = mc2 in (let dtnat__120 = nd_uscrut11 in (if (dtnat__120 = 0) then C_CoverVerdict_CoverUnknown else (let dtb__121 = (dtnat__120 - 1) in (match mc4 with
  | B_dData_dList.C_List_Nil -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match (v_patHead dtb__122) with
  | Frontend_dAst.C_Pat_PVar (dtb__124, dtb__125) -> ((((((v_clauseCoverRootReach dtb__118) dtb__119) mc1) dtb__121) mc3) dtb__123)
  | Frontend_dAst.C_Pat_PWild (dtb__126) -> ((((((v_clauseCoverRootReach dtb__118) dtb__119) mc1) dtb__121) mc3) dtb__123)
  | Frontend_dAst.C_Pat_PAs (dtb__127, dtb__128, dtb__129) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PCon (dtb__130, dtb__131, dtb__132) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PInt (dtb__133, dtb__134) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PStr (dtb__135, dtb__136) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | Frontend_dAst.C_Pat_PRecord (dtb__137, dtb__138, dtb__139) -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_clauseCover mc1) mc2) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_patNodes = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__140, dtb__141, dtb__142) -> (1 + (v_patNodesFields dtb__141))
  | Frontend_dAst.C_Pat_PAs (dtb__143, dtb__144, dtb__145) -> (1 + (v_patNodes dtb__144))
  | Frontend_dAst.C_Pat_PCon (dtb__146, dtb__147, dtb__148) -> (1 + (v_patNodesList dtb__147))
  | _ -> 1
))
# 434 "Vuna/Compiler/Elab/Coverage.vuna"
and v_patNodesList = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> ((v_patNodes dtb__149) + (v_patNodesList dtb__150))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 438 "Vuna/Compiler/Elab/Coverage.vuna"
and v_patNodesFields = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (match dtb__151 with
  | { B_dData_dPair.f_Pair_first = dtb__153; B_dData_dPair.f_Pair_second = dtb__154 } -> ((v_patNodes dtb__154) + (v_patNodesFields dtb__152))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_matrixNodes = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> ((v_patNodesList dtb__155) + (v_matrixNodes dtb__156))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Elab/Coverage.vuna"
let v_coverageFuelMax = 1000000

# 447 "Vuna/Compiler/Elab/Coverage.vuna"
let v_coverageFuelFor = (fun (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (let scaled = (256 + (4 * (v_matrixNodes clauses))) in (if (scaled > v_coverageFuelMax) then v_coverageFuelMax else scaled)))

# 461 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_allSameLen = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if ((B_dData_dList.v_length dtb__157) = mc0) then ((v_allSameLen mc0) dtb__158) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Elab/Coverage.vuna"
let v_uniformArity = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> ((v_allSameLen (B_dData_dList.v_length dtb__159)) dtb__160)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vuna/Compiler/Elab/Coverage.vuna"
let v_matrixArity = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (B_dData_dList.v_length dtb__161)
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Elab/Coverage.vuna"
let v_matrixWitness = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) -> (if (v_uniformArity clauses) then (((((v_coverageWitness table) (bi_natFromInt (v_coverageFuelFor clauses))) B_dData_dMaybe.C_Maybe_Nothing) clauses) (v_wilds (v_matrixArity clauses))) else C_Witness_WitnessUnknown))

# 498 "Vuna/Compiler/Elab/Coverage.vuna"
let v_witnessNamesCtor = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (match (v_patHead dtb__163) with
  | Frontend_dAst.C_Pat_PCon (dtb__165, dtb__166, dtb__167) -> true
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Elab/Coverage.vuna"
let rec v_renderPatIn = (fun (fuel : int) (paren : bool) (p : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then "_" else (match (v_patHead p) with
  | Frontend_dAst.C_Pat_PCon (dtb__168, dtb__169, dtb__170) -> (if ((B_dData_dList.v_length dtb__169) = 0) then dtb__168 else (let body = (String.concat "" [dtb__168; " "; ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn (fuel - 1)) true)) dtb__169))]) in (if paren then (String.concat "" ["("; body; ")"]) else body)))
  | Frontend_dAst.C_Pat_PVar (dtb__171, dtb__172) -> "_"
  | Frontend_dAst.C_Pat_PWild (dtb__173) -> "_"
  | Frontend_dAst.C_Pat_PInt (dtb__174, dtb__175) -> (string_of_int dtb__174)
  | Frontend_dAst.C_Pat_PStr (dtb__176, dtb__177) -> (String.concat "" ["\""; dtb__176; "\""])
  | Frontend_dAst.C_Pat_PRecord (dtb__178, dtb__179, dtb__180) -> (String.concat "" ["{ "; dtb__178; " }"])
  | Frontend_dAst.C_Pat_PAs (dtb__181, dtb__182, dtb__183) -> (((v_renderPatIn (fuel - 1)) paren) dtb__182)
  | _ -> failwith "DT: impossible branch"
)))

# 507 "Vuna/Compiler/Elab/Coverage.vuna"
let v_renderPat = (fun (p : Frontend_dAst.t_Pat) -> (((v_renderPatIn 64) false) p))

# 530 "Vuna/Compiler/Elab/Coverage.vuna"
let v_renderWitness = (fun (ws : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((B_dData_dString.v_join " ") ((B_dData_dList.v_map ((v_renderPatIn 64) true)) ws)))

# 481 "Vuna/Compiler/Elab/Coverage.vuna"
let v_improveDiag = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (sp : Base_dSource.t_Span) (d : Base_dDiag.t_Diagnostic) -> (if ((d).Base_dDiag.f_Diagnostic_diagCode <> "TC_NotExhaustive") then d else (match ((v_matrixWitness table) clauses) with
  | C_Witness_WitnessMissing (dtb__184) -> (if (v_witnessNamesCtor dtb__184) then (let rx = (v_renderWitness dtb__184) in ((Base_dDiag.v_withFallbackSpan sp) ((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_NotExhaustive (rx))) (B_dData_dVec.C_Vec__x58__x58_ (rx, B_dData_dVec.C_Vec_Nil))))) else d)
  | _ -> d
)))

# 477 "Vuna/Compiler/Elab/Coverage.vuna"
let v_improveExhaustive = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (int) -> Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc2 : Base_dSource.t_Span) mc3 -> (match mc3 with
  | Base_dDiag.C_Check_ErrC (dtb__185) -> (Base_dDiag.C_Check_ErrC (((((v_improveDiag mc0) (mc1 0)) mc2) dtb__185)))
  | Base_dDiag.C_Check_OkC (dtb__186) -> (Base_dDiag.C_Check_OkC (dtb__186))
  | _ -> failwith "DT: impossible branch"
))
