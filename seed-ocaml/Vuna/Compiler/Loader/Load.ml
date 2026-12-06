open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }
and t_ResolvedProject = { f_ResolvedProject_rpWarnings : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List; f_ResolvedProject_rpDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_ResolvedProject_rpModules : Loader_dModules.t_Module B_dData_dList.t_List }
and t_MacroPrep = { f_MacroPrep_mpEnv : Loader_dMacro.t_MacroEnv; f_MacroPrep_mpModules : (string, Frontend_dAst.t_MacroDecl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }

# 66 "Vuna/Compiler/Loader/Load.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__0) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiagnostic.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let surface = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let errs = (B_dData_dTuple_dOps.v_secondOf dtb__1) in (match errs with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = parsed; B_dData_dTuple.f_Tuple2_t2_u1 = surface }))
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dState.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u22))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dState.C_ParseMode_PmStrict))

# 54 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 81 "Vuna/Compiler/Loader/Load.vuna"
let v_parseHeaderWithPath = (fun (dtb_u_u31 : string) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource dtb_u_u34) dtb_u_u35))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u34) dtb_u_u37))) in (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u39))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in (Obj.repr ((fun (dtb_u_u44 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u43))))
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Loader/Load.vuna"
let v_parseHeaderWithPath_u_udirect = (fun (nFs : string) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource path) src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u37))) in dtb_u_u39)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in dtb_u_u43)
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Loader/Load.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (let key = (B_dData_dTuple_dOps.v_firstOf dtb__8) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_dedupeFixitiesGo dtb__9) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__9) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__8), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 143 "Vuna/Compiler/Loader/Load.vuna"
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

# 123 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))))

# 166 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dLoc.v_spanFile sp); ":"; (string_of_int (Base_dLoc.v_spanStartLine sp)); ":"; (string_of_int (Base_dLoc.v_spanStartCol sp))])))

# 93 "Vuna/Compiler/Loader/Load.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dTuple.f_Tuple2_t2_u1 = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dTuple.f_Tuple2_t2_u1 = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 112 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 117 "Vuna/Compiler/Loader/Load.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 174 "Vuna/Compiler/Loader/Load.vuna"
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

# 190 "Vuna/Compiler/Loader/Load.vuna"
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

# 215 "Vuna/Compiler/Loader/Load.vuna"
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

# 207 "Vuna/Compiler/Loader/Load.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__120, dtb__121, dtb__122) -> (if (dtb__120 = mc0) then (v_kindEndsInType dtb__121) else ((v_typeKindAxiom mc0) dtb__119))
  | _ -> ((v_typeKindAxiom mc0) dtb__119)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if ((Frontend_dAst.v_ctorName dtb__123) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__123))) else ((v_findCtorNamed mc0) dtb__124))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__127; Frontend_dAst.f_ClassMethod_classMethodType = dtb__128; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__129 } -> (if (dtb__127 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__127)) else ((v_findMethodNamed mc0) dtb__126))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Loader/Load.vuna"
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

# 257 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__173; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__173); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__174)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__175; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__175); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__176)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Loader/Load.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 275 "Vuna/Compiler/Loader/Load.vuna"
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

# 312 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (if (if (if ((dtb__220).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__220).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__220).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__220, ((v_ctorEntriesOfType mc0) dtb__221))) else ((v_ctorEntriesOfType mc0) dtb__221))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Loader/Load.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Frontend_dAst.C_Decl_DRecord (dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (if (dtb__224 = mc0) then true else ((v_isRecordDecl mc0) dtb__223))
  | _ -> ((v_isRecordDecl mc0) dtb__223)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Loader/Load.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (let m = (Base_dLoc.v_prefixOfName target) in (let base = (Base_dLoc.v_lastSeg target) in (if (m = prefix) then ((v_isRecordDecl base) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> ((v_isRecordDecl base) (Loader_dModules.v_moduleDeclsOf dtb__231))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))

# 323 "Vuna/Compiler/Loader/Load.vuna"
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

# 351 "Vuna/Compiler/Loader/Load.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (match dtb__240 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__241; Loader_dModules.f_ExportRef_refTarget = dtb__242; Loader_dModules.f_ExportRef_refParent = dtb__243 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__241; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__242; Loader_dModules.f_ExportEntry_parent = dtb__243 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedTypeRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__245; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__246 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__245); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 397 "Vuna/Compiler/Loader/Load.vuna"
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

# 377 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedValueRef2 = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingValueIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | B_dData_dList.C_List__x58__x58_ (dtb__290, dtb__291) -> (match dtb__291 with
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__290).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__290).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 368 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__294); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vuna/Compiler/Loader/Load.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 446 "Vuna/Compiler/Loader/Load.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 450 "Vuna/Compiler/Loader/Load.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 466 "Vuna/Compiler/Loader/Load.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__295, dtb__296) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Loader/Load.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dLoc.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name) else (Base_dDiagnostic.C_Check_OkC (entries)))))))))

# 520 "Vuna/Compiler/Loader/Load.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> (if ((Frontend_dAst.v_importName dtb__297) = mc1) then true else ((v_hasImportOf dtb__298) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Loader/Load.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (match dtb__299 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__301, dtb__302, dtb__303) -> (if (if ((v_hasImportOf mc0) dtb__301) then true else ((v_hasImportOf mc2) dtb__301)) then (((v_namespaceImportsGo mc0) dtb__300) mc2) else (((v_namespaceImportsGo mc0) dtb__300) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__301; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__302; Frontend_dAst.f_Import_importRef = dtb__303 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__300) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Loader/Load.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 133 "Vuna/Compiler/Loader/Load.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 532 "Vuna/Compiler/Loader/Load.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__305 with
  | B_dData_dList.C_List_Nil -> dtb__304
  | _ -> (String.concat "" [dtb__304; ", "; (v_joinCommaNames dtb__305)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__307 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__306))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 425 "Vuna/Compiler/Loader/Load.vuna"
let v_exportBare = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (B_dData_dBool.v_not (Base_dLoc.v_containsDot name)) then ((Base_dCommon.v_bind (((((v_ownOrImportedTypeRef tbl) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_ownOrImportedValueRef tbl) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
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
))))) else ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((((((v_exportSelective tbl) prefix) m) (Base_dLoc.v_lastSeg name)) name) sp)))))

# 470 "Vuna/Compiler/Loader/Load.vuna"
let v_exportTypeAll = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (B_dData_dBool.v_not (Base_dLoc.v_containsDot name)) then (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (Base_dDiagnostic.C_Check_OkC (dtb__311))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let base = (Base_dLoc.v_lastSeg name) in (match ((Loader_dModules.v_findExportType es) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = base; Loader_dModules.f_ExportEntry_target = (dtb__312).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__312).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dResolve.v_rnAt2 sp) (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (base, m))) base) m)
  | _ -> failwith "DT: impossible branch"
))))))))

# 557 "Vuna/Compiler/Loader/Load.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 561 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (if (if ((dtb__313).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__313).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__314) else (B_dData_dList.C_List__x58__x58_ (dtb__313, ((v_filterExportMembers mc0) dtb__314))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Compiler/Loader/Load.vuna"
let v_exportItemEntries = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__315, dtb__316) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__315) (Frontend_dAst.v_nodeRefSpan dtb__316))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__317, dtb__318, dtb__319) -> ((Base_dCommon.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__317) (Frontend_dAst.v_nodeRefSpan dtb__319))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_filterExportMembers dtb__318) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__320, dtb__321) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__320) (Frontend_dAst.v_nodeRefSpan dtb__321))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__322, dtb__323, dtb__324) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__322)) (fun (m : string) -> (match dtb__323 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOfIn mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__325) -> (if (dtb__325 = dtb__322) then (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__322) m), B_dData_dList.C_List_Nil)))) else (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__322) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__325) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__326, dtb__327) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__326)) (fun (m : string) -> ((Loader_dModules.v_exportsOfIn mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Loader/Load.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 575 "Vuna/Compiler/Loader/Load.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (let key = (v_exportEntryKey dtb__328) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (((v_dedupeByFullKey dtb__329) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__329) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__328, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Loader/Load.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 595 "Vuna/Compiler/Loader/Load.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__331)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__332)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Loader/Load.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCommon.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 602 "Vuna/Compiler/Loader/Load.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> (match dtb__333 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__334; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__335; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__336; Frontend_dAst.f_ModDecl_modDeclExports = dtb__337; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__338; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__339; Frontend_dAst.f_ModDecl_modDeclRef = dtb__340 } -> (if (dtb__334 = mc0) then (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__340)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__334))) dtb__334))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Loader/Load.vuna"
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

# 618 "Vuna/Compiler/Loader/Load.vuna"
let v_abstractOpaquePrefix = ":"

# 621 "Vuna/Compiler/Loader/Load.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 631 "Vuna/Compiler/Loader/Load.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 635 "Vuna/Compiler/Loader/Load.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 653 "Vuna/Compiler/Loader/Load.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__343, dtb__344) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vuna/Compiler/Loader/Load.vuna"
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

# 639 "Vuna/Compiler/Loader/Load.vuna"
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

# 663 "Vuna/Compiler/Loader/Load.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dLoc.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 683 "Vuna/Compiler/Loader/Load.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__367, dtb__368) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__367) = mc1) then (dtb__367).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__368) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 696 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (match dtb__370 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsPackageGraph)) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousPrelude ((Base_dLoc.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))) (Base_dLoc.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 688 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u632 : string) (dtb_u_u635 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u636 : string) -> (Obj.repr ((fun (dtb_u_u641 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u644 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u632) dtb_u_u635) "Prelude") dtb_u_u636) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u641) in (let dtb_u_u645 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u644) in (let dtb_u_u647 = ((v_implicitPreludeDeps dtb_u_u636) ((B_dData_dList.v_filter (fun (dtb_u_u649 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u649))) <> dtb_u_u636))) dtb_u_u645)) in dtb_u_u647)))))))

# 688 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u644 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u645 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u644) in (let dtb_u_u647 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u649 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u649))) <> importerPkg))) dtb_u_u645)) in dtb_u_u647))))

# 672 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPrelude = (fun (dtb_u_u650 : string) (dtb_u_u653 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u654 : string) (dtb_u_u655 : string) (dtb_u_u656 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u653) dtb_u_u654)) then (let dtb_u_u658 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u659 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u658)))) else (if (dtb_u_u655 = "Prelude") then (let dtb_u_u661 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u662 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u661)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u656)) then (let dtb_u_u664 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u665 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u664)))) else (((v_implicitPreludeFrom dtb_u_u650) dtb_u_u653) dtb_u_u654)))))

# 672 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u658 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u658) else (if (currentName = "Prelude") then (let dtb_u_u661 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u661) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u664 = (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u664) else ((((v_implicitPreludeFrom_u_udirect nFs) roots) importerPkg) _u_ueffTok)))))

# 706 "Vuna/Compiler/Loader/Load.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiagnostic.C_Check_OkC (project)))))

# 710 "Vuna/Compiler/Loader/Load.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 715 "Vuna/Compiler/Loader/Load.vuna"
let v_loaderFuel = 1048576

# 732 "Vuna/Compiler/Loader/Load.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 738 "Vuna/Compiler/Loader/Load.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__373), B_dData_dList.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 771 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__374, ((v_nsTakeLocal (mc0 - 1)) dtb__375))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 762 "Vuna/Compiler/Loader/Load.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u683 : string) (dtb_u_u686 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u687 : string) (dtb_u_u688 : string B_dData_dList.t_List) (dtb_u_u689 : int) -> (if (dtb_u_u689 < 1) then (let dtb_u_u691 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u692 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u691)))) else (Obj.repr ((fun (dtb_u_u697 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u700 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u683) dtb_u_u686) (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u689) dtb_u_u688))) dtb_u_u687) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u697) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u700)) then (let dtb_u_u702 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u689) dtb_u_u688)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u689 })) in dtb_u_u702) else ((((((v_pathPrefixOf_u_udirect dtb_u_u683) dtb_u_u686) dtb_u_u687) dtb_u_u688) (dtb_u_u689 - 1)) dtb_u_u697))))))))
# 762 "Vuna/Compiler/Loader/Load.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u691 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u691) else (let dtb_u_u700 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u700)) then (let dtb_u_u702 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u702) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 775 "Vuna/Compiler/Loader/Load.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379)) else ((v_nsDropLocal (mc0 - 1)) dtb__379))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 783 "Vuna/Compiler/Loader/Load.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u708 : string) (dtb_u_u711 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u712 : string) -> (match dtb_u_u711 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u713, dtb_u_u714) -> (Obj.repr ((fun (dtb_u_u719 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u722 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u708) ((Loader_dModules.v_modulePath dtb_u_u713) dtb_u_u712)) dtb_u_u719) in (if dtb_u_u722 then (let dtb_u_u724 = true in dtb_u_u724) else ((((v_appModuleExistsIn_u_udirect dtb_u_u708) dtb_u_u714) dtb_u_u712) dtb_u_u719))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u727 = false in (Obj.repr ((fun (dtb_u_u728 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u727))))
  | _ -> failwith "DT: impossible branch"
))
# 783 "Vuna/Compiler/Loader/Load.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u713, dtb_u_u714) -> (let dtb_u_u722 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u713) mc1)) _u_ueffTok) in (if dtb_u_u722 then (let dtb_u_u724 = true in dtb_u_u724) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u714) mc1) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u727 = false in dtb_u_u727)
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vuna/Compiler/Loader/Load.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 780 "Vuna/Compiler/Loader/Load.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 900 "Vuna/Compiler/Loader/Load.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 923 "Vuna/Compiler/Loader/Load.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 911 "Vuna/Compiler/Loader/Load.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dLoc.t_Span) -> B_dData_dUnit.t_Unit Base_dDiagnostic.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> (match dtb__386 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__387; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__388; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__389; Frontend_dAst.f_ModDecl_modDeclExports = dtb__390; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__391; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__392; Frontend_dAst.f_ModDecl_modDeclRef = dtb__393 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__393)) else (if (dtb__387 <> mc1) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__393)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__387))) dtb__387) else (if (if (if (if (if dtb__388 then true else (v_notEmptyList dtb__389)) then true else (v_notEmptyList dtb__390)) then true else (v_notEmptyList dtb__391)) then true else (v_notEmptyList dtb__392)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__393)) else (Base_dDiagnostic.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vuna/Compiler/Loader/Load.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> (if ((Base_dLoc.v_normalizePath entry) = (Base_dLoc.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__394))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__394) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__395))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 952 "Vuna/Compiler/Loader/Load.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 958 "Vuna/Compiler/Loader/Load.vuna"
let v_preloadedImports = (fun (allowed : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__396) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__396))) names)
  | _ -> failwith "DT: impossible branch"
) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) visible))))

# 971 "Vuna/Compiler/Loader/Load.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> (Frontend_dPackages_dPkg.v_packageExports dtb__397)
  | _ -> failwith "DT: impossible branch"
))

# 1313 "Vuna/Compiler/Loader/Load.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) (mc3 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (let name = (Loader_dModules.v_moduleNameOf dtb__398) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__398) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__398)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__398).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__398)) } in ((Base_dCommon.v_bind ((Loader_dMacro.v_processDecls site) (dtb__398).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__399)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1310 "Vuna/Compiler/Loader/Load.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1357 "Vuna/Compiler/Loader/Load.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__400, dtb__401) -> (match dtb__400 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__402; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__403 } -> (if (dtb__402 = mc1) then dtb__403 else ((v_defsOfModule dtb__401) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1361 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__404, dtb__405) -> (if ((B_dData_dList.v_memName dtb__404) dtb__405) then (v_dedupeNameList dtb__405) else (B_dData_dList.C_List__x58__x58_ (dtb__404, (v_dedupeNameList dtb__405))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1347 "Vuna/Compiler/Loader/Load.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (own : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (B_dData_dList.C_List__x58__x58_ (own, (B_dData_dList.C_List__x58__x58_ (directDefs, (B_dData_dList.C_List__x58__x58_ (transitiveDefs, B_dData_dList.C_List_Nil))))))))))))

# 1336 "Vuna/Compiler/Loader/Load.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407) -> (let name = (Loader_dModules.v_moduleNameOf dtb__406) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCommon.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407))) (Loader_dModules.v_moduleAllImportsOf dtb__406)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__407) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1333 "Vuna/Compiler/Loader/Load.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> (((v_buildModuleTablesGo defs) modules) B_dData_dList.C_List_Nil))

# 1293 "Vuna/Compiler/Loader/Load.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (entryImports : Frontend_dAst.t_Import B_dData_dList.t_List) (entryImplicit : Frontend_dAst.t_Import B_dData_dList.t_List) (entryFixes : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCommon.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCommon.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1401 "Vuna/Compiler/Loader/Load.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__408, dtb__409) -> (match dtb__408 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__410; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__411 } -> (if (dtb__410 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__411)) else ((v_lookupModuleMacros dtb__409) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1431 "Vuna/Compiler/Loader/Load.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1443 "Vuna/Compiler/Loader/Load.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1437 "Vuna/Compiler/Loader/Load.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__412))
  | _ -> failwith "DT: impossible branch"
))

# 1487 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__413, dtb__414) -> (B_dData_dList.C_List__x58__x58_ ((dtb__413).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__414)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1462 "Vuna/Compiler/Loader/Load.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1468 "Vuna/Compiler/Loader/Load.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1502 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416) -> (if (if (dtb__415 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__415)) then true else ((v_anyNameSuffixIn mc0) dtb__416))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1497 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__417, dtb__418) -> (if ((v_anyNameSuffixIn dtb__417) mc1) then true else ((v_anyOpDeclared dtb__418) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1523 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__419, dtb__420) -> (B_dData_dList.C_List__x58__x58_ ((dtb__419).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__420)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vuna/Compiler/Loader/Load.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__421, dtb__422, dtb__423, dtb__424) -> (B_dData_dList.C_List__x58__x58_ (dtb__421, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__425, dtb__426, dtb__427, dtb__428) -> (B_dData_dList.C_List__x58__x58_ (dtb__425, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__429, dtb__430, dtb__431) -> (B_dData_dList.C_List__x58__x58_ (dtb__429, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__432, dtb__433, dtb__434, dtb__435) -> (B_dData_dList.C_List__x58__x58_ (dtb__432, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__436, dtb__437, dtb__438, dtb__439) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__440, dtb__441, dtb__442, dtb__443, dtb__444) -> (B_dData_dList.C_List__x58__x58_ (dtb__440, (v_classMethodNames dtb__443)))
  | Frontend_dAst.C_Decl_DRecord (dtb__445, dtb__446, dtb__447, dtb__448, dtb__449, dtb__450, dtb__451) -> (B_dData_dList.C_List__x58__x58_ (dtb__445, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__452, dtb__453, dtb__454, dtb__455, dtb__456, dtb__457, dtb__458, dtb__459, dtb__460, dtb__461) -> (B_dData_dList.C_List__x58__x58_ (dtb__452, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1508 "Vuna/Compiler/Loader/Load.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__462, dtb__463) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__462)) (v_definedNamesOf dtb__463))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1493 "Vuna/Compiler/Loader/Load.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1527 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__464, dtb__465) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__464) mc0) then true else ((v_anyNameIn mc0) dtb__465))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1483 "Vuna/Compiler/Loader/Load.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1536 "Vuna/Compiler/Loader/Load.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__466) -> (dtb__466).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1542 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__467, dtb__468) -> (match dtb__467 with
  | Frontend_dAst.C_Decl_DInstance (dtb__469, dtb__470, dtb__471, dtb__472) -> true
  | _ -> (v_anyInstanceDecl dtb__468)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 748 "Vuna/Compiler/Loader/Load.vuna"
let rec v_loadAll = (fun (dtb_u_u932 : string) (dtb_u_u935 : int) (dtb_u_u936 : t_RootSet) (dtb_u_u937 : string) (dtb_u_u938 : bool) (dtb_u_u939 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u940 : string B_dData_dList.t_List) (dtb_u_u941 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u935 <= 0) then (let dtb_u_u943 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u944 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u943)))) else (match dtb_u_u941 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u946 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u939)) in (Obj.repr ((fun (dtb_u_u947 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u946))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u948, dtb_u_u949) -> (Obj.repr ((fun (dtb_u_u954 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u957 = (((((((((v_loadModule_u_udirect dtb_u_u932) (dtb_u_u935 - 1)) dtb_u_u936) dtb_u_u937) dtb_u_u938) dtb_u_u939) dtb_u_u940) dtb_u_u948) dtb_u_u954) in (match dtb_u_u957 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u958) -> (let dtb_u_u960 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u958)) in dtb_u_u960)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u962) -> (((((((((v_loadAll_u_udirect dtb_u_u932) (dtb_u_u935 - 1)) dtb_u_u936) dtb_u_u937) dtb_u_u938) dtb_u_u962) dtb_u_u940) dtb_u_u949) dtb_u_u954)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 790 "Vuna/Compiler/Loader/Load.vuna"
and v_loadModule = (fun (dtb_u_u963 : string) (dtb_u_u966 : int) (dtb_u_u967 : t_RootSet) (dtb_u_u968 : string) (dtb_u_u969 : bool) (dtb_u_u970 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u971 : string B_dData_dList.t_List) (dtb_u_u972 : Frontend_dAst.t_Import) -> (let dtb_u_u973 = (Frontend_dAst.v_importName dtb_u_u972) in (let dtb_u_u974 = (((v_visibleRootsOf dtb_u_u967) dtb_u_u969) dtb_u_u968) in (if (dtb_u_u966 <= 0) then (let dtb_u_u976 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u977 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u976)))) else (if (if ((dtb_u_u967).f_RootSet_rsEntryModule <> "") then (dtb_u_u973 = (dtb_u_u967).f_RootSet_rsEntryModule) else false) then (let dtb_u_u979 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u972)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u973))) dtb_u_u973)) in (Obj.repr ((fun (dtb_u_u980 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u979)))) else (match ((Loader_dModules.v_findModule dtb_u_u970) dtb_u_u973) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u981) -> (Obj.repr ((fun (dtb_u_u986 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u987 = Obj.obj ((if dtb_u_u969 then (let dtb_u_u990 = false in (Obj.repr ((fun (dtb_u_u991 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u990)))) else (((v_appModuleExists dtb_u_u963) dtb_u_u967) dtb_u_u973))) in (let dtb_u_u992 = (dtb_u_u987 dtb_u_u986) in (if dtb_u_u992 then (let dtb_u_u994 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u972)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u973, (Loader_dModules.v_joinRootDirs dtb_u_u974)))) dtb_u_u973) (Loader_dModules.v_joinRootDirs dtb_u_u974))) in dtb_u_u994) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u974) dtb_u_u968) dtb_u_u981) then (let dtb_u_u997 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u970)) in dtb_u_u997) else (let dtb_u_u1000 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u972)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u973, (Loader_dModules.v_modulePackageOf dtb_u_u981)))) dtb_u_u973) (Loader_dModules.v_modulePackageOf dtb_u_u981))) in dtb_u_u1000))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u973) dtb_u_u971) then (let dtb_u_u1003 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u972)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u973) dtb_u_u971)))) ((v_showCycle dtb_u_u973) dtb_u_u971))) in (Obj.repr ((fun (dtb_u_u1004 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1003)))) else (if (Loader_dModules.v_validModuleName dtb_u_u973) then (Obj.repr ((fun (dtb_u_u1009 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1012 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u963) dtb_u_u974) dtb_u_u973) dtb_u_u968) (Frontend_dAst.v_importSpan dtb_u_u972)) dtb_u_u1009) in (match dtb_u_u1012 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013) -> (match (dtb_u_u972).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1015 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1015)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1017) -> (let dtb_u_u1018 = (Base_dLoc.v_splitOnDot dtb_u_u973) in (let dtb_u_u1026 = ((((((v_pathPrefixOf_u_udirect dtb_u_u963) dtb_u_u974) dtb_u_u968) dtb_u_u1018) ((B_dData_dList.v_length dtb_u_u1018) - 1)) dtb_u_u1009) in (let dtb_u_u1027 = dtb_u_u1026 in (match dtb_u_u1027 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1028) -> (match dtb_u_u1028 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1029; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1030 } -> (let dtb_u_u1038 = (((((((((v_loadModule_u_udirect dtb_u_u963) (dtb_u_u966 - 1)) dtb_u_u967) dtb_u_u968) dtb_u_u969) dtb_u_u970) dtb_u_u971) { Frontend_dAst.f_Import_importName = dtb_u_u1029; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u972)) }) dtb_u_u1009) in (match dtb_u_u1038 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1039) -> (let dtb_u_u1041 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1039)) in dtb_u_u1041)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1043) -> (match ((Loader_dModules.v_findModule dtb_u_u1043) dtb_u_u1029) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1045 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1045)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1047) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1043) dtb_u_u1029) ((v_nsDropLocal dtb_u_u1030) dtb_u_u1018)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1049 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1049)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1051) -> (((((((((v_loadModule_u_udirect dtb_u_u963) (dtb_u_u966 - 1)) dtb_u_u967) dtb_u_u968) dtb_u_u969) dtb_u_u1043) dtb_u_u971) { Frontend_dAst.f_Import_importName = dtb_u_u1051; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u972)) }) dtb_u_u1009)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1053 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1053)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1055) -> (let dtb_u_u1056 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1055) in (let dtb_u_u1057 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1055) in (let dtb_u_u1058 = (Loader_dModules.v_isAppRoot dtb_u_u1057) in (let dtb_u_u1059 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Load") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Load") ("parse-module=" ^ dtb_u_u973)) else 0) in (let dtb_u_u1067 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u963) dtb_u_u1056) dtb_u_u1009) in (let dtb_u_u1075 = ((((v_parseFileWithPath_u_udirect dtb_u_u963) dtb_u_u1056) dtb_u_u1067) dtb_u_u1009) in (match dtb_u_u1075 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1076) -> (let dtb_u_u1078 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1076)) in dtb_u_u1078)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1080) -> (let dtb_u_u1081 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1080) in (let dtb_u_u1082 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1080) in (let dtb_u_u1083 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1084 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1085 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1086 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1087 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1088 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1089 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1090 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1091 = ((v_namespaceImportsOf dtb_u_u1084) dtb_u_u1089) in (match ((v_validateModuleHeader dtb_u_u973) dtb_u_u1083) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1092) -> (let dtb_u_u1094 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1092)) in dtb_u_u1094)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1096) -> (match ((Loader_dModules.v_validateImports dtb_u_u973) dtb_u_u1091) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1101) -> (let dtb_u_u1109 = ((((((v_implicitPrelude_u_udirect dtb_u_u963) (((v_visibleRootsOf dtb_u_u967) dtb_u_u1058) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057)) dtb_u_u973) dtb_u_u1091) dtb_u_u1009) in (match dtb_u_u1109 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1110) -> (let dtb_u_u1112 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1110)) in dtb_u_u1112)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1114) -> (let dtb_u_u1122 = (((((((((v_loadAll_u_udirect dtb_u_u963) (dtb_u_u966 - 1)) dtb_u_u967) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057)) dtb_u_u1058) dtb_u_u970) (B_dData_dList.C_List__x58__x58_ (dtb_u_u973, dtb_u_u971))) ((B_dData_dList.v_append dtb_u_u1091) dtb_u_u1114)) dtb_u_u1009) in (match dtb_u_u1122 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1123) -> (let dtb_u_u1125 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1123)) in dtb_u_u1125)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1127) -> (let dtb_u_u1128 = ((Loader_dModules.v_normalizeImports dtb_u_u1127) dtb_u_u1091) in (match (v_withSelectors dtb_u_u1087) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129) -> (let dtb_u_u1131 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129)) in dtb_u_u1131)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1133) -> (match (((((((v_computeExports dtb_u_u1127) dtb_u_u973) dtb_u_u1083) dtb_u_u1128) dtb_u_u1087) dtb_u_u1088) dtb_u_u1089) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1134) -> (let dtb_u_u1136 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1134)) in dtb_u_u1136)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1138) -> (let dtb_u_u1139 = dtb_u_u1085 in (let dtb_u_u1141 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u973; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1128; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1114; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1133; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1138; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1139; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1086; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1128) dtb_u_u1083)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1128) dtb_u_u1089)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u973) dtb_u_u1090); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1138); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1082; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1133) }, dtb_u_u1127)))) in dtb_u_u1141))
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
)))))))
  | _ -> failwith "DT: impossible branch"
))))) else (let dtb_u_u1144 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u972)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u973))) dtb_u_u973)) in (Obj.repr ((fun (dtb_u_u1145 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1144))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 748 "Vuna/Compiler/Loader/Load.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u943 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u943) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u946 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u946)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u948, dtb_u_u949) -> (let dtb_u_u957 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u948) _u_ueffTok) in (match dtb_u_u957 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u958) -> (let dtb_u_u960 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u958)) in dtb_u_u960)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u962) -> (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u962) stack) dtb_u_u949) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 790 "Vuna/Compiler/Loader/Load.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u973 = (Frontend_dAst.v_importName imp) in (let dtb_u_u974 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u976 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u976) else (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u973 = (rset).f_RootSet_rsEntryModule) else false) then (let dtb_u_u979 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u973))) dtb_u_u973)) in dtb_u_u979) else (match ((Loader_dModules.v_findModule modules) dtb_u_u973) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u981) -> (let dtb_u_u987 = Obj.obj ((if allowApp then (let dtb_u_u990 = false in (Obj.repr ((fun (dtb_u_u991 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u990)))) else (((v_appModuleExists nFs) rset) dtb_u_u973))) in (let dtb_u_u992 = (dtb_u_u987 _u_ueffTok) in (if dtb_u_u992 then (let dtb_u_u994 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u973, (Loader_dModules.v_joinRootDirs dtb_u_u974)))) dtb_u_u973) (Loader_dModules.v_joinRootDirs dtb_u_u974))) in dtb_u_u994) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u974) importerPkg) dtb_u_u981) then (let dtb_u_u997 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u997) else (let dtb_u_u1000 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u973, (Loader_dModules.v_modulePackageOf dtb_u_u981)))) dtb_u_u973) (Loader_dModules.v_modulePackageOf dtb_u_u981))) in dtb_u_u1000)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u973) stack) then (let dtb_u_u1003 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u973) stack)))) ((v_showCycle dtb_u_u973) stack))) in dtb_u_u1003) else (if (Loader_dModules.v_validModuleName dtb_u_u973) then (let dtb_u_u1012 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u974) dtb_u_u973) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u1012 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1015 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1015)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1017) -> (let dtb_u_u1018 = (Base_dLoc.v_splitOnDot dtb_u_u973) in (let dtb_u_u1026 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u974) importerPkg) dtb_u_u1018) ((B_dData_dList.v_length dtb_u_u1018) - 1)) _u_ueffTok) in (let dtb_u_u1027 = dtb_u_u1026 in (match dtb_u_u1027 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1028) -> (match dtb_u_u1028 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1029; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1030 } -> (let dtb_u_u1038 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1029; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u1038 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1039) -> (let dtb_u_u1041 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1039)) in dtb_u_u1041)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1043) -> (match ((Loader_dModules.v_findModule dtb_u_u1043) dtb_u_u1029) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1045 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1045)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1047) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1043) dtb_u_u1029) ((v_nsDropLocal dtb_u_u1030) dtb_u_u1018)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1049 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1049)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1051) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1043) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1051; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1053 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1013)) in dtb_u_u1053)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1055) -> (let dtb_u_u1056 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1055) in (let dtb_u_u1057 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1055) in (let dtb_u_u1058 = (Loader_dModules.v_isAppRoot dtb_u_u1057) in (let dtb_u_u1059 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Load") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Load") ("parse-module=" ^ dtb_u_u973)) else 0) in (let dtb_u_u1067 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1056) _u_ueffTok) in (let dtb_u_u1075 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u1056) dtb_u_u1067) _u_ueffTok) in (match dtb_u_u1075 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1076) -> (let dtb_u_u1078 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1076)) in dtb_u_u1078)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1080) -> (let dtb_u_u1081 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1080) in (let dtb_u_u1082 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1080) in (let dtb_u_u1083 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1084 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1085 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1086 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1087 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1088 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1089 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1090 = (dtb_u_u1081).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1091 = ((v_namespaceImportsOf dtb_u_u1084) dtb_u_u1089) in (match ((v_validateModuleHeader dtb_u_u973) dtb_u_u1083) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1092) -> (let dtb_u_u1094 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1092)) in dtb_u_u1094)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1096) -> (match ((Loader_dModules.v_validateImports dtb_u_u973) dtb_u_u1091) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1101) -> (let dtb_u_u1109 = ((((((v_implicitPrelude_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1058) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057)) dtb_u_u973) dtb_u_u1091) _u_ueffTok) in (match dtb_u_u1109 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1110) -> (let dtb_u_u1112 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1110)) in dtb_u_u1112)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1114) -> (let dtb_u_u1122 = (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057)) dtb_u_u1058) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u973, stack))) ((B_dData_dList.v_append dtb_u_u1091) dtb_u_u1114)) _u_ueffTok) in (match dtb_u_u1122 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1123) -> (let dtb_u_u1125 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1123)) in dtb_u_u1125)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1127) -> (let dtb_u_u1128 = ((Loader_dModules.v_normalizeImports dtb_u_u1127) dtb_u_u1091) in (match (v_withSelectors dtb_u_u1087) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129) -> (let dtb_u_u1131 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129)) in dtb_u_u1131)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1133) -> (match (((((((v_computeExports dtb_u_u1127) dtb_u_u973) dtb_u_u1083) dtb_u_u1128) dtb_u_u1087) dtb_u_u1088) dtb_u_u1089) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1134) -> (let dtb_u_u1136 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1134)) in dtb_u_u1136)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1138) -> (let dtb_u_u1139 = dtb_u_u1085 in (let dtb_u_u1141 = (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u973; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1057); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1128; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1114; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1133; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1138; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1139; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1086; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1128) dtb_u_u1083)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1128) dtb_u_u1089)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u973) dtb_u_u1090); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1138); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1082; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1133) }, dtb_u_u1127)))) in dtb_u_u1141))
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
)))))))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1144 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u973))) dtb_u_u973)) in dtb_u_u1144)))
  | _ -> failwith "DT: impossible branch"
))))))

# 981 "Vuna/Compiler/Loader/Load.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1146 : string) (dtb_u_u1149 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1150 : t_RootSet) (dtb_u_u1151 : string) (dtb_u_u1152 : bool) (dtb_u_u1153 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1154 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1155 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1156 : bool) -> (Obj.repr ((fun (dtb_u_u1161 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1164 = (((((((((v_loadAll_u_udirect dtb_u_u1146) v_loaderFuel) dtb_u_u1150) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1149)) dtb_u_u1152) dtb_u_u1153) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1154) ((B_dData_dList.v_append dtb_u_u1155) ((v_preloadedImports (v_rootExportsOf dtb_u_u1149)) dtb_u_u1153)))) dtb_u_u1161) in (match dtb_u_u1164 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1165) -> (let dtb_u_u1167 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1165)) in dtb_u_u1167)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1169) -> (if dtb_u_u1156 then (((((((((v_loadAll_u_udirect dtb_u_u1146) v_loaderFuel) dtb_u_u1150) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1149)) false) dtb_u_u1169) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1149) dtb_u_u1151)) dtb_u_u1161) else (let dtb_u_u1171 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1169)) in dtb_u_u1171))
  | _ -> failwith "DT: impossible branch"
))))))

# 981 "Vuna/Compiler/Loader/Load.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicit : Frontend_dAst.t_Import B_dData_dList.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1164 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1164 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1165) -> (let dtb_u_u1167 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1165)) in dtb_u_u1167)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1169) -> (if includeExports then (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1169) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1171 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1169)) in dtb_u_u1171))
  | _ -> failwith "DT: impossible branch"
)))

# 1009 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode = (fun (dtb_u_u1173 : string) (dtb_u_u1176 : bool) (dtb_u_u1177 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1178 : string) (dtb_u_u1179 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1184 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1187 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1173) dtb_u_u1178) dtb_u_u1184) in (if dtb_u_u1187 then (let dtb_u_u1195 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1173) dtb_u_u1178) dtb_u_u1184) in (let dtb_u_u1203 = ((((v_parseFileWithPath_u_udirect dtb_u_u1173) dtb_u_u1178) dtb_u_u1195) dtb_u_u1184) in (match dtb_u_u1203 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1204) -> (let dtb_u_u1206 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1204)) in dtb_u_u1206)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1208) -> (let dtb_u_u1209 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1208) in (let dtb_u_u1210 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1208) in (let dtb_u_u1211 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1212 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1213 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1214 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1215 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1216 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1178) in (let dtb_u_u1217 = { (v_rootSetFor dtb_u_u1177) with f_RootSet_rsEntryModule = dtb_u_u1216 } in (match (((v_checkEntryHeader (fun (dtb_u_u1218 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1218)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1178))) dtb_u_u1178)))) dtb_u_u1216) dtb_u_u1211) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1219) -> (let dtb_u_u1221 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1219)) in dtb_u_u1221)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1223) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1212) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224) -> (let dtb_u_u1226 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224)) in dtb_u_u1226)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1228) -> (let dtb_u_u1236 = ((((((v_implicitPrelude_u_udirect dtb_u_u1173) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1177)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1177)) "") dtb_u_u1212) dtb_u_u1184) in (match dtb_u_u1236 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1237) -> (let dtb_u_u1239 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1237)) in dtb_u_u1239)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1241) -> (let dtb_u_u1249 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1173) dtb_u_u1177) dtb_u_u1217) dtb_u_u1178) (Loader_dModules.v_isAppSourcePath dtb_u_u1178)) dtb_u_u1179) dtb_u_u1212) dtb_u_u1241) dtb_u_u1176) dtb_u_u1184) in (let dtb_u_u1251 = (match dtb_u_u1249 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1253) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1253))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1255 = ((Loader_dModules.v_normalizeImports dtb_u_u1254) dtb_u_u1212) in (match (v_withSelectors dtb_u_u1215) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1256) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1256))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1257) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1177)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1257; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1255; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1241; Loader_dModules.f_Project_projectModules = dtb_u_u1254; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1177); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1213; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1214; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1177)) dtb_u_u1178); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1216; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1210 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1251))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1259 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (dtb_u_u1178))) dtb_u_u1178) in dtb_u_u1259)))))))

# 1009 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1187 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1187 then (let dtb_u_u1195 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1203 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1195) _u_ueffTok) in (match dtb_u_u1203 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1204) -> (let dtb_u_u1206 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1204)) in dtb_u_u1206)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1208) -> (let dtb_u_u1209 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1208) in (let dtb_u_u1210 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1208) in (let dtb_u_u1211 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1212 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1213 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1214 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1215 = (dtb_u_u1209).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1216 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1217 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1216 } in (match (((v_checkEntryHeader (fun (dtb_u_u1218 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1218)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1216) dtb_u_u1211) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1219) -> (let dtb_u_u1221 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1219)) in dtb_u_u1221)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1223) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1212) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224) -> (let dtb_u_u1226 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1224)) in dtb_u_u1226)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1228) -> (let dtb_u_u1236 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1212) _u_ueffTok) in (match dtb_u_u1236 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1237) -> (let dtb_u_u1239 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1237)) in dtb_u_u1239)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1241) -> (let dtb_u_u1249 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1217) entry) (Loader_dModules.v_isAppSourcePath entry)) preloaded) dtb_u_u1212) dtb_u_u1241) includeExports) _u_ueffTok) in (let dtb_u_u1251 = (match dtb_u_u1249 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1253) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1253))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1255 = ((Loader_dModules.v_normalizeImports dtb_u_u1254) dtb_u_u1212) in (match (v_withSelectors dtb_u_u1215) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1256) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1256))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1257) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1257; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1255; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1241; Loader_dModules.f_Project_projectModules = dtb_u_u1254; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1213; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1214; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1216; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1210 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1251))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1259 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (entry))) entry) in dtb_u_u1259))))

# 1001 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1001 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 894 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 894 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1005 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1005 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1060 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1278 : string) (dtb_u_u1281 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1282 : string B_dData_dList.t_List) (dtb_u_u1283 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1284 = ((B_dData_dList.v_map (fun (dtb_u_u1299 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1299; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1282) in (let dtb_u_u1285 = (v_rootSetFor dtb_u_u1281) in (Obj.repr ((fun (dtb_u_u1290 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1293 = (((((((((v_loadAll_u_udirect dtb_u_u1278) v_loaderFuel) dtb_u_u1285) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1281)) false) dtb_u_u1283) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1284) ((v_preloadedImports (v_rootExportsOf dtb_u_u1281)) dtb_u_u1283))) dtb_u_u1290) in (let dtb_u_u1295 = (match dtb_u_u1293 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1298) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1281)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1298; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1281); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1281); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1295))))))))

# 1060 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1284 = ((B_dData_dList.v_map (fun (dtb_u_u1299 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1299; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1285 = (v_rootSetFor ctx) in (let dtb_u_u1293 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1285) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1284) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1295 = (match dtb_u_u1293 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1298) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1298; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1295)))))

# 1057 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 1057 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1087 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1305 : string) (dtb_u_u1308 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1311 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1316 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1319 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1305) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1309) dtb_u_u1310) dtb_u_u1316) in (match dtb_u_u1319 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1320) -> (let dtb_u_u1322 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1320)) in dtb_u_u1322)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1324) -> (let dtb_u_u1325 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1324) in (let dtb_u_u1326 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1324) in (let dtb_u_u1327 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1328 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1329 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1330 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1331 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1332 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1309) in (let dtb_u_u1333 = { (v_rootSetFor dtb_u_u1308) with f_RootSet_rsEntryModule = dtb_u_u1332 } in (match (((v_checkEntryHeader (fun (dtb_u_u1334 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (dtb_u_u1309))) dtb_u_u1309))) dtb_u_u1332) dtb_u_u1327) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1335) -> (let dtb_u_u1337 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1335)) in dtb_u_u1337)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1339) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1328) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1340) -> (let dtb_u_u1342 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1340)) in dtb_u_u1342)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1352 = ((((((v_implicitPrelude_u_udirect dtb_u_u1305) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1308)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308)) dtb_u_u1332) dtb_u_u1328) dtb_u_u1316) in (match dtb_u_u1352 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1353) -> (let dtb_u_u1355 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1353)) in dtb_u_u1355)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1357) -> (let dtb_u_u1365 = (((((((((v_loadAll_u_udirect dtb_u_u1305) v_loaderFuel) dtb_u_u1333) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308)) (Loader_dModules.v_isAppSourcePath dtb_u_u1309)) dtb_u_u1311) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1328) ((B_dData_dList.v_append dtb_u_u1357) ((v_preloadedImports (v_rootExportsOf dtb_u_u1308)) dtb_u_u1311)))) dtb_u_u1316) in (let dtb_u_u1367 = (match dtb_u_u1365 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1369) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1369))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1370) -> (let dtb_u_u1371 = ((Loader_dModules.v_normalizeImports dtb_u_u1370) dtb_u_u1328) in (match (v_withSelectors dtb_u_u1331) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1373) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1308)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1373; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1371; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1357; Loader_dModules.f_Project_projectModules = dtb_u_u1370; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1329; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1330; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308)) dtb_u_u1309); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1332; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1326 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1367))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1087 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1319 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1319 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1320) -> (let dtb_u_u1322 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1320)) in dtb_u_u1322)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1324) -> (let dtb_u_u1325 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1324) in (let dtb_u_u1326 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1324) in (let dtb_u_u1327 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1328 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1329 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1330 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1331 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1332 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1333 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1332 } in (match (((v_checkEntryHeader (fun (dtb_u_u1334 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1332) dtb_u_u1327) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1335) -> (let dtb_u_u1337 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1335)) in dtb_u_u1337)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1339) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1328) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1340) -> (let dtb_u_u1342 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1340)) in dtb_u_u1342)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1344) -> (let dtb_u_u1352 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1332) dtb_u_u1328) _u_ueffTok) in (match dtb_u_u1352 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1353) -> (let dtb_u_u1355 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1353)) in dtb_u_u1355)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1357) -> (let dtb_u_u1365 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1333) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1328) ((B_dData_dList.v_append dtb_u_u1357) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1367 = (match dtb_u_u1365 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1369) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1369))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1370) -> (let dtb_u_u1371 = ((Loader_dModules.v_normalizeImports dtb_u_u1370) dtb_u_u1328) in (match (v_withSelectors dtb_u_u1331) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1372))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1373) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1373; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1371; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1357; Loader_dModules.f_Project_projectModules = dtb_u_u1370; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1329; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1330; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1332; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1326 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1367))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1083 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1083 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1139 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1380 : string) (dtb_u_u1383 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1384 : string) (dtb_u_u1385 : string) (dtb_u_u1386 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1384) then (((((v_loadProjectSourceWithPreloaded dtb_u_u1380) dtb_u_u1383) dtb_u_u1384) dtb_u_u1385) dtb_u_u1386) else (Obj.repr ((fun (dtb_u_u1391 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1394 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1380) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1384) dtb_u_u1385) dtb_u_u1391) in (match dtb_u_u1394 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1395) -> (let dtb_u_u1397 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1395)) in dtb_u_u1397)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1399) -> (let dtb_u_u1400 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1399) in (let dtb_u_u1401 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1399) in (let dtb_u_u1402 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1403 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1404 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1405 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1406 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1407 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1408 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1409 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1410 = (v_rootSetFor dtb_u_u1383) in (let dtb_u_u1411 = dtb_u_u1402 in (match dtb_u_u1411 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1412) -> (match dtb_u_u1412 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1413; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1414; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1415; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1416; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1417; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1418; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1419 } -> (let dtb_u_u1420 = ((v_namespaceImportsOf dtb_u_u1403) dtb_u_u1408) in (match ((Loader_dModules.v_validateImports dtb_u_u1413) dtb_u_u1420) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421) -> (let dtb_u_u1423 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421)) in dtb_u_u1423)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1425) -> (let dtb_u_u1433 = ((((((v_implicitPrelude_u_udirect dtb_u_u1380) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1383)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1383)) dtb_u_u1413) dtb_u_u1420) dtb_u_u1391) in (match dtb_u_u1433 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434) -> (let dtb_u_u1436 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434)) in dtb_u_u1436)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1438) -> (let dtb_u_u1446 = (((((((((v_loadAll_u_udirect dtb_u_u1380) v_loaderFuel) dtb_u_u1410) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1383)) (Loader_dModules.v_isAppSourcePath dtb_u_u1384)) dtb_u_u1386) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1420) ((B_dData_dList.v_append dtb_u_u1438) ((v_preloadedImports (v_rootExportsOf dtb_u_u1383)) dtb_u_u1386)))) dtb_u_u1391) in (match dtb_u_u1446 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1447) -> (let dtb_u_u1449 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1447)) in dtb_u_u1449)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1451) -> (let dtb_u_u1452 = ((Loader_dModules.v_normalizeImports dtb_u_u1451) dtb_u_u1420) in (match (v_withSelectors dtb_u_u1406) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1453) -> (let dtb_u_u1455 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1453)) in dtb_u_u1455)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1457) -> (match (((((((v_computeExports dtb_u_u1451) dtb_u_u1413) dtb_u_u1402) dtb_u_u1452) dtb_u_u1406) dtb_u_u1407) dtb_u_u1408) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1458) -> (let dtb_u_u1460 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1458)) in dtb_u_u1460)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1462) -> (let dtb_u_u1463 = dtb_u_u1404 in (let dtb_u_u1465 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1383)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1438; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1413; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1383); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1452; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1438; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1457; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1462; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1463; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1405; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1452) ((B_dData_dList.v_append dtb_u_u1415) dtb_u_u1408)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1413) dtb_u_u1409); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1462); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1401; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1457) }, dtb_u_u1451)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1383); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1383); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1465))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u1380) dtb_u_u1383) dtb_u_u1384) dtb_u_u1385) dtb_u_u1386) dtb_u_u1391)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1139 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1394 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1394 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1395) -> (let dtb_u_u1397 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1395)) in dtb_u_u1397)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1399) -> (let dtb_u_u1400 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1399) in (let dtb_u_u1401 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1399) in (let dtb_u_u1402 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1403 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1404 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1405 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1406 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1407 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1408 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1409 = (dtb_u_u1400).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1410 = (v_rootSetFor ctx) in (let dtb_u_u1411 = dtb_u_u1402 in (match dtb_u_u1411 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1412) -> (match dtb_u_u1412 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1413; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1414; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1415; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1416; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1417; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1418; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1419 } -> (let dtb_u_u1420 = ((v_namespaceImportsOf dtb_u_u1403) dtb_u_u1408) in (match ((Loader_dModules.v_validateImports dtb_u_u1413) dtb_u_u1420) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421) -> (let dtb_u_u1423 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1421)) in dtb_u_u1423)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1425) -> (let dtb_u_u1433 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1413) dtb_u_u1420) _u_ueffTok) in (match dtb_u_u1433 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434) -> (let dtb_u_u1436 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1434)) in dtb_u_u1436)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1438) -> (let dtb_u_u1446 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1410) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1420) ((B_dData_dList.v_append dtb_u_u1438) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1446 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1447) -> (let dtb_u_u1449 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1447)) in dtb_u_u1449)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1451) -> (let dtb_u_u1452 = ((Loader_dModules.v_normalizeImports dtb_u_u1451) dtb_u_u1420) in (match (v_withSelectors dtb_u_u1406) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1453) -> (let dtb_u_u1455 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1453)) in dtb_u_u1455)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1457) -> (match (((((((v_computeExports dtb_u_u1451) dtb_u_u1413) dtb_u_u1402) dtb_u_u1452) dtb_u_u1406) dtb_u_u1407) dtb_u_u1408) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1458) -> (let dtb_u_u1460 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1458)) in dtb_u_u1460)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1462) -> (let dtb_u_u1463 = dtb_u_u1404 in (let dtb_u_u1465 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1438; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1413; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1452; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1438; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1457; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1462; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1463; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1405; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1452) ((B_dData_dList.v_append dtb_u_u1415) dtb_u_u1408)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1413) dtb_u_u1409); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1462); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1401; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1457) }, dtb_u_u1451)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1465))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1135 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1135 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1214 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1473 : string) (dtb_u_u1476 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1477 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1478 : string) (dtb_u_u1479 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1479 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1480; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1481; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1482; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1483; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1484; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1485; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1486; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1487 } -> (let dtb_u_u1488 = ((v_namespaceImportsOf dtb_u_u1481) dtb_u_u1486) in (let dtb_u_u1489 = (let dtb_u_u1524 = dtb_u_u1480 in (match dtb_u_u1524 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1525) -> (match dtb_u_u1525 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1526; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1527; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1528; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1529; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1530; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1531; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1532 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1526; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1526 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1478; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1490 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1489) in (let dtb_u_u1491 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1489) in (let dtb_u_u1492 = (v_rootSetFor dtb_u_u1476) in (match ((Loader_dModules.v_validateImports dtb_u_u1490) dtb_u_u1488) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493) -> (let dtb_u_u1495 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493)) in (Obj.repr ((fun (dtb_u_u1496 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1495))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1497) -> (Obj.repr ((fun (dtb_u_u1502 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1505 = ((((((v_implicitPrelude_u_udirect dtb_u_u1473) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1476)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1476)) dtb_u_u1491) dtb_u_u1488) dtb_u_u1502) in (match dtb_u_u1505 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1506) -> (let dtb_u_u1508 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1506)) in dtb_u_u1508)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1510) -> (let dtb_u_u1518 = (((((((((v_loadAll_u_udirect dtb_u_u1473) v_loaderFuel) dtb_u_u1492) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1476)) (Loader_dModules.v_isAppSourcePath dtb_u_u1478)) dtb_u_u1477) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1488) dtb_u_u1510)) dtb_u_u1502) in (let dtb_u_u1520 = (match dtb_u_u1518 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1523) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1523; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1523) ((B_dData_dList.v_append dtb_u_u1488) dtb_u_u1510)) dtb_u_u1482) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1520))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1214 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1480; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1481; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1482; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1483; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1484; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1485; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1486; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1487 } -> (let dtb_u_u1488 = ((v_namespaceImportsOf dtb_u_u1481) dtb_u_u1486) in (let dtb_u_u1489 = (let dtb_u_u1524 = dtb_u_u1480 in (match dtb_u_u1524 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1525) -> (match dtb_u_u1525 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1526; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1527; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1528; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1529; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1530; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1531; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1532 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1526; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1526 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1490 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1489) in (let dtb_u_u1491 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1489) in (let dtb_u_u1492 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1490) dtb_u_u1488) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493) -> (let dtb_u_u1495 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493)) in dtb_u_u1495)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1497) -> (let dtb_u_u1505 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1491) dtb_u_u1488) _u_ueffTok) in (match dtb_u_u1505 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1506) -> (let dtb_u_u1508 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1506)) in dtb_u_u1508)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1510) -> (let dtb_u_u1518 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1492) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) (Loader_dModules.v_isAppSourcePath mc2)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1488) dtb_u_u1510)) _u_ueffTok) in (let dtb_u_u1520 = (match dtb_u_u1518 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1522))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1523) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1523; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1523) ((B_dData_dList.v_append dtb_u_u1488) dtb_u_u1510)) dtb_u_u1482) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1520))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1202 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1533 : string) (dtb_u_u1536 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1537 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1538 : string) (dtb_u_u1539 : string) -> (Obj.repr ((fun (dtb_u_u1544 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1547 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1533) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1538) dtb_u_u1539) dtb_u_u1544) in (match dtb_u_u1547 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1548) -> (let dtb_u_u1550 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1548)) in dtb_u_u1550)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1552) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1533) dtb_u_u1536) dtb_u_u1537) dtb_u_u1538) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1552)) dtb_u_u1544)
  | _ -> failwith "DT: impossible branch"
))))))

# 1202 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1547 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1547 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1548) -> (let dtb_u_u1550 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1548)) in dtb_u_u1550)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1552) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1552)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1244 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1553 : string) (dtb_u_u1556 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1557 : string) (dtb_u_u1558 : string) -> (Obj.repr ((fun (dtb_u_u1563 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1566 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1553) dtb_u_u1556) B_dData_dList.C_List_Nil) dtb_u_u1557) dtb_u_u1558) dtb_u_u1563) in (let dtb_u_u1568 = (match dtb_u_u1566 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1570) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1570))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1571) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1571)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1568))))))

# 1244 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1566 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1568 = (match dtb_u_u1566 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1570) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1570))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1571) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1571)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1568)))

# 1550 "Vuna/Compiler/Loader/Load.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiagnostic.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiagnostic.f_DiagEdit_editNewText = "" })

# 1473 "Vuna/Compiler/Loader/Load.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dErrorCatalog_dUsage.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1571 "Vuna/Compiler/Loader/Load.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (match dtb__628 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__629, dtb__630) -> (B_dData_dList.C_List__x58__x58_ (dtb__629, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__631) -> (B_dData_dList.C_List__x58__x58_ (dtb__631, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__632) -> (B_dData_dList.C_List__x58__x58_ (dtb__632, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__633, dtb__634) -> dtb__634
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1560 "Vuna/Compiler/Loader/Load.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1582 "Vuna/Compiler/Loader/Load.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1586 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__635, dtb__636) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_exportTargetOf dtb__635)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__636))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1446 "Vuna/Compiler/Loader/Load.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc7 : string B_dData_dList.t_List) (mc8 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__637, dtb__638) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__637))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__637)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__637)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__637)) then true else ((v_moduleDeclaresInstance mc1) dtb__637)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__637))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__637))) in ((Base_dCommon.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__638)) (fun (more : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__637), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1613 "Vuna/Compiler/Loader/Load.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__639, dtb__640, dtb__641, dtb__642, dtb__643, dtb__644, dtb__645) -> dtb__642
  | Frontend_dAst.C_Decl_DData (dtb__646, dtb__647, dtb__648, dtb__649, dtb__650, dtb__651, dtb__652, dtb__653, dtb__654, dtb__655) -> dtb__650
  | _ -> B_dData_dList.C_List_Nil
))

# 1618 "Vuna/Compiler/Loader/Load.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__656, dtb__657) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__658, dtb__659) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__660, dtb__661, dtb__662) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__663, dtb__664, dtb__665) -> ((mc0 mc1) dtb__663)
  | Frontend_dAst.C_Expr_EField (dtb__666, dtb__667, dtb__668) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__669, dtb__670, dtb__671, dtb__672) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__673, dtb__674, dtb__675) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__676, dtb__677, dtb__678, dtb__679) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__680, dtb__681, dtb__682, dtb__683, dtb__684, dtb__685) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__686, dtb__687, dtb__688) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__689, dtb__690, dtb__691) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__692, dtb__693) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__694, dtb__695) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__696, dtb__697) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__698, dtb__699) -> ((mc0 mc1) dtb__698)
  | _ -> failwith "DT: impossible branch"
))

# 1635 "Vuna/Compiler/Loader/Load.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__700, dtb__701, dtb__702) -> ((mc0 mc1) dtb__700)
  | Frontend_dAst.C_Pat_PStr (dtb__703, dtb__704) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__705, dtb__706) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__707, dtb__708, dtb__709) -> ((mc0 mc1) dtb__707)
  | Frontend_dAst.C_Pat_PWild (dtb__710) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__711, dtb__712, dtb__713) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__714, dtb__715) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1594 "Vuna/Compiler/Loader/Load.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1556 "Vuna/Compiler/Loader/Load.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1601 "Vuna/Compiler/Loader/Load.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1606 "Vuna/Compiler/Loader/Load.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1410 "Vuna/Compiler/Loader/Load.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) (macroCalls : string B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacroMap.v_macroBodyNamesOf sourceMacros)) in ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1385 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (macroCalls : string B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiagnostic.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__716) -> dtb__716
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (B_dData_dList.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dCompilerObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1366 "Vuna/Compiler/Loader/Load.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__717, dtb__718) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__717)) mc1) then ((Base_dCommon.v_bind (((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__717)) mc2)) mc3) dtb__718)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__717, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__717).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__717, dtb__718))) dtb__717))) (Loader_dModules.v_moduleDeclsOf dtb__717))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__717) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__719) -> dtb__719
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((((v_resolveModuleGo mc0) mc2) mc3) dtb__717) dtb__718) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__717)) mc2)) mc3) dtb__718)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1275 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__720; Loader_dModules.f_Project_projectEntryImports = dtb__721; Loader_dModules.f_Project_projectImplicitImports = dtb__722; Loader_dModules.f_Project_projectModules = dtb__723; Loader_dModules.f_Project_projectEntryPkg = dtb__724; Loader_dModules.f_Project_projectEntryFixities = dtb__725; Loader_dModules.f_Project_projectEntryMacros = dtb__726; Loader_dModules.f_Project_projectEntryName = dtb__727; Loader_dModules.f_Project_projectEntryModule = dtb__728; Loader_dModules.f_Project_projectEntryFacts = dtb__729 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__723) dtb__725) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__723) ((B_dData_dList.v_append dtb__721) dtb__722)) dtb__725) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__723) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__723) dtb__720) dtb__721) dtb__722) dtb__725) dtb__729) dtb__727) dtb__728) dtb__726)))) (fun (prep : t_MacroPrep) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__729) entryVisible)) dtb__720)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__727) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__723) dtb__724) dtb__728) ((B_dData_dList.v_append dtb__721) dtb__722)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__723) dtb__721) entryDecls) decls3) dtb__726) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_resolveModulesKeep mc0) mc1) tbl) prep) dtb__723)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiagnostic.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) })))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1263 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1267 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 722 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__730; f_RootSet_rootsDep = dtb__731; f_RootSet_rootsEntry = dtb__732; f_RootSet_rsEntryModule = dtb__733; f_RootSet_rsPackageName = dtb__734 } -> dtb__730
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__735; f_RootSet_rootsDep = dtb__736; f_RootSet_rootsEntry = dtb__737; f_RootSet_rsEntryModule = dtb__738; f_RootSet_rsPackageName = dtb__739 } -> dtb__736
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__740; f_RootSet_rootsDep = dtb__741; f_RootSet_rootsEntry = dtb__742; f_RootSet_rsEntryModule = dtb__743; f_RootSet_rsPackageName = dtb__744 } -> dtb__742
  | _ -> failwith "DT: impossible branch"
))

# 727 "Vuna/Compiler/Loader/Load.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__745; f_RootSet_rootsDep = dtb__746; f_RootSet_rootsEntry = dtb__747; f_RootSet_rsEntryModule = dtb__748; f_RootSet_rsPackageName = dtb__749 } -> dtb__748
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Compiler/Loader/Load.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__750; f_RootSet_rootsDep = dtb__751; f_RootSet_rootsEntry = dtb__752; f_RootSet_rsEntryModule = dtb__753; f_RootSet_rsPackageName = dtb__754 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 1257 "Vuna/Compiler/Loader/Load.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__755; f_ResolvedProject_rpDecls = dtb__756; f_ResolvedProject_rpModules = dtb__757 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 1258 "Vuna/Compiler/Loader/Load.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__758; f_ResolvedProject_rpDecls = dtb__759; f_ResolvedProject_rpModules = dtb__760 } -> dtb__759
  | _ -> failwith "DT: impossible branch"
))

# 1259 "Vuna/Compiler/Loader/Load.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__761; f_ResolvedProject_rpDecls = dtb__762; f_ResolvedProject_rpModules = dtb__763 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))

# 1289 "Vuna/Compiler/Loader/Load.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__764; f_MacroPrep_mpModules = dtb__765 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 1290 "Vuna/Compiler/Loader/Load.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__766; f_MacroPrep_mpModules = dtb__767 } -> dtb__767
  | _ -> failwith "DT: impossible branch"
))
