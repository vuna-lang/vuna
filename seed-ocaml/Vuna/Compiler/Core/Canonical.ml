open Vuna_runtime
# 26 "Vuna/Compiler/Core/Canonical.vuna"
let v_noSpan = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 33 "Vuna/Compiler/Core/Canonical.vuna"
let v_encRig = (fun (mc0 : Core_dTerm.t_Rig) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Rig_RigOmega -> ((Base_dBytes.v_encTag 2) mc1)
  | Core_dTerm.C_Rig_Rig1 -> ((Base_dBytes.v_encTag 1) mc1)
  | Core_dTerm.C_Rig_Rig0 -> ((Base_dBytes.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Core/Canonical.vuna"
let v_encBinder = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1 } -> ((Base_dBytes.v_encStr dtb__0) ((v_encRig dtb__1) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Core/Canonical.vuna"
let v_encBinders = (fun (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (((Base_dBytes.v_encList v_encBinder) bs) acc))

# 73 "Vuna/Compiler/Core/Canonical.vuna"
let v_encInts = (fun (xs : int B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (((Base_dBytes.v_encList Base_dBytes.v_encInt) xs) acc))

# 39 "Vuna/Compiler/Core/Canonical.vuna"
let rec v_encArg = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> ((v_encTerm dtb__2) ((v_encRig dtb__3) mc1))
  | _ -> failwith "DT: impossible branch"
))
# 43 "Vuna/Compiler/Core/Canonical.vuna"
and v_encArgs = (fun (xs : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dBytes.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", ((v_encArgsGo xs) acc))))))))
# 47 "Vuna/Compiler/Core/Canonical.vuna"
and v_encArgsGo = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> ((v_encArg dtb__4) ((v_encArgsGo dtb__5) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 60 "Vuna/Compiler/Core/Canonical.vuna"
and v_encAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__6; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__7; Core_dTerm.f_CaseAlt_caseAltBody = dtb__8 } -> ((Base_dBytes.v_encStr dtb__6) ((v_encBinders (Core_dTerm.v_binderPairs dtb__7)) ((v_encTerm dtb__8) mc1)))
  | _ -> failwith "DT: impossible branch"
))
# 64 "Vuna/Compiler/Core/Canonical.vuna"
and v_encAlts = (fun (xs : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dBytes.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", ((v_encAltsGo xs) acc))))))))
# 68 "Vuna/Compiler/Core/Canonical.vuna"
and v_encAltsGo = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> ((v_encAlt dtb__9) ((v_encAltsGo dtb__10) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 77 "Vuna/Compiler/Core/Canonical.vuna"
and v_encTerm = (fun (mc0 : Core_dTerm.t_Term) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TNat (dtb__11) -> ((Base_dBytes.v_encTag 18) ((Base_dBytes.v_encInt dtb__11) mc1))
  | Core_dTerm.C_Term_TRecord (dtb__12, dtb__13) -> ((Base_dBytes.v_encTag 17) ((Base_dBytes.v_encStr dtb__12) ((v_encArgs dtb__13) mc1)))
  | Core_dTerm.C_Term_TFloat (dtb__14) -> ((Base_dBytes.v_encTag 16) ((Base_dBytes.v_encStr dtb__14) mc1))
  | Core_dTerm.C_Term_TIf (dtb__15, dtb__16, dtb__17) -> ((Base_dBytes.v_encTag 15) ((v_encTerm dtb__15) ((v_encTerm dtb__16) ((v_encTerm dtb__17) mc1))))
  | Core_dTerm.C_Term_TBool (dtb__18) -> ((Base_dBytes.v_encTag 14) ((Base_dBytes.v_encBool dtb__18) mc1))
  | Core_dTerm.C_Term_TStr (dtb__19) -> ((Base_dBytes.v_encTag 13) ((Base_dBytes.v_encStr dtb__19) mc1))
  | Core_dTerm.C_Term_TInt (dtb__20) -> ((Base_dBytes.v_encTag 12) ((Base_dBytes.v_encInt dtb__20) mc1))
  | Core_dTerm.C_Term_TRecUpd (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25) -> ((Base_dBytes.v_encTag 11) ((v_encTerm dtb__21) ((Base_dBytes.v_encStr dtb__22) ((v_encBinders dtb__23) ((v_encInts dtb__24) ((v_encTerm dtb__25) mc1))))))
  | Core_dTerm.C_Term_TProj (dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> ((Base_dBytes.v_encTag 10) ((v_encTerm dtb__26) ((Base_dBytes.v_encStr dtb__27) ((v_encBinders dtb__28) ((Base_dBytes.v_encInt dtb__29) ((Base_dBytes.v_encInt dtb__30) mc1))))))
  | Core_dTerm.C_Term_TCase (dtb__31, dtb__32) -> ((Base_dBytes.v_encTag 9) ((v_encTerm dtb__31) ((v_encAlts dtb__32) mc1)))
  | Core_dTerm.C_Term_TMk (dtb__33, dtb__34) -> ((Base_dBytes.v_encTag 8) ((Base_dBytes.v_encStr dtb__33) ((v_encArgs dtb__34) mc1)))
  | Core_dTerm.C_Term_TCon (dtb__35, dtb__36) -> ((Base_dBytes.v_encTag 7) ((Base_dBytes.v_encStr dtb__35) ((v_encArgs dtb__36) mc1)))
  | Core_dTerm.C_Term_TApp (dtb__37, dtb__38, dtb__39) -> ((Base_dBytes.v_encTag 6) ((v_encTerm dtb__37) ((v_encTerm dtb__38) ((v_encRig dtb__39) mc1))))
  | Core_dTerm.C_Term_TLam (dtb__40, dtb__41, dtb__42, dtb__43, dtb__44) -> ((Base_dBytes.v_encTag 5) ((Base_dBytes.v_encStr dtb__40) ((v_encRig dtb__41) ((v_encTerm dtb__44) mc1))))
  | Core_dTerm.C_Term_TPi (dtb__45, dtb__46, dtb__47, dtb__48, dtb__49) -> ((Base_dBytes.v_encTag 4) ((Base_dBytes.v_encStr dtb__45) ((Base_dBytes.v_encBool dtb__46) ((v_encRig dtb__47) ((v_encTerm dtb__48) ((v_encTerm dtb__49) mc1))))))
  | Core_dTerm.C_Term_TType (dtb__50) -> ((Base_dBytes.v_encTag 3) ((Base_dBytes.v_encInt (Core_dTerm.v_levelToInt dtb__50)) mc1))
  | Core_dTerm.C_Term_TGlobal (dtb__51) -> ((Base_dBytes.v_encTag 2) ((Base_dBytes.v_encStr dtb__51) mc1))
  | Core_dTerm.C_Term_TMeta (dtb__52) -> ((Base_dBytes.v_encTag 1) ((Base_dBytes.v_encInt dtb__52) mc1))
  | Core_dTerm.C_Term_TVar (dtb__53, dtb__54, dtb__55) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__53) ((Base_dBytes.v_encInt dtb__54) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Core/Canonical.vuna"
let v_encTermBytes = (fun (t : Core_dTerm.t_Term) -> ((Base_dBytes.v_encTop v_encTerm) t))

# 109 "Vuna/Compiler/Core/Canonical.vuna"
let v_decRig = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> (match dtb__56 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__57; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 } -> (if (dtb__57 = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core_dTerm.C_Rig_Rig0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 })) else (if (dtb__57 = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core_dTerm.C_Rig_Rig1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 })) else (if (dtb__57 = 2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core_dTerm.C_Rig_RigOmega; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__58 })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 137 "Vuna/Compiler/Core/Canonical.vuna"
let v_decBinder = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (let nd_uscrut9 = ((v_decRig (fuel - 1)) dtb__61) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> (match dtb__62 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__63; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__63 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 124 "Vuna/Compiler/Core/Canonical.vuna"
let rec v_decArg = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decTerm (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (match dtb__65 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 } -> (let nd_uscrut9 = ((v_decRig (fuel - 1)) dtb__67) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (match dtb__68 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__69; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__69 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 150 "Vuna/Compiler/Core/Canonical.vuna"
and v_decAlt = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> (match dtb__71 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__72; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__73 } -> (let nd_uscrut9 = (((Base_dBytes.v_decList v_decBinder) (fuel - 1)) dtb__73) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (match dtb__74 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__75; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__76 } -> (let nd_uscrut16 = ((v_decTerm (fuel - 1)) dtb__76) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (match dtb__77 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__79 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = dtb__72; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__75); Core_dTerm.f_CaseAlt_caseAltBody = dtb__78 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__79 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 166 "Vuna/Compiler/Core/Canonical.vuna"
and v_decTerm = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (match dtb__80 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 } -> (if (dtb__81 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (match dtb__83 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__84; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__85 } -> (let nd_uscrut16 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__85) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (match dtb__86 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__87; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__88 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dtb__84, dtb__87, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__88 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 1) then (let nd_uscrut9 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (match dtb__89 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__90; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__91 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (dtb__90)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__91 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 2) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (match dtb__92 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (dtb__93)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 3) then (let nd_uscrut9 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__96; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__96))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 4) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (match dtb__98 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__99; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__100 } -> (let nd_uscrut16 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__100) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> (match dtb__101 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__102; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__103 } -> (let nd_uscrut23 = ((v_decRig (fuel - 1)) dtb__103) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__104) -> (match dtb__104 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__105; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__106 } -> (let nd_uscrut30 = ((v_decTerm (fuel - 1)) dtb__106) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__107) -> (match dtb__107 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__109 } -> (let nd_uscrut37 = ((v_decTerm (fuel - 1)) dtb__109) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (match dtb__110 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__111; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__112 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TPi (dtb__99, dtb__102, dtb__105, dtb__108, dtb__111)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__112 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 5) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (match dtb__113 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__114; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__115 } -> (let nd_uscrut16 = ((v_decRig (fuel - 1)) dtb__115) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match dtb__116 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__117; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__118 } -> (let nd_uscrut23 = ((v_decTerm (fuel - 1)) dtb__118) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (match dtb__119 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__114, dtb__117, B_dData_dMaybe.C_Maybe_Nothing, v_noSpan, dtb__120)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 6) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> (match dtb__122 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } -> (let nd_uscrut16 = ((v_decTerm (fuel - 1)) dtb__124) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> (match dtb__125 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__126; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__127 } -> (let nd_uscrut23 = ((v_decRig (fuel - 1)) dtb__127) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__128) -> (match dtb__128 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp (dtb__123, dtb__126, dtb__129)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 7) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (match dtb__131 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decArg) (fuel - 1)) dtb__133) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (match dtb__134 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__136 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCon (dtb__132, dtb__135)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__136 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 8) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> (match dtb__137 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__138; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__139 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decArg) (fuel - 1)) dtb__139) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> (match dtb__140 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__141; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMk (dtb__138, dtb__141)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 9) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> (match dtb__143 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__144; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__145 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decAlt) (fuel - 1)) dtb__145) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__146) -> (match dtb__146 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__147; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (dtb__144, dtb__147)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__148 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 10) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__151 } -> (let nd_uscrut16 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__151) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> (match dtb__152 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__153; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__154 } -> (let nd_uscrut23 = (((Base_dBytes.v_decList v_decBinder) (fuel - 1)) dtb__154) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (match dtb__155 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__156; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__157 } -> (let nd_uscrut30 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__157) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (match dtb__158 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__159; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 } -> (let nd_uscrut37 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__160) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (match dtb__161 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__162; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TProj (dtb__150, dtb__153, dtb__156, dtb__159, dtb__162)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 11) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (match dtb__164 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 } -> (let nd_uscrut16 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__166) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (match dtb__167 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__168; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 } -> (let nd_uscrut23 = (((Base_dBytes.v_decList v_decBinder) (fuel - 1)) dtb__169) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (match dtb__170 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (let nd_uscrut30 = (((Base_dBytes.v_decList Base_dBytes.v_decInt) (fuel - 1)) dtb__172) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 } -> (let nd_uscrut37 = ((v_decTerm (fuel - 1)) dtb__175) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (match dtb__176 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__165, dtb__168, dtb__171, dtb__174, dtb__177)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 12) then (let nd_uscrut9 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (match dtb__179 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__180; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__181 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TInt (dtb__180)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__181 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 13) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (match dtb__182 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__183)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 14) then (let nd_uscrut9 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (match dtb__185 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TBool (dtb__186)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 15) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (match dtb__188 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__189; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__190 } -> (let nd_uscrut16 = ((v_decTerm (fuel - 1)) dtb__190) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (match dtb__191 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> (let nd_uscrut23 = ((v_decTerm (fuel - 1)) dtb__193) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (match dtb__194 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__195; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__189, dtb__192, dtb__195)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 16) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> (match dtb__197 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__198; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__199 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__198)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__199 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 17) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__200) -> (match dtb__200 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__202 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decArg) (fuel - 1)) dtb__202) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (match dtb__203 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__205 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TRecord (dtb__201, dtb__204)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__205 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__81 = 18) then (let nd_uscrut9 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__82) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__206) -> (match dtb__206 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TNat (dtb__207)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 323 "Vuna/Compiler/Core/Canonical.vuna"
let v_decTermComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decTerm (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (match dtb__209 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> (if (Base_dBytes.v_curAtEnd dtb__211) then (B_dData_dMaybe.C_Maybe_Just (dtb__210)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
