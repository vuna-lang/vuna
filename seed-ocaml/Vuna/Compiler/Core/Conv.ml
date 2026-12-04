open Vuna_runtime
type t_StuckPair = { f_StuckPair_pairDepth : int; f_StuckPair_pairSols : int; f_StuckPair_pairLeft : Core_dTerm.t_Value; f_StuckPair_pairRight : Core_dTerm.t_Value }

# 86 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatCtorName = (fun (c : string) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then true else (c = Base_dIntrinsics.v_natSuccCtor)))

# 91 "Vuna/Compiler/Core/Conv.vuna"
let v_sameNatValue = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> (dtb__0 = dtb__1)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatLikeHead = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__2) -> (match dtb__2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__3, dtb__4) -> (dtb__3 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__5, dtb__6) -> (dtb__5 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
))

# 101 "Vuna/Compiler/Core/Conv.vuna"
let v_isNatLikeValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__7, dtb__8) -> (v_isNatLikeHead dtb__7)
  | Core_dTerm.C_Value_VNeutral (dtb__9) -> (match dtb__9 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__10, dtb__11) -> (v_isNatCtorName dtb__10)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__12, dtb__13) -> (v_isNatCtorName dtb__12)
  | Core_dTerm.C_Value_VNat (dtb__14) -> true
  | _ -> false
))

# 124 "Vuna/Compiler/Core/Conv.vuna"
let v_convFuelBase = 4096

# 177 "Vuna/Compiler/Core/Conv.vuna"
let v_isNilList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 181 "Vuna/Compiler/Core/Conv.vuna"
let v_sameNeutralAtom = (fun (mc0 : Core_dTerm.t_Neutral) (mc1 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NVar (dtb__15, dtb__16, dtb__17) -> (match mc1 with
  | Core_dTerm.C_Neutral_NVar (dtb__18, dtb__19, dtb__20) -> (if (if (if (dtb__15 = dtb__18) then (dtb__16 = dtb__19) else false) then (v_isNilList dtb__17) else false) then (v_isNilList dtb__20) else false)
  | _ -> false
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__21, dtb__22) -> (match mc1 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__23, dtb__24) -> (if (if (dtb__21 = dtb__23) then (v_isNilList dtb__22) else false) then (v_isNilList dtb__24) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 27 "Vuna/Compiler/Core/Conv.vuna"
let v_fastSame = (fun (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match a with
  | Core_dTerm.C_Value_VType (dtb__25) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__26) -> ((Core_dTerm.v_levelEq dtb__25) dtb__26)
  | _ -> false
)
  | Core_dTerm.C_Value_VInt (dtb__27) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__28) -> (dtb__27 = dtb__28)
  | _ -> false
)
  | Core_dTerm.C_Value_VNat (dtb__29) -> (match b with
  | Core_dTerm.C_Value_VNat (dtb__30) -> (dtb__29 = dtb__30)
  | _ -> ((v_sameNatValue a) b)
)
  | Core_dTerm.C_Value_VStr (dtb__31) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__32) -> (dtb__31 = dtb__32)
  | _ -> false
)
  | Core_dTerm.C_Value_VFloat (dtb__33) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__34) -> (dtb__33 = dtb__34)
  | _ -> false
)
  | Core_dTerm.C_Value_VBool (dtb__35) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__36) -> (if dtb__35 then dtb__36 else (B_dData_dBool.v_not dtb__36))
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__37) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__38) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((v_sameNatValue a) b) else ((v_sameNeutralAtom dtb__37) dtb__38))
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__39, dtb__40) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__41, dtb__42) -> (if (if (if (dtb__39 = dtb__41) then (v_isNilList dtb__40) else false) then (v_isNilList dtb__42) else false) then true else (if (if (v_isNatCtorName dtb__39) then (v_isNatCtorName dtb__41) else false) then ((v_sameNatValue a) b) else false))
  | _ -> false
)
  | Core_dTerm.C_Value_VApp (dtb__43, dtb__44) -> (match b with
  | Core_dTerm.C_Value_VApp (dtb__45, dtb__46) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((v_sameNatValue a) b) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VPi (dtb__47, dtb__48, dtb__49, dtb__50, dtb__51) -> false
  | Core_dTerm.C_Value_VLam (dtb__52, dtb__53, dtb__54) -> false
  | Core_dTerm.C_Value_VMeta (dtb__55, dtb__56) -> false
  | Core_dTerm.C_Value_VCase (dtb__57, dtb__58) -> false
  | Core_dTerm.C_Value_VProj (dtb__59, dtb__60, dtb__61, dtb__62, dtb__63) -> false
  | Core_dTerm.C_Value_VIf (dtb__64, dtb__65, dtb__66) -> false
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Core/Conv.vuna"
let v_zonkMetaValue = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VMeta (dtb__67, dtb__68) -> (match ((Core_dTerm.v_solsLookup dtb__67) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> ((Core_dEval.v_applySpine dtb__69) dtb__68)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
))

# 203 "Vuna/Compiler/Core/Conv.vuna"
let rec v_sameSpineFast = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (if ((v_fastSame ((v_zonkMetaValue mc0) dtb__70)) ((v_zonkMetaValue mc0) dtb__72)) then (((v_sameSpineFast mc0) dtb__71) dtb__73) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Core/Conv.vuna"
let v_fastSameSols = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : Core_dTerm.t_Value) (mc2 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VApp (dtb__74, dtb__75) -> (match mc2 with
  | Core_dTerm.C_Value_VApp (dtb__76, dtb__77) -> (if ((v_fastSame ((v_zonkMetaValue mc0) dtb__74)) ((v_zonkMetaValue mc0) dtb__76)) then ((v_fastSame ((v_zonkMetaValue mc0) dtb__75)) ((v_zonkMetaValue mc0) dtb__77)) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__78) -> (match mc2 with
  | Core_dTerm.C_Value_VNeutral (dtb__79) -> (match dtb__78 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__80, dtb__81) -> (match dtb__79 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__82, dtb__83) -> (if (dtb__80 = dtb__82) then (((v_sameSpineFast mc0) dtb__81) dtb__83) else false)
  | _ -> false
)
  | Core_dTerm.C_Neutral_NVar (dtb__84, dtb__85, dtb__86) -> (match dtb__79 with
  | Core_dTerm.C_Neutral_NVar (dtb__87, dtb__88, dtb__89) -> (if (if (dtb__84 = dtb__87) then (dtb__85 = dtb__88) else false) then (((v_sameSpineFast mc0) dtb__86) dtb__89) else false)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 472 "Vuna/Compiler/Core/Conv.vuna"
let rec v_sameStuckAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VCon (dtb__90, dtb__91) -> (match mc3 with
  | Core_dTerm.C_Value_VCon (dtb__92, dtb__93) -> (if (dtb__90 = dtb__92) then ((((v_sameStuckSpineAt mc0) dtb__91) mc2) dtb__93) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VApp (dtb__94, dtb__95) -> (match mc3 with
  | Core_dTerm.C_Value_VApp (dtb__96, dtb__97) -> (if ((((v_sameStuckAt mc0) dtb__94) mc2) dtb__96) then ((((v_sameStuckAt mc0) dtb__95) mc2) dtb__97) else false)
  | _ -> false
)
  | Core_dTerm.C_Value_VNeutral (dtb__98) -> (match dtb__98 with
  | Core_dTerm.C_Neutral_NVar (dtb__99, dtb__100, dtb__101) -> (let nd_uscrut8 = mc3 in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__102) -> (match dtb__102 with
  | Core_dTerm.C_Neutral_NVar (dtb__103, dtb__104, dtb__105) -> (if ((dtb__100 - mc0) = (dtb__104 - mc2)) then ((((v_sameStuckSpineAt mc0) dtb__101) mc2) dtb__105) else false)
  | _ -> false
)
  | _ -> false
))
  | Core_dTerm.C_Neutral_NGlobal (dtb__106, dtb__107) -> (let nd_uscrut7 = mc3 in (match nd_uscrut7 with
  | Core_dTerm.C_Value_VNeutral (dtb__108) -> (match dtb__108 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__109, dtb__110) -> (if (dtb__106 = dtb__109) then ((((v_sameStuckSpineAt mc0) dtb__107) mc2) dtb__110) else false)
  | _ -> false
)
  | _ -> false
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))
# 492 "Vuna/Compiler/Core/Conv.vuna"
and v_sameStuckSpineAt = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) (mc2 : int) (mc3 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (if ((((v_sameStuckAt mc0) dtb__111) mc2) dtb__113) then ((((v_sameStuckSpineAt mc0) dtb__112) mc2) dtb__114) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc3 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Core/Conv.vuna"
let rec v_stuckPairFind = (fun (mc0 : t_StuckPair B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Value) (mc3 : Core_dTerm.t_Value) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (if (if ((((v_sameStuckAt (dtb__115).f_StuckPair_pairDepth) (dtb__115).f_StuckPair_pairLeft) mc1) mc2) then ((((v_sameStuckAt (dtb__115).f_StuckPair_pairDepth) (dtb__115).f_StuckPair_pairRight) mc1) mc3) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__115)) else ((((v_stuckPairFind dtb__116) mc1) mc2) mc3))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 506 "Vuna/Compiler/Core/Conv.vuna"
let v_stuckPairSeen = (fun (pairs : t_StuckPair B_dData_dList.t_List) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match ((((v_stuckPairFind pairs) depth) a) b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> ((dtb__117).f_StuckPair_pairSols = (B_dContainer_dHashMap.v_size (sols).Core_dTerm.f_Sols_solsTbl))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 512 "Vuna/Compiler/Core/Conv.vuna"
let v_stuckPairCons = (fun (depth : int) (sols : Core_dTerm.t_Sols) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) (pairs : t_StuckPair B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ({ f_StuckPair_pairDepth = depth; f_StuckPair_pairSols = (B_dContainer_dHashMap.v_size (sols).Core_dTerm.f_Sols_solsTbl); f_StuckPair_pairLeft = a; f_StuckPair_pairRight = b }, pairs)))

# 604 "Vuna/Compiler/Core/Conv.vuna"
let v_mismatchAt = (fun (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.conv.mismatch") 1) in (let sa = ((Core_dEval.v_showValueAt depth) a) in (let sb = ((Core_dEval.v_showValueAt depth) b) in ((Base_dDiagnostics_dTc.v_tcTypeMismatchNoLoc sa) sb)))))

# 628 "Vuna/Compiler/Core/Conv.vuna"
let v_metaCreatedDepth = (fun (m : int) (sols : Core_dTerm.t_Sols) (depth : int) -> (match ((Core_dTerm.v_solsDepthAt m) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (Base_dDiag.C_Check_OkC (dtb__118))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["conv: meta ?"; (string_of_int m); " has no registered creation depth (solve at depth "; (string_of_int depth); ")"]))
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Core/Conv.vuna"
let v_isNilSpine = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
))

# 717 "Vuna/Compiler/Core/Conv.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__121; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 } -> (if (dtb__122 = mc0) then true else ((v_memLevel mc0) dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Core/Conv.vuna"
let rec v_termScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term) -> (match mc4 with
  | Core_dTerm.C_Term_TIf (dtb__123, dtb__124, dtb__125) -> (if (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__123) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__124) else false) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__125) else false)
  | Core_dTerm.C_Term_TBool (dtb__126) -> true
  | Core_dTerm.C_Term_TFloat (dtb__127) -> true
  | Core_dTerm.C_Term_TStr (dtb__128) -> true
  | Core_dTerm.C_Term_TNat (dtb__129) -> true
  | Core_dTerm.C_Term_TInt (dtb__130) -> true
  | Core_dTerm.C_Term_TCase (dtb__131, dtb__132) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__131) then (((((v_altsScopedTo mc0) mc1) mc2) mc3) dtb__132) else false)
  | Core_dTerm.C_Term_TRecUpd (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__133) then (((((v_termScopedTo mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__135))) mc3) dtb__137) else false)
  | Core_dTerm.C_Term_TProj (dtb__138, dtb__139, dtb__140, dtb__141, dtb__142) -> (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__138)
  | Core_dTerm.C_Term_TRecord (dtb__143, dtb__144) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__144)
  | Core_dTerm.C_Term_TMk (dtb__145, dtb__146) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__146)
  | Core_dTerm.C_Term_TCon (dtb__147, dtb__148) -> (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__148)
  | Core_dTerm.C_Term_TApp (dtb__149, dtb__150, dtb__151) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__149) then (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__150) else false)
  | Core_dTerm.C_Term_TLam (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (let slotOk = (let nd_uscrut10 = dtb__154 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> (match dtb__157 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__158; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__159; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__160 } -> (match dtb__159 with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__161)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)) in (if slotOk then (((((v_termScopedTo mc0) mc1) (mc2 + 1)) mc3) dtb__156) else false))
  | Core_dTerm.C_Term_TPi (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166) -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__165) then (((((v_termScopedTo mc0) mc1) (mc2 + 1)) mc3) dtb__166) else false)
  | Core_dTerm.C_Term_TType (dtb__167) -> true
  | Core_dTerm.C_Term_TGlobal (dtb__168) -> true
  | Core_dTerm.C_Term_TMeta (dtb__169) -> true
  | Core_dTerm.C_Term_TVar (dtb__170, dtb__171, dtb__172) -> (if (dtb__171 < 0) then false else (if (dtb__171 < mc2) then true else (let level = (((mc1 + mc2) - 1) - dtb__171) in (if (level >= 0) then (if (level < mc0) then true else ((v_memLevel level) mc3)) else false))))
  | _ -> failwith "DT: impossible branch"
))
# 685 "Vuna/Compiler/Core/Conv.vuna"
and v_argsScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 } -> (if (((((v_termScopedTo mc0) mc1) mc2) mc3) dtb__175) then (((((v_argsScopedTo mc0) mc1) mc2) mc3) dtb__174) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 690 "Vuna/Compiler/Core/Conv.vuna"
and v_altsScopedTo = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (((((v_termScopedTo mc0) mc1) (mc2 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders dtb__177)))) mc3) (Core_dTerm.v_caseAltBody dtb__177)) then (((((v_altsScopedTo mc0) mc1) mc2) mc3) dtb__178) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Core/Conv.vuna"
let rec v_patternSpineOf = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (match dtb__179 with
  | Core_dTerm.C_Value_VNeutral (dtb__181) -> (match dtb__181 with
  | Core_dTerm.C_Neutral_NVar (dtb__182, dtb__183, dtb__184) -> (if (v_isNilSpine dtb__184) then (match (v_patternSpineOf dtb__180) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (if ((v_memLevel dtb__183) dtb__185) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 }, dtb__185)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Core/Conv.vuna"
let rec v_levelPosGo = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> (if (dtb__186 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_levelPosGo mc0) dtb__187) (mc2 + 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Core/Conv.vuna"
let v_levelPos = (fun (level : int) (levels : int B_dData_dList.t_List) -> (((v_levelPosGo level) levels) 0))

# 728 "Vuna/Compiler/Core/Conv.vuna"
let[@tail_mod_cons] rec v_spineLevels = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__188), (v_spineLevels dtb__189)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Core/Conv.vuna"
let rec v_absPatternBody = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : int) (mc4 : int B_dData_dList.t_List) (mc5 : Core_dTerm.t_Term) -> (match mc5 with
  | Core_dTerm.C_Term_TIf (dtb__190, dtb__191, dtb__192) -> (Core_dTerm.C_Term_TIf (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__190), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__191), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__192)))
  | Core_dTerm.C_Term_TCase (dtb__193, dtb__194) -> (Core_dTerm.C_Term_TCase (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__193), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> { Core_dTerm.f_CaseAlt_caseAltName = (Core_dTerm.v_caseAltName alt); Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_caseAltBinders alt); Core_dTerm.f_CaseAlt_caseAltBody = ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + (B_dData_dList.v_length (Core_dTerm.v_caseAltBinders alt)))) mc4) (Core_dTerm.v_caseAltBody alt)) })) dtb__194)))
  | Core_dTerm.C_Term_TCon (dtb__195, dtb__196) -> (Core_dTerm.C_Term_TCon (dtb__195, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__196)))
  | Core_dTerm.C_Term_TApp (dtb__197, dtb__198, dtb__199) -> (Core_dTerm.C_Term_TApp (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__197), ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__198), dtb__199))
  | Core_dTerm.C_Term_TLam (dtb__200, dtb__201, dtb__202, dtb__203, dtb__204) -> (let slot2 = (let nd_uscrut11 = dtb__202 in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (match dtb__205 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__206; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__207; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__208 } -> (let bt2 = (match dtb__207 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__210)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__208 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (B_dData_dMaybe.C_Maybe_Just (((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__209)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__206; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__200, dtb__201, slot2, dtb__203, ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__204))))
  | Core_dTerm.C_Term_TPi (dtb__211, dtb__212, dtb__213, dtb__214, dtb__215) -> (Core_dTerm.C_Term_TPi (dtb__211, dtb__212, dtb__213, ((((((v_absPatternBody mc0) mc1) mc2) mc3) mc4) dtb__214), ((((((v_absPatternBody mc0) mc1) mc2) (mc3 + 1)) mc4) dtb__215)))
  | Core_dTerm.C_Term_TVar (dtb__216, dtb__217, dtb__218) -> (if (dtb__217 < mc3) then mc5 else (let level = (((mc2 + mc3) - 1) - dtb__217) in (match ((v_levelPos level) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (Core_dTerm.C_Term_TVar (dtb__216, (((mc3 + mc0) - 1) - dtb__219), dtb__218))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TVar (dtb__216, (dtb__217 + mc0), dtb__218))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> mc5
))

# 789 "Vuna/Compiler/Core/Conv.vuna"
let[@tail_mod_cons] rec v_wrapPatternLams = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__222; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__223 } -> (Core_dTerm.C_Term_TLam (dtb__222, Core_dTerm.C_Rig_RigOmega, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((v_wrapPatternLams dtb__221) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 797 "Vuna/Compiler/Core/Conv.vuna"
let rec v_patternEnv = (fun (created : int) (depth : int) -> (if (depth <= 0) then B_dData_dList.C_List_Nil else (let level = (depth - 1) in (let lvl = (if (level < created) then level else 0) in (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_", lvl, B_dData_dList.C_List_Nil)))), ((v_patternEnv created) (depth - 1))))))))

# 809 "Vuna/Compiler/Core/Conv.vuna"
let v_patternSolution = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (match dtb__224 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__226; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__227 } -> (Core_dTerm.C_Value_VLam (dtb__226, Core_dTerm.C_Rig_RigOmega, { Core_dTerm.f_Closure_closureEnv = ((v_patternEnv mc1) mc2); Core_dTerm.f_Closure_closureBody = ((v_wrapPatternLams dtb__225) mc3) }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Core_dEval.v_eval ((v_patternEnv mc1) mc2)) mc3)
  | _ -> failwith "DT: impossible branch"
))

# 821 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaEmptyStore = (fun (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (rhs : Core_dTerm.t_Value) -> (match (((v_metaCreatedDepth m) sols) depth) with
  | Base_dDiag.C_Check_ErrC (dtb__228) -> (Base_dDiag.C_Check_ErrC (dtb__228))
  | Base_dDiag.C_Check_OkC (dtb__229) -> (let t = ((Core_dEval.v_quote depth) rhs) in (if (((Core_dTerm.v_hasMeta m) 0) t) then ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveOccurs ((string_of_int m)))) (string_of_int m)) else (if (((((v_termScopedTo dtb__229) depth) 0) B_dData_dList.C_List_Nil) t) then (Base_dDiag.C_Check_OkC ((((Core_dTerm.v_solsCons m) rhs) sols))) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveMetavar ((string_of_int m)))) (string_of_int m)))))
  | _ -> failwith "DT: impossible branch"
))

# 816 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaEmpty = (fun (mc0 : Core_dTerm.t_Sols) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value) -> (match mc3 with
  | Core_dTerm.C_Value_VMeta (dtb__230, dtb__231) -> (match dtb__231 with
  | B_dData_dList.C_List_Nil -> (if (dtb__230 = mc2) then (Base_dDiag.C_Check_OkC (mc0)) else ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3))
  | _ -> ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3)
)
  | _ -> ((((v_solveMetaEmptyStore mc0) mc1) mc2) mc3)
))

# 839 "Vuna/Compiler/Core/Conv.vuna"
let rec v_splitAtVals = (fun (mc0 : int) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (mc0 = 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 } else (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__232, dtb__233) -> (match ((v_splitAtVals (mc0 - 1)) dtb__233) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__234; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__235 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__232, dtb__234)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__235 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
)))

# 129 "Vuna/Compiler/Core/Conv.vuna"
let rec v_convNatChains = (fun (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) (args2 : Core_dTerm.t_Value B_dData_dList.t_List) (fuel : int) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (if (dtb__236 = dtb__237) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) args) args2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) args) args2)
  | _ -> failwith "DT: impossible branch"
))
# 140 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatLiteral = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n : int) (other : Core_dTerm.t_Value) -> (match (Core_dNat.v_natView other) with
  | Core_dNat.C_NatView_NatZero -> (if (n = 0) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) (Core_dTerm.C_Value_VNat (n))) other))
  | Core_dNat.C_NatView_NatSucc (dtb__238) -> (if (n <= 0) then (((v_mismatchAt depth) (Core_dTerm.C_Value_VNat (n))) other) else ((((((v_convFuel (fuel - 1)) defs) sols) depth) (Core_dTerm.C_Value_VNat ((n - 1)))) dtb__238))
  | Core_dNat.C_NatView_NatStuck -> (((v_mismatchAt depth) (Core_dTerm.C_Value_VNat (n))) other)
  | _ -> failwith "DT: impossible branch"
))
# 152 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatNeutral = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n1 : Core_dTerm.t_Neutral) (n2 : Core_dTerm.t_Neutral) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__239) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (if (dtb__239 = dtb__240) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) n1) n2) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) n1) n2) a) b)
  | _ -> failwith "DT: impossible branch"
))
# 162 "Vuna/Compiler/Core/Conv.vuna"
and v_convNatApplied = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (f : Core_dTerm.t_Value) (x : Core_dTerm.t_Value) (f2 : Core_dTerm.t_Value) (x2 : Core_dTerm.t_Value) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (Core_dEval.v_asNat a) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match (Core_dEval.v_asNat b) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (if (dtb__241 = dtb__242) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) f) f2)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) x) x2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) f) f2)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) x) x2)))
  | _ -> failwith "DT: impossible branch"
))
# 232 "Vuna/Compiler/Core/Conv.vuna"
and v_convFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((v_fastSame a) b) then (Base_dDiag.C_Check_OkC (sols)) else (if (((v_fastSameSols sols) a) b) then (Base_dDiag.C_Check_OkC (sols)) else (let a2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) a) in (let y2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) b) in (match a2 with
  | Core_dTerm.C_Value_VMeta (dtb__243, dtb__244) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__243) dtb__244) y2)
  | _ -> (match y2 with
  | Core_dTerm.C_Value_VMeta (dtb__245, dtb__246) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__245) dtb__246) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) y2)
)
)))))))
# 251 "Vuna/Compiler/Core/Conv.vuna"
and v_convBothFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match a with
  | Core_dTerm.C_Value_VType (dtb__247) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__248) -> (if ((Core_dTerm.v_levelEq dtb__247) dtb__248) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VPi (dtb__249, dtb__250, dtb__251, dtb__252, dtb__253) -> (match b with
  | Core_dTerm.C_Value_VPi (dtb__254, dtb__255, dtb__256, dtb__257, dtb__258) -> (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__250) dtb__255) then ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__252) dtb__257)) (fun (sols2 : Core_dTerm.t_Sols) -> (let v = ((Core_dEval.v_freshVar dtb__249) depth) in ((((((v_convFuel (fuel - 1)) defs) sols2) (depth + 1)) ((Core_dEval.v_applyClosure dtb__253) v)) ((Core_dEval.v_applyClosure dtb__258) v))))) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VLam (dtb__259, dtb__260, dtb__261) -> (match b with
  | Core_dTerm.C_Value_VLam (dtb__262, dtb__263, dtb__264) -> (let v = ((Core_dEval.v_freshVar dtb__259) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyClosure dtb__261) v)) ((Core_dEval.v_applyClosure dtb__264) v)))
  | _ -> (((((((v_etaRightFuel (fuel - 1)) defs) sols) depth) dtb__259) dtb__261) b)
)
  | Core_dTerm.C_Value_VNeutral (dtb__265) -> (match b with
  | Core_dTerm.C_Value_VNeutral (dtb__266) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((((((((v_convNatNeutral fuel) defs) sols) depth) dtb__265) dtb__266) a) b) else ((((((((v_convNeutralFuel (fuel - 1)) defs) sols) depth) dtb__265) dtb__266) a) b))
  | Core_dTerm.C_Value_VNat (dtb__267) -> ((((((v_convNatLiteral fuel) defs) sols) depth) dtb__267) a)
  | Core_dTerm.C_Value_VLam (dtb__268, dtb__269, dtb__270) -> (((((((v_etaLeftFuel (fuel - 1)) defs) sols) depth) a) dtb__268) dtb__270)
  | Core_dTerm.C_Value_VType (dtb__271) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__272, dtb__273, dtb__274, dtb__275, dtb__276) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__277, dtb__278) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__279, dtb__280) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCon (dtb__281, dtb__282) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__283, dtb__284) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__285, dtb__286, dtb__287, dtb__288, dtb__289) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VInt (dtb__290) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VStr (dtb__291) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__292) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VIf (dtb__293, dtb__294, dtb__295) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VFloat (dtb__296) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VInt (dtb__297) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__298) -> (if (dtb__297 = dtb__298) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VNat (dtb__299) -> ((((((v_convNatLiteral fuel) defs) sols) depth) dtb__299) b)
  | Core_dTerm.C_Value_VStr (dtb__300) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__301) -> (if (dtb__300 = dtb__301) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VFloat (dtb__302) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__303) -> (if (dtb__302 = dtb__303) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VBool (dtb__304) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__305) -> (if (((B_dClass_dEq.v__x61__x61_ B_dClass_dEq.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__304) dtb__305) then (Base_dDiag.C_Check_OkC (sols)) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VCon (dtb__306, dtb__307) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__308, dtb__309) -> (if (dtb__306 = dtb__308) then (if (v_isNatCtorName dtb__306) then ((((((((v_convNatChains defs) sols) depth) a) b) dtb__307) dtb__309) fuel) else ((((((v_convValueListsFuel (fuel - 1)) defs) sols) depth) dtb__307) dtb__309)) else (((v_mismatchAt depth) a) b))
  | Core_dTerm.C_Value_VNat (dtb__310) -> ((((((v_convNatLiteral fuel) defs) sols) depth) dtb__310) a)
  | Core_dTerm.C_Value_VType (dtb__311) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__312, dtb__313, dtb__314, dtb__315, dtb__316) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VLam (dtb__317, dtb__318, dtb__319) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VNeutral (dtb__320) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__321, dtb__322) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__323, dtb__324) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__325, dtb__326) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__327, dtb__328, dtb__329, dtb__330, dtb__331) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VInt (dtb__332) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VStr (dtb__333) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__334) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VIf (dtb__335, dtb__336, dtb__337) -> (((v_mismatchAt depth) a) b)
  | Core_dTerm.C_Value_VFloat (dtb__338) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VProj (dtb__339, dtb__340, dtb__341, dtb__342, dtb__343) -> (match b with
  | Core_dTerm.C_Value_VProj (dtb__344, dtb__345, dtb__346, dtb__347, dtb__348) -> (if (if (dtb__340 = dtb__345) then (dtb__342 = dtb__347) else false) then ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__339) dtb__344) else (((v_mismatchAt depth) a) b))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VApp (dtb__349, dtb__350) -> (match b with
  | Core_dTerm.C_Value_VApp (dtb__351, dtb__352) -> (if (if (v_isNatLikeValue a) then (v_isNatLikeValue b) else false) then ((((((((((v_convNatApplied fuel) defs) sols) depth) dtb__349) dtb__350) dtb__351) dtb__352) a) b) else (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Core.Conv") then (((dtp_log_emit 3) "Vuna.Compiler.Core.Conv") (String.concat "" ["vapp: "; (Core_dEval.v_showValue a); " <> "; (Core_dEval.v_showValue b); " | x="; (Core_dEval.v_showValue dtb__350); " x2="; (Core_dEval.v_showValue dtb__352)])) else 0) in ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__349) dtb__351)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols2) depth) dtb__350) dtb__352)))))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VCase (dtb__353, dtb__354) -> (match b with
  | Core_dTerm.C_Value_VCase (dtb__355, dtb__356) -> (((((((((v_convCasePairFuel fuel) B_dData_dList.C_List_Nil) defs) sols) depth) dtb__353) dtb__354) dtb__355) dtb__356)
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VIf (dtb__357, dtb__358, dtb__359) -> (match b with
  | Core_dTerm.C_Value_VIf (dtb__360, dtb__361, dtb__362) -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) dtb__357) dtb__360)) (fun (sols2 : Core_dTerm.t_Sols) -> ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols2) depth) dtb__358) dtb__361)) (fun (sols3 : Core_dTerm.t_Sols) -> ((((((v_convFuel (fuel - 1)) defs) sols3) depth) dtb__359) dtb__362)))))
  | _ -> (((v_mismatchAt depth) a) b)
)
  | Core_dTerm.C_Value_VMeta (dtb__363, dtb__364) -> (((v_mismatchAt depth) a) b)
  | _ -> failwith "DT: impossible branch"
)))
# 357 "Vuna/Compiler/Core/Conv.vuna"
and v_etaLeftFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (name : string) (clo : Core_dTerm.t_Closure) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (let v = ((Core_dEval.v_freshVar name) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyValue a) v)) ((Core_dEval.v_applyClosure clo) v)))))
# 366 "Vuna/Compiler/Core/Conv.vuna"
and v_etaRightFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (name : string) (clo : Core_dTerm.t_Closure) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (let v = ((Core_dEval.v_freshVar name) depth) in ((((((v_convFuel (fuel - 1)) defs) sols) (depth + 1)) ((Core_dEval.v_applyClosure clo) v)) ((Core_dEval.v_applyValue b) v)))))
# 375 "Vuna/Compiler/Core/Conv.vuna"
and v_convNeutralFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (n1 : Core_dTerm.t_Neutral) (n2 : Core_dTerm.t_Neutral) (v1 : Core_dTerm.t_Value) (v2 : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match n1 with
  | Core_dTerm.C_Neutral_NVar (dtb__365, dtb__366, dtb__367) -> (match n2 with
  | Core_dTerm.C_Neutral_NVar (dtb__368, dtb__369, dtb__370) -> (if (dtb__366 = dtb__369) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) dtb__367) dtb__370) v1) v2) else (((v_mismatchAt depth) v1) v2))
  | _ -> (((v_mismatchAt depth) v1) v2)
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__371, dtb__372) -> (match n2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__373, dtb__374) -> (if (dtb__371 = dtb__373) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) dtb__372) dtb__374) v1) v2) else (((v_mismatchAt depth) v1) v2))
  | _ -> (((v_mismatchAt depth) v1) v2)
)
  | _ -> failwith "DT: impossible branch"
)))
# 390 "Vuna/Compiler/Core/Conv.vuna"
and v_convSpinesFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc2 : Core_dTerm.t_Sols) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) (mc6 : Core_dTerm.t_Value) (mc7 : Core_dTerm.t_Value) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (mc0 - 1)) mc1) mc2) mc3) dtb__375) dtb__377)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (mc0 - 1)) mc1) sols2) mc3) dtb__376) dtb__378) mc6) mc7))))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (((v_mismatchAt mc3) mc6) mc7))
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiag.C_Check_OkC (mc2)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (((v_mismatchAt mc3) mc6) mc7))
)
  | _ -> failwith "DT: impossible branch"
))
# 402 "Vuna/Compiler/Core/Conv.vuna"
and v_convValueListsFuel = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc2 : Core_dTerm.t_Sols) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__381, dtb__382) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (mc0 - 1)) mc1) mc2) mc3) dtb__379) dtb__381)) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((v_convValueListsFuel (mc0 - 1)) mc1) sols2) mc3) dtb__380) dtb__382))))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCtorArity))
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiag.C_Check_OkC (mc2)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCtorArity))
)
  | _ -> failwith "DT: impossible branch"
))
# 416 "Vuna/Compiler/Core/Conv.vuna"
and v_convCaseAltsFuel = (fun (mc0 : int) (mc1 : t_StuckPair B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (mc3 : Core_dTerm.t_Sols) (mc4 : int) (mc5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (mc6 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((dtb__383).Core_dTerm.f_VCaseAlt_vCaseAltName = (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName) then (if ((B_dData_dList.v_length (dtb__383).Core_dTerm.f_VCaseAlt_vCaseAltBinders) = (B_dData_dList.v_length (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltBinders)) then (match (((((((v_convOneAltFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__383) dtb__385) with
  | Base_dDiag.C_Check_ErrC (dtb__387) -> (Base_dDiag.C_Check_ErrC (dtb__387))
  | Base_dDiag.C_Check_OkC (dtb__388) -> (((((((v_convCaseAltsFuel (mc0 - 1)) mc1) mc2) dtb__388) mc4) dtb__384) dtb__386)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseVars ((dtb__383).Core_dTerm.f_VCaseAlt_vCaseAltName))) (dtb__383).Core_dTerm.f_VCaseAlt_vCaseAltName)) else (((Base_dDiagnostics_dTc.v_tcErr2NoLoc (Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseBranch ((dtb__383).Core_dTerm.f_VCaseAlt_vCaseAltName, (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName))) (dtb__383).Core_dTerm.f_VCaseAlt_vCaseAltName) (dtb__385).Core_dTerm.f_VCaseAlt_vCaseAltName)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseCount))
)
  | B_dData_dList.C_List_Nil -> (match mc6 with
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiag.C_Check_OkC (mc3)))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "conv") else (Base_dDiagnostics_dTc.v_tcErr0NoLoc Base_dDiagnostics_dTc.C_TcErr_TypeMismatchCaseCount))
)
  | _ -> failwith "DT: impossible branch"
))
# 433 "Vuna/Compiler/Core/Conv.vuna"
and v_convCasePairFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (scrut : Core_dTerm.t_Value) (alts : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (scrut2 : Core_dTerm.t_Value) (alts2 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else ((Base_dCommon.v_bind ((((((v_convFuel (fuel - 1)) defs) sols) depth) scrut) scrut2)) (fun (sols2 : Core_dTerm.t_Sols) -> (((((((v_convCaseAltsFuel (fuel - 1)) pairs) defs) sols2) depth) alts) alts2)))))
# 442 "Vuna/Compiler/Core/Conv.vuna"
and v_convOneAltFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_VCaseAlt) (b : Core_dTerm.t_VCaseAlt) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (let bs = (a).Core_dTerm.f_VCaseAlt_vCaseAltBinders in (let n = (B_dData_dList.v_length bs) in (let args = (((Core_dEval.v_argValsAt bs) depth) 0) in (((((((v_convBranchFuel (fuel - 1)) pairs) defs) sols) (depth + n)) ((Core_dEval.v_applyClosureBinder (a).Core_dTerm.f_VCaseAlt_vCaseAltClosure) args)) ((Core_dEval.v_applyClosureBinder (b).Core_dTerm.f_VCaseAlt_vCaseAltClosure) args)))))))
# 518 "Vuna/Compiler/Core/Conv.vuna"
and v_convBranchFuel = (fun (fuel : int) (pairs : t_StuckPair B_dData_dList.t_List) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((v_fastSame a) b) then (Base_dDiag.C_Check_OkC (sols)) else (if (((v_fastSameSols sols) a) b) then (Base_dDiag.C_Check_OkC (sols)) else (if (((((v_stuckPairSeen pairs) sols) depth) a) b) then (Base_dDiag.C_Check_OkC (sols)) else (let a2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) a) in (let b2 = ((((Core_dEval.v_force defs) sols) Core_dTerm.v_defaultFuel) b) in (match a2 with
  | Core_dTerm.C_Value_VMeta (dtb__389, dtb__390) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__389) dtb__390) b2)
  | Core_dTerm.C_Value_VCase (dtb__391, dtb__392) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__393, dtb__394) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__393) dtb__394) a2)
  | Core_dTerm.C_Value_VCase (dtb__395, dtb__396) -> (((((((((v_convCasePairFuel (fuel - 1)) (((((v_stuckPairCons depth) sols) a) b) pairs)) defs) sols) depth) dtb__391) dtb__392) dtb__395) dtb__396)
  | Core_dTerm.C_Value_VType (dtb__397) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VPi (dtb__398, dtb__399, dtb__400, dtb__401, dtb__402) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VLam (dtb__403, dtb__404, dtb__405) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VNeutral (dtb__406) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VApp (dtb__407, dtb__408) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VCon (dtb__409, dtb__410) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VProj (dtb__411, dtb__412, dtb__413, dtb__414, dtb__415) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VInt (dtb__416) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VNat (dtb__417) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VStr (dtb__418) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VBool (dtb__419) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VIf (dtb__420, dtb__421, dtb__422) -> (((v_mismatchAt depth) a2) b2)
  | Core_dTerm.C_Value_VFloat (dtb__423) -> (((v_mismatchAt depth) a2) b2)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VType (dtb__424) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__425, dtb__426) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__425) dtb__426) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VPi (dtb__427, dtb__428, dtb__429, dtb__430, dtb__431) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__432, dtb__433) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__432) dtb__433) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VLam (dtb__434, dtb__435, dtb__436) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__437, dtb__438) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__437) dtb__438) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VNeutral (dtb__439) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__440, dtb__441) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__440) dtb__441) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VApp (dtb__442, dtb__443) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__444, dtb__445) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__444) dtb__445) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VCon (dtb__446, dtb__447) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__448, dtb__449) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__448) dtb__449) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VProj (dtb__450, dtb__451, dtb__452, dtb__453, dtb__454) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__455, dtb__456) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__455) dtb__456) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VInt (dtb__457) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__458, dtb__459) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__458) dtb__459) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VStr (dtb__460) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__461, dtb__462) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__461) dtb__462) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VBool (dtb__463) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__464, dtb__465) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__464) dtb__465) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VIf (dtb__466, dtb__467, dtb__468) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__469, dtb__470) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__469) dtb__470) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VFloat (dtb__471) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__472, dtb__473) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__472) dtb__473) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | Core_dTerm.C_Value_VNat (dtb__474) -> (match b2 with
  | Core_dTerm.C_Value_VMeta (dtb__475, dtb__476) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) dtb__475) dtb__476) a2)
  | _ -> ((((((v_convBothFuel (fuel - 1)) defs) sols) depth) a2) b2)
)
  | _ -> failwith "DT: impossible branch"
))))))))
# 846 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaHoLegacyFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match rhs with
  | Core_dTerm.C_Value_VMeta (dtb__477, dtb__478) -> (match ((Core_dTerm.v_solsLookup dtb__477) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> ((((((v_convFuel (fuel - 1)) defs) sols) depth) ((Core_dEval.v_applySpine (Core_dTerm.C_Value_VMeta (m, sp))) B_dData_dList.C_List_Nil)) ((Core_dEval.v_applySpine dtb__479) dtb__478))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (m = dtb__477) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) sp) dtb__478) (Core_dTerm.C_Value_VMeta (m, sp))) rhs) else ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VMeta (dtb__477, B_dData_dList.C_List_Nil)))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__478) (Core_dTerm.C_Value_VMeta (m, sp))) rhs))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VNeutral (dtb__480) -> (match dtb__480 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__481, dtb__482) -> (((((((((v_solveMetaHeadLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) (Core_dTerm.C_Value_VNeutral (dtb__480))) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (dtb__481, B_dData_dList.C_List_Nil))))) dtb__482)
  | Core_dTerm.C_Neutral_NVar (dtb__483, dtb__484, dtb__485) -> (((((((((v_solveMetaHeadLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) (Core_dTerm.C_Value_VNeutral (dtb__480))) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__483, dtb__484, B_dData_dList.C_List_Nil))))) dtb__485)
  | _ -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
)
  | Core_dTerm.C_Value_VType (dtb__486) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VPi (dtb__487, dtb__488, dtb__489, dtb__490, dtb__491) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VLam (dtb__492, dtb__493, dtb__494) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VApp (dtb__495, dtb__496) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VCon (dtb__497, dtb__498) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VCase (dtb__499, dtb__500) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VProj (dtb__501, dtb__502, dtb__503, dtb__504, dtb__505) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VInt (dtb__506) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VNat (dtb__507) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VStr (dtb__508) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VBool (dtb__509) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VIf (dtb__510, dtb__511, dtb__512) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | Core_dTerm.C_Value_VFloat (dtb__513) -> ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m))
  | _ -> failwith "DT: impossible branch"
)))
# 875 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaHeadLegacyFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (whole : Core_dTerm.t_Value) (headVal : Core_dTerm.t_Value) (args : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (if ((B_dData_dList.v_length args) >= (B_dData_dList.v_length sp)) then (let extra = (bi_natSub (B_dData_dList.v_length args) (B_dData_dList.v_length sp)) in (match ((v_splitAtVals extra) args) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__514; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__515 } -> ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) ((Core_dEval.v_applySpine headVal) dtb__514))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__515) (Core_dTerm.C_Value_VMeta (m, sp))) whole)))
  | _ -> failwith "DT: impossible branch"
)) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveHigherOrder ((string_of_int m)))) (string_of_int m)))))
# 887 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaPattern = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match (v_patternSpineOf sp) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((v_solveMetaHoLegacyFuel (fuel - 1)) defs) sols) depth) m) sp) rhs)
  | B_dData_dMaybe.C_Maybe_Just (dtb__516) -> (match (((v_metaCreatedDepth m) sols) depth) with
  | Base_dDiag.C_Check_ErrC (dtb__517) -> (Base_dDiag.C_Check_ErrC (dtb__517))
  | Base_dDiag.C_Check_OkC (dtb__518) -> (let t = ((Core_dEval.v_quote depth) rhs) in (let n = (B_dData_dList.v_length dtb__516) in (let levels = (v_spineLevels dtb__516) in (if (((Core_dTerm.v_hasMeta m) 0) t) then ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveOccurs ((string_of_int m)))) (string_of_int m)) else (if (((((v_termScopedTo dtb__518) depth) 0) dtb__516) t) then (Base_dDiag.C_Check_OkC ((((Core_dTerm.v_solsCons m) ((((v_patternSolution dtb__516) dtb__518) depth) ((((((v_absPatternBody n) dtb__518) depth) 0) levels) t))) sols))) else ((Base_dDiagnostics_dTc.v_tcErr1NoLoc (Base_dDiagnostics_dTc.C_TcErr_CannotSolveMetavar ((string_of_int m)))) (string_of_int m)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 904 "Vuna/Compiler/Core/Conv.vuna"
and v_solveMetaFuel = (fun (fuel : int) (defs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (sp : Core_dTerm.t_Value B_dData_dList.t_List) (rhs : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "conv") else (match ((Core_dTerm.v_solsLookup m) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__519) -> ((((((v_convFuel (fuel - 1)) defs) sols) depth) ((Core_dEval.v_applySpine dtb__519) sp)) rhs)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match sp with
  | B_dData_dList.C_List_Nil -> ((((v_solveMetaEmpty sols) depth) m) rhs)
  | _ -> (match rhs with
  | Core_dTerm.C_Value_VMeta (dtb__520, dtb__521) -> (if (dtb__520 = m) then ((((((((v_convSpinesFuel (fuel - 1)) defs) sols) depth) sp) dtb__521) (Core_dTerm.C_Value_VMeta (m, sp))) rhs) else (match ((Core_dTerm.v_solsLookup dtb__520) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__522) -> (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) sp) ((Core_dEval.v_applySpine dtb__522) dtb__521))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((((((v_solveMetaFuel (fuel - 1)) defs) sols) depth) m) B_dData_dList.C_List_Nil) (Core_dTerm.C_Value_VMeta (dtb__520, B_dData_dList.C_List_Nil)))) (fun (sols2 : Core_dTerm.t_Sols) -> ((((((((v_convSpinesFuel (fuel - 1)) defs) sols2) depth) sp) dtb__521) (Core_dTerm.C_Value_VMeta (m, sp))) rhs)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((((v_solveMetaPattern (fuel - 1)) defs) sols) depth) m) sp) rhs)
)
)
  | _ -> failwith "DT: impossible branch"
)))

# 926 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMetaNew = (fun (_udefs : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (sols : Core_dTerm.t_Sols) (depth : int) (m : int) (rhs : Core_dTerm.t_Value) -> ((((v_solveMetaEmpty sols) depth) m) rhs))

# 929 "Vuna/Compiler/Core/Conv.vuna"
let v_conv = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) -> (let _u = (((Base_dObs.v_obsCountAt 3) "vuna.counter.core.conv") 1) in (let _u = (if ((dtp_log_on 3) "Vuna.Compiler.Core.Conv") then (((dtp_log_emit 3) "Vuna.Compiler.Core.Conv") (String.concat "" ["conv-in: "; (Core_dTerm.v_showTerm ((Core_dEval.v_quote a3) a4)); " <> "; (Core_dTerm.v_showTerm ((Core_dEval.v_quote a3) a5)); " |v: "; ((Core_dEval.v_showValueAt a3) a4); " <> "; ((Core_dEval.v_showValueAt a3) a5); " @"; (string_of_int a3)])) else 0) in ((((((v_convFuel v_convFuelBase) a1) a2) a3) a4) a5))))

# 939 "Vuna/Compiler/Core/Conv.vuna"
let v_convBoth = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : Core_dTerm.t_Value) -> ((((((v_convBothFuel v_convFuelBase) a1) a2) a3) a4) a5))

# 942 "Vuna/Compiler/Core/Conv.vuna"
let v_convCaseAlts = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) (a5 : Core_dTerm.t_VCaseAlt B_dData_dList.t_List) -> (((((((v_convCaseAltsFuel v_convFuelBase) B_dData_dList.C_List_Nil) a1) a2) a3) a4) a5))

# 945 "Vuna/Compiler/Core/Conv.vuna"
let v_convOneAlt = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_VCaseAlt) (a5 : Core_dTerm.t_VCaseAlt) -> (((((((v_convOneAltFuel v_convFuelBase) B_dData_dList.C_List_Nil) a1) a2) a3) a4) a5))

# 948 "Vuna/Compiler/Core/Conv.vuna"
let v_convValueLists = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value B_dData_dList.t_List) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) -> ((((((v_convValueListsFuel v_convFuelBase) a1) a2) a3) a4) a5))

# 951 "Vuna/Compiler/Core/Conv.vuna"
let v_convNeutral = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Neutral) (a5 : Core_dTerm.t_Neutral) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) -> ((((((((v_convNeutralFuel v_convFuelBase) a1) a2) a3) a4) a5) a6) a7))

# 954 "Vuna/Compiler/Core/Conv.vuna"
let v_convSpines = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value B_dData_dList.t_List) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) (a6 : Core_dTerm.t_Value) (a7 : Core_dTerm.t_Value) -> ((((((((v_convSpinesFuel v_convFuelBase) a1) a2) a3) a4) a5) a6) a7))

# 957 "Vuna/Compiler/Core/Conv.vuna"
let v_etaLeft = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : Core_dTerm.t_Value) (a5 : string) (a6 : Core_dTerm.t_Closure) -> (((((((v_etaLeftFuel v_convFuelBase) a1) a2) a3) a4) a5) a6))

# 960 "Vuna/Compiler/Core/Conv.vuna"
let v_etaRight = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : string) (a5 : Core_dTerm.t_Closure) (a6 : Core_dTerm.t_Value) -> (((((((v_etaRightFuel v_convFuelBase) a1) a2) a3) a4) a5) a6))

# 963 "Vuna/Compiler/Core/Conv.vuna"
let v_solveMeta = (fun (a1 : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (a2 : Core_dTerm.t_Sols) (a3 : int) (a4 : int) (a5 : Core_dTerm.t_Value B_dData_dList.t_List) (a6 : Core_dTerm.t_Value) -> (let _u = (((Base_dObs.v_obsCountAt 2) "vuna.counter.meta.solve") 1) in (((((((v_solveMetaFuel v_convFuelBase) a1) a2) a3) a4) a5) a6)))

# 466 "Vuna/Compiler/Core/Conv.vuna"
let v_pairDepth = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__523; f_StuckPair_pairSols = dtb__524; f_StuckPair_pairLeft = dtb__525; f_StuckPair_pairRight = dtb__526 } -> dtb__523
  | _ -> failwith "DT: impossible branch"
))

# 467 "Vuna/Compiler/Core/Conv.vuna"
let v_pairSols = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__527; f_StuckPair_pairSols = dtb__528; f_StuckPair_pairLeft = dtb__529; f_StuckPair_pairRight = dtb__530 } -> dtb__528
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Core/Conv.vuna"
let v_pairLeft = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__531; f_StuckPair_pairSols = dtb__532; f_StuckPair_pairLeft = dtb__533; f_StuckPair_pairRight = dtb__534 } -> dtb__533
  | _ -> failwith "DT: impossible branch"
))

# 469 "Vuna/Compiler/Core/Conv.vuna"
let v_pairRight = (fun (p : t_StuckPair) -> (match p with
  | { f_StuckPair_pairDepth = dtb__535; f_StuckPair_pairSols = dtb__536; f_StuckPair_pairLeft = dtb__537; f_StuckPair_pairRight = dtb__538 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))
