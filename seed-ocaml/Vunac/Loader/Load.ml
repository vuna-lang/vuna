open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root Core.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root Core.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root Core.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string; f_RootSet_rsTestDir : string }
and t_ResolvedProject = { f_ResolvedProject_rpWarnings : Base_dDiagnostic.t_Diagnostic Core.t_List; f_ResolvedProject_rpDecls : Frontend_dAst.t_Decl Core.t_List; f_ResolvedProject_rpModules : Loader_dModules.t_Module Core.t_List }
and t_MacroPrep = { f_MacroPrep_mpEnv : Loader_dMacro.t_MacroEnv; f_MacroPrep_mpModules : (string, Frontend_dAst.t_MacroDecl Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List }

# 68 "Vunac/Loader/Load.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok Core.t_List) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__0) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiagnostic.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let surface = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let errs = (B_dData_dTuple_dOps.v_secondOf dtb__1) in (match errs with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = parsed; B_dData_dTuple.f_Tuple2_t2_u1 = surface }))
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Loader/Load.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dState.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun dtb_u_u23 -> dtb_u_u22))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun dtb_u_u27 -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Loader/Load.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vunac/Loader/Load.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dState.C_ParseMode_PmStrict))

# 56 "Vunac/Loader/Load.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 83 "Vunac/Loader/Load.vuna"
let v_parseHeaderWithPath = (fun (dtb_u_u31 : string) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource dtb_u_u34) dtb_u_u35))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u34) dtb_u_u37))) in (Obj.repr ((fun dtb_u_u40 -> dtb_u_u39))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in (Obj.repr ((fun dtb_u_u44 -> dtb_u_u43))))
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Loader/Load.vuna"
let v_parseHeaderWithPath_u_udirect = (fun (nFs : string) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource path) src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u37))) in dtb_u_u39)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in dtb_u_u43)
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vunac/Loader/Load.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__8, dtb__9) -> (let key = (B_dData_dTuple_dOps.v_firstOf dtb__8) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_dedupeFixitiesGo dtb__9) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__9) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) 1) mc1)) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__8), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 141 "Vunac/Loader/Load.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 145 "Vunac/Loader/Load.vuna"
let rec v_fixityClosureGo = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (names : string Core.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : Loader_dModules.t_Module Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = seen; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match names with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = seen; B_dData_dTuple.f_Tuple2_t2_u1 = acc }
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (match ((Loader_dModules.v_resolveModuleName modules) dtb__11) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__13) seen) then (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc) else (match ((Loader_dModules.v_findModule modules) dtb__13) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (let seen2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__13) true) seen) in (let inner = (((((v_fixityClosureGo (fuel - 1)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) (Loader_dModules.v_moduleAllImportsOf dtb__14))) seen2) acc) in (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) (B_dData_dTuple_dOps.v_firstOf inner)) (Core.C_List__x58__x58_ (dtb__14, (B_dData_dTuple_dOps.v_secondOf inner))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 125 "Vunac/Loader/Load.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil))))

# 168 "Vunac/Loader/Load.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dLoc.v_spanFile sp); ":"; (string_of_int (Base_dLoc.v_spanStartLine sp)); ":"; (string_of_int (Base_dLoc.v_spanStartCol sp))])))

# 95 "Vunac/Loader/Load.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module Core.t_List) (local : Frontend_dAst.t_FixityDecl Core.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dTuple.f_Tuple2_t2_u1 = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dTuple.f_Tuple2_t2_u1 = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil))

# 114 "Vunac/Loader/Load.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (local : Frontend_dAst.t_FixityDecl Core.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 119 "Vunac/Loader/Load.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module Core.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 176 "Vunac/Loader/Load.vuna"
let rec v_findOwnData = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__15, dtb__16) -> (match dtb__15 with
  | Frontend_dAst.C_Decl_DData (dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> (if (dtb__17 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__20) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DRecord (dtb__27, dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> (if (dtb__27 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__27; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (dtb__27, Core.C_List_Nil)) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DClass (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (if (dtb__34 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__37) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DAxiom (dtb__39, dtb__40, dtb__41) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DSig (dtb__42, dtb__43, dtb__44, dtb__45) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DFun (dtb__46, dtb__47, dtb__48, dtb__49) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DInstance (dtb__50, dtb__51, dtb__52, dtb__53) -> ((v_findOwnData mc0) dtb__16)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vunac/Loader/Load.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | Frontend_dAst.C_Decl_DFun (dtb__56, dtb__57, dtb__58, dtb__59) -> (if (dtb__56 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__55))
  | Frontend_dAst.C_Decl_DSig (dtb__60, dtb__61, dtb__62, dtb__63) -> (if (dtb__60 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__55))
  | Frontend_dAst.C_Decl_DAxiom (dtb__64, dtb__65, dtb__66) -> (if (dtb__64 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__55))
  | Frontend_dAst.C_Decl_DData (dtb__67, dtb__68, dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74, dtb__75, dtb__76) -> ((v_findOwnFn mc0) dtb__55)
  | Frontend_dAst.C_Decl_DRecord (dtb__77, dtb__78, dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> ((v_findOwnFn mc0) dtb__55)
  | Frontend_dAst.C_Decl_DClass (dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> ((v_findOwnFn mc0) dtb__55)
  | Frontend_dAst.C_Decl_DInstance (dtb__89, dtb__90, dtb__91, dtb__92) -> ((v_findOwnFn mc0) dtb__55)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vunac/Loader/Load.vuna"
let rec v_kindEndsInType = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__93, dtb__94) -> (if (dtb__93 = "Type") then true else false)
  | Frontend_dAst.C_Expr_EApp (dtb__95, dtb__96, dtb__97) -> (match dtb__95 with
  | Frontend_dAst.C_Expr_EVar (dtb__98, dtb__99) -> (if (dtb__98 = "->") then (match dtb__96 with
  | Core.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__101 with
  | Core.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__103 with
  | Core.C_List_Nil -> (v_kindEndsInType dtb__102)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EPi (dtb__104, dtb__105, dtb__106, dtb__107, dtb__108, dtb__109) -> (v_kindEndsInType dtb__108)
  | _ -> false
))

# 207 "Vunac/Loader/Load.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__112, dtb__113, dtb__114) -> (if (dtb__112 = mc0) then (v_kindEndsInType dtb__113) else ((v_typeKindAxiom mc0) dtb__111))
  | _ -> ((v_typeKindAxiom mc0) dtb__111)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vunac/Loader/Load.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__115, dtb__116) -> (if ((Frontend_dAst.v_ctorName dtb__115) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__115))) else ((v_findCtorNamed mc0) dtb__116))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vunac/Loader/Load.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__117, dtb__118) -> (match dtb__117 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__119; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__120; Frontend_dAst.f_ClassMethod_classMethodType = dtb__121; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__122 } -> (if (dtb__119 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__119)) else ((v_findMethodNamed mc0) dtb__118))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vunac/Loader/Load.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | Frontend_dAst.C_Decl_DData (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__128))) ((v_findOwnCtorNames mc0) dtb__124))
  | Frontend_dAst.C_Decl_DRecord (dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141) -> (if (dtb__135 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__135; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__135 }, ((v_findOwnCtorNames mc0) dtb__124))) else ((v_findOwnCtorNames mc0) dtb__124))
  | Frontend_dAst.C_Decl_DClass (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__142; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc0))) dtb__145))) ((v_findOwnCtorNames mc0) dtb__124))
  | Frontend_dAst.C_Decl_DAxiom (dtb__147, dtb__148, dtb__149) -> ((v_findOwnCtorNames mc0) dtb__124)
  | Frontend_dAst.C_Decl_DSig (dtb__150, dtb__151, dtb__152, dtb__153) -> ((v_findOwnCtorNames mc0) dtb__124)
  | Frontend_dAst.C_Decl_DFun (dtb__154, dtb__155, dtb__156, dtb__157) -> ((v_findOwnCtorNames mc0) dtb__124)
  | Frontend_dAst.C_Decl_DInstance (dtb__158, dtb__159, dtb__160, dtb__161) -> ((v_findOwnCtorNames mc0) dtb__124)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__162; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__162); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__163)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__164, dtb__165) -> (Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__164; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__164); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__165)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vunac/Loader/Load.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl Core.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 274 "Vunac/Loader/Load.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : string) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> (match dtb__166 with
  | Frontend_dAst.C_Decl_DData (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172, dtb__173, dtb__174, dtb__175, dtb__176, dtb__177) -> (if (dtb__168 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__168; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__168); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__168) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__171)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184) -> (if (dtb__178 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__178; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__178); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__178) (Core.C_List__x58__x58_ (dtb__178, Core.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__178)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3))
  | Frontend_dAst.C_Decl_DClass (dtb__185, dtb__186, dtb__187, dtb__188, dtb__189) -> (if (dtb__185 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__185; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__185); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__185) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__188)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__190, dtb__191, dtb__192) -> ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__193, dtb__194, dtb__195, dtb__196) -> ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__197, dtb__198, dtb__199, dtb__200) -> ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__201, dtb__202, dtb__203, dtb__204) -> ((((v_ownTypeEntries mc0) mc1) dtb__167) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__205, dtb__206) -> (if (if (if ((dtb__205).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__205).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__205).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (Core.C_List__x58__x58_ (dtb__205, ((v_ctorEntriesOfType mc0) dtb__206))) else ((v_ctorEntriesOfType mc0) dtb__206))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 341 "Vunac/Loader/Load.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__207, dtb__208) -> (match dtb__207 with
  | Frontend_dAst.C_Decl_DRecord (dtb__209, dtb__210, dtb__211, dtb__212, dtb__213, dtb__214, dtb__215) -> (if (dtb__209 = mc0) then true else ((v_isRecordDecl mc0) dtb__208))
  | _ -> ((v_isRecordDecl mc0) dtb__208)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vunac/Loader/Load.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl Core.t_List) (prefix : string) (target : string) -> (let m = (Base_dLoc.v_prefixOfName target) in (let base = (Base_dLoc.v_lastSeg target) in (if (m = prefix) then ((v_isRecordDecl base) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> ((v_isRecordDecl base) (Loader_dModules.v_moduleDeclsOf dtb__216))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))

# 321 "Vunac/Loader/Load.vuna"
let v_typeRefDominates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Frontend_dAst.t_Decl Core.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__218; Loader_dModules.f_ExportRef_refTarget = dtb__219; Loader_dModules.f_ExportRef_refParent = dtb__220 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__221) -> (match dtb__221 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__222; Loader_dModules.f_ExportRef_refTarget = dtb__223; Loader_dModules.f_ExportRef_refParent = dtb__224 } -> (if (if (if (dtb__218 = "type") then (dtb__222 = "ctor") else false) then (dtb__219 = dtb__223) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__219) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vunac/Loader/Load.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__225) -> (match dtb__225 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__226; Loader_dModules.f_ExportRef_refTarget = dtb__227; Loader_dModules.f_ExportRef_refParent = dtb__228 } -> (Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__226; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__227; Loader_dModules.f_ExportEntry_parent = dtb__228 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 354 "Vunac/Loader/Load.vuna"
let v_ownOrImportedTypeRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__230; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__231 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__230); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 395 "Vunac/Loader/Load.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__232, dtb__233) -> (match dtb__232 with
  | Frontend_dAst.C_Decl_DData (dtb__234, dtb__235, dtb__236, dtb__237, dtb__238, dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__234) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__237)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__233))
  | Frontend_dAst.C_Decl_DRecord (dtb__244, dtb__245, dtb__246, dtb__247, dtb__248, dtb__249, dtb__250) -> (if (dtb__244 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__244) (Core.C_List__x58__x58_ (dtb__244, Core.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__233)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__233))
  | Frontend_dAst.C_Decl_DClass (dtb__251, dtb__252, dtb__253, dtb__254, dtb__255) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__251) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__254)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__233))
  | Frontend_dAst.C_Decl_DAxiom (dtb__256, dtb__257, dtb__258) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__233)
  | Frontend_dAst.C_Decl_DSig (dtb__259, dtb__260, dtb__261, dtb__262) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__233)
  | Frontend_dAst.C_Decl_DFun (dtb__263, dtb__264, dtb__265, dtb__266) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__233)
  | Frontend_dAst.C_Decl_DInstance (dtb__267, dtb__268, dtb__269, dtb__270) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__233)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vunac/Loader/Load.vuna"
let v_ownOrImportedValueRef2 = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | Core.C_List_Nil -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingValueIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | Core.C_List__x58__x58_ (dtb__271, dtb__272) -> (match dtb__272 with
  | Core.C_List__x58__x58_ (dtb__273, dtb__274) -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousConstructorExport (name))) name)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__271).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__271).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 366 "Vunac/Loader/Load.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__275); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vunac/Loader/Load.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry Core.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 443 "Vunac/Loader/Load.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 447 "Vunac/Loader/Load.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 463 "Vunac/Loader/Load.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__276, dtb__277) -> false
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vunac/Loader/Load.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dLoc.t_Span) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name) else (Base_dDiagnostic.C_Check_OkC (entries)))))))))

# 517 "Vunac/Loader/Load.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__278, dtb__279) -> (if ((Frontend_dAst.v_importName dtb__278) = mc1) then true else ((v_hasImportOf dtb__279) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vunac/Loader/Load.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : Frontend_dAst.t_ExportItem Core.t_List) (mc2 : Frontend_dAst.t_Import Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__280, dtb__281) -> (match dtb__280 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__282, dtb__283, dtb__284) -> (if (if ((v_hasImportOf mc0) dtb__282) then true else ((v_hasImportOf mc2) dtb__282)) then (((v_namespaceImportsGo mc0) dtb__281) mc2) else (((v_namespaceImportsGo mc0) dtb__281) (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__282; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__283; Frontend_dAst.f_Import_importRef = dtb__284 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__281) mc2)
)
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vunac/Loader/Load.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import Core.t_List) (items : Frontend_dAst.t_ExportItem Core.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) Core.C_List_Nil))))

# 135 "Vunac/Loader/Load.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module Core.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 529 "Vunac/Loader/Load.vuna"
let rec v_joinCommaNames = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__285, dtb__286) -> (match dtb__286 with
  | Core.C_List_Nil -> dtb__285
  | _ -> (String.concat "" [dtb__285; ", "; (v_joinCommaNames dtb__286)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 522 "Vunac/Loader/Load.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import Core.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (prefix))) prefix)
  | Core.C_List__x58__x58_ (dtb__287, dtb__288) -> (match dtb__288 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__287))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 422 "Vunac/Loader/Load.vuna"
let v_exportBare = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (Core.v_not (Base_dLoc.v_containsDot name)) then ((Base_dCheck.v_bind (((((v_ownOrImportedTypeRef tbl) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind (((((v_ownOrImportedValueRef tbl) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (Base_dDiagnostic.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (if (((((v_typeRefDominates tbl) decls) prefix) tr) vr) then (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((((((v_exportSelective tbl) prefix) m) (Base_dLoc.v_lastSeg name)) name) sp)))))

# 467 "Vunac/Loader/Load.vuna"
let v_exportTypeAll = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (Core.v_not (Base_dLoc.v_containsDot name)) then (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (Base_dDiagnostic.C_Check_OkC (dtb__292))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let base = (Base_dLoc.v_lastSeg name) in (match ((Loader_dModules.v_findExportType es) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = base; Loader_dModules.f_ExportEntry_target = (dtb__293).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__293).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dResolve.v_rnAt2 sp) (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (base, m))) base) m)
  | _ -> failwith "DT: impossible branch"
))))))))

# 554 "Vunac/Loader/Load.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 558 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string Core.t_List) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__294, dtb__295) -> (if (if ((dtb__294).Loader_dModules.f_ExportEntry_kind = "ctor") then (Core.v_not ((B_dData_dList.v_memName (dtb__294).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__295) else (Core.C_List__x58__x58_ (dtb__294, ((v_filterExportMembers mc0) dtb__295))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vunac/Loader/Load.vuna"
let v_exportItemEntries = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : Frontend_dAst.t_Import Core.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__296, dtb__297) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__296) (Frontend_dAst.v_nodeRefSpan dtb__297))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__298, dtb__299, dtb__300) -> ((Base_dCheck.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__298) (Frontend_dAst.v_nodeRefSpan dtb__300))) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_filterExportMembers dtb__299) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__301, dtb__302) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__301) (Frontend_dAst.v_nodeRefSpan dtb__302))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__303, dtb__304, dtb__305) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__303)) (fun (m : string) -> (match dtb__304 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOfIn mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (if (dtb__306 = dtb__303) then (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (((v_namespaceEntry dtb__303) m), Core.C_List_Nil)))) else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (((v_namespaceEntry dtb__303) m), (Core.C_List__x58__x58_ (((v_namespaceEntry dtb__306) m), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__307, dtb__308) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__307)) (fun (m : string) -> ((Loader_dModules.v_exportsOfIn mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vunac/Loader/Load.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 572 "Vunac/Loader/Load.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry Core.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__309, dtb__310) -> (let key = (v_exportEntryKey dtb__309) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (((v_dedupeByFullKey dtb__310) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__310) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) 1) mc1)) (Core.C_List__x58__x58_ (dtb__309, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 566 "Vunac/Loader/Load.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry Core.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil))

# 592 "Vunac/Loader/Load.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : Frontend_dAst.t_Import Core.t_List) (mc4 : Frontend_dAst.t_ExportItem Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__312, dtb__313) -> ((Base_dCheck.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__312)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> ((Base_dCheck.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__313)) (fun (tail : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vunac/Loader/Load.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : Frontend_dAst.t_Import Core.t_List) (mc4 : Frontend_dAst.t_ExportItem Core.t_List) -> (match mc4 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCheck.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 599 "Vunac/Loader/Load.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (match dtb__314 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__315; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__316; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__317; Frontend_dAst.f_ModDecl_modDeclExports = dtb__318; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__319; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__320; Frontend_dAst.f_ModDecl_modDeclRef = dtb__321 } -> (if (dtb__315 = mc0) then (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit)) else (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__321)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__315))) dtb__315))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 607 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__322, dtb__323) -> (match (dtb__322).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (Core.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__322)), ((v_opaqueNamesOf mc0) dtb__323)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__323)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (Core.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__322))), ((v_opaqueNamesOf mc0) dtb__323)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 615 "Vunac/Loader/Load.vuna"
let v_abstractOpaquePrefix = ":"

# 618 "Vunac/Loader/Load.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 628 "Vunac/Loader/Load.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 632 "Vunac/Loader/Load.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 637 "Vunac/Loader/Load.vuna"
let v_isEntryMainExport = (fun (e : Loader_dModules.t_ExportEntry) -> ((e).Loader_dModules.f_ExportEntry_public <> Loader_dModules.v_entryMainName))

# 657 "Vunac/Loader/Load.vuna"
let v_replaceModule = (fun (new_ : Loader_dModules.t_Module) (modules : Loader_dModules.t_Module Core.t_List) -> (Core.C_List__x58__x58_ (new_, ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not ((Loader_dModules.v_moduleNameOf m) = (Loader_dModules.v_moduleNameOf new_))))) modules))))

# 674 "Vunac/Loader/Load.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 678 "Vunac/Loader/Load.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__326, dtb__327, dtb__328) -> (match dtb__327 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__329) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__326, dtb__329, (Frontend_dAst.v_detachedNodeRef dtb__328)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__326, (Frontend_dAst.v_detachedNodeRef dtb__328)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__326, (Frontend_dAst.v_detachedNodeRef dtb__328)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__330, dtb__331) -> (Frontend_dAst.C_ExportItem_XBare (dtb__330, (Frontend_dAst.v_detachedNodeRef dtb__331)))
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vunac/Loader/Load.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module Core.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (extraExports : Frontend_dAst.t_ExportSpec Core.t_List) (extraReexports : Frontend_dAst.t_ExportItem Core.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (match dtb__332 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__333; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__334; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__335; Frontend_dAst.f_ModDecl_modDeclExports = dtb__336; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__337; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__338; Frontend_dAst.f_ModDecl_modDeclRef = dtb__339 } -> (if dtb__334 then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__339)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> (match dtb__340 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__341; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__342; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__343; Frontend_dAst.f_ModDecl_modDeclExports = dtb__344; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__345; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__346; Frontend_dAst.f_ModDecl_modDeclRef = dtb__347 } -> (if dtb__342 then (((((v_explicitExports modules) prefix) decls) imports) dtb__343) else (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 684 "Vunac/Loader/Load.vuna"
let v_showCycle = (fun (name : string) (stack : string Core.t_List) -> (Base_dLoc.v_joinArrows (B_dData_dList.v_reverse (Core.C_List__x58__x58_ (name, stack)))))

# 691 "Vunac/Loader/Load.vuna"
let v_implicitImports = (fun (dtb_u_u606 : string) (dtb_u_u609 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u610 : string) (dtb_u_u611 : string) (dtb_u_u612 : Frontend_dAst.t_Import Core.t_List) -> (let dtb_u_u613 = (Loader_dModules.v_importModuleNames dtb_u_u612) in (let dtb_u_u615 = (Base_dDiagnostic.C_Check_OkC ((if (if (dtb_u_u611 = "Core") then true else ((B_dData_dList.v_memName "Core") dtb_u_u613)) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Core"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Core.C_List_Nil))))) in (Obj.repr ((fun dtb_u_u616 -> dtb_u_u615))))))

# 691 "Vunac/Loader/Load.vuna"
let v_implicitImports_u_udirect = (fun (nFs : string) (_uroots : Frontend_dPackages_dPkg.t_Root Core.t_List) (_uimporterPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (let dtb_u_u613 = (Loader_dModules.v_importModuleNames imports) in (let dtb_u_u615 = (Base_dDiagnostic.C_Check_OkC ((if (if (currentName = "Core") then true else ((B_dData_dList.v_memName "Core") dtb_u_u613)) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Core"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Core.C_List_Nil))))) in dtb_u_u615)))

# 700 "Vunac/Loader/Load.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCheck.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : Core.t_Unit) -> (Base_dDiagnostic.C_Check_OkC (project)))))

# 704 "Vunac/Loader/Load.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 709 "Vunac/Loader/Load.vuna"
let v_loaderFuel = 1048576

# 728 "Vunac/Loader/Load.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 735 "Vunac/Loader/Load.vuna"
let v_allowSelfAppOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) -> (if (Loader_dModules.v_isAppSourcePath label) then true else (if (Frontend_dPackages_dPkg.v_contextIsTest ctx) then (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> ((Frontend_dPackages_dPkg.v_isTestPathOf dtb__348) label)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false)))

# 746 "Vunac/Loader/Load.vuna"
let v_isSelfTestModule = (fun (rset : t_RootSet) (path : string) -> (if ((rset).f_RootSet_rsTestDir <> "") then (if (path = (rset).f_RootSet_rsTestDir) then true else ((B_dData_dString.v_startsWith ((rset).f_RootSet_rsTestDir ^ "/")) path)) else false))

# 751 "Vunac/Loader/Load.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let testDir = (if (Frontend_dPackages_dPkg.v_contextIsTest ctx) then ((Frontend_dPackages_dPkg.v_contextDir ctx) ^ "/test") else "") in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (Core.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__349), Core.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name; f_RootSet_rsTestDir = testDir }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name; f_RootSet_rsTestDir = testDir }
  | _ -> failwith "DT: impossible branch"
))))))

# 789 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__350, dtb__351) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__350, ((v_nsTakeLocal (mc0 - 1)) dtb__351))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vunac/Loader/Load.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u640 : string) (dtb_u_u643 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u644 : string) (dtb_u_u645 : string Core.t_List) (dtb_u_u646 : int) -> (if (dtb_u_u646 < 1) then (let dtb_u_u648 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u649 -> dtb_u_u648)))) else (Obj.repr ((fun dtb_u_u654 -> (let dtb_u_u657 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u640) dtb_u_u643) (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u646) dtb_u_u645))) dtb_u_u644) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u654) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u657)) then (let dtb_u_u659 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u646) dtb_u_u645)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u646 })) in dtb_u_u659) else ((((((v_pathPrefixOf_u_udirect dtb_u_u640) dtb_u_u643) dtb_u_u644) dtb_u_u645) (dtb_u_u646 - 1)) dtb_u_u654))))))))
# 780 "Vunac/Loader/Load.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (importerPkg : string) (segs : string Core.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u648 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u648) else (let dtb_u_u657 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) Core.C_List_Nil) Core.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u657)) then (let dtb_u_u659 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u659) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 793 "Vunac/Loader/Load.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__354, dtb__355) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__354, dtb__355)) else ((v_nsDropLocal (mc0 - 1)) dtb__355))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 801 "Vunac/Loader/Load.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u665 : string) (dtb_u_u668 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u669 : string) -> (match dtb_u_u668 with
  | Core.C_List__x58__x58_ (dtb_u_u670, dtb_u_u671) -> (Obj.repr ((fun dtb_u_u676 -> (let dtb_u_u679 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u665) ((Loader_dModules.v_modulePath dtb_u_u670) dtb_u_u669)) dtb_u_u676) in (if dtb_u_u679 then (let dtb_u_u681 = true in dtb_u_u681) else ((((v_appModuleExistsIn_u_udirect dtb_u_u665) dtb_u_u671) dtb_u_u669) dtb_u_u676))))))
  | Core.C_List_Nil -> (let dtb_u_u684 = false in (Obj.repr ((fun dtb_u_u685 -> dtb_u_u684))))
  | _ -> failwith "DT: impossible branch"
))
# 801 "Vunac/Loader/Load.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u670, dtb_u_u671) -> (let dtb_u_u679 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u670) mc1)) _u_ueffTok) in (if dtb_u_u679 then (let dtb_u_u681 = true in dtb_u_u681) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u671) mc1) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u684 = false in dtb_u_u684)
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vunac/Loader/Load.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 798 "Vunac/Loader/Load.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 810 "Vunac/Loader/Load.vuna"
let v_entryImportsItself = (fun (mc0 : t_RootSet) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__360, dtb__361) -> (dtb__360 = (mc0).f_RootSet_rsEntryModule)
  | _ -> failwith "DT: impossible branch"
))

# 929 "Vunac/Loader/Load.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((Core.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 952 "Vunac/Loader/Load.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__362, dtb__363) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 940 "Vunac/Loader/Load.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dLoc.t_Span) -> Core.t_Unit Base_dDiagnostic.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> (match dtb__364 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__365; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__366; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__367; Frontend_dAst.f_ModDecl_modDeclExports = dtb__368; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__369; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__370; Frontend_dAst.f_ModDecl_modDeclRef = dtb__371 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__371)) else (if (dtb__365 <> mc1) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__371)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__365))) dtb__365) else (if (if (if (if (if dtb__366 then true else (v_notEmptyList dtb__367)) then true else (v_notEmptyList dtb__368)) then true else (v_notEmptyList dtb__369)) then true else (v_notEmptyList dtb__370)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__371)) else (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 964 "Vunac/Loader/Load.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (if ((Base_dLoc.v_normalizePath entry) = (Base_dLoc.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__372))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__372) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__373))
  | _ -> failwith "DT: impossible branch"
) else Core.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 981 "Vunac/Loader/Load.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 987 "Vunac/Loader/Load.vuna"
let v_preloadedImports = (fun (allowed : string Core.t_List B_dData_dMaybe.t_Maybe) (pkg : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (let isEntry = (fun (mc0 : Loader_dModules.t_Module) -> (if ((Loader_dModules.v_modulePackageOf mc0) = pkg) then ((Loader_dModules.v_moduleNameOf mc0) = Loader_dModules.v_entryModuleName) else false)) in (let entryNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter isEntry) preloaded)) in (let otherNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not (isEntry m)))) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic Core.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__374) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__374))) otherNames)
  | _ -> failwith "DT: impossible branch"
) in (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append entryNames) visible)) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names)))))))

# 1007 "Vunac/Loader/Load.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__375) -> (Frontend_dPackages_dPkg.v_packageExports dtb__375)
  | _ -> failwith "DT: impossible branch"
))

# 1440 "Vunac/Loader/Load.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module Core.t_List) (mc3 : Loader_dModules.t_Module Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__376, dtb__377) -> (let name = (Loader_dModules.v_moduleNameOf dtb__376) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__376) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__376)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__376).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__376)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls site) (dtb__376).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef Core.t_List) -> ((Base_dCheck.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__377)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1437 "Vunac/Loader/Load.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1484 "Vunac/Loader/Load.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__378, dtb__379) -> (match dtb__378 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 } -> (if (dtb__380 = mc1) then dtb__381 else ((v_defsOfModule dtb__379) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1488 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> (if ((B_dData_dList.v_memName dtb__382) dtb__383) then (v_dedupeNameList dtb__383) else (Core.C_List__x58__x58_ (dtb__382, (v_dedupeNameList dtb__383))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1474 "Vunac/Loader/Load.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (own : Loader_dMacro.t_MacroDef Core.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (Core.C_List__x58__x58_ (own, (Core.C_List__x58__x58_ (directDefs, (Core.C_List__x58__x58_ (transitiveDefs, Core.C_List_Nil))))))))))))

# 1463 "Vunac/Loader/Load.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> (let name = (Loader_dModules.v_moduleNameOf dtb__384) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (Core.C_List__x58__x58_ (dtb__384, dtb__385))) (Loader_dModules.v_moduleAllImportsOf dtb__384)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__385) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1460 "Vunac/Loader/Load.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) -> (((v_buildModuleTablesGo defs) modules) Core.C_List_Nil))

# 1420 "Vunac/Loader/Load.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (entryDecls : Frontend_dAst.t_Decl Core.t_List) (entryImports : Frontend_dAst.t_Import Core.t_List) (entryImplicit : Frontend_dAst.t_Import Core.t_List) (entryFixes : Frontend_dAst.t_FixityDecl Core.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl Core.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef Core.t_List) -> ((Base_dCheck.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCheck.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1499 "Vunac/Loader/Load.vuna"
let v_desugarFuel = 1073741824

# 1536 "Vunac/Loader/Load.vuna"
let v_applyOne = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__386, dtb__387, dtb__388) -> (Frontend_dAst.C_Expr_EApp (dtb__386, ((B_dData_dList.v_append dtb__387) (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))), mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)), mc2))
))

# 1528 "Vunac/Loader/Load.vuna"
let v_desugarApplyNode = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__389, dtb__390, dtb__391) -> (match dtb__389 with
  | Frontend_dAst.C_Expr_EVar (dtb__392, dtb__393) -> (if (dtb__392 = "$") then (match dtb__390 with
  | Core.C_List__x58__x58_ (dtb__394, dtb__395) -> (match dtb__395 with
  | Core.C_List__x58__x58_ (dtb__396, dtb__397) -> (match dtb__397 with
  | Core.C_List_Nil -> (((v_applyOne dtb__394) dtb__396) dtb__391)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
) else (if (dtb__392 = "|>") then (match dtb__390 with
  | Core.C_List__x58__x58_ (dtb__398, dtb__399) -> (match dtb__399 with
  | Core.C_List__x58__x58_ (dtb__400, dtb__401) -> (match dtb__401 with
  | Core.C_List_Nil -> (((v_applyOne dtb__400) dtb__398) dtb__391)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
) else mc0))
  | _ -> mc0
)
  | _ -> mc0
))

# 1518 "Vunac/Loader/Load.vuna"
let rec v_desugarExprOk = (fun (fuel : int) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC (e)) else ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapExpr (fun (c : Frontend_dAst.t_Expr) -> ((v_desugarExprOk (fuel - 1)) c))) e)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((v_desugarApplyNode e2)))))))

# 1503 "Vunac/Loader/Load.vuna"
let rec v_desugarDecls = (fun (fuel : int) (ds : Frontend_dAst.t_Decl Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC (ds)) else ((Frontend_dAstWalk.v_mapDeclsWith (fun (d : Frontend_dAst.t_Decl) -> ((v_desugarDecl (fuel - 1)) d))) ds)))
# 1508 "Vunac/Loader/Load.vuna"
and v_desugarDecl = (fun (fuel : int) (d : Frontend_dAst.t_Decl) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC (d)) else (match d with
  | Frontend_dAst.C_Decl_DInstance (dtb__402, dtb__403, dtb__404, dtb__405) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapExprList (fun (e : Frontend_dAst.t_Expr) -> ((v_desugarExprOk (fuel - 1)) e))) dtb__402)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind ((v_desugarExprOk (fuel - 1)) dtb__403)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((v_desugarDecls (fuel - 1)) dtb__404)) (fun (methods2 : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, methods2, dtb__405))))))))))
  | _ -> (((((Frontend_dAstWalk.v_mapDeclWith (fun (e : Frontend_dAst.t_Expr) -> ((v_desugarExprOk (fuel - 1)) e))) (fun (p : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC (p)))) (fun (d2 : Frontend_dAst.t_Decl) -> (Base_dDiagnostic.C_Check_OkC (d2)))) (fun (cp : Frontend_dAst.t_ClassParam) -> (Base_dDiagnostic.C_Check_OkC (cp)))) d)
)))

# 1495 "Vunac/Loader/Load.vuna"
let v_desugarApplyOps = (fun (ds : Frontend_dAst.t_Decl Core.t_List) -> ((v_desugarDecls v_desugarFuel) ds))

# 1575 "Vunac/Loader/Load.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__406, dtb__407) -> (match dtb__406 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__409 } -> (if (dtb__408 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__409)) else ((v_lookupModuleMacros dtb__407) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1605 "Vunac/Loader/Load.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (Core.C_List__x58__x58_ (imp, Core.C_List_Nil)))))

# 1617 "Vunac/Loader/Load.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1611 "Vunac/Loader/Load.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__410) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__410))
  | _ -> failwith "DT: impossible branch"
))

# 1661 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (Core.C_List__x58__x58_ ((dtb__411).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__412)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1636 "Vunac/Loader/Load.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1642 "Vunac/Loader/Load.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (Core.C_List__x58__x58_ (imp, Core.C_List_Nil)))))

# 1676 "Vunac/Loader/Load.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__413, dtb__414) -> (if (if (dtb__413 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__413)) then true else ((v_anyNameSuffixIn mc0) dtb__414))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1671 "Vunac/Loader/Load.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__415, dtb__416) -> (if ((v_anyNameSuffixIn dtb__415) mc1) then true else ((v_anyOpDeclared dtb__416) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1696 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__417, dtb__418) -> (Core.C_List__x58__x58_ ((dtb__417).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__418)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1686 "Vunac/Loader/Load.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__419, dtb__420, dtb__421, dtb__422) -> (Core.C_List__x58__x58_ (dtb__419, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__423, dtb__424, dtb__425) -> (Core.C_List__x58__x58_ (dtb__423, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__426, dtb__427, dtb__428, dtb__429) -> (Core.C_List__x58__x58_ (dtb__426, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__430, dtb__431, dtb__432, dtb__433) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__434, dtb__435, dtb__436, dtb__437, dtb__438) -> (Core.C_List__x58__x58_ (dtb__434, (v_classMethodNames dtb__437)))
  | Frontend_dAst.C_Decl_DRecord (dtb__439, dtb__440, dtb__441, dtb__442, dtb__443, dtb__444, dtb__445) -> (Core.C_List__x58__x58_ (dtb__439, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__446, dtb__447, dtb__448, dtb__449, dtb__450, dtb__451, dtb__452, dtb__453, dtb__454, dtb__455) -> (Core.C_List__x58__x58_ (dtb__446, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1682 "Vunac/Loader/Load.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__456, dtb__457) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__456)) (v_definedNamesOf dtb__457))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1667 "Vunac/Loader/Load.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1700 "Vunac/Loader/Load.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__458, dtb__459) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__458) mc0) then true else ((v_anyNameIn mc0) dtb__459))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1657 "Vunac/Loader/Load.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1709 "Vunac/Loader/Load.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> (dtb__460).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1715 "Vunac/Loader/Load.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__461, dtb__462) -> (match dtb__461 with
  | Frontend_dAst.C_Decl_DInstance (dtb__463, dtb__464, dtb__465, dtb__466) -> true
  | _ -> (v_anyInstanceDecl dtb__462)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vunac/Loader/Load.vuna"
let v_entryModuleOfSource = (fun (pkg : string) (name : string) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (implicit : Frontend_dAst.t_Import Core.t_List) (sf : Frontend_dAst.t_SourceFile) (surface : Frontend_dCst.t_FixityFacts) -> (match (v_withSelectors (sf).Frontend_dAst.f_SourceFile_sourceFileDecls) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__467) -> (Base_dDiagnostic.C_Check_ErrC (dtb__467))
  | Base_dDiagnostic.C_Check_OkC (dtb__468) -> (match (((((((v_computeExports modules) name) (sf).Frontend_dAst.f_SourceFile_sourceFileModDecl) imports) dtb__468) (sf).Frontend_dAst.f_SourceFile_sourceFileExports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__469) -> (Base_dDiagnostic.C_Check_ErrC (dtb__469))
  | Base_dDiagnostic.C_Check_OkC (dtb__470) -> (let exports = ((B_dData_dList.v_filter v_isEntryMainExport) dtb__470) in (Base_dDiagnostic.C_Check_OkC ({ Loader_dModules.f_Module_moduleNameOf = name; Loader_dModules.f_Module_modulePackageOf = pkg; Loader_dModules.f_Module_moduleImportsOf = imports; Loader_dModules.f_Module_moduleImplicitImportsOf = implicit; Loader_dModules.f_Module_moduleDeclsOf = dtb__468; Loader_dModules.f_Module_moduleExportsOf = exports; Loader_dModules.f_Module_moduleFixitiesOf = (sf).Frontend_dAst.f_SourceFile_sourceFileFixities; Loader_dModules.f_Module_moduleMacrosOf = (sf).Frontend_dAst.f_SourceFile_sourceFileMacros; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames imports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf name) (sf).Frontend_dAst.f_SourceFile_sourceFileOpacity); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf exports); Loader_dModules.f_Module_moduleFixFactsOf = surface; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb__468) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vunac/Loader/Load.vuna"
let rec v_loadAllCore = (fun (dtb_u_u949 : string) (dtb_u_u952 : int) (dtb_u_u953 : t_RootSet) (dtb_u_u954 : string) (dtb_u_u955 : bool) (dtb_u_u956 : Loader_dModules.t_Module Core.t_List) (dtb_u_u957 : string Core.t_List) (dtb_u_u958 : Frontend_dAst.t_Import Core.t_List) -> (if (dtb_u_u952 <= 0) then (let dtb_u_u960 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun dtb_u_u961 -> dtb_u_u960)))) else (match dtb_u_u958 with
  | Core.C_List_Nil -> (let dtb_u_u963 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u956)) in (Obj.repr ((fun dtb_u_u964 -> dtb_u_u963))))
  | Core.C_List__x58__x58_ (dtb_u_u965, dtb_u_u966) -> (Obj.repr ((fun dtb_u_u971 -> (let dtb_u_u974 = (((((((((v_loadModule_u_udirect dtb_u_u949) (dtb_u_u952 - 1)) dtb_u_u953) dtb_u_u954) dtb_u_u955) dtb_u_u956) dtb_u_u957) dtb_u_u965) dtb_u_u971) in (match dtb_u_u974 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u975) -> (let dtb_u_u977 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u975)) in dtb_u_u977)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u979) -> (((((((((v_loadAllCore_u_udirect dtb_u_u949) (dtb_u_u952 - 1)) dtb_u_u953) dtb_u_u954) dtb_u_u955) dtb_u_u979) dtb_u_u957) dtb_u_u966) dtb_u_u971)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 814 "Vunac/Loader/Load.vuna"
and v_loadModule = (fun (dtb_u_u980 : string) (dtb_u_u983 : int) (dtb_u_u984 : t_RootSet) (dtb_u_u985 : string) (dtb_u_u986 : bool) (dtb_u_u987 : Loader_dModules.t_Module Core.t_List) (dtb_u_u988 : string Core.t_List) (dtb_u_u989 : Frontend_dAst.t_Import) -> (let dtb_u_u990 = (Frontend_dAst.v_importName dtb_u_u989) in (let dtb_u_u991 = (((v_visibleRootsOf dtb_u_u984) dtb_u_u986) dtb_u_u985) in (if (dtb_u_u983 <= 0) then (let dtb_u_u993 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun dtb_u_u994 -> dtb_u_u993)))) else (if (if (if ((dtb_u_u984).f_RootSet_rsEntryModule <> "") then (dtb_u_u990 = (dtb_u_u984).f_RootSet_rsEntryModule) else false) then (if (Core.v_not dtb_u_u986) then true else ((v_entryImportsItself dtb_u_u984) dtb_u_u988)) else false) then (let dtb_u_u996 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u989)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u990))) dtb_u_u990)) in (Obj.repr ((fun dtb_u_u997 -> dtb_u_u996)))) else (if ((B_dData_dList.v_memName dtb_u_u990) dtb_u_u988) then (let dtb_u_u999 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u989)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u990) dtb_u_u988)))) ((v_showCycle dtb_u_u990) dtb_u_u988))) in (Obj.repr ((fun dtb_u_u1000 -> dtb_u_u999)))) else (match ((Loader_dModules.v_findModule dtb_u_u987) dtb_u_u990) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1001) -> (Obj.repr ((fun dtb_u_u1006 -> (let dtb_u_u1007 = Obj.obj ((if dtb_u_u986 then (let dtb_u_u1010 = false in (Obj.repr ((fun dtb_u_u1011 -> dtb_u_u1010)))) else (((v_appModuleExists dtb_u_u980) dtb_u_u984) dtb_u_u990))) in (let dtb_u_u1012 = (dtb_u_u1007 dtb_u_u1006) in (if dtb_u_u1012 then (let dtb_u_u1014 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u989)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u990, (Loader_dModules.v_joinRootDirs dtb_u_u991)))) dtb_u_u990) (Loader_dModules.v_joinRootDirs dtb_u_u991))) in dtb_u_u1014) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u991) dtb_u_u985) dtb_u_u1001) then (let dtb_u_u1017 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u987)) in dtb_u_u1017) else (let dtb_u_u1020 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u989)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u990, (Loader_dModules.v_modulePackageOf dtb_u_u1001)))) dtb_u_u990) (Loader_dModules.v_modulePackageOf dtb_u_u1001))) in dtb_u_u1020))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u990) then (Obj.repr ((fun dtb_u_u1026 -> (let dtb_u_u1029 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u980) dtb_u_u991) dtb_u_u990) dtb_u_u985) (Frontend_dAst.v_importSpan dtb_u_u989)) dtb_u_u1026) in (match dtb_u_u1029 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030) -> (match (dtb_u_u989).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1032 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1032)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1034) -> (let dtb_u_u1035 = (Base_dLoc.v_splitOnDot dtb_u_u990) in (let dtb_u_u1043 = ((((((v_pathPrefixOf_u_udirect dtb_u_u980) dtb_u_u991) dtb_u_u985) dtb_u_u1035) ((B_dData_dList.v_length dtb_u_u1035) - 1)) dtb_u_u1026) in (let dtb_u_u1044 = dtb_u_u1043 in (match dtb_u_u1044 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1045) -> (match dtb_u_u1045 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1046; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1047 } -> (let dtb_u_u1055 = (((((((((v_loadModule_u_udirect dtb_u_u980) (dtb_u_u983 - 1)) dtb_u_u984) dtb_u_u985) dtb_u_u986) dtb_u_u987) dtb_u_u988) { Frontend_dAst.f_Import_importName = dtb_u_u1046; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u989)) }) dtb_u_u1026) in (match dtb_u_u1055 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1056) -> (let dtb_u_u1058 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1056)) in dtb_u_u1058)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1060) -> (match ((Loader_dModules.v_findModule dtb_u_u1060) dtb_u_u1046) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1062 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1062)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1064) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1060) dtb_u_u1046) ((v_nsDropLocal dtb_u_u1047) dtb_u_u1035)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1066 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1066)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1068) -> (((((((((v_loadModule_u_udirect dtb_u_u980) (dtb_u_u983 - 1)) dtb_u_u984) dtb_u_u985) dtb_u_u986) dtb_u_u1060) dtb_u_u988) { Frontend_dAst.f_Import_importName = dtb_u_u1068; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u989)) }) dtb_u_u1026)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1070 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1070)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1072) -> (let dtb_u_u1073 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1072) in (let dtb_u_u1074 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1072) in (let dtb_u_u1075 = (if (Loader_dModules.v_isAppRoot dtb_u_u1074) then true else ((v_isSelfTestModule dtb_u_u984) dtb_u_u1073)) in (let dtb_u_u1076 = (Loader_dModules.v_isEntryModulePath dtb_u_u1073) in (let dtb_u_u1077 = (if ((dtp_log_on 3) "Vunac.Loader.Load") then (((dtp_log_emit 3) "Vunac.Loader.Load") ("parse-module=" ^ dtb_u_u990)) else 0) in (let dtb_u_u1085 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u980) dtb_u_u1073) dtb_u_u1026) in (let dtb_u_u1093 = ((((v_parseFileWithPath_u_udirect dtb_u_u980) dtb_u_u1073) dtb_u_u1085) dtb_u_u1026) in (match dtb_u_u1093 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1094) -> (let dtb_u_u1096 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1094)) in dtb_u_u1096)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1098) -> (let dtb_u_u1099 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1098) in (let dtb_u_u1100 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1098) in (let dtb_u_u1101 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1102 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1103 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1104 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1105 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1106 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1107 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1108 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1109 = ((v_namespaceImportsOf dtb_u_u1102) dtb_u_u1107) in (match (if dtb_u_u1076 then (((v_checkEntryHeader (fun (dtb_u_u1110 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1110)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1073))) dtb_u_u1073)))) dtb_u_u990) dtb_u_u1101) else ((v_validateModuleHeader dtb_u_u990) dtb_u_u1101)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1111) -> (let dtb_u_u1113 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1111)) in dtb_u_u1113)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1115) -> (match ((Loader_dModules.v_validateImports dtb_u_u990) dtb_u_u1109) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1116) -> (let dtb_u_u1118 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1116)) in dtb_u_u1118)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1120) -> (let dtb_u_u1128 = ((((((v_implicitImports_u_udirect dtb_u_u980) (((v_visibleRootsOf dtb_u_u984) dtb_u_u1075) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074)) dtb_u_u990) dtb_u_u1109) dtb_u_u1026) in (match dtb_u_u1128 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129) -> (let dtb_u_u1131 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129)) in dtb_u_u1131)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1133) -> (let dtb_u_u1141 = (((((((((v_loadAllCore_u_udirect dtb_u_u980) (dtb_u_u983 - 1)) dtb_u_u984) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074)) dtb_u_u1075) dtb_u_u987) (Core.C_List__x58__x58_ (dtb_u_u990, dtb_u_u988))) ((B_dData_dList.v_append dtb_u_u1109) dtb_u_u1133)) dtb_u_u1026) in (match dtb_u_u1141 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1142) -> (let dtb_u_u1144 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1142)) in dtb_u_u1144)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1146) -> (let dtb_u_u1147 = ((Loader_dModules.v_normalizeImports dtb_u_u1146) dtb_u_u1109) in (match (v_withSelectors dtb_u_u1105) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1148) -> (let dtb_u_u1150 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1148)) in dtb_u_u1150)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1152) -> (match (((((((v_computeExports dtb_u_u1146) dtb_u_u990) dtb_u_u1101) dtb_u_u1147) dtb_u_u1105) dtb_u_u1106) dtb_u_u1107) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1153) -> (let dtb_u_u1155 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1153)) in dtb_u_u1155)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1157) -> (let dtb_u_u1158 = dtb_u_u1103 in (let dtb_u_u1159 = (if dtb_u_u1076 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1157) else dtb_u_u1157) in (let dtb_u_u1161 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u990; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1147; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1133; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1152; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1159; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1158; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1104; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1147) dtb_u_u1101)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1147) dtb_u_u1107)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u990) dtb_u_u1108); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1159); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1100; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1152) }, dtb_u_u1146)))) in dtb_u_u1161)))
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
))))) else (let dtb_u_u1164 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u989)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u990))) dtb_u_u990)) in (Obj.repr ((fun dtb_u_u1165 -> dtb_u_u1164)))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 766 "Vunac/Loader/Load.vuna"
and v_loadAllCore_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u960 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u960) else (match imports with
  | Core.C_List_Nil -> (let dtb_u_u963 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u963)
  | Core.C_List__x58__x58_ (dtb_u_u965, dtb_u_u966) -> (let dtb_u_u974 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u965) _u_ueffTok) in (match dtb_u_u974 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u975) -> (let dtb_u_u977 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u975)) in dtb_u_u977)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u979) -> (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u979) stack) dtb_u_u966) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 814 "Vunac/Loader/Load.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u990 = (Frontend_dAst.v_importName imp) in (let dtb_u_u991 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u993 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u993) else (if (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u990 = (rset).f_RootSet_rsEntryModule) else false) then (if (Core.v_not allowApp) then true else ((v_entryImportsItself rset) stack)) else false) then (let dtb_u_u996 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u990))) dtb_u_u990)) in dtb_u_u996) else (if ((B_dData_dList.v_memName dtb_u_u990) stack) then (let dtb_u_u999 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u990) stack)))) ((v_showCycle dtb_u_u990) stack))) in dtb_u_u999) else (match ((Loader_dModules.v_findModule modules) dtb_u_u990) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1001) -> (let dtb_u_u1007 = Obj.obj ((if allowApp then (let dtb_u_u1010 = false in (Obj.repr ((fun dtb_u_u1011 -> dtb_u_u1010)))) else (((v_appModuleExists nFs) rset) dtb_u_u990))) in (let dtb_u_u1012 = (dtb_u_u1007 _u_ueffTok) in (if dtb_u_u1012 then (let dtb_u_u1014 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u990, (Loader_dModules.v_joinRootDirs dtb_u_u991)))) dtb_u_u990) (Loader_dModules.v_joinRootDirs dtb_u_u991))) in dtb_u_u1014) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u991) importerPkg) dtb_u_u1001) then (let dtb_u_u1017 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u1017) else (let dtb_u_u1020 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u990, (Loader_dModules.v_modulePackageOf dtb_u_u1001)))) dtb_u_u990) (Loader_dModules.v_modulePackageOf dtb_u_u1001))) in dtb_u_u1020)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u990) then (let dtb_u_u1029 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u991) dtb_u_u990) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u1029 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1032 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1032)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1034) -> (let dtb_u_u1035 = (Base_dLoc.v_splitOnDot dtb_u_u990) in (let dtb_u_u1043 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u991) importerPkg) dtb_u_u1035) ((B_dData_dList.v_length dtb_u_u1035) - 1)) _u_ueffTok) in (let dtb_u_u1044 = dtb_u_u1043 in (match dtb_u_u1044 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1045) -> (match dtb_u_u1045 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1046; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1047 } -> (let dtb_u_u1055 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1046; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u1055 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1056) -> (let dtb_u_u1058 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1056)) in dtb_u_u1058)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1060) -> (match ((Loader_dModules.v_findModule dtb_u_u1060) dtb_u_u1046) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1062 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1062)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1064) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1060) dtb_u_u1046) ((v_nsDropLocal dtb_u_u1047) dtb_u_u1035)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1066 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1066)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1068) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1060) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1068; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1070 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1030)) in dtb_u_u1070)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1072) -> (let dtb_u_u1073 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1072) in (let dtb_u_u1074 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1072) in (let dtb_u_u1075 = (if (Loader_dModules.v_isAppRoot dtb_u_u1074) then true else ((v_isSelfTestModule rset) dtb_u_u1073)) in (let dtb_u_u1076 = (Loader_dModules.v_isEntryModulePath dtb_u_u1073) in (let dtb_u_u1077 = (if ((dtp_log_on 3) "Vunac.Loader.Load") then (((dtp_log_emit 3) "Vunac.Loader.Load") ("parse-module=" ^ dtb_u_u990)) else 0) in (let dtb_u_u1085 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1073) _u_ueffTok) in (let dtb_u_u1093 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u1073) dtb_u_u1085) _u_ueffTok) in (match dtb_u_u1093 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1094) -> (let dtb_u_u1096 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1094)) in dtb_u_u1096)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1098) -> (let dtb_u_u1099 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1098) in (let dtb_u_u1100 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1098) in (let dtb_u_u1101 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1102 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1103 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1104 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1105 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1106 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1107 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1108 = (dtb_u_u1099).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1109 = ((v_namespaceImportsOf dtb_u_u1102) dtb_u_u1107) in (match (if dtb_u_u1076 then (((v_checkEntryHeader (fun (dtb_u_u1110 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1110)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1073))) dtb_u_u1073)))) dtb_u_u990) dtb_u_u1101) else ((v_validateModuleHeader dtb_u_u990) dtb_u_u1101)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1111) -> (let dtb_u_u1113 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1111)) in dtb_u_u1113)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1115) -> (match ((Loader_dModules.v_validateImports dtb_u_u990) dtb_u_u1109) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1116) -> (let dtb_u_u1118 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1116)) in dtb_u_u1118)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1120) -> (let dtb_u_u1128 = ((((((v_implicitImports_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1075) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074)) dtb_u_u990) dtb_u_u1109) _u_ueffTok) in (match dtb_u_u1128 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129) -> (let dtb_u_u1131 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1129)) in dtb_u_u1131)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1133) -> (let dtb_u_u1141 = (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074)) dtb_u_u1075) modules) (Core.C_List__x58__x58_ (dtb_u_u990, stack))) ((B_dData_dList.v_append dtb_u_u1109) dtb_u_u1133)) _u_ueffTok) in (match dtb_u_u1141 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1142) -> (let dtb_u_u1144 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1142)) in dtb_u_u1144)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1146) -> (let dtb_u_u1147 = ((Loader_dModules.v_normalizeImports dtb_u_u1146) dtb_u_u1109) in (match (v_withSelectors dtb_u_u1105) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1148) -> (let dtb_u_u1150 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1148)) in dtb_u_u1150)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1152) -> (match (((((((v_computeExports dtb_u_u1146) dtb_u_u990) dtb_u_u1101) dtb_u_u1147) dtb_u_u1105) dtb_u_u1106) dtb_u_u1107) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1153) -> (let dtb_u_u1155 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1153)) in dtb_u_u1155)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1157) -> (let dtb_u_u1158 = dtb_u_u1103 in (let dtb_u_u1159 = (if dtb_u_u1076 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1157) else dtb_u_u1157) in (let dtb_u_u1161 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u990; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1074); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1147; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1133; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1152; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1159; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1158; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1104; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1147) dtb_u_u1101)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1147) dtb_u_u1107)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u990) dtb_u_u1108); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1159); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1100; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1152) }, dtb_u_u1146)))) in dtb_u_u1161)))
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
)) else (let dtb_u_u1164 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u990))) dtb_u_u990)) in dtb_u_u1164))
  | _ -> failwith "DT: impossible branch"
)))))))

# 762 "Vunac/Loader/Load.vuna"
let v_loadAll = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((((((((v_loadAllCore nFs) fuel) rset) importerPkg) allowApp) modules) stack) imports))

# 762 "Vunac/Loader/Load.vuna"
let v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (((((((((v_loadAllCore_u_udirect nFs) fuel) rset) importerPkg) allowApp) modules) stack) imports) _u_ueffTok))

# 1017 "Vunac/Loader/Load.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1176 : string) (dtb_u_u1179 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1180 : t_RootSet) (dtb_u_u1181 : string) (dtb_u_u1182 : bool) (dtb_u_u1183 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1184 : Frontend_dAst.t_Import Core.t_List) (dtb_u_u1185 : Frontend_dAst.t_Import Core.t_List) (dtb_u_u1186 : bool) -> (Obj.repr ((fun dtb_u_u1191 -> (let dtb_u_u1194 = (((((((((v_loadAll_u_udirect dtb_u_u1176) v_loaderFuel) dtb_u_u1180) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1179)) dtb_u_u1182) dtb_u_u1183) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1184) ((B_dData_dList.v_append dtb_u_u1185) (((v_preloadedImports (v_rootExportsOf dtb_u_u1179)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1179)) dtb_u_u1183)))) dtb_u_u1191) in (match dtb_u_u1194 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1195) -> (let dtb_u_u1197 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1195)) in dtb_u_u1197)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1199) -> (if dtb_u_u1186 then (((((((((v_loadAllCore_u_udirect dtb_u_u1176) v_loaderFuel) dtb_u_u1180) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1179)) false) dtb_u_u1199) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1179) dtb_u_u1181)) dtb_u_u1191) else (let dtb_u_u1201 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1199)) in dtb_u_u1201))
  | _ -> failwith "DT: impossible branch"
))))))

# 1017 "Vunac/Loader/Load.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (implicit : Frontend_dAst.t_Import Core.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1194 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1194 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1195) -> (let dtb_u_u1197 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1195)) in dtb_u_u1197)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1199) -> (if includeExports then (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1199) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1201 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1199)) in dtb_u_u1201))
  | _ -> failwith "DT: impossible branch"
)))

# 1047 "Vunac/Loader/Load.vuna"
let v_loadCleanEntryProject = (fun (dtb_u_u1203 : string) (dtb_u_u1206 : bool) (dtb_u_u1207 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1208 : string) (dtb_u_u1209 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1210 : Loader_dModules.t_Module) -> (let dtb_u_u1211 = (Loader_dModules.v_moduleNameOf dtb_u_u1210) in (let dtb_u_u1212 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1207) in (let dtb_u_u1213 = { (v_rootSetFor dtb_u_u1207) with f_RootSet_rsEntryModule = dtb_u_u1211 } in (let dtb_u_u1214 = (((v_preloadedImports (v_rootExportsOf dtb_u_u1207)) dtb_u_u1212) dtb_u_u1209) in (Obj.repr ((fun dtb_u_u1219 -> (let dtb_u_u1222 = (((((((((v_loadAllCore_u_udirect dtb_u_u1203) v_loaderFuel) dtb_u_u1213) dtb_u_u1212) true) dtb_u_u1209) (Core.C_List__x58__x58_ (dtb_u_u1211, Core.C_List_Nil))) dtb_u_u1214) dtb_u_u1219) in (match dtb_u_u1222 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1223) -> (let dtb_u_u1225 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1223)) in dtb_u_u1225)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1227) -> (let dtb_u_u1233 = Obj.obj ((if dtb_u_u1206 then ((((((((v_loadAllCore dtb_u_u1203) v_loaderFuel) dtb_u_u1213) dtb_u_u1212) false) dtb_u_u1227) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1207) dtb_u_u1208)) else (let dtb_u_u1236 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1227)) in (Obj.repr ((fun dtb_u_u1237 -> dtb_u_u1236)))))) in (let dtb_u_u1238 = (dtb_u_u1233 dtb_u_u1219) in (let dtb_u_u1240 = (match dtb_u_u1238 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1242) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1242))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1243) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1207)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1243; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1212; Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1212) dtb_u_u1208); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1211; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1240)))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1047 "Vunac/Loader/Load.vuna"
let v_loadCleanEntryProject_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) (entryM : Loader_dModules.t_Module) _u_ueffTok -> (let dtb_u_u1211 = (Loader_dModules.v_moduleNameOf entryM) in (let dtb_u_u1212 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1213 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1211 } in (let dtb_u_u1214 = (((v_preloadedImports (v_rootExportsOf ctx)) dtb_u_u1212) preloaded) in (let dtb_u_u1222 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1213) dtb_u_u1212) true) preloaded) (Core.C_List__x58__x58_ (dtb_u_u1211, Core.C_List_Nil))) dtb_u_u1214) _u_ueffTok) in (match dtb_u_u1222 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1223) -> (let dtb_u_u1225 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1223)) in dtb_u_u1225)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1227) -> (let dtb_u_u1233 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1213) dtb_u_u1212) false) dtb_u_u1227) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1236 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1227)) in (Obj.repr ((fun dtb_u_u1237 -> dtb_u_u1236)))))) in (let dtb_u_u1238 = (dtb_u_u1233 _u_ueffTok) in (let dtb_u_u1240 = (match dtb_u_u1238 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1242) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1242))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1243) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1243; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1212; Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1212) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1211; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1240)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1083 "Vunac/Loader/Load.vuna"
let v_loadProjectFromEntrySource = (fun (dtb_u_u1244 : string) (dtb_u_u1247 : bool) (dtb_u_u1248 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1249 : string) (dtb_u_u1250 : Loader_dModules.t_Module Core.t_List) -> (Obj.repr ((fun dtb_u_u1255 -> (let dtb_u_u1258 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1244) dtb_u_u1249) dtb_u_u1255) in (if dtb_u_u1258 then (let dtb_u_u1266 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1244) dtb_u_u1249) dtb_u_u1255) in (let dtb_u_u1274 = ((((v_parseFileWithPath_u_udirect dtb_u_u1244) dtb_u_u1249) dtb_u_u1266) dtb_u_u1255) in (match dtb_u_u1274 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1275) -> (let dtb_u_u1277 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1275)) in dtb_u_u1277)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1279) -> (let dtb_u_u1280 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1279) in (let dtb_u_u1281 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1279) in (let dtb_u_u1282 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1283 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1284 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1285 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1286 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1287 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1249) in (let dtb_u_u1288 = { (v_rootSetFor dtb_u_u1248) with f_RootSet_rsEntryModule = dtb_u_u1287 } in (match (((v_checkEntryHeader (fun (dtb_u_u1289 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1289)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1249))) dtb_u_u1249)))) dtb_u_u1287) dtb_u_u1282) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290) -> (let dtb_u_u1292 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290)) in dtb_u_u1292)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1294) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1283) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1295) -> (let dtb_u_u1297 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1295)) in dtb_u_u1297)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1299) -> (let dtb_u_u1307 = ((((((v_implicitImports_u_udirect dtb_u_u1244) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1248)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) dtb_u_u1287) dtb_u_u1283) dtb_u_u1255) in (match dtb_u_u1307 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308) -> (let dtb_u_u1310 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308)) in dtb_u_u1310)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1312) -> (if (dtb_u_u1287 = "") then (let dtb_u_u1320 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1244) dtb_u_u1248) dtb_u_u1288) dtb_u_u1249) ((v_allowSelfAppOf dtb_u_u1248) dtb_u_u1249)) dtb_u_u1250) dtb_u_u1283) dtb_u_u1312) dtb_u_u1247) dtb_u_u1255) in (let dtb_u_u1322 = (match dtb_u_u1320 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1324) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1324))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1325) -> (let dtb_u_u1326 = ((Loader_dModules.v_normalizeImports dtb_u_u1325) dtb_u_u1283) in (match (v_withSelectors dtb_u_u1286) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1327) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1327))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1328) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1248)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1328; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1326; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1312; Loader_dModules.f_Project_projectModules = dtb_u_u1325; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1284; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1285; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) dtb_u_u1249); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1287; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1281 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1322)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) dtb_u_u1287) dtb_u_u1250) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1280) dtb_u_u1281) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1329) -> (let dtb_u_u1331 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1329)) in dtb_u_u1331)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1333) -> (let dtb_u_u1341 = (((((((((v_loadAllCore_u_udirect dtb_u_u1244) v_loaderFuel) dtb_u_u1288) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) ((v_allowSelfAppOf dtb_u_u1248) dtb_u_u1249)) (Core.C_List__x58__x58_ (dtb_u_u1333, dtb_u_u1250))) (Core.C_List__x58__x58_ (dtb_u_u1287, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1283) ((B_dData_dList.v_append dtb_u_u1312) (((v_preloadedImports (v_rootExportsOf dtb_u_u1248)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) dtb_u_u1250)))) dtb_u_u1255) in (match dtb_u_u1341 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1342) -> (let dtb_u_u1344 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1342)) in dtb_u_u1344)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1346) -> (let dtb_u_u1352 = Obj.obj ((if dtb_u_u1247 then ((((((((v_loadAllCore dtb_u_u1244) v_loaderFuel) dtb_u_u1288) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) false) dtb_u_u1346) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1248) dtb_u_u1249)) else (let dtb_u_u1355 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1346)) in (Obj.repr ((fun dtb_u_u1356 -> dtb_u_u1355)))))) in (let dtb_u_u1357 = (dtb_u_u1352 dtb_u_u1255) in (match dtb_u_u1357 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1358) -> (let dtb_u_u1360 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1358)) in dtb_u_u1360)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1362) -> (let dtb_u_u1363 = ((Loader_dModules.v_normalizeImports dtb_u_u1362) dtb_u_u1283) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) dtb_u_u1287) dtb_u_u1362) dtb_u_u1363) dtb_u_u1312) dtb_u_u1280) dtb_u_u1281) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1364) -> (let dtb_u_u1366 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1364)) in dtb_u_u1366)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1368) -> (let dtb_u_u1370 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1248)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1368) dtb_u_u1362); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1248)) dtb_u_u1249); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1287; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1281 }) in dtb_u_u1370)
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
))) else (let dtb_u_u1373 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (dtb_u_u1249))) dtb_u_u1249) in dtb_u_u1373)))))))

# 1083 "Vunac/Loader/Load.vuna"
let v_loadProjectFromEntrySource_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1258 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1258 then (let dtb_u_u1266 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1274 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1266) _u_ueffTok) in (match dtb_u_u1274 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1275) -> (let dtb_u_u1277 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1275)) in dtb_u_u1277)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1279) -> (let dtb_u_u1280 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1279) in (let dtb_u_u1281 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1279) in (let dtb_u_u1282 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1283 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1284 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1285 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1286 = (dtb_u_u1280).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1287 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1288 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1287 } in (match (((v_checkEntryHeader (fun (dtb_u_u1289 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1289)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1287) dtb_u_u1282) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290) -> (let dtb_u_u1292 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1290)) in dtb_u_u1292)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1294) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1283) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1295) -> (let dtb_u_u1297 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1295)) in dtb_u_u1297)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1299) -> (let dtb_u_u1307 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1287) dtb_u_u1283) _u_ueffTok) in (match dtb_u_u1307 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308) -> (let dtb_u_u1310 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308)) in dtb_u_u1310)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1312) -> (if (dtb_u_u1287 = "") then (let dtb_u_u1320 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1288) entry) ((v_allowSelfAppOf ctx) entry)) preloaded) dtb_u_u1283) dtb_u_u1312) includeExports) _u_ueffTok) in (let dtb_u_u1322 = (match dtb_u_u1320 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1324) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1324))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1325) -> (let dtb_u_u1326 = ((Loader_dModules.v_normalizeImports dtb_u_u1325) dtb_u_u1283) in (match (v_withSelectors dtb_u_u1286) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1327) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1327))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1328) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1328; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1326; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1312; Loader_dModules.f_Project_projectModules = dtb_u_u1325; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1284; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1285; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1287; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1281 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1322)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1287) preloaded) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1280) dtb_u_u1281) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1329) -> (let dtb_u_u1331 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1329)) in dtb_u_u1331)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1333) -> (let dtb_u_u1341 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1288) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) entry)) (Core.C_List__x58__x58_ (dtb_u_u1333, preloaded))) (Core.C_List__x58__x58_ (dtb_u_u1287, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1283) ((B_dData_dList.v_append dtb_u_u1312) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1341 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1342) -> (let dtb_u_u1344 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1342)) in dtb_u_u1344)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1346) -> (let dtb_u_u1352 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1288) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1346) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1355 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1346)) in (Obj.repr ((fun dtb_u_u1356 -> dtb_u_u1355)))))) in (let dtb_u_u1357 = (dtb_u_u1352 _u_ueffTok) in (match dtb_u_u1357 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1358) -> (let dtb_u_u1360 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1358)) in dtb_u_u1360)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1362) -> (let dtb_u_u1363 = ((Loader_dModules.v_normalizeImports dtb_u_u1362) dtb_u_u1283) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1287) dtb_u_u1362) dtb_u_u1363) dtb_u_u1312) dtb_u_u1280) dtb_u_u1281) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1364) -> (let dtb_u_u1366 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1364)) in dtb_u_u1366)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1368) -> (let dtb_u_u1370 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1368) dtb_u_u1362); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1287; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1281 }) in dtb_u_u1370)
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
))) else (let dtb_u_u1373 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (entry))) entry) in dtb_u_u1373))))

# 1071 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (let entryModule = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (entryModule = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) entryModule)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__564) -> (if ((Loader_dModules.v_modulePackageOf dtb__564) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then ((((((v_loadCleanEntryProject nFs) includeExports) ctx) entry) preloaded) dtb__564) else (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded)
  | _ -> failwith "DT: impossible branch"
)))

# 1071 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1382 = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (dtb_u_u1382 = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) dtb_u_u1382)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1383) -> (if ((Loader_dModules.v_modulePackageOf dtb_u_u1383) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then (((((((v_loadCleanEntryProject_u_udirect nFs) includeExports) ctx) entry) preloaded) dtb_u_u1383) _u_ueffTok) else ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1067 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedModeGo nFs) includeExports) ctx) entry) preloaded))

# 1067 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))

# 1037 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1037 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 923 "Vunac/Loader/Load.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) Core.C_List_Nil))

# 923 "Vunac/Loader/Load.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) Core.C_List_Nil) _u_ueffTok))

# 1041 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1041 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1158 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo = (fun (dtb_u_u1408 : string) (dtb_u_u1411 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1412 : string Core.t_List) (dtb_u_u1413 : Loader_dModules.t_Module Core.t_List) -> (let dtb_u_u1414 = ((B_dData_dList.v_map (fun (dtb_u_u1429 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1429; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1412) in (let dtb_u_u1415 = (v_rootSetFor dtb_u_u1411) in (Obj.repr ((fun dtb_u_u1420 -> (let dtb_u_u1423 = (((((((((v_loadAll_u_udirect dtb_u_u1408) v_loaderFuel) dtb_u_u1415) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1411)) (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1411)) dtb_u_u1413) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1414) (((v_preloadedImports (v_rootExportsOf dtb_u_u1411)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1411)) dtb_u_u1413))) dtb_u_u1420) in (let dtb_u_u1425 = (match dtb_u_u1423 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1427) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1427))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1428) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1411)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1428; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1411); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1411); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1425))))))))

# 1158 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1414 = ((B_dData_dList.v_map (fun (dtb_u_u1429 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1429; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1415 = (v_rootSetFor ctx) in (let dtb_u_u1423 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1415) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextIsTest ctx)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1414) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1425 = (match dtb_u_u1423 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1427) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1427))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1428) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1428; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1425)))))

# 1154 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) -> ((((v_loadProjectModulesWithPreloadedGo nFs) ctx) names) preloaded))

# 1154 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect nFs) ctx) names) preloaded) _u_ueffTok))

# 1151 "Vunac/Loader/Load.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) Core.C_List_Nil))

# 1151 "Vunac/Loader/Load.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) Core.C_List_Nil) _u_ueffTok))

# 1189 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo = (fun (dtb_u_u1441 : string) (dtb_u_u1444 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1445 : string) (dtb_u_u1446 : string) (dtb_u_u1447 : Loader_dModules.t_Module Core.t_List) -> (Obj.repr ((fun dtb_u_u1452 -> (let dtb_u_u1455 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1441) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1445) dtb_u_u1446) dtb_u_u1452) in (match dtb_u_u1455 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1456) -> (let dtb_u_u1458 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1456)) in dtb_u_u1458)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1460) -> (let dtb_u_u1461 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1460) in (let dtb_u_u1462 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1460) in (let dtb_u_u1463 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1464 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1465 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1466 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1467 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1468 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1445) in (let dtb_u_u1469 = { (v_rootSetFor dtb_u_u1444) with f_RootSet_rsEntryModule = dtb_u_u1468 } in (match (((v_checkEntryHeader (fun (dtb_u_u1470 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (dtb_u_u1445))) dtb_u_u1445))) dtb_u_u1468) dtb_u_u1463) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1471) -> (let dtb_u_u1473 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1471)) in dtb_u_u1473)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1475) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1464) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1476) -> (let dtb_u_u1478 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1476)) in dtb_u_u1478)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1480) -> (let dtb_u_u1488 = ((((((v_implicitImports_u_udirect dtb_u_u1441) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1444)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1468) dtb_u_u1464) dtb_u_u1452) in (match dtb_u_u1488 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489) -> (let dtb_u_u1491 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489)) in dtb_u_u1491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1493) -> (if (dtb_u_u1468 = "") then (let dtb_u_u1501 = (((((((((v_loadAllCore_u_udirect dtb_u_u1441) v_loaderFuel) dtb_u_u1469) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) ((v_allowSelfAppOf dtb_u_u1444) dtb_u_u1445)) dtb_u_u1447) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1464) ((B_dData_dList.v_append dtb_u_u1493) (((v_preloadedImports (v_rootExportsOf dtb_u_u1444)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1447)))) dtb_u_u1452) in (let dtb_u_u1503 = (match dtb_u_u1501 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1506) -> (let dtb_u_u1507 = ((Loader_dModules.v_normalizeImports dtb_u_u1506) dtb_u_u1464) in (match (v_withSelectors dtb_u_u1467) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1509) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1444)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1509; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1507; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1493; Loader_dModules.f_Project_projectModules = dtb_u_u1506; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1465; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1466; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1445); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1468; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1462 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1503)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1468) dtb_u_u1447) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1461) dtb_u_u1462) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1510) -> (let dtb_u_u1512 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1510)) in dtb_u_u1512)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1514) -> (let dtb_u_u1522 = (((((((((v_loadAllCore_u_udirect dtb_u_u1441) v_loaderFuel) dtb_u_u1469) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) ((v_allowSelfAppOf dtb_u_u1444) dtb_u_u1445)) (Core.C_List__x58__x58_ (dtb_u_u1514, dtb_u_u1447))) (Core.C_List__x58__x58_ (dtb_u_u1468, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1464) ((B_dData_dList.v_append dtb_u_u1493) (((v_preloadedImports (v_rootExportsOf dtb_u_u1444)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1447)))) dtb_u_u1452) in (let dtb_u_u1524 = (match dtb_u_u1522 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1526) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1526))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1527) -> (let dtb_u_u1528 = ((Loader_dModules.v_normalizeImports dtb_u_u1527) dtb_u_u1464) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1468) dtb_u_u1527) dtb_u_u1528) dtb_u_u1493) dtb_u_u1461) dtb_u_u1462) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1530) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1444)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1530) dtb_u_u1527); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1444)) dtb_u_u1445); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1468; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1462 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1524))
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

# 1189 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1455 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1455 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1456) -> (let dtb_u_u1458 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1456)) in dtb_u_u1458)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1460) -> (let dtb_u_u1461 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1460) in (let dtb_u_u1462 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1460) in (let dtb_u_u1463 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1464 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1465 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1466 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1467 = (dtb_u_u1461).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1468 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1469 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1468 } in (match (((v_checkEntryHeader (fun (dtb_u_u1470 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1468) dtb_u_u1463) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1471) -> (let dtb_u_u1473 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1471)) in dtb_u_u1473)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1475) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1464) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1476) -> (let dtb_u_u1478 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1476)) in dtb_u_u1478)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1480) -> (let dtb_u_u1488 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1468) dtb_u_u1464) _u_ueffTok) in (match dtb_u_u1488 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489) -> (let dtb_u_u1491 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489)) in dtb_u_u1491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1493) -> (if (dtb_u_u1468 = "") then (let dtb_u_u1501 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1469) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1464) ((B_dData_dList.v_append dtb_u_u1493) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1503 = (match dtb_u_u1501 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1506) -> (let dtb_u_u1507 = ((Loader_dModules.v_normalizeImports dtb_u_u1506) dtb_u_u1464) in (match (v_withSelectors dtb_u_u1467) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1509) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1509; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1507; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1493; Loader_dModules.f_Project_projectModules = dtb_u_u1506; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1465; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1466; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1468; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1462 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1503)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1468) preloaded) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1461) dtb_u_u1462) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1510) -> (let dtb_u_u1512 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1510)) in dtb_u_u1512)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1514) -> (let dtb_u_u1522 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1469) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) (Core.C_List__x58__x58_ (dtb_u_u1514, preloaded))) (Core.C_List__x58__x58_ (dtb_u_u1468, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1464) ((B_dData_dList.v_append dtb_u_u1493) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1524 = (match dtb_u_u1522 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1526) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1526))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1527) -> (let dtb_u_u1528 = ((Loader_dModules.v_normalizeImports dtb_u_u1527) dtb_u_u1464) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1468) dtb_u_u1527) dtb_u_u1528) dtb_u_u1493) dtb_u_u1461) dtb_u_u1462) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1529))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1530) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1530) dtb_u_u1527); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1468; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1462 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1524))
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

# 1185 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectSourceWithPreloadedGo nFs) ctx) label) source) preloaded))

# 1185 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok))

# 1181 "Vunac/Loader/Load.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) Core.C_List_Nil))

# 1181 "Vunac/Loader/Load.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) Core.C_List_Nil) _u_ueffTok))

# 1262 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw = (fun (dtb_u_u1544 : string) (dtb_u_u1547 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1548 : string) (dtb_u_u1549 : string) (dtb_u_u1550 : Loader_dModules.t_Module Core.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1548) then (((((v_loadProjectSourceWithPreloadedGo dtb_u_u1544) dtb_u_u1547) dtb_u_u1548) dtb_u_u1549) dtb_u_u1550) else (Obj.repr ((fun dtb_u_u1555 -> (let dtb_u_u1558 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1544) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1548) dtb_u_u1549) dtb_u_u1555) in (match dtb_u_u1558 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1559) -> (let dtb_u_u1561 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1559)) in dtb_u_u1561)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1563) -> (let dtb_u_u1564 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1563) in (let dtb_u_u1565 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1563) in (let dtb_u_u1566 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1567 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1568 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1569 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1570 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1571 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1572 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1573 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1574 = (v_rootSetFor dtb_u_u1547) in (let dtb_u_u1575 = dtb_u_u1566 in (match dtb_u_u1575 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1576) -> (match dtb_u_u1576 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1577; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1578; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1579; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1580; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1581; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1582; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1583 } -> (let dtb_u_u1584 = ((v_namespaceImportsOf dtb_u_u1567) dtb_u_u1572) in (match ((Loader_dModules.v_validateImports dtb_u_u1577) dtb_u_u1584) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585) -> (let dtb_u_u1587 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585)) in dtb_u_u1587)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1589) -> (let dtb_u_u1597 = ((((((v_implicitImports_u_udirect dtb_u_u1544) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1547)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1547)) dtb_u_u1577) dtb_u_u1584) dtb_u_u1555) in (match dtb_u_u1597 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1598) -> (let dtb_u_u1600 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1598)) in dtb_u_u1600)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1602) -> (let dtb_u_u1610 = (((((((((v_loadAllCore_u_udirect dtb_u_u1544) v_loaderFuel) dtb_u_u1574) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1547)) ((v_allowSelfAppOf dtb_u_u1547) dtb_u_u1548)) dtb_u_u1550) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1584) ((B_dData_dList.v_append dtb_u_u1602) (((v_preloadedImports (v_rootExportsOf dtb_u_u1547)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1547)) dtb_u_u1550)))) dtb_u_u1555) in (match dtb_u_u1610 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611) -> (let dtb_u_u1613 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611)) in dtb_u_u1613)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1615) -> (let dtb_u_u1616 = ((Loader_dModules.v_normalizeImports dtb_u_u1615) dtb_u_u1584) in (match (v_withSelectors dtb_u_u1570) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617) -> (let dtb_u_u1619 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617)) in dtb_u_u1619)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1621) -> (match (((((((v_computeExports dtb_u_u1615) dtb_u_u1577) dtb_u_u1566) dtb_u_u1616) dtb_u_u1570) dtb_u_u1571) dtb_u_u1572) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1622) -> (let dtb_u_u1624 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1622)) in dtb_u_u1624)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1626) -> (let dtb_u_u1627 = dtb_u_u1568 in (let dtb_u_u1629 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1547)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1602; Loader_dModules.f_Project_projectModules = (Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1577; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1547); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1616; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1602; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1621; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1626; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1627; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1569; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1616) ((B_dData_dList.v_append dtb_u_u1579) dtb_u_u1572)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1577) dtb_u_u1573); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1626); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1565; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1621) }, dtb_u_u1615)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1547); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1547); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1629))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect dtb_u_u1544) dtb_u_u1547) dtb_u_u1548) dtb_u_u1549) dtb_u_u1550) dtb_u_u1555)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1262 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1558 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1558 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1559) -> (let dtb_u_u1561 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1559)) in dtb_u_u1561)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1563) -> (let dtb_u_u1564 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1563) in (let dtb_u_u1565 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1563) in (let dtb_u_u1566 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1567 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1568 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1569 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1570 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1571 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1572 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1573 = (dtb_u_u1564).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1574 = (v_rootSetFor ctx) in (let dtb_u_u1575 = dtb_u_u1566 in (match dtb_u_u1575 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1576) -> (match dtb_u_u1576 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1577; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1578; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1579; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1580; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1581; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1582; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1583 } -> (let dtb_u_u1584 = ((v_namespaceImportsOf dtb_u_u1567) dtb_u_u1572) in (match ((Loader_dModules.v_validateImports dtb_u_u1577) dtb_u_u1584) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585) -> (let dtb_u_u1587 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1585)) in dtb_u_u1587)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1589) -> (let dtb_u_u1597 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1577) dtb_u_u1584) _u_ueffTok) in (match dtb_u_u1597 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1598) -> (let dtb_u_u1600 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1598)) in dtb_u_u1600)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1602) -> (let dtb_u_u1610 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1574) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1584) ((B_dData_dList.v_append dtb_u_u1602) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1610 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611) -> (let dtb_u_u1613 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1611)) in dtb_u_u1613)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1615) -> (let dtb_u_u1616 = ((Loader_dModules.v_normalizeImports dtb_u_u1615) dtb_u_u1584) in (match (v_withSelectors dtb_u_u1570) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617) -> (let dtb_u_u1619 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1617)) in dtb_u_u1619)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1621) -> (match (((((((v_computeExports dtb_u_u1615) dtb_u_u1577) dtb_u_u1566) dtb_u_u1616) dtb_u_u1570) dtb_u_u1571) dtb_u_u1572) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1622) -> (let dtb_u_u1624 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1622)) in dtb_u_u1624)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1626) -> (let dtb_u_u1627 = dtb_u_u1568 in (let dtb_u_u1629 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1602; Loader_dModules.f_Project_projectModules = (Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1577; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1616; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1602; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1621; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1626; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1627; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1569; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1616) ((B_dData_dList.v_append dtb_u_u1579) dtb_u_u1572)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1577) dtb_u_u1573); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1626); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1565; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1621) }, dtb_u_u1615)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1629))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1258 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadModuleSourceWithPreloadedRaw nFs) ctx) label) source) preloaded))

# 1258 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok))

# 1254 "Vunac/Loader/Load.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) Core.C_List_Nil))

# 1254 "Vunac/Loader/Load.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) Core.C_List_Nil) _u_ueffTok))

# 1337 "Vunac/Loader/Load.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1644 : string) (dtb_u_u1647 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1648 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1649 : string) (dtb_u_u1650 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1650 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1651; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1652; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1653; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1654; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1655; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1656; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1657; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1658 } -> (let dtb_u_u1659 = ((v_namespaceImportsOf dtb_u_u1652) dtb_u_u1657) in (let dtb_u_u1660 = (let dtb_u_u1695 = dtb_u_u1651 in (match dtb_u_u1695 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1696) -> (match dtb_u_u1696 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1697; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1698; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1699; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1700; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1701; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1702; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1703 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1697; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1697 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1649; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1661 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1660) in (let dtb_u_u1662 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1660) in (let dtb_u_u1663 = (v_rootSetFor dtb_u_u1647) in (match ((Loader_dModules.v_validateImports dtb_u_u1661) dtb_u_u1659) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1664) -> (let dtb_u_u1666 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1664)) in (Obj.repr ((fun dtb_u_u1667 -> dtb_u_u1666))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1668) -> (Obj.repr ((fun dtb_u_u1673 -> (let dtb_u_u1676 = ((((((v_implicitImports_u_udirect dtb_u_u1644) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1647)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1647)) dtb_u_u1662) dtb_u_u1659) dtb_u_u1673) in (match dtb_u_u1676 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677) -> (let dtb_u_u1679 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677)) in dtb_u_u1679)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1681) -> (let dtb_u_u1689 = (((((((((v_loadAll_u_udirect dtb_u_u1644) v_loaderFuel) dtb_u_u1663) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1647)) ((v_allowSelfAppOf dtb_u_u1647) dtb_u_u1649)) dtb_u_u1648) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1659) dtb_u_u1681)) dtb_u_u1673) in (let dtb_u_u1691 = (match dtb_u_u1689 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1693) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1693))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1694) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1694; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1694) ((B_dData_dList.v_append dtb_u_u1659) dtb_u_u1681)) dtb_u_u1653) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1691))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1337 "Vunac/Loader/Load.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1651; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1652; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1653; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1654; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1655; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1656; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1657; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1658 } -> (let dtb_u_u1659 = ((v_namespaceImportsOf dtb_u_u1652) dtb_u_u1657) in (let dtb_u_u1660 = (let dtb_u_u1695 = dtb_u_u1651 in (match dtb_u_u1695 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1696) -> (match dtb_u_u1696 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1697; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1698; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1699; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1700; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1701; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1702; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1703 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1697; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1697 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1661 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1660) in (let dtb_u_u1662 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1660) in (let dtb_u_u1663 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1661) dtb_u_u1659) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1664) -> (let dtb_u_u1666 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1664)) in dtb_u_u1666)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1668) -> (let dtb_u_u1676 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1662) dtb_u_u1659) _u_ueffTok) in (match dtb_u_u1676 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677) -> (let dtb_u_u1679 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677)) in dtb_u_u1679)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1681) -> (let dtb_u_u1689 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1663) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) ((v_allowSelfAppOf mc0) mc2)) mc1) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1659) dtb_u_u1681)) _u_ueffTok) in (let dtb_u_u1691 = (match dtb_u_u1689 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1693) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1693))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1694) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1694; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1694) ((B_dData_dList.v_append dtb_u_u1659) dtb_u_u1681)) dtb_u_u1653) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1691))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1325 "Vunac/Loader/Load.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1704 : string) (dtb_u_u1707 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1708 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1709 : string) (dtb_u_u1710 : string) -> (Obj.repr ((fun dtb_u_u1715 -> (let dtb_u_u1718 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1704) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1709) dtb_u_u1710) dtb_u_u1715) in (match dtb_u_u1718 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1719) -> (let dtb_u_u1721 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1719)) in dtb_u_u1721)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1723) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1704) dtb_u_u1707) dtb_u_u1708) dtb_u_u1709) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1723)) dtb_u_u1715)
  | _ -> failwith "DT: impossible branch"
))))))

# 1325 "Vunac/Loader/Load.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module Core.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1718 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1718 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1719) -> (let dtb_u_u1721 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1719)) in dtb_u_u1721)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1723) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1723)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1367 "Vunac/Loader/Load.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1724 : string) (dtb_u_u1727 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1728 : string) (dtb_u_u1729 : string) -> (Obj.repr ((fun dtb_u_u1734 -> (let dtb_u_u1737 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1724) dtb_u_u1727) Core.C_List_Nil) dtb_u_u1728) dtb_u_u1729) dtb_u_u1734) in (let dtb_u_u1739 = (match dtb_u_u1737 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1741) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1741))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1742) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1742)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1739))))))

# 1367 "Vunac/Loader/Load.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1737 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) Core.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1739 = (match dtb_u_u1737 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1741) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1741))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1742) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1742)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1739)))

# 1723 "Vunac/Loader/Load.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiagnostic.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiagnostic.f_DiagEdit_editNewText = "" })

# 1647 "Vunac/Loader/Load.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (Core.C_List__x58__x58_ ((v_importRemovalEdit imp), Core.C_List_Nil)) }) (((Base_dErrorCatalog_dUsage.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1744 "Vunac/Loader/Load.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__655) -> (match dtb__655 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__656, dtb__657) -> (Core.C_List__x58__x58_ (dtb__656, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__658) -> (Core.C_List__x58__x58_ (dtb__658, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__659) -> (Core.C_List__x58__x58_ (dtb__659, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__660, dtb__661) -> dtb__661
  | _ -> (Core.C_List__x58__x58_ (n, Core.C_List_Nil))
)
  | _ -> (Core.C_List__x58__x58_ (n, Core.C_List_Nil))
)))

# 1733 "Vunac/Loader/Load.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1755 "Vunac/Loader/Load.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1759 "Vunac/Loader/Load.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__662, dtb__663) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_exportTargetOf dtb__662)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__663))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1620 "Vunac/Loader/Load.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl Core.t_List) (mc7 : string Core.t_List) (mc8 : Frontend_dAst.t_Import Core.t_List) -> (match mc8 with
  | Core.C_List__x58__x58_ (dtb__664, dtb__665) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__664))) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__664)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__664)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__664)) then true else ((v_moduleDeclaresInstance mc1) dtb__664)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__664))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__664))) in ((Base_dCheck.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__665)) (fun (more : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((if used then more else (Core.C_List__x58__x58_ ((v_unusedImportDiag dtb__664), more))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1786 "Vunac/Loader/Load.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__666, dtb__667, dtb__668, dtb__669, dtb__670, dtb__671, dtb__672) -> dtb__669
  | Frontend_dAst.C_Decl_DData (dtb__673, dtb__674, dtb__675, dtb__676, dtb__677, dtb__678, dtb__679, dtb__680, dtb__681, dtb__682) -> dtb__677
  | _ -> Core.C_List_Nil
))

# 1791 "Vunac/Loader/Load.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__683, dtb__684) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__685, dtb__686) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__687, dtb__688, dtb__689) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__690, dtb__691, dtb__692) -> ((mc0 mc1) dtb__690)
  | Frontend_dAst.C_Expr_EField (dtb__693, dtb__694, dtb__695) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__696, dtb__697, dtb__698, dtb__699) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__700, dtb__701, dtb__702) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__703, dtb__704, dtb__705, dtb__706) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__707, dtb__708, dtb__709, dtb__710, dtb__711, dtb__712) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__713, dtb__714, dtb__715) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__716, dtb__717, dtb__718) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__719, dtb__720) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__721, dtb__722) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__723, dtb__724) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__725, dtb__726) -> ((mc0 mc1) dtb__725)
  | _ -> failwith "DT: impossible branch"
))

# 1808 "Vunac/Loader/Load.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__727, dtb__728, dtb__729) -> ((mc0 mc1) dtb__727)
  | Frontend_dAst.C_Pat_PStr (dtb__730, dtb__731) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__732, dtb__733) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__734, dtb__735, dtb__736) -> ((mc0 mc1) dtb__734)
  | Frontend_dAst.C_Pat_PWild (dtb__737) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__738, dtb__739, dtb__740) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__741, dtb__742) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1767 "Vunac/Loader/Load.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1729 "Vunac/Loader/Load.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) decls))

# 1774 "Vunac/Loader/Load.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1779 "Vunac/Loader/Load.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) decls))

# 1584 "Vunac/Loader/Load.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (sourceDecls : Frontend_dAst.t_Decl Core.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl Core.t_List) (macroCalls : string Core.t_List) (reexports : string Core.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacroMap.v_macroBodyNamesOf sourceMacros)) in ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1559 "Vunac/Loader/Load.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (entryModule : string) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module Core.t_List) (macroCalls : string Core.t_List) (declsR : Frontend_dAst.t_Decl Core.t_List Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl Core.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__743) -> dtb__743
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (Core.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dCompilerObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> { ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)) with Loader_dModules.f_Namespaces_nsEntryModule = (if ((Loader_dModules.v_moduleNameOf m) = entryModule) then entryModule else "") })) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1540 "Vunac/Loader/Load.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : string) (mc5 : Loader_dModules.t_Module Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__744, dtb__745) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__744)) mc1) then ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__744)) mc2)) mc3) mc4) dtb__745)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__744, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__744).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (Core.C_List__x58__x58_ (dtb__744, dtb__745))) dtb__744))) (Loader_dModules.v_moduleDeclsOf dtb__744))))) (fun (decls2 : Frontend_dAst.t_Decl Core.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__744) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__746) -> dtb__746
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind ((((((((v_resolveModuleGo mc0) mc2) mc3) mc4) dtb__744) dtb__745) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2)))) v_desugarApplyOps))) (fun (p : (Loader_dModules.t_Module, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__744)) mc2)) mc3) mc4) dtb__745)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1399 "Vunac/Loader/Load.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__747; Loader_dModules.f_Project_projectEntryImports = dtb__748; Loader_dModules.f_Project_projectImplicitImports = dtb__749; Loader_dModules.f_Project_projectModules = dtb__750; Loader_dModules.f_Project_projectEntryPkg = dtb__751; Loader_dModules.f_Project_projectEntryFixities = dtb__752; Loader_dModules.f_Project_projectEntryMacros = dtb__753; Loader_dModules.f_Project_projectEntryName = dtb__754; Loader_dModules.f_Project_projectEntryModule = dtb__755; Loader_dModules.f_Project_projectEntryFacts = dtb__756 } -> (let keep = ((B_dData_dList.v_filter (fun (n : string) -> (Core.v_not (Builtin.v_isBuiltinModule n)))) mc1) in (let projectFixities = ((v_dedupeFixitiesOf dtb__750) dtb__752) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__750) ((B_dData_dList.v_append dtb__748) dtb__749)) dtb__752) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__750) in ((Base_dCheck.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__750) dtb__747) dtb__748) dtb__749) dtb__752) dtb__756) dtb__754) dtb__755) dtb__753)))) (fun (prep : t_MacroPrep) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__756) entryVisible)) dtb__747)))) (fun (decls2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__754) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (v_desugarApplyOps decls3)) (fun (decls3d : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__750) dtb__751) dtb__755) ((B_dData_dList.v_append dtb__748) dtb__749)) decls3d)))) (fun (entryDecls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__750) dtb__748) entryDecls) decls3) dtb__753) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) Core.C_List_Nil)))) (fun (entryWarns : Base_dDiagnostic.t_Diagnostic Core.t_List) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) keep) tbl) prep) dtb__755) dtb__750)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) }))))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1386 "Vunac/Loader/Load.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) Core.C_List_Nil) project))

# 1390 "Vunac/Loader/Load.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) Core.C_List_Nil) project))

# 716 "Vunac/Loader/Load.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__757; f_RootSet_rootsDep = dtb__758; f_RootSet_rootsEntry = dtb__759; f_RootSet_rsEntryModule = dtb__760; f_RootSet_rsPackageName = dtb__761; f_RootSet_rsTestDir = dtb__762 } -> dtb__757
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vunac/Loader/Load.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__763; f_RootSet_rootsDep = dtb__764; f_RootSet_rootsEntry = dtb__765; f_RootSet_rsEntryModule = dtb__766; f_RootSet_rsPackageName = dtb__767; f_RootSet_rsTestDir = dtb__768 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vunac/Loader/Load.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__769; f_RootSet_rootsDep = dtb__770; f_RootSet_rootsEntry = dtb__771; f_RootSet_rsEntryModule = dtb__772; f_RootSet_rsPackageName = dtb__773; f_RootSet_rsTestDir = dtb__774 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vunac/Loader/Load.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__775; f_RootSet_rootsDep = dtb__776; f_RootSet_rootsEntry = dtb__777; f_RootSet_rsEntryModule = dtb__778; f_RootSet_rsPackageName = dtb__779; f_RootSet_rsTestDir = dtb__780 } -> dtb__778
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vunac/Loader/Load.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__781; f_RootSet_rootsDep = dtb__782; f_RootSet_rootsEntry = dtb__783; f_RootSet_rsEntryModule = dtb__784; f_RootSet_rsPackageName = dtb__785; f_RootSet_rsTestDir = dtb__786 } -> dtb__785
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vunac/Loader/Load.vuna"
let v_rsTestDir = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__787; f_RootSet_rootsDep = dtb__788; f_RootSet_rootsEntry = dtb__789; f_RootSet_rsEntryModule = dtb__790; f_RootSet_rsPackageName = dtb__791; f_RootSet_rsTestDir = dtb__792 } -> dtb__792
  | _ -> failwith "DT: impossible branch"
))

# 1380 "Vunac/Loader/Load.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__793; f_ResolvedProject_rpDecls = dtb__794; f_ResolvedProject_rpModules = dtb__795 } -> dtb__793
  | _ -> failwith "DT: impossible branch"
))

# 1381 "Vunac/Loader/Load.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__796; f_ResolvedProject_rpDecls = dtb__797; f_ResolvedProject_rpModules = dtb__798 } -> dtb__797
  | _ -> failwith "DT: impossible branch"
))

# 1382 "Vunac/Loader/Load.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__799; f_ResolvedProject_rpDecls = dtb__800; f_ResolvedProject_rpModules = dtb__801 } -> dtb__801
  | _ -> failwith "DT: impossible branch"
))

# 1416 "Vunac/Loader/Load.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__802; f_MacroPrep_mpModules = dtb__803 } -> dtb__802
  | _ -> failwith "DT: impossible branch"
))

# 1417 "Vunac/Loader/Load.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__804; f_MacroPrep_mpModules = dtb__805 } -> dtb__805
  | _ -> failwith "DT: impossible branch"
))
