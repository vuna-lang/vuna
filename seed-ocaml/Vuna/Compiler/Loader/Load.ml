open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }
and t_ResolvedProject = { f_ResolvedProject_rpWarnings : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List; f_ResolvedProject_rpDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_ResolvedProject_rpModules : Loader_dModules.t_Module B_dData_dList.t_List }
and t_MacroPrep = { f_MacroPrep_mpEnv : Loader_dMacro.t_MacroEnv; f_MacroPrep_mpModules : (string, Frontend_dAst.t_MacroDecl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }

# 68 "Vuna/Compiler/Loader/Load.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__0) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiagnostic.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let surface = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let errs = (B_dData_dTuple_dOps.v_secondOf dtb__1) in (match errs with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = parsed; B_dData_dTuple.f_Tuple2_t2_u1 = surface }))
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dState.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u22))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dState.C_ParseMode_PmStrict))

# 56 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 83 "Vuna/Compiler/Loader/Load.vuna"
let v_parseHeaderWithPath = (fun (dtb_u_u31 : string) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource dtb_u_u34) dtb_u_u35))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u34) dtb_u_u37))) in (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u39))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in (Obj.repr ((fun (dtb_u_u44 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u43))))
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Loader/Load.vuna"
let v_parseHeaderWithPath_u_udirect = (fun (nFs : string) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource path) src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u37))) in dtb_u_u39)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in dtb_u_u43)
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Loader/Load.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (let key = (B_dData_dTuple_dOps.v_firstOf dtb__8) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_dedupeFixitiesGo dtb__9) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__9) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__8), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 141 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 145 "Vuna/Compiler/Loader/Load.vuna"
let rec v_fixityClosureGo = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (names : string B_dData_dList.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = seen; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match names with
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = seen; B_dData_dTuple.f_Tuple2_t2_u1 = acc }
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match ((Loader_dModules.v_resolveModuleName modules) dtb__11) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__13) seen) then (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc) else (match ((Loader_dModules.v_findModule modules) dtb__13) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (let seen2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__13) true) seen) in (let inner = (((((v_fixityClosureGo (fuel - 1)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) (Loader_dModules.v_moduleAllImportsOf dtb__14))) seen2) acc) in (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) (B_dData_dTuple_dOps.v_firstOf inner)) (B_dData_dList.C_List__x58__x58_ (dtb__14, (B_dData_dTuple_dOps.v_secondOf inner))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 125 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))))

# 168 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dLoc.v_spanFile sp); ":"; (string_of_int (Base_dLoc.v_spanStartLine sp)); ":"; (string_of_int (Base_dLoc.v_spanStartCol sp))])))

# 95 "Vuna/Compiler/Loader/Load.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dTuple.f_Tuple2_t2_u1 = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dTuple.f_Tuple2_t2_u1 = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 114 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 119 "Vuna/Compiler/Loader/Load.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 176 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findOwnData = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (match dtb__15 with
  | Frontend_dAst.C_Decl_DData (dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> (if (dtb__17 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__20) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DRecord (dtb__27, dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> (if (dtb__27 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__27; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__27, B_dData_dList.C_List_Nil)) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DClass (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (if (dtb__34 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__37) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DAxiom (dtb__39, dtb__40, dtb__41) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DExtern (dtb__42, dtb__43, dtb__44, dtb__45) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DSig (dtb__46, dtb__47, dtb__48, dtb__49) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DFun (dtb__50, dtb__51, dtb__52, dtb__53) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DInstance (dtb__54, dtb__55, dtb__56, dtb__57) -> ((v_findOwnData mc0) dtb__16)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
  | Frontend_dAst.C_Decl_DFun (dtb__60, dtb__61, dtb__62, dtb__63) -> (if (dtb__60 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__59))
  | Frontend_dAst.C_Decl_DSig (dtb__64, dtb__65, dtb__66, dtb__67) -> (if (dtb__64 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__59))
  | Frontend_dAst.C_Decl_DAxiom (dtb__68, dtb__69, dtb__70) -> (if (dtb__68 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__59))
  | Frontend_dAst.C_Decl_DExtern (dtb__71, dtb__72, dtb__73, dtb__74) -> (if (dtb__71 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__59))
  | Frontend_dAst.C_Decl_DData (dtb__75, dtb__76, dtb__77, dtb__78, dtb__79, dtb__80, dtb__81, dtb__82, dtb__83, dtb__84) -> ((v_findOwnFn mc0) dtb__59)
  | Frontend_dAst.C_Decl_DRecord (dtb__85, dtb__86, dtb__87, dtb__88, dtb__89, dtb__90, dtb__91) -> ((v_findOwnFn mc0) dtb__59)
  | Frontend_dAst.C_Decl_DClass (dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> ((v_findOwnFn mc0) dtb__59)
  | Frontend_dAst.C_Decl_DInstance (dtb__97, dtb__98, dtb__99, dtb__100) -> ((v_findOwnFn mc0) dtb__59)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Loader/Load.vuna"
let rec v_kindEndsInType = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__101, dtb__102) -> (if (dtb__101 = "Type") then true else false)
  | Frontend_dAst.C_Expr_EApp (dtb__103, dtb__104, dtb__105) -> (match dtb__103 with
  | Frontend_dAst.C_Expr_EVar (dtb__106, dtb__107) -> (if (dtb__106 = "->") then (match dtb__104 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__111 with
  | B_dData_dList.C_List_Nil -> (v_kindEndsInType dtb__110)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EPi (dtb__112, dtb__113, dtb__114, dtb__115, dtb__116, dtb__117) -> (v_kindEndsInType dtb__116)
  | _ -> false
))

# 209 "Vuna/Compiler/Loader/Load.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__120, dtb__121, dtb__122) -> (if (dtb__120 = mc0) then (v_kindEndsInType dtb__121) else ((v_typeKindAxiom mc0) dtb__119))
  | _ -> ((v_typeKindAxiom mc0) dtb__119)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if ((Frontend_dAst.v_ctorName dtb__123) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__123))) else ((v_findCtorNamed mc0) dtb__124))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__127; Frontend_dAst.f_ClassMethod_classMethodType = dtb__128; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__129 } -> (if (dtb__127 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__127)) else ((v_findMethodNamed mc0) dtb__126))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | Frontend_dAst.C_Decl_DData (dtb__132, dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__135))) ((v_findOwnCtorNames mc0) dtb__131))
  | Frontend_dAst.C_Decl_DRecord (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146, dtb__147, dtb__148) -> (if (dtb__142 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__142 }, ((v_findOwnCtorNames mc0) dtb__131))) else ((v_findOwnCtorNames mc0) dtb__131))
  | Frontend_dAst.C_Decl_DClass (dtb__149, dtb__150, dtb__151, dtb__152, dtb__153) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__149; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc0))) dtb__152))) ((v_findOwnCtorNames mc0) dtb__131))
  | Frontend_dAst.C_Decl_DAxiom (dtb__154, dtb__155, dtb__156) -> ((v_findOwnCtorNames mc0) dtb__131)
  | Frontend_dAst.C_Decl_DExtern (dtb__157, dtb__158, dtb__159, dtb__160) -> ((v_findOwnCtorNames mc0) dtb__131)
  | Frontend_dAst.C_Decl_DSig (dtb__161, dtb__162, dtb__163, dtb__164) -> ((v_findOwnCtorNames mc0) dtb__131)
  | Frontend_dAst.C_Decl_DFun (dtb__165, dtb__166, dtb__167, dtb__168) -> ((v_findOwnCtorNames mc0) dtb__131)
  | Frontend_dAst.C_Decl_DInstance (dtb__169, dtb__170, dtb__171, dtb__172) -> ((v_findOwnCtorNames mc0) dtb__131)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__173; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__173); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__174)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__175; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__175); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__176)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vuna/Compiler/Loader/Load.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 277 "Vuna/Compiler/Loader/Load.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : string) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (match dtb__177 with
  | Frontend_dAst.C_Decl_DData (dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188) -> (if (dtb__179 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__179; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__179); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__179) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__182)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__189, dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195) -> (if (dtb__189 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__189; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__189); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__189) (B_dData_dList.C_List__x58__x58_ (dtb__189, B_dData_dList.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__189)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3))
  | Frontend_dAst.C_Decl_DClass (dtb__196, dtb__197, dtb__198, dtb__199, dtb__200) -> (if (dtb__196 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__196; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__196); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__196) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__199)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__201, dtb__202, dtb__203) -> ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3)
  | Frontend_dAst.C_Decl_DExtern (dtb__204, dtb__205, dtb__206, dtb__207) -> ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__208, dtb__209, dtb__210, dtb__211) -> ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__212, dtb__213, dtb__214, dtb__215) -> ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__216, dtb__217, dtb__218, dtb__219) -> ((((v_ownTypeEntries mc0) mc1) dtb__178) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (if (if (if ((dtb__220).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__220).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__220).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__220, ((v_ctorEntriesOfType mc0) dtb__221))) else ((v_ctorEntriesOfType mc0) dtb__221))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Compiler/Loader/Load.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Frontend_dAst.C_Decl_DRecord (dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (if (dtb__224 = mc0) then true else ((v_isRecordDecl mc0) dtb__223))
  | _ -> ((v_isRecordDecl mc0) dtb__223)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Loader/Load.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (let m = (Base_dLoc.v_prefixOfName target) in (let base = (Base_dLoc.v_lastSeg target) in (if (m = prefix) then ((v_isRecordDecl base) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> ((v_isRecordDecl base) (Loader_dModules.v_moduleDeclsOf dtb__231))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))

# 325 "Vuna/Compiler/Loader/Load.vuna"
let v_typeRefDominates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (match dtb__232 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__233; Loader_dModules.f_ExportRef_refTarget = dtb__234; Loader_dModules.f_ExportRef_refParent = dtb__235 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__236) -> (match dtb__236 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__237; Loader_dModules.f_ExportRef_refTarget = dtb__238; Loader_dModules.f_ExportRef_refParent = dtb__239 } -> (if (if (if (dtb__233 = "type") then (dtb__237 = "ctor") else false) then (dtb__234 = dtb__238) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__234) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Loader/Load.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (match dtb__240 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__241; Loader_dModules.f_ExportRef_refTarget = dtb__242; Loader_dModules.f_ExportRef_refParent = dtb__243 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__241; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__242; Loader_dModules.f_ExportEntry_parent = dtb__243 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedTypeRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__245; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__246 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__245); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 399 "Vuna/Compiler/Loader/Load.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__247, dtb__248) -> (match dtb__247 with
  | Frontend_dAst.C_Decl_DData (dtb__249, dtb__250, dtb__251, dtb__252, dtb__253, dtb__254, dtb__255, dtb__256, dtb__257, dtb__258) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__249) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__252)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__248))
  | Frontend_dAst.C_Decl_DRecord (dtb__259, dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265) -> (if (dtb__259 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__259) (B_dData_dList.C_List__x58__x58_ (dtb__259, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__248)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__248))
  | Frontend_dAst.C_Decl_DClass (dtb__266, dtb__267, dtb__268, dtb__269, dtb__270) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__266) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__269)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__248))
  | Frontend_dAst.C_Decl_DAxiom (dtb__271, dtb__272, dtb__273) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__248)
  | Frontend_dAst.C_Decl_DExtern (dtb__274, dtb__275, dtb__276, dtb__277) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__248)
  | Frontend_dAst.C_Decl_DSig (dtb__278, dtb__279, dtb__280, dtb__281) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__248)
  | Frontend_dAst.C_Decl_DFun (dtb__282, dtb__283, dtb__284, dtb__285) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__248)
  | Frontend_dAst.C_Decl_DInstance (dtb__286, dtb__287, dtb__288, dtb__289) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__248)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedValueRef2 = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingValueIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | B_dData_dList.C_List__x58__x58_ (dtb__290, dtb__291) -> (match dtb__291 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__290).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__290).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 370 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__294); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Loader/Load.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 448 "Vuna/Compiler/Loader/Load.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 452 "Vuna/Compiler/Loader/Load.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 468 "Vuna/Compiler/Loader/Load.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vuna/Compiler/Loader/Load.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dLoc.t_Span) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name) else (Base_dDiagnostic.C_Check_OkC (entries)))))))))

# 522 "Vuna/Compiler/Loader/Load.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> (if ((Frontend_dAst.v_importName dtb__297) = mc1) then true else ((v_hasImportOf dtb__298) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vuna/Compiler/Loader/Load.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__299 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__301, dtb__302, dtb__303) -> (if (if ((v_hasImportOf mc0) dtb__301) then true else ((v_hasImportOf mc2) dtb__301)) then (((v_namespaceImportsGo mc0) dtb__300) mc2) else (((v_namespaceImportsGo mc0) dtb__300) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__301; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__302; Frontend_dAst.f_Import_importRef = dtb__303 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__300) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vuna/Compiler/Loader/Load.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 135 "Vuna/Compiler/Loader/Load.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 534 "Vuna/Compiler/Loader/Load.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__305 with
  | B_dData_dList.C_List_Nil -> dtb__304
  | _ -> (String.concat "" [dtb__304; ", "; (v_joinCommaNames dtb__305)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__307 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__306))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 427 "Vuna/Compiler/Loader/Load.vuna"
let v_exportBare = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (B_dData_dBool.v_not (Base_dLoc.v_containsDot name)) then ((Base_dCheck.v_bind (((((v_ownOrImportedTypeRef tbl) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind (((((v_ownOrImportedValueRef tbl) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__308) -> (Base_dDiagnostic.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__310) -> (if (((((v_typeRefDominates tbl) decls) prefix) tr) vr) then (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((((((v_exportSelective tbl) prefix) m) (Base_dLoc.v_lastSeg name)) name) sp)))))

# 472 "Vuna/Compiler/Loader/Load.vuna"
let v_exportTypeAll = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (B_dData_dBool.v_not (Base_dLoc.v_containsDot name)) then (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (Base_dDiagnostic.C_Check_OkC (dtb__311))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let base = (Base_dLoc.v_lastSeg name) in (match ((Loader_dModules.v_findExportType es) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = base; Loader_dModules.f_ExportEntry_target = (dtb__312).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__312).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dResolve.v_rnAt2 sp) (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (base, m))) base) m)
  | _ -> failwith "DT: impossible branch"
))))))))

# 559 "Vuna/Compiler/Loader/Load.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 563 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (if (if ((dtb__313).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__313).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__314) else (B_dData_dList.C_List__x58__x58_ (dtb__313, ((v_filterExportMembers mc0) dtb__314))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Compiler/Loader/Load.vuna"
let v_exportItemEntries = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__315, dtb__316) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__315) (Frontend_dAst.v_nodeRefSpan dtb__316))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__317, dtb__318, dtb__319) -> ((Base_dCheck.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__317) (Frontend_dAst.v_nodeRefSpan dtb__319))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_filterExportMembers dtb__318) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__320, dtb__321) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__320) (Frontend_dAst.v_nodeRefSpan dtb__321))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__322, dtb__323, dtb__324) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__322)) (fun (m : string) -> (match dtb__323 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOfIn mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__325) -> (if (dtb__325 = dtb__322) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__322) m), B_dData_dList.C_List_Nil)))) else (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__322) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__325) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__326, dtb__327) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__326)) (fun (m : string) -> ((Loader_dModules.v_exportsOfIn mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Loader/Load.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 577 "Vuna/Compiler/Loader/Load.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (let key = (v_exportEntryKey dtb__328) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (((v_dedupeByFullKey dtb__329) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__329) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__328, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vuna/Compiler/Loader/Load.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 597 "Vuna/Compiler/Loader/Load.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> ((Base_dCheck.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__331)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__332)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vuna/Compiler/Loader/Load.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCheck.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 604 "Vuna/Compiler/Loader/Load.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> (match dtb__333 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__334; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__335; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__336; Frontend_dAst.f_ModDecl_modDeclExports = dtb__337; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__338; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__339; Frontend_dAst.f_ModDecl_modDeclRef = dtb__340 } -> (if (dtb__334 = mc0) then (Base_dDiagnostic.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)) else (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__340)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__334))) dtb__334))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__341, dtb__342) -> (match (dtb__341).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (B_dData_dList.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__341)), ((v_opaqueNamesOf mc0) dtb__342)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__342)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (B_dData_dList.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__341))), ((v_opaqueNamesOf mc0) dtb__342)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Loader/Load.vuna"
let v_abstractOpaquePrefix = ":"

# 623 "Vuna/Compiler/Loader/Load.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 633 "Vuna/Compiler/Loader/Load.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 637 "Vuna/Compiler/Loader/Load.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCheck.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 643 "Vuna/Compiler/Loader/Load.vuna"
let v_isEntryMainExport = (fun (e : Loader_dModules.t_ExportEntry) -> ((e).Loader_dModules.f_ExportEntry_public <> Loader_dModules.v_entryMainName))

# 663 "Vuna/Compiler/Loader/Load.vuna"
let v_replaceModule = (fun (new_ : Loader_dModules.t_Module) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ (new_, ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (B_dData_dBool.v_not ((Loader_dModules.v_moduleNameOf m) = (Loader_dModules.v_moduleNameOf new_))))) modules))))

# 680 "Vuna/Compiler/Loader/Load.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__343, dtb__344) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vuna/Compiler/Loader/Load.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__345, dtb__346, dtb__347) -> (match dtb__346 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__348) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__345, dtb__348, (Frontend_dAst.v_detachedNodeRef dtb__347)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__345, (Frontend_dAst.v_detachedNodeRef dtb__347)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__345, (Frontend_dAst.v_detachedNodeRef dtb__347)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__349, dtb__350) -> (Frontend_dAst.C_ExportItem_XBare (dtb__349, (Frontend_dAst.v_detachedNodeRef dtb__350)))
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Loader/Load.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (extraExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (extraReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (match dtb__351 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__352; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__353; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__354; Frontend_dAst.f_ModDecl_modDeclExports = dtb__355; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__356; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__357; Frontend_dAst.f_ModDecl_modDeclRef = dtb__358 } -> (if dtb__353 then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__358)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__359) -> (match dtb__359 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__360; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__361; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__362; Frontend_dAst.f_ModDecl_modDeclExports = dtb__363; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__364; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__365; Frontend_dAst.f_ModDecl_modDeclRef = dtb__366 } -> (if dtb__361 then (((((v_explicitExports modules) prefix) decls) imports) dtb__362) else (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 690 "Vuna/Compiler/Loader/Load.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dLoc.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 710 "Vuna/Compiler/Loader/Load.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__367, dtb__368) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__367) = mc1) then (dtb__367).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__368) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (match dtb__370 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsPackageGraph)) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousPrelude ((Base_dLoc.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))) (Base_dLoc.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u635 : string) (dtb_u_u638 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u639 : string) -> (Obj.repr ((fun (dtb_u_u644 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u647 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u635) dtb_u_u638) "Prelude") dtb_u_u639) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u644) in (let dtb_u_u648 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u647) in (let dtb_u_u650 = ((v_implicitPreludeDeps dtb_u_u639) ((B_dData_dList.v_filter (fun (dtb_u_u652 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u652))) <> dtb_u_u639))) dtb_u_u648)) in dtb_u_u650)))))))

# 715 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u647 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u648 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u647) in (let dtb_u_u650 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u652 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u652))) <> importerPkg))) dtb_u_u648)) in dtb_u_u650))))

# 699 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPrelude = (fun (dtb_u_u653 : string) (dtb_u_u656 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u657 : string) (dtb_u_u658 : string) (dtb_u_u659 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u656) dtb_u_u657)) then (let dtb_u_u661 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u662 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u661)))) else (if (dtb_u_u658 = "Prelude") then (let dtb_u_u664 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u665 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u664)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u659)) then (let dtb_u_u667 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u668 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u667)))) else (((v_implicitPreludeFrom dtb_u_u653) dtb_u_u656) dtb_u_u657)))))

# 699 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u661 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u661) else (if (currentName = "Prelude") then (let dtb_u_u664 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u664) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u667 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u667) else ((((v_implicitPreludeFrom_u_udirect nFs) roots) importerPkg) _u_ueffTok)))))

# 733 "Vuna/Compiler/Loader/Load.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCheck.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiagnostic.C_Check_OkC (project)))))

# 737 "Vuna/Compiler/Loader/Load.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 742 "Vuna/Compiler/Loader/Load.vuna"
let v_loaderFuel = 1048576

# 759 "Vuna/Compiler/Loader/Load.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 766 "Vuna/Compiler/Loader/Load.vuna"
let v_allowSelfAppOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) -> (if (Loader_dModules.v_isAppSourcePath label) then true else (if (Frontend_dPackages_dPkg.v_contextIsTest ctx) then (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> ((Frontend_dPackages_dPkg.v_isTestPathOf dtb__373) label)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false)))

# 777 "Vuna/Compiler/Loader/Load.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__374) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__374), B_dData_dList.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 820 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__375, ((v_nsTakeLocal (mc0 - 1)) dtb__376))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 811 "Vuna/Compiler/Loader/Load.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u689 : string) (dtb_u_u692 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u693 : string) (dtb_u_u694 : string B_dData_dList.t_List) (dtb_u_u695 : int) -> (if (dtb_u_u695 < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u698 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u697)))) else (Obj.repr ((fun (dtb_u_u703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u689) dtb_u_u692) (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694))) dtb_u_u693) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u703) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u695 })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect dtb_u_u689) dtb_u_u692) dtb_u_u693) dtb_u_u694) (dtb_u_u695 - 1)) dtb_u_u703))))))))
# 811 "Vuna/Compiler/Loader/Load.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u697) else (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 824 "Vuna/Compiler/Loader/Load.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380)) else ((v_nsDropLocal (mc0 - 1)) dtb__380))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 832 "Vuna/Compiler/Loader/Load.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u714 : string) (dtb_u_u717 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u718 : string) -> (match dtb_u_u717 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (Obj.repr ((fun (dtb_u_u725 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u714) ((Loader_dModules.v_modulePath dtb_u_u719) dtb_u_u718)) dtb_u_u725) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect dtb_u_u714) dtb_u_u720) dtb_u_u718) dtb_u_u725))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u733 = false in (Obj.repr ((fun (dtb_u_u734 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u733))))
  | _ -> failwith "DT: impossible branch"
))
# 832 "Vuna/Compiler/Loader/Load.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u719) mc1)) _u_ueffTok) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u720) mc1) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u733 = false in dtb_u_u733)
  | _ -> failwith "DT: impossible branch"
))

# 829 "Vuna/Compiler/Loader/Load.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 829 "Vuna/Compiler/Loader/Load.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 841 "Vuna/Compiler/Loader/Load.vuna"
let v_entryImportsItself = (fun (mc0 : t_RootSet) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (dtb__385 = (mc0).f_RootSet_rsEntryModule)
  | _ -> failwith "DT: impossible branch"
))

# 855 "Vuna/Compiler/Loader/Load.vuna"
let v_builtinContext = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (Frontend_dPackages_dPkg.v_contextForBuiltin (Frontend_dPackages_dPkg.v_contextAllRoots ctx)))

# 874 "Vuna/Compiler/Loader/Load.vuna"
let v_isBuiltinModuleName = (fun (name : string) -> (Builtin.v_isBuiltinModule name))

# 879 "Vuna/Compiler/Loader/Load.vuna"
let v_builtinFileExists = (fun (dtb_u_u746 : string) (dtb_u_u749 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u750 : string) -> (Obj.repr ((fun (dtb_u_u755 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u758 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u746) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u749)) dtb_u_u750) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u749)) Base_dLoc.v_spanEmpty) dtb_u_u755) in (match dtb_u_u758 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u759) -> (let dtb_u_u761 = true in dtb_u_u761)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u763) -> (let dtb_u_u765 = false in dtb_u_u765)
  | _ -> failwith "DT: impossible branch"
))))))

# 879 "Vuna/Compiler/Loader/Load.vuna"
let v_builtinFileExists_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (name : string) _u_ueffTok -> (let dtb_u_u758 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) name) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) Base_dLoc.v_spanEmpty) _u_ueffTok) in (match dtb_u_u758 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u759) -> (let dtb_u_u761 = true in dtb_u_u761)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u763) -> (let dtb_u_u765 = false in dtb_u_u765)
  | _ -> failwith "DT: impossible branch"
)))

# 916 "Vuna/Compiler/Loader/Load.vuna"
let rec v_mergeBuiltinResults = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List Base_dDiagnostic.t_Check B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__391, dtb__392) -> ((Base_dCheck.v_bind dtb__391) (fun (mods : Loader_dModules.t_Module B_dData_dList.t_List) -> (let modNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods) in ((v_mergeBuiltinResults ((B_dData_dList.v_append mods) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) modNames)))) mc0))) dtb__392))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1039 "Vuna/Compiler/Loader/Load.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 1062 "Vuna/Compiler/Loader/Load.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1050 "Vuna/Compiler/Loader/Load.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dLoc.t_Span) -> B_dData_dUnit.t_Unit Base_dDiagnostic.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> (match dtb__395 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__396; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__397; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__398; Frontend_dAst.f_ModDecl_modDeclExports = dtb__399; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__400; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__401; Frontend_dAst.f_ModDecl_modDeclRef = dtb__402 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__402)) else (if (dtb__396 <> mc1) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__402)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__396))) dtb__396) else (if (if (if (if (if dtb__397 then true else (v_notEmptyList dtb__398)) then true else (v_notEmptyList dtb__399)) then true else (v_notEmptyList dtb__400)) then true else (v_notEmptyList dtb__401)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__402)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 1074 "Vuna/Compiler/Loader/Load.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (if ((Base_dLoc.v_normalizePath entry) = (Base_dLoc.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__403))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__403) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__404) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__404))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 1091 "Vuna/Compiler/Loader/Load.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1097 "Vuna/Compiler/Loader/Load.vuna"
let v_preloadedImports = (fun (allowed : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (pkg : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (let isEntry = (fun (mc0 : Loader_dModules.t_Module) -> (if ((Loader_dModules.v_modulePackageOf mc0) = pkg) then ((Loader_dModules.v_moduleNameOf mc0) = Loader_dModules.v_entryModuleName) else false)) in (let entryNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter isEntry) preloaded)) in (let otherNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (B_dData_dBool.v_not (isEntry m)))) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__405) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__405))) otherNames)
  | _ -> failwith "DT: impossible branch"
) in (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append entryNames) visible)) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names)))))))

# 1117 "Vuna/Compiler/Loader/Load.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (Frontend_dPackages_dPkg.v_packageExports dtb__406)
  | _ -> failwith "DT: impossible branch"
))

# 1567 "Vuna/Compiler/Loader/Load.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) (mc3 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (let name = (Loader_dModules.v_moduleNameOf dtb__407) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__407) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__407)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__407).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__407)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls site) (dtb__407).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__408)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1564 "Vuna/Compiler/Loader/Load.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1611 "Vuna/Compiler/Loader/Load.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__409, dtb__410) -> (match dtb__409 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__411; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__412 } -> (if (dtb__411 = mc1) then dtb__412 else ((v_defsOfModule dtb__410) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1615 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__413, dtb__414) -> (if ((B_dData_dList.v_memName dtb__413) dtb__414) then (v_dedupeNameList dtb__414) else (B_dData_dList.C_List__x58__x58_ (dtb__413, (v_dedupeNameList dtb__414))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1601 "Vuna/Compiler/Loader/Load.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (own : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (B_dData_dList.C_List__x58__x58_ (own, (B_dData_dList.C_List__x58__x58_ (directDefs, (B_dData_dList.C_List__x58__x58_ (transitiveDefs, B_dData_dList.C_List_Nil))))))))))))

# 1590 "Vuna/Compiler/Loader/Load.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416) -> (let name = (Loader_dModules.v_moduleNameOf dtb__415) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416))) (Loader_dModules.v_moduleAllImportsOf dtb__415)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__416) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1587 "Vuna/Compiler/Loader/Load.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> (((v_buildModuleTablesGo defs) modules) B_dData_dList.C_List_Nil))

# 1547 "Vuna/Compiler/Loader/Load.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (entryImports : Frontend_dAst.t_Import B_dData_dList.t_List) (entryImplicit : Frontend_dAst.t_Import B_dData_dList.t_List) (entryFixes : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCheck.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1655 "Vuna/Compiler/Loader/Load.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__417, dtb__418) -> (match dtb__417 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__419; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__420 } -> (if (dtb__419 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__420)) else ((v_lookupModuleMacros dtb__418) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1685 "Vuna/Compiler/Loader/Load.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1697 "Vuna/Compiler/Loader/Load.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1691 "Vuna/Compiler/Loader/Load.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__421) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__421))
  | _ -> failwith "DT: impossible branch"
))

# 1741 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__422, dtb__423) -> (B_dData_dList.C_List__x58__x58_ ((dtb__422).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__423)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1716 "Vuna/Compiler/Loader/Load.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1722 "Vuna/Compiler/Loader/Load.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1756 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__424, dtb__425) -> (if (if (dtb__424 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__424)) then true else ((v_anyNameSuffixIn mc0) dtb__425))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1751 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__426, dtb__427) -> (if ((v_anyNameSuffixIn dtb__426) mc1) then true else ((v_anyOpDeclared dtb__427) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1777 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__428, dtb__429) -> (B_dData_dList.C_List__x58__x58_ ((dtb__428).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__429)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1766 "Vuna/Compiler/Loader/Load.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__430, dtb__431, dtb__432, dtb__433) -> (B_dData_dList.C_List__x58__x58_ (dtb__430, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__434, dtb__435, dtb__436, dtb__437) -> (B_dData_dList.C_List__x58__x58_ (dtb__434, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__438, dtb__439, dtb__440) -> (B_dData_dList.C_List__x58__x58_ (dtb__438, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__441, dtb__442, dtb__443, dtb__444) -> (B_dData_dList.C_List__x58__x58_ (dtb__441, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__445, dtb__446, dtb__447, dtb__448) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__449, dtb__450, dtb__451, dtb__452, dtb__453) -> (B_dData_dList.C_List__x58__x58_ (dtb__449, (v_classMethodNames dtb__452)))
  | Frontend_dAst.C_Decl_DRecord (dtb__454, dtb__455, dtb__456, dtb__457, dtb__458, dtb__459, dtb__460) -> (B_dData_dList.C_List__x58__x58_ (dtb__454, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__461, dtb__462, dtb__463, dtb__464, dtb__465, dtb__466, dtb__467, dtb__468, dtb__469, dtb__470) -> (B_dData_dList.C_List__x58__x58_ (dtb__461, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1762 "Vuna/Compiler/Loader/Load.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__471, dtb__472) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__471)) (v_definedNamesOf dtb__472))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1747 "Vuna/Compiler/Loader/Load.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1781 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__473, dtb__474) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__473) mc0) then true else ((v_anyNameIn mc0) dtb__474))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1737 "Vuna/Compiler/Loader/Load.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1790 "Vuna/Compiler/Loader/Load.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (dtb__475).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1796 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__476, dtb__477) -> (match dtb__476 with
  | Frontend_dAst.C_Decl_DInstance (dtb__478, dtb__479, dtb__480, dtb__481) -> true
  | _ -> (v_anyInstanceDecl dtb__477)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 646 "Vuna/Compiler/Loader/Load.vuna"
let v_entryModuleOfSource = (fun (pkg : string) (name : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicit : Frontend_dAst.t_Import B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) (surface : Frontend_dCst.t_FixityFacts) -> (match (v_withSelectors (sf).Frontend_dAst.f_SourceFile_sourceFileDecls) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__482) -> (Base_dDiagnostic.C_Check_ErrC (dtb__482))
  | Base_dDiagnostic.C_Check_OkC (dtb__483) -> (match (((((((v_computeExports modules) name) (sf).Frontend_dAst.f_SourceFile_sourceFileModDecl) imports) dtb__483) (sf).Frontend_dAst.f_SourceFile_sourceFileExports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__484) -> (Base_dDiagnostic.C_Check_ErrC (dtb__484))
  | Base_dDiagnostic.C_Check_OkC (dtb__485) -> (let exports = ((B_dData_dList.v_filter v_isEntryMainExport) dtb__485) in (Base_dDiagnostic.C_Check_OkC ({ Loader_dModules.f_Module_moduleNameOf = name; Loader_dModules.f_Module_modulePackageOf = pkg; Loader_dModules.f_Module_moduleImportsOf = imports; Loader_dModules.f_Module_moduleImplicitImportsOf = implicit; Loader_dModules.f_Module_moduleDeclsOf = dtb__483; Loader_dModules.f_Module_moduleExportsOf = exports; Loader_dModules.f_Module_moduleFixitiesOf = (sf).Frontend_dAst.f_SourceFile_sourceFileFixities; Loader_dModules.f_Module_moduleMacrosOf = (sf).Frontend_dAst.f_SourceFile_sourceFileMacros; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames imports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf name) (sf).Frontend_dAst.f_SourceFile_sourceFileOpacity); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf exports); Loader_dModules.f_Module_moduleFixFactsOf = surface; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb__483) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 797 "Vuna/Compiler/Loader/Load.vuna"
let rec v_loadAllCore = (fun (dtb_u_u990 : string) (dtb_u_u993 : int) (dtb_u_u994 : t_RootSet) (dtb_u_u995 : string) (dtb_u_u996 : bool) (dtb_u_u997 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u998 : string B_dData_dList.t_List) (dtb_u_u999 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u993 <= 0) then (let dtb_u_u1001 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u1002 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1001)))) else (match dtb_u_u999 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1004 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u997)) in (Obj.repr ((fun (dtb_u_u1005 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1004))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1006, dtb_u_u1007) -> (Obj.repr ((fun (dtb_u_u1012 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1015 = (((((((((v_loadModule_u_udirect dtb_u_u990) (dtb_u_u993 - 1)) dtb_u_u994) dtb_u_u995) dtb_u_u996) dtb_u_u997) dtb_u_u998) dtb_u_u1006) dtb_u_u1012) in (match dtb_u_u1015 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1020) -> (((((((((v_loadAllCore_u_udirect dtb_u_u990) (dtb_u_u993 - 1)) dtb_u_u994) dtb_u_u995) dtb_u_u996) dtb_u_u1020) dtb_u_u998) dtb_u_u1007) dtb_u_u1012)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 926 "Vuna/Compiler/Loader/Load.vuna"
and v_loadModule = (fun (dtb_u_u1021 : string) (dtb_u_u1024 : int) (dtb_u_u1025 : t_RootSet) (dtb_u_u1026 : string) (dtb_u_u1027 : bool) (dtb_u_u1028 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1029 : string B_dData_dList.t_List) (dtb_u_u1030 : Frontend_dAst.t_Import) -> (let dtb_u_u1031 = (Frontend_dAst.v_importName dtb_u_u1030) in (let dtb_u_u1032 = (((v_visibleRootsOf dtb_u_u1025) dtb_u_u1027) dtb_u_u1026) in (if (dtb_u_u1024 <= 0) then (let dtb_u_u1034 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u1035 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1034)))) else (if (if (if ((dtb_u_u1025).f_RootSet_rsEntryModule <> "") then (dtb_u_u1031 = (dtb_u_u1025).f_RootSet_rsEntryModule) else false) then (if (B_dData_dBool.v_not dtb_u_u1027) then true else ((v_entryImportsItself dtb_u_u1025) dtb_u_u1029)) else false) then (let dtb_u_u1037 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u1031))) dtb_u_u1031)) in (Obj.repr ((fun (dtb_u_u1038 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1037)))) else (if ((B_dData_dList.v_memName dtb_u_u1031) dtb_u_u1029) then (let dtb_u_u1040 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u1031) dtb_u_u1029)))) ((v_showCycle dtb_u_u1031) dtb_u_u1029))) in (Obj.repr ((fun (dtb_u_u1041 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1040)))) else (match ((Loader_dModules.v_findModule dtb_u_u1028) dtb_u_u1031) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1042) -> (Obj.repr ((fun (dtb_u_u1047 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1048 = Obj.obj ((if dtb_u_u1027 then (let dtb_u_u1051 = false in (Obj.repr ((fun (dtb_u_u1052 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1051)))) else (((v_appModuleExists dtb_u_u1021) dtb_u_u1025) dtb_u_u1031))) in (let dtb_u_u1053 = (dtb_u_u1048 dtb_u_u1047) in (if dtb_u_u1053 then (let dtb_u_u1055 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u1031, (Loader_dModules.v_joinRootDirs dtb_u_u1032)))) dtb_u_u1031) (Loader_dModules.v_joinRootDirs dtb_u_u1032))) in dtb_u_u1055) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u1032) dtb_u_u1026) dtb_u_u1042) then (let dtb_u_u1058 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1028)) in dtb_u_u1058) else (let dtb_u_u1061 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u1031, (Loader_dModules.v_modulePackageOf dtb_u_u1042)))) dtb_u_u1031) (Loader_dModules.v_modulePackageOf dtb_u_u1042))) in dtb_u_u1061))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u1031) then (Obj.repr ((fun (dtb_u_u1067 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1070 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u1021) dtb_u_u1032) dtb_u_u1031) dtb_u_u1026) (Frontend_dAst.v_importSpan dtb_u_u1030)) dtb_u_u1067) in (match dtb_u_u1070 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071) -> (match (dtb_u_u1030).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1073 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1073)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1075) -> (let dtb_u_u1076 = (Base_dLoc.v_splitOnDot dtb_u_u1031) in (let dtb_u_u1084 = ((((((v_pathPrefixOf_u_udirect dtb_u_u1021) dtb_u_u1032) dtb_u_u1026) dtb_u_u1076) ((B_dData_dList.v_length dtb_u_u1076) - 1)) dtb_u_u1067) in (let dtb_u_u1085 = dtb_u_u1084 in (match dtb_u_u1085 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1086) -> (match dtb_u_u1086 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1087; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1088 } -> (let dtb_u_u1096 = (((((((((v_loadModule_u_udirect dtb_u_u1021) (dtb_u_u1024 - 1)) dtb_u_u1025) dtb_u_u1026) dtb_u_u1027) dtb_u_u1028) dtb_u_u1029) { Frontend_dAst.f_Import_importName = dtb_u_u1087; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u1030)) }) dtb_u_u1067) in (match dtb_u_u1096 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1101) -> (match ((Loader_dModules.v_findModule dtb_u_u1101) dtb_u_u1087) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1103 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1103)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1105) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1101) dtb_u_u1087) ((v_nsDropLocal dtb_u_u1088) dtb_u_u1076)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1107 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1107)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1109) -> (((((((((v_loadModule_u_udirect dtb_u_u1021) (dtb_u_u1024 - 1)) dtb_u_u1025) dtb_u_u1026) dtb_u_u1027) dtb_u_u1101) dtb_u_u1029) { Frontend_dAst.f_Import_importName = dtb_u_u1109; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u1030)) }) dtb_u_u1067)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1111 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1111)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1113) -> (let dtb_u_u1114 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1113) in (let dtb_u_u1115 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1113) in (let dtb_u_u1116 = (Loader_dModules.v_isAppRoot dtb_u_u1115) in (let dtb_u_u1117 = (Loader_dModules.v_isEntryModulePath dtb_u_u1114) in (let dtb_u_u1118 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Load") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Load") ("parse-module=" ^ dtb_u_u1031)) else 0) in (let dtb_u_u1126 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1021) dtb_u_u1114) dtb_u_u1067) in (let dtb_u_u1134 = ((((v_parseFileWithPath_u_udirect dtb_u_u1021) dtb_u_u1114) dtb_u_u1126) dtb_u_u1067) in (match dtb_u_u1134 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1135) -> (let dtb_u_u1137 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1135)) in dtb_u_u1137)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1139) -> (let dtb_u_u1140 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1139) in (let dtb_u_u1141 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1139) in (let dtb_u_u1142 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1143 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1144 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1145 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1146 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1147 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1148 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1149 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1150 = ((v_namespaceImportsOf dtb_u_u1143) dtb_u_u1148) in (match (if dtb_u_u1117 then (((v_checkEntryHeader (fun (dtb_u_u1151 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1151)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1114))) dtb_u_u1114)))) dtb_u_u1031) dtb_u_u1142) else ((v_validateModuleHeader dtb_u_u1031) dtb_u_u1142)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1152) -> (let dtb_u_u1154 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1152)) in dtb_u_u1154)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1156) -> (match ((Loader_dModules.v_validateImports dtb_u_u1031) dtb_u_u1150) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1157) -> (let dtb_u_u1159 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1157)) in dtb_u_u1159)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1161) -> (let dtb_u_u1169 = ((((((v_implicitPrelude_u_udirect dtb_u_u1021) (((v_visibleRootsOf dtb_u_u1025) dtb_u_u1116) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1031) dtb_u_u1150) dtb_u_u1067) in (match dtb_u_u1169 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170) -> (let dtb_u_u1172 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170)) in dtb_u_u1172)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1174) -> (let dtb_u_u1182 = (((((((((v_loadAllCore_u_udirect dtb_u_u1021) (dtb_u_u1024 - 1)) dtb_u_u1025) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1116) dtb_u_u1028) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1031, dtb_u_u1029))) ((B_dData_dList.v_append dtb_u_u1150) dtb_u_u1174)) dtb_u_u1067) in (match dtb_u_u1182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183) -> (let dtb_u_u1185 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183)) in dtb_u_u1185)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1187) -> (let dtb_u_u1188 = ((Loader_dModules.v_normalizeImports dtb_u_u1187) dtb_u_u1150) in (match (v_withSelectors dtb_u_u1146) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189) -> (let dtb_u_u1191 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189)) in dtb_u_u1191)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1193) -> (match (((((((v_computeExports dtb_u_u1187) dtb_u_u1031) dtb_u_u1142) dtb_u_u1188) dtb_u_u1146) dtb_u_u1147) dtb_u_u1148) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194) -> (let dtb_u_u1196 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194)) in dtb_u_u1196)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1198) -> (let dtb_u_u1199 = dtb_u_u1144 in (let dtb_u_u1200 = (if dtb_u_u1117 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1198) else dtb_u_u1198) in (let dtb_u_u1202 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1031; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1188; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1174; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1193; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1200; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1199; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1145; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1188) dtb_u_u1142)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1188) dtb_u_u1148)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1031) dtb_u_u1149); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1200); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1141; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1193) }, dtb_u_u1187)))) in dtb_u_u1202)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
))))) else (let dtb_u_u1205 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u1031))) dtb_u_u1031)) in (Obj.repr ((fun (dtb_u_u1206 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1205)))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 797 "Vuna/Compiler/Loader/Load.vuna"
and v_loadAllCore_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1001 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u1001) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u1004 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u1004)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1006, dtb_u_u1007) -> (let dtb_u_u1015 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u1006) _u_ueffTok) in (match dtb_u_u1015 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1020) -> (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1020) stack) dtb_u_u1007) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 926 "Vuna/Compiler/Loader/Load.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u1031 = (Frontend_dAst.v_importName imp) in (let dtb_u_u1032 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u1034 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u1034) else (if (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u1031 = (rset).f_RootSet_rsEntryModule) else false) then (if (B_dData_dBool.v_not allowApp) then true else ((v_entryImportsItself rset) stack)) else false) then (let dtb_u_u1037 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u1031))) dtb_u_u1031)) in dtb_u_u1037) else (if ((B_dData_dList.v_memName dtb_u_u1031) stack) then (let dtb_u_u1040 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u1031) stack)))) ((v_showCycle dtb_u_u1031) stack))) in dtb_u_u1040) else (match ((Loader_dModules.v_findModule modules) dtb_u_u1031) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1042) -> (let dtb_u_u1048 = Obj.obj ((if allowApp then (let dtb_u_u1051 = false in (Obj.repr ((fun (dtb_u_u1052 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1051)))) else (((v_appModuleExists nFs) rset) dtb_u_u1031))) in (let dtb_u_u1053 = (dtb_u_u1048 _u_ueffTok) in (if dtb_u_u1053 then (let dtb_u_u1055 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u1031, (Loader_dModules.v_joinRootDirs dtb_u_u1032)))) dtb_u_u1031) (Loader_dModules.v_joinRootDirs dtb_u_u1032))) in dtb_u_u1055) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u1032) importerPkg) dtb_u_u1042) then (let dtb_u_u1058 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u1058) else (let dtb_u_u1061 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u1031, (Loader_dModules.v_modulePackageOf dtb_u_u1042)))) dtb_u_u1031) (Loader_dModules.v_modulePackageOf dtb_u_u1042))) in dtb_u_u1061)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u1031) then (let dtb_u_u1070 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u1032) dtb_u_u1031) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u1070 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1073 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1073)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1075) -> (let dtb_u_u1076 = (Base_dLoc.v_splitOnDot dtb_u_u1031) in (let dtb_u_u1084 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u1032) importerPkg) dtb_u_u1076) ((B_dData_dList.v_length dtb_u_u1076) - 1)) _u_ueffTok) in (let dtb_u_u1085 = dtb_u_u1084 in (match dtb_u_u1085 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1086) -> (match dtb_u_u1086 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1087; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1088 } -> (let dtb_u_u1096 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1087; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u1096 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1101) -> (match ((Loader_dModules.v_findModule dtb_u_u1101) dtb_u_u1087) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1103 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1103)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1105) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1101) dtb_u_u1087) ((v_nsDropLocal dtb_u_u1088) dtb_u_u1076)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1107 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1107)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1109) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1101) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1109; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1111 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1111)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1113) -> (let dtb_u_u1114 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1113) in (let dtb_u_u1115 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1113) in (let dtb_u_u1116 = (Loader_dModules.v_isAppRoot dtb_u_u1115) in (let dtb_u_u1117 = (Loader_dModules.v_isEntryModulePath dtb_u_u1114) in (let dtb_u_u1118 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Load") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Load") ("parse-module=" ^ dtb_u_u1031)) else 0) in (let dtb_u_u1126 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1114) _u_ueffTok) in (let dtb_u_u1134 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u1114) dtb_u_u1126) _u_ueffTok) in (match dtb_u_u1134 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1135) -> (let dtb_u_u1137 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1135)) in dtb_u_u1137)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1139) -> (let dtb_u_u1140 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1139) in (let dtb_u_u1141 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1139) in (let dtb_u_u1142 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1143 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1144 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1145 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1146 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1147 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1148 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1149 = (dtb_u_u1140).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1150 = ((v_namespaceImportsOf dtb_u_u1143) dtb_u_u1148) in (match (if dtb_u_u1117 then (((v_checkEntryHeader (fun (dtb_u_u1151 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1151)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1114))) dtb_u_u1114)))) dtb_u_u1031) dtb_u_u1142) else ((v_validateModuleHeader dtb_u_u1031) dtb_u_u1142)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1152) -> (let dtb_u_u1154 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1152)) in dtb_u_u1154)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1156) -> (match ((Loader_dModules.v_validateImports dtb_u_u1031) dtb_u_u1150) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1157) -> (let dtb_u_u1159 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1157)) in dtb_u_u1159)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1161) -> (let dtb_u_u1169 = ((((((v_implicitPrelude_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1116) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1031) dtb_u_u1150) _u_ueffTok) in (match dtb_u_u1169 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170) -> (let dtb_u_u1172 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170)) in dtb_u_u1172)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1174) -> (let dtb_u_u1182 = (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1116) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1031, stack))) ((B_dData_dList.v_append dtb_u_u1150) dtb_u_u1174)) _u_ueffTok) in (match dtb_u_u1182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183) -> (let dtb_u_u1185 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183)) in dtb_u_u1185)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1187) -> (let dtb_u_u1188 = ((Loader_dModules.v_normalizeImports dtb_u_u1187) dtb_u_u1150) in (match (v_withSelectors dtb_u_u1146) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189) -> (let dtb_u_u1191 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189)) in dtb_u_u1191)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1193) -> (match (((((((v_computeExports dtb_u_u1187) dtb_u_u1031) dtb_u_u1142) dtb_u_u1188) dtb_u_u1146) dtb_u_u1147) dtb_u_u1148) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194) -> (let dtb_u_u1196 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194)) in dtb_u_u1196)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1198) -> (let dtb_u_u1199 = dtb_u_u1144 in (let dtb_u_u1200 = (if dtb_u_u1117 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1198) else dtb_u_u1198) in (let dtb_u_u1202 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1031; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1188; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1174; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1193; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1200; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1199; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1145; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1188) dtb_u_u1142)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1188) dtb_u_u1148)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1031) dtb_u_u1149); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1200); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1141; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1193) }, dtb_u_u1187)))) in dtb_u_u1202)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1205 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u1031))) dtb_u_u1031)) in dtb_u_u1205))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1157 "Vuna/Compiler/Loader/Load.vuna"
let v_loadCleanEntryProject = (fun (dtb_u_u1207 : string) (dtb_u_u1210 : bool) (dtb_u_u1211 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1212 : string) (dtb_u_u1213 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1214 : Loader_dModules.t_Module) -> (let dtb_u_u1215 = (Loader_dModules.v_moduleNameOf dtb_u_u1214) in (let dtb_u_u1216 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1211) in (let dtb_u_u1217 = { (v_rootSetFor dtb_u_u1211) with f_RootSet_rsEntryModule = dtb_u_u1215 } in (let dtb_u_u1218 = (((v_preloadedImports (v_rootExportsOf dtb_u_u1211)) dtb_u_u1216) dtb_u_u1213) in (Obj.repr ((fun (dtb_u_u1223 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1226 = (((((((((v_loadAllCore_u_udirect dtb_u_u1207) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) true) dtb_u_u1213) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1215, B_dData_dList.C_List_Nil))) dtb_u_u1218) dtb_u_u1223) in (match dtb_u_u1226 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227) -> (let dtb_u_u1229 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227)) in dtb_u_u1229)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1231) -> (let dtb_u_u1237 = Obj.obj ((if dtb_u_u1210 then ((((((((v_loadAllCore dtb_u_u1207) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) false) dtb_u_u1231) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1211) dtb_u_u1212)) else (let dtb_u_u1240 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1231)) in (Obj.repr ((fun (dtb_u_u1241 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1240)))))) in (let dtb_u_u1242 = (dtb_u_u1237 dtb_u_u1223) in (let dtb_u_u1244 = (match dtb_u_u1242 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1247) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1211)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1247; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1216; Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1216) dtb_u_u1212); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1215; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1244)))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1157 "Vuna/Compiler/Loader/Load.vuna"
let v_loadCleanEntryProject_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) (entryM : Loader_dModules.t_Module) _u_ueffTok -> (let dtb_u_u1215 = (Loader_dModules.v_moduleNameOf entryM) in (let dtb_u_u1216 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1217 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1215 } in (let dtb_u_u1218 = (((v_preloadedImports (v_rootExportsOf ctx)) dtb_u_u1216) preloaded) in (let dtb_u_u1226 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) true) preloaded) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1215, B_dData_dList.C_List_Nil))) dtb_u_u1218) _u_ueffTok) in (match dtb_u_u1226 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227) -> (let dtb_u_u1229 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227)) in dtb_u_u1229)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1231) -> (let dtb_u_u1237 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) false) dtb_u_u1231) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1240 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1231)) in (Obj.repr ((fun (dtb_u_u1241 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1240)))))) in (let dtb_u_u1242 = (dtb_u_u1237 _u_ueffTok) in (let dtb_u_u1244 = (match dtb_u_u1242 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1247) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1247; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1216; Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1216) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1215; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1244)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1314 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo = (fun (dtb_u_u1248 : string) (dtb_u_u1251 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1252 : string) (dtb_u_u1253 : string) (dtb_u_u1254 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1259 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1262 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1248) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1252) dtb_u_u1253) dtb_u_u1259) in (match dtb_u_u1262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1268 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1267) in (let dtb_u_u1269 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1267) in (let dtb_u_u1270 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1271 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1272 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1273 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1274 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1275 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1252) in (let dtb_u_u1276 = { (v_rootSetFor dtb_u_u1251) with f_RootSet_rsEntryModule = dtb_u_u1275 } in (match (((v_checkEntryHeader (fun (dtb_u_u1277 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (dtb_u_u1252))) dtb_u_u1252))) dtb_u_u1275) dtb_u_u1270) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278) -> (let dtb_u_u1280 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278)) in dtb_u_u1280)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1282) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1271) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283) -> (let dtb_u_u1285 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283)) in dtb_u_u1285)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1287) -> (let dtb_u_u1295 = ((((((v_implicitPrelude_u_udirect dtb_u_u1248) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1251)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1275) dtb_u_u1271) dtb_u_u1259) in (match dtb_u_u1295 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296) -> (let dtb_u_u1298 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296)) in dtb_u_u1298)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1300) -> (if (dtb_u_u1275 = "") then (let dtb_u_u1308 = (((((((((v_loadAllCore_u_udirect dtb_u_u1248) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) ((v_allowSelfAppOf dtb_u_u1251) dtb_u_u1252)) dtb_u_u1254) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf dtb_u_u1251)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1254)))) dtb_u_u1259) in (let dtb_u_u1310 = (match dtb_u_u1308 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1313) -> (let dtb_u_u1314 = ((Loader_dModules.v_normalizeImports dtb_u_u1313) dtb_u_u1271) in (match (v_withSelectors dtb_u_u1274) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1316) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1251)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1316; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1314; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1300; Loader_dModules.f_Project_projectModules = dtb_u_u1313; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1272; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1273; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1252); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1310)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1275) dtb_u_u1254) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1319 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317)) in dtb_u_u1319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1321) -> (let dtb_u_u1329 = (((((((((v_loadAllCore_u_udirect dtb_u_u1248) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) ((v_allowSelfAppOf dtb_u_u1251) dtb_u_u1252)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1321, dtb_u_u1254))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1275, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf dtb_u_u1251)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1254)))) dtb_u_u1259) in (let dtb_u_u1331 = (match dtb_u_u1329 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1334) -> (let dtb_u_u1335 = ((Loader_dModules.v_normalizeImports dtb_u_u1334) dtb_u_u1271) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1275) dtb_u_u1334) dtb_u_u1335) dtb_u_u1300) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1337) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1251)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1337) dtb_u_u1334); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1252); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1331))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1314 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1262 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1268 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1267) in (let dtb_u_u1269 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1267) in (let dtb_u_u1270 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1271 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1272 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1273 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1274 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1275 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1276 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1275 } in (match (((v_checkEntryHeader (fun (dtb_u_u1277 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1275) dtb_u_u1270) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278) -> (let dtb_u_u1280 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278)) in dtb_u_u1280)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1282) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1271) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283) -> (let dtb_u_u1285 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283)) in dtb_u_u1285)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1287) -> (let dtb_u_u1295 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1275) dtb_u_u1271) _u_ueffTok) in (match dtb_u_u1295 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296) -> (let dtb_u_u1298 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296)) in dtb_u_u1298)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1300) -> (if (dtb_u_u1275 = "") then (let dtb_u_u1308 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1310 = (match dtb_u_u1308 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1313) -> (let dtb_u_u1314 = ((Loader_dModules.v_normalizeImports dtb_u_u1313) dtb_u_u1271) in (match (v_withSelectors dtb_u_u1274) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1316) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1316; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1314; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1300; Loader_dModules.f_Project_projectModules = dtb_u_u1313; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1272; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1273; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1310)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1275) preloaded) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1319 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317)) in dtb_u_u1319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1321) -> (let dtb_u_u1329 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1321, preloaded))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1275, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1331 = (match dtb_u_u1329 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1334) -> (let dtb_u_u1335 = ((Loader_dModules.v_normalizeImports dtb_u_u1334) dtb_u_u1271) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1275) dtb_u_u1334) dtb_u_u1335) dtb_u_u1300) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1337) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1337) dtb_u_u1334); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1331))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1392 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw = (fun (dtb_u_u1338 : string) (dtb_u_u1341 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1342 : bool) (dtb_u_u1343 : string) (dtb_u_u1344 : string) (dtb_u_u1345 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1343) then (((((v_loadProjectSourceWithPreloadedGo dtb_u_u1338) dtb_u_u1341) dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) else (Obj.repr ((fun (dtb_u_u1350 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1353 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1338) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1343) dtb_u_u1344) dtb_u_u1350) in (match dtb_u_u1353 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354) -> (let dtb_u_u1356 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354)) in dtb_u_u1356)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1358) -> (let dtb_u_u1359 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1358) in (let dtb_u_u1360 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1358) in (let dtb_u_u1361 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1362 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1363 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1364 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1365 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1366 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1367 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1368 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1369 = (v_rootSetFor dtb_u_u1341) in (let dtb_u_u1370 = dtb_u_u1361 in (match dtb_u_u1370 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1371) -> (match dtb_u_u1371 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1372; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1373; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1374; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1375; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1376; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1377; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1378 } -> (let dtb_u_u1379 = ((v_namespaceImportsOf dtb_u_u1362) dtb_u_u1367) in (match ((Loader_dModules.v_validateImports dtb_u_u1372) dtb_u_u1379) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380) -> (let dtb_u_u1382 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380)) in dtb_u_u1382)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1384) -> (let dtb_u_u1390 = Obj.obj ((if dtb_u_u1342 then (((((v_implicitPrelude dtb_u_u1338) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1341)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341)) dtb_u_u1372) dtb_u_u1379) else (let dtb_u_u1393 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1394 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1393)))))) in (let dtb_u_u1395 = (dtb_u_u1390 dtb_u_u1350) in (match dtb_u_u1395 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396) -> (let dtb_u_u1398 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396)) in dtb_u_u1398)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1400) -> (let dtb_u_u1408 = (((((((((v_loadAllCore_u_udirect dtb_u_u1338) v_loaderFuel) dtb_u_u1369) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341)) ((v_allowSelfAppOf dtb_u_u1341) dtb_u_u1343)) dtb_u_u1345) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1379) ((B_dData_dList.v_append dtb_u_u1400) (((v_preloadedImports (v_rootExportsOf dtb_u_u1341)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341)) dtb_u_u1345)))) dtb_u_u1350) in (match dtb_u_u1408 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409) -> (let dtb_u_u1411 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409)) in dtb_u_u1411)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1413) -> (let dtb_u_u1414 = ((Loader_dModules.v_normalizeImports dtb_u_u1413) dtb_u_u1379) in (match (v_withSelectors dtb_u_u1365) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415) -> (let dtb_u_u1417 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415)) in dtb_u_u1417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1419) -> (match (((((((v_computeExports dtb_u_u1413) dtb_u_u1372) dtb_u_u1361) dtb_u_u1414) dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420) -> (let dtb_u_u1422 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420)) in dtb_u_u1422)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1424) -> (let dtb_u_u1425 = dtb_u_u1363 in (let dtb_u_u1427 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1341)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1400; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1372; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1414; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1400; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1419; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1424; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1425; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1364; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1414) ((B_dData_dList.v_append dtb_u_u1374) dtb_u_u1367)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1372) dtb_u_u1368); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1424); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1360; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1419) }, dtb_u_u1413)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1427))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect dtb_u_u1338) dtb_u_u1341) dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) dtb_u_u1350)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1392 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (injectPrelude : bool) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1353 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1353 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354) -> (let dtb_u_u1356 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354)) in dtb_u_u1356)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1358) -> (let dtb_u_u1359 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1358) in (let dtb_u_u1360 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1358) in (let dtb_u_u1361 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1362 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1363 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1364 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1365 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1366 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1367 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1368 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1369 = (v_rootSetFor ctx) in (let dtb_u_u1370 = dtb_u_u1361 in (match dtb_u_u1370 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1371) -> (match dtb_u_u1371 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1372; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1373; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1374; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1375; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1376; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1377; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1378 } -> (let dtb_u_u1379 = ((v_namespaceImportsOf dtb_u_u1362) dtb_u_u1367) in (match ((Loader_dModules.v_validateImports dtb_u_u1372) dtb_u_u1379) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380) -> (let dtb_u_u1382 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380)) in dtb_u_u1382)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1384) -> (let dtb_u_u1390 = Obj.obj ((if injectPrelude then (((((v_implicitPrelude nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1372) dtb_u_u1379) else (let dtb_u_u1393 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1394 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1393)))))) in (let dtb_u_u1395 = (dtb_u_u1390 _u_ueffTok) in (match dtb_u_u1395 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396) -> (let dtb_u_u1398 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396)) in dtb_u_u1398)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1400) -> (let dtb_u_u1408 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1369) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1379) ((B_dData_dList.v_append dtb_u_u1400) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1408 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409) -> (let dtb_u_u1411 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409)) in dtb_u_u1411)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1413) -> (let dtb_u_u1414 = ((Loader_dModules.v_normalizeImports dtb_u_u1413) dtb_u_u1379) in (match (v_withSelectors dtb_u_u1365) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415) -> (let dtb_u_u1417 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415)) in dtb_u_u1417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1419) -> (match (((((((v_computeExports dtb_u_u1413) dtb_u_u1372) dtb_u_u1361) dtb_u_u1414) dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420) -> (let dtb_u_u1422 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420)) in dtb_u_u1422)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1424) -> (let dtb_u_u1425 = dtb_u_u1363 in (let dtb_u_u1427 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1400; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1372; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1414; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1400; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1419; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1424; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1425; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1364; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1414) ((B_dData_dList.v_append dtb_u_u1374) dtb_u_u1367)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1372) dtb_u_u1368); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1424); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1360; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1419) }, dtb_u_u1413)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1427))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 888 "Vuna/Compiler/Loader/Load.vuna"
let v_injectOne = (fun (dtb_u_u1429 : string) (dtb_u_u1432 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1433 : string) (dtb_u_u1434 : string) (dtb_u_u1435 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if ((B_dData_dList.v_memName dtb_u_u1433) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) dtb_u_u1435)) then (let dtb_u_u1437 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1435)) in (Obj.repr ((fun (dtb_u_u1438 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1437)))) else (Obj.repr ((fun (dtb_u_u1443 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1446 = ((((v_builtinFileExists_u_udirect dtb_u_u1429) dtb_u_u1432) dtb_u_u1433) dtb_u_u1443) in (if dtb_u_u1446 then (let dtb_u_u1448 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1435)) in dtb_u_u1448) else (let dtb_u_u1457 = (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect dtb_u_u1429) dtb_u_u1432) false) (String.concat "" ["@builtin/"; dtb_u_u1433; ".vuna"])) dtb_u_u1434) dtb_u_u1435) dtb_u_u1443) in (match dtb_u_u1457 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1458) -> (let dtb_u_u1460 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1435)) in dtb_u_u1460)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1462) -> (match ((Loader_dModules.v_findModule (dtb_u_u1462).Loader_dModules.f_Project_projectModules) dtb_u_u1433) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1464 = (Base_dDiagnostic.v_icInternal ("builtin module not found: " ^ dtb_u_u1433)) in dtb_u_u1464)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1466) -> (let dtb_u_u1467 = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) dtb_u_u1435) in (let dtb_u_u1468 = ((B_dData_dList.v_filter (fun (dtb_u_u1473 : Loader_dModules.t_Module) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb_u_u1473)) dtb_u_u1467)) then ((Loader_dModules.v_moduleNameOf dtb_u_u1473) <> dtb_u_u1433) else false))) (dtb_u_u1462).Loader_dModules.f_Project_projectModules) in (let dtb_u_u1470 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u1466, ((B_dData_dList.v_append dtb_u_u1468) ((B_dData_dList.v_filter (fun (dtb_u_u1472 : Loader_dModules.t_Module) -> ((Loader_dModules.v_moduleNameOf dtb_u_u1472) <> dtb_u_u1433))) dtb_u_u1435)))))) in dtb_u_u1470)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))

# 888 "Vuna/Compiler/Loader/Load.vuna"
let v_injectOne_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (name : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if ((B_dData_dList.v_memName name) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) preloaded)) then (let dtb_u_u1437 = (Base_dDiagnostic.C_Check_OkC (preloaded)) in dtb_u_u1437) else (let dtb_u_u1446 = ((((v_builtinFileExists_u_udirect nFs) ctx) name) _u_ueffTok) in (if dtb_u_u1446 then (let dtb_u_u1448 = (Base_dDiagnostic.C_Check_OkC (preloaded)) in dtb_u_u1448) else (let dtb_u_u1457 = (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) false) (String.concat "" ["@builtin/"; name; ".vuna"])) source) preloaded) _u_ueffTok) in (match dtb_u_u1457 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1458) -> (let dtb_u_u1460 = (Base_dDiagnostic.C_Check_OkC (preloaded)) in dtb_u_u1460)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1462) -> (match ((Loader_dModules.v_findModule (dtb_u_u1462).Loader_dModules.f_Project_projectModules) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1464 = (Base_dDiagnostic.v_icInternal ("builtin module not found: " ^ name)) in dtb_u_u1464)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1466) -> (let dtb_u_u1467 = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) preloaded) in (let dtb_u_u1468 = ((B_dData_dList.v_filter (fun (dtb_u_u1473 : Loader_dModules.t_Module) -> (if (B_dData_dBool.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb_u_u1473)) dtb_u_u1467)) then ((Loader_dModules.v_moduleNameOf dtb_u_u1473) <> name) else false))) (dtb_u_u1462).Loader_dModules.f_Project_projectModules) in (let dtb_u_u1470 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u1466, ((B_dData_dList.v_append dtb_u_u1468) ((B_dData_dList.v_filter (fun (dtb_u_u1472 : Loader_dModules.t_Module) -> ((Loader_dModules.v_moduleNameOf dtb_u_u1472) <> name))) preloaded)))))) in dtb_u_u1470)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 863 "Vuna/Compiler/Loader/Load.vuna"
let rec v_injectChain = (fun dtb_u_u1474 (dtb_u_u1477 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u1478 : Frontend_dPackages_dPkg.t_PackageContext) -> (match dtb_u_u1477 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u1479, dtb_u_u1480) -> (fun (dtb_u_u1481 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1486 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1489 = ((((((v_injectOne_u_udirect dtb_u_u1474) dtb_u_u1478) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1479)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1479)) dtb_u_u1481) dtb_u_u1486) in (match dtb_u_u1489 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1490) -> (let dtb_u_u1492 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1490)) in dtb_u_u1492)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1494) -> (((((v_injectChain_u_udirect dtb_u_u1474) dtb_u_u1480) dtb_u_u1478) dtb_u_u1494) dtb_u_u1486)
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (fun (dtb_u_u1495 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1497 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1495)) in (Obj.repr ((fun (dtb_u_u1498 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1497)))))
  | _ -> failwith "DT: impossible branch"
))
# 863 "Vuna/Compiler/Loader/Load.vuna"
and v_injectChain_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueffTok -> ((Obj.magic ((((v_injectChain _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3)) _u_ueffTok))

# 858 "Vuna/Compiler/Loader/Load.vuna"
let v_injectBuiltinModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> ((((v_injectChain nFs) Builtin.v_builtinModuleSources) (v_builtinContext ctx)) preloaded))

# 858 "Vuna/Compiler/Loader/Load.vuna"
let v_injectBuiltinModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (((((v_injectChain_u_udirect nFs) Builtin.v_builtinModuleSources) (v_builtinContext ctx)) preloaded) _u_ueffTok))

# 787 "Vuna/Compiler/Loader/Load.vuna"
let v_loadAll = (fun (dtb_u_u1504 : string) (dtb_u_u1507 : int) (dtb_u_u1508 : t_RootSet) (dtb_u_u1509 : string) (dtb_u_u1510 : bool) (dtb_u_u1511 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1512 : string B_dData_dList.t_List) (dtb_u_u1513 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1518 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1521 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1504) (Frontend_dPackages_dPkg.v_contextForBuiltin (dtb_u_u1508).f_RootSet_rootsEntry)) dtb_u_u1511) dtb_u_u1518) in (match dtb_u_u1521 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522) -> (let dtb_u_u1524 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522)) in dtb_u_u1524)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1526) -> (((((((((v_loadAllCore_u_udirect dtb_u_u1504) dtb_u_u1507) dtb_u_u1508) dtb_u_u1509) dtb_u_u1510) dtb_u_u1526) dtb_u_u1512) dtb_u_u1513) dtb_u_u1518)
  | _ -> failwith "DT: impossible branch"
))))))

# 787 "Vuna/Compiler/Loader/Load.vuna"
let v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1521 = ((((v_injectBuiltinModules_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextForBuiltin (rset).f_RootSet_rootsEntry)) modules) _u_ueffTok) in (match dtb_u_u1521 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522) -> (let dtb_u_u1524 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522)) in dtb_u_u1524)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1526) -> (((((((((v_loadAllCore_u_udirect nFs) fuel) rset) importerPkg) allowApp) dtb_u_u1526) stack) imports) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1127 "Vuna/Compiler/Loader/Load.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1527 : string) (dtb_u_u1530 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1531 : t_RootSet) (dtb_u_u1532 : string) (dtb_u_u1533 : bool) (dtb_u_u1534 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1535 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1536 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1537 : bool) -> (Obj.repr ((fun (dtb_u_u1542 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1545 = (((((((((v_loadAll_u_udirect dtb_u_u1527) v_loaderFuel) dtb_u_u1531) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1530)) dtb_u_u1533) dtb_u_u1534) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1535) ((B_dData_dList.v_append dtb_u_u1536) (((v_preloadedImports (v_rootExportsOf dtb_u_u1530)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1530)) dtb_u_u1534)))) dtb_u_u1542) in (match dtb_u_u1545 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1546) -> (let dtb_u_u1548 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1546)) in dtb_u_u1548)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1550) -> (if dtb_u_u1537 then (((((((((v_loadAllCore_u_udirect dtb_u_u1527) v_loaderFuel) dtb_u_u1531) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1530)) false) dtb_u_u1550) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1530) dtb_u_u1532)) dtb_u_u1542) else (let dtb_u_u1552 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1550)) in dtb_u_u1552))
  | _ -> failwith "DT: impossible branch"
))))))

# 1127 "Vuna/Compiler/Loader/Load.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicit : Frontend_dAst.t_Import B_dData_dList.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1545 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1545 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1546) -> (let dtb_u_u1548 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1546)) in dtb_u_u1548)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1550) -> (if includeExports then (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1550) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1552 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1550)) in dtb_u_u1552))
  | _ -> failwith "DT: impossible branch"
)))

# 1198 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectFromEntrySource = (fun (dtb_u_u1554 : string) (dtb_u_u1557 : bool) (dtb_u_u1558 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1559 : string) (dtb_u_u1560 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1565 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1568 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1554) dtb_u_u1559) dtb_u_u1565) in (if dtb_u_u1568 then (let dtb_u_u1576 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1554) dtb_u_u1559) dtb_u_u1565) in (let dtb_u_u1584 = ((((v_parseFileWithPath_u_udirect dtb_u_u1554) dtb_u_u1559) dtb_u_u1576) dtb_u_u1565) in (match dtb_u_u1584 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585) -> (let dtb_u_u1587 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585)) in dtb_u_u1587)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1589) -> (let dtb_u_u1590 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1589) in (let dtb_u_u1591 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1589) in (let dtb_u_u1592 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1593 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1594 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1595 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1596 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1597 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1559) in (let dtb_u_u1598 = { (v_rootSetFor dtb_u_u1558) with f_RootSet_rsEntryModule = dtb_u_u1597 } in (match (((v_checkEntryHeader (fun (dtb_u_u1599 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1599)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1559))) dtb_u_u1559)))) dtb_u_u1597) dtb_u_u1592) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1600) -> (let dtb_u_u1602 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1600)) in dtb_u_u1602)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1604) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1593) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1605) -> (let dtb_u_u1607 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1605)) in dtb_u_u1607)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1609) -> (let dtb_u_u1617 = ((((((v_implicitPrelude_u_udirect dtb_u_u1554) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1558)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) dtb_u_u1597) dtb_u_u1593) dtb_u_u1565) in (match dtb_u_u1617 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1618) -> (let dtb_u_u1620 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1618)) in dtb_u_u1620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1622) -> (if (dtb_u_u1597 = "") then (let dtb_u_u1630 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1554) dtb_u_u1558) dtb_u_u1598) dtb_u_u1559) ((v_allowSelfAppOf dtb_u_u1558) dtb_u_u1559)) dtb_u_u1560) dtb_u_u1593) dtb_u_u1622) dtb_u_u1557) dtb_u_u1565) in (let dtb_u_u1632 = (match dtb_u_u1630 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1634) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1634))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1635) -> (let dtb_u_u1636 = ((Loader_dModules.v_normalizeImports dtb_u_u1635) dtb_u_u1593) in (match (v_withSelectors dtb_u_u1596) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1638) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1558)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1638; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1636; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1622; Loader_dModules.f_Project_projectModules = dtb_u_u1635; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1594; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1595; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) dtb_u_u1559); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1597; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1591 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1632)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) dtb_u_u1597) dtb_u_u1560) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u1590) dtb_u_u1591) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1639) -> (let dtb_u_u1641 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1639)) in dtb_u_u1641)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1643) -> (let dtb_u_u1651 = (((((((((v_loadAllCore_u_udirect dtb_u_u1554) v_loaderFuel) dtb_u_u1598) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) ((v_allowSelfAppOf dtb_u_u1558) dtb_u_u1559)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1643, dtb_u_u1560))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1597, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1593) ((B_dData_dList.v_append dtb_u_u1622) (((v_preloadedImports (v_rootExportsOf dtb_u_u1558)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) dtb_u_u1560)))) dtb_u_u1565) in (match dtb_u_u1651 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1652) -> (let dtb_u_u1654 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1652)) in dtb_u_u1654)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1656) -> (let dtb_u_u1662 = Obj.obj ((if dtb_u_u1557 then ((((((((v_loadAllCore dtb_u_u1554) v_loaderFuel) dtb_u_u1598) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) false) dtb_u_u1656) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1558) dtb_u_u1559)) else (let dtb_u_u1665 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1656)) in (Obj.repr ((fun (dtb_u_u1666 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1665)))))) in (let dtb_u_u1667 = (dtb_u_u1662 dtb_u_u1565) in (match dtb_u_u1667 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1668) -> (let dtb_u_u1670 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1668)) in dtb_u_u1670)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1672) -> (let dtb_u_u1673 = ((Loader_dModules.v_normalizeImports dtb_u_u1672) dtb_u_u1593) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) dtb_u_u1597) dtb_u_u1672) dtb_u_u1673) dtb_u_u1622) dtb_u_u1590) dtb_u_u1591) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674) -> (let dtb_u_u1676 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674)) in dtb_u_u1676)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1678) -> (let dtb_u_u1680 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1558)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1678) dtb_u_u1672); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1558)) dtb_u_u1559); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1597; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1591 }) in dtb_u_u1680)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1683 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (dtb_u_u1559))) dtb_u_u1559) in dtb_u_u1683)))))))

# 1198 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectFromEntrySource_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1568 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1568 then (let dtb_u_u1576 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1584 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1576) _u_ueffTok) in (match dtb_u_u1584 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585) -> (let dtb_u_u1587 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585)) in dtb_u_u1587)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1589) -> (let dtb_u_u1590 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1589) in (let dtb_u_u1591 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1589) in (let dtb_u_u1592 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1593 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1594 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1595 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1596 = (dtb_u_u1590).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1597 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1598 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1597 } in (match (((v_checkEntryHeader (fun (dtb_u_u1599 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1599)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1597) dtb_u_u1592) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1600) -> (let dtb_u_u1602 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1600)) in dtb_u_u1602)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1604) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1593) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1605) -> (let dtb_u_u1607 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1605)) in dtb_u_u1607)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1609) -> (let dtb_u_u1617 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1597) dtb_u_u1593) _u_ueffTok) in (match dtb_u_u1617 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1618) -> (let dtb_u_u1620 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1618)) in dtb_u_u1620)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1622) -> (if (dtb_u_u1597 = "") then (let dtb_u_u1630 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1598) entry) ((v_allowSelfAppOf ctx) entry)) preloaded) dtb_u_u1593) dtb_u_u1622) includeExports) _u_ueffTok) in (let dtb_u_u1632 = (match dtb_u_u1630 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1634) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1634))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1635) -> (let dtb_u_u1636 = ((Loader_dModules.v_normalizeImports dtb_u_u1635) dtb_u_u1593) in (match (v_withSelectors dtb_u_u1596) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1638) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1638; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1636; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1622; Loader_dModules.f_Project_projectModules = dtb_u_u1635; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1594; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1595; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1597; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1591 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1632)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1597) preloaded) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u1590) dtb_u_u1591) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1639) -> (let dtb_u_u1641 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1639)) in dtb_u_u1641)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1643) -> (let dtb_u_u1651 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1598) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) entry)) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1643, preloaded))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u1597, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1593) ((B_dData_dList.v_append dtb_u_u1622) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1651 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1652) -> (let dtb_u_u1654 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1652)) in dtb_u_u1654)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1656) -> (let dtb_u_u1662 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1598) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1656) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1665 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1656)) in (Obj.repr ((fun (dtb_u_u1666 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1665)))))) in (let dtb_u_u1667 = (dtb_u_u1662 _u_ueffTok) in (match dtb_u_u1667 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1668) -> (let dtb_u_u1670 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1668)) in dtb_u_u1670)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1672) -> (let dtb_u_u1673 = ((Loader_dModules.v_normalizeImports dtb_u_u1672) dtb_u_u1593) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1597) dtb_u_u1672) dtb_u_u1673) dtb_u_u1622) dtb_u_u1590) dtb_u_u1591) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674) -> (let dtb_u_u1676 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674)) in dtb_u_u1676)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1678) -> (let dtb_u_u1680 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1678) dtb_u_u1672); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1597; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1591 }) in dtb_u_u1680)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1683 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (entry))) entry) in dtb_u_u1683))))

# 1186 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (let entryModule = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (entryModule = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) entryModule)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__648) -> (if ((Loader_dModules.v_modulePackageOf dtb__648) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then ((((((v_loadCleanEntryProject nFs) includeExports) ctx) entry) preloaded) dtb__648) else (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded)
  | _ -> failwith "DT: impossible branch"
)))

# 1186 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1692 = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (dtb_u_u1692 = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) dtb_u_u1692)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1693) -> (if ((Loader_dModules.v_modulePackageOf dtb_u_u1693) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then (((((((v_loadCleanEntryProject_u_udirect nFs) includeExports) ctx) entry) preloaded) dtb_u_u1693) _u_ueffTok) else ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1177 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode = (fun (dtb_u_u1694 : string) (dtb_u_u1697 : bool) (dtb_u_u1698 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1699 : string) (dtb_u_u1700 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1705 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1708 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1694) dtb_u_u1698) dtb_u_u1700) dtb_u_u1705) in (match dtb_u_u1708 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1709) -> (let dtb_u_u1711 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1709)) in dtb_u_u1711)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1713) -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect dtb_u_u1694) dtb_u_u1697) dtb_u_u1698) dtb_u_u1699) dtb_u_u1713) dtb_u_u1705)
  | _ -> failwith "DT: impossible branch"
))))))

# 1177 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1708 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1708 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1709) -> (let dtb_u_u1711 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1709)) in dtb_u_u1711)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1713) -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect nFs) includeExports) ctx) entry) dtb_u_u1713) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1147 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1147 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 1033 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 1033 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1151 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1151 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1278 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo = (fun (dtb_u_u1731 : string) (dtb_u_u1734 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1735 : string B_dData_dList.t_List) (dtb_u_u1736 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1737 = ((B_dData_dList.v_map (fun (dtb_u_u1752 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1752; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1735) in (let dtb_u_u1738 = (v_rootSetFor dtb_u_u1734) in (Obj.repr ((fun (dtb_u_u1743 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1746 = (((((((((v_loadAll_u_udirect dtb_u_u1731) v_loaderFuel) dtb_u_u1738) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1734)) (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1734)) dtb_u_u1736) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1737) (((v_preloadedImports (v_rootExportsOf dtb_u_u1734)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1734)) dtb_u_u1736))) dtb_u_u1743) in (let dtb_u_u1748 = (match dtb_u_u1746 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1750) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1750))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1751) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1734)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1751; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1734); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1734); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1748))))))))

# 1278 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1737 = ((B_dData_dList.v_map (fun (dtb_u_u1752 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1752; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1738 = (v_rootSetFor ctx) in (let dtb_u_u1746 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1738) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextIsTest ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1737) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1748 = (match dtb_u_u1746 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1750) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1750))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1751) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1751; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1748)))))

# 1269 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1753 : string) (dtb_u_u1756 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1757 : string B_dData_dList.t_List) (dtb_u_u1758 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1763 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1766 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1753) dtb_u_u1756) dtb_u_u1758) dtb_u_u1763) in (match dtb_u_u1766 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1767) -> (let dtb_u_u1769 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1767)) in dtb_u_u1769)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1771) -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect dtb_u_u1753) dtb_u_u1756) dtb_u_u1757) dtb_u_u1771) dtb_u_u1763)
  | _ -> failwith "DT: impossible branch"
))))))

# 1269 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1766 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1766 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1767) -> (let dtb_u_u1769 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1767)) in dtb_u_u1769)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1771) -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect nFs) ctx) names) dtb_u_u1771) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1266 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 1266 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1305 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1777 : string) (dtb_u_u1780 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1781 : string) (dtb_u_u1782 : string) (dtb_u_u1783 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1788 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1791 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1777) dtb_u_u1780) dtb_u_u1783) dtb_u_u1788) in (match dtb_u_u1791 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1792) -> (let dtb_u_u1794 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1792)) in dtb_u_u1794)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1796) -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect dtb_u_u1777) dtb_u_u1780) dtb_u_u1781) dtb_u_u1782) dtb_u_u1796) dtb_u_u1788)
  | _ -> failwith "DT: impossible branch"
))))))

# 1305 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1791 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1791 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1792) -> (let dtb_u_u1794 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1792)) in dtb_u_u1794)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1796) -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) dtb_u_u1796) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1301 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1301 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1383 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1803 : string) (dtb_u_u1806 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1807 : string) (dtb_u_u1808 : string) (dtb_u_u1809 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1814 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1817 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1803) dtb_u_u1806) dtb_u_u1809) dtb_u_u1814) in (match dtb_u_u1817 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1818) -> (let dtb_u_u1820 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1818)) in dtb_u_u1820)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1822) -> (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect dtb_u_u1803) dtb_u_u1806) true) dtb_u_u1807) dtb_u_u1808) dtb_u_u1822) dtb_u_u1814)
  | _ -> failwith "DT: impossible branch"
))))))

# 1383 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1817 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1817 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1818) -> (let dtb_u_u1820 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1818)) in dtb_u_u1820)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1822) -> (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) true) label) source) dtb_u_u1822) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1379 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1379 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1467 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1829 : string) (dtb_u_u1832 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1833 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1834 : string) (dtb_u_u1835 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1835 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1836; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1837; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1838; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1839; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1840; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1841; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1842; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1843 } -> (let dtb_u_u1844 = ((v_namespaceImportsOf dtb_u_u1837) dtb_u_u1842) in (let dtb_u_u1845 = (let dtb_u_u1880 = dtb_u_u1836 in (match dtb_u_u1880 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1881) -> (match dtb_u_u1881 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1882; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1883; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1884; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1885; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1886; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1887; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1888 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1882; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1882 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1834; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1846 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1845) in (let dtb_u_u1847 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1845) in (let dtb_u_u1848 = (v_rootSetFor dtb_u_u1832) in (match ((Loader_dModules.v_validateImports dtb_u_u1846) dtb_u_u1844) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1849) -> (let dtb_u_u1851 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1849)) in (Obj.repr ((fun (dtb_u_u1852 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1851))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1853) -> (Obj.repr ((fun (dtb_u_u1858 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1861 = ((((((v_implicitPrelude_u_udirect dtb_u_u1829) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1832)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1832)) dtb_u_u1847) dtb_u_u1844) dtb_u_u1858) in (match dtb_u_u1861 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1862) -> (let dtb_u_u1864 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1862)) in dtb_u_u1864)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1866) -> (let dtb_u_u1874 = (((((((((v_loadAll_u_udirect dtb_u_u1829) v_loaderFuel) dtb_u_u1848) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1832)) ((v_allowSelfAppOf dtb_u_u1832) dtb_u_u1834)) dtb_u_u1833) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1844) dtb_u_u1866)) dtb_u_u1858) in (let dtb_u_u1876 = (match dtb_u_u1874 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1878) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1878))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1879) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1879; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1879) ((B_dData_dList.v_append dtb_u_u1844) dtb_u_u1866)) dtb_u_u1838) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1876))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1467 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1836; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1837; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1838; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1839; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1840; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1841; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1842; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1843 } -> (let dtb_u_u1844 = ((v_namespaceImportsOf dtb_u_u1837) dtb_u_u1842) in (let dtb_u_u1845 = (let dtb_u_u1880 = dtb_u_u1836 in (match dtb_u_u1880 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1881) -> (match dtb_u_u1881 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1882; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1883; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1884; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1885; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1886; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1887; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1888 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1882; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1882 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1846 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1845) in (let dtb_u_u1847 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1845) in (let dtb_u_u1848 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1846) dtb_u_u1844) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1849) -> (let dtb_u_u1851 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1849)) in dtb_u_u1851)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1853) -> (let dtb_u_u1861 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1847) dtb_u_u1844) _u_ueffTok) in (match dtb_u_u1861 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1862) -> (let dtb_u_u1864 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1862)) in dtb_u_u1864)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1866) -> (let dtb_u_u1874 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1848) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) ((v_allowSelfAppOf mc0) mc2)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1844) dtb_u_u1866)) _u_ueffTok) in (let dtb_u_u1876 = (match dtb_u_u1874 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1878) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1878))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1879) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1879; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1879) ((B_dData_dList.v_append dtb_u_u1844) dtb_u_u1866)) dtb_u_u1838) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1876))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1455 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1889 : string) (dtb_u_u1892 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1893 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1894 : string) (dtb_u_u1895 : string) -> (Obj.repr ((fun (dtb_u_u1900 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1903 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1889) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1894) dtb_u_u1895) dtb_u_u1900) in (match dtb_u_u1903 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1904) -> (let dtb_u_u1906 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1904)) in dtb_u_u1906)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1908) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1889) dtb_u_u1892) dtb_u_u1893) dtb_u_u1894) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1908)) dtb_u_u1900)
  | _ -> failwith "DT: impossible branch"
))))))

# 1455 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1903 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1903 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1904) -> (let dtb_u_u1906 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1904)) in dtb_u_u1906)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1908) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1908)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1497 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1909 : string) (dtb_u_u1912 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1913 : string) (dtb_u_u1914 : string) -> (Obj.repr ((fun (dtb_u_u1919 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1922 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1909) dtb_u_u1912) B_dData_dList.C_List_Nil) dtb_u_u1913) dtb_u_u1914) dtb_u_u1919) in (let dtb_u_u1924 = (match dtb_u_u1922 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1926) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1926))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1927) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1927)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1924))))))

# 1497 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1922 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1924 = (match dtb_u_u1922 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1926) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1926))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1927) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1927)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1924)))

# 1804 "Vuna/Compiler/Loader/Load.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiagnostic.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiagnostic.f_DiagEdit_editNewText = "" })

# 1727 "Vuna/Compiler/Loader/Load.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dErrorCatalog_dUsage.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1825 "Vuna/Compiler/Loader/Load.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__703) -> (match dtb__703 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__704, dtb__705) -> (B_dData_dList.C_List__x58__x58_ (dtb__704, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__706) -> (B_dData_dList.C_List__x58__x58_ (dtb__706, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__707) -> (B_dData_dList.C_List__x58__x58_ (dtb__707, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__708, dtb__709) -> dtb__709
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1814 "Vuna/Compiler/Loader/Load.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1836 "Vuna/Compiler/Loader/Load.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1840 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__710, dtb__711) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_exportTargetOf dtb__710)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__711))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1700 "Vuna/Compiler/Loader/Load.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc7 : string B_dData_dList.t_List) (mc8 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__712, dtb__713) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__712))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__712)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__712)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__712)) then true else ((v_moduleDeclaresInstance mc1) dtb__712)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__712))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__712))) in ((Base_dCheck.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__713)) (fun (more : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__712), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1867 "Vuna/Compiler/Loader/Load.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__714, dtb__715, dtb__716, dtb__717, dtb__718, dtb__719, dtb__720) -> dtb__717
  | Frontend_dAst.C_Decl_DData (dtb__721, dtb__722, dtb__723, dtb__724, dtb__725, dtb__726, dtb__727, dtb__728, dtb__729, dtb__730) -> dtb__725
  | _ -> B_dData_dList.C_List_Nil
))

# 1872 "Vuna/Compiler/Loader/Load.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__731, dtb__732) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__733, dtb__734) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__735, dtb__736, dtb__737) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__738, dtb__739, dtb__740) -> ((mc0 mc1) dtb__738)
  | Frontend_dAst.C_Expr_EField (dtb__741, dtb__742, dtb__743) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__744, dtb__745, dtb__746, dtb__747) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__748, dtb__749, dtb__750) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__751, dtb__752, dtb__753, dtb__754) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__755, dtb__756, dtb__757, dtb__758, dtb__759, dtb__760) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__761, dtb__762, dtb__763) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__764, dtb__765, dtb__766) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__767, dtb__768) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__769, dtb__770) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__771, dtb__772) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__773, dtb__774) -> ((mc0 mc1) dtb__773)
  | _ -> failwith "DT: impossible branch"
))

# 1889 "Vuna/Compiler/Loader/Load.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__775, dtb__776, dtb__777) -> ((mc0 mc1) dtb__775)
  | Frontend_dAst.C_Pat_PStr (dtb__778, dtb__779) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__780, dtb__781) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__782, dtb__783, dtb__784) -> ((mc0 mc1) dtb__782)
  | Frontend_dAst.C_Pat_PWild (dtb__785) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__786, dtb__787, dtb__788) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__789, dtb__790) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1848 "Vuna/Compiler/Loader/Load.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1810 "Vuna/Compiler/Loader/Load.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1855 "Vuna/Compiler/Loader/Load.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1860 "Vuna/Compiler/Loader/Load.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1664 "Vuna/Compiler/Loader/Load.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) (macroCalls : string B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacroMap.v_macroBodyNamesOf sourceMacros)) in ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1639 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (entryModule : string) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (macroCalls : string B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__791) -> dtb__791
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (B_dData_dList.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dCompilerObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> { ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)) with Loader_dModules.f_Namespaces_nsEntryModule = (if ((Loader_dModules.v_moduleNameOf m) = entryModule) then entryModule else "") })) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1620 "Vuna/Compiler/Loader/Load.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : string) (mc5 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__792, dtb__793) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__792)) mc1) then ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__792)) mc2)) mc3) mc4) dtb__793)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__792, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__792).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__792, dtb__793))) dtb__792))) (Loader_dModules.v_moduleDeclsOf dtb__792))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__792) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__794) -> dtb__794
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind ((((((((v_resolveModuleGo mc0) mc2) mc3) mc4) dtb__792) dtb__793) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__792)) mc2)) mc3) mc4) dtb__793)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1529 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__795; Loader_dModules.f_Project_projectEntryImports = dtb__796; Loader_dModules.f_Project_projectImplicitImports = dtb__797; Loader_dModules.f_Project_projectModules = dtb__798; Loader_dModules.f_Project_projectEntryPkg = dtb__799; Loader_dModules.f_Project_projectEntryFixities = dtb__800; Loader_dModules.f_Project_projectEntryMacros = dtb__801; Loader_dModules.f_Project_projectEntryName = dtb__802; Loader_dModules.f_Project_projectEntryModule = dtb__803; Loader_dModules.f_Project_projectEntryFacts = dtb__804 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__798) dtb__800) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__798) ((B_dData_dList.v_append dtb__796) dtb__797)) dtb__800) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__798) in ((Base_dCheck.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__798) dtb__795) dtb__796) dtb__797) dtb__800) dtb__804) dtb__802) dtb__803) dtb__801)))) (fun (prep : t_MacroPrep) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__804) entryVisible)) dtb__795)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__802) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__798) dtb__799) dtb__803) ((B_dData_dList.v_append dtb__796) dtb__797)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__798) dtb__796) entryDecls) decls3) dtb__801) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) tbl) prep) dtb__803) dtb__798)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) })))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1516 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1520 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 749 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__805; f_RootSet_rootsDep = dtb__806; f_RootSet_rootsEntry = dtb__807; f_RootSet_rsEntryModule = dtb__808; f_RootSet_rsPackageName = dtb__809 } -> dtb__805
  | _ -> failwith "DT: impossible branch"
))

# 750 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__810; f_RootSet_rootsDep = dtb__811; f_RootSet_rootsEntry = dtb__812; f_RootSet_rsEntryModule = dtb__813; f_RootSet_rsPackageName = dtb__814 } -> dtb__811
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__815; f_RootSet_rootsDep = dtb__816; f_RootSet_rootsEntry = dtb__817; f_RootSet_rsEntryModule = dtb__818; f_RootSet_rsPackageName = dtb__819 } -> dtb__817
  | _ -> failwith "DT: impossible branch"
))

# 754 "Vuna/Compiler/Loader/Load.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__820; f_RootSet_rootsDep = dtb__821; f_RootSet_rootsEntry = dtb__822; f_RootSet_rsEntryModule = dtb__823; f_RootSet_rsPackageName = dtb__824 } -> dtb__823
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Loader/Load.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__825; f_RootSet_rootsDep = dtb__826; f_RootSet_rootsEntry = dtb__827; f_RootSet_rsEntryModule = dtb__828; f_RootSet_rsPackageName = dtb__829 } -> dtb__829
  | _ -> failwith "DT: impossible branch"
))

# 1510 "Vuna/Compiler/Loader/Load.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__830; f_ResolvedProject_rpDecls = dtb__831; f_ResolvedProject_rpModules = dtb__832 } -> dtb__830
  | _ -> failwith "DT: impossible branch"
))

# 1511 "Vuna/Compiler/Loader/Load.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__833; f_ResolvedProject_rpDecls = dtb__834; f_ResolvedProject_rpModules = dtb__835 } -> dtb__834
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vuna/Compiler/Loader/Load.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__836; f_ResolvedProject_rpDecls = dtb__837; f_ResolvedProject_rpModules = dtb__838 } -> dtb__838
  | _ -> failwith "DT: impossible branch"
))

# 1543 "Vuna/Compiler/Loader/Load.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__839; f_MacroPrep_mpModules = dtb__840 } -> dtb__839
  | _ -> failwith "DT: impossible branch"
))

# 1544 "Vuna/Compiler/Loader/Load.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__841; f_MacroPrep_mpModules = dtb__842 } -> dtb__842
  | _ -> failwith "DT: impossible branch"
))
