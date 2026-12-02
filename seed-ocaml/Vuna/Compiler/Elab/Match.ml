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
let rec v_allPIntFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__34 with
  | { B_dData_dPair.f_Pair_first = dtb__36; B_dData_dPair.f_Pair_second = dtb__37 } -> (match dtb__36 with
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
let rec v_firstPIntHasZero = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dPair.f_Pair_first = dtb__42; B_dData_dPair.f_Pair_second = dtb__43 } -> (match dtb__42 with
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
let rec v_clauseArityTooMany = (fun (mc0 : int) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__78 with
  | { B_dData_dPair.f_Pair_first = dtb__80; B_dData_dPair.f_Pair_second = dtb__81 } -> (if ((B_dData_dList.v_length dtb__80) > mc0) then true else ((v_clauseArityTooMany mc0) dtb__79))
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
let rec v_reachableGo = (fun (mc0 : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (mc1 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__87 with
  | { B_dData_dPair.f_Pair_first = dtb__89; B_dData_dPair.f_Pair_second = dtb__90 } -> (let qs = ((B_dData_dList.v_map v_stripAsPat) dtb__89) in (match (((((Elab_dCoverage.v_clauseCoverWith mc0) mc1) mc2) mc3) qs) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> ((Base_dDiagnostics_dTc.v_tcErr0 ((v_clauseHeadSpan dtb__89) dtb__90)) Base_dDiagnostics_dTc.C_TcErr_ClauseUnreachable)
  | _ -> (((((v_reachableGo mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ (qs, mc3))) dtb__88)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (true))
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Elab/Match.vuna"
let v_matrixOf = (fun (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map (B_dData_dList.v_map v_stripAsPat)) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) clauses)))

# 121 "Vuna/Compiler/Elab/Match.vuna"
let v_checkReachableWith = (fun (reach : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let rows = (v_matrixOf clauses) in (if (Elab_dCoverage.v_uniformArity rows) then (((((v_reachableGo reach) table) (bi_natFromInt (Elab_dCoverage.v_coverageFuelFor rows))) B_dData_dList.C_List_Nil) clauses) else (Base_dDiag.C_Check_OkC (true)))))

# 118 "Vuna/Compiler/Elab/Match.vuna"
let v_checkReachable = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_checkReachableWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 169 "Vuna/Compiler/Elab/Match.vuna"
let v_arityOf = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match dtb__91 with
  | { B_dData_dPair.f_Pair_first = dtb__93; B_dData_dPair.f_Pair_second = dtb__94 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__93)))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__95; B_dData_dPair.f_Pair_second = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), ((v_wrapLambdas dtb__96) mc1), (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty)))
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
let rec v_hasAsHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (let nd_uscrut4 = dtb__137 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__139; B_dData_dPair.f_Pair_second = dtb__140 } -> (match dtb__139 with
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
let v_firstPatSpan = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (match dtb__149 with
  | { B_dData_dPair.f_Pair_first = dtb__151; B_dData_dPair.f_Pair_second = dtb__152 } -> (match dtb__151 with
  | B_dData_dList.C_List__x58__x58_ (dtb__153, dtb__154) -> (Frontend_dAst.v_patSpan dtb__153)
  | _ -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
))

# 348 "Vuna/Compiler/Elab/Match.vuna"
let rec v_familyOfCtor = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__155, dtb__156) -> (if ((B_dData_dList.v_memName mc1) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__155)))) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__155))) else ((v_familyOfCtor dtb__156) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Elab/Match.vuna"
let v_familyOfHead = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (h : string) -> (match ((v_familyOfCtor table) h) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__157) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__157)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = (Frontend_dReserved.v_classify h) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__158) -> (match dtb__158 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((Elab_dCoverage.v_familyOfShortCtors table) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((Elab_dCoverage.v_familyOfShortCtors table) (B_dData_dList.C_List__x58__x58_ ("Nil", B_dData_dList.C_List_Nil)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Elab/Match.vuna"
let rec v_canonHeads = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (match ((Elab_dCoverage.v_sentinelCtorIn mc0) dtb__159) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (match ((v_canonHeads mc0) dtb__160) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__162) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Compiler/Elab/Match.vuna"
let v_familyCoverVerdict = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (match ((v_familyOfHead mc0) dtb__163) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__165) -> (let names = ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__165) in (match ((v_canonHeads dtb__165) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (if ((B_dData_dList.v_allMem names) dtb__166) then Elab_dCoverage.C_CoverVerdict_CoverProved else Elab_dCoverage.C_CoverVerdict_CoverMissing)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Elab/Match.vuna"
let rec v_anyNeedsReachHead = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if ((Elab_dCoverage.v_ctorNeedsReachOracle mc0) dtb__167) then true else ((v_anyNeedsReachHead mc0) dtb__168))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vuna/Compiler/Elab/Match.vuna"
let rec v_isCatchAllHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__169, dtb__170, dtb__171) -> (v_isCatchAllHead dtb__170)
  | Frontend_dAst.C_Pat_PWild (dtb__172) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__173, dtb__174) -> true
  | _ -> false
))

# 415 "Vuna/Compiler/Elab/Match.vuna"
let rec v_anyCatchAllHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (match dtb__175 with
  | { B_dData_dPair.f_Pair_first = dtb__177; B_dData_dPair.f_Pair_second = dtb__178 } -> (match dtb__177 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (v_isCatchAllHead dtb__179) then true else (v_anyCatchAllHead dtb__176))
  | B_dData_dList.C_List_Nil -> (v_anyCatchAllHead dtb__176)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vuna/Compiler/Elab/Match.vuna"
let rec v_hasCtorHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (let nd_uscrut4 = dtb__181 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__183; B_dData_dPair.f_Pair_second = dtb__184 } -> (match dtb__183 with
  | B_dData_dList.C_List_Nil -> (v_hasCtorHead dtb__182)
  | B_dData_dList.C_List__x58__x58_ (dtb__185, dtb__186) -> (match dtb__185 with
  | Frontend_dAst.C_Pat_PCon (dtb__187, dtb__188, dtb__189) -> true
  | _ -> (v_hasCtorHead dtb__182)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allCtorHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (let nd_uscrut4 = dtb__190 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__192; B_dData_dPair.f_Pair_second = dtb__193 } -> (match dtb__192 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__194 with
  | Frontend_dAst.C_Pat_PCon (dtb__196, dtb__197, dtb__198) -> (v_allCtorHeads dtb__191)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Compiler/Elab/Match.vuna"
let v_isWildPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PWild (dtb__199) -> true
  | _ -> false
))

# 452 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allWildPats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__200, dtb__201) -> (if (v_isWildPat dtb__200) then (v_allWildPats dtb__201) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Compiler/Elab/Match.vuna"
let v_firstPats = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (match dtb__202 with
  | { B_dData_dPair.f_Pair_first = dtb__204; B_dData_dPair.f_Pair_second = dtb__205 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 465 "Vuna/Compiler/Elab/Match.vuna"
let rec v_irrefutablePat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__206, dtb__207, dtb__208) -> (v_irrefutablePat dtb__207)
  | Frontend_dAst.C_Pat_PWild (dtb__209) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__210, dtb__211) -> true
  | _ -> false
))

# 471 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allIrrefutablePats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__212, dtb__213) -> (if (v_irrefutablePat dtb__212) then (v_allIrrefutablePats dtb__213) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 476 "Vuna/Compiler/Elab/Match.vuna"
let[@tail_mod_cons] rec v_pruneRows = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (if (v_allIrrefutablePats (B_dData_dPair.v_firstOf dtb__214)) then (B_dData_dList.C_List__x58__x58_ (dtb__214, B_dData_dList.C_List_Nil)) else (B_dData_dList.C_List__x58__x58_ (dtb__214, (v_pruneRows dtb__215))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allEmptyPats = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (let nd_uscrut4 = dtb__216 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__218; B_dData_dPair.f_Pair_second = dtb__219 } -> (match dtb__218 with
  | B_dData_dList.C_List_Nil -> (v_allEmptyPats dtb__217)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 487 "Vuna/Compiler/Elab/Match.vuna"
let v_bodyOfFirst = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | { B_dData_dPair.f_Pair_first = dtb__222; B_dData_dPair.f_Pair_second = dtb__223 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Elab/Match.vuna"
let v_isVarPatD = (fun (p : Frontend_dAst.t_Pat) -> (Elab_dCoverage.v_patIsBinder p))

# 494 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allVarHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (let nd_uscrut4 = dtb__224 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__226; B_dData_dPair.f_Pair_second = dtb__227 } -> (match dtb__226 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> (if (v_isVarPatD dtb__228) then (v_allVarHeads dtb__225) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vuna/Compiler/Elab/Match.vuna"
let rec v_stripFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__230, dtb__231) -> (let nd_uscrut4 = dtb__230 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__232; B_dData_dPair.f_Pair_second = dtb__233 } -> (match dtb__232 with
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__235; B_dData_dPair.f_Pair_second = dtb__233 }, (v_stripFirstCol dtb__231)))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__230, (v_stripFirstCol dtb__231)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Elab/Match.vuna"
let rec v_patNamesOf = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__236, dtb__237, dtb__238) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair) -> (v_patNamesOf (B_dData_dPair.v_secondOf (Obj.magic f))))) dtb__237)
  | Frontend_dAst.C_Pat_PStr (dtb__239, dtb__240) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__241, dtb__242) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__243, dtb__244, dtb__245) -> ((B_dData_dList.v_concatMap v_patNamesOf) dtb__244)
  | Frontend_dAst.C_Pat_PWild (dtb__246) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__247, dtb__248, dtb__249) -> (B_dData_dList.C_List__x58__x58_ (dtb__247, (v_patNamesOf dtb__248)))
  | Frontend_dAst.C_Pat_PVar (dtb__250, dtb__251) -> (B_dData_dList.C_List__x58__x58_ (dtb__250, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 602 "Vuna/Compiler/Elab/Match.vuna"
let rec v_bindNames = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__252, dtb__253) -> ((B_dData_dList.v_append (v_patNamesOf (dtb__252).Frontend_dAst.f_Binding_bindPat)) (v_bindNames dtb__253))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Compiler/Elab/Match.vuna"
let rec v_renameExprF = (fun (fuel : int) (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__254, dtb__255) -> (if (dtb__254 = oldName) then (Frontend_dAst.C_Expr_EVar (newName, dtb__255)) else e)
  | Frontend_dAst.C_Expr_EInt (dtb__256, dtb__257) -> (Frontend_dAst.C_Expr_EInt (dtb__256, dtb__257))
  | Frontend_dAst.C_Expr_EStr (dtb__258, dtb__259) -> (Frontend_dAst.C_Expr_EStr (dtb__258, dtb__259))
  | Frontend_dAst.C_Expr_EFloat (dtb__260, dtb__261) -> (Frontend_dAst.C_Expr_EFloat (dtb__260, dtb__261))
  | Frontend_dAst.C_Expr_ELam (dtb__262, dtb__263, dtb__264) -> (Frontend_dAst.C_Expr_ELam (dtb__262, (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__262)) dtb__263), dtb__264))
  | Frontend_dAst.C_Expr_EApp (dtb__265, dtb__266, dtb__267) -> (Frontend_dAst.C_Expr_EApp (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__265), ((B_dData_dList.v_map (((v_renameExprF (fuel - 1)) oldName) newName)) dtb__266), dtb__267))
  | Frontend_dAst.C_Expr_EPi (dtb__268, dtb__269, dtb__270, dtb__271, dtb__272, dtb__273) -> (Frontend_dAst.C_Expr_EPi (dtb__268, dtb__269, dtb__270, ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__271), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (B_dData_dList.C_List__x58__x58_ (dtb__268, B_dData_dList.C_List_Nil))) dtb__272), dtb__273))
  | Frontend_dAst.C_Expr_ELet (dtb__274, dtb__275, dtb__276, dtb__277) -> (Frontend_dAst.C_Expr_ELet (((B_dData_dList.v_map (((v_renameBindF (fuel - 1)) oldName) newName)) dtb__274), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_bindNames dtb__274)) dtb__275), dtb__276, dtb__277))
  | Frontend_dAst.C_Expr_ECase (dtb__278, dtb__279, dtb__280) -> (Frontend_dAst.C_Expr_ECase (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__278), ((B_dData_dList.v_map (((v_renameAltF (fuel - 1)) oldName) newName)) dtb__279), dtb__280))
  | Frontend_dAst.C_Expr_EIf (dtb__281, dtb__282, dtb__283, dtb__284) -> (Frontend_dAst.C_Expr_EIf (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__281), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__282), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__283), dtb__284))
  | Frontend_dAst.C_Expr_EField (dtb__285, dtb__286, dtb__287) -> (Frontend_dAst.C_Expr_EField (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__285), dtb__286, dtb__287))
  | Frontend_dAst.C_Expr_ERecord (dtb__288, dtb__289, dtb__290) -> (Frontend_dAst.C_Expr_ERecord (dtb__288, ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__289), dtb__290))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__291, dtb__292, dtb__293) -> (Frontend_dAst.C_Expr_ERecUpdate (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__291), ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__292), dtb__293))
  | Frontend_dAst.C_Expr_EDo (dtb__294, dtb__295) -> (Frontend_dAst.C_Expr_EDo (dtb__294, dtb__295))
  | Frontend_dAst.C_Expr_EInterp (dtb__296, dtb__297) -> (Frontend_dAst.C_Expr_EInterp (((((v_renameInterpPartsF (fuel - 1)) oldName) newName) dtb__296), dtb__297))
  | _ -> failwith "DT: impossible branch"
)))
# 560 "Vuna/Compiler/Elab/Match.vuna"
and v_renameInterpPartsF = (fun (mc0 : int) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__298, dtb__299) -> (match dtb__298 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__300) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__300)), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__299)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__301) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole (((((v_renameExprF (mc0 - 1)) mc1) mc2) dtb__301))), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__299)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 569 "Vuna/Compiler/Elab/Match.vuna"
and v_renameExprUnlessF = (fun (fuel : int) (oldName : string) (newName : string) (names : string B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if ((B_dData_dList.v_memName oldName) names) then body else ((((v_renameExprF (fuel - 1)) oldName) newName) body)))
# 573 "Vuna/Compiler/Elab/Match.vuna"
and v_renameBindF = (fun (fuel : int) (oldName : string) (newName : string) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__303) -> (Frontend_dAst.C_BindingValue_BVal (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__303)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__304) -> (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_map (((v_renameLocalClauseF (fuel - 1)) oldName) newName)) dtb__304)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__302) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__302 with Frontend_dAst.f_BindingSig_sigType = ((((v_renameExprF (fuel - 1)) oldName) newName) (dtb__302).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 586 "Vuna/Compiler/Elab/Match.vuna"
and v_renameFieldValueF = (fun (fuel : int) (oldName : string) (newName : string) (field : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf field); B_dData_dPair.f_Pair_second = ((((v_renameExprF (fuel - 1)) oldName) newName) (B_dData_dPair.v_secondOf field)) })
# 590 "Vuna/Compiler/Elab/Match.vuna"
and v_renameLocalClauseF = (fun (fuel : int) (oldName : string) (newName : string) (clause : Frontend_dAst.t_LocalClause) -> { clause with Frontend_dAst.f_LocalClause_lcBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_concatMap v_patNamesOf) (clause).Frontend_dAst.f_LocalClause_lcPats)) (clause).Frontend_dAst.f_LocalClause_lcBody) })
# 615 "Vuna/Compiler/Elab/Match.vuna"
and v_renameAltF = (fun (fuel : int) (oldName : string) (newName : string) (alt : Frontend_dAst.t_Alt) -> { alt with Frontend_dAst.f_Alt_altBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_patNamesOf (alt).Frontend_dAst.f_Alt_altPat)) (alt).Frontend_dAst.f_Alt_altBody) })

# 535 "Vuna/Compiler/Elab/Match.vuna"
let v_renameExpr = (fun (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> ((((v_renameExprF ((Frontend_dAstQuery.v_exprBudget 32) e)) oldName) newName) e))

# 233 "Vuna/Compiler/Elab/Match.vuna"
let v_literalBranchBody = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__305, dtb__306) -> (((v_renameExpr dtb__305) mc0) mc2)
  | _ -> mc2
))

# 223 "Vuna/Compiler/Elab/Match.vuna"
let rec v_filterLitBranch = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (match dtb__307 with
  | { B_dData_dPair.f_Pair_first = dtb__309; B_dData_dPair.f_Pair_second = dtb__310 } -> (match dtb__309 with
  | B_dData_dList.C_List_Nil -> ((((v_filterLitBranch mc0) mc1) dtb__308) mc3)
  | B_dData_dList.C_List__x58__x58_ (dtb__311, dtb__312) -> (if ((v_litPatMatches mc0) dtb__311) then ((((v_filterLitBranch mc0) mc1) dtb__308) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__312; B_dData_dPair.f_Pair_second = (((v_literalBranchBody mc1) dtb__311) dtb__310) }, mc3))) else ((((v_filterLitBranch mc0) mc1) dtb__308) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc3)
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Elab/Match.vuna"
let v_litBranchClauses = (fun (lit : Frontend_dAst.t_Pat) (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((v_filterLitBranch lit) pos) clauses) B_dData_dList.C_List_Nil))

# 317 "Vuna/Compiler/Elab/Match.vuna"
let v_renameAsHead = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__313, dtb__314) -> (((v_renameExpr dtb__313) mc0) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__315, dtb__316, dtb__317) -> (((v_renameExpr dtb__315) mc0) mc2)
  | _ -> mc2
))

# 309 "Vuna/Compiler/Elab/Match.vuna"
let v_asInnerClause = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (match mc1 with
  | { B_dData_dPair.f_Pair_first = dtb__318; B_dData_dPair.f_Pair_second = dtb__319 } -> (match dtb__318 with
  | B_dData_dList.C_List_Nil -> mc1
  | B_dData_dList.C_List__x58__x58_ (dtb__320, dtb__321) -> { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ((v_innerOfHead dtb__320), B_dData_dList.C_List_Nil))) dtb__321); B_dData_dPair.f_Pair_second = (((v_renameAsHead mc0) dtb__320) dtb__319) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vuna/Compiler/Elab/Match.vuna"
let rec v_prepColumn = (fun (mc0 : bool) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__322, dtb__323) -> (let nd_uscrut6 = dtb__322 in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__324; B_dData_dPair.f_Pair_second = dtb__325 } -> (match dtb__324 with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__322, (((v_prepColumn mc0) mc1) dtb__323)))
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (match dtb__326 with
  | Frontend_dAst.C_Pat_PVar (dtb__328, dtb__329) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = (((v_renameExpr dtb__328) mc1) dtb__325) }, (((v_prepColumn mc0) mc1) dtb__323)))
  | Frontend_dAst.C_Pat_PWild (dtb__330) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = dtb__325 }, (((v_prepColumn mc0) mc1) dtb__323)))
  | Frontend_dAst.C_Pat_PAs (dtb__331, dtb__332, dtb__333) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = dtb__325 } else dtb__322), (((v_prepColumn mc0) mc1) dtb__323)))
  | Frontend_dAst.C_Pat_PCon (dtb__334, dtb__335, dtb__336) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = dtb__325 } else dtb__322), (((v_prepColumn mc0) mc1) dtb__323)))
  | Frontend_dAst.C_Pat_PInt (dtb__337, dtb__338) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = dtb__325 } else dtb__322), (((v_prepColumn mc0) mc1) dtb__323)))
  | Frontend_dAst.C_Pat_PStr (dtb__339, dtb__340) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = dtb__325 } else dtb__322), (((v_prepColumn mc0) mc1) dtb__323)))
  | Frontend_dAst.C_Pat_PRecord (dtb__341, dtb__342, dtb__343) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__327; B_dData_dPair.f_Pair_second = dtb__325 } else dtb__322), (((v_prepColumn mc0) mc1) dtb__323)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Elab/Match.vuna"
let v_prepVarColumn = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_prepColumn true) pos) clauses))

# 629 "Vuna/Compiler/Elab/Match.vuna"
let rec v_natPatHeadName = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__344, dtb__345, dtb__346) -> (v_natPatHeadName dtb__345)
  | Frontend_dAst.C_Pat_PInt (dtb__347, dtb__348) -> (B_dData_dMaybe.C_Maybe_Just ((if (dtb__347 = 0) then Base_dIntrinsics.v_natZeroCtor else Base_dIntrinsics.v_natSuccCtor)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 676 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorHeadSpan = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> (let nd_uscrut6 = dtb__349 in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__351; B_dData_dPair.f_Pair_second = dtb__352 } -> (match dtb__351 with
  | B_dData_dList.C_List_Nil -> (((v_ctorHeadSpan dtb__350) mc1) mc2)
  | B_dData_dList.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__353 with
  | Frontend_dAst.C_Pat_PCon (dtb__355, dtb__356, dtb__357) -> (if (dtb__355 = mc1) then (Frontend_dAst.v_nodeRefSpan dtb__357) else (((v_ctorHeadSpan dtb__350) mc1) mc2))
  | Frontend_dAst.C_Pat_PInt (dtb__358, dtb__359) -> (if (if (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (dtb__358 = 0) else false) then true else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (dtb__358 > 0) else false)) then (Frontend_dAst.v_nodeRefSpan dtb__359) else (((v_ctorHeadSpan dtb__350) mc1) mc2))
  | Frontend_dAst.C_Pat_PVar (dtb__360, dtb__361) -> (((v_ctorHeadSpan dtb__350) mc1) mc2)
  | Frontend_dAst.C_Pat_PWild (dtb__362) -> (((v_ctorHeadSpan dtb__350) mc1) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__363, dtb__364, dtb__365) -> (((v_ctorHeadSpan dtb__350) mc1) mc2)
  | Frontend_dAst.C_Pat_PStr (dtb__366, dtb__367) -> (((v_ctorHeadSpan dtb__350) mc1) mc2)
  | Frontend_dAst.C_Pat_PRecord (dtb__368, dtb__369, dtb__370) -> (((v_ctorHeadSpan dtb__350) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorSubPatCount = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (let nd_uscrut5 = dtb__371 in (match nd_uscrut5 with
  | { B_dData_dPair.f_Pair_first = dtb__373; B_dData_dPair.f_Pair_second = dtb__374 } -> (match dtb__373 with
  | B_dData_dList.C_List_Nil -> ((v_ctorSubPatCount dtb__372) mc1)
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__375 with
  | Frontend_dAst.C_Pat_PCon (dtb__377, dtb__378, dtb__379) -> (if (dtb__377 = mc1) then (B_dData_dList.v_length dtb__378) else ((v_ctorSubPatCount dtb__372) mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__380, dtb__381) -> (if (mc1 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__380 = 0) then 0 else ((v_ctorSubPatCount dtb__372) mc1)) else (if (mc1 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__380 > 0) then 1 else ((v_ctorSubPatCount dtb__372) mc1)) else ((v_ctorSubPatCount dtb__372) mc1)))
  | Frontend_dAst.C_Pat_PVar (dtb__382, dtb__383) -> ((v_ctorSubPatCount dtb__372) mc1)
  | Frontend_dAst.C_Pat_PWild (dtb__384) -> ((v_ctorSubPatCount dtb__372) mc1)
  | Frontend_dAst.C_Pat_PAs (dtb__385, dtb__386, dtb__387) -> ((v_ctorSubPatCount dtb__372) mc1)
  | Frontend_dAst.C_Pat_PStr (dtb__388, dtb__389) -> ((v_ctorSubPatCount dtb__372) mc1)
  | Frontend_dAst.C_Pat_PRecord (dtb__390, dtb__391, dtb__392) -> ((v_ctorSubPatCount dtb__372) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 726 "Vuna/Compiler/Elab/Match.vuna"
let rec v_subNamesForGoGo = (fun (pos : string) (remaining : int) (n : int) (acc : string B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else ((((v_subNamesForGoGo pos) (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["_sc_"; pos; "_"; (string_of_int (n - remaining))]), acc)))))

# 723 "Vuna/Compiler/Elab/Match.vuna"
let v_subNamesForGo = (fun (pos : string) (i : int) (n : int) (acc : string B_dData_dList.t_List) -> ((((v_subNamesForGoGo pos) (n - i)) n) acc))

# 720 "Vuna/Compiler/Elab/Match.vuna"
let v_subNamesFor = (fun (pos : string) (n : int) -> ((((v_subNamesForGo pos) 0) n) B_dData_dList.C_List_Nil))

# 743 "Vuna/Compiler/Elab/Match.vuna"
let[@tail_mod_cons] rec v_addNameDistinct = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394) -> (if (dtb__393 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394)) else (B_dData_dList.C_List__x58__x58_ (dtb__393, ((v_addNameDistinct mc0) dtb__394))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Elab/Match.vuna"
let rec v_column0Heads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__395, dtb__396) -> (match dtb__395 with
  | { B_dData_dPair.f_Pair_first = dtb__397; B_dData_dPair.f_Pair_second = dtb__398 } -> (match dtb__397 with
  | B_dData_dList.C_List__x58__x58_ (dtb__399, dtb__400) -> (match (v_stripAsPat dtb__399) with
  | Frontend_dAst.C_Pat_PCon (dtb__401, dtb__402, dtb__403) -> ((v_addNameDistinct dtb__401) (v_column0Heads dtb__396))
  | _ -> (v_column0Heads dtb__396)
)
  | B_dData_dList.C_List_Nil -> (v_column0Heads dtb__396)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Elab/Match.vuna"
let v_needsReachOracle = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if ((v_anyNeedsReachHead table) (v_column0Heads clauses)) then (v_anyCatchAllHead clauses) else false))

# 634 "Vuna/Compiler/Elab/Match.vuna"
let rec v_natPatHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__404, dtb__405) -> (match dtb__404 with
  | { B_dData_dPair.f_Pair_first = dtb__406; B_dData_dPair.f_Pair_second = dtb__407 } -> (match dtb__406 with
  | B_dData_dList.C_List_Nil -> (v_natPatHeads dtb__405)
  | B_dData_dList.C_List__x58__x58_ (dtb__408, dtb__409) -> (match (v_natPatHeadName dtb__408) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__410) -> ((v_addNameDistinct dtb__410) (v_natPatHeads dtb__405))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_natPatHeads dtb__405)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__411, dtb__412) -> (let nd_uscrut4 = dtb__411 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__413; B_dData_dPair.f_Pair_second = dtb__414 } -> (match dtb__413 with
  | B_dData_dList.C_List_Nil -> (v_ctorHeads dtb__412)
  | B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416) -> (match dtb__415 with
  | Frontend_dAst.C_Pat_PCon (dtb__417, dtb__418, dtb__419) -> ((v_addNameDistinct dtb__417) (v_ctorHeads dtb__412))
  | _ -> (v_ctorHeads dtb__412)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 642 "Vuna/Compiler/Elab/Match.vuna"
let v_matrixHeads = (fun (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let heads = (v_ctorHeads clauses) in (if (if ((B_dData_dList.v_memName Base_dIntrinsics.v_natZeroCtor) heads) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_natSuccCtor) heads)) then (B_dData_dList.v_nubNames ((B_dData_dList.v_append heads) (v_natPatHeads clauses))) else heads)))

# 751 "Vuna/Compiler/Elab/Match.vuna"
let rec v_clausesForCtor = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc2 : string) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (let nd_uscrut7 = dtb__420 in (match nd_uscrut7 with
  | { B_dData_dPair.f_Pair_first = dtb__422; B_dData_dPair.f_Pair_second = dtb__423 } -> (match dtb__422 with
  | B_dData_dList.C_List_Nil -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)
  | B_dData_dList.C_List__x58__x58_ (dtb__424, dtb__425) -> (match dtb__424 with
  | Frontend_dAst.C_Pat_PCon (dtb__426, dtb__427, dtb__428) -> (if (dtb__426 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append dtb__427) dtb__425); B_dData_dPair.f_Pair_second = dtb__423 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__421))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__421))
  | Frontend_dAst.C_Pat_PVar (dtb__429, dtb__430) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append mc1) dtb__425); B_dData_dPair.f_Pair_second = (((v_renameExpr dtb__429) mc2) dtb__423) }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)))
  | Frontend_dAst.C_Pat_PWild (dtb__431) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append mc1) dtb__425); B_dData_dPair.f_Pair_second = dtb__423 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)))
  | Frontend_dAst.C_Pat_PInt (dtb__432, dtb__433) -> (if (mc0 = Base_dIntrinsics.v_natZeroCtor) then (if (dtb__432 = 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__425; B_dData_dPair.f_Pair_second = dtb__423 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__421))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)) else (if (mc0 = Base_dIntrinsics.v_natSuccCtor) then (if (dtb__432 > 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PInt ((dtb__432 - 1), dtb__433)), dtb__425)); B_dData_dPair.f_Pair_second = dtb__423 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__421))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)))
  | Frontend_dAst.C_Pat_PStr (dtb__434, dtb__435) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)
  | Frontend_dAst.C_Pat_PRecord (dtb__436, dtb__437, dtb__438) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)
  | Frontend_dAst.C_Pat_PAs (dtb__439, dtb__440, dtb__441) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__421)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 785 "Vuna/Compiler/Elab/Match.vuna"
let rec v_filterFallback = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__442, dtb__443) -> (let nd_uscrut4 = dtb__442 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__444; B_dData_dPair.f_Pair_second = dtb__445 } -> (match dtb__444 with
  | B_dData_dList.C_List_Nil -> (v_filterFallback dtb__443)
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (if (v_isVarPatD dtb__446) then (B_dData_dList.C_List__x58__x58_ (dtb__442, (v_filterFallback dtb__443))) else (v_filterFallback dtb__443))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 804 "Vuna/Compiler/Elab/Match.vuna"
let v_prepFallbacks = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_prepColumn false) pos) clauses))

# 191 "Vuna/Compiler/Elab/Match.vuna"
let rec v_litAltExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else ((((((v_litAltExprGo table) clauses) pos) restParams) fb) fuel)))
# 195 "Vuna/Compiler/Elab/Match.vuna"
and v_litAltExprGo = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (let nd_uscrut6 = clauses in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__448, dtb__449) -> (match dtb__448 with
  | { B_dData_dPair.f_Pair_first = dtb__450; B_dData_dPair.f_Pair_second = dtb__451 } -> (match dtb__450 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dList.C_List__x58__x58_ (dtb__452, dtb__453) -> (match dtb__452 with
  | Frontend_dAst.C_Pat_PVar (dtb__454, dtb__455) -> (((((v_buildColumnExpr table) ((v_prepVarColumn pos) clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PWild (dtb__456) -> (((((v_buildColumnExpr table) (v_stripFirstCol clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PAs (dtb__457, dtb__458, dtb__459) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__449) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__452) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__452), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452))))))))))
  | Frontend_dAst.C_Pat_PCon (dtb__460, dtb__461, dtb__462) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__449) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__452) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__452), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452))))))))))
  | Frontend_dAst.C_Pat_PInt (dtb__463, dtb__464) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__449) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__452) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__452), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452))))))))))
  | Frontend_dAst.C_Pat_PStr (dtb__465, dtb__466) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__449) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__452) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__452), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452))))))))))
  | Frontend_dAst.C_Pat_PRecord (dtb__467, dtb__468, dtb__469) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__449) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__452) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__452), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__452))))))))))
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
and v_buildColumnExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (params : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else (((((v_buildColumnExprPruned table) (v_pruneRows clauses0)) params) fb) fuel)))
# 274 "Vuna/Compiler/Elab/Match.vuna"
and v_buildColumnExprPruned = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (params : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else (if (v_allEmptyPats clauses) then (Base_dDiag.C_Check_OkC ((v_bodyOfFirst clauses))) else (if (v_allWildPats (v_firstPats clauses)) then (Base_dDiag.C_Check_OkC ((v_bodyOfFirst clauses))) else (match params with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dList.C_List__x58__x58_ (dtb__470, dtb__471) -> (if (v_hasAsHead clauses) then ((((((v_asColumn table) clauses) dtb__470) dtb__471) fb) fuel) else (if (v_allVarHeads clauses) then (((((v_buildColumnExpr table) ((v_prepVarColumn dtb__470) clauses)) dtb__471) fb) (fuel - 1)) else (if (v_allCtorHeads clauses) then ((((((v_ctorColumn table) clauses) dtb__470) dtb__471) fb) fuel) else (if (v_hasCtorHead clauses) then ((((((v_ctorColumn table) clauses) dtb__470) dtb__471) fb) fuel) else ((((((v_litAltExpr table) clauses) dtb__470) dtb__471) fb) (fuel - 1))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 300 "Vuna/Compiler/Elab/Match.vuna"
and v_asColumn = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else ((Base_dCommon.v_bind (((((v_buildColumnExpr table) ((B_dData_dList.v_map (v_asInnerClause pos)) clauses)) (B_dData_dList.C_List__x58__x58_ (pos, restParams))) fb) (fuel - 1))) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC (e))))))
# 333 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorColumn = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else ((Base_dCommon.v_bind ((((((v_ctorAltList table) clauses) pos) restParams) fbSp) (fuel - 1))) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (let caseSp = (v_firstPatSpan clauses) in (match ((v_familyCoverVerdict table) (v_matrixHeads clauses)) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), alts, (Frontend_dAst.v_detachedNodeRef caseSp)))))
  | _ -> ((Base_dCommon.v_bind ((((((v_fallbackAltList table) pos) clauses) restParams) fbSp) (fuel - 1))) (fun (fbAlts : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), ((B_dData_dList.v_append alts) fbAlts), (Frontend_dAst.v_detachedNodeRef caseSp)))))))
))))))
# 651 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorAltList = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (((((((v_ctorAltListGo table) clauses) (v_matrixHeads clauses)) pos) restParams) fbSp) fuel)))
# 658 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorAltListGo = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string) (mc4 : string B_dData_dList.t_List) (mc5 : Base_dSource.t_Span) (mc6 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__472, dtb__473) -> (if (mc6 <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (let subpatCount = ((v_ctorSubPatCount mc1) dtb__472) in (let freshSubs = ((v_subNamesFor mc3) subpatCount) in (let subParams = ((B_dData_dList.v_append freshSubs) mc4) in (let branchPats = ((B_dData_dList.v_map (fun (n : string) -> (Frontend_dAst.C_Pat_PVar (n, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))))) freshSubs) in (let headSp = (((v_ctorHeadSpan mc1) dtb__472) mc5) in (let expanded = ((((v_clausesForCtor dtb__472) branchPats) mc3) mc1) in ((Base_dCommon.v_bind (((((v_buildColumnExpr mc0) expanded) subParams) mc5) (mc6 - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((((v_ctorAltListGo mc0) mc1) dtb__473) mc3) mc4) mc5) (mc6 - 1))) (fun (tail : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__472, branchPats, (Frontend_dAst.v_detachedNodeRef headSp))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) }, tail)))))))))))))))
  | B_dData_dList.C_List_Nil -> (if (mc6 <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 795 "Vuna/Compiler/Elab/Match.vuna"
and v_fallbackAltList = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (match ((v_prepFallbacks pos) (v_filterFallback clauses)) with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | dtb__474 -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) dtb__474) restParams) fbSp) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) }, B_dData_dList.C_List_Nil))))))
)))

# 98 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToExprWith = (fun (reach : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_FunctionNoClauses) B_dData_dVec.C_Vec_Nil)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (if ((v_clauseArityTooMany dtb__475) clauses) then ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns) else ((Base_dCommon.v_bind (((v_checkReachableWith reach) table) clauses)) (fun (_u : bool) -> (let names = (v_paramNames dtb__475) in ((Base_dCommon.v_bind (((((v_buildColumnExpr table) clauses) names) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses)))) (fun (body : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC (((v_wrapLambdas names) body)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_multiToExprWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 146 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToCaseExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (name : string) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dMaybe.C_Maybe_Just (dtb__476) -> (if ((v_clauseArityTooMany dtb__476) clauses) then ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns) else (((((v_buildColumnExpr table) clauses) (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses))))
  | _ -> failwith "DT: impossible branch"
))
