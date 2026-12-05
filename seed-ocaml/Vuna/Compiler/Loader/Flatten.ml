open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }
and t_ResolvedProject = { f_ResolvedProject_rpWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_ResolvedProject_rpDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_ResolvedProject_rpModules : Loader_dModules.t_Module B_dData_dList.t_List }
and t_MacroPrep = { f_MacroPrep_mpEnv : Loader_dMacro.t_MacroEnv; f_MacroPrep_mpModules : (string, Frontend_dAst.t_MacroDecl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }

# 66 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dSupport.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match ((Base_dObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiag.C_Check_ErrC (dtb__0) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiag.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let surface = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let errs = (B_dData_dTuple_dOps.v_secondOf dtb__1) in (match errs with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = parsed; B_dData_dTuple.f_Tuple2_t2_u1 = surface }))
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dSupport.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u22))))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dSupport.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dSupport.C_ParseMode_PmStrict))

# 54 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 81 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseHeaderWithPath = (fun (dtb_u_u31 : string) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (match ((Base_dObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource dtb_u_u34) dtb_u_u35))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty dtb_u_u34) dtb_u_u37))) in (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u39))))
  | Base_dDiag.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiag.C_Check_OkC (dtb_u_u41)) in (Obj.repr ((fun (dtb_u_u44 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u43))))
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseHeaderWithPath_u_udirect = (fun (nFs : string) (path : string) (src : string) _u_ueffTok -> (match ((Base_dObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource path) src))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb_u_u37))) in dtb_u_u39)
  | Base_dDiag.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiag.C_Check_OkC (dtb_u_u41)) in dtb_u_u43)
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (let key = (B_dData_dTuple_dOps.v_firstOf dtb__8) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_dedupeFixitiesGo dtb__9) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__9) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__8), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 143 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 123 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))))

# 166 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dSource.v_spanFile sp); ":"; (string_of_int (Base_dSource.v_spanStartLine sp)); ":"; (string_of_int (Base_dSource.v_spanStartCol sp))])))

# 93 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dTuple.f_Tuple2_t2_u1 = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dTuple.f_Tuple2_t2_u1 = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 112 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 117 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 174 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 190 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 215 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 207 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__120, dtb__121, dtb__122) -> (if (dtb__120 = mc0) then (v_kindEndsInType dtb__121) else ((v_typeKindAxiom mc0) dtb__119))
  | _ -> ((v_typeKindAxiom mc0) dtb__119)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if ((Frontend_dAst.v_ctorName dtb__123) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__123))) else ((v_findCtorNamed mc0) dtb__124))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__127; Frontend_dAst.f_ClassMethod_classMethodType = dtb__128; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__129 } -> (if (dtb__127 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__127)) else ((v_findMethodNamed mc0) dtb__126))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 257 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__173; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__173); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__174)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__175; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__175); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__176)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 275 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 312 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (if (if (if ((dtb__220).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__220).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__220).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__220, ((v_ctorEntriesOfType mc0) dtb__221))) else ((v_ctorEntriesOfType mc0) dtb__221))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Frontend_dAst.C_Decl_DRecord (dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (if (dtb__224 = mc0) then true else ((v_isRecordDecl mc0) dtb__223))
  | _ -> ((v_isRecordDecl mc0) dtb__223)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot target)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (let m = (Base_dSource.v_joinDots dtb__231) in (if (m = prefix) then ((v_isRecordDecl dtb__232) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> ((v_isRecordDecl dtb__232) (Loader_dModules.v_moduleDeclsOf dtb__233))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vuna/Compiler/Loader/Flatten.vuna"
let v_typeRefDominates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__234) -> (match dtb__234 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__235; Loader_dModules.f_ExportRef_refTarget = dtb__236; Loader_dModules.f_ExportRef_refParent = dtb__237 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (match dtb__238 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__239; Loader_dModules.f_ExportRef_refTarget = dtb__240; Loader_dModules.f_ExportRef_refParent = dtb__241 } -> (if (if (if (dtb__235 = "type") then (dtb__239 = "ctor") else false) then (dtb__236 = dtb__240) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__236) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Compiler/Loader/Flatten.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (match dtb__242 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__243; Loader_dModules.f_ExportRef_refTarget = dtb__244; Loader_dModules.f_ExportRef_refParent = dtb__245 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__243; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__244; Loader_dModules.f_ExportEntry_parent = dtb__245 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedTypeRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (match dtb__246 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__247; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__248 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__247); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 398 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__249, dtb__250) -> (match dtb__249 with
  | Frontend_dAst.C_Decl_DData (dtb__251, dtb__252, dtb__253, dtb__254, dtb__255, dtb__256, dtb__257, dtb__258, dtb__259, dtb__260) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__251) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__254)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__250))
  | Frontend_dAst.C_Decl_DRecord (dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266, dtb__267) -> (if (dtb__261 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__261) (B_dData_dList.C_List__x58__x58_ (dtb__261, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__250)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__250))
  | Frontend_dAst.C_Decl_DClass (dtb__268, dtb__269, dtb__270, dtb__271, dtb__272) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__268) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__271)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__250))
  | Frontend_dAst.C_Decl_DAxiom (dtb__273, dtb__274, dtb__275) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__250)
  | Frontend_dAst.C_Decl_DExtern (dtb__276, dtb__277, dtb__278, dtb__279) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__250)
  | Frontend_dAst.C_Decl_DSig (dtb__280, dtb__281, dtb__282, dtb__283) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__250)
  | Frontend_dAst.C_Decl_DFun (dtb__284, dtb__285, dtb__286, dtb__287) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__250)
  | Frontend_dAst.C_Decl_DInstance (dtb__288, dtb__289, dtb__290, dtb__291) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__250)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef2 = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingValueIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | B_dData_dList.C_List__x58__x58_ (dtb__292, dtb__293) -> (match dtb__293 with
  | B_dData_dList.C_List__x58__x58_ (dtb__294, dtb__295) -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__292).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__292).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 369 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__296) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__296); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Loader/Flatten.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 454 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 458 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 474 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 533 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (if ((Frontend_dAst.v_importName dtb__299) = mc1) then true else ((v_hasImportOf dtb__300) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 524 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__301 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__303, dtb__304, dtb__305) -> (if (if ((v_hasImportOf mc0) dtb__303) then true else ((v_hasImportOf mc2) dtb__303)) then (((v_namespaceImportsGo mc0) dtb__302) mc2) else (((v_namespaceImportsGo mc0) dtb__302) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__303; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__304; Frontend_dAst.f_Import_importRef = dtb__305 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__302) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 133 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 545 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__307 with
  | B_dData_dList.C_List_Nil -> dtb__306
  | _ -> (String.concat "" [dtb__306; ", "; (v_joinCommaNames dtb__307)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> (match dtb__309 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__308))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 426 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportBare = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__310; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__311 } -> (match dtb__310 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_ownOrImportedTypeRef tbl) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_ownOrImportedValueRef tbl) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> (Base_dDiag.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (if (((((v_typeRefDominates tbl) decls) prefix) tr) vr) then (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__310) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((((((v_exportSelective tbl) prefix) m) dtb__311) name) sp))))
)
  | _ -> failwith "DT: impossible branch"
))

# 478 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTypeAll = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__315; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__316 } -> (match dtb__315 with
  | B_dData_dList.C_List_Nil -> (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__317) -> (Base_dDiag.C_Check_OkC (dtb__317))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__315) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportType es) dtb__316) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__316; Loader_dModules.f_ExportEntry_target = (dtb__318).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__318).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dRn.v_rnAt2 sp) (Base_dDiagnostics_dRn.C_RnErr_TypeNotExported (dtb__316, m))) dtb__316) m)
  | _ -> failwith "DT: impossible branch"
))))))
)
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 574 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (if (if ((dtb__319).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__319).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__320) else (B_dData_dList.C_List__x58__x58_ (dtb__319, ((v_filterExportMembers mc0) dtb__320))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 550 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportItemEntries = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__321, dtb__322) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__321) (Frontend_dAst.v_nodeRefSpan dtb__322))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__323, dtb__324, dtb__325) -> ((Base_dCommon.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__323) (Frontend_dAst.v_nodeRefSpan dtb__325))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((v_filterExportMembers dtb__324) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__326, dtb__327) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__326) (Frontend_dAst.v_nodeRefSpan dtb__327))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__328, dtb__329, dtb__330) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__328)) (fun (m : string) -> (match dtb__329 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOfIn mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (if (dtb__331 = dtb__328) then (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__328) m), B_dData_dList.C_List_Nil)))) else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__328) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__331) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__332, dtb__333) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__332)) (fun (m : string) -> ((Loader_dModules.v_exportsOfIn mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 588 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__334, dtb__335) -> (let key = (v_exportEntryKey dtb__334) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> (((v_dedupeByFullKey dtb__335) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__335) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__334, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 608 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__337)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__338)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 597 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCommon.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 615 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (match dtb__339 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__340; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__341; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__342; Frontend_dAst.f_ModDecl_modDeclExports = dtb__343; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__344; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__345; Frontend_dAst.f_ModDecl_modDeclRef = dtb__346 } -> (if (dtb__340 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__346)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__340))) dtb__340))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 623 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__347, dtb__348) -> (match (dtb__347).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (B_dData_dList.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__347)), ((v_opaqueNamesOf mc0) dtb__348)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__348)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (B_dData_dList.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__347))), ((v_opaqueNamesOf mc0) dtb__348)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 634 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 644 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 648 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 666 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 670 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__351, dtb__352, dtb__353) -> (match dtb__352 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__354) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__351, dtb__354, (Frontend_dAst.v_detachedNodeRef dtb__353)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__351, (Frontend_dAst.v_detachedNodeRef dtb__353)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__351, (Frontend_dAst.v_detachedNodeRef dtb__353)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__355, dtb__356) -> (Frontend_dAst.C_ExportItem_XBare (dtb__355, (Frontend_dAst.v_detachedNodeRef dtb__356)))
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vuna/Compiler/Loader/Flatten.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (extraExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (extraReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (match dtb__357 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__358; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__359; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__360; Frontend_dAst.f_ModDecl_modDeclExports = dtb__361; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__362; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__363; Frontend_dAst.f_ModDecl_modDeclRef = dtb__364 } -> (if dtb__359 then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__364)) (Base_dDiagnostics_dRn.C_RnErr_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__365) -> (match dtb__365 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__366; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__367; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__368; Frontend_dAst.f_ModDecl_modDeclExports = dtb__369; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__370; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__371; Frontend_dAst.f_ModDecl_modDeclRef = dtb__372 } -> (if dtb__367 then (((((v_explicitExports modules) prefix) decls) imports) dtb__368) else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 676 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 696 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__373, dtb__374) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__373) = mc1) then (dtb__373).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__374) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__376 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u638 : string) (dtb_u_u641 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u642 : string) -> (Obj.repr ((fun (dtb_u_u647 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u650 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u638) dtb_u_u641) "Prelude") dtb_u_u642) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u647) in (let dtb_u_u651 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u650) in (let dtb_u_u653 = ((v_implicitPreludeDeps dtb_u_u642) ((B_dData_dList.v_filter (fun (dtb_u_u655 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u655))) <> dtb_u_u642))) dtb_u_u651)) in dtb_u_u653)))))))

# 701 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u650 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u651 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u650) in (let dtb_u_u653 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u655 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u655))) <> importerPkg))) dtb_u_u651)) in dtb_u_u653))))

# 685 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u656 : string) (dtb_u_u659 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u660 : string) (dtb_u_u661 : string) (dtb_u_u662 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u659) dtb_u_u660)) then (let dtb_u_u664 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u665 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u664)))) else (if (dtb_u_u661 = "Prelude") then (let dtb_u_u667 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u668 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u667)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u662)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u671 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u670)))) else (((v_implicitPreludeFrom dtb_u_u656) dtb_u_u659) dtb_u_u660)))))

# 685 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u664 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u664) else (if (currentName = "Prelude") then (let dtb_u_u667 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u667) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u670) else ((((v_implicitPreludeFrom_u_udirect nFs) roots) importerPkg) _u_ueffTok)))))

# 719 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 723 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 728 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 745 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 751 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__379), B_dData_dList.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 784 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__380, ((v_nsTakeLocal (mc0 - 1)) dtb__381))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u689 : string) (dtb_u_u692 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u693 : string) (dtb_u_u694 : string B_dData_dList.t_List) (dtb_u_u695 : int) -> (if (dtb_u_u695 < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u698 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u697)))) else (Obj.repr ((fun (dtb_u_u703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u689) dtb_u_u692) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694))) dtb_u_u693) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u703) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u695 })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect dtb_u_u689) dtb_u_u692) dtb_u_u693) dtb_u_u694) (dtb_u_u695 - 1)) dtb_u_u703))))))))
# 775 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u697) else (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 788 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385)) else ((v_nsDropLocal (mc0 - 1)) dtb__385))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 796 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u714 : string) (dtb_u_u717 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u718 : string) -> (match dtb_u_u717 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (Obj.repr ((fun (dtb_u_u725 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u714) ((Loader_dModules.v_modulePath dtb_u_u719) dtb_u_u718)) dtb_u_u725) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect dtb_u_u714) dtb_u_u720) dtb_u_u718) dtb_u_u725))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u733 = false in (Obj.repr ((fun (dtb_u_u734 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u733))))
  | _ -> failwith "DT: impossible branch"
))
# 796 "Vuna/Compiler/Loader/Flatten.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u719) mc1)) _u_ueffTok) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u720) mc1) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u733 = false in dtb_u_u733)
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 793 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 912 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 935 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 923 "Vuna/Compiler/Loader/Flatten.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dSource.t_Span) -> B_dData_dUnit.t_Unit Base_dDiag.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (match dtb__392 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__393; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__394; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__395; Frontend_dAst.f_ModDecl_modDeclExports = dtb__396; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__397; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__398; Frontend_dAst.f_ModDecl_modDeclRef = dtb__399 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__399)) else (if (dtb__393 <> mc1) then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__399)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__393))) dtb__393) else (if (if (if (if (if dtb__394 then true else (v_notEmptyList dtb__395)) then true else (v_notEmptyList dtb__396)) then true else (v_notEmptyList dtb__397)) then true else (v_notEmptyList dtb__398)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__399)) else (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vuna/Compiler/Loader/Flatten.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (if ((Base_dSource.v_normalizePath entry) = (Base_dSource.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__400))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__400) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__401))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vuna/Compiler/Loader/Flatten.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 970 "Vuna/Compiler/Loader/Flatten.vuna"
let v_preloadedImports = (fun (allowed : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__402))) names)
  | _ -> failwith "DT: impossible branch"
) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) visible))))

# 983 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (Frontend_dPackages_dPkg.v_packageExports dtb__403)
  | _ -> failwith "DT: impossible branch"
))

# 1325 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) (mc3 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__404, dtb__405) -> (let name = (Loader_dModules.v_moduleNameOf dtb__404) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__404) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__404)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__404).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__404)) } in ((Base_dCommon.v_bind ((Loader_dMacro.v_processDecls site) (dtb__404).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__405)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1322 "Vuna/Compiler/Loader/Flatten.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1369 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407) -> (match dtb__406 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__409 } -> (if (dtb__408 = mc1) then dtb__409 else ((v_defsOfModule dtb__407) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1373 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (if ((B_dData_dList.v_memName dtb__410) dtb__411) then (v_dedupeNameList dtb__411) else (B_dData_dList.C_List__x58__x58_ (dtb__410, (v_dedupeNameList dtb__411))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1359 "Vuna/Compiler/Loader/Flatten.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (own : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (B_dData_dList.C_List__x58__x58_ (own, (B_dData_dList.C_List__x58__x58_ (directDefs, (B_dData_dList.C_List__x58__x58_ (transitiveDefs, B_dData_dList.C_List_Nil))))))))))))

# 1348 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__412, dtb__413) -> (let name = (Loader_dModules.v_moduleNameOf dtb__412) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCommon.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (B_dData_dList.C_List__x58__x58_ (dtb__412, dtb__413))) (Loader_dModules.v_moduleAllImportsOf dtb__412)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__413) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1345 "Vuna/Compiler/Loader/Flatten.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) -> (((v_buildModuleTablesGo defs) modules) B_dData_dList.C_List_Nil))

# 1305 "Vuna/Compiler/Loader/Flatten.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (entryImports : Frontend_dAst.t_Import B_dData_dList.t_List) (entryImplicit : Frontend_dAst.t_Import B_dData_dList.t_List) (entryFixes : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCommon.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCommon.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1413 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (match dtb__414 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__417 } -> (if (dtb__416 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__417)) else ((v_lookupModuleMacros dtb__415) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1443 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1455 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1449 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__418))
  | _ -> failwith "DT: impossible branch"
))

# 1499 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__419, dtb__420) -> (B_dData_dList.C_List__x58__x58_ ((dtb__419).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__420)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1474 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1480 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1514 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__421, dtb__422) -> (if (if (dtb__421 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__421)) then true else ((v_anyNameSuffixIn mc0) dtb__422))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1509 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__423, dtb__424) -> (if ((v_anyNameSuffixIn dtb__423) mc1) then true else ((v_anyOpDeclared dtb__424) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1535 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__425, dtb__426) -> (B_dData_dList.C_List__x58__x58_ ((dtb__425).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__426)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1524 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__427, dtb__428, dtb__429, dtb__430) -> (B_dData_dList.C_List__x58__x58_ (dtb__427, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__431, dtb__432, dtb__433, dtb__434) -> (B_dData_dList.C_List__x58__x58_ (dtb__431, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__435, dtb__436, dtb__437) -> (B_dData_dList.C_List__x58__x58_ (dtb__435, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__438, dtb__439, dtb__440, dtb__441) -> (B_dData_dList.C_List__x58__x58_ (dtb__438, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__442, dtb__443, dtb__444, dtb__445) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__446, dtb__447, dtb__448, dtb__449, dtb__450) -> (B_dData_dList.C_List__x58__x58_ (dtb__446, (v_classMethodNames dtb__449)))
  | Frontend_dAst.C_Decl_DRecord (dtb__451, dtb__452, dtb__453, dtb__454, dtb__455, dtb__456, dtb__457) -> (B_dData_dList.C_List__x58__x58_ (dtb__451, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__458, dtb__459, dtb__460, dtb__461, dtb__462, dtb__463, dtb__464, dtb__465, dtb__466, dtb__467) -> (B_dData_dList.C_List__x58__x58_ (dtb__458, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1520 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__468, dtb__469) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__468)) (v_definedNamesOf dtb__469))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1505 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1539 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__470, dtb__471) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__470) mc0) then true else ((v_anyNameIn mc0) dtb__471))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1495 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1548 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> (dtb__472).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1554 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__473, dtb__474) -> (match dtb__473 with
  | Frontend_dAst.C_Decl_DInstance (dtb__475, dtb__476, dtb__477, dtb__478) -> true
  | _ -> (v_anyInstanceDecl dtb__474)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u938 : string) (dtb_u_u941 : int) (dtb_u_u942 : t_RootSet) (dtb_u_u943 : string) (dtb_u_u944 : bool) (dtb_u_u945 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u946 : string B_dData_dList.t_List) (dtb_u_u947 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u941 <= 0) then (let dtb_u_u949 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u950 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u949)))) else (match dtb_u_u947 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u952 = (Base_dDiag.C_Check_OkC (dtb_u_u945)) in (Obj.repr ((fun (dtb_u_u953 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u952))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u954, dtb_u_u955) -> (Obj.repr ((fun (dtb_u_u960 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u963 = (((((((((v_loadModule_u_udirect dtb_u_u938) (dtb_u_u941 - 1)) dtb_u_u942) dtb_u_u943) dtb_u_u944) dtb_u_u945) dtb_u_u946) dtb_u_u954) dtb_u_u960) in (match dtb_u_u963 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u964) -> (let dtb_u_u966 = (Base_dDiag.C_Check_ErrC (dtb_u_u964)) in dtb_u_u966)
  | Base_dDiag.C_Check_OkC (dtb_u_u968) -> (((((((((v_loadAll_u_udirect dtb_u_u938) (dtb_u_u941 - 1)) dtb_u_u942) dtb_u_u943) dtb_u_u944) dtb_u_u968) dtb_u_u946) dtb_u_u955) dtb_u_u960)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 803 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u969 : string) (dtb_u_u972 : int) (dtb_u_u973 : t_RootSet) (dtb_u_u974 : string) (dtb_u_u975 : bool) (dtb_u_u976 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u977 : string B_dData_dList.t_List) (dtb_u_u978 : Frontend_dAst.t_Import) -> (let dtb_u_u979 = (Frontend_dAst.v_importName dtb_u_u978) in (let dtb_u_u980 = (((v_visibleRootsOf dtb_u_u973) dtb_u_u975) dtb_u_u974) in (if (dtb_u_u972 <= 0) then (let dtb_u_u982 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u983 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u982)))) else (if (if ((dtb_u_u973).f_RootSet_rsEntryModule <> "") then (dtb_u_u979 = (dtb_u_u973).f_RootSet_rsEntryModule) else false) then (let dtb_u_u985 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u978)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u979))) dtb_u_u979)) in (Obj.repr ((fun (dtb_u_u986 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u985)))) else (match ((Loader_dModules.v_findModule dtb_u_u976) dtb_u_u979) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u987) -> (Obj.repr ((fun (dtb_u_u992 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u993 = Obj.obj ((if dtb_u_u975 then (let dtb_u_u996 = false in (Obj.repr ((fun (dtb_u_u997 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u996)))) else (((v_appModuleExists dtb_u_u969) dtb_u_u973) dtb_u_u979))) in (let dtb_u_u998 = (dtb_u_u993 dtb_u_u992) in (if dtb_u_u998 then (let dtb_u_u1000 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u978)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u979, (Loader_dModules.v_joinRootDirs dtb_u_u980)))) dtb_u_u979) (Loader_dModules.v_joinRootDirs dtb_u_u980))) in dtb_u_u1000) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u980) dtb_u_u974) dtb_u_u987) then (let dtb_u_u1003 = (Base_dDiag.C_Check_OkC (dtb_u_u976)) in dtb_u_u1003) else (let dtb_u_u1006 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u978)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u979, (Loader_dModules.v_modulePackageOf dtb_u_u987)))) dtb_u_u979) (Loader_dModules.v_modulePackageOf dtb_u_u987))) in dtb_u_u1006))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u979) dtb_u_u977) then (let dtb_u_u1009 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u978)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u979) dtb_u_u977)))) ((v_showCycle dtb_u_u979) dtb_u_u977))) in (Obj.repr ((fun (dtb_u_u1010 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1009)))) else (if (Loader_dModules.v_validModuleName dtb_u_u979) then (Obj.repr ((fun (dtb_u_u1015 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1018 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u969) dtb_u_u980) dtb_u_u979) dtb_u_u974) (Frontend_dAst.v_importSpan dtb_u_u978)) dtb_u_u1015) in (match dtb_u_u1018 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1019) -> (match (dtb_u_u978).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1021 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1021)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1023) -> (let dtb_u_u1031 = ((((((v_pathPrefixOf_u_udirect dtb_u_u969) dtb_u_u980) dtb_u_u974) (Base_dSource.v_splitOnDot dtb_u_u979)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u979)) - 1)) dtb_u_u1015) in (let dtb_u_u1032 = dtb_u_u1031 in (match dtb_u_u1032 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1033) -> (match dtb_u_u1033 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1034; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1035 } -> (let dtb_u_u1043 = (((((((((v_loadModule_u_udirect dtb_u_u969) (dtb_u_u972 - 1)) dtb_u_u973) dtb_u_u974) dtb_u_u975) dtb_u_u976) dtb_u_u977) { Frontend_dAst.f_Import_importName = dtb_u_u1034; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u978)) }) dtb_u_u1015) in (match dtb_u_u1043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1044) -> (let dtb_u_u1046 = (Base_dDiag.C_Check_ErrC (dtb_u_u1044)) in dtb_u_u1046)
  | Base_dDiag.C_Check_OkC (dtb_u_u1048) -> (match ((Loader_dModules.v_findModule dtb_u_u1048) dtb_u_u1034) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1050 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1050)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1052) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1048) dtb_u_u1034) ((v_nsDropLocal dtb_u_u1035) (Base_dSource.v_splitOnDot dtb_u_u979))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1054 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1054)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1056) -> (((((((((v_loadModule_u_udirect dtb_u_u969) (dtb_u_u972 - 1)) dtb_u_u973) dtb_u_u974) dtb_u_u975) dtb_u_u1048) dtb_u_u977) { Frontend_dAst.f_Import_importName = dtb_u_u1056; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u978)) }) dtb_u_u1015)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1058 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1058)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (let dtb_u_u1061 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1060) in (let dtb_u_u1062 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1060) in (let dtb_u_u1063 = (Loader_dModules.v_isAppRoot dtb_u_u1062) in (let dtb_u_u1064 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u979)) else 0) in (let dtb_u_u1072 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u969) dtb_u_u1061) dtb_u_u1015) in (let dtb_u_u1080 = ((((v_parseFileWithPath_u_udirect dtb_u_u969) dtb_u_u1061) dtb_u_u1072) dtb_u_u1015) in (match dtb_u_u1080 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1081) -> (let dtb_u_u1083 = (Base_dDiag.C_Check_ErrC (dtb_u_u1081)) in dtb_u_u1083)
  | Base_dDiag.C_Check_OkC (dtb_u_u1085) -> (let dtb_u_u1086 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1085) in (let dtb_u_u1087 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1085) in (let dtb_u_u1088 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1089 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1090 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1091 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1092 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1093 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1094 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1095 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1096 = ((v_namespaceImportsOf dtb_u_u1089) dtb_u_u1094) in (match ((v_validateModuleHeader dtb_u_u979) dtb_u_u1088) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiag.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiag.C_Check_OkC (dtb_u_u1101) -> (match ((Loader_dModules.v_validateImports dtb_u_u979) dtb_u_u1096) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1102) -> (let dtb_u_u1104 = (Base_dDiag.C_Check_ErrC (dtb_u_u1102)) in dtb_u_u1104)
  | Base_dDiag.C_Check_OkC (dtb_u_u1106) -> (let dtb_u_u1114 = ((((((v_implicitPrelude_u_udirect dtb_u_u969) (((v_visibleRootsOf dtb_u_u973) dtb_u_u1063) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062)) dtb_u_u979) dtb_u_u1096) dtb_u_u1015) in (match dtb_u_u1114 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1115) -> (let dtb_u_u1117 = (Base_dDiag.C_Check_ErrC (dtb_u_u1115)) in dtb_u_u1117)
  | Base_dDiag.C_Check_OkC (dtb_u_u1119) -> (let dtb_u_u1127 = (((((((((v_loadAll_u_udirect dtb_u_u969) (dtb_u_u972 - 1)) dtb_u_u973) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062)) dtb_u_u1063) dtb_u_u976) (B_dData_dList.C_List__x58__x58_ (dtb_u_u979, dtb_u_u977))) ((B_dData_dList.v_append dtb_u_u1096) dtb_u_u1119)) dtb_u_u1015) in (match dtb_u_u1127 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1128) -> (let dtb_u_u1130 = (Base_dDiag.C_Check_ErrC (dtb_u_u1128)) in dtb_u_u1130)
  | Base_dDiag.C_Check_OkC (dtb_u_u1132) -> (let dtb_u_u1133 = ((Loader_dModules.v_normalizeImports dtb_u_u1132) dtb_u_u1096) in (match (v_withSelectors dtb_u_u1092) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1134) -> (let dtb_u_u1136 = (Base_dDiag.C_Check_ErrC (dtb_u_u1134)) in dtb_u_u1136)
  | Base_dDiag.C_Check_OkC (dtb_u_u1138) -> (match (((((((v_computeExports dtb_u_u1132) dtb_u_u979) dtb_u_u1088) dtb_u_u1133) dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1139) -> (let dtb_u_u1141 = (Base_dDiag.C_Check_ErrC (dtb_u_u1139)) in dtb_u_u1141)
  | Base_dDiag.C_Check_OkC (dtb_u_u1143) -> (let dtb_u_u1144 = dtb_u_u1090 in (let dtb_u_u1146 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u979; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1133; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1119; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1138; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1143; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1144; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1091; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1133) dtb_u_u1088)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1133) dtb_u_u1094)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u979) dtb_u_u1095); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1143); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1087; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1138) }, dtb_u_u1132)))) in dtb_u_u1146))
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
))))) else (let dtb_u_u1149 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u978)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u979))) dtb_u_u979)) in (Obj.repr ((fun (dtb_u_u1150 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1149))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 761 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u949 = (Base_dDiag.v_icFuel "loader") in dtb_u_u949) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u952 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u952)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u954, dtb_u_u955) -> (let dtb_u_u963 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u954) _u_ueffTok) in (match dtb_u_u963 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u964) -> (let dtb_u_u966 = (Base_dDiag.C_Check_ErrC (dtb_u_u964)) in dtb_u_u966)
  | Base_dDiag.C_Check_OkC (dtb_u_u968) -> (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u968) stack) dtb_u_u955) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 803 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u979 = (Frontend_dAst.v_importName imp) in (let dtb_u_u980 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u982 = (Base_dDiag.v_icFuel "loader") in dtb_u_u982) else (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u979 = (rset).f_RootSet_rsEntryModule) else false) then (let dtb_u_u985 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u979))) dtb_u_u979)) in dtb_u_u985) else (match ((Loader_dModules.v_findModule modules) dtb_u_u979) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u987) -> (let dtb_u_u993 = Obj.obj ((if allowApp then (let dtb_u_u996 = false in (Obj.repr ((fun (dtb_u_u997 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u996)))) else (((v_appModuleExists nFs) rset) dtb_u_u979))) in (let dtb_u_u998 = (dtb_u_u993 _u_ueffTok) in (if dtb_u_u998 then (let dtb_u_u1000 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u979, (Loader_dModules.v_joinRootDirs dtb_u_u980)))) dtb_u_u979) (Loader_dModules.v_joinRootDirs dtb_u_u980))) in dtb_u_u1000) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u980) importerPkg) dtb_u_u987) then (let dtb_u_u1003 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u1003) else (let dtb_u_u1006 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u979, (Loader_dModules.v_modulePackageOf dtb_u_u987)))) dtb_u_u979) (Loader_dModules.v_modulePackageOf dtb_u_u987))) in dtb_u_u1006)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u979) stack) then (let dtb_u_u1009 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u979) stack)))) ((v_showCycle dtb_u_u979) stack))) in dtb_u_u1009) else (if (Loader_dModules.v_validModuleName dtb_u_u979) then (let dtb_u_u1018 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u980) dtb_u_u979) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u1018 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1019) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1021 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1021)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1023) -> (let dtb_u_u1031 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u980) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u979)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u979)) - 1)) _u_ueffTok) in (let dtb_u_u1032 = dtb_u_u1031 in (match dtb_u_u1032 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1033) -> (match dtb_u_u1033 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1034; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1035 } -> (let dtb_u_u1043 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1034; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u1043 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1044) -> (let dtb_u_u1046 = (Base_dDiag.C_Check_ErrC (dtb_u_u1044)) in dtb_u_u1046)
  | Base_dDiag.C_Check_OkC (dtb_u_u1048) -> (match ((Loader_dModules.v_findModule dtb_u_u1048) dtb_u_u1034) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1050 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1050)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1052) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1048) dtb_u_u1034) ((v_nsDropLocal dtb_u_u1035) (Base_dSource.v_splitOnDot dtb_u_u979))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1054 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1054)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1056) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1048) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1056; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1058 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1058)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (let dtb_u_u1061 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1060) in (let dtb_u_u1062 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1060) in (let dtb_u_u1063 = (Loader_dModules.v_isAppRoot dtb_u_u1062) in (let dtb_u_u1064 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u979)) else 0) in (let dtb_u_u1072 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1061) _u_ueffTok) in (let dtb_u_u1080 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u1061) dtb_u_u1072) _u_ueffTok) in (match dtb_u_u1080 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1081) -> (let dtb_u_u1083 = (Base_dDiag.C_Check_ErrC (dtb_u_u1081)) in dtb_u_u1083)
  | Base_dDiag.C_Check_OkC (dtb_u_u1085) -> (let dtb_u_u1086 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1085) in (let dtb_u_u1087 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1085) in (let dtb_u_u1088 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1089 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1090 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1091 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1092 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1093 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1094 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1095 = (dtb_u_u1086).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1096 = ((v_namespaceImportsOf dtb_u_u1089) dtb_u_u1094) in (match ((v_validateModuleHeader dtb_u_u979) dtb_u_u1088) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiag.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiag.C_Check_OkC (dtb_u_u1101) -> (match ((Loader_dModules.v_validateImports dtb_u_u979) dtb_u_u1096) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1102) -> (let dtb_u_u1104 = (Base_dDiag.C_Check_ErrC (dtb_u_u1102)) in dtb_u_u1104)
  | Base_dDiag.C_Check_OkC (dtb_u_u1106) -> (let dtb_u_u1114 = ((((((v_implicitPrelude_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1063) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062)) dtb_u_u979) dtb_u_u1096) _u_ueffTok) in (match dtb_u_u1114 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1115) -> (let dtb_u_u1117 = (Base_dDiag.C_Check_ErrC (dtb_u_u1115)) in dtb_u_u1117)
  | Base_dDiag.C_Check_OkC (dtb_u_u1119) -> (let dtb_u_u1127 = (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062)) dtb_u_u1063) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u979, stack))) ((B_dData_dList.v_append dtb_u_u1096) dtb_u_u1119)) _u_ueffTok) in (match dtb_u_u1127 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1128) -> (let dtb_u_u1130 = (Base_dDiag.C_Check_ErrC (dtb_u_u1128)) in dtb_u_u1130)
  | Base_dDiag.C_Check_OkC (dtb_u_u1132) -> (let dtb_u_u1133 = ((Loader_dModules.v_normalizeImports dtb_u_u1132) dtb_u_u1096) in (match (v_withSelectors dtb_u_u1092) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1134) -> (let dtb_u_u1136 = (Base_dDiag.C_Check_ErrC (dtb_u_u1134)) in dtb_u_u1136)
  | Base_dDiag.C_Check_OkC (dtb_u_u1138) -> (match (((((((v_computeExports dtb_u_u1132) dtb_u_u979) dtb_u_u1088) dtb_u_u1133) dtb_u_u1092) dtb_u_u1093) dtb_u_u1094) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1139) -> (let dtb_u_u1141 = (Base_dDiag.C_Check_ErrC (dtb_u_u1139)) in dtb_u_u1141)
  | Base_dDiag.C_Check_OkC (dtb_u_u1143) -> (let dtb_u_u1144 = dtb_u_u1090 in (let dtb_u_u1146 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u979; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1062); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1133; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1119; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1138; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1143; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1144; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1091; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1133) dtb_u_u1088)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1133) dtb_u_u1094)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u979) dtb_u_u1095); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1143); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1087; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1138) }, dtb_u_u1132)))) in dtb_u_u1146))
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
)) else (let dtb_u_u1149 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u979))) dtb_u_u979)) in dtb_u_u1149)))
  | _ -> failwith "DT: impossible branch"
))))))

# 993 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1151 : string) (dtb_u_u1154 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1155 : t_RootSet) (dtb_u_u1156 : string) (dtb_u_u1157 : bool) (dtb_u_u1158 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1159 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1160 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1161 : bool) -> (Obj.repr ((fun (dtb_u_u1166 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1169 = (((((((((v_loadAll_u_udirect dtb_u_u1151) v_loaderFuel) dtb_u_u1155) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1154)) dtb_u_u1157) dtb_u_u1158) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1159) ((B_dData_dList.v_append dtb_u_u1160) ((v_preloadedImports (v_rootExportsOf dtb_u_u1154)) dtb_u_u1158)))) dtb_u_u1166) in (match dtb_u_u1169 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1170) -> (let dtb_u_u1172 = (Base_dDiag.C_Check_ErrC (dtb_u_u1170)) in dtb_u_u1172)
  | Base_dDiag.C_Check_OkC (dtb_u_u1174) -> (if dtb_u_u1161 then (((((((((v_loadAll_u_udirect dtb_u_u1151) v_loaderFuel) dtb_u_u1155) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1154)) false) dtb_u_u1174) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1154) dtb_u_u1156)) dtb_u_u1166) else (let dtb_u_u1176 = (Base_dDiag.C_Check_OkC (dtb_u_u1174)) in dtb_u_u1176))
  | _ -> failwith "DT: impossible branch"
))))))

# 993 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicit : Frontend_dAst.t_Import B_dData_dList.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1169 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1169 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1170) -> (let dtb_u_u1172 = (Base_dDiag.C_Check_ErrC (dtb_u_u1170)) in dtb_u_u1172)
  | Base_dDiag.C_Check_OkC (dtb_u_u1174) -> (if includeExports then (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1174) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1176 = (Base_dDiag.C_Check_OkC (dtb_u_u1174)) in dtb_u_u1176))
  | _ -> failwith "DT: impossible branch"
)))

# 1021 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedMode = (fun (dtb_u_u1178 : string) (dtb_u_u1181 : bool) (dtb_u_u1182 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1183 : string) (dtb_u_u1184 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1189 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1192 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1178) dtb_u_u1183) dtb_u_u1189) in (if dtb_u_u1192 then (let dtb_u_u1200 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1178) dtb_u_u1183) dtb_u_u1189) in (let dtb_u_u1208 = ((((v_parseFileWithPath_u_udirect dtb_u_u1178) dtb_u_u1183) dtb_u_u1200) dtb_u_u1189) in (match dtb_u_u1208 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1209) -> (let dtb_u_u1211 = (Base_dDiag.C_Check_ErrC (dtb_u_u1209)) in dtb_u_u1211)
  | Base_dDiag.C_Check_OkC (dtb_u_u1213) -> (let dtb_u_u1214 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1213) in (let dtb_u_u1215 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1213) in (let dtb_u_u1216 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1217 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1218 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1219 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1220 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1221 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1183) in (let dtb_u_u1222 = { (v_rootSetFor dtb_u_u1182) with f_RootSet_rsEntryModule = dtb_u_u1221 } in (match (((v_checkEntryHeader (fun (dtb_u_u1223 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1223)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u1183))) dtb_u_u1183)))) dtb_u_u1221) dtb_u_u1216) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1224) -> (let dtb_u_u1226 = (Base_dDiag.C_Check_ErrC (dtb_u_u1224)) in dtb_u_u1226)
  | Base_dDiag.C_Check_OkC (dtb_u_u1228) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1217) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1229) -> (let dtb_u_u1231 = (Base_dDiag.C_Check_ErrC (dtb_u_u1229)) in dtb_u_u1231)
  | Base_dDiag.C_Check_OkC (dtb_u_u1233) -> (let dtb_u_u1241 = ((((((v_implicitPrelude_u_udirect dtb_u_u1178) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1182)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1182)) "") dtb_u_u1217) dtb_u_u1189) in (match dtb_u_u1241 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1242) -> (let dtb_u_u1244 = (Base_dDiag.C_Check_ErrC (dtb_u_u1242)) in dtb_u_u1244)
  | Base_dDiag.C_Check_OkC (dtb_u_u1246) -> (let dtb_u_u1254 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1178) dtb_u_u1182) dtb_u_u1222) dtb_u_u1183) (Loader_dModules.v_isAppSourcePath dtb_u_u1183)) dtb_u_u1184) dtb_u_u1217) dtb_u_u1246) dtb_u_u1181) dtb_u_u1189) in (let dtb_u_u1256 = (match dtb_u_u1254 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1258) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1258))
  | Base_dDiag.C_Check_OkC (dtb_u_u1259) -> (let dtb_u_u1260 = ((Loader_dModules.v_normalizeImports dtb_u_u1259) dtb_u_u1217) in (match (v_withSelectors dtb_u_u1220) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1261) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1261))
  | Base_dDiag.C_Check_OkC (dtb_u_u1262) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1182)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1262; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1260; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1246; Loader_dModules.f_Project_projectModules = dtb_u_u1259; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1182); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1218; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1219; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1182)) dtb_u_u1183); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1221; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1215 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1256))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1264 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u1183))) dtb_u_u1183) in dtb_u_u1264)))))))

# 1021 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1192 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1192 then (let dtb_u_u1200 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1208 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1200) _u_ueffTok) in (match dtb_u_u1208 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1209) -> (let dtb_u_u1211 = (Base_dDiag.C_Check_ErrC (dtb_u_u1209)) in dtb_u_u1211)
  | Base_dDiag.C_Check_OkC (dtb_u_u1213) -> (let dtb_u_u1214 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1213) in (let dtb_u_u1215 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1213) in (let dtb_u_u1216 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1217 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1218 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1219 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1220 = (dtb_u_u1214).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1221 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1222 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1221 } in (match (((v_checkEntryHeader (fun (dtb_u_u1223 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1223)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1221) dtb_u_u1216) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1224) -> (let dtb_u_u1226 = (Base_dDiag.C_Check_ErrC (dtb_u_u1224)) in dtb_u_u1226)
  | Base_dDiag.C_Check_OkC (dtb_u_u1228) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1217) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1229) -> (let dtb_u_u1231 = (Base_dDiag.C_Check_ErrC (dtb_u_u1229)) in dtb_u_u1231)
  | Base_dDiag.C_Check_OkC (dtb_u_u1233) -> (let dtb_u_u1241 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1217) _u_ueffTok) in (match dtb_u_u1241 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1242) -> (let dtb_u_u1244 = (Base_dDiag.C_Check_ErrC (dtb_u_u1242)) in dtb_u_u1244)
  | Base_dDiag.C_Check_OkC (dtb_u_u1246) -> (let dtb_u_u1254 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1222) entry) (Loader_dModules.v_isAppSourcePath entry)) preloaded) dtb_u_u1217) dtb_u_u1246) includeExports) _u_ueffTok) in (let dtb_u_u1256 = (match dtb_u_u1254 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1258) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1258))
  | Base_dDiag.C_Check_OkC (dtb_u_u1259) -> (let dtb_u_u1260 = ((Loader_dModules.v_normalizeImports dtb_u_u1259) dtb_u_u1217) in (match (v_withSelectors dtb_u_u1220) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1261) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1261))
  | Base_dDiag.C_Check_OkC (dtb_u_u1262) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1262; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1260; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1246; Loader_dModules.f_Project_projectModules = dtb_u_u1259; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1218; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1219; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1221; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1215 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1256))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1264 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u1264))))

# 1013 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1013 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 906 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 906 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1017 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1017 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1072 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1283 : string) (dtb_u_u1286 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1287 : string B_dData_dList.t_List) (dtb_u_u1288 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1289 = ((B_dData_dList.v_map (fun (dtb_u_u1304 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1304; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1287) in (let dtb_u_u1290 = (v_rootSetFor dtb_u_u1286) in (Obj.repr ((fun (dtb_u_u1295 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1298 = (((((((((v_loadAll_u_udirect dtb_u_u1283) v_loaderFuel) dtb_u_u1290) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1286)) false) dtb_u_u1288) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1289) ((v_preloadedImports (v_rootExportsOf dtb_u_u1286)) dtb_u_u1288))) dtb_u_u1295) in (let dtb_u_u1300 = (match dtb_u_u1298 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1302) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1302))
  | Base_dDiag.C_Check_OkC (dtb_u_u1303) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1286)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1303; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1286); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1286); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1300))))))))

# 1072 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1289 = ((B_dData_dList.v_map (fun (dtb_u_u1304 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1304; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1290 = (v_rootSetFor ctx) in (let dtb_u_u1298 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1290) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1289) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1300 = (match dtb_u_u1298 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1302) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1302))
  | Base_dDiag.C_Check_OkC (dtb_u_u1303) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1303; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1300)))))

# 1069 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 1069 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1099 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1310 : string) (dtb_u_u1313 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1314 : string) (dtb_u_u1315 : string) (dtb_u_u1316 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1321 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1324 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1310) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1314) dtb_u_u1315) dtb_u_u1321) in (match dtb_u_u1324 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1325) -> (let dtb_u_u1327 = (Base_dDiag.C_Check_ErrC (dtb_u_u1325)) in dtb_u_u1327)
  | Base_dDiag.C_Check_OkC (dtb_u_u1329) -> (let dtb_u_u1330 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1329) in (let dtb_u_u1331 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1329) in (let dtb_u_u1332 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1333 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1334 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1335 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1336 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1337 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1314) in (let dtb_u_u1338 = { (v_rootSetFor dtb_u_u1313) with f_RootSet_rsEntryModule = dtb_u_u1337 } in (match (((v_checkEntryHeader (fun (dtb_u_u1339 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1314))) dtb_u_u1314))) dtb_u_u1337) dtb_u_u1332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1340) -> (let dtb_u_u1342 = (Base_dDiag.C_Check_ErrC (dtb_u_u1340)) in dtb_u_u1342)
  | Base_dDiag.C_Check_OkC (dtb_u_u1344) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1333) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_ErrC (dtb_u_u1345)) in dtb_u_u1347)
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> (let dtb_u_u1357 = ((((((v_implicitPrelude_u_udirect dtb_u_u1310) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1313)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1313)) dtb_u_u1337) dtb_u_u1333) dtb_u_u1321) in (match dtb_u_u1357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1358) -> (let dtb_u_u1360 = (Base_dDiag.C_Check_ErrC (dtb_u_u1358)) in dtb_u_u1360)
  | Base_dDiag.C_Check_OkC (dtb_u_u1362) -> (let dtb_u_u1370 = (((((((((v_loadAll_u_udirect dtb_u_u1310) v_loaderFuel) dtb_u_u1338) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1313)) (Loader_dModules.v_isAppSourcePath dtb_u_u1314)) dtb_u_u1316) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1333) ((B_dData_dList.v_append dtb_u_u1362) ((v_preloadedImports (v_rootExportsOf dtb_u_u1313)) dtb_u_u1316)))) dtb_u_u1321) in (let dtb_u_u1372 = (match dtb_u_u1370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1374))
  | Base_dDiag.C_Check_OkC (dtb_u_u1375) -> (let dtb_u_u1376 = ((Loader_dModules.v_normalizeImports dtb_u_u1375) dtb_u_u1333) in (match (v_withSelectors dtb_u_u1336) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1377))
  | Base_dDiag.C_Check_OkC (dtb_u_u1378) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1313)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1378; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1376; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1362; Loader_dModules.f_Project_projectModules = dtb_u_u1375; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1313); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1334; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1335; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1313)) dtb_u_u1314); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1337; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1331 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1372))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1099 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1324 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1324 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1325) -> (let dtb_u_u1327 = (Base_dDiag.C_Check_ErrC (dtb_u_u1325)) in dtb_u_u1327)
  | Base_dDiag.C_Check_OkC (dtb_u_u1329) -> (let dtb_u_u1330 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1329) in (let dtb_u_u1331 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1329) in (let dtb_u_u1332 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1333 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1334 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1335 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1336 = (dtb_u_u1330).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1337 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1338 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1337 } in (match (((v_checkEntryHeader (fun (dtb_u_u1339 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1337) dtb_u_u1332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1340) -> (let dtb_u_u1342 = (Base_dDiag.C_Check_ErrC (dtb_u_u1340)) in dtb_u_u1342)
  | Base_dDiag.C_Check_OkC (dtb_u_u1344) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1333) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_ErrC (dtb_u_u1345)) in dtb_u_u1347)
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> (let dtb_u_u1357 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1337) dtb_u_u1333) _u_ueffTok) in (match dtb_u_u1357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1358) -> (let dtb_u_u1360 = (Base_dDiag.C_Check_ErrC (dtb_u_u1358)) in dtb_u_u1360)
  | Base_dDiag.C_Check_OkC (dtb_u_u1362) -> (let dtb_u_u1370 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1338) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1333) ((B_dData_dList.v_append dtb_u_u1362) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1372 = (match dtb_u_u1370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1374) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1374))
  | Base_dDiag.C_Check_OkC (dtb_u_u1375) -> (let dtb_u_u1376 = ((Loader_dModules.v_normalizeImports dtb_u_u1375) dtb_u_u1333) in (match (v_withSelectors dtb_u_u1336) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1377))
  | Base_dDiag.C_Check_OkC (dtb_u_u1378) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1378; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1376; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1362; Loader_dModules.f_Project_projectModules = dtb_u_u1375; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1334; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1335; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1337; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1331 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1372))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1095 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1095 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1151 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1385 : string) (dtb_u_u1388 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1389 : string) (dtb_u_u1390 : string) (dtb_u_u1391 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1389) then (((((v_loadProjectSourceWithPreloaded dtb_u_u1385) dtb_u_u1388) dtb_u_u1389) dtb_u_u1390) dtb_u_u1391) else (Obj.repr ((fun (dtb_u_u1396 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1399 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1385) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1389) dtb_u_u1390) dtb_u_u1396) in (match dtb_u_u1399 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1400) -> (let dtb_u_u1402 = (Base_dDiag.C_Check_ErrC (dtb_u_u1400)) in dtb_u_u1402)
  | Base_dDiag.C_Check_OkC (dtb_u_u1404) -> (let dtb_u_u1405 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1404) in (let dtb_u_u1406 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1404) in (let dtb_u_u1407 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1408 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1409 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1410 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1411 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1412 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1413 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1414 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1415 = (v_rootSetFor dtb_u_u1388) in (let dtb_u_u1416 = dtb_u_u1407 in (match dtb_u_u1416 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1417) -> (match dtb_u_u1417 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1418; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1419; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1420; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1421; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1422; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1423; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1424 } -> (let dtb_u_u1425 = ((v_namespaceImportsOf dtb_u_u1408) dtb_u_u1413) in (match ((Loader_dModules.v_validateImports dtb_u_u1418) dtb_u_u1425) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1426) -> (let dtb_u_u1428 = (Base_dDiag.C_Check_ErrC (dtb_u_u1426)) in dtb_u_u1428)
  | Base_dDiag.C_Check_OkC (dtb_u_u1430) -> (let dtb_u_u1438 = ((((((v_implicitPrelude_u_udirect dtb_u_u1385) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1388)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1388)) dtb_u_u1418) dtb_u_u1425) dtb_u_u1396) in (match dtb_u_u1438 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1439) -> (let dtb_u_u1441 = (Base_dDiag.C_Check_ErrC (dtb_u_u1439)) in dtb_u_u1441)
  | Base_dDiag.C_Check_OkC (dtb_u_u1443) -> (let dtb_u_u1451 = (((((((((v_loadAll_u_udirect dtb_u_u1385) v_loaderFuel) dtb_u_u1415) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1388)) (Loader_dModules.v_isAppSourcePath dtb_u_u1389)) dtb_u_u1391) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1425) ((B_dData_dList.v_append dtb_u_u1443) ((v_preloadedImports (v_rootExportsOf dtb_u_u1388)) dtb_u_u1391)))) dtb_u_u1396) in (match dtb_u_u1451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1452) -> (let dtb_u_u1454 = (Base_dDiag.C_Check_ErrC (dtb_u_u1452)) in dtb_u_u1454)
  | Base_dDiag.C_Check_OkC (dtb_u_u1456) -> (let dtb_u_u1457 = ((Loader_dModules.v_normalizeImports dtb_u_u1456) dtb_u_u1425) in (match (v_withSelectors dtb_u_u1411) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1458) -> (let dtb_u_u1460 = (Base_dDiag.C_Check_ErrC (dtb_u_u1458)) in dtb_u_u1460)
  | Base_dDiag.C_Check_OkC (dtb_u_u1462) -> (match (((((((v_computeExports dtb_u_u1456) dtb_u_u1418) dtb_u_u1407) dtb_u_u1457) dtb_u_u1411) dtb_u_u1412) dtb_u_u1413) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1463) -> (let dtb_u_u1465 = (Base_dDiag.C_Check_ErrC (dtb_u_u1463)) in dtb_u_u1465)
  | Base_dDiag.C_Check_OkC (dtb_u_u1467) -> (let dtb_u_u1468 = dtb_u_u1409 in (let dtb_u_u1470 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1388)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1443; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1418; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1388); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1457; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1443; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1462; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1467; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1468; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1410; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1457) ((B_dData_dList.v_append dtb_u_u1420) dtb_u_u1413)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1418) dtb_u_u1414); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1467); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1406; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1462) }, dtb_u_u1456)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1388); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1388); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1470))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u1385) dtb_u_u1388) dtb_u_u1389) dtb_u_u1390) dtb_u_u1391) dtb_u_u1396)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1151 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1399 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1399 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1400) -> (let dtb_u_u1402 = (Base_dDiag.C_Check_ErrC (dtb_u_u1400)) in dtb_u_u1402)
  | Base_dDiag.C_Check_OkC (dtb_u_u1404) -> (let dtb_u_u1405 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1404) in (let dtb_u_u1406 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1404) in (let dtb_u_u1407 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1408 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1409 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1410 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1411 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1412 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1413 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1414 = (dtb_u_u1405).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1415 = (v_rootSetFor ctx) in (let dtb_u_u1416 = dtb_u_u1407 in (match dtb_u_u1416 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1417) -> (match dtb_u_u1417 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1418; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1419; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1420; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1421; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1422; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1423; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1424 } -> (let dtb_u_u1425 = ((v_namespaceImportsOf dtb_u_u1408) dtb_u_u1413) in (match ((Loader_dModules.v_validateImports dtb_u_u1418) dtb_u_u1425) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1426) -> (let dtb_u_u1428 = (Base_dDiag.C_Check_ErrC (dtb_u_u1426)) in dtb_u_u1428)
  | Base_dDiag.C_Check_OkC (dtb_u_u1430) -> (let dtb_u_u1438 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1418) dtb_u_u1425) _u_ueffTok) in (match dtb_u_u1438 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1439) -> (let dtb_u_u1441 = (Base_dDiag.C_Check_ErrC (dtb_u_u1439)) in dtb_u_u1441)
  | Base_dDiag.C_Check_OkC (dtb_u_u1443) -> (let dtb_u_u1451 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1415) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1425) ((B_dData_dList.v_append dtb_u_u1443) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1451 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1452) -> (let dtb_u_u1454 = (Base_dDiag.C_Check_ErrC (dtb_u_u1452)) in dtb_u_u1454)
  | Base_dDiag.C_Check_OkC (dtb_u_u1456) -> (let dtb_u_u1457 = ((Loader_dModules.v_normalizeImports dtb_u_u1456) dtb_u_u1425) in (match (v_withSelectors dtb_u_u1411) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1458) -> (let dtb_u_u1460 = (Base_dDiag.C_Check_ErrC (dtb_u_u1458)) in dtb_u_u1460)
  | Base_dDiag.C_Check_OkC (dtb_u_u1462) -> (match (((((((v_computeExports dtb_u_u1456) dtb_u_u1418) dtb_u_u1407) dtb_u_u1457) dtb_u_u1411) dtb_u_u1412) dtb_u_u1413) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1463) -> (let dtb_u_u1465 = (Base_dDiag.C_Check_ErrC (dtb_u_u1463)) in dtb_u_u1465)
  | Base_dDiag.C_Check_OkC (dtb_u_u1467) -> (let dtb_u_u1468 = dtb_u_u1409 in (let dtb_u_u1470 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1443; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1418; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1457; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1443; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1462; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1467; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1468; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1410; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1457) ((B_dData_dList.v_append dtb_u_u1420) dtb_u_u1413)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1418) dtb_u_u1414); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1467); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1406; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1462) }, dtb_u_u1456)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1470))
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

# 1147 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1147 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1226 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1478 : string) (dtb_u_u1481 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1482 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1483 : string) (dtb_u_u1484 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1484 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1485; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1486; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1487; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1488; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1489; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1490; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1491; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1492 } -> (let dtb_u_u1493 = ((v_namespaceImportsOf dtb_u_u1486) dtb_u_u1491) in (let dtb_u_u1494 = (let dtb_u_u1529 = dtb_u_u1485 in (match dtb_u_u1529 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1530) -> (match dtb_u_u1530 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1531; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1532; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1533; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1534; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1535; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1536; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1537 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1531; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1531 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1483; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1495 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1494) in (let dtb_u_u1496 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1494) in (let dtb_u_u1497 = (v_rootSetFor dtb_u_u1481) in (match ((Loader_dModules.v_validateImports dtb_u_u1495) dtb_u_u1493) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1498) -> (let dtb_u_u1500 = (Base_dDiag.C_Check_ErrC (dtb_u_u1498)) in (Obj.repr ((fun (dtb_u_u1501 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1500))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1502) -> (Obj.repr ((fun (dtb_u_u1507 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1510 = ((((((v_implicitPrelude_u_udirect dtb_u_u1478) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1481)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1481)) dtb_u_u1496) dtb_u_u1493) dtb_u_u1507) in (match dtb_u_u1510 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1511) -> (let dtb_u_u1513 = (Base_dDiag.C_Check_ErrC (dtb_u_u1511)) in dtb_u_u1513)
  | Base_dDiag.C_Check_OkC (dtb_u_u1515) -> (let dtb_u_u1523 = (((((((((v_loadAll_u_udirect dtb_u_u1478) v_loaderFuel) dtb_u_u1497) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1481)) (Loader_dModules.v_isAppSourcePath dtb_u_u1483)) dtb_u_u1482) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1493) dtb_u_u1515)) dtb_u_u1507) in (let dtb_u_u1525 = (match dtb_u_u1523 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1527) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1527))
  | Base_dDiag.C_Check_OkC (dtb_u_u1528) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1528; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1528) ((B_dData_dList.v_append dtb_u_u1493) dtb_u_u1515)) dtb_u_u1487) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1525))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1226 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1485; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1486; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1487; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1488; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1489; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1490; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1491; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1492 } -> (let dtb_u_u1493 = ((v_namespaceImportsOf dtb_u_u1486) dtb_u_u1491) in (let dtb_u_u1494 = (let dtb_u_u1529 = dtb_u_u1485 in (match dtb_u_u1529 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1530) -> (match dtb_u_u1530 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1531; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1532; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1533; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1534; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1535; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1536; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1537 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1531; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1531 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1495 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1494) in (let dtb_u_u1496 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1494) in (let dtb_u_u1497 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1495) dtb_u_u1493) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1498) -> (let dtb_u_u1500 = (Base_dDiag.C_Check_ErrC (dtb_u_u1498)) in dtb_u_u1500)
  | Base_dDiag.C_Check_OkC (dtb_u_u1502) -> (let dtb_u_u1510 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1496) dtb_u_u1493) _u_ueffTok) in (match dtb_u_u1510 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1511) -> (let dtb_u_u1513 = (Base_dDiag.C_Check_ErrC (dtb_u_u1511)) in dtb_u_u1513)
  | Base_dDiag.C_Check_OkC (dtb_u_u1515) -> (let dtb_u_u1523 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1497) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) (Loader_dModules.v_isAppSourcePath mc2)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1493) dtb_u_u1515)) _u_ueffTok) in (let dtb_u_u1525 = (match dtb_u_u1523 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1527) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1527))
  | Base_dDiag.C_Check_OkC (dtb_u_u1528) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1528; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1528) ((B_dData_dList.v_append dtb_u_u1493) dtb_u_u1515)) dtb_u_u1487) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1525))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1214 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1538 : string) (dtb_u_u1541 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1542 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1543 : string) (dtb_u_u1544 : string) -> (Obj.repr ((fun (dtb_u_u1549 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1552 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1538) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1543) dtb_u_u1544) dtb_u_u1549) in (match dtb_u_u1552 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1553) -> (let dtb_u_u1555 = (Base_dDiag.C_Check_ErrC (dtb_u_u1553)) in dtb_u_u1555)
  | Base_dDiag.C_Check_OkC (dtb_u_u1557) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1538) dtb_u_u1541) dtb_u_u1542) dtb_u_u1543) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1557)) dtb_u_u1549)
  | _ -> failwith "DT: impossible branch"
))))))

# 1214 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1552 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1552 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1553) -> (let dtb_u_u1555 = (Base_dDiag.C_Check_ErrC (dtb_u_u1553)) in dtb_u_u1555)
  | Base_dDiag.C_Check_OkC (dtb_u_u1557) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1557)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1256 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1558 : string) (dtb_u_u1561 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1562 : string) (dtb_u_u1563 : string) -> (Obj.repr ((fun (dtb_u_u1568 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1571 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1558) dtb_u_u1561) B_dData_dList.C_List_Nil) dtb_u_u1562) dtb_u_u1563) dtb_u_u1568) in (let dtb_u_u1573 = (match dtb_u_u1571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1575))
  | Base_dDiag.C_Check_OkC (dtb_u_u1576) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1576)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1573))))))

# 1256 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1571 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1573 = (match dtb_u_u1571 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1575) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1575))
  | Base_dDiag.C_Check_OkC (dtb_u_u1576) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1576)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1573)))

# 1562 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1485 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1583 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__634) -> (match dtb__634 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__635, dtb__636) -> (B_dData_dList.C_List__x58__x58_ (dtb__635, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__637) -> (B_dData_dList.C_List__x58__x58_ (dtb__637, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__638) -> (B_dData_dList.C_List__x58__x58_ (dtb__638, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__639, dtb__640) -> dtb__640
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1572 "Vuna/Compiler/Loader/Flatten.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1594 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1598 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__641, dtb__642) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_exportTargetOf dtb__641)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__642))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1458 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc7 : string B_dData_dList.t_List) (mc8 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__643, dtb__644) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__643))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__643)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__643)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__643)) then true else ((v_moduleDeclaresInstance mc1) dtb__643)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__643))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__643))) in ((Base_dCommon.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__644)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__643), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1625 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__645, dtb__646, dtb__647, dtb__648, dtb__649, dtb__650, dtb__651) -> dtb__648
  | Frontend_dAst.C_Decl_DData (dtb__652, dtb__653, dtb__654, dtb__655, dtb__656, dtb__657, dtb__658, dtb__659, dtb__660, dtb__661) -> dtb__656
  | _ -> B_dData_dList.C_List_Nil
))

# 1630 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__662, dtb__663) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__664, dtb__665) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__666, dtb__667, dtb__668) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__669, dtb__670, dtb__671) -> ((mc0 mc1) dtb__669)
  | Frontend_dAst.C_Expr_EField (dtb__672, dtb__673, dtb__674) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__675, dtb__676, dtb__677, dtb__678) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__679, dtb__680, dtb__681) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__682, dtb__683, dtb__684, dtb__685) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__686, dtb__687, dtb__688, dtb__689, dtb__690, dtb__691) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__692, dtb__693, dtb__694) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__695, dtb__696, dtb__697) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__698, dtb__699) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__700, dtb__701) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__702, dtb__703) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__704, dtb__705) -> ((mc0 mc1) dtb__704)
  | _ -> failwith "DT: impossible branch"
))

# 1647 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__706, dtb__707, dtb__708) -> ((mc0 mc1) dtb__706)
  | Frontend_dAst.C_Pat_PStr (dtb__709, dtb__710) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__711, dtb__712) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__713, dtb__714, dtb__715) -> ((mc0 mc1) dtb__713)
  | Frontend_dAst.C_Pat_PWild (dtb__716) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__717, dtb__718, dtb__719) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__720, dtb__721) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1606 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1568 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1613 "Vuna/Compiler/Loader/Flatten.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1618 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1422 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) (macroCalls : string B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacro.v_macroBodyNamesOf sourceMacros)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1397 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (macroCalls : string B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__722) -> dtb__722
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (B_dData_dList.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1378 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__723, dtb__724) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__723)) mc1) then ((Base_dCommon.v_bind (((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__723)) mc2)) mc3) dtb__724)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__723, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__723).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__723, dtb__724))) dtb__723))) (Loader_dModules.v_moduleDeclsOf dtb__723))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__723) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__725) -> dtb__725
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((((v_resolveModuleGo mc0) mc2) mc3) dtb__723) dtb__724) (Frontend_dMacro.v_macroCallNamesOfDecls decls2)) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__723)) mc2)) mc3) dtb__724)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1287 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__726; Loader_dModules.f_Project_projectEntryImports = dtb__727; Loader_dModules.f_Project_projectImplicitImports = dtb__728; Loader_dModules.f_Project_projectModules = dtb__729; Loader_dModules.f_Project_projectEntryPkg = dtb__730; Loader_dModules.f_Project_projectEntryFixities = dtb__731; Loader_dModules.f_Project_projectEntryMacros = dtb__732; Loader_dModules.f_Project_projectEntryName = dtb__733; Loader_dModules.f_Project_projectEntryModule = dtb__734; Loader_dModules.f_Project_projectEntryFacts = dtb__735 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__729) dtb__731) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__729) ((B_dData_dList.v_append dtb__727) dtb__728)) dtb__731) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__729) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__729) dtb__726) dtb__727) dtb__728) dtb__731) dtb__735) dtb__733) dtb__734) dtb__732)))) (fun (prep : t_MacroPrep) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__735) entryVisible)) dtb__726)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__733) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__729) dtb__730) dtb__734) ((B_dData_dList.v_append dtb__727) dtb__728)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__729) dtb__727) entryDecls) decls3) dtb__732) (Frontend_dMacro.v_macroCallNamesOfDecls decls2)) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_resolveModulesKeep mc0) mc1) tbl) prep) dtb__729)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) })))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1275 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1279 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 735 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__736; f_RootSet_rootsDep = dtb__737; f_RootSet_rootsEntry = dtb__738; f_RootSet_rsEntryModule = dtb__739; f_RootSet_rsPackageName = dtb__740 } -> dtb__736
  | _ -> failwith "DT: impossible branch"
))

# 736 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__741; f_RootSet_rootsDep = dtb__742; f_RootSet_rootsEntry = dtb__743; f_RootSet_rsEntryModule = dtb__744; f_RootSet_rsPackageName = dtb__745 } -> dtb__742
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__746; f_RootSet_rootsDep = dtb__747; f_RootSet_rootsEntry = dtb__748; f_RootSet_rsEntryModule = dtb__749; f_RootSet_rsPackageName = dtb__750 } -> dtb__748
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__751; f_RootSet_rootsDep = dtb__752; f_RootSet_rootsEntry = dtb__753; f_RootSet_rsEntryModule = dtb__754; f_RootSet_rsPackageName = dtb__755 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__756; f_RootSet_rootsDep = dtb__757; f_RootSet_rootsEntry = dtb__758; f_RootSet_rsEntryModule = dtb__759; f_RootSet_rsPackageName = dtb__760 } -> dtb__760
  | _ -> failwith "DT: impossible branch"
))

# 1269 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__761; f_ResolvedProject_rpDecls = dtb__762; f_ResolvedProject_rpModules = dtb__763 } -> dtb__761
  | _ -> failwith "DT: impossible branch"
))

# 1270 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__764; f_ResolvedProject_rpDecls = dtb__765; f_ResolvedProject_rpModules = dtb__766 } -> dtb__765
  | _ -> failwith "DT: impossible branch"
))

# 1271 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__767; f_ResolvedProject_rpDecls = dtb__768; f_ResolvedProject_rpModules = dtb__769 } -> dtb__769
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Loader/Flatten.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__770; f_MacroPrep_mpModules = dtb__771 } -> dtb__770
  | _ -> failwith "DT: impossible branch"
))

# 1302 "Vuna/Compiler/Loader/Flatten.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__772; f_MacroPrep_mpModules = dtb__773 } -> dtb__773
  | _ -> failwith "DT: impossible branch"
))
