open Vuna_runtime
# 30 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allVarPats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Frontend_dAst.C_Pat_PVar (dtb__2, dtb__3) -> (v_allVarPats dtb__1)
  | Frontend_dAst.C_Pat_PWild (dtb__4) -> (v_allVarPats dtb__1)
  | Frontend_dAst.C_Pat_PAs (dtb__5, dtb__6, dtb__7) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__8, dtb__9, dtb__10) -> false
  | Frontend_dAst.C_Pat_PInt (dtb__11, dtb__12) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__13, dtb__14) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__15, dtb__16, dtb__17) -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Elab/Match.vuna"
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

# 45 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allPIntFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__34 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__36; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__37 } -> (match dtb__36 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (if (v_isPIntPat dtb__38) then (v_allPIntFirstCol dtb__35) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Elab/Match.vuna"
let rec v_firstPIntHasZero = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> (match dtb__42 with
  | B_dData_dList.C_List_Nil -> (v_firstPIntHasZero dtb__41)
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (match dtb__44 with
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
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Match.vuna"
let rec v_clauseArityTooMany = (fun (mc0 : int) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__78 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__80; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__81 } -> (if ((B_dData_dList.v_length dtb__80) > mc0) then true else ((v_clauseArityTooMany mc0) dtb__79))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Match.vuna"
let v_clauseHeadSpan = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.v_exprSpan mc1)
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (Frontend_dAst.v_patSpan dtb__82)
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Elab/Match.vuna"
let rec v_stripAsPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__84, dtb__85, dtb__86) -> (v_stripAsPat dtb__85)
  | _ -> mc0
))

# 130 "Vuna/Compiler/Elab/Match.vuna"
let rec v_reachableGo = (fun (mc0 : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc1 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (let qs = ((B_dData_dList.v_map v_stripAsPat) dtb__89) in (match (((((Elab_dCoverage.v_clauseCoverWith mc0) mc1) mc2) mc3) qs) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> ((Base_dDiagnostics_dTc.v_tcErr0 ((v_clauseHeadSpan dtb__89) dtb__90)) Base_dDiagnostics_dTc.C_TcErr_ClauseUnreachable)
  | _ -> (((((v_reachableGo mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ (qs, mc3))) dtb__88)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (true))
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Elab/Match.vuna"
let v_matrixOf = (fun (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map (B_dData_dList.v_map v_stripAsPat)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) clauses)))

# 121 "Vuna/Compiler/Elab/Match.vuna"
let v_checkReachableWith = (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let rows = (v_matrixOf clauses) in (if (Elab_dCoverage.v_uniformArity rows) then (((((v_reachableGo reach) table) (bi_natFromInt (Elab_dCoverage.v_coverageFuelFor rows))) B_dData_dList.C_List_Nil) clauses) else (Base_dDiag.C_Check_OkC (true)))))

# 118 "Vuna/Compiler/Elab/Match.vuna"
let v_checkReachable = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_checkReachableWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 169 "Vuna/Compiler/Elab/Match.vuna"
let v_arityOf = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__93; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__94 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__93)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Elab/Match.vuna"
let rec v_paramNamesGo = (fun (remaining : int) (n : int) (acc : string B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_paramNamesGo (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ (("mc" ^ (string_of_int (n - remaining))), acc)))))

# 173 "Vuna/Compiler/Elab/Match.vuna"
let v_paramNames = (fun (n : int) -> (((v_paramNamesGo (n - 0)) n) B_dData_dList.C_List_Nil))

# 183 "Vuna/Compiler/Elab/Match.vuna"
let rec v_wrapLambdas = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__95; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), ((v_wrapLambdas dtb__96) mc1), (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Elab/Match.vuna"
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

# 261 "Vuna/Compiler/Elab/Match.vuna"
let v_litPatExpr = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__133, dtb__134) -> (Frontend_dAst.C_Expr_EStr (dtb__133, dtb__134))
  | Frontend_dAst.C_Pat_PInt (dtb__135, dtb__136) -> (Frontend_dAst.C_Expr_EInt (dtb__135, dtb__136))
  | _ -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))
))

# 293 "Vuna/Compiler/Elab/Match.vuna"
let rec v_hasAsHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (let nd_uscrut4 = dtb__137 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__139; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__140 } -> (match dtb__139 with
  | B_dData_dList.C_List__x58__x58_ (dtb__141, dtb__142) -> (match dtb__141 with
  | Frontend_dAst.C_Pat_PAs (dtb__143, dtb__144, dtb__145) -> true
  | _ -> (v_hasAsHead dtb__138)
)
  | _ -> (v_hasAsHead dtb__138)
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Compiler/Elab/Match.vuna"
let v_innerOfHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__146, dtb__147, dtb__148) -> dtb__147
  | _ -> mc0
))

# 324 "Vuna/Compiler/Elab/Match.vuna"
let v_firstPatSpan = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 } -> (match dtb__151 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (Frontend_dAst.v_patSpan dtb__153)
  | _ -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
))

# 348 "Vuna/Compiler/Elab/Match.vuna"
let rec v_familyOfCtor = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (match dtb__155 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__157; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__158; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__159 } -> (if ((B_dData_dList.v_memName mc1) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__159)) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 })) else ((v_familyOfCtor dtb__156) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Elab/Match.vuna"
let v_familyOfHead = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (h : string) -> (match ((v_familyOfCtor table) h) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__160) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__160)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = (Frontend_dReserved.v_classify h) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (match dtb__161 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((Elab_dCoverage.v_familyOfShortCtors table) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((Elab_dCoverage.v_familyOfShortCtors table) (B_dData_dList.C_List__x58__x58_ ("Nil", B_dData_dList.C_List_Nil)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Elab/Match.vuna"
let rec v_canonHeads = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (match ((Elab_dCoverage.v_sentinelCtorIn mc0) dtb__162) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (match ((v_canonHeads mc0) dtb__163) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Elab/Match.vuna"
let v_familyCoverVerdict = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match ((v_familyOfHead mc0) dtb__166) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (let names = ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__168) in (match ((v_canonHeads dtb__168) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> (if ((B_dData_dList.v_allMem names) dtb__169) then Elab_dCoverage.C_CoverVerdict_CoverProved else Elab_dCoverage.C_CoverVerdict_CoverMissing)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Compiler/Elab/Match.vuna"
let rec v_anyNeedsReachHead = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (if ((Elab_dCoverage.v_ctorNeedsReachOracle mc0) dtb__170) then true else ((v_anyNeedsReachHead mc0) dtb__171))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Elab/Match.vuna"
let rec v_isCatchAllHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__172, dtb__173, dtb__174) -> (v_isCatchAllHead dtb__173)
  | Frontend_dAst.C_Pat_PWild (dtb__175) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__176, dtb__177) -> true
  | _ -> false
))

# 412 "Vuna/Compiler/Elab/Match.vuna"
let rec v_anyCatchAllHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__178 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__180; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__181 } -> (match dtb__180 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (if (v_isCatchAllHead dtb__182) then true else (v_anyCatchAllHead dtb__179))
  | B_dData_dList.C_List_Nil -> (v_anyCatchAllHead dtb__179)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Elab/Match.vuna"
let rec v_hasCtorHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__184, dtb__185) -> (let nd_uscrut4 = dtb__184 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 } -> (match dtb__186 with
  | B_dData_dList.C_List_Nil -> (v_hasCtorHead dtb__185)
  | B_dData_dList.C_List__x58__x58_ (dtb__188, dtb__189) -> (match dtb__188 with
  | Frontend_dAst.C_Pat_PCon (dtb__190, dtb__191, dtb__192) -> true
  | _ -> (v_hasCtorHead dtb__185)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 438 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allCtorHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__193, dtb__194) -> (let nd_uscrut4 = dtb__193 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__195; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__196 } -> (match dtb__195 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (match dtb__197 with
  | Frontend_dAst.C_Pat_PCon (dtb__199, dtb__200, dtb__201) -> (v_allCtorHeads dtb__194)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 453 "Vuna/Compiler/Elab/Match.vuna"
let v_isWildPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PWild (dtb__202) -> true
  | _ -> false
))

# 449 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allWildPats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (if (v_isWildPat dtb__203) then (v_allWildPats dtb__204) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Elab/Match.vuna"
let v_firstPats = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (match dtb__205 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__207; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__208 } -> dtb__207
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 462 "Vuna/Compiler/Elab/Match.vuna"
let rec v_irrefutablePat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__209, dtb__210, dtb__211) -> (v_irrefutablePat dtb__210)
  | Frontend_dAst.C_Pat_PWild (dtb__212) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__213, dtb__214) -> true
  | _ -> false
))

# 468 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allIrrefutablePats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__215, dtb__216) -> (if (v_irrefutablePat dtb__215) then (v_allIrrefutablePats dtb__216) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 473 "Vuna/Compiler/Elab/Match.vuna"
let[@tail_mod_cons] rec v_pruneRows = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (if (v_allIrrefutablePats (B_dData_dTuple_dOps.v_firstOf dtb__217)) then (B_dData_dList.C_List__x58__x58_ (dtb__217, B_dData_dList.C_List_Nil)) else (B_dData_dList.C_List__x58__x58_ (dtb__217, (v_pruneRows dtb__218))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 477 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allEmptyPats = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> (let nd_uscrut4 = dtb__219 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__221; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__222 } -> (match dtb__221 with
  | B_dData_dList.C_List_Nil -> (v_allEmptyPats dtb__220)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 484 "Vuna/Compiler/Elab/Match.vuna"
let v_bodyOfFirst = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))
  | B_dData_dList.C_List__x58__x58_ (dtb__223, dtb__224) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__225; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__226 } -> dtb__226
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 488 "Vuna/Compiler/Elab/Match.vuna"
let v_isVarPatD = (fun (p : Frontend_dAst.t_Pat) -> (Elab_dCoverage.v_patIsBinder p))

# 491 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allVarHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__227, dtb__228) -> (let nd_uscrut4 = dtb__227 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__229; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__230 } -> (match dtb__229 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (if (v_isVarPatD dtb__231) then (v_allVarHeads dtb__228) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Elab/Match.vuna"
let rec v_stripFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> (let nd_uscrut4 = dtb__233 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__235; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__236 } -> (match dtb__235 with
  | B_dData_dList.C_List__x58__x58_ (dtb__237, dtb__238) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__238; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__236 }, (v_stripFirstCol dtb__234)))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__233, (v_stripFirstCol dtb__234)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Compiler/Elab/Match.vuna"
let rec v_patNamesOf = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__239, dtb__240, dtb__241) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2) -> (v_patNamesOf (B_dData_dTuple_dOps.v_secondOf (Obj.magic f))))) dtb__240)
  | Frontend_dAst.C_Pat_PStr (dtb__242, dtb__243) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__244, dtb__245) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__246, dtb__247, dtb__248) -> ((B_dData_dList.v_concatMap v_patNamesOf) dtb__247)
  | Frontend_dAst.C_Pat_PWild (dtb__249) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__250, dtb__251, dtb__252) -> (B_dData_dList.C_List__x58__x58_ (dtb__250, (v_patNamesOf dtb__251)))
  | Frontend_dAst.C_Pat_PVar (dtb__253, dtb__254) -> (B_dData_dList.C_List__x58__x58_ (dtb__253, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Elab/Match.vuna"
let rec v_bindNames = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__255, dtb__256) -> ((B_dData_dList.v_append (v_patNamesOf (dtb__255).Frontend_dAst.f_Binding_bindPat)) (v_bindNames dtb__256))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Compiler/Elab/Match.vuna"
let rec v_renameExprF = (fun (fuel : int) (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__257, dtb__258) -> (if (dtb__257 = oldName) then (Frontend_dAst.C_Expr_EVar (newName, dtb__258)) else e)
  | Frontend_dAst.C_Expr_EInt (dtb__259, dtb__260) -> (Frontend_dAst.C_Expr_EInt (dtb__259, dtb__260))
  | Frontend_dAst.C_Expr_EStr (dtb__261, dtb__262) -> (Frontend_dAst.C_Expr_EStr (dtb__261, dtb__262))
  | Frontend_dAst.C_Expr_EFloat (dtb__263, dtb__264) -> (Frontend_dAst.C_Expr_EFloat (dtb__263, dtb__264))
  | Frontend_dAst.C_Expr_ELam (dtb__265, dtb__266, dtb__267) -> (Frontend_dAst.C_Expr_ELam (dtb__265, (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__265)) dtb__266), dtb__267))
  | Frontend_dAst.C_Expr_EApp (dtb__268, dtb__269, dtb__270) -> (Frontend_dAst.C_Expr_EApp (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__268), ((B_dData_dList.v_map (((v_renameExprF (fuel - 1)) oldName) newName)) dtb__269), dtb__270))
  | Frontend_dAst.C_Expr_EPi (dtb__271, dtb__272, dtb__273, dtb__274, dtb__275, dtb__276) -> (Frontend_dAst.C_Expr_EPi (dtb__271, dtb__272, dtb__273, ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__274), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (B_dData_dList.C_List__x58__x58_ (dtb__271, B_dData_dList.C_List_Nil))) dtb__275), dtb__276))
  | Frontend_dAst.C_Expr_ELet (dtb__277, dtb__278, dtb__279, dtb__280) -> (Frontend_dAst.C_Expr_ELet (((B_dData_dList.v_map (((v_renameBindF (fuel - 1)) oldName) newName)) dtb__277), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_bindNames dtb__277)) dtb__278), dtb__279, dtb__280))
  | Frontend_dAst.C_Expr_ECase (dtb__281, dtb__282, dtb__283) -> (Frontend_dAst.C_Expr_ECase (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__281), ((B_dData_dList.v_map (((v_renameAltF (fuel - 1)) oldName) newName)) dtb__282), dtb__283))
  | Frontend_dAst.C_Expr_EIf (dtb__284, dtb__285, dtb__286, dtb__287) -> (Frontend_dAst.C_Expr_EIf (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__284), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__285), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__286), dtb__287))
  | Frontend_dAst.C_Expr_EField (dtb__288, dtb__289, dtb__290) -> (Frontend_dAst.C_Expr_EField (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__288), dtb__289, dtb__290))
  | Frontend_dAst.C_Expr_ERecord (dtb__291, dtb__292, dtb__293) -> (Frontend_dAst.C_Expr_ERecord (dtb__291, ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__292), dtb__293))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__294, dtb__295, dtb__296) -> (Frontend_dAst.C_Expr_ERecUpdate (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__294), ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__295), dtb__296))
  | Frontend_dAst.C_Expr_EDo (dtb__297, dtb__298) -> (Frontend_dAst.C_Expr_EDo (dtb__297, dtb__298))
  | Frontend_dAst.C_Expr_EInterp (dtb__299, dtb__300) -> (Frontend_dAst.C_Expr_EInterp (((((v_renameInterpPartsF (fuel - 1)) oldName) newName) dtb__299), dtb__300))
  | _ -> failwith "DT: impossible branch"
)))
# 557 "Vuna/Compiler/Elab/Match.vuna"
and v_renameInterpPartsF = (fun (mc0 : int) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__301 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__303) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__303)), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__302)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__304) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole (((((v_renameExprF (mc0 - 1)) mc1) mc2) dtb__304))), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__302)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 566 "Vuna/Compiler/Elab/Match.vuna"
and v_renameExprUnlessF = (fun (fuel : int) (oldName : string) (newName : string) (names : string B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if ((B_dData_dList.v_memName oldName) names) then body else ((((v_renameExprF (fuel - 1)) oldName) newName) body)))
# 570 "Vuna/Compiler/Elab/Match.vuna"
and v_renameBindF = (fun (fuel : int) (oldName : string) (newName : string) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__306) -> (Frontend_dAst.C_BindingValue_BVal (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__306)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__307) -> (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_map (((v_renameLocalClauseF (fuel - 1)) oldName) newName)) dtb__307)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__305) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__305 with Frontend_dAst.f_BindingSig_sigType = ((((v_renameExprF (fuel - 1)) oldName) newName) (dtb__305).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 583 "Vuna/Compiler/Elab/Match.vuna"
and v_renameFieldValueF = (fun (fuel : int) (oldName : string) (newName : string) (field : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf field); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_renameExprF (fuel - 1)) oldName) newName) (B_dData_dTuple_dOps.v_secondOf field)) })
# 587 "Vuna/Compiler/Elab/Match.vuna"
and v_renameLocalClauseF = (fun (fuel : int) (oldName : string) (newName : string) (clause : Frontend_dAst.t_LocalClause) -> { clause with Frontend_dAst.f_LocalClause_lcBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_concatMap v_patNamesOf) (clause).Frontend_dAst.f_LocalClause_lcPats)) (clause).Frontend_dAst.f_LocalClause_lcBody) })
# 612 "Vuna/Compiler/Elab/Match.vuna"
and v_renameAltF = (fun (fuel : int) (oldName : string) (newName : string) (alt : Frontend_dAst.t_Alt) -> { alt with Frontend_dAst.f_Alt_altBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_patNamesOf (alt).Frontend_dAst.f_Alt_altPat)) (alt).Frontend_dAst.f_Alt_altBody) })

# 532 "Vuna/Compiler/Elab/Match.vuna"
let v_renameExpr = (fun (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> ((((v_renameExprF ((Frontend_dAstQuery.v_exprBudget 32) e)) oldName) newName) e))

# 233 "Vuna/Compiler/Elab/Match.vuna"
let v_literalBranchBody = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__308, dtb__309) -> (((v_renameExpr dtb__308) mc0) mc2)
  | _ -> mc2
))

# 223 "Vuna/Compiler/Elab/Match.vuna"
let rec v_filterLitBranch = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (match dtb__310 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__312; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__313 } -> (match dtb__312 with
  | B_dData_dList.C_List_Nil -> ((((v_filterLitBranch mc0) mc1) dtb__311) mc3)
  | B_dData_dList.C_List__x58__x58_ (dtb__314, dtb__315) -> (if ((v_litPatMatches mc0) dtb__314) then ((((v_filterLitBranch mc0) mc1) dtb__311) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__315; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_literalBranchBody mc1) dtb__314) dtb__313) }, mc3))) else ((((v_filterLitBranch mc0) mc1) dtb__311) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc3)
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Elab/Match.vuna"
let v_litBranchClauses = (fun (lit : Frontend_dAst.t_Pat) (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((v_filterLitBranch lit) pos) clauses) B_dData_dList.C_List_Nil))

# 317 "Vuna/Compiler/Elab/Match.vuna"
let v_renameAsHead = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__316, dtb__317) -> (((v_renameExpr dtb__316) mc0) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__318, dtb__319, dtb__320) -> (((v_renameExpr dtb__318) mc0) mc2)
  | _ -> mc2
))

# 309 "Vuna/Compiler/Elab/Match.vuna"
let v_asInnerClause = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__321; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__322 } -> (match dtb__321 with
  | B_dData_dList.C_List_Nil -> mc1
  | B_dData_dList.C_List__x58__x58_ (dtb__323, dtb__324) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ((v_innerOfHead dtb__323), B_dData_dList.C_List_Nil))) dtb__324); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_renameAsHead mc0) dtb__323) dtb__322) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Compiler/Elab/Match.vuna"
let rec v_prepColumn = (fun (mc0 : bool) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__325, dtb__326) -> (let nd_uscrut6 = dtb__325 in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__327; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } -> (match dtb__327 with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__325, (((v_prepColumn mc0) mc1) dtb__326)))
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (match dtb__329 with
  | Frontend_dAst.C_Pat_PVar (dtb__331, dtb__332) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_renameExpr dtb__331) mc1) dtb__328) }, (((v_prepColumn mc0) mc1) dtb__326)))
  | Frontend_dAst.C_Pat_PWild (dtb__333) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 }, (((v_prepColumn mc0) mc1) dtb__326)))
  | Frontend_dAst.C_Pat_PAs (dtb__334, dtb__335, dtb__336) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } else dtb__325), (((v_prepColumn mc0) mc1) dtb__326)))
  | Frontend_dAst.C_Pat_PCon (dtb__337, dtb__338, dtb__339) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } else dtb__325), (((v_prepColumn mc0) mc1) dtb__326)))
  | Frontend_dAst.C_Pat_PInt (dtb__340, dtb__341) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } else dtb__325), (((v_prepColumn mc0) mc1) dtb__326)))
  | Frontend_dAst.C_Pat_PStr (dtb__342, dtb__343) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } else dtb__325), (((v_prepColumn mc0) mc1) dtb__326)))
  | Frontend_dAst.C_Pat_PRecord (dtb__344, dtb__345, dtb__346) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__330; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } else dtb__325), (((v_prepColumn mc0) mc1) dtb__326)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vuna/Compiler/Elab/Match.vuna"
let v_prepVarColumn = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_prepColumn true) pos) clauses))

# 626 "Vuna/Compiler/Elab/Match.vuna"
let rec v_natPatHeadName = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__347, dtb__348, dtb__349) -> (v_natPatHeadName dtb__348)
  | Frontend_dAst.C_Pat_PInt (dtb__350, dtb__351) -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__350 = 0) then Base_dIntrinsics.v_natZeroCtor else Base_dIntrinsics.v_natSuccCtor)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 673 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorHeadSpan = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__352, dtb__353) -> (let nd_uscrut6 = dtb__352 in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__354; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 } -> (match dtb__354 with
  | B_dData_dList.C_List_Nil -> (((v_ctorHeadSpan dtb__353) mc1) mc2)
  | B_dData_dList.C_List__x58__x58_ (dtb__356, dtb__357) -> (match dtb__356 with
  | Frontend_dAst.C_Pat_PCon (dtb__358, dtb__359, dtb__360) -> (if (dtb__358 = mc1) then (Frontend_dAst.v_nodeRefSpan dtb__360) else (((v_ctorHeadSpan dtb__353) mc1) mc2))
  | Frontend_dAst.C_Pat_PInt (dtb__361, dtb__362) -> (if (if (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (dtb__361 = 0) else false) then true else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (dtb__361 > 0) else false)) then (Frontend_dAst.v_nodeRefSpan dtb__362) else (((v_ctorHeadSpan dtb__353) mc1) mc2))
  | Frontend_dAst.C_Pat_PVar (dtb__363, dtb__364) -> (((v_ctorHeadSpan dtb__353) mc1) mc2)
  | Frontend_dAst.C_Pat_PWild (dtb__365) -> (((v_ctorHeadSpan dtb__353) mc1) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__366, dtb__367, dtb__368) -> (((v_ctorHeadSpan dtb__353) mc1) mc2)
  | Frontend_dAst.C_Pat_PStr (dtb__369, dtb__370) -> (((v_ctorHeadSpan dtb__353) mc1) mc2)
  | Frontend_dAst.C_Pat_PRecord (dtb__371, dtb__372, dtb__373) -> (((v_ctorHeadSpan dtb__353) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 693 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorSubPatCount = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (let nd_uscrut5 = dtb__374 in (match nd_uscrut5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__376; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__377 } -> (match dtb__376 with
  | B_dData_dList.C_List_Nil -> ((v_ctorSubPatCount dtb__375) mc1)
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> (match dtb__378 with
  | Frontend_dAst.C_Pat_PCon (dtb__380, dtb__381, dtb__382) -> (if (dtb__380 = mc1) then (B_dData_dList.v_length dtb__381) else ((v_ctorSubPatCount dtb__375) mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__383, dtb__384) -> (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__383 = 0) then 0 else ((v_ctorSubPatCount dtb__375) mc1)) else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__383 > 0) then 1 else ((v_ctorSubPatCount dtb__375) mc1)) else ((v_ctorSubPatCount dtb__375) mc1)))
  | Frontend_dAst.C_Pat_PVar (dtb__385, dtb__386) -> ((v_ctorSubPatCount dtb__375) mc1)
  | Frontend_dAst.C_Pat_PWild (dtb__387) -> ((v_ctorSubPatCount dtb__375) mc1)
  | Frontend_dAst.C_Pat_PAs (dtb__388, dtb__389, dtb__390) -> ((v_ctorSubPatCount dtb__375) mc1)
  | Frontend_dAst.C_Pat_PStr (dtb__391, dtb__392) -> ((v_ctorSubPatCount dtb__375) mc1)
  | Frontend_dAst.C_Pat_PRecord (dtb__393, dtb__394, dtb__395) -> ((v_ctorSubPatCount dtb__375) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vuna/Compiler/Elab/Match.vuna"
let rec v_subNamesForGoGo = (fun (pos : string) (remaining : int) (n : int) (acc : string B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else ((((v_subNamesForGoGo pos) (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["_sc_"; pos; "_"; (string_of_int (n - remaining))]), acc)))))

# 720 "Vuna/Compiler/Elab/Match.vuna"
let v_subNamesForGo = (fun (pos : string) (i : int) (n : int) (acc : string B_dData_dList.t_List) -> ((((v_subNamesForGoGo pos) (n - i)) n) acc))

# 717 "Vuna/Compiler/Elab/Match.vuna"
let v_subNamesFor = (fun (pos : string) (n : int) -> ((((v_subNamesForGo pos) 0) n) B_dData_dList.C_List_Nil))

# 740 "Vuna/Compiler/Elab/Match.vuna"
let[@tail_mod_cons] rec v_addNameDistinct = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> (if (dtb__396 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397)) else (B_dData_dList.C_List__x58__x58_ (dtb__396, ((v_addNameDistinct mc0) dtb__397))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Compiler/Elab/Match.vuna"
let rec v_column0Heads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (match dtb__398 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__400; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 } -> (match dtb__400 with
  | B_dData_dList.C_List__x58__x58_ (dtb__402, dtb__403) -> (match (v_stripAsPat dtb__402) with
  | Frontend_dAst.C_Pat_PCon (dtb__404, dtb__405, dtb__406) -> ((v_addNameDistinct dtb__404) (v_column0Heads dtb__399))
  | _ -> (v_column0Heads dtb__399)
)
  | B_dData_dList.C_List_Nil -> (v_column0Heads dtb__399)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Elab/Match.vuna"
let v_needsReachOracle = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if ((v_anyNeedsReachHead table) (v_column0Heads clauses)) then (v_anyCatchAllHead clauses) else false))

# 631 "Vuna/Compiler/Elab/Match.vuna"
let rec v_natPatHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (match dtb__407 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__409; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__410 } -> (match dtb__409 with
  | B_dData_dList.C_List_Nil -> (v_natPatHeads dtb__408)
  | B_dData_dList.C_List__x58__x58_ (dtb__411, dtb__412) -> (match (v_natPatHeadName dtb__411) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> ((v_addNameDistinct dtb__413) (v_natPatHeads dtb__408))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_natPatHeads dtb__408)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (let nd_uscrut4 = dtb__414 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__417 } -> (match dtb__416 with
  | B_dData_dList.C_List_Nil -> (v_ctorHeads dtb__415)
  | B_dData_dList.C_List__x58__x58_ (dtb__418, dtb__419) -> (match dtb__418 with
  | Frontend_dAst.C_Pat_PCon (dtb__420, dtb__421, dtb__422) -> ((v_addNameDistinct dtb__420) (v_ctorHeads dtb__415))
  | _ -> (v_ctorHeads dtb__415)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Elab/Match.vuna"
let v_matrixHeads = (fun (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let heads = (v_ctorHeads clauses) in (if (if ((B_dData_dList.v_memName Base_dIntrinsics.v_natZeroCtor) heads) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_natSuccCtor) heads)) then (B_dData_dList.v_nubNames ((B_dData_dList.v_append heads) (v_natPatHeads clauses))) else heads)))

# 748 "Vuna/Compiler/Elab/Match.vuna"
let rec v_clausesForCtor = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc2 : string) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (let nd_uscrut7 = dtb__423 in (match nd_uscrut7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__425; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 } -> (match dtb__425 with
  | B_dData_dList.C_List_Nil -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)
  | B_dData_dList.C_List__x58__x58_ (dtb__427, dtb__428) -> (match dtb__427 with
  | Frontend_dAst.C_Pat_PCon (dtb__429, dtb__430, dtb__431) -> (if (dtb__429 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__430) dtb__428); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__424))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__424))
  | Frontend_dAst.C_Pat_PVar (dtb__432, dtb__433) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) dtb__428); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_renameExpr dtb__432) mc2) dtb__426) }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)))
  | Frontend_dAst.C_Pat_PWild (dtb__434) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append mc1) dtb__428); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)))
  | Frontend_dAst.C_Pat_PInt (dtb__435, dtb__436) -> (if (mc0 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__435 = 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__424))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)) else (if (mc0 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__435 > 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__435 - 1), dtb__436)), dtb__428)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__424))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)))
  | Frontend_dAst.C_Pat_PStr (dtb__437, dtb__438) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)
  | Frontend_dAst.C_Pat_PRecord (dtb__439, dtb__440, dtb__441) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)
  | Frontend_dAst.C_Pat_PAs (dtb__442, dtb__443, dtb__444) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__424)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vuna/Compiler/Elab/Match.vuna"
let rec v_filterFallback = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__445, dtb__446) -> (let nd_uscrut4 = dtb__445 in (match nd_uscrut4 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__447; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__448 } -> (match dtb__447 with
  | B_dData_dList.C_List_Nil -> (v_filterFallback dtb__446)
  | B_dData_dList.C_List__x58__x58_ (dtb__449, dtb__450) -> (if (v_isVarPatD dtb__449) then (B_dData_dList.C_List__x58__x58_ (dtb__445, (v_filterFallback dtb__446))) else (v_filterFallback dtb__446))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 801 "Vuna/Compiler/Elab/Match.vuna"
let v_prepFallbacks = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_prepColumn false) pos) clauses))

# 191 "Vuna/Compiler/Elab/Match.vuna"
let rec v_litAltExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else ((((((v_litAltExprGo table) clauses) pos) restParams) fb) fuel)))
# 195 "Vuna/Compiler/Elab/Match.vuna"
and v_litAltExprGo = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (let nd_uscrut6 = clauses in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__451, dtb__452) -> (match dtb__451 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__453; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__454 } -> (match dtb__453 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dList.C_List__x58__x58_ (dtb__455, dtb__456) -> (match dtb__455 with
  | Frontend_dAst.C_Pat_PVar (dtb__457, dtb__458) -> (((((v_buildColumnExpr table) ((v_prepVarColumn pos) clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PWild (dtb__459) -> (((((v_buildColumnExpr table) (v_stripFirstCol clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PAs (dtb__460, dtb__461, dtb__462) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__452) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__455) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__455), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455))))))))))
  | Frontend_dAst.C_Pat_PCon (dtb__463, dtb__464, dtb__465) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__452) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__455) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__455), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455))))))))))
  | Frontend_dAst.C_Pat_PInt (dtb__466, dtb__467) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__452) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__455) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__455), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455))))))))))
  | Frontend_dAst.C_Pat_PStr (dtb__468, dtb__469) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__452) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__455) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__455), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455))))))))))
  | Frontend_dAst.C_Pat_PRecord (dtb__470, dtb__471, dtb__472) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__452) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__455) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__455), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__455))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback)
  | _ -> failwith "DT: impossible branch"
))))
# 267 "Vuna/Compiler/Elab/Match.vuna"
and v_buildColumnExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (params : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else (((((v_buildColumnExprPruned table) (v_pruneRows clauses0)) params) fb) fuel)))
# 274 "Vuna/Compiler/Elab/Match.vuna"
and v_buildColumnExprPruned = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (params : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else (if (v_allEmptyPats clauses) then (Base_dDiag.C_Check_OkC ((v_bodyOfFirst clauses))) else (if (v_allWildPats (v_firstPats clauses)) then (Base_dDiag.C_Check_OkC ((v_bodyOfFirst clauses))) else (match params with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dList.C_List__x58__x58_ (dtb__473, dtb__474) -> (if (v_hasAsHead clauses) then ((((((v_asColumn table) clauses) dtb__473) dtb__474) fb) fuel) else (if (v_allVarHeads clauses) then (((((v_buildColumnExpr table) ((v_prepVarColumn dtb__473) clauses)) dtb__474) fb) (fuel - 1)) else (if (v_allCtorHeads clauses) then ((((((v_ctorColumn table) clauses) dtb__473) dtb__474) fb) fuel) else (if (v_hasCtorHead clauses) then ((((((v_ctorColumn table) clauses) dtb__473) dtb__474) fb) fuel) else ((((((v_litAltExpr table) clauses) dtb__473) dtb__474) fb) (fuel - 1))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 300 "Vuna/Compiler/Elab/Match.vuna"
and v_asColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else ((Base_dCommon.v_bind (((((v_buildColumnExpr table) ((B_dData_dList.v_map (v_asInnerClause pos)) clauses)) (B_dData_dList.C_List__x58__x58_ (pos, restParams))) fb) (fuel - 1))) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC (e))))))
# 333 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorColumn = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else ((Base_dCommon.v_bind ((((((v_ctorAltList table) clauses) pos) restParams) fbSp) (fuel - 1))) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (let caseSp = (v_firstPatSpan clauses) in (match ((v_familyCoverVerdict table) (v_matrixHeads clauses)) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), alts, (Frontend_dAst.v_detachedNodeRef caseSp)))))
  | _ -> ((Base_dCommon.v_bind ((((((v_fallbackAltList table) pos) clauses) restParams) fbSp) (fuel - 1))) (fun (fbAlts : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), ((B_dData_dList.v_append alts) fbAlts), (Frontend_dAst.v_detachedNodeRef caseSp)))))))
))))))
# 648 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorAltList = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (((((((v_ctorAltListGo table) clauses) (v_matrixHeads clauses)) pos) restParams) fbSp) fuel)))
# 655 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorAltListGo = (fun (mc0 : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string) (mc4 : string B_dData_dList.t_List) (mc5 : Base_dSource.t_Span) (mc6 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__475, dtb__476) -> (if (mc6 <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (let subpatCount = ((v_ctorSubPatCount mc1) dtb__475) in (let freshSubs = ((v_subNamesFor mc3) subpatCount) in (let subParams = ((B_dData_dList.v_append freshSubs) mc4) in (let branchPats = ((B_dData_dList.v_map (fun (n : string) -> (Frontend_dAst.C_Pat_PVar (n, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))))) freshSubs) in (let headSp = (((v_ctorHeadSpan mc1) dtb__475) mc5) in (let expanded = ((((v_clausesForCtor dtb__475) branchPats) mc3) mc1) in ((Base_dCommon.v_bind (((((v_buildColumnExpr mc0) expanded) subParams) mc5) (mc6 - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((((v_ctorAltListGo mc0) mc1) dtb__476) mc3) mc4) mc5) (mc6 - 1))) (fun (tail : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__475, branchPats, (Frontend_dAst.v_detachedNodeRef headSp))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) }, tail)))))))))))))))
  | B_dData_dList.C_List_Nil -> (if (mc6 <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 792 "Vuna/Compiler/Elab/Match.vuna"
and v_fallbackAltList = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (match ((v_prepFallbacks pos) (v_filterFallback clauses)) with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | dtb__477 -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) dtb__477) restParams) fbSp) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) }, B_dData_dList.C_List_Nil))))))
)))

# 98 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToExprWith = (fun (reach : ((string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_FunctionNoClauses) B_dData_dVec.C_Vec_Nil)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (if ((v_clauseArityTooMany dtb__478) clauses) then ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns) else ((Base_dCommon.v_bind (((v_checkReachableWith reach) table) clauses)) (fun (_u : bool) -> (let names = (v_paramNames dtb__478) in ((Base_dCommon.v_bind (((((v_buildColumnExpr table) clauses) names) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses)))) (fun (body : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC (((v_wrapLambdas names) body)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_multiToExprWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 146 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToCaseExpr = (fun (table : (string, bool, (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (if ((v_clauseArityTooMany dtb__479) clauses) then ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns) else (((((v_buildColumnExpr table) clauses) (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses))))
  | _ -> failwith "DT: impossible branch"
))
