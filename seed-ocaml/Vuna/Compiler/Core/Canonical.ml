open Vuna_runtime
# 26 "Vuna/Compiler/Core/Canonical.vuna"
let v_noSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 33 "Vuna/Compiler/Core/Canonical.vuna"
let v_encRig = (fun (mc0 : Core_dTerm.t_Rig) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Rig_RigOmega -> ((Base_dEncoding.v_encTag 2) mc1)
  | Core_dTerm.C_Rig_Rig1 -> ((Base_dEncoding.v_encTag 1) mc1)
  | Core_dTerm.C_Rig_Rig0 -> ((Base_dEncoding.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Core/Canonical.vuna"
let v_encBinder = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1 } -> ((Base_dEncoding.v_encStr dtb__0) ((v_encRig dtb__1) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Core/Canonical.vuna"
let v_encBinders = (fun (bs : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encList v_encBinder) bs) acc))

# 73 "Vuna/Compiler/Core/Canonical.vuna"
let v_encInts = (fun (xs : int B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encList Base_dEncoding.v_encInt) xs) acc))

# 39 "Vuna/Compiler/Core/Canonical.vuna"
let rec v_encArg = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__3 } -> ((v_encTerm dtb__2) ((v_encRig dtb__3) mc1))
  | _ -> failwith "DT: impossible branch"
))
# 43 "Vuna/Compiler/Core/Canonical.vuna"
and v_encArgs = (fun (xs : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", ((v_encArgsGo xs) acc))))))))
# 47 "Vuna/Compiler/Core/Canonical.vuna"
and v_encArgsGo = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> ((v_encArg dtb__4) ((v_encArgsGo dtb__5) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 60 "Vuna/Compiler/Core/Canonical.vuna"
and v_encAlt = (fun (mc0 : Core_dTerm.t_CaseAlt) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__6; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__7; Core_dTerm.f_CaseAlt_caseAltBody = dtb__8 } -> ((Base_dEncoding.v_encStr dtb__6) ((v_encBinders (Core_dTerm.v_binderPairs dtb__7)) ((v_encTerm dtb__8) mc1)))
  | _ -> failwith "DT: impossible branch"
))
# 64 "Vuna/Compiler/Core/Canonical.vuna"
and v_encAlts = (fun (xs : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ("[", (B_dData_dList.C_List__x58__x58_ ((string_of_int (Base_dEncoding.v_lenOf xs)), (B_dData_dList.C_List__x58__x58_ (":", ((v_encAltsGo xs) acc))))))))
# 68 "Vuna/Compiler/Core/Canonical.vuna"
and v_encAltsGo = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> ((v_encAlt dtb__9) ((v_encAltsGo dtb__10) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 77 "Vuna/Compiler/Core/Canonical.vuna"
and v_encTerm = (fun (mc0 : Core_dTerm.t_Term) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TNat (dtb__11) -> ((Base_dEncoding.v_encTag 18) ((Base_dEncoding.v_encInt dtb__11) mc1))
  | Core_dTerm.C_Term_TRecord (dtb__12, dtb__13) -> ((Base_dEncoding.v_encTag 17) ((Base_dEncoding.v_encStr dtb__12) ((v_encArgs dtb__13) mc1)))
  | Core_dTerm.C_Term_TFloat (dtb__14) -> ((Base_dEncoding.v_encTag 16) ((Base_dEncoding.v_encStr dtb__14) mc1))
  | Core_dTerm.C_Term_TIf (dtb__15, dtb__16, dtb__17) -> ((Base_dEncoding.v_encTag 15) ((v_encTerm dtb__15) ((v_encTerm dtb__16) ((v_encTerm dtb__17) mc1))))
  | Core_dTerm.C_Term_TBool (dtb__18) -> ((Base_dEncoding.v_encTag 14) ((Base_dEncoding.v_encBool dtb__18) mc1))
  | Core_dTerm.C_Term_TStr (dtb__19) -> ((Base_dEncoding.v_encTag 13) ((Base_dEncoding.v_encStr dtb__19) mc1))
  | Core_dTerm.C_Term_TInt (dtb__20) -> ((Base_dEncoding.v_encTag 12) ((Base_dEncoding.v_encInt dtb__20) mc1))
  | Core_dTerm.C_Term_TRecUpd (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25) -> ((Base_dEncoding.v_encTag 11) ((v_encTerm dtb__21) ((Base_dEncoding.v_encStr dtb__22) ((v_encBinders dtb__23) ((v_encInts dtb__24) ((v_encTerm dtb__25) mc1))))))
  | Core_dTerm.C_Term_TProj (dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> ((Base_dEncoding.v_encTag 10) ((v_encTerm dtb__26) ((Base_dEncoding.v_encStr dtb__27) ((v_encBinders dtb__28) ((Base_dEncoding.v_encInt dtb__29) ((Base_dEncoding.v_encInt dtb__30) mc1))))))
  | Core_dTerm.C_Term_TCase (dtb__31, dtb__32) -> ((Base_dEncoding.v_encTag 9) ((v_encTerm dtb__31) ((v_encAlts dtb__32) mc1)))
  | Core_dTerm.C_Term_TMk (dtb__33, dtb__34) -> ((Base_dEncoding.v_encTag 8) ((Base_dEncoding.v_encStr dtb__33) ((v_encArgs dtb__34) mc1)))
  | Core_dTerm.C_Term_TCon (dtb__35, dtb__36) -> ((Base_dEncoding.v_encTag 7) ((Base_dEncoding.v_encStr dtb__35) ((v_encArgs dtb__36) mc1)))
  | Core_dTerm.C_Term_TApp (dtb__37, dtb__38, dtb__39, dtb__40) -> ((Base_dEncoding.v_encTag 6) ((v_encTerm dtb__37) ((v_encTerm dtb__38) ((v_encRig dtb__39) mc1))))
  | Core_dTerm.C_Term_TLam (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45) -> ((Base_dEncoding.v_encTag 5) ((Base_dEncoding.v_encStr dtb__41) ((v_encRig dtb__42) ((v_encTerm dtb__45) mc1))))
  | Core_dTerm.C_Term_TPi (dtb__46, dtb__47, dtb__48, dtb__49, dtb__50) -> ((Base_dEncoding.v_encTag 4) ((Base_dEncoding.v_encStr dtb__46) ((Base_dEncoding.v_encBool dtb__47) ((v_encRig dtb__48) ((v_encTerm dtb__49) ((v_encTerm dtb__50) mc1))))))
  | Core_dTerm.C_Term_TType (dtb__51) -> ((Base_dEncoding.v_encTag 3) ((Base_dEncoding.v_encInt (Core_dTerm.v_levelToInt dtb__51)) mc1))
  | Core_dTerm.C_Term_TGlobal (dtb__52) -> ((Base_dEncoding.v_encTag 2) ((Base_dEncoding.v_encStr dtb__52) mc1))
  | Core_dTerm.C_Term_TMeta (dtb__53) -> ((Base_dEncoding.v_encTag 1) ((Base_dEncoding.v_encInt dtb__53) mc1))
  | Core_dTerm.C_Term_TVar (dtb__54, dtb__55, dtb__56) -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__54) ((Base_dEncoding.v_encInt dtb__55) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Core/Canonical.vuna"
let v_encTermBytes = (fun (t : Core_dTerm.t_Term) -> ((Base_dEncoding.v_encTop v_encTerm) t))

# 109 "Vuna/Compiler/Core/Canonical.vuna"
let v_decRig = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> (match dtb__57 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__58; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 } -> (if (dtb__58 = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core_dTerm.C_Rig_Rig0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 })) else (if (dtb__58 = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core_dTerm.C_Rig_Rig1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 })) else (if (dtb__58 = 2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core_dTerm.C_Rig_RigOmega; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__59 })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 137 "Vuna/Compiler/Core/Canonical.vuna"
let v_decBinder = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (match dtb__60 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 } -> (let nd_uscrut9 = ((v_decRig (fuel - 1)) dtb__62) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (match dtb__63 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__64 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 }))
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
let rec v_decArg = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decTerm (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (match dtb__66 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__67; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__68 } -> (let nd_uscrut9 = ((v_decRig (fuel - 1)) dtb__68) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__69) -> (match dtb__69 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__70; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__67; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__70 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__71 }))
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
and v_decAlt = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (match dtb__72 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__73; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__74 } -> (let nd_uscrut9 = (((Base_dEncoding.v_decList v_decBinder) (fuel - 1)) dtb__74) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (match dtb__75 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__76; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__77 } -> (let nd_uscrut16 = ((v_decTerm (fuel - 1)) dtb__77) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__78) -> (match dtb__78 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__79; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__80 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Core_dTerm.f_CaseAlt_caseAltName = dtb__73; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__76); Core_dTerm.f_CaseAlt_caseAltBody = dtb__79 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__80 }))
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
and v_decTerm = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (match dtb__81 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__82; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__83 } -> (if (dtb__82 = 0) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (match dtb__84 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__85; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__86 } -> (let nd_uscrut16 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__86) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__88; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__89 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (dtb__85, dtb__88, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__89 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 1) then (let nd_uscrut9 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (match dtb__90 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMeta (dtb__91)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 2) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (match dtb__93 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__94; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__95 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TGlobal (dtb__94)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__95 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 3) then (let nd_uscrut9 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> (match dtb__96 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TType ((Core_dTerm.v_levelOfInt dtb__97))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 4) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> (match dtb__99 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__101 } -> (let nd_uscrut16 = ((Base_dEncoding.v_decBool (fuel - 1)) dtb__101) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> (match dtb__102 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__103; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__104 } -> (let nd_uscrut23 = ((v_decRig (fuel - 1)) dtb__104) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__105) -> (match dtb__105 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__106; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__107 } -> (let nd_uscrut30 = ((v_decTerm (fuel - 1)) dtb__107) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__108) -> (match dtb__108 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 } -> (let nd_uscrut37 = ((v_decTerm (fuel - 1)) dtb__110) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__111) -> (match dtb__111 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TPi (dtb__100, dtb__103, dtb__106, dtb__109, dtb__112)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 }))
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
)) else (if (dtb__82 = 5) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match dtb__114 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> (let nd_uscrut16 = ((v_decRig (fuel - 1)) dtb__116) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match dtb__117 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__118; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__119 } -> (let nd_uscrut23 = ((v_decTerm (fuel - 1)) dtb__119) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (match dtb__120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__121; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TLam (dtb__115, dtb__118, B_dData_dMaybe.C_Maybe_Nothing, v_noSpan, dtb__121)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 }))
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
)) else (if (dtb__82 = 6) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__123) -> (match dtb__123 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__125 } -> (let nd_uscrut16 = ((v_decTerm (fuel - 1)) dtb__125) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (match dtb__126 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__127; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__128 } -> (let nd_uscrut23 = ((v_decRig (fuel - 1)) dtb__128) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (match dtb__129 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__130; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TApp (dtb__124, dtb__127, dtb__130, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__131 }))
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
)) else (if (dtb__82 = 7) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__132) -> (match dtb__132 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> (let nd_uscrut16 = (((Base_dEncoding.v_decList v_decArg) (fuel - 1)) dtb__134) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (match dtb__135 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__136; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__137 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCon (dtb__133, dtb__136)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__137 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 8) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (match dtb__138 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__139; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__140 } -> (let nd_uscrut16 = (((Base_dEncoding.v_decList v_decArg) (fuel - 1)) dtb__140) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__141) -> (match dtb__141 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__143 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TMk (dtb__139, dtb__142)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__143 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 9) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__144) -> (match dtb__144 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> (let nd_uscrut16 = (((Base_dEncoding.v_decList v_decAlt) (fuel - 1)) dtb__146) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (match dtb__147 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (dtb__145, dtb__148)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 10) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> (match dtb__150 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (let nd_uscrut16 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__152) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (match dtb__153 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__154; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__155 } -> (let nd_uscrut23 = (((Base_dEncoding.v_decList v_decBinder) (fuel - 1)) dtb__155) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (match dtb__156 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__157; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__158 } -> (let nd_uscrut30 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__158) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (match dtb__159 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__160; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__161 } -> (let nd_uscrut37 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__161) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> (match dtb__162 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__163; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__164 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TProj (dtb__151, dtb__154, dtb__157, dtb__160, dtb__163)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__164 }))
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
)) else (if (dtb__82 = 11) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (match dtb__165 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__166; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__167 } -> (let nd_uscrut16 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__167) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (match dtb__168 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__169; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__170 } -> (let nd_uscrut23 = (((Base_dEncoding.v_decList v_decBinder) (fuel - 1)) dtb__170) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (match dtb__171 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__172; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__173 } -> (let nd_uscrut30 = (((Base_dEncoding.v_decList Base_dEncoding.v_decInt) (fuel - 1)) dtb__173) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__175; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 } -> (let nd_uscrut37 = ((v_decTerm (fuel - 1)) dtb__176) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> (match dtb__177 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TRecUpd (dtb__166, dtb__169, dtb__172, dtb__175, dtb__178)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__179 }))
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
)) else (if (dtb__82 = 12) then (let nd_uscrut9 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (match dtb__180 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__181; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__182 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TInt (dtb__181)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__182 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 13) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (match dtb__183 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__184; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__185 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TStr (dtb__184)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__185 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 14) then (let nd_uscrut9 = ((Base_dEncoding.v_decBool (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (match dtb__186 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__187; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__188 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TBool (dtb__187)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__188 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 15) then (let nd_uscrut9 = ((v_decTerm (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (match dtb__189 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__190; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__191 } -> (let nd_uscrut16 = ((v_decTerm (fuel - 1)) dtb__191) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> (match dtb__192 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__193; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__194 } -> (let nd_uscrut23 = ((v_decTerm (fuel - 1)) dtb__194) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (match dtb__195 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TIf (dtb__190, dtb__193, dtb__196)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 }))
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
)) else (if (dtb__82 = 16) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (match dtb__198 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__199; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TFloat (dtb__199)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__200 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 17) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> (match dtb__201 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__202; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__203 } -> (let nd_uscrut16 = (((Base_dEncoding.v_decList v_decArg) (fuel - 1)) dtb__203) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (match dtb__204 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__205; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TRecord (dtb__202, dtb__205)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__82 = 18) then (let nd_uscrut9 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__83) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TNat (dtb__208)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 }))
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
let v_decTermComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decTerm (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (match dtb__210 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__211; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__212 } -> (if (Base_dEncoding.v_curAtEnd dtb__212) then (B_dData_dMaybe.C_Maybe_Just (dtb__211)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
