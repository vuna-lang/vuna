open Vuna_runtime
# 29 "Vuna/Compiler/Elab/Match.vuna"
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

# 45 "Vuna/Compiler/Elab/Match.vuna"
let rec v_clauseArityTooMany = (fun (mc0 : int) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { B_dData_dPair.f_Pair_first = dtb__20; B_dData_dPair.f_Pair_second = dtb__21 } -> (if ((B_dData_dList.v_length dtb__20) > mc0) then true else ((v_clauseArityTooMany mc0) dtb__19))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Elab/Match.vuna"
let v_clauseHeadSpan = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.v_exprSpan mc1)
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (Frontend_dAst.v_patSpan dtb__22)
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Compiler/Elab/Match.vuna"
let rec v_stripAsPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__24, dtb__25, dtb__26) -> (v_stripAsPat dtb__25)
  | _ -> mc0
))

# 88 "Vuna/Compiler/Elab/Match.vuna"
let rec v_reachableGo = (fun (mc0 : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (mc1 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) (mc3 : Frontend_dAst.t_Pat B_dData_dList.t_List B_dData_dList.t_List) (mc4 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (match dtb__27 with
  | { B_dData_dPair.f_Pair_first = dtb__29; B_dData_dPair.f_Pair_second = dtb__30 } -> (let qs = ((B_dData_dList.v_map v_stripAsPat) dtb__29) in (match (((((Elab_dCoverage.v_clauseCoverWith mc0) mc1) mc2) mc3) qs) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> ((Base_dDiagnostics_dTc.v_tcErr0 ((v_clauseHeadSpan dtb__29) dtb__30)) Base_dDiagnostics_dTc.C_TcErr_ClauseUnreachable)
  | _ -> (((((v_reachableGo mc0) mc1) mc2) (B_dData_dList.C_List__x58__x58_ (qs, mc3))) dtb__28)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (true))
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Elab/Match.vuna"
let v_matrixOf = (fun (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map (B_dData_dList.v_map v_stripAsPat)) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) clauses)))

# 79 "Vuna/Compiler/Elab/Match.vuna"
let v_checkReachableWith = (fun (reach : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let rows = (v_matrixOf clauses) in (if (Elab_dCoverage.v_uniformArity rows) then (((((v_reachableGo reach) table) (bi_natFromInt (Elab_dCoverage.v_coverageFuelFor rows))) B_dData_dList.C_List_Nil) clauses) else (Base_dDiag.C_Check_OkC (true)))))

# 76 "Vuna/Compiler/Elab/Match.vuna"
let v_checkReachable = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_checkReachableWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 127 "Vuna/Compiler/Elab/Match.vuna"
let v_arityOf = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (match dtb__31 with
  | { B_dData_dPair.f_Pair_first = dtb__33; B_dData_dPair.f_Pair_second = dtb__34 } -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.v_length dtb__33)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 134 "Vuna/Compiler/Elab/Match.vuna"
let rec v_paramNamesGo = (fun (remaining : int) (n : int) (acc : string B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_paramNamesGo (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ (("mc" ^ (string_of_int (n - remaining))), acc)))))

# 131 "Vuna/Compiler/Elab/Match.vuna"
let v_paramNames = (fun (n : int) -> (((v_paramNamesGo (n - 0)) n) B_dData_dList.C_List_Nil))

# 141 "Vuna/Compiler/Elab/Match.vuna"
let rec v_wrapLambdas = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__35, dtb__36) -> (Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__35; B_dData_dPair.f_Pair_second = Base_dSource.v_spanEmpty }, B_dData_dList.C_List_Nil)), ((v_wrapLambdas dtb__36) mc1), (Frontend_dAst.v_detachedNodeRef Base_dSource.v_spanEmpty)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 197 "Vuna/Compiler/Elab/Match.vuna"
let v_litPatMatches = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__37, dtb__38) -> (match mc1 with
  | Frontend_dAst.C_Pat_PStr (dtb__39, dtb__40) -> (dtb__37 = dtb__39)
  | Frontend_dAst.C_Pat_PVar (dtb__41, dtb__42) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__43) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__44, dtb__45, dtb__46) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__47, dtb__48, dtb__49) -> false
  | Frontend_dAst.C_Pat_PInt (dtb__50, dtb__51) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__52, dtb__53, dtb__54) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Pat_PInt (dtb__55, dtb__56) -> (match mc1 with
  | Frontend_dAst.C_Pat_PInt (dtb__57, dtb__58) -> (dtb__55 = dtb__57)
  | Frontend_dAst.C_Pat_PVar (dtb__59, dtb__60) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__61) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__62, dtb__63, dtb__64) -> false
  | Frontend_dAst.C_Pat_PCon (dtb__65, dtb__66, dtb__67) -> false
  | Frontend_dAst.C_Pat_PStr (dtb__68, dtb__69) -> false
  | Frontend_dAst.C_Pat_PRecord (dtb__70, dtb__71, dtb__72) -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
))

# 221 "Vuna/Compiler/Elab/Match.vuna"
let v_litPatExpr = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__73, dtb__74) -> (Frontend_dAst.C_Expr_EStr (dtb__73, dtb__74))
  | Frontend_dAst.C_Pat_PInt (dtb__75, dtb__76) -> (Frontend_dAst.C_Expr_EInt (dtb__75, dtb__76))
  | _ -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))
))

# 253 "Vuna/Compiler/Elab/Match.vuna"
let rec v_hasAsHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (let nd_uscrut4 = dtb__77 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__79; B_dData_dPair.f_Pair_second = dtb__80 } -> (match dtb__79 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__81 with
  | Frontend_dAst.C_Pat_PAs (dtb__83, dtb__84, dtb__85) -> true
  | _ -> (v_hasAsHead dtb__78)
)
  | _ -> (v_hasAsHead dtb__78)
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Elab/Match.vuna"
let v_innerOfHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__86, dtb__87, dtb__88) -> dtb__87
  | _ -> mc0
))

# 284 "Vuna/Compiler/Elab/Match.vuna"
let v_firstPatSpan = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
  | { B_dData_dPair.f_Pair_first = dtb__91; B_dData_dPair.f_Pair_second = dtb__92 } -> (match dtb__91 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (Frontend_dAst.v_patSpan dtb__93)
  | _ -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }
))

# 308 "Vuna/Compiler/Elab/Match.vuna"
let rec v_familyOfCtor = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (if ((B_dData_dList.v_memName mc1) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (B_dData_dPair.v_secondOf (B_dData_dPair.v_secondOf dtb__95)))) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__95))) else ((v_familyOfCtor dtb__96) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Elab/Match.vuna"
let v_familyOfHead = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (h : string) -> (match ((v_familyOfCtor table) h) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dPair.v_secondOf dtb__97)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut3 = (Frontend_dReserved.v_classify h) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> (match dtb__98 with
  | Frontend_dReserved.C_Reserved_RsListCons -> ((Elab_dCoverage.v_familyOfShortCtors table) (B_dData_dList.C_List__x58__x58_ ("::", (B_dData_dList.C_List__x58__x58_ ("Cons", B_dData_dList.C_List_Nil)))))
  | Frontend_dReserved.C_Reserved_RsListNil -> ((Elab_dCoverage.v_familyOfShortCtors table) (B_dData_dList.C_List__x58__x58_ ("Nil", B_dData_dList.C_List_Nil)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vuna/Compiler/Elab/Match.vuna"
let rec v_canonHeads = (fun (mc0 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (match ((Elab_dCoverage.v_sentinelCtorIn mc0) dtb__99) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> (match ((v_canonHeads mc0) dtb__100) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Elab/Match.vuna"
let v_familyCoverVerdict = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (match ((v_familyOfHead mc0) dtb__103) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__105) -> (let names = ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__105) in (match ((v_canonHeads dtb__105) mc1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | B_dData_dMaybe.C_Maybe_Just (dtb__106) -> (if ((B_dData_dList.v_allMem names) dtb__106) then Elab_dCoverage.C_CoverVerdict_CoverProved else Elab_dCoverage.C_CoverVerdict_CoverMissing)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> Elab_dCoverage.C_CoverVerdict_CoverUnknown
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Elab/Match.vuna"
let rec v_anyNeedsReachHead = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (if ((Elab_dCoverage.v_ctorNeedsReachOracle mc0) dtb__107) then true else ((v_anyNeedsReachHead mc0) dtb__108))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Elab/Match.vuna"
let rec v_isCatchAllHead = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__109, dtb__110, dtb__111) -> (v_isCatchAllHead dtb__110)
  | Frontend_dAst.C_Pat_PWild (dtb__112) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__113, dtb__114) -> true
  | _ -> false
))

# 375 "Vuna/Compiler/Elab/Match.vuna"
let rec v_anyCatchAllHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (match dtb__115 with
  | { B_dData_dPair.f_Pair_first = dtb__117; B_dData_dPair.f_Pair_second = dtb__118 } -> (match dtb__117 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (if (v_isCatchAllHead dtb__119) then true else (v_anyCatchAllHead dtb__116))
  | B_dData_dList.C_List_Nil -> (v_anyCatchAllHead dtb__116)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 390 "Vuna/Compiler/Elab/Match.vuna"
let rec v_hasCtorHead = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (let nd_uscrut4 = dtb__121 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__123; B_dData_dPair.f_Pair_second = dtb__124 } -> (match dtb__123 with
  | B_dData_dList.C_List_Nil -> (v_hasCtorHead dtb__122)
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | Frontend_dAst.C_Pat_PCon (dtb__127, dtb__128, dtb__129) -> true
  | _ -> (v_hasCtorHead dtb__122)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allCtorHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (let nd_uscrut4 = dtb__130 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__132; B_dData_dPair.f_Pair_second = dtb__133 } -> (match dtb__132 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (match dtb__134 with
  | Frontend_dAst.C_Pat_PCon (dtb__136, dtb__137, dtb__138) -> (v_allCtorHeads dtb__131)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 416 "Vuna/Compiler/Elab/Match.vuna"
let v_isWildPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PWild (dtb__139) -> true
  | _ -> false
))

# 412 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allWildPats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> (if (v_isWildPat dtb__140) then (v_allWildPats dtb__141) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Elab/Match.vuna"
let v_firstPats = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> (match dtb__142 with
  | { B_dData_dPair.f_Pair_first = dtb__144; B_dData_dPair.f_Pair_second = dtb__145 } -> dtb__144
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Elab/Match.vuna"
let rec v_irrefutablePat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__146, dtb__147, dtb__148) -> (v_irrefutablePat dtb__147)
  | Frontend_dAst.C_Pat_PWild (dtb__149) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__150, dtb__151) -> true
  | _ -> false
))

# 431 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allIrrefutablePats = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (if (v_irrefutablePat dtb__152) then (v_allIrrefutablePats dtb__153) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 436 "Vuna/Compiler/Elab/Match.vuna"
let[@tail_mod_cons] rec v_pruneRows = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (if (v_allIrrefutablePats (B_dData_dPair.v_firstOf dtb__154)) then (B_dData_dList.C_List__x58__x58_ (dtb__154, B_dData_dList.C_List_Nil)) else (B_dData_dList.C_List__x58__x58_ (dtb__154, (v_pruneRows dtb__155))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allEmptyPats = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> (let nd_uscrut4 = dtb__156 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__158; B_dData_dPair.f_Pair_second = dtb__159 } -> (match dtb__158 with
  | B_dData_dList.C_List_Nil -> (v_allEmptyPats dtb__157)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Compiler/Elab/Match.vuna"
let v_bodyOfFirst = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EInt (0, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (match dtb__160 with
  | { B_dData_dPair.f_Pair_first = dtb__162; B_dData_dPair.f_Pair_second = dtb__163 } -> dtb__163
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 451 "Vuna/Compiler/Elab/Match.vuna"
let v_isVarPatD = (fun (p : Frontend_dAst.t_Pat) -> (Elab_dCoverage.v_patIsBinder p))

# 454 "Vuna/Compiler/Elab/Match.vuna"
let rec v_allVarHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (let nd_uscrut4 = dtb__164 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__166; B_dData_dPair.f_Pair_second = dtb__167 } -> (match dtb__166 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (v_isVarPatD dtb__168) then (v_allVarHeads dtb__165) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Elab/Match.vuna"
let rec v_stripFirstCol = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (let nd_uscrut4 = dtb__170 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__172; B_dData_dPair.f_Pair_second = dtb__173 } -> (match dtb__172 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__175; B_dData_dPair.f_Pair_second = dtb__173 }, (v_stripFirstCol dtb__171)))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__170, (v_stripFirstCol dtb__171)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 568 "Vuna/Compiler/Elab/Match.vuna"
let rec v_patNamesOf = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__176, dtb__177, dtb__178) -> ((B_dData_dList.v_concatMap (fun (f : (string, Frontend_dAst.t_Pat) B_dData_dPair.t_Pair) -> (v_patNamesOf (B_dData_dPair.v_secondOf (Obj.magic f))))) dtb__177)
  | Frontend_dAst.C_Pat_PStr (dtb__179, dtb__180) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PInt (dtb__181, dtb__182) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PCon (dtb__183, dtb__184, dtb__185) -> ((B_dData_dList.v_concatMap v_patNamesOf) dtb__184)
  | Frontend_dAst.C_Pat_PWild (dtb__186) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Pat_PAs (dtb__187, dtb__188, dtb__189) -> (B_dData_dList.C_List__x58__x58_ (dtb__187, (v_patNamesOf dtb__188)))
  | Frontend_dAst.C_Pat_PVar (dtb__190, dtb__191) -> (B_dData_dList.C_List__x58__x58_ (dtb__190, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Elab/Match.vuna"
let rec v_bindNames = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__192, dtb__193) -> ((B_dData_dList.v_append (v_patNamesOf (dtb__192).Frontend_dAst.f_Binding_bindPat)) (v_bindNames dtb__193))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Elab/Match.vuna"
let rec v_renameExprF = (fun (fuel : int) (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then e else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__194, dtb__195) -> (if (dtb__194 = oldName) then (Frontend_dAst.C_Expr_EVar (newName, dtb__195)) else e)
  | Frontend_dAst.C_Expr_EInt (dtb__196, dtb__197) -> (Frontend_dAst.C_Expr_EInt (dtb__196, dtb__197))
  | Frontend_dAst.C_Expr_EStr (dtb__198, dtb__199) -> (Frontend_dAst.C_Expr_EStr (dtb__198, dtb__199))
  | Frontend_dAst.C_Expr_EFloat (dtb__200, dtb__201) -> (Frontend_dAst.C_Expr_EFloat (dtb__200, dtb__201))
  | Frontend_dAst.C_Expr_ELam (dtb__202, dtb__203, dtb__204) -> (Frontend_dAst.C_Expr_ELam (dtb__202, (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__202)) dtb__203), dtb__204))
  | Frontend_dAst.C_Expr_EApp (dtb__205, dtb__206, dtb__207) -> (Frontend_dAst.C_Expr_EApp (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__205), ((B_dData_dList.v_map (((v_renameExprF (fuel - 1)) oldName) newName)) dtb__206), dtb__207))
  | Frontend_dAst.C_Expr_EPi (dtb__208, dtb__209, dtb__210, dtb__211, dtb__212, dtb__213) -> (Frontend_dAst.C_Expr_EPi (dtb__208, dtb__209, dtb__210, ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__211), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (B_dData_dList.C_List__x58__x58_ (dtb__208, B_dData_dList.C_List_Nil))) dtb__212), dtb__213))
  | Frontend_dAst.C_Expr_ELet (dtb__214, dtb__215, dtb__216, dtb__217) -> (Frontend_dAst.C_Expr_ELet (((B_dData_dList.v_map (((v_renameBindF (fuel - 1)) oldName) newName)) dtb__214), (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_bindNames dtb__214)) dtb__215), dtb__216, dtb__217))
  | Frontend_dAst.C_Expr_ECase (dtb__218, dtb__219, dtb__220) -> (Frontend_dAst.C_Expr_ECase (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__218), ((B_dData_dList.v_map (((v_renameAltF (fuel - 1)) oldName) newName)) dtb__219), dtb__220))
  | Frontend_dAst.C_Expr_EIf (dtb__221, dtb__222, dtb__223, dtb__224) -> (Frontend_dAst.C_Expr_EIf (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__221), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__222), ((((v_renameExprF (fuel - 1)) oldName) newName) dtb__223), dtb__224))
  | Frontend_dAst.C_Expr_EField (dtb__225, dtb__226, dtb__227) -> (Frontend_dAst.C_Expr_EField (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__225), dtb__226, dtb__227))
  | Frontend_dAst.C_Expr_ERecord (dtb__228, dtb__229, dtb__230) -> (Frontend_dAst.C_Expr_ERecord (dtb__228, ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__229), dtb__230))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__231, dtb__232, dtb__233) -> (Frontend_dAst.C_Expr_ERecUpdate (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__231), ((B_dData_dList.v_map (((v_renameFieldValueF (fuel - 1)) oldName) newName)) dtb__232), dtb__233))
  | Frontend_dAst.C_Expr_EDo (dtb__234, dtb__235) -> (Frontend_dAst.C_Expr_EDo (dtb__234, dtb__235))
  | Frontend_dAst.C_Expr_EInterp (dtb__236, dtb__237) -> (Frontend_dAst.C_Expr_EInterp (((((v_renameInterpPartsF (fuel - 1)) oldName) newName) dtb__236), dtb__237))
  | _ -> failwith "DT: impossible branch"
)))
# 522 "Vuna/Compiler/Elab/Match.vuna"
and v_renameInterpPartsF = (fun (mc0 : int) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> (match dtb__238 with
  | Frontend_dAst.C_InterpPart_IPText (dtb__240) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPText (dtb__240)), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__239)))
  | Frontend_dAst.C_InterpPart_IPHole (dtb__241) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_InterpPart_IPHole (((((v_renameExprF (mc0 - 1)) mc1) mc2) dtb__241))), ((((v_renameInterpPartsF (mc0 - 1)) mc1) mc2) dtb__239)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 531 "Vuna/Compiler/Elab/Match.vuna"
and v_renameExprUnlessF = (fun (fuel : int) (oldName : string) (newName : string) (names : string B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if ((B_dData_dList.v_memName oldName) names) then body else ((((v_renameExprF (fuel - 1)) oldName) newName) body)))
# 535 "Vuna/Compiler/Elab/Match.vuna"
and v_renameBindF = (fun (fuel : int) (oldName : string) (newName : string) (b : Frontend_dAst.t_Binding) -> (let value = (match (b).Frontend_dAst.f_Binding_bindValue with
  | Frontend_dAst.C_BindingValue_BVal (dtb__243) -> (Frontend_dAst.C_BindingValue_BVal (((((v_renameExprF (fuel - 1)) oldName) newName) dtb__243)))
  | Frontend_dAst.C_BindingValue_BClauses (dtb__244) -> (Frontend_dAst.C_BindingValue_BClauses (((B_dData_dList.v_map (((v_renameLocalClauseF (fuel - 1)) oldName) newName)) dtb__244)))
  | _ -> failwith "DT: impossible branch"
) in (let sig_ = (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (B_dData_dMaybe.C_Maybe_Just ({ dtb__242 with Frontend_dAst.f_BindingSig_sigType = ((((v_renameExprF (fuel - 1)) oldName) newName) (dtb__242).Frontend_dAst.f_BindingSig_sigType) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in { b with Frontend_dAst.f_Binding_bindValue = value; Frontend_dAst.f_Binding_bindSig = sig_ })))
# 548 "Vuna/Compiler/Elab/Match.vuna"
and v_renameFieldValueF = (fun (fuel : int) (oldName : string) (newName : string) (field : (string, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf field); B_dData_dPair.f_Pair_second = ((((v_renameExprF (fuel - 1)) oldName) newName) (B_dData_dPair.v_secondOf field)) })
# 552 "Vuna/Compiler/Elab/Match.vuna"
and v_renameLocalClauseF = (fun (fuel : int) (oldName : string) (newName : string) (clause : Frontend_dAst.t_LocalClause) -> { clause with Frontend_dAst.f_LocalClause_lcBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) ((B_dData_dList.v_concatMap v_patNamesOf) (clause).Frontend_dAst.f_LocalClause_lcPats)) (clause).Frontend_dAst.f_LocalClause_lcBody) })
# 577 "Vuna/Compiler/Elab/Match.vuna"
and v_renameAltF = (fun (fuel : int) (oldName : string) (newName : string) (alt : Frontend_dAst.t_Alt) -> { alt with Frontend_dAst.f_Alt_altBody = (((((v_renameExprUnlessF (fuel - 1)) oldName) newName) (v_patNamesOf (alt).Frontend_dAst.f_Alt_altPat)) (alt).Frontend_dAst.f_Alt_altBody) })

# 497 "Vuna/Compiler/Elab/Match.vuna"
let v_renameExpr = (fun (oldName : string) (newName : string) (e : Frontend_dAst.t_Expr) -> ((((v_renameExprF ((Frontend_dAstQuery.v_exprBudget 32) e)) oldName) newName) e))

# 193 "Vuna/Compiler/Elab/Match.vuna"
let v_literalBranchBody = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__245, dtb__246) -> (((v_renameExpr dtb__245) mc0) mc2)
  | _ -> mc2
))

# 183 "Vuna/Compiler/Elab/Match.vuna"
let rec v_filterLitBranch = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__247, dtb__248) -> (match dtb__247 with
  | { B_dData_dPair.f_Pair_first = dtb__249; B_dData_dPair.f_Pair_second = dtb__250 } -> (match dtb__249 with
  | B_dData_dList.C_List_Nil -> ((((v_filterLitBranch mc0) mc1) dtb__248) mc3)
  | B_dData_dList.C_List__x58__x58_ (dtb__251, dtb__252) -> (if ((v_litPatMatches mc0) dtb__251) then ((((v_filterLitBranch mc0) mc1) dtb__248) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__252; B_dData_dPair.f_Pair_second = (((v_literalBranchBody mc1) dtb__251) dtb__250) }, mc3))) else ((((v_filterLitBranch mc0) mc1) dtb__248) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc3)
  | _ -> failwith "DT: impossible branch"
))

# 180 "Vuna/Compiler/Elab/Match.vuna"
let v_litBranchClauses = (fun (lit : Frontend_dAst.t_Pat) (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((v_filterLitBranch lit) pos) clauses) B_dData_dList.C_List_Nil))

# 277 "Vuna/Compiler/Elab/Match.vuna"
let v_renameAsHead = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Pat_PVar (dtb__253, dtb__254) -> (((v_renameExpr dtb__253) mc0) mc2)
  | Frontend_dAst.C_Pat_PAs (dtb__255, dtb__256, dtb__257) -> (((v_renameExpr dtb__255) mc0) mc2)
  | _ -> mc2
))

# 269 "Vuna/Compiler/Elab/Match.vuna"
let v_asInnerClause = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) -> (match mc1 with
  | { B_dData_dPair.f_Pair_first = dtb__258; B_dData_dPair.f_Pair_second = dtb__259 } -> (match dtb__258 with
  | B_dData_dList.C_List_Nil -> mc1
  | B_dData_dList.C_List__x58__x58_ (dtb__260, dtb__261) -> { B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ((v_innerOfHead dtb__260), B_dData_dList.C_List_Nil))) dtb__261); B_dData_dPair.f_Pair_second = (((v_renameAsHead mc0) dtb__260) dtb__259) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 477 "Vuna/Compiler/Elab/Match.vuna"
let rec v_prepColumn = (fun (mc0 : bool) (mc1 : string) (mc2 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> (let nd_uscrut6 = dtb__262 in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__264; B_dData_dPair.f_Pair_second = dtb__265 } -> (match dtb__264 with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__262, (((v_prepColumn mc0) mc1) dtb__263)))
  | B_dData_dList.C_List__x58__x58_ (dtb__266, dtb__267) -> (let nd_uscrut14 = dtb__266 in (match nd_uscrut14 with
  | Frontend_dAst.C_Pat_PRecord (dtb__268, dtb__269, dtb__270) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__265 } else dtb__262), (((v_prepColumn mc0) mc1) dtb__263)))
  | Frontend_dAst.C_Pat_PStr (dtb__271, dtb__272) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__265 } else dtb__262), (((v_prepColumn mc0) mc1) dtb__263)))
  | Frontend_dAst.C_Pat_PInt (dtb__273, dtb__274) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__265 } else dtb__262), (((v_prepColumn mc0) mc1) dtb__263)))
  | Frontend_dAst.C_Pat_PCon (dtb__275, dtb__276, dtb__277) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__265 } else dtb__262), (((v_prepColumn mc0) mc1) dtb__263)))
  | Frontend_dAst.C_Pat_PWild (dtb__278) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__265 }, (((v_prepColumn mc0) mc1) dtb__263)))
  | Frontend_dAst.C_Pat_PAs (dtb__279, dtb__280, dtb__281) -> (B_dData_dList.C_List__x58__x58_ ((if mc0 then { B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = dtb__265 } else dtb__262), (((v_prepColumn mc0) mc1) dtb__263)))
  | Frontend_dAst.C_Pat_PVar (dtb__282, dtb__283) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__267; B_dData_dPair.f_Pair_second = (((v_renameExpr dtb__282) mc1) dtb__265) }, (((v_prepColumn mc0) mc1) dtb__263)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 494 "Vuna/Compiler/Elab/Match.vuna"
let v_prepVarColumn = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_prepColumn true) pos) clauses))

# 613 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorHeadSpan = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (let nd_uscrut6 = dtb__284 in (match nd_uscrut6 with
  | { B_dData_dPair.f_Pair_first = dtb__286; B_dData_dPair.f_Pair_second = dtb__287 } -> (match dtb__286 with
  | B_dData_dList.C_List_Nil -> (((v_ctorHeadSpan dtb__285) mc1) mc2)
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> (match dtb__288 with
  | Frontend_dAst.C_Pat_PCon (dtb__290, dtb__291, dtb__292) -> (if (dtb__290 = mc1) then (Frontend_dAst.v_nodeRefSpan dtb__292) else (((v_ctorHeadSpan dtb__285) mc1) mc2))
  | _ -> (((v_ctorHeadSpan dtb__285) mc1) mc2)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorSubPatCount = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (let nd_uscrut5 = dtb__293 in (match nd_uscrut5 with
  | { B_dData_dPair.f_Pair_first = dtb__295; B_dData_dPair.f_Pair_second = dtb__296 } -> (match dtb__295 with
  | B_dData_dList.C_List_Nil -> ((v_ctorSubPatCount dtb__294) mc1)
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> (match dtb__297 with
  | Frontend_dAst.C_Pat_PCon (dtb__299, dtb__300, dtb__301) -> (if (dtb__299 = mc1) then (B_dData_dList.v_length dtb__300) else ((v_ctorSubPatCount dtb__294) mc1))
  | _ -> ((v_ctorSubPatCount dtb__294) mc1)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 643 "Vuna/Compiler/Elab/Match.vuna"
let rec v_subNamesForGoGo = (fun (pos : string) (remaining : int) (n : int) (acc : string B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else ((((v_subNamesForGoGo pos) (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["_sc_"; pos; "_"; (string_of_int (n - remaining))]), acc)))))

# 640 "Vuna/Compiler/Elab/Match.vuna"
let v_subNamesForGo = (fun (pos : string) (i : int) (n : int) (acc : string B_dData_dList.t_List) -> ((((v_subNamesForGoGo pos) (n - i)) n) acc))

# 637 "Vuna/Compiler/Elab/Match.vuna"
let v_subNamesFor = (fun (pos : string) (n : int) -> ((((v_subNamesForGo pos) 0) n) B_dData_dList.C_List_Nil))

# 660 "Vuna/Compiler/Elab/Match.vuna"
let[@tail_mod_cons] rec v_addNameDistinct = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (if (dtb__302 = mc0) then (B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303)) else (B_dData_dList.C_List__x58__x58_ (dtb__302, ((v_addNameDistinct mc0) dtb__303))))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (mc0, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Elab/Match.vuna"
let rec v_column0Heads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__304 with
  | { B_dData_dPair.f_Pair_first = dtb__306; B_dData_dPair.f_Pair_second = dtb__307 } -> (match dtb__306 with
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> (match (v_stripAsPat dtb__308) with
  | Frontend_dAst.C_Pat_PCon (dtb__310, dtb__311, dtb__312) -> ((v_addNameDistinct dtb__310) (v_column0Heads dtb__305))
  | _ -> (v_column0Heads dtb__305)
)
  | B_dData_dList.C_List_Nil -> (v_column0Heads dtb__305)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Elab/Match.vuna"
let v_needsReachOracle = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if ((v_anyNeedsReachHead table) (v_column0Heads clauses)) then (v_anyCatchAllHead clauses) else false))

# 650 "Vuna/Compiler/Elab/Match.vuna"
let rec v_ctorHeads = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (let nd_uscrut4 = dtb__313 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__315; B_dData_dPair.f_Pair_second = dtb__316 } -> (match dtb__315 with
  | B_dData_dList.C_List_Nil -> (v_ctorHeads dtb__314)
  | B_dData_dList.C_List__x58__x58_ (dtb__317, dtb__318) -> (match dtb__317 with
  | Frontend_dAst.C_Pat_PCon (dtb__319, dtb__320, dtb__321) -> ((v_addNameDistinct dtb__319) (v_ctorHeads dtb__314))
  | _ -> (v_ctorHeads dtb__314)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Elab/Match.vuna"
let rec v_clausesForCtor = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc2 : string) (mc3 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__322, dtb__323) -> (let nd_uscrut7 = dtb__322 in (match nd_uscrut7 with
  | { B_dData_dPair.f_Pair_first = dtb__324; B_dData_dPair.f_Pair_second = dtb__325 } -> (match dtb__324 with
  | B_dData_dList.C_List_Nil -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)
  | B_dData_dList.C_List__x58__x58_ (dtb__326, dtb__327) -> (match dtb__326 with
  | Frontend_dAst.C_Pat_PCon (dtb__328, dtb__329, dtb__330) -> (if (dtb__328 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append dtb__329) dtb__327); B_dData_dPair.f_Pair_second = dtb__325 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__323))) else ((((v_clausesForCtor mc0) mc1) mc2) dtb__323))
  | Frontend_dAst.C_Pat_PVar (dtb__331, dtb__332) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append mc1) dtb__327); B_dData_dPair.f_Pair_second = (((v_renameExpr dtb__331) mc2) dtb__325) }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)))
  | Frontend_dAst.C_Pat_PWild (dtb__333) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append mc1) dtb__327); B_dData_dPair.f_Pair_second = dtb__325 }, ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)))
  | Frontend_dAst.C_Pat_PInt (dtb__334, dtb__335) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)
  | Frontend_dAst.C_Pat_PStr (dtb__336, dtb__337) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)
  | Frontend_dAst.C_Pat_PRecord (dtb__338, dtb__339, dtb__340) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)
  | Frontend_dAst.C_Pat_PAs (dtb__341, dtb__342, dtb__343) -> ((((v_clausesForCtor mc0) mc1) mc2) dtb__323)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 689 "Vuna/Compiler/Elab/Match.vuna"
let rec v_filterFallback = (fun (mc0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (let nd_uscrut4 = dtb__344 in (match nd_uscrut4 with
  | { B_dData_dPair.f_Pair_first = dtb__346; B_dData_dPair.f_Pair_second = dtb__347 } -> (match dtb__346 with
  | B_dData_dList.C_List_Nil -> (v_filterFallback dtb__345)
  | B_dData_dList.C_List__x58__x58_ (dtb__348, dtb__349) -> (if (v_isVarPatD dtb__348) then (B_dData_dList.C_List__x58__x58_ (dtb__344, (v_filterFallback dtb__345))) else (v_filterFallback dtb__345))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 708 "Vuna/Compiler/Elab/Match.vuna"
let v_prepFallbacks = (fun (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_prepColumn false) pos) clauses))

# 149 "Vuna/Compiler/Elab/Match.vuna"
let rec v_litAltExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else ((((((v_litAltExprGo table) clauses) pos) restParams) fb) fuel)))
# 153 "Vuna/Compiler/Elab/Match.vuna"
and v_litAltExprGo = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (let nd_uscrut6 = clauses in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__350, dtb__351) -> (match dtb__350 with
  | { B_dData_dPair.f_Pair_first = dtb__352; B_dData_dPair.f_Pair_second = dtb__353 } -> (match dtb__352 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dList.C_List__x58__x58_ (dtb__354, dtb__355) -> (let nd_uscrut17 = dtb__354 in (match nd_uscrut17 with
  | Frontend_dAst.C_Pat_PRecord (dtb__356, dtb__357, dtb__358) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__351) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__354) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__354), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354))))))))))
  | Frontend_dAst.C_Pat_PStr (dtb__359, dtb__360) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__351) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__354) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__354), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354))))))))))
  | Frontend_dAst.C_Pat_PInt (dtb__361, dtb__362) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__351) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__354) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__354), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354))))))))))
  | Frontend_dAst.C_Pat_PCon (dtb__363, dtb__364, dtb__365) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__351) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__354) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__354), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354))))))))))
  | Frontend_dAst.C_Pat_PWild (dtb__366) -> (((((v_buildColumnExpr table) (v_stripFirstCol clauses)) restParams) fb) (fuel - 1))
  | Frontend_dAst.C_Pat_PAs (dtb__367, dtb__368, dtb__369) -> ((Base_dCommon.v_bind ((((((v_litAltExprGo table) dtb__351) pos) restParams) fb) (fuel - 1))) (fun (restExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) (((v_litBranchClauses dtb__354) pos) clauses)) restParams) fb) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))), (B_dData_dList.C_List__x58__x58_ ((v_litPatExpr dtb__354), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354)))), bodyExpr, restExpr, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_patSpan dtb__354))))))))))
  | Frontend_dAst.C_Pat_PVar (dtb__370, dtb__371) -> (((((v_buildColumnExpr table) ((v_prepVarColumn pos) clauses)) restParams) fb) (fuel - 1))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_IntStringCaseNeedsFallback)
  | _ -> failwith "DT: impossible branch"
))))
# 227 "Vuna/Compiler/Elab/Match.vuna"
and v_buildColumnExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses0 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (params : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else (((((v_buildColumnExprPruned table) (v_pruneRows clauses0)) params) fb) fuel)))
# 234 "Vuna/Compiler/Elab/Match.vuna"
and v_buildColumnExprPruned = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (params : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else (if (v_allEmptyPats clauses) then (Base_dDiag.C_Check_OkC ((v_bodyOfFirst clauses))) else (if (v_allWildPats (v_firstPats clauses)) then (Base_dDiag.C_Check_OkC ((v_bodyOfFirst clauses))) else (match params with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dTc.v_tcErr0 fb) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dList.C_List__x58__x58_ (dtb__372, dtb__373) -> (if (v_hasAsHead clauses) then ((((((v_asColumn table) clauses) dtb__372) dtb__373) fb) fuel) else (if (v_allVarHeads clauses) then (((((v_buildColumnExpr table) ((v_prepVarColumn dtb__372) clauses)) dtb__373) fb) (fuel - 1)) else (if (v_allCtorHeads clauses) then ((((((v_ctorColumn table) clauses) dtb__372) dtb__373) fb) fuel) else (if (v_hasCtorHead clauses) then ((((((v_ctorColumn table) clauses) dtb__372) dtb__373) fb) fuel) else ((((((v_litAltExpr table) clauses) dtb__372) dtb__373) fb) (fuel - 1))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 260 "Vuna/Compiler/Elab/Match.vuna"
and v_asColumn = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fb : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_PatternFuel) B_dData_dVec.C_Vec_Nil))) else ((Base_dCommon.v_bind (((((v_buildColumnExpr table) ((B_dData_dList.v_map (v_asInnerClause pos)) clauses)) (B_dData_dList.C_List__x58__x58_ (pos, restParams))) fb) (fuel - 1))) (fun (e : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC (e))))))
# 293 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorColumn = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else ((Base_dCommon.v_bind ((((((v_ctorAltList table) clauses) pos) restParams) fbSp) (fuel - 1))) (fun (alts : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (let caseSp = (v_firstPatSpan clauses) in (match ((v_familyCoverVerdict table) (v_ctorHeads clauses)) with
  | Elab_dCoverage.C_CoverVerdict_CoverProved -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), alts, (Frontend_dAst.v_detachedNodeRef caseSp)))))
  | _ -> ((Base_dCommon.v_bind ((((((v_fallbackAltList table) pos) clauses) restParams) fbSp) (fuel - 1))) (fun (fbAlts : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (pos, (Frontend_dAst.v_detachedNodeRef caseSp))), ((B_dData_dList.v_append alts) fbAlts), (Frontend_dAst.v_detachedNodeRef caseSp)))))))
))))))
# 588 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorAltList = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (((((((v_ctorAltListGo table) clauses) (v_ctorHeads clauses)) pos) restParams) fbSp) fuel)))
# 595 "Vuna/Compiler/Elab/Match.vuna"
and v_ctorAltListGo = (fun (mc0 : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : string) (mc4 : string B_dData_dList.t_List) (mc5 : Base_dSource.t_Span) (mc6 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (if (mc6 <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (let subpatCount = ((v_ctorSubPatCount mc1) dtb__374) in (let freshSubs = ((v_subNamesFor mc3) subpatCount) in (let subParams = ((B_dData_dList.v_append freshSubs) mc4) in (let branchPats = ((B_dData_dList.v_map (fun (n : string) -> (Frontend_dAst.C_Pat_PVar (n, (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))))) freshSubs) in (let headSp = (((v_ctorHeadSpan mc1) dtb__374) mc5) in (let expanded = ((((v_clausesForCtor dtb__374) branchPats) mc3) mc1) in ((Base_dCommon.v_bind (((((v_buildColumnExpr mc0) expanded) subParams) mc5) (mc6 - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind (((((((v_ctorAltListGo mc0) mc1) dtb__375) mc3) mc4) mc5) (mc6 - 1))) (fun (tail : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (dtb__374, branchPats, (Frontend_dAst.v_detachedNodeRef headSp))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) }, tail)))))))))))))))
  | B_dData_dList.C_List_Nil -> (if (mc6 <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 699 "Vuna/Compiler/Elab/Match.vuna"
and v_fallbackAltList = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (pos : string) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (restParams : string B_dData_dList.t_List) (fbSp : Base_dSource.t_Span) (fuel : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "pattern matrix") else (match ((v_prepFallbacks pos) (v_filterFallback clauses)) with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | dtb__376 -> ((Base_dCommon.v_bind (((((v_buildColumnExpr table) dtb__376) restParams) fbSp) (fuel - 1))) (fun (bodyExpr : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))); Frontend_dAst.f_Alt_altBody = bodyExpr; Frontend_dAst.f_Alt_altRef = (Frontend_dAst.v_detachedNodeRef { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }) }, B_dData_dList.C_List_Nil))))))
)))

# 56 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToExprWith = (fun (reach : ((string, int) B_dData_dPair.t_Pair B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_FunctionNoClauses) B_dData_dVec.C_Vec_Nil)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__377) -> (if ((v_clauseArityTooMany dtb__377) clauses) then ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns) else ((Base_dCommon.v_bind (((v_checkReachableWith reach) table) clauses)) (fun (_u : bool) -> (let names = (v_paramNames dtb__377) in ((Base_dCommon.v_bind (((((v_buildColumnExpr table) clauses) names) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses)))) (fun (body : Frontend_dAst.t_Expr) -> (Base_dDiag.C_Check_OkC (((v_wrapLambdas names) body)))))))))
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_multiToExprWith B_dData_dMaybe.C_Maybe_Nothing) table) clauses))

# 104 "Vuna/Compiler/Elab/Match.vuna"
let v_multiToCaseExpr = (fun (table : (string, (bool, (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (clauses : (Frontend_dAst.t_Pat B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (name : string) -> (match (v_arityOf clauses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns)
  | B_dData_dMaybe.C_Maybe_Just (dtb__378) -> (if ((v_clauseArityTooMany dtb__378) clauses) then ((Base_dDiagnostics_dTc.v_tcErr0 (v_firstPatSpan clauses)) Base_dDiagnostics_dTc.C_TcErr_ClauseTooManyPatterns) else (((((v_buildColumnExpr table) clauses) (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil))) (v_firstPatSpan clauses)) (Elab_dCoverage.v_coverageFuelFor (v_matrixOf clauses))))
  | _ -> failwith "DT: impossible branch"
))
