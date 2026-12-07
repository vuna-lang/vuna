open Vuna_runtime
# 31 "Vunac/Elab/Match.vuna"
let rec v_allVarPats = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Frontend_dAst.C_Pat_PVar (dtb__2, dtb__3) -> (v_allVarPats dtb__1)
  | Frontend_dAst.C_Pat_PWild (dtb__4) -> (v_allVarPats dtb__1)
  | Frontend_dAst.C_Pat_PAs (dtb__5, dtb__6, dtb__7) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__8, dtb__9, dtb__10) -> false
  | Frontend_dAst.C_Pat_PInt (dtb__11, dtb__12) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__13, dtb__14) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__15, dtb__16, dtb__17) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vunac/Elab/Match.vuna"
let rec v_isPIntPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__18, dtb__19, dtb__20) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__21, dtb__22) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__23, dtb__24, dtb__25) -> false
  | Frontend_dAst.C_Pat_PWild (dtb__26) -> false
  | Frontend_dAst.C_Pat_PVar (dtb__27, dtb__28) -> false
  | Frontend_dAst.C_Pat_PAs (dtb__29, dtb__30, dtb__31) -> (v_isPIntPat dtb__30)
  | Frontend_dAst.C_Pat_PInt (dtb__32, dtb__33) -> true
  | _ -> failwith "DT: impossible branch"
))

# 46 "Vunac/Elab/Match.vuna"
let rec v_allPIntFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__34 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__36; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__37 } -> (match dtb__36 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (v_isPIntPat dtb__38) then (v_allPIntFirstCol dtb__35) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vunac/Elab/Match.vuna"
let rec v_firstPIntHasZero = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> (match dtb__42 with
  | Core.C_List_Nil -> (v_firstPIntHasZero dtb__41)
  | Core.C_List__x58__x58_ (dtb__44, dtb__45) -> (match dtb__44 with
  | Frontend_dAst.C_Pat_PInt (dtb__46, dtb__47) -> (if (dtb__46 = 0) then true else (v_firstPIntHasZero dtb__41))
  | Frontend_dAst.C_Pat_PAs (dtb__48, dtb__49, dtb__50) -> (match dtb__49 with
  | Frontend_dAst.C_Pat_PInt (dtb__51, dtb__52) -> (if (dtb__51 = 0) then true else (v_firstPIntHasZero dtb__41))
  | Frontend_dAst.C_Pat_PVar (dtb__53, dtb__54) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PWild (dtb__55) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PCon (dtb__56, dtb__57, dtb__58) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PStr (dtb__59, dtb__60) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PRecord (dtb__61, dtb__62, dtb__63) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PAs (dtb__64, dtb__65, dtb__66) -> (v_firstPIntHasZero dtb__41)
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PVar (dtb__67, dtb__68) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PWild (dtb__69) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PCon (dtb__70, dtb__71, dtb__72) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PStr (dtb__73, dtb__74) -> (v_firstPIntHasZero dtb__41)
  | Frontend_dAst.C_Pat_PRecord (dtb__75, dtb__76, dtb__77) -> (v_firstPIntHasZero dtb__41)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vunac/Elab/Match.vuna"
let rec v_clauseArityTooMany = (fun (mc0 : int) (mc1 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__78 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__80; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__81 } -> (if ((B_dData_dList.v_length dtb__80) > mc0) then true else ((v_clauseArityTooMany mc0) dtb__79))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vunac/Elab/Match.vuna"
let v_clauseHeadSpan = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Core.C_List_Nil -> (Frontend_dAst.v_exprSpan mc1)
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (Frontend_dAst.v_patSpan dtb__82)
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vunac/Elab/Match.vuna"
let rec v_stripAsPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__84, dtb__85, dtb__86) -> (v_stripAsPat dtb__85)
  | _ -> mc0
))

# 131 "Vunac/Elab/Match.vuna"
let rec v_reachableGo = (fun (mc0 : ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat Core.t_List Core.t_List) (mc4 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (let qs = ((B_dData_dList.v_map v_stripAsPat) dtb__89) in (match (((((Elab_dCoverage.v_clauseCoverWith mc0) mc1) mc2) mc3) qs) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> ((Base_dErrorCatalog_dElab.v_tcErr0 ((v_clauseHeadSpan dtb__89) dtb__90)) Base_dErrorCatalog_dElab.C_TcError_ClauseUnreachable)
  | _ -> (((((v_reachableGo mc0) mc1) mc2) (Core.C_List__x58__x58_ (qs, mc3))) dtb__88)
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (true))
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vunac/Elab/Match.vuna"
let v_matrixOf = (fun (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((B_dData_dList.v_map (B_dData_dList.v_map v_stripAsPat)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) clauses)))

# 122 "Vunac/Elab/Match.vuna"
let v_checkReachableWith = (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let rows = (v_matrixOf clauses) in (if (Elab_dCoverage.v_uniformArity rows) then (((((v_reachableGo reach) table) (bi_natFromInt (Elab_dCoverage.v_coverageFuelFor rows))) Core.C_List_Nil) clauses) else (Base_dDiagnostic.C_Check_OkC (true)))))

# 119 "Vunac/Elab/Match.vuna"
let v_checkReachable = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_checkReachableWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 170 "Vunac/Elab/Match.vuna"
let v_arityOf = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__93)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 177 "Vunac/Elab/Match.vuna"
let rec v_paramNamesGo = (fun (remaining : int) (n : int) (acc : string Core.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_paramNamesGo (remaining - 1)) n) (Core.C_List__x58__x58_ (("mc" ^ (string_of_int (n - remaining))), acc)))))

# 174 "Vunac/Elab/Match.vuna"
let v_paramNames = (fun (n : int) -> (((v_paramNamesGo (n - 0)) n) Core.C_List_Nil))

# 184 "Vunac/Elab/Match.vuna"
let rec v_wrapLambdas = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (Frontend_dAst.C_Expr_ELam ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__95; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Core.C_List_Nil)), ((v_wrapLambdas dtb__96) mc1), (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vunac/Elab/Match.vuna"
let v_litPatMatches = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__97, dtb__98) -> (match mc1 with
  | Frontend_dAst.C_Pat_PStr (dtb__99, dtb__100) -> (dtb__97 = dtb__99)
  | Frontend_dAst.C_Pat_PVar (dtb__101, dtb__102) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__103) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__104, dtb__105, dtb__106) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__107, dtb__108, dtb__109) -> false
  | Frontend_dAst.C_Pat_PInt (dtb__110, dtb__111) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__112, dtb__113, dtb__114) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PInt (dtb__115, dtb__116) -> (match mc1 with
  | Frontend_dAst.C_Pat_PInt (dtb__117, dtb__118) -> (dtb__115 = dtb__117)
  | Frontend_dAst.C_Pat_PVar (dtb__119, dtb__120) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__121) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__122, dtb__123, dtb__124) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__125, dtb__126, dtb__127) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__128, dtb__129) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__130, dtb__131, dtb__132) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 262 "Vunac/Elab/Match.vuna"
let v_litPatExpr = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__133, dtb__134) -> (Frontend_dAst.C_Expr_EStr (dtb__133, dtb__134))
  | Frontend_dAst.C_Pat_PInt (dtb__135, dtb__136) -> (Frontend_dAst.C_Expr_EInt (dtb__135, dtb__136))
  | _ -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })))
))

# 294 "Vunac/Elab/Match.vuna"
let rec v_hasAsHead = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__137, dtb__138) -> (let nd_uscrut4 = dtb__137 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__139; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__140 } -> (match dtb__139 with
  | Core.C_List__x58__x58_ (dtb__141, dtb__142) -> (match dtb__141 with
  | Frontend_dAst.C_Pat_PAs (dtb__143, dtb__144, dtb__145) -> true
  | _ -> (v_hasAsHead dtb__138)
)
  | _ -> (v_hasAsHead dtb__138)
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vunac/Elab/Match.vuna"
let v_innerOfHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__146, dtb__147, dtb__148) -> dtb__147
  | _ -> mc0
))

# 325 "Vunac/Elab/Match.vuna"
let v_firstPatSpan = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (match dtb__151 with
  | Core.C_List__x58__x58_ (dtb__153, dtb__154) -> (Frontend_dAst.v_patSpan dtb__153)
  | _ -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }
))

# 349 "Vunac/Elab/Match.vuna"
let rec v_familyOfCtor = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__157; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__158; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__159 } -> (if ((B_dData_dList.v_memName mc1) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__159)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 })) else ((v_familyOfCtor dtb__156) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 381 "Vunac/Elab/Match.vuna"
let rec v_anyIn = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (if ((B_dData_dList.v_memName dtb__162) mc0) then true else ((v_anyIn mc0) dtb__163))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vunac/Elab/Match.vuna"
let rec v_uniqueTargetFamilyGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string Core.t_List) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__164, dtb__165) -> (let nd_uscrut6 = ((v_familyOfCtor mc0) dtb__164) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (match dtb__166 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__167; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__168 } -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_uniqueTargetFamilyGo mc0) dtb__165) (B_dData_dMaybe.C_Maybe_Just (dtb__168)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_uniqueTargetFamilyGo mc0) dtb__165) mc2)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vunac/Elab/Match.vuna"
let v_uniqueTargetFamily = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (targets : string Core.t_List) -> (((v_uniqueTargetFamilyGo table) targets) B_dData_dMaybe.C_Maybe_Nothing))

# 366 "Vunac/Elab/Match.vuna"
let v_overloadFamily = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (h : string) -> (match (Frontend_dReserved.v_overCtorTargets h) with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | dtb__170 -> (match ((Elab_dCoverage.v_familyNamed table) Base_dIntrinsics.v_listFamilyName) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (match dtb__171 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__172; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__173; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__174 } -> (if ((v_anyIn ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__174)) dtb__170) then (B_dData_dMaybe.C_Maybe_Just (dtb__174)) else ((v_uniqueTargetFamily table) dtb__170))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_uniqueTargetFamily table) dtb__170)
  | _ -> failwith "DT: impossible branch"
)
))

# 354 "Vunac/Elab/Match.vuna"
let v_familyOfHead = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (h : string) -> (match ((v_familyOfCtor table) h) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__175)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = (Frontend_dReserved.v_classify h) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (match dtb__176 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((Elab_dCoverage.v_familyOfShortCtors table) (Core.C_List__x58__x58_ ("::", (Core.C_List__x58__x58_ ("Cons", Core.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((Elab_dCoverage.v_familyOfShortCtors table) (Core.C_List__x58__x58_ ("Nil", Core.C_List_Nil)))
  | _ -> ((v_overloadFamily table) h)
)
  | _ -> ((v_overloadFamily table) h)
))
  | _ -> failwith "DT: impossible branch"
))

# 400 "Vunac/Elab/Match.vuna"
let rec v_canonHeads = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__177, dtb__178) -> (match ((Elab_dCoverage.v_sentinelCtorIn mc0) dtb__177) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (match ((v_canonHeads mc0) dtb__178) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__179, dtb__180))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 416 "Vunac/Elab/Match.vuna"
let v_familyCoverVerdict = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> (match ((v_familyOfHead mc0) dtb__181) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (let names = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__183) in (match ((v_canonHeads dtb__183) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (if ((B_dData_dList.v_allMem names) dtb__184) then Elab_dCoverage.C_CoverVerdict_CoverProved else Elab_dCoverage.C_CoverVerdict_CoverMissing)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vunac/Elab/Match.vuna"
let rec v_anyNeedsReachHead = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__185, dtb__186) -> (if ((Elab_dCoverage.v_ctorNeedsReachOracle mc0) dtb__185) then true else ((v_anyNeedsReachHead mc0) dtb__186))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vunac/Elab/Match.vuna"
let rec v_isCatchAllHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__187, dtb__188, dtb__189) -> (v_isCatchAllHead dtb__188)
  | Frontend_dAst.C_Pat_PWild (dtb__190) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__191, dtb__192) -> true
  | _ -> false
))

# 448 "Vunac/Elab/Match.vuna"
let rec v_anyCatchAllHead = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__193 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__195; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 } -> (match dtb__195 with
  | Core.C_List__x58__x58_ (dtb__197, dtb__198) -> (if (v_isCatchAllHead dtb__197) then true else (v_anyCatchAllHead dtb__194))
  | Core.C_List_Nil -> (v_anyCatchAllHead dtb__194)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vunac/Elab/Match.vuna"
let rec v_hasCtorHead = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__199, dtb__200) -> (let nd_uscrut4 = dtb__199 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__201; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__202 } -> (match dtb__201 with
  | Core.C_List_Nil -> (v_hasCtorHead dtb__200)
  | Core.C_List__x58__x58_ (dtb__203, dtb__204) -> (match dtb__203 with
  | Frontend_dAst.C_Pat_PCon (dtb__205, dtb__206, dtb__207) -> true
  | _ -> (v_hasCtorHead dtb__200)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 474 "Vunac/Elab/Match.vuna"
let rec v_allCtorHeads = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__208, dtb__209) -> (let nd_uscrut4 = dtb__208 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> (match dtb__210 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | Frontend_dAst.C_Pat_PCon (dtb__214, dtb__215, dtb__216) -> (v_allCtorHeads dtb__209)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 489 "Vunac/Elab/Match.vuna"
let v_isWildPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PWild (dtb__217) -> true
  | _ -> false
))

# 485 "Vunac/Elab/Match.vuna"
let rec v_allWildPats = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__218, dtb__219) -> (if (v_isWildPat dtb__218) then (v_allWildPats dtb__219) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vunac/Elab/Match.vuna"
let v_firstPats = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__222; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__223 } -> dtb__222
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vunac/Elab/Match.vuna"
let rec v_irrefutablePat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__224, dtb__225, dtb__226) -> (v_irrefutablePat dtb__225)
  | Frontend_dAst.C_Pat_PWild (dtb__227) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__228, dtb__229) -> true
  | _ -> false
))

# 504 "Vunac/Elab/Match.vuna"
let rec v_allIrrefutablePats = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__230, dtb__231) -> (if (v_irrefutablePat dtb__230) then (v_allIrrefutablePats dtb__231) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vunac/Elab/Match.vuna"
let[@tail_mod_cons] rec v_pruneRows = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__232, dtb__233) -> (if (v_allIrrefutablePats (B_dData_dTuple_dOps.v_firstOf dtb__232)) then (Core.C_List__x58__x58_ (dtb__232, Core.C_List_Nil)) else (Core.C_List__x58__x58_ (dtb__232, (v_pruneRows dtb__233))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vunac/Elab/Match.vuna"
let rec v_allEmptyPats = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__234, dtb__235) -> (let nd_uscrut4 = dtb__234 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__236; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__237 } -> (match dtb__236 with
  | Core.C_List_Nil -> (v_allEmptyPats dtb__235)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vunac/Elab/Match.vuna"
let v_bodyOfFirst = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List_Nil -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })))
  | Core.C_List__x58__x58_ (dtb__238, dtb__239) -> (match dtb__238 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__240; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__241 } -> dtb__241
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 524 "Vunac/Elab/Match.vuna"
let v_isVarPatD = (fun (p : Frontend_dAst.t_Pat) -> (Elab_dCoverage.v_patIsBinder p))

# 527 "Vunac/Elab/Match.vuna"
let rec v_allVarHeads = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__242, dtb__243) -> (let nd_uscrut4 = dtb__242 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__244; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__245 } -> (match dtb__244 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__246, dtb__247) -> (if (v_isVarPatD dtb__246) then (v_allVarHeads dtb__243) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vunac/Elab/Match.vuna"
let rec v_stripFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__248, dtb__249) -> (let nd_uscrut4 = dtb__248 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__250; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__251 } -> (match dtb__250 with
  | Core.C_List__x58__x58_ (dtb__252, dtb__253) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__253; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__251 }, (v_stripFirstCol dtb__249)))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__248, (v_stripFirstCol dtb__249)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vunac/Elab/Match.vuna"
let rec v_patNamesOf = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__254, dtb__255, dtb__256) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patNamesOf (B_dData_dTuple_dOps.v_secondOf (Obj.magic f))))) dtb__255)
  | Frontend_dAst.C_Pat_PStr (dtb__257, dtb__258) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__259, dtb__260) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__261, dtb__262, dtb__263) -> ((B_dData_dList.v_concatMap v_patNamesOf) dtb__262)
  | Frontend_dAst.C_Pat_PWild (dtb__264) -> Core.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__265, dtb__266, dtb__267) -> (Core.C_List__x58__x58_ (dtb__265, (v_patNamesOf dtb__266)))
  | Frontend_dAst.C_Pat_PVar (dtb__268, dtb__269) -> (Core.C_List__x58__x58_ (dtb__268, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vunac/Elab/Match.vuna"
let rec v_bindNames = (fun (mc0 : Frontend_dAst.t_Binding Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__270, dtb__271) -> ((B_dData_dList.v_append (v_patNamesOf (dtb__270).Frontend_dAst.f_Binding_bindPat)) (v_bindNames dtb__271))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vunac/Elab/Match.vuna"
let rec v_renameExprF = (fun (fuel : int) (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__272, dtb__273) -> (if (dtb__272 = oldName) then (Frontend_dAst.C_Expr_EVar (newName, dtb__273)) else e)
  | Frontend_dAst.C_Expr_EInt (dtb__274, dtb__275) -> (Frontend_dAst.C_Expr_EInt (dtb__274, dtb__275))
  | Frontend_dAst.C_Expr_EStr (dtb__276, dtb__277) -> (Frontend_dAst.C_Expr_EStr (dtb__276, dtb__277))
  | Frontend_dAst.C_Expr_EFloat (dtb__278, dtb__279) -> (Frontend_dAst.C_Expr_EFloat (dtb__278, dtb__279))
  | Frontend_dAst.C_Expr_ELam (dtb__280, dtb__281, dtb__282) -> (Frontend_dAst.C_Expr_ELam (dtb__280, (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__280)) dtb__281), dtb__282))
  | Frontend_dAst.C_Expr_EApp (dtb__283, dtb__284, dtb__285) -> (Frontend_dAst.C_Expr_EApp (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__283), ((B_dData_dList.v_map (((v_renameExprF (fuel - 1)) oldName) newName)) dtb__284), dtb__285))
  | Frontend_dAst.C_Expr_EPi (dtb__286, dtb__287, dtb__288, dtb__289, dtb__290, dtb__291) -> (Frontend_dAst.C_Expr_EPi (dtb__286, dtb__287, dtb__288, ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__289), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (Core.C_List__x58__x58_ (dtb__286, Core.C_List_Nil))) dtb__290), dtb__291))
  | Frontend_dAst.C_Expr_ELet (dtb__292, dtb__293, dtb__294, dtb__295) -> (Frontend_dAst.C_Expr_ELet (((B_dData_dList.v_map (((v_renameBindF (fuel - 1)) oldName) newName)) dtb__292), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_bindNames dtb__292)) dtb__293), dtb__294, dtb__295))
  | Frontend_dAst.C_Expr_ECase (dtb__296, dtb__297, dtb__298) -> (Frontend_dAst.C_Expr_ECase (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__296), ((B_dData_dList.v_map (((v_renameAltF (fuel - 1)) oldName) newName)) dtb__297), dtb__298))
  | Frontend_dAst.C_Expr_EIf (dtb__299, dtb__300, dtb__301, dtb__302) -> (Frontend_dAst.C_Expr_EIf (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__299), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__300), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__301), dtb__302))
  | Frontend_dAst.C_Expr_EField (dtb__303, dtb__304, dtb__305) -> (Frontend_dAst.C_Expr_EField (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__303), dtb__304, dtb__305))
  | Frontend_dAst.C_Expr_ERecord (dtb__306, dtb__307, dtb__308) -> (Frontend_dAst.C_Expr_ERecord (dtb__306, ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__307), dtb__308))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__309, dtb__310, dtb__311) -> (Frontend_dAst.C_Expr_ERecUpdate (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__309), ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__310), dtb__311))
  | Frontend_dAst.C_Expr_EDo (dtb__312, dtb__313) -> (Frontend_dAst.C_Expr_EDo (dtb__312, dtb__313))
  | Frontend_dAst.C_Expr_EInterp (dtb__314, dtb__315) -> (Frontend_dAst.C_Expr_EInterp (((((v_renameInterpPartsF (fuel - 1)) oldName) newName) dtb__314), dtb__315))
  | _ -> failwith "DT: impossible branch"
)))
# 593 "Vunac/Elab/Match.vuna"
and v_renameInterpPartsF = (fun (mc0 : int) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_InterpPart Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__316 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__318) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__318)), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__317)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__319) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole (((((v_renameExprF (mc0 - 1)) mc1) mc2) dtb__319))), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__317)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 602 "Vunac/Elab/Match.vuna"
and v_renameExprUnlessF = (fun (fuel : int) (oldName : string) (newName : string) (names : string Core.t_List) (body : Frontend_dAst.t_Expr) -> (if ((B_dData_dList.v_memName oldName) names) then body else ((((v_renameExprF (fuel - 1)) oldName) newName) body)))
# 606 "Vunac/Elab/Match.vuna"
and v_renameBindF = (fun (fuel : int) (oldName : string) (newName : string) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__321) -> (Frontend_dAst.C_BindingValue_BVal (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__321)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__322) -> (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_map (((v_renameLocalClauseF (fuel - 1)) oldName) newName)) dtb__322)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__320) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__320 with Frontend_dAst.f_BindingSig_sigType = ((((v_renameExprF (fuel - 1)) oldName) newName) (dtb__320).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 619 "Vunac/Elab/Match.vuna"
and v_renameFieldValueF = (fun (fuel : int) (oldName : string) (newName : string) (field : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf field); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_renameExprF (fuel - 1)) oldName) newName) (B_dData_dTuple_dOps.v_secondOf field)) })
# 623 "Vunac/Elab/Match.vuna"
and v_renameLocalClauseF = (fun (fuel : int) (oldName : string) (newName : string) (clause : Frontend_dAst.t_LocalClause) -> { clause with Frontend_dAst.f_LocalClause_lcBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_concatMap v_patNamesOf) (clause).Frontend_dAst.f_LocalClause_lcPats)) (clause).Frontend_dAst.f_LocalClause_lcBody) })
# 648 "Vunac/Elab/Match.vuna"
and v_renameAltF = (fun (fuel : int) (oldName : string) (newName : string) (alt : Frontend_dAst.t_Alt) -> { alt with Frontend_dAst.f_Alt_altBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_patNamesOf (alt).Frontend_dAst.f_Alt_altPat)) (alt).Frontend_dAst.f_Alt_altBody) })

# 568 "Vunac/Elab/Match.vuna"
let v_renameExpr = (fun (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> ((((v_renameExprF ((Frontend_dAstWeight.v_exprBudget 32) e)) oldName) newName) e))

# 234 "Vunac/Elab/Match.vuna"
let v_literalBranchBody = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__323, dtb__324) -> (((v_renameExpr dtb__323) mc0) mc2)
  | _ -> mc2
))

# 224 "Vunac/Elab/Match.vuna"
let rec v_filterLitBranch = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__325, dtb__326) -> (match dtb__325 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__327; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } -> (match dtb__327 with
  | Core.C_List_Nil -> ((((v_filterLitBranch mc0) mc1) dtb__326) mc3)
  | Core.C_List__x58__x58_ (dtb__329, dtb__330) -> (if ((v_litPatMatches mc0) dtb__329) then ((((v_filterLitBranch mc0) mc1) dtb__326) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_literalBranchBody mc1) dtb__329) dtb__328) }, mc3))) else ((((v_filterLitBranch mc0) mc1) dtb__326) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc3)
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vunac/Elab/Match.vuna"
let v_litBranchClauses = (fun (lit : Frontend_dAst.t_Pat) (pos : string) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((v_filterLitBranch lit) pos) clauses) Core.C_List_Nil))

# 318 "Vunac/Elab/Match.vuna"
let v_renameAsHead = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__331, dtb__332) -> (((v_renameExpr dtb__331) mc0) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__333, dtb__334, dtb__335) -> (((v_renameExpr dtb__333) mc0) mc2)
  | _ -> mc2
))

# 310 "Vunac/Elab/Match.vuna"
let v_asInnerClause = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__336; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__337 } -> (match dtb__336 with
  | Core.C_List_Nil -> mc1
  | Core.C_List__x58__x58_ (dtb__338, dtb__339) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((v_innerOfHead dtb__338), Core.C_List_Nil))) dtb__339); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_renameAsHead mc0) dtb__338) dtb__337) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vunac/Elab/Match.vuna"
let rec v_prepColumn = (fun (mc0 : bool) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__340, dtb__341) -> (let nd_uscrut6 = dtb__340 in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__342; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 } -> (match dtb__342 with
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (dtb__340, (((v_prepColumn mc0) mc1) dtb__341)))
  | Core.C_List__x58__x58_ (dtb__344, dtb__345) -> (match dtb__344 with
  | Frontend_dAst.C_Pat_PVar (dtb__346, dtb__347) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_renameExpr dtb__346) mc1) dtb__343) }, (((v_prepColumn mc0) mc1) dtb__341)))
  | Frontend_dAst.C_Pat_PWild (dtb__348) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 }, (((v_prepColumn mc0) mc1) dtb__341)))
  | Frontend_dAst.C_Pat_PAs (dtb__349, dtb__350, dtb__351) -> (Core.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 } else dtb__340), (((v_prepColumn mc0) mc1) dtb__341)))
  | Frontend_dAst.C_Pat_PCon (dtb__352, dtb__353, dtb__354) -> (Core.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 } else dtb__340), (((v_prepColumn mc0) mc1) dtb__341)))
  | Frontend_dAst.C_Pat_PInt (dtb__355, dtb__356) -> (Core.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 } else dtb__340), (((v_prepColumn mc0) mc1) dtb__341)))
  | Frontend_dAst.C_Pat_PStr (dtb__357, dtb__358) -> (Core.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 } else dtb__340), (((v_prepColumn mc0) mc1) dtb__341)))
  | Frontend_dAst.C_Pat_PRecord (dtb__359, dtb__360, dtb__361) -> (Core.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 } else dtb__340), (((v_prepColumn mc0) mc1) dtb__341)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 565 "Vunac/Elab/Match.vuna"
let v_prepVarColumn = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_prepColumn true) pos) clauses))

# 662 "Vunac/Elab/Match.vuna"
let rec v_natPatHeadName = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__362, dtb__363, dtb__364) -> (v_natPatHeadName dtb__363)
  | Frontend_dAst.C_Pat_PInt (dtb__365, dtb__366) -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__365 = 0) then Base_dIntrinsics.v_natZeroCtor else Base_dIntrinsics.v_natSuccCtor)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 709 "Vunac/Elab/Match.vuna"
let rec v_ctorHeadSpan = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) (mc2 : Base_dLoc.t_Span) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__367, dtb__368) -> (let nd_uscrut6 = dtb__367 in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__369; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__370 } -> (match dtb__369 with
  | Core.C_List_Nil -> (((v_ctorHeadSpan dtb__368) mc1) mc2)
  | Core.C_List__x58__x58_ (dtb__371, dtb__372) -> (match dtb__371 with
  | Frontend_dAst.C_Pat_PCon (dtb__373, dtb__374, dtb__375) -> (if (dtb__373 = mc1) then (Frontend_dAst.v_nodeRefSpan dtb__375) else (((v_ctorHeadSpan dtb__368) mc1) mc2))
  | Frontend_dAst.C_Pat_PInt (dtb__376, dtb__377) -> (if (if (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (dtb__376 = 0) else false) then true else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (dtb__376 > 0) else false)) then (Frontend_dAst.v_nodeRefSpan dtb__377) else (((v_ctorHeadSpan dtb__368) mc1) mc2))
  | Frontend_dAst.C_Pat_PVar (dtb__378, dtb__379) -> (((v_ctorHeadSpan dtb__368) mc1) mc2)
  | Frontend_dAst.C_Pat_PWild (dtb__380) -> (((v_ctorHeadSpan dtb__368) mc1) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__381, dtb__382, dtb__383) -> (((v_ctorHeadSpan dtb__368) mc1) mc2)
  | Frontend_dAst.C_Pat_PStr (dtb__384, dtb__385) -> (((v_ctorHeadSpan dtb__368) mc1) mc2)
  | Frontend_dAst.C_Pat_PRecord (dtb__386, dtb__387, dtb__388) -> (((v_ctorHeadSpan dtb__368) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vunac/Elab/Match.vuna"
let rec v_ctorSubPatCount = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__389, dtb__390) -> (let nd_uscrut5 = dtb__389 in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__391; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__392 } -> (match dtb__391 with
  | Core.C_List_Nil -> ((v_ctorSubPatCount dtb__390) mc1)
  | Core.C_List__x58__x58_ (dtb__393, dtb__394) -> (match dtb__393 with
  | Frontend_dAst.C_Pat_PCon (dtb__395, dtb__396, dtb__397) -> (if (dtb__395 = mc1) then (B_dData_dList.v_length dtb__396) else ((v_ctorSubPatCount dtb__390) mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__398, dtb__399) -> (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__398 = 0) then 0 else ((v_ctorSubPatCount dtb__390) mc1)) else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__398 > 0) then 1 else ((v_ctorSubPatCount dtb__390) mc1)) else ((v_ctorSubPatCount dtb__390) mc1)))
  | Frontend_dAst.C_Pat_PVar (dtb__400, dtb__401) -> ((v_ctorSubPatCount dtb__390) mc1)
  | Frontend_dAst.C_Pat_PWild (dtb__402) -> ((v_ctorSubPatCount dtb__390) mc1)
  | Frontend_dAst.C_Pat_PAs (dtb__403, dtb__404, dtb__405) -> ((v_ctorSubPatCount dtb__390) mc1)
  | Frontend_dAst.C_Pat_PStr (dtb__406, dtb__407) -> ((v_ctorSubPatCount dtb__390) mc1)
  | Frontend_dAst.C_Pat_PRecord (dtb__408, dtb__409, dtb__410) -> ((v_ctorSubPatCount dtb__390) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 759 "Vunac/Elab/Match.vuna"
let rec v_subNamesForGoGo = (fun (pos : string) (remaining : int) (n : int) (acc : string Core.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else ((((v_subNamesForGoGo pos) (remaining - 1)) n) (Core.C_List__x58__x58_ ((String.concat "" ["_sc_"; pos; "_"; (string_of_int (n - remaining))]), acc)))))

# 756 "Vunac/Elab/Match.vuna"
let v_subNamesForGo = (fun (pos : string) (i : int) (n : int) (acc : string Core.t_List) -> ((((v_subNamesForGoGo pos) (n - i)) n) acc))

# 753 "Vunac/Elab/Match.vuna"
let v_subNamesFor = (fun (pos : string) (n : int) -> ((((v_subNamesForGo pos) 0) n) Core.C_List_Nil))

# 776 "Vunac/Elab/Match.vuna"
let[@tail_mod_cons] rec v_addNameDistinct = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (if (dtb__411 = mc0) then (Core.C_List__x58__x58_ (dtb__411, dtb__412)) else (Core.C_List__x58__x58_ (dtb__411, ((v_addNameDistinct mc0) dtb__412))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vunac/Elab/Match.vuna"
let rec v_column0Heads = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__413, dtb__414) -> (match dtb__413 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 } -> (match dtb__415 with
  | Core.C_List__x58__x58_ (dtb__417, dtb__418) -> (match (v_stripAsPat dtb__417) with
  | Frontend_dAst.C_Pat_PCon (dtb__419, dtb__420, dtb__421) -> ((v_addNameDistinct dtb__419) (v_column0Heads dtb__414))
  | _ -> (v_column0Heads dtb__414)
)
  | Core.C_List_Nil -> (v_column0Heads dtb__414)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vunac/Elab/Match.vuna"
let v_needsReachOracle = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if ((v_anyNeedsReachHead table) (v_column0Heads clauses)) then (v_anyCatchAllHead clauses) else false))

# 667 "Vunac/Elab/Match.vuna"
let rec v_natPatHeads = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__422, dtb__423) -> (match dtb__422 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__424; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__425 } -> (match dtb__424 with
  | Core.C_List_Nil -> (v_natPatHeads dtb__423)
  | Core.C_List__x58__x58_ (dtb__426, dtb__427) -> (match (v_natPatHeadName dtb__426) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__428) -> ((v_addNameDistinct dtb__428) (v_natPatHeads dtb__423))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_natPatHeads dtb__423)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vunac/Elab/Match.vuna"
let rec v_ctorHeads = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__429, dtb__430) -> (let nd_uscrut4 = dtb__429 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__431; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__432 } -> (match dtb__431 with
  | Core.C_List_Nil -> (v_ctorHeads dtb__430)
  | Core.C_List__x58__x58_ (dtb__433, dtb__434) -> (match dtb__433 with
  | Frontend_dAst.C_Pat_PCon (dtb__435, dtb__436, dtb__437) -> ((v_addNameDistinct dtb__435) (v_ctorHeads dtb__430))
  | _ -> (v_ctorHeads dtb__430)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 675 "Vunac/Elab/Match.vuna"
let v_matrixHeads = (fun (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let heads = (v_ctorHeads clauses) in (if (if ((B_dData_dList.v_memName Base_dIntrinsics.v_natZeroCtor) heads) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_natSuccCtor) heads)) then (B_dData_dList.v_nubNames ((B_dData_dList.v_append heads) (v_natPatHeads clauses))) else heads)))

# 784 "Vunac/Elab/Match.vuna"
let rec v_clausesForCtor = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat Core.t_List) (mc2 : string) (mc3 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__438, dtb__439) -> (let nd_uscrut7 = dtb__438 in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__440; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 } -> (match dtb__440 with
  | Core.C_List_Nil -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)
  | Core.C_List__x58__x58_ (dtb__442, dtb__443) -> (match dtb__442 with
  | Frontend_dAst.C_Pat_PCon (dtb__444, dtb__445, dtb__446) -> (if (dtb__444 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__445) dtb__443); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__439))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__439))
  | Frontend_dAst.C_Pat_PVar (dtb__447, dtb__448) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) dtb__443); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_renameExpr dtb__447) mc2) dtb__441) }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)))
  | Frontend_dAst.C_Pat_PWild (dtb__449) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) dtb__443); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)))
  | Frontend_dAst.C_Pat_PInt (dtb__450, dtb__451) -> (if (mc0 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__450 = 0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__443; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__439))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)) else (if (mc0 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__450 > 0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__450 - 1), dtb__451)), dtb__443)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__439))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)))
  | Frontend_dAst.C_Pat_PStr (dtb__452, dtb__453) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)
  | Frontend_dAst.C_Pat_PRecord (dtb__454, dtb__455, dtb__456) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)
  | Frontend_dAst.C_Pat_PAs (dtb__457, dtb__458, dtb__459) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__439)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 818 "Vunac/Elab/Match.vuna"
let rec v_filterFallback = (fun (mc0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__460, dtb__461) -> (let nd_uscrut4 = dtb__460 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__463 } -> (match dtb__462 with
  | Core.C_List_Nil -> (v_filterFallback dtb__461)
  | Core.C_List__x58__x58_ (dtb__464, dtb__465) -> (if (v_isVarPatD dtb__464) then (Core.C_List__x58__x58_ (dtb__460, (v_filterFallback dtb__461))) else (v_filterFallback dtb__461))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 837 "Vunac/Elab/Match.vuna"
let v_prepFallbacks = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_prepColumn false) pos) clauses))

# 192 "Vunac/Elab/Match.vuna"
let rec v_litAltExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (pos : string) (restParams : string Core.t_List) (fb : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else ((((((v_litAltExprGo table) clauses) pos) restParams) fb) fuel)))
# 196 "Vunac/Elab/Match.vuna"
and v_litAltExprGo = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (pos : string) (restParams : string Core.t_List) (fb : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else (let nd_uscrut6 = clauses in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__466, dtb__467) -> (match dtb__466 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__468; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__469 } -> (match dtb__468 with
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dElab.v_tcErr0 fb) Base_dErrorCatalog_dElab.C_TcError_ClauseTooManyPatterns)
  | Core.C_List__x58__x58_ (dtb__470, dtb__471) -> (match dtb__470 with
  | Frontend_dAst.C_Pat_PVar (dtb__472, dtb__473) -> (((((v_buildColumnExpr table) ((v_prepVarColumn pos) clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PWild (dtb__474) -> (((((v_buildColumnExpr table) (v_stripFirstCol clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PAs (dtb__475, dtb__476, dtb__477) -> ((Base_dCheck.v_bind ((((((v_litAltExprGo table) dtb__467) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__470) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((v_litPatExpr dtb__470), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470))))))))))
  | Frontend_dAst.C_Pat_PCon (dtb__478, dtb__479, dtb__480) -> ((Base_dCheck.v_bind ((((((v_litAltExprGo table) dtb__467) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__470) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((v_litPatExpr dtb__470), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470))))))))))
  | Frontend_dAst.C_Pat_PInt (dtb__481, dtb__482) -> ((Base_dCheck.v_bind ((((((v_litAltExprGo table) dtb__467) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__470) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((v_litPatExpr dtb__470), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470))))))))))
  | Frontend_dAst.C_Pat_PStr (dtb__483, dtb__484) -> ((Base_dCheck.v_bind ((((((v_litAltExprGo table) dtb__467) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__470) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((v_litPatExpr dtb__470), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470))))))))))
  | Frontend_dAst.C_Pat_PRecord (dtb__485, dtb__486, dtb__487) -> ((Base_dCheck.v_bind ((((((v_litAltExprGo table) dtb__467) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__470) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))), (Core.C_List__x58__x58_ ((v_litPatExpr dtb__470), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__470))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dElab.v_tcErr0 fb) Base_dErrorCatalog_dElab.C_TcError_IntStringCaseNeedsFallback)
  | _ -> failwith "DT: impossible branch"
))))
# 268 "Vunac/Elab/Match.vuna"
and v_buildColumnExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses0 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (params : string Core.t_List) (fb : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_PatternFuel) [||]))) else (((((v_buildColumnExprPruned table) (v_pruneRows clauses0)) params) fb) fuel)))
# 275 "Vunac/Elab/Match.vuna"
and v_buildColumnExprPruned = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (params : string Core.t_List) (fb : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_PatternFuel) [||]))) else (if (v_allEmptyPats clauses) then (Base_dDiagnostic.C_Check_OkC ((v_bodyOfFirst clauses))) else (if (v_allWildPats (v_firstPats clauses)) then (Base_dDiagnostic.C_Check_OkC ((v_bodyOfFirst clauses))) else (match params with
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dElab.v_tcErr0 fb) Base_dErrorCatalog_dElab.C_TcError_ClauseTooManyPatterns)
  | Core.C_List__x58__x58_ (dtb__488, dtb__489) -> (if (v_hasAsHead clauses) then ((((((v_asColumn table) clauses) dtb__488) dtb__489) fb) fuel) else (if (v_allVarHeads clauses) then (((((v_buildColumnExpr table) ((v_prepVarColumn dtb__488) clauses)) dtb__489) fb) (fuel - 1)) else (if (v_allCtorHeads clauses) then ((((((v_ctorColumn table) clauses) dtb__488) dtb__489) fb) fuel) else (if (v_hasCtorHead clauses) then ((((((v_ctorColumn table) clauses) dtb__488) dtb__489) fb) fuel) else ((((((v_litAltExpr table) clauses) dtb__488) dtb__489) fb) (fuel - 1))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 301 "Vunac/Elab/Match.vuna"
and v_asColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (pos : string) (restParams : string Core.t_List) (fb : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_PatternFuel) [||]))) else ((Base_dCheck.v_bind (((((v_buildColumnExpr table) ((B_dData_dList.v_map (v_asInnerClause pos)) clauses)) (Core.C_List__x58__x58_ (pos, restParams))) fb) (fuel - 1))) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC (e))))))
# 334 "Vunac/Elab/Match.vuna"
and v_ctorColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (pos : string) (restParams : string Core.t_List) (fbSp : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else ((Base_dCheck.v_bind ((((((v_ctorAltList table) clauses) pos) restParams) fbSp) (fuel - 1))) (fun (alts : Frontend_dAst.t_Alt Core.t_List) -> (let caseSp = (v_firstPatSpan clauses) in (match ((v_familyCoverVerdict table) (v_matrixHeads clauses)) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), alts, (Frontend_dAst.v_detachedNodeRef caseSp)))))
  | _ -> ((Base_dCheck.v_bind ((((((v_fallbackAltList table) pos) clauses) restParams) fbSp) (fuel - 1))) (fun (fbAlts : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), ((B_dData_dList.v_append alts) fbAlts), (Frontend_dAst.v_detachedNodeRef caseSp)))))))
))))))
# 684 "Vunac/Elab/Match.vuna"
and v_ctorAltList = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (pos : string) (restParams : string Core.t_List) (fbSp : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else (((((((v_ctorAltListGo table) clauses) (v_matrixHeads clauses)) pos) restParams) fbSp) fuel)))
# 691 "Vunac/Elab/Match.vuna"
and v_ctorAltListGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string Core.t_List) (mc3 : string) (mc4 : string Core.t_List) (mc5 : Base_dLoc.t_Span) (mc6 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__490, dtb__491) -> (if (mc6 <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else (let subpatCount = ((v_ctorSubPatCount mc1) dtb__490) in (let freshSubs = ((v_subNamesFor mc3) subpatCount) in (let subParams = ((B_dData_dList.v_append freshSubs) mc4) in (let branchPats = ((B_dData_dList.v_map (fun (n : string) -> (Frontend_dAst.C_Pat_PVar (n, (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))))) freshSubs) in (let headSp = (((v_ctorHeadSpan mc1) dtb__490) mc5) in (let expanded = ((((v_clausesForCtor dtb__490) branchPats) mc3) mc1) in ((Base_dCheck.v_bind (((((v_buildColumnExpr mc0) expanded) subParams) mc5) (mc6 - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((((v_ctorAltListGo mc0) mc1) dtb__491) mc3) mc4) mc5) (mc6 - 1))) (fun (tail : Frontend_dAst.t_Alt Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__490, branchPats, (Frontend_dAst.v_detachedNodeRef headSp))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }) }, tail)))))))))))))))
  | Core.C_List_Nil -> (if (mc6 <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 828 "Vunac/Elab/Match.vuna"
and v_fallbackAltList = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (pos : string) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (restParams : string Core.t_List) (fbSp : Base_dLoc.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "pattern matrix") else (match ((v_prepFallbacks pos) (v_filterFallback clauses)) with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | dtb__492 -> ((Base_dCheck.v_bind (((((v_buildColumnExpr table) dtb__492) restParams) fbSp) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }) }, Core.C_List_Nil))))))
)))

# 99 "Vunac/Elab/Match.vuna"
let v_multiToExprWith = (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_FunctionNoClauses) [||])))
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> (if ((v_clauseArityTooMany dtb__493) clauses) then ((Base_dErrorCatalog_dElab.v_tcErr0 (v_firstPatSpan clauses)) Base_dErrorCatalog_dElab.C_TcError_ClauseTooManyPatterns) else ((Base_dCheck.v_bind (((v_checkReachableWith reach) table) clauses)) (fun (_u : bool) -> (let names = (v_paramNames dtb__493) in ((Base_dCheck.v_bind (((((v_buildColumnExpr table) clauses) names) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses)))) (fun (body : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC (((v_wrapLambdas names) body)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vunac/Elab/Match.vuna"
let v_multiToExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_multiToExprWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 147 "Vunac/Elab/Match.vuna"
let v_multiToCaseExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple3 Core.t_List) (clauses : (Frontend_dAst.t_Pat Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 (v_firstPatSpan clauses)) Base_dErrorCatalog_dElab.C_TcError_ClauseTooManyPatterns)
  | B_dData_dMaybe.C_Maybe_Just (dtb__494) -> (if ((v_clauseArityTooMany dtb__494) clauses) then ((Base_dErrorCatalog_dElab.v_tcErr0 (v_firstPatSpan clauses)) Base_dErrorCatalog_dElab.C_TcError_ClauseTooManyPatterns) else (((((v_buildColumnExpr table) clauses) (Core.C_List__x58__x58_ (name, Core.C_List_Nil))) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses))))
  | _ -> failwith "DT: impossible branch"
))
