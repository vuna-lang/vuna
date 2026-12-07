open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root Core.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root Core.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root Core.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }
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

# 726 "Vunac/Loader/Load.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 733 "Vunac/Loader/Load.vuna"
let v_allowSelfAppOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) -> (if (Loader_dModules.v_isAppSourcePath label) then true else (if (Frontend_dPackages_dPkg.v_contextIsTest ctx) then (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> ((Frontend_dPackages_dPkg.v_isTestPathOf dtb__348) label)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false)))

# 744 "Vunac/Loader/Load.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (Core.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__349), Core.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 781 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__350, dtb__351) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__350, ((v_nsTakeLocal (mc0 - 1)) dtb__351))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vunac/Loader/Load.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u637 : string) (dtb_u_u640 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u641 : string) (dtb_u_u642 : string Core.t_List) (dtb_u_u643 : int) -> (if (dtb_u_u643 < 1) then (let dtb_u_u645 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u646 -> dtb_u_u645)))) else (Obj.repr ((fun dtb_u_u651 -> (let dtb_u_u654 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u637) dtb_u_u640) (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u643) dtb_u_u642))) dtb_u_u641) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u651) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u654)) then (let dtb_u_u656 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u643) dtb_u_u642)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u643 })) in dtb_u_u656) else ((((((v_pathPrefixOf_u_udirect dtb_u_u637) dtb_u_u640) dtb_u_u641) dtb_u_u642) (dtb_u_u643 - 1)) dtb_u_u651))))))))
# 772 "Vunac/Loader/Load.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (importerPkg : string) (segs : string Core.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u645 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u645) else (let dtb_u_u654 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) Core.C_List_Nil) Core.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u654)) then (let dtb_u_u656 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u656) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 785 "Vunac/Loader/Load.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__354, dtb__355) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__354, dtb__355)) else ((v_nsDropLocal (mc0 - 1)) dtb__355))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vunac/Loader/Load.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u662 : string) (dtb_u_u665 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u666 : string) -> (match dtb_u_u665 with
  | Core.C_List__x58__x58_ (dtb_u_u667, dtb_u_u668) -> (Obj.repr ((fun dtb_u_u673 -> (let dtb_u_u676 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u662) ((Loader_dModules.v_modulePath dtb_u_u667) dtb_u_u666)) dtb_u_u673) in (if dtb_u_u676 then (let dtb_u_u678 = true in dtb_u_u678) else ((((v_appModuleExistsIn_u_udirect dtb_u_u662) dtb_u_u668) dtb_u_u666) dtb_u_u673))))))
  | Core.C_List_Nil -> (let dtb_u_u681 = false in (Obj.repr ((fun dtb_u_u682 -> dtb_u_u681))))
  | _ -> failwith "DT: impossible branch"
))
# 793 "Vunac/Loader/Load.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u667, dtb_u_u668) -> (let dtb_u_u676 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u667) mc1)) _u_ueffTok) in (if dtb_u_u676 then (let dtb_u_u678 = true in dtb_u_u678) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u668) mc1) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u681 = false in dtb_u_u681)
  | _ -> failwith "DT: impossible branch"
))

# 790 "Vunac/Loader/Load.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 790 "Vunac/Loader/Load.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 802 "Vunac/Loader/Load.vuna"
let v_entryImportsItself = (fun (mc0 : t_RootSet) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__360, dtb__361) -> (dtb__360 = (mc0).f_RootSet_rsEntryModule)
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vunac/Loader/Load.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((Core.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 942 "Vunac/Loader/Load.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__362, dtb__363) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 930 "Vunac/Loader/Load.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dLoc.t_Span) -> Core.t_Unit Base_dDiagnostic.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> (match dtb__364 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__365; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__366; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__367; Frontend_dAst.f_ModDecl_modDeclExports = dtb__368; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__369; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__370; Frontend_dAst.f_ModDecl_modDeclRef = dtb__371 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__371)) else (if (dtb__365 <> mc1) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__371)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__365))) dtb__365) else (if (if (if (if (if dtb__366 then true else (v_notEmptyList dtb__367)) then true else (v_notEmptyList dtb__368)) then true else (v_notEmptyList dtb__369)) then true else (v_notEmptyList dtb__370)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__371)) else (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 954 "Vunac/Loader/Load.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (if ((Base_dLoc.v_normalizePath entry) = (Base_dLoc.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__372))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__372) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__373))
  | _ -> failwith "DT: impossible branch"
) else Core.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 971 "Vunac/Loader/Load.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 977 "Vunac/Loader/Load.vuna"
let v_preloadedImports = (fun (allowed : string Core.t_List B_dData_dMaybe.t_Maybe) (pkg : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (let isEntry = (fun (mc0 : Loader_dModules.t_Module) -> (if ((Loader_dModules.v_modulePackageOf mc0) = pkg) then ((Loader_dModules.v_moduleNameOf mc0) = Loader_dModules.v_entryModuleName) else false)) in (let entryNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter isEntry) preloaded)) in (let otherNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not (isEntry m)))) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic Core.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__374) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__374))) otherNames)
  | _ -> failwith "DT: impossible branch"
) in (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append entryNames) visible)) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names)))))))

# 997 "Vunac/Loader/Load.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__375) -> (Frontend_dPackages_dPkg.v_packageExports dtb__375)
  | _ -> failwith "DT: impossible branch"
))

# 1430 "Vunac/Loader/Load.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module Core.t_List) (mc3 : Loader_dModules.t_Module Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__376, dtb__377) -> (let name = (Loader_dModules.v_moduleNameOf dtb__376) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__376) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__376)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__376).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__376)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls site) (dtb__376).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef Core.t_List) -> ((Base_dCheck.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__377)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1427 "Vunac/Loader/Load.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1474 "Vunac/Loader/Load.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__378, dtb__379) -> (match dtb__378 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 } -> (if (dtb__380 = mc1) then dtb__381 else ((v_defsOfModule dtb__379) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1478 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> (if ((B_dData_dList.v_memName dtb__382) dtb__383) then (v_dedupeNameList dtb__383) else (Core.C_List__x58__x58_ (dtb__382, (v_dedupeNameList dtb__383))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1464 "Vunac/Loader/Load.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (own : Loader_dMacro.t_MacroDef Core.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (Core.C_List__x58__x58_ (own, (Core.C_List__x58__x58_ (directDefs, (Core.C_List__x58__x58_ (transitiveDefs, Core.C_List_Nil))))))))))))

# 1453 "Vunac/Loader/Load.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> (let name = (Loader_dModules.v_moduleNameOf dtb__384) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (Core.C_List__x58__x58_ (dtb__384, dtb__385))) (Loader_dModules.v_moduleAllImportsOf dtb__384)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__385) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1450 "Vunac/Loader/Load.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) -> (((v_buildModuleTablesGo defs) modules) Core.C_List_Nil))

# 1410 "Vunac/Loader/Load.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (entryDecls : Frontend_dAst.t_Decl Core.t_List) (entryImports : Frontend_dAst.t_Import Core.t_List) (entryImplicit : Frontend_dAst.t_Import Core.t_List) (entryFixes : Frontend_dAst.t_FixityDecl Core.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl Core.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef Core.t_List) -> ((Base_dCheck.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCheck.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1518 "Vunac/Loader/Load.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__386, dtb__387) -> (match dtb__386 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__388; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__389 } -> (if (dtb__388 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__389)) else ((v_lookupModuleMacros dtb__387) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1548 "Vunac/Loader/Load.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (Core.C_List__x58__x58_ (imp, Core.C_List_Nil)))))

# 1560 "Vunac/Loader/Load.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1554 "Vunac/Loader/Load.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__390) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__390))
  | _ -> failwith "DT: impossible branch"
))

# 1604 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__391, dtb__392) -> (Core.C_List__x58__x58_ ((dtb__391).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__392)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1579 "Vunac/Loader/Load.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1585 "Vunac/Loader/Load.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (Core.C_List__x58__x58_ (imp, Core.C_List_Nil)))))

# 1619 "Vunac/Loader/Load.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__393, dtb__394) -> (if (if (dtb__393 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__393)) then true else ((v_anyNameSuffixIn mc0) dtb__394))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1614 "Vunac/Loader/Load.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__395, dtb__396) -> (if ((v_anyNameSuffixIn dtb__395) mc1) then true else ((v_anyOpDeclared dtb__396) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1639 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__397, dtb__398) -> (Core.C_List__x58__x58_ ((dtb__397).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__398)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1629 "Vunac/Loader/Load.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__399, dtb__400, dtb__401, dtb__402) -> (Core.C_List__x58__x58_ (dtb__399, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__403, dtb__404, dtb__405) -> (Core.C_List__x58__x58_ (dtb__403, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__406, dtb__407, dtb__408, dtb__409) -> (Core.C_List__x58__x58_ (dtb__406, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__410, dtb__411, dtb__412, dtb__413) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__414, dtb__415, dtb__416, dtb__417, dtb__418) -> (Core.C_List__x58__x58_ (dtb__414, (v_classMethodNames dtb__417)))
  | Frontend_dAst.C_Decl_DRecord (dtb__419, dtb__420, dtb__421, dtb__422, dtb__423, dtb__424, dtb__425) -> (Core.C_List__x58__x58_ (dtb__419, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__426, dtb__427, dtb__428, dtb__429, dtb__430, dtb__431, dtb__432, dtb__433, dtb__434, dtb__435) -> (Core.C_List__x58__x58_ (dtb__426, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1625 "Vunac/Loader/Load.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__436, dtb__437) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__436)) (v_definedNamesOf dtb__437))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1610 "Vunac/Loader/Load.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1643 "Vunac/Loader/Load.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__438, dtb__439) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__438) mc0) then true else ((v_anyNameIn mc0) dtb__439))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1600 "Vunac/Loader/Load.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1652 "Vunac/Loader/Load.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__440) -> (dtb__440).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1658 "Vunac/Loader/Load.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__441, dtb__442) -> (match dtb__441 with
  | Frontend_dAst.C_Decl_DInstance (dtb__443, dtb__444, dtb__445, dtb__446) -> true
  | _ -> (v_anyInstanceDecl dtb__442)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vunac/Loader/Load.vuna"
let v_entryModuleOfSource = (fun (pkg : string) (name : string) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (implicit : Frontend_dAst.t_Import Core.t_List) (sf : Frontend_dAst.t_SourceFile) (surface : Frontend_dCst.t_FixityFacts) -> (match (v_withSelectors (sf).Frontend_dAst.f_SourceFile_sourceFileDecls) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__447) -> (Base_dDiagnostic.C_Check_ErrC (dtb__447))
  | Base_dDiagnostic.C_Check_OkC (dtb__448) -> (match (((((((v_computeExports modules) name) (sf).Frontend_dAst.f_SourceFile_sourceFileModDecl) imports) dtb__448) (sf).Frontend_dAst.f_SourceFile_sourceFileExports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__449) -> (Base_dDiagnostic.C_Check_ErrC (dtb__449))
  | Base_dDiagnostic.C_Check_OkC (dtb__450) -> (let exports = ((B_dData_dList.v_filter v_isEntryMainExport) dtb__450) in (Base_dDiagnostic.C_Check_OkC ({ Loader_dModules.f_Module_moduleNameOf = name; Loader_dModules.f_Module_modulePackageOf = pkg; Loader_dModules.f_Module_moduleImportsOf = imports; Loader_dModules.f_Module_moduleImplicitImportsOf = implicit; Loader_dModules.f_Module_moduleDeclsOf = dtb__448; Loader_dModules.f_Module_moduleExportsOf = exports; Loader_dModules.f_Module_moduleFixitiesOf = (sf).Frontend_dAst.f_SourceFile_sourceFileFixities; Loader_dModules.f_Module_moduleMacrosOf = (sf).Frontend_dAst.f_SourceFile_sourceFileMacros; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames imports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf name) (sf).Frontend_dAst.f_SourceFile_sourceFileOpacity); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf exports); Loader_dModules.f_Module_moduleFixFactsOf = surface; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb__448) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 758 "Vunac/Loader/Load.vuna"
let rec v_loadAllCore = (fun (dtb_u_u904 : string) (dtb_u_u907 : int) (dtb_u_u908 : t_RootSet) (dtb_u_u909 : string) (dtb_u_u910 : bool) (dtb_u_u911 : Loader_dModules.t_Module Core.t_List) (dtb_u_u912 : string Core.t_List) (dtb_u_u913 : Frontend_dAst.t_Import Core.t_List) -> (if (dtb_u_u907 <= 0) then (let dtb_u_u915 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun dtb_u_u916 -> dtb_u_u915)))) else (match dtb_u_u913 with
  | Core.C_List_Nil -> (let dtb_u_u918 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u911)) in (Obj.repr ((fun dtb_u_u919 -> dtb_u_u918))))
  | Core.C_List__x58__x58_ (dtb_u_u920, dtb_u_u921) -> (Obj.repr ((fun dtb_u_u926 -> (let dtb_u_u929 = (((((((((v_loadModule_u_udirect dtb_u_u904) (dtb_u_u907 - 1)) dtb_u_u908) dtb_u_u909) dtb_u_u910) dtb_u_u911) dtb_u_u912) dtb_u_u920) dtb_u_u926) in (match dtb_u_u929 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u930) -> (let dtb_u_u932 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u930)) in dtb_u_u932)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u934) -> (((((((((v_loadAllCore_u_udirect dtb_u_u904) (dtb_u_u907 - 1)) dtb_u_u908) dtb_u_u909) dtb_u_u910) dtb_u_u934) dtb_u_u912) dtb_u_u921) dtb_u_u926)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 806 "Vunac/Loader/Load.vuna"
and v_loadModule = (fun (dtb_u_u935 : string) (dtb_u_u938 : int) (dtb_u_u939 : t_RootSet) (dtb_u_u940 : string) (dtb_u_u941 : bool) (dtb_u_u942 : Loader_dModules.t_Module Core.t_List) (dtb_u_u943 : string Core.t_List) (dtb_u_u944 : Frontend_dAst.t_Import) -> (let dtb_u_u945 = (Frontend_dAst.v_importName dtb_u_u944) in (let dtb_u_u946 = (((v_visibleRootsOf dtb_u_u939) dtb_u_u941) dtb_u_u940) in (if (dtb_u_u938 <= 0) then (let dtb_u_u948 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun dtb_u_u949 -> dtb_u_u948)))) else (if (if (if ((dtb_u_u939).f_RootSet_rsEntryModule <> "") then (dtb_u_u945 = (dtb_u_u939).f_RootSet_rsEntryModule) else false) then (if (Core.v_not dtb_u_u941) then true else ((v_entryImportsItself dtb_u_u939) dtb_u_u943)) else false) then (let dtb_u_u951 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u944)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u945))) dtb_u_u945)) in (Obj.repr ((fun dtb_u_u952 -> dtb_u_u951)))) else (if ((B_dData_dList.v_memName dtb_u_u945) dtb_u_u943) then (let dtb_u_u954 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u944)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u945) dtb_u_u943)))) ((v_showCycle dtb_u_u945) dtb_u_u943))) in (Obj.repr ((fun dtb_u_u955 -> dtb_u_u954)))) else (match ((Loader_dModules.v_findModule dtb_u_u942) dtb_u_u945) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u956) -> (Obj.repr ((fun dtb_u_u961 -> (let dtb_u_u962 = Obj.obj ((if dtb_u_u941 then (let dtb_u_u965 = false in (Obj.repr ((fun dtb_u_u966 -> dtb_u_u965)))) else (((v_appModuleExists dtb_u_u935) dtb_u_u939) dtb_u_u945))) in (let dtb_u_u967 = (dtb_u_u962 dtb_u_u961) in (if dtb_u_u967 then (let dtb_u_u969 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u944)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u945, (Loader_dModules.v_joinRootDirs dtb_u_u946)))) dtb_u_u945) (Loader_dModules.v_joinRootDirs dtb_u_u946))) in dtb_u_u969) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u946) dtb_u_u940) dtb_u_u956) then (let dtb_u_u972 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u942)) in dtb_u_u972) else (let dtb_u_u975 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u944)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u945, (Loader_dModules.v_modulePackageOf dtb_u_u956)))) dtb_u_u945) (Loader_dModules.v_modulePackageOf dtb_u_u956))) in dtb_u_u975))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u945) then (Obj.repr ((fun dtb_u_u981 -> (let dtb_u_u984 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u935) dtb_u_u946) dtb_u_u945) dtb_u_u940) (Frontend_dAst.v_importSpan dtb_u_u944)) dtb_u_u981) in (match dtb_u_u984 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u985) -> (match (dtb_u_u944).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u987 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u987)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u989) -> (let dtb_u_u990 = (Base_dLoc.v_splitOnDot dtb_u_u945) in (let dtb_u_u998 = ((((((v_pathPrefixOf_u_udirect dtb_u_u935) dtb_u_u946) dtb_u_u940) dtb_u_u990) ((B_dData_dList.v_length dtb_u_u990) - 1)) dtb_u_u981) in (let dtb_u_u999 = dtb_u_u998 in (match dtb_u_u999 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1000) -> (match dtb_u_u1000 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1001; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1002 } -> (let dtb_u_u1010 = (((((((((v_loadModule_u_udirect dtb_u_u935) (dtb_u_u938 - 1)) dtb_u_u939) dtb_u_u940) dtb_u_u941) dtb_u_u942) dtb_u_u943) { Frontend_dAst.f_Import_importName = dtb_u_u1001; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u944)) }) dtb_u_u981) in (match dtb_u_u1010 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1011) -> (let dtb_u_u1013 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1011)) in dtb_u_u1013)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1015) -> (match ((Loader_dModules.v_findModule dtb_u_u1015) dtb_u_u1001) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1017 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u1017)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1019) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1015) dtb_u_u1001) ((v_nsDropLocal dtb_u_u1002) dtb_u_u990)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1021 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u1021)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1023) -> (((((((((v_loadModule_u_udirect dtb_u_u935) (dtb_u_u938 - 1)) dtb_u_u939) dtb_u_u940) dtb_u_u941) dtb_u_u1015) dtb_u_u943) { Frontend_dAst.f_Import_importName = dtb_u_u1023; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u944)) }) dtb_u_u981)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1025 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u1025)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1027) -> (let dtb_u_u1028 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1027) in (let dtb_u_u1029 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1027) in (let dtb_u_u1030 = (Loader_dModules.v_isAppRoot dtb_u_u1029) in (let dtb_u_u1031 = (Loader_dModules.v_isEntryModulePath dtb_u_u1028) in (let dtb_u_u1032 = (if ((dtp_log_on 3) "Vunac.Loader.Load") then (((dtp_log_emit 3) "Vunac.Loader.Load") ("parse-module=" ^ dtb_u_u945)) else 0) in (let dtb_u_u1040 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u935) dtb_u_u1028) dtb_u_u981) in (let dtb_u_u1048 = ((((v_parseFileWithPath_u_udirect dtb_u_u935) dtb_u_u1028) dtb_u_u1040) dtb_u_u981) in (match dtb_u_u1048 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1049) -> (let dtb_u_u1051 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1049)) in dtb_u_u1051)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1053) -> (let dtb_u_u1054 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1053) in (let dtb_u_u1055 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1053) in (let dtb_u_u1056 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1057 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1058 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1059 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1060 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1061 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1062 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1063 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1064 = ((v_namespaceImportsOf dtb_u_u1057) dtb_u_u1062) in (match (if dtb_u_u1031 then (((v_checkEntryHeader (fun (dtb_u_u1065 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1065)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1028))) dtb_u_u1028)))) dtb_u_u945) dtb_u_u1056) else ((v_validateModuleHeader dtb_u_u945) dtb_u_u1056)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1066) -> (let dtb_u_u1068 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1066)) in dtb_u_u1068)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1070) -> (match ((Loader_dModules.v_validateImports dtb_u_u945) dtb_u_u1064) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071) -> (let dtb_u_u1073 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1073)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1075) -> (let dtb_u_u1083 = ((((((v_implicitImports_u_udirect dtb_u_u935) (((v_visibleRootsOf dtb_u_u939) dtb_u_u1030) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029)) dtb_u_u945) dtb_u_u1064) dtb_u_u981) in (match dtb_u_u1083 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1084) -> (let dtb_u_u1086 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1084)) in dtb_u_u1086)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1088) -> (let dtb_u_u1096 = (((((((((v_loadAllCore_u_udirect dtb_u_u935) (dtb_u_u938 - 1)) dtb_u_u939) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029)) dtb_u_u1030) dtb_u_u942) (Core.C_List__x58__x58_ (dtb_u_u945, dtb_u_u943))) ((B_dData_dList.v_append dtb_u_u1064) dtb_u_u1088)) dtb_u_u981) in (match dtb_u_u1096 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1101) -> (let dtb_u_u1102 = ((Loader_dModules.v_normalizeImports dtb_u_u1101) dtb_u_u1064) in (match (v_withSelectors dtb_u_u1060) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103) -> (let dtb_u_u1105 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103)) in dtb_u_u1105)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1107) -> (match (((((((v_computeExports dtb_u_u1101) dtb_u_u945) dtb_u_u1056) dtb_u_u1102) dtb_u_u1060) dtb_u_u1061) dtb_u_u1062) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108) -> (let dtb_u_u1110 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108)) in dtb_u_u1110)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1112) -> (let dtb_u_u1113 = dtb_u_u1058 in (let dtb_u_u1114 = (if dtb_u_u1031 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1112) else dtb_u_u1112) in (let dtb_u_u1116 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u945; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1102; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1088; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1107; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1114; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1113; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1059; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1102) dtb_u_u1056)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1102) dtb_u_u1062)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u945) dtb_u_u1063); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1114); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1055; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1107) }, dtb_u_u1101)))) in dtb_u_u1116)))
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
))))) else (let dtb_u_u1119 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u944)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u945))) dtb_u_u945)) in (Obj.repr ((fun dtb_u_u1120 -> dtb_u_u1119)))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 758 "Vunac/Loader/Load.vuna"
and v_loadAllCore_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u915 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u915) else (match imports with
  | Core.C_List_Nil -> (let dtb_u_u918 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u918)
  | Core.C_List__x58__x58_ (dtb_u_u920, dtb_u_u921) -> (let dtb_u_u929 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u920) _u_ueffTok) in (match dtb_u_u929 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u930) -> (let dtb_u_u932 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u930)) in dtb_u_u932)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u934) -> (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u934) stack) dtb_u_u921) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 806 "Vunac/Loader/Load.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u945 = (Frontend_dAst.v_importName imp) in (let dtb_u_u946 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u948 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u948) else (if (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u945 = (rset).f_RootSet_rsEntryModule) else false) then (if (Core.v_not allowApp) then true else ((v_entryImportsItself rset) stack)) else false) then (let dtb_u_u951 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u945))) dtb_u_u945)) in dtb_u_u951) else (if ((B_dData_dList.v_memName dtb_u_u945) stack) then (let dtb_u_u954 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u945) stack)))) ((v_showCycle dtb_u_u945) stack))) in dtb_u_u954) else (match ((Loader_dModules.v_findModule modules) dtb_u_u945) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u956) -> (let dtb_u_u962 = Obj.obj ((if allowApp then (let dtb_u_u965 = false in (Obj.repr ((fun dtb_u_u966 -> dtb_u_u965)))) else (((v_appModuleExists nFs) rset) dtb_u_u945))) in (let dtb_u_u967 = (dtb_u_u962 _u_ueffTok) in (if dtb_u_u967 then (let dtb_u_u969 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u945, (Loader_dModules.v_joinRootDirs dtb_u_u946)))) dtb_u_u945) (Loader_dModules.v_joinRootDirs dtb_u_u946))) in dtb_u_u969) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u946) importerPkg) dtb_u_u956) then (let dtb_u_u972 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u972) else (let dtb_u_u975 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u945, (Loader_dModules.v_modulePackageOf dtb_u_u956)))) dtb_u_u945) (Loader_dModules.v_modulePackageOf dtb_u_u956))) in dtb_u_u975)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u945) then (let dtb_u_u984 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u946) dtb_u_u945) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u984 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u985) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u987 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u987)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u989) -> (let dtb_u_u990 = (Base_dLoc.v_splitOnDot dtb_u_u945) in (let dtb_u_u998 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u946) importerPkg) dtb_u_u990) ((B_dData_dList.v_length dtb_u_u990) - 1)) _u_ueffTok) in (let dtb_u_u999 = dtb_u_u998 in (match dtb_u_u999 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1000) -> (match dtb_u_u1000 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1001; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1002 } -> (let dtb_u_u1010 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1001; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u1010 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1011) -> (let dtb_u_u1013 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1011)) in dtb_u_u1013)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1015) -> (match ((Loader_dModules.v_findModule dtb_u_u1015) dtb_u_u1001) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1017 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u1017)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1019) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1015) dtb_u_u1001) ((v_nsDropLocal dtb_u_u1002) dtb_u_u990)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1021 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u1021)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1023) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1015) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1023; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1025 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u985)) in dtb_u_u1025)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1027) -> (let dtb_u_u1028 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1027) in (let dtb_u_u1029 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1027) in (let dtb_u_u1030 = (Loader_dModules.v_isAppRoot dtb_u_u1029) in (let dtb_u_u1031 = (Loader_dModules.v_isEntryModulePath dtb_u_u1028) in (let dtb_u_u1032 = (if ((dtp_log_on 3) "Vunac.Loader.Load") then (((dtp_log_emit 3) "Vunac.Loader.Load") ("parse-module=" ^ dtb_u_u945)) else 0) in (let dtb_u_u1040 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1028) _u_ueffTok) in (let dtb_u_u1048 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u1028) dtb_u_u1040) _u_ueffTok) in (match dtb_u_u1048 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1049) -> (let dtb_u_u1051 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1049)) in dtb_u_u1051)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1053) -> (let dtb_u_u1054 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1053) in (let dtb_u_u1055 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1053) in (let dtb_u_u1056 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1057 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1058 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1059 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1060 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1061 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1062 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1063 = (dtb_u_u1054).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1064 = ((v_namespaceImportsOf dtb_u_u1057) dtb_u_u1062) in (match (if dtb_u_u1031 then (((v_checkEntryHeader (fun (dtb_u_u1065 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1065)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1028))) dtb_u_u1028)))) dtb_u_u945) dtb_u_u1056) else ((v_validateModuleHeader dtb_u_u945) dtb_u_u1056)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1066) -> (let dtb_u_u1068 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1066)) in dtb_u_u1068)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1070) -> (match ((Loader_dModules.v_validateImports dtb_u_u945) dtb_u_u1064) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071) -> (let dtb_u_u1073 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1071)) in dtb_u_u1073)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1075) -> (let dtb_u_u1083 = ((((((v_implicitImports_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1030) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029)) dtb_u_u945) dtb_u_u1064) _u_ueffTok) in (match dtb_u_u1083 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1084) -> (let dtb_u_u1086 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1084)) in dtb_u_u1086)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1088) -> (let dtb_u_u1096 = (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029)) dtb_u_u1030) modules) (Core.C_List__x58__x58_ (dtb_u_u945, stack))) ((B_dData_dList.v_append dtb_u_u1064) dtb_u_u1088)) _u_ueffTok) in (match dtb_u_u1096 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097) -> (let dtb_u_u1099 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1097)) in dtb_u_u1099)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1101) -> (let dtb_u_u1102 = ((Loader_dModules.v_normalizeImports dtb_u_u1101) dtb_u_u1064) in (match (v_withSelectors dtb_u_u1060) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103) -> (let dtb_u_u1105 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1103)) in dtb_u_u1105)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1107) -> (match (((((((v_computeExports dtb_u_u1101) dtb_u_u945) dtb_u_u1056) dtb_u_u1102) dtb_u_u1060) dtb_u_u1061) dtb_u_u1062) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108) -> (let dtb_u_u1110 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108)) in dtb_u_u1110)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1112) -> (let dtb_u_u1113 = dtb_u_u1058 in (let dtb_u_u1114 = (if dtb_u_u1031 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1112) else dtb_u_u1112) in (let dtb_u_u1116 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u945; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1029); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1102; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1088; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1107; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1114; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1113; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1059; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1102) dtb_u_u1056)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1102) dtb_u_u1062)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u945) dtb_u_u1063); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1114); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1055; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1107) }, dtb_u_u1101)))) in dtb_u_u1116)))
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
)) else (let dtb_u_u1119 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u945))) dtb_u_u945)) in dtb_u_u1119))
  | _ -> failwith "DT: impossible branch"
)))))))

# 754 "Vunac/Loader/Load.vuna"
let v_loadAll = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((((((((v_loadAllCore nFs) fuel) rset) importerPkg) allowApp) modules) stack) imports))

# 754 "Vunac/Loader/Load.vuna"
let v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (((((((((v_loadAllCore_u_udirect nFs) fuel) rset) importerPkg) allowApp) modules) stack) imports) _u_ueffTok))

# 1007 "Vunac/Loader/Load.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1131 : string) (dtb_u_u1134 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1135 : t_RootSet) (dtb_u_u1136 : string) (dtb_u_u1137 : bool) (dtb_u_u1138 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1139 : Frontend_dAst.t_Import Core.t_List) (dtb_u_u1140 : Frontend_dAst.t_Import Core.t_List) (dtb_u_u1141 : bool) -> (Obj.repr ((fun dtb_u_u1146 -> (let dtb_u_u1149 = (((((((((v_loadAll_u_udirect dtb_u_u1131) v_loaderFuel) dtb_u_u1135) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1134)) dtb_u_u1137) dtb_u_u1138) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1139) ((B_dData_dList.v_append dtb_u_u1140) (((v_preloadedImports (v_rootExportsOf dtb_u_u1134)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1134)) dtb_u_u1138)))) dtb_u_u1146) in (match dtb_u_u1149 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1150) -> (let dtb_u_u1152 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1150)) in dtb_u_u1152)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1154) -> (if dtb_u_u1141 then (((((((((v_loadAllCore_u_udirect dtb_u_u1131) v_loaderFuel) dtb_u_u1135) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1134)) false) dtb_u_u1154) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1134) dtb_u_u1136)) dtb_u_u1146) else (let dtb_u_u1156 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1154)) in dtb_u_u1156))
  | _ -> failwith "DT: impossible branch"
))))))

# 1007 "Vunac/Loader/Load.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (implicit : Frontend_dAst.t_Import Core.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1149 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1149 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1150) -> (let dtb_u_u1152 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1150)) in dtb_u_u1152)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1154) -> (if includeExports then (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1154) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1156 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1154)) in dtb_u_u1156))
  | _ -> failwith "DT: impossible branch"
)))

# 1037 "Vunac/Loader/Load.vuna"
let v_loadCleanEntryProject = (fun (dtb_u_u1158 : string) (dtb_u_u1161 : bool) (dtb_u_u1162 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1163 : string) (dtb_u_u1164 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1165 : Loader_dModules.t_Module) -> (let dtb_u_u1166 = (Loader_dModules.v_moduleNameOf dtb_u_u1165) in (let dtb_u_u1167 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1162) in (let dtb_u_u1168 = { (v_rootSetFor dtb_u_u1162) with f_RootSet_rsEntryModule = dtb_u_u1166 } in (let dtb_u_u1169 = (((v_preloadedImports (v_rootExportsOf dtb_u_u1162)) dtb_u_u1167) dtb_u_u1164) in (Obj.repr ((fun dtb_u_u1174 -> (let dtb_u_u1177 = (((((((((v_loadAllCore_u_udirect dtb_u_u1158) v_loaderFuel) dtb_u_u1168) dtb_u_u1167) true) dtb_u_u1164) (Core.C_List__x58__x58_ (dtb_u_u1166, Core.C_List_Nil))) dtb_u_u1169) dtb_u_u1174) in (match dtb_u_u1177 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1178) -> (let dtb_u_u1180 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1178)) in dtb_u_u1180)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1182) -> (let dtb_u_u1188 = Obj.obj ((if dtb_u_u1161 then ((((((((v_loadAllCore dtb_u_u1158) v_loaderFuel) dtb_u_u1168) dtb_u_u1167) false) dtb_u_u1182) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1162) dtb_u_u1163)) else (let dtb_u_u1191 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1182)) in (Obj.repr ((fun dtb_u_u1192 -> dtb_u_u1191)))))) in (let dtb_u_u1193 = (dtb_u_u1188 dtb_u_u1174) in (let dtb_u_u1195 = (match dtb_u_u1193 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1197) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1197))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1198) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1162)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1198; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1167; Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1167) dtb_u_u1163); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1166; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1195)))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1037 "Vunac/Loader/Load.vuna"
let v_loadCleanEntryProject_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) (entryM : Loader_dModules.t_Module) _u_ueffTok -> (let dtb_u_u1166 = (Loader_dModules.v_moduleNameOf entryM) in (let dtb_u_u1167 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1168 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1166 } in (let dtb_u_u1169 = (((v_preloadedImports (v_rootExportsOf ctx)) dtb_u_u1167) preloaded) in (let dtb_u_u1177 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1168) dtb_u_u1167) true) preloaded) (Core.C_List__x58__x58_ (dtb_u_u1166, Core.C_List_Nil))) dtb_u_u1169) _u_ueffTok) in (match dtb_u_u1177 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1178) -> (let dtb_u_u1180 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1178)) in dtb_u_u1180)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1182) -> (let dtb_u_u1188 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1168) dtb_u_u1167) false) dtb_u_u1182) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1191 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1182)) in (Obj.repr ((fun dtb_u_u1192 -> dtb_u_u1191)))))) in (let dtb_u_u1193 = (dtb_u_u1188 _u_ueffTok) in (let dtb_u_u1195 = (match dtb_u_u1193 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1197) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1197))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1198) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1198; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1167; Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1167) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1166; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1195)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1073 "Vunac/Loader/Load.vuna"
let v_loadProjectFromEntrySource = (fun (dtb_u_u1199 : string) (dtb_u_u1202 : bool) (dtb_u_u1203 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1204 : string) (dtb_u_u1205 : Loader_dModules.t_Module Core.t_List) -> (Obj.repr ((fun dtb_u_u1210 -> (let dtb_u_u1213 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1199) dtb_u_u1204) dtb_u_u1210) in (if dtb_u_u1213 then (let dtb_u_u1221 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1199) dtb_u_u1204) dtb_u_u1210) in (let dtb_u_u1229 = ((((v_parseFileWithPath_u_udirect dtb_u_u1199) dtb_u_u1204) dtb_u_u1221) dtb_u_u1210) in (match dtb_u_u1229 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1230) -> (let dtb_u_u1232 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1230)) in dtb_u_u1232)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1234) -> (let dtb_u_u1235 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1234) in (let dtb_u_u1236 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1234) in (let dtb_u_u1237 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1238 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1239 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1240 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1241 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1242 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1204) in (let dtb_u_u1243 = { (v_rootSetFor dtb_u_u1203) with f_RootSet_rsEntryModule = dtb_u_u1242 } in (match (((v_checkEntryHeader (fun (dtb_u_u1244 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1244)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1204))) dtb_u_u1204)))) dtb_u_u1242) dtb_u_u1237) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1245) -> (let dtb_u_u1247 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1245)) in dtb_u_u1247)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1249) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1238) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1250) -> (let dtb_u_u1252 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1250)) in dtb_u_u1252)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1262 = ((((((v_implicitImports_u_udirect dtb_u_u1199) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1203)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) dtb_u_u1242) dtb_u_u1238) dtb_u_u1210) in (match dtb_u_u1262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (if (dtb_u_u1242 = "") then (let dtb_u_u1275 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1199) dtb_u_u1203) dtb_u_u1243) dtb_u_u1204) ((v_allowSelfAppOf dtb_u_u1203) dtb_u_u1204)) dtb_u_u1205) dtb_u_u1238) dtb_u_u1267) dtb_u_u1202) dtb_u_u1210) in (let dtb_u_u1277 = (match dtb_u_u1275 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1279) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1279))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1280) -> (let dtb_u_u1281 = ((Loader_dModules.v_normalizeImports dtb_u_u1280) dtb_u_u1238) in (match (v_withSelectors dtb_u_u1241) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1282) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1282))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1283) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1203)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1283; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1281; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1267; Loader_dModules.f_Project_projectModules = dtb_u_u1280; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1239; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1240; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) dtb_u_u1204); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1242; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1236 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1277)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) dtb_u_u1242) dtb_u_u1205) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1235) dtb_u_u1236) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1284) -> (let dtb_u_u1286 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1284)) in dtb_u_u1286)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1288) -> (let dtb_u_u1296 = (((((((((v_loadAllCore_u_udirect dtb_u_u1199) v_loaderFuel) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) ((v_allowSelfAppOf dtb_u_u1203) dtb_u_u1204)) (Core.C_List__x58__x58_ (dtb_u_u1288, dtb_u_u1205))) (Core.C_List__x58__x58_ (dtb_u_u1242, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1238) ((B_dData_dList.v_append dtb_u_u1267) (((v_preloadedImports (v_rootExportsOf dtb_u_u1203)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) dtb_u_u1205)))) dtb_u_u1210) in (match dtb_u_u1296 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297) -> (let dtb_u_u1299 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297)) in dtb_u_u1299)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1301) -> (let dtb_u_u1307 = Obj.obj ((if dtb_u_u1202 then ((((((((v_loadAllCore dtb_u_u1199) v_loaderFuel) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) false) dtb_u_u1301) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1203) dtb_u_u1204)) else (let dtb_u_u1310 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1301)) in (Obj.repr ((fun dtb_u_u1311 -> dtb_u_u1310)))))) in (let dtb_u_u1312 = (dtb_u_u1307 dtb_u_u1210) in (match dtb_u_u1312 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1313) -> (let dtb_u_u1315 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1313)) in dtb_u_u1315)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1317) -> (let dtb_u_u1318 = ((Loader_dModules.v_normalizeImports dtb_u_u1317) dtb_u_u1238) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) dtb_u_u1242) dtb_u_u1317) dtb_u_u1318) dtb_u_u1267) dtb_u_u1235) dtb_u_u1236) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1319) -> (let dtb_u_u1321 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1319)) in dtb_u_u1321)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1323) -> (let dtb_u_u1325 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1203)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1323) dtb_u_u1317); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1203)) dtb_u_u1204); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1242; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1236 }) in dtb_u_u1325)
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
))) else (let dtb_u_u1328 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (dtb_u_u1204))) dtb_u_u1204) in dtb_u_u1328)))))))

# 1073 "Vunac/Loader/Load.vuna"
let v_loadProjectFromEntrySource_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1213 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1213 then (let dtb_u_u1221 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1229 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1221) _u_ueffTok) in (match dtb_u_u1229 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1230) -> (let dtb_u_u1232 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1230)) in dtb_u_u1232)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1234) -> (let dtb_u_u1235 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1234) in (let dtb_u_u1236 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1234) in (let dtb_u_u1237 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1238 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1239 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1240 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1241 = (dtb_u_u1235).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1242 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1243 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1242 } in (match (((v_checkEntryHeader (fun (dtb_u_u1244 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1244)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1242) dtb_u_u1237) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1245) -> (let dtb_u_u1247 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1245)) in dtb_u_u1247)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1249) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1238) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1250) -> (let dtb_u_u1252 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1250)) in dtb_u_u1252)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1262 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1242) dtb_u_u1238) _u_ueffTok) in (match dtb_u_u1262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (if (dtb_u_u1242 = "") then (let dtb_u_u1275 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1243) entry) ((v_allowSelfAppOf ctx) entry)) preloaded) dtb_u_u1238) dtb_u_u1267) includeExports) _u_ueffTok) in (let dtb_u_u1277 = (match dtb_u_u1275 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1279) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1279))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1280) -> (let dtb_u_u1281 = ((Loader_dModules.v_normalizeImports dtb_u_u1280) dtb_u_u1238) in (match (v_withSelectors dtb_u_u1241) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1282) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1282))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1283) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1283; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1281; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1267; Loader_dModules.f_Project_projectModules = dtb_u_u1280; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1239; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1240; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1242; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1236 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1277)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1242) preloaded) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1235) dtb_u_u1236) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1284) -> (let dtb_u_u1286 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1284)) in dtb_u_u1286)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1288) -> (let dtb_u_u1296 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) entry)) (Core.C_List__x58__x58_ (dtb_u_u1288, preloaded))) (Core.C_List__x58__x58_ (dtb_u_u1242, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1238) ((B_dData_dList.v_append dtb_u_u1267) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1296 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297) -> (let dtb_u_u1299 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1297)) in dtb_u_u1299)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1301) -> (let dtb_u_u1307 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1301) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1310 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1301)) in (Obj.repr ((fun dtb_u_u1311 -> dtb_u_u1310)))))) in (let dtb_u_u1312 = (dtb_u_u1307 _u_ueffTok) in (match dtb_u_u1312 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1313) -> (let dtb_u_u1315 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1313)) in dtb_u_u1315)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1317) -> (let dtb_u_u1318 = ((Loader_dModules.v_normalizeImports dtb_u_u1317) dtb_u_u1238) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1242) dtb_u_u1317) dtb_u_u1318) dtb_u_u1267) dtb_u_u1235) dtb_u_u1236) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1319) -> (let dtb_u_u1321 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1319)) in dtb_u_u1321)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1323) -> (let dtb_u_u1325 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1323) dtb_u_u1317); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1242; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1236 }) in dtb_u_u1325)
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
))) else (let dtb_u_u1328 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (entry))) entry) in dtb_u_u1328))))

# 1061 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (let entryModule = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (entryModule = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) entryModule)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (if ((Loader_dModules.v_modulePackageOf dtb__544) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then ((((((v_loadCleanEntryProject nFs) includeExports) ctx) entry) preloaded) dtb__544) else (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded)
  | _ -> failwith "DT: impossible branch"
)))

# 1061 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1337 = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (dtb_u_u1337 = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) dtb_u_u1337)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1338) -> (if ((Loader_dModules.v_modulePackageOf dtb_u_u1338) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then (((((((v_loadCleanEntryProject_u_udirect nFs) includeExports) ctx) entry) preloaded) dtb_u_u1338) _u_ueffTok) else ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1057 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedModeGo nFs) includeExports) ctx) entry) preloaded))

# 1057 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))

# 1027 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1027 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 913 "Vunac/Loader/Load.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) Core.C_List_Nil))

# 913 "Vunac/Loader/Load.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) Core.C_List_Nil) _u_ueffTok))

# 1031 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1031 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1148 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo = (fun (dtb_u_u1363 : string) (dtb_u_u1366 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1367 : string Core.t_List) (dtb_u_u1368 : Loader_dModules.t_Module Core.t_List) -> (let dtb_u_u1369 = ((B_dData_dList.v_map (fun (dtb_u_u1384 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1384; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1367) in (let dtb_u_u1370 = (v_rootSetFor dtb_u_u1366) in (Obj.repr ((fun dtb_u_u1375 -> (let dtb_u_u1378 = (((((((((v_loadAll_u_udirect dtb_u_u1363) v_loaderFuel) dtb_u_u1370) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1366)) (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1366)) dtb_u_u1368) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1369) (((v_preloadedImports (v_rootExportsOf dtb_u_u1366)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1366)) dtb_u_u1368))) dtb_u_u1375) in (let dtb_u_u1380 = (match dtb_u_u1378 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1382) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1382))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1383) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1366)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1383; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1366); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1366); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1380))))))))

# 1148 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1369 = ((B_dData_dList.v_map (fun (dtb_u_u1384 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1384; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1370 = (v_rootSetFor ctx) in (let dtb_u_u1378 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1370) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextIsTest ctx)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1369) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1380 = (match dtb_u_u1378 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1382) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1382))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1383) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1383; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1380)))))

# 1144 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) -> ((((v_loadProjectModulesWithPreloadedGo nFs) ctx) names) preloaded))

# 1144 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect nFs) ctx) names) preloaded) _u_ueffTok))

# 1141 "Vunac/Loader/Load.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) Core.C_List_Nil))

# 1141 "Vunac/Loader/Load.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) Core.C_List_Nil) _u_ueffTok))

# 1179 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo = (fun (dtb_u_u1396 : string) (dtb_u_u1399 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1400 : string) (dtb_u_u1401 : string) (dtb_u_u1402 : Loader_dModules.t_Module Core.t_List) -> (Obj.repr ((fun dtb_u_u1407 -> (let dtb_u_u1410 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1396) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1400) dtb_u_u1401) dtb_u_u1407) in (match dtb_u_u1410 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1411) -> (let dtb_u_u1413 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1411)) in dtb_u_u1413)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1415) -> (let dtb_u_u1416 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1415) in (let dtb_u_u1417 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1415) in (let dtb_u_u1418 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1419 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1420 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1421 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1422 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1423 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1400) in (let dtb_u_u1424 = { (v_rootSetFor dtb_u_u1399) with f_RootSet_rsEntryModule = dtb_u_u1423 } in (match (((v_checkEntryHeader (fun (dtb_u_u1425 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (dtb_u_u1400))) dtb_u_u1400))) dtb_u_u1423) dtb_u_u1418) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1426) -> (let dtb_u_u1428 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1426)) in dtb_u_u1428)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1430) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1419) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1431) -> (let dtb_u_u1433 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1431)) in dtb_u_u1433)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1435) -> (let dtb_u_u1443 = ((((((v_implicitImports_u_udirect dtb_u_u1396) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1399)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1423) dtb_u_u1419) dtb_u_u1407) in (match dtb_u_u1443 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444) -> (let dtb_u_u1446 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444)) in dtb_u_u1446)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1448) -> (if (dtb_u_u1423 = "") then (let dtb_u_u1456 = (((((((((v_loadAllCore_u_udirect dtb_u_u1396) v_loaderFuel) dtb_u_u1424) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) ((v_allowSelfAppOf dtb_u_u1399) dtb_u_u1400)) dtb_u_u1402) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1419) ((B_dData_dList.v_append dtb_u_u1448) (((v_preloadedImports (v_rootExportsOf dtb_u_u1399)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1402)))) dtb_u_u1407) in (let dtb_u_u1458 = (match dtb_u_u1456 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1460) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1460))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1461) -> (let dtb_u_u1462 = ((Loader_dModules.v_normalizeImports dtb_u_u1461) dtb_u_u1419) in (match (v_withSelectors dtb_u_u1422) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1463) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1463))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1464) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1399)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1464; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1462; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1448; Loader_dModules.f_Project_projectModules = dtb_u_u1461; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1420; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1421; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1400); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1423; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1417 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1458)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1423) dtb_u_u1402) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1416) dtb_u_u1417) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1465) -> (let dtb_u_u1467 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1465)) in dtb_u_u1467)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1469) -> (let dtb_u_u1477 = (((((((((v_loadAllCore_u_udirect dtb_u_u1396) v_loaderFuel) dtb_u_u1424) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) ((v_allowSelfAppOf dtb_u_u1399) dtb_u_u1400)) (Core.C_List__x58__x58_ (dtb_u_u1469, dtb_u_u1402))) (Core.C_List__x58__x58_ (dtb_u_u1423, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1419) ((B_dData_dList.v_append dtb_u_u1448) (((v_preloadedImports (v_rootExportsOf dtb_u_u1399)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1402)))) dtb_u_u1407) in (let dtb_u_u1479 = (match dtb_u_u1477 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1481) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1481))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1482) -> (let dtb_u_u1483 = ((Loader_dModules.v_normalizeImports dtb_u_u1482) dtb_u_u1419) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1423) dtb_u_u1482) dtb_u_u1483) dtb_u_u1448) dtb_u_u1416) dtb_u_u1417) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1485) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1399)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1485) dtb_u_u1482); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1399)) dtb_u_u1400); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1423; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1417 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1479))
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

# 1179 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1410 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1410 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1411) -> (let dtb_u_u1413 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1411)) in dtb_u_u1413)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1415) -> (let dtb_u_u1416 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1415) in (let dtb_u_u1417 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1415) in (let dtb_u_u1418 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1419 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1420 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1421 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1422 = (dtb_u_u1416).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1423 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1424 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1423 } in (match (((v_checkEntryHeader (fun (dtb_u_u1425 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1423) dtb_u_u1418) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1426) -> (let dtb_u_u1428 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1426)) in dtb_u_u1428)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1430) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1419) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1431) -> (let dtb_u_u1433 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1431)) in dtb_u_u1433)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1435) -> (let dtb_u_u1443 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1423) dtb_u_u1419) _u_ueffTok) in (match dtb_u_u1443 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444) -> (let dtb_u_u1446 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1444)) in dtb_u_u1446)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1448) -> (if (dtb_u_u1423 = "") then (let dtb_u_u1456 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1424) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1419) ((B_dData_dList.v_append dtb_u_u1448) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1458 = (match dtb_u_u1456 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1460) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1460))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1461) -> (let dtb_u_u1462 = ((Loader_dModules.v_normalizeImports dtb_u_u1461) dtb_u_u1419) in (match (v_withSelectors dtb_u_u1422) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1463) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1463))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1464) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1464; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1462; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1448; Loader_dModules.f_Project_projectModules = dtb_u_u1461; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1420; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1421; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1423; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1417 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1458)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1423) preloaded) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1416) dtb_u_u1417) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1465) -> (let dtb_u_u1467 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1465)) in dtb_u_u1467)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1469) -> (let dtb_u_u1477 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1424) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) (Core.C_List__x58__x58_ (dtb_u_u1469, preloaded))) (Core.C_List__x58__x58_ (dtb_u_u1423, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1419) ((B_dData_dList.v_append dtb_u_u1448) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1479 = (match dtb_u_u1477 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1481) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1481))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1482) -> (let dtb_u_u1483 = ((Loader_dModules.v_normalizeImports dtb_u_u1482) dtb_u_u1419) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1423) dtb_u_u1482) dtb_u_u1483) dtb_u_u1448) dtb_u_u1416) dtb_u_u1417) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1485) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1485) dtb_u_u1482); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1423; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1417 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1479))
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

# 1175 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectSourceWithPreloadedGo nFs) ctx) label) source) preloaded))

# 1175 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok))

# 1171 "Vunac/Loader/Load.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) Core.C_List_Nil))

# 1171 "Vunac/Loader/Load.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) Core.C_List_Nil) _u_ueffTok))

# 1252 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw = (fun (dtb_u_u1499 : string) (dtb_u_u1502 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1503 : string) (dtb_u_u1504 : string) (dtb_u_u1505 : Loader_dModules.t_Module Core.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1503) then (((((v_loadProjectSourceWithPreloadedGo dtb_u_u1499) dtb_u_u1502) dtb_u_u1503) dtb_u_u1504) dtb_u_u1505) else (Obj.repr ((fun dtb_u_u1510 -> (let dtb_u_u1513 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1499) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1503) dtb_u_u1504) dtb_u_u1510) in (match dtb_u_u1513 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1514) -> (let dtb_u_u1516 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1514)) in dtb_u_u1516)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1518) -> (let dtb_u_u1519 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1518) in (let dtb_u_u1520 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1518) in (let dtb_u_u1521 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1522 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1523 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1524 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1525 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1526 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1527 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1528 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1529 = (v_rootSetFor dtb_u_u1502) in (let dtb_u_u1530 = dtb_u_u1521 in (match dtb_u_u1530 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1531) -> (match dtb_u_u1531 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1532; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1533; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1534; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1535; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1536; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1537; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1538 } -> (let dtb_u_u1539 = ((v_namespaceImportsOf dtb_u_u1522) dtb_u_u1527) in (match ((Loader_dModules.v_validateImports dtb_u_u1532) dtb_u_u1539) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1540) -> (let dtb_u_u1542 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1540)) in dtb_u_u1542)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1544) -> (let dtb_u_u1552 = ((((((v_implicitImports_u_udirect dtb_u_u1499) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1502)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1502)) dtb_u_u1532) dtb_u_u1539) dtb_u_u1510) in (match dtb_u_u1552 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1553) -> (let dtb_u_u1555 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1553)) in dtb_u_u1555)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1557) -> (let dtb_u_u1565 = (((((((((v_loadAllCore_u_udirect dtb_u_u1499) v_loaderFuel) dtb_u_u1529) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1502)) ((v_allowSelfAppOf dtb_u_u1502) dtb_u_u1503)) dtb_u_u1505) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1539) ((B_dData_dList.v_append dtb_u_u1557) (((v_preloadedImports (v_rootExportsOf dtb_u_u1502)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1502)) dtb_u_u1505)))) dtb_u_u1510) in (match dtb_u_u1565 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1566) -> (let dtb_u_u1568 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1566)) in dtb_u_u1568)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1570) -> (let dtb_u_u1571 = ((Loader_dModules.v_normalizeImports dtb_u_u1570) dtb_u_u1539) in (match (v_withSelectors dtb_u_u1525) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1572) -> (let dtb_u_u1574 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1572)) in dtb_u_u1574)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1576) -> (match (((((((v_computeExports dtb_u_u1570) dtb_u_u1532) dtb_u_u1521) dtb_u_u1571) dtb_u_u1525) dtb_u_u1526) dtb_u_u1527) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577) -> (let dtb_u_u1579 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577)) in dtb_u_u1579)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1581) -> (let dtb_u_u1582 = dtb_u_u1523 in (let dtb_u_u1584 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1502)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1557; Loader_dModules.f_Project_projectModules = (Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1532; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1502); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1571; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1557; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1576; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1581; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1582; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1524; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1571) ((B_dData_dList.v_append dtb_u_u1534) dtb_u_u1527)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1532) dtb_u_u1528); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1581); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1520; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1576) }, dtb_u_u1570)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1502); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1502); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1584))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect dtb_u_u1499) dtb_u_u1502) dtb_u_u1503) dtb_u_u1504) dtb_u_u1505) dtb_u_u1510)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1252 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1513 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1513 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1514) -> (let dtb_u_u1516 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1514)) in dtb_u_u1516)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1518) -> (let dtb_u_u1519 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1518) in (let dtb_u_u1520 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1518) in (let dtb_u_u1521 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1522 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1523 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1524 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1525 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1526 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1527 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1528 = (dtb_u_u1519).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1529 = (v_rootSetFor ctx) in (let dtb_u_u1530 = dtb_u_u1521 in (match dtb_u_u1530 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1531) -> (match dtb_u_u1531 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1532; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1533; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1534; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1535; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1536; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1537; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1538 } -> (let dtb_u_u1539 = ((v_namespaceImportsOf dtb_u_u1522) dtb_u_u1527) in (match ((Loader_dModules.v_validateImports dtb_u_u1532) dtb_u_u1539) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1540) -> (let dtb_u_u1542 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1540)) in dtb_u_u1542)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1544) -> (let dtb_u_u1552 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1532) dtb_u_u1539) _u_ueffTok) in (match dtb_u_u1552 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1553) -> (let dtb_u_u1555 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1553)) in dtb_u_u1555)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1557) -> (let dtb_u_u1565 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1529) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1539) ((B_dData_dList.v_append dtb_u_u1557) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1565 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1566) -> (let dtb_u_u1568 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1566)) in dtb_u_u1568)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1570) -> (let dtb_u_u1571 = ((Loader_dModules.v_normalizeImports dtb_u_u1570) dtb_u_u1539) in (match (v_withSelectors dtb_u_u1525) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1572) -> (let dtb_u_u1574 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1572)) in dtb_u_u1574)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1576) -> (match (((((((v_computeExports dtb_u_u1570) dtb_u_u1532) dtb_u_u1521) dtb_u_u1571) dtb_u_u1525) dtb_u_u1526) dtb_u_u1527) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577) -> (let dtb_u_u1579 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577)) in dtb_u_u1579)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1581) -> (let dtb_u_u1582 = dtb_u_u1523 in (let dtb_u_u1584 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1557; Loader_dModules.f_Project_projectModules = (Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1532; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1571; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1557; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1576; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1581; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1582; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1524; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1571) ((B_dData_dList.v_append dtb_u_u1534) dtb_u_u1527)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1532) dtb_u_u1528); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1581); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1520; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1576) }, dtb_u_u1570)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1584))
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

# 1248 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadModuleSourceWithPreloadedRaw nFs) ctx) label) source) preloaded))

# 1248 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok))

# 1244 "Vunac/Loader/Load.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) Core.C_List_Nil))

# 1244 "Vunac/Loader/Load.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) Core.C_List_Nil) _u_ueffTok))

# 1327 "Vunac/Loader/Load.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1599 : string) (dtb_u_u1602 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1603 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1604 : string) (dtb_u_u1605 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1605 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1606; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1607; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1608; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1609; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1610; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1611; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1612; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1613 } -> (let dtb_u_u1614 = ((v_namespaceImportsOf dtb_u_u1607) dtb_u_u1612) in (let dtb_u_u1615 = (let dtb_u_u1650 = dtb_u_u1606 in (match dtb_u_u1650 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1651) -> (match dtb_u_u1651 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1652; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1653; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1654; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1655; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1656; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1657; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1658 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1652; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1652 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1604; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1616 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1615) in (let dtb_u_u1617 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1615) in (let dtb_u_u1618 = (v_rootSetFor dtb_u_u1602) in (match ((Loader_dModules.v_validateImports dtb_u_u1616) dtb_u_u1614) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1619) -> (let dtb_u_u1621 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1619)) in (Obj.repr ((fun dtb_u_u1622 -> dtb_u_u1621))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1623) -> (Obj.repr ((fun dtb_u_u1628 -> (let dtb_u_u1631 = ((((((v_implicitImports_u_udirect dtb_u_u1599) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1602)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1602)) dtb_u_u1617) dtb_u_u1614) dtb_u_u1628) in (match dtb_u_u1631 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1632) -> (let dtb_u_u1634 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1632)) in dtb_u_u1634)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1636) -> (let dtb_u_u1644 = (((((((((v_loadAll_u_udirect dtb_u_u1599) v_loaderFuel) dtb_u_u1618) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1602)) ((v_allowSelfAppOf dtb_u_u1602) dtb_u_u1604)) dtb_u_u1603) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1614) dtb_u_u1636)) dtb_u_u1628) in (let dtb_u_u1646 = (match dtb_u_u1644 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1648) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1648))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1649) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1649; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1649) ((B_dData_dList.v_append dtb_u_u1614) dtb_u_u1636)) dtb_u_u1608) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1646))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1327 "Vunac/Loader/Load.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1606; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1607; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1608; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1609; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1610; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1611; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1612; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1613 } -> (let dtb_u_u1614 = ((v_namespaceImportsOf dtb_u_u1607) dtb_u_u1612) in (let dtb_u_u1615 = (let dtb_u_u1650 = dtb_u_u1606 in (match dtb_u_u1650 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1651) -> (match dtb_u_u1651 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1652; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1653; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1654; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1655; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1656; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1657; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1658 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1652; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1652 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1616 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1615) in (let dtb_u_u1617 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1615) in (let dtb_u_u1618 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1616) dtb_u_u1614) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1619) -> (let dtb_u_u1621 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1619)) in dtb_u_u1621)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1623) -> (let dtb_u_u1631 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1617) dtb_u_u1614) _u_ueffTok) in (match dtb_u_u1631 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1632) -> (let dtb_u_u1634 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1632)) in dtb_u_u1634)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1636) -> (let dtb_u_u1644 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1618) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) ((v_allowSelfAppOf mc0) mc2)) mc1) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1614) dtb_u_u1636)) _u_ueffTok) in (let dtb_u_u1646 = (match dtb_u_u1644 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1648) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1648))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1649) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1649; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1649) ((B_dData_dList.v_append dtb_u_u1614) dtb_u_u1636)) dtb_u_u1608) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1646))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1315 "Vunac/Loader/Load.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1659 : string) (dtb_u_u1662 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1663 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1664 : string) (dtb_u_u1665 : string) -> (Obj.repr ((fun dtb_u_u1670 -> (let dtb_u_u1673 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1659) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1664) dtb_u_u1665) dtb_u_u1670) in (match dtb_u_u1673 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674) -> (let dtb_u_u1676 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674)) in dtb_u_u1676)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1678) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1659) dtb_u_u1662) dtb_u_u1663) dtb_u_u1664) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1678)) dtb_u_u1670)
  | _ -> failwith "DT: impossible branch"
))))))

# 1315 "Vunac/Loader/Load.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module Core.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1673 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1673 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674) -> (let dtb_u_u1676 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1674)) in dtb_u_u1676)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1678) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1678)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1357 "Vunac/Loader/Load.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1679 : string) (dtb_u_u1682 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1683 : string) (dtb_u_u1684 : string) -> (Obj.repr ((fun dtb_u_u1689 -> (let dtb_u_u1692 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1679) dtb_u_u1682) Core.C_List_Nil) dtb_u_u1683) dtb_u_u1684) dtb_u_u1689) in (let dtb_u_u1694 = (match dtb_u_u1692 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1696) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1696))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1697) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1697)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1694))))))

# 1357 "Vunac/Loader/Load.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1692 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) Core.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1694 = (match dtb_u_u1692 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1696) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1696))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1697) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1697)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1694)))

# 1666 "Vunac/Loader/Load.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiagnostic.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiagnostic.f_DiagEdit_editNewText = "" })

# 1590 "Vunac/Loader/Load.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (Core.C_List__x58__x58_ ((v_importRemovalEdit imp), Core.C_List_Nil)) }) (((Base_dErrorCatalog_dUsage.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1687 "Vunac/Loader/Load.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__635) -> (match dtb__635 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__636, dtb__637) -> (Core.C_List__x58__x58_ (dtb__636, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__638) -> (Core.C_List__x58__x58_ (dtb__638, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__639) -> (Core.C_List__x58__x58_ (dtb__639, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__640, dtb__641) -> dtb__641
  | _ -> (Core.C_List__x58__x58_ (n, Core.C_List_Nil))
)
  | _ -> (Core.C_List__x58__x58_ (n, Core.C_List_Nil))
)))

# 1676 "Vunac/Loader/Load.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1698 "Vunac/Loader/Load.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1702 "Vunac/Loader/Load.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__642, dtb__643) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_exportTargetOf dtb__642)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__643))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1563 "Vunac/Loader/Load.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl Core.t_List) (mc7 : string Core.t_List) (mc8 : Frontend_dAst.t_Import Core.t_List) -> (match mc8 with
  | Core.C_List__x58__x58_ (dtb__644, dtb__645) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__644))) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__644)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__644)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__644)) then true else ((v_moduleDeclaresInstance mc1) dtb__644)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__644))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__644))) in ((Base_dCheck.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__645)) (fun (more : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((if used then more else (Core.C_List__x58__x58_ ((v_unusedImportDiag dtb__644), more))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1729 "Vunac/Loader/Load.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__646, dtb__647, dtb__648, dtb__649, dtb__650, dtb__651, dtb__652) -> dtb__649
  | Frontend_dAst.C_Decl_DData (dtb__653, dtb__654, dtb__655, dtb__656, dtb__657, dtb__658, dtb__659, dtb__660, dtb__661, dtb__662) -> dtb__657
  | _ -> Core.C_List_Nil
))

# 1734 "Vunac/Loader/Load.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__663, dtb__664) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__665, dtb__666) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__667, dtb__668, dtb__669) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__670, dtb__671, dtb__672) -> ((mc0 mc1) dtb__670)
  | Frontend_dAst.C_Expr_EField (dtb__673, dtb__674, dtb__675) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__676, dtb__677, dtb__678, dtb__679) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__680, dtb__681, dtb__682) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__683, dtb__684, dtb__685, dtb__686) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__687, dtb__688, dtb__689, dtb__690, dtb__691, dtb__692) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__693, dtb__694, dtb__695) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__696, dtb__697, dtb__698) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__699, dtb__700) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__701, dtb__702) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__703, dtb__704) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__705, dtb__706) -> ((mc0 mc1) dtb__705)
  | _ -> failwith "DT: impossible branch"
))

# 1751 "Vunac/Loader/Load.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__707, dtb__708, dtb__709) -> ((mc0 mc1) dtb__707)
  | Frontend_dAst.C_Pat_PStr (dtb__710, dtb__711) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__712, dtb__713) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__714, dtb__715, dtb__716) -> ((mc0 mc1) dtb__714)
  | Frontend_dAst.C_Pat_PWild (dtb__717) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__718, dtb__719, dtb__720) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__721, dtb__722) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1710 "Vunac/Loader/Load.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1672 "Vunac/Loader/Load.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) decls))

# 1717 "Vunac/Loader/Load.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1722 "Vunac/Loader/Load.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) decls))

# 1527 "Vunac/Loader/Load.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (sourceDecls : Frontend_dAst.t_Decl Core.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl Core.t_List) (macroCalls : string Core.t_List) (reexports : string Core.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacroMap.v_macroBodyNamesOf sourceMacros)) in ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1502 "Vunac/Loader/Load.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (entryModule : string) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module Core.t_List) (macroCalls : string Core.t_List) (declsR : Frontend_dAst.t_Decl Core.t_List Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl Core.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__723) -> dtb__723
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (Core.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dCompilerObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> { ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)) with Loader_dModules.f_Namespaces_nsEntryModule = (if ((Loader_dModules.v_moduleNameOf m) = entryModule) then entryModule else "") })) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1483 "Vunac/Loader/Load.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : string) (mc5 : Loader_dModules.t_Module Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__724, dtb__725) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__724)) mc1) then ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__724)) mc2)) mc3) mc4) dtb__725)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__724, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__724).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (Core.C_List__x58__x58_ (dtb__724, dtb__725))) dtb__724))) (Loader_dModules.v_moduleDeclsOf dtb__724))))) (fun (decls2 : Frontend_dAst.t_Decl Core.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__724) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__726) -> dtb__726
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind ((((((((v_resolveModuleGo mc0) mc2) mc3) mc4) dtb__724) dtb__725) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__724)) mc2)) mc3) mc4) dtb__725)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1389 "Vunac/Loader/Load.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__727; Loader_dModules.f_Project_projectEntryImports = dtb__728; Loader_dModules.f_Project_projectImplicitImports = dtb__729; Loader_dModules.f_Project_projectModules = dtb__730; Loader_dModules.f_Project_projectEntryPkg = dtb__731; Loader_dModules.f_Project_projectEntryFixities = dtb__732; Loader_dModules.f_Project_projectEntryMacros = dtb__733; Loader_dModules.f_Project_projectEntryName = dtb__734; Loader_dModules.f_Project_projectEntryModule = dtb__735; Loader_dModules.f_Project_projectEntryFacts = dtb__736 } -> (let keep = ((B_dData_dList.v_filter (fun (n : string) -> (Core.v_not (Builtin.v_isBuiltinModule n)))) mc1) in (let projectFixities = ((v_dedupeFixitiesOf dtb__730) dtb__732) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__730) ((B_dData_dList.v_append dtb__728) dtb__729)) dtb__732) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__730) in ((Base_dCheck.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__730) dtb__727) dtb__728) dtb__729) dtb__732) dtb__736) dtb__734) dtb__735) dtb__733)))) (fun (prep : t_MacroPrep) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__736) entryVisible)) dtb__727)))) (fun (decls2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__734) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__730) dtb__731) dtb__735) ((B_dData_dList.v_append dtb__728) dtb__729)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__730) dtb__728) entryDecls) decls3) dtb__733) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) Core.C_List_Nil)))) (fun (entryWarns : Base_dDiagnostic.t_Diagnostic Core.t_List) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) keep) tbl) prep) dtb__735) dtb__730)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) }))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1376 "Vunac/Loader/Load.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) Core.C_List_Nil) project))

# 1380 "Vunac/Loader/Load.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) Core.C_List_Nil) project))

# 716 "Vunac/Loader/Load.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__737; f_RootSet_rootsDep = dtb__738; f_RootSet_rootsEntry = dtb__739; f_RootSet_rsEntryModule = dtb__740; f_RootSet_rsPackageName = dtb__741 } -> dtb__737
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vunac/Loader/Load.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__742; f_RootSet_rootsDep = dtb__743; f_RootSet_rootsEntry = dtb__744; f_RootSet_rsEntryModule = dtb__745; f_RootSet_rsPackageName = dtb__746 } -> dtb__743
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vunac/Loader/Load.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__747; f_RootSet_rootsDep = dtb__748; f_RootSet_rootsEntry = dtb__749; f_RootSet_rsEntryModule = dtb__750; f_RootSet_rsPackageName = dtb__751 } -> dtb__749
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vunac/Loader/Load.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__752; f_RootSet_rootsDep = dtb__753; f_RootSet_rootsEntry = dtb__754; f_RootSet_rsEntryModule = dtb__755; f_RootSet_rsPackageName = dtb__756 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vunac/Loader/Load.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__757; f_RootSet_rootsDep = dtb__758; f_RootSet_rootsEntry = dtb__759; f_RootSet_rsEntryModule = dtb__760; f_RootSet_rsPackageName = dtb__761 } -> dtb__761
  | _ -> failwith "DT: impossible branch"
))

# 1370 "Vunac/Loader/Load.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__762; f_ResolvedProject_rpDecls = dtb__763; f_ResolvedProject_rpModules = dtb__764 } -> dtb__762
  | _ -> failwith "DT: impossible branch"
))

# 1371 "Vunac/Loader/Load.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__765; f_ResolvedProject_rpDecls = dtb__766; f_ResolvedProject_rpModules = dtb__767 } -> dtb__766
  | _ -> failwith "DT: impossible branch"
))

# 1372 "Vunac/Loader/Load.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__768; f_ResolvedProject_rpDecls = dtb__769; f_ResolvedProject_rpModules = dtb__770 } -> dtb__770
  | _ -> failwith "DT: impossible branch"
))

# 1406 "Vunac/Loader/Load.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__771; f_MacroPrep_mpModules = dtb__772 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 1407 "Vunac/Loader/Load.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__773; f_MacroPrep_mpModules = dtb__774 } -> dtb__774
  | _ -> failwith "DT: impossible branch"
))
