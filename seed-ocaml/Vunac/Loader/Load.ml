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
  | Frontend_dAst.C_Decl_DExtern (dtb__42, dtb__43, dtb__44, dtb__45) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DSig (dtb__46, dtb__47, dtb__48, dtb__49) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DFun (dtb__50, dtb__51, dtb__52, dtb__53) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DInstance (dtb__54, dtb__55, dtb__56, dtb__57) -> ((v_findOwnData mc0) dtb__16)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vunac/Loader/Load.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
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
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Loader/Load.vuna"
let rec v_kindEndsInType = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__101, dtb__102) -> (if (dtb__101 = "Type") then true else false)
  | Frontend_dAst.C_Expr_EApp (dtb__103, dtb__104, dtb__105) -> (match dtb__103 with
  | Frontend_dAst.C_Expr_EVar (dtb__106, dtb__107) -> (if (dtb__106 = "->") then (match dtb__104 with
  | Core.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__111 with
  | Core.C_List_Nil -> (v_kindEndsInType dtb__110)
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

# 209 "Vunac/Loader/Load.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__120, dtb__121, dtb__122) -> (if (dtb__120 = mc0) then (v_kindEndsInType dtb__121) else ((v_typeKindAxiom mc0) dtb__119))
  | _ -> ((v_typeKindAxiom mc0) dtb__119)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vunac/Loader/Load.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__123, dtb__124) -> (if ((Frontend_dAst.v_ctorName dtb__123) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__123))) else ((v_findCtorNamed mc0) dtb__124))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vunac/Loader/Load.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__127; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__128; Frontend_dAst.f_ClassMethod_classMethodType = dtb__129; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__130 } -> (if (dtb__127 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__127)) else ((v_findMethodNamed mc0) dtb__126))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vunac/Loader/Load.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | Frontend_dAst.C_Decl_DData (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__136))) ((v_findOwnCtorNames mc0) dtb__132))
  | Frontend_dAst.C_Decl_DRecord (dtb__143, dtb__144, dtb__145, dtb__146, dtb__147, dtb__148, dtb__149) -> (if (dtb__143 = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__143 }, ((v_findOwnCtorNames mc0) dtb__132))) else ((v_findOwnCtorNames mc0) dtb__132))
  | Frontend_dAst.C_Decl_DClass (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc0))) dtb__153))) ((v_findOwnCtorNames mc0) dtb__132))
  | Frontend_dAst.C_Decl_DAxiom (dtb__155, dtb__156, dtb__157) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DExtern (dtb__158, dtb__159, dtb__160, dtb__161) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DSig (dtb__162, dtb__163, dtb__164, dtb__165) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DFun (dtb__166, dtb__167, dtb__168, dtb__169) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DInstance (dtb__170, dtb__171, dtb__172, dtb__173) -> ((v_findOwnCtorNames mc0) dtb__132)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 259 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__174, dtb__175) -> (Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__174; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__174); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__175)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__176, dtb__177) -> (Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__176; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__176); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__177)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 306 "Vunac/Loader/Load.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl Core.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 277 "Vunac/Loader/Load.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : string) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__178 with
  | Frontend_dAst.C_Decl_DData (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188, dtb__189) -> (if (dtb__180 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__180; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__180); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__180) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__183)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (if (dtb__190 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__190; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__190); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__190) (Core.C_List__x58__x58_ (dtb__190, Core.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__190)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3))
  | Frontend_dAst.C_Decl_DClass (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> (if (dtb__197 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__197; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__197); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__197) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__200)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__202, dtb__203, dtb__204) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DExtern (dtb__205, dtb__206, dtb__207, dtb__208) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__209, dtb__210, dtb__211, dtb__212) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__213, dtb__214, dtb__215, dtb__216) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__217, dtb__218, dtb__219, dtb__220) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__221, dtb__222) -> (if (if (if ((dtb__221).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__221).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__221).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (Core.C_List__x58__x58_ (dtb__221, ((v_ctorEntriesOfType mc0) dtb__222))) else ((v_ctorEntriesOfType mc0) dtb__222))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vunac/Loader/Load.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__223, dtb__224) -> (match dtb__223 with
  | Frontend_dAst.C_Decl_DRecord (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231) -> (if (dtb__225 = mc0) then true else ((v_isRecordDecl mc0) dtb__224))
  | _ -> ((v_isRecordDecl mc0) dtb__224)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vunac/Loader/Load.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl Core.t_List) (prefix : string) (target : string) -> (let m = (Base_dLoc.v_prefixOfName target) in (let base = (Base_dLoc.v_lastSeg target) in (if (m = prefix) then ((v_isRecordDecl base) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> ((v_isRecordDecl base) (Loader_dModules.v_moduleDeclsOf dtb__232))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))

# 325 "Vunac/Loader/Load.vuna"
let v_typeRefDominates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Frontend_dAst.t_Decl Core.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (match dtb__233 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__234; Loader_dModules.f_ExportRef_refTarget = dtb__235; Loader_dModules.f_ExportRef_refParent = dtb__236 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__237) -> (match dtb__237 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__238; Loader_dModules.f_ExportRef_refTarget = dtb__239; Loader_dModules.f_ExportRef_refParent = dtb__240 } -> (if (if (if (dtb__234 = "type") then (dtb__238 = "ctor") else false) then (dtb__235 = dtb__239) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__235) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vunac/Loader/Load.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match dtb__241 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__242; Loader_dModules.f_ExportRef_refTarget = dtb__243; Loader_dModules.f_ExportRef_refParent = dtb__244 } -> (Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__242; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__243; Loader_dModules.f_ExportEntry_parent = dtb__244 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vunac/Loader/Load.vuna"
let v_ownOrImportedTypeRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (match dtb__245 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__246; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__247 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__246); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 399 "Vunac/Loader/Load.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__248, dtb__249) -> (match dtb__248 with
  | Frontend_dAst.C_Decl_DData (dtb__250, dtb__251, dtb__252, dtb__253, dtb__254, dtb__255, dtb__256, dtb__257, dtb__258, dtb__259) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__250) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__253)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__249))
  | Frontend_dAst.C_Decl_DRecord (dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266) -> (if (dtb__260 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__260) (Core.C_List__x58__x58_ (dtb__260, Core.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__249))
  | Frontend_dAst.C_Decl_DClass (dtb__267, dtb__268, dtb__269, dtb__270, dtb__271) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__267) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__270)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__249))
  | Frontend_dAst.C_Decl_DAxiom (dtb__272, dtb__273, dtb__274) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DExtern (dtb__275, dtb__276, dtb__277, dtb__278) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DSig (dtb__279, dtb__280, dtb__281, dtb__282) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DFun (dtb__283, dtb__284, dtb__285, dtb__286) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DInstance (dtb__287, dtb__288, dtb__289, dtb__290) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vunac/Loader/Load.vuna"
let v_ownOrImportedValueRef2 = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | Core.C_List_Nil -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingValueIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | Core.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | Core.C_List__x58__x58_ (dtb__293, dtb__294) -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousConstructorExport (name))) name)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__291).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__291).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 370 "Vunac/Loader/Load.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__295) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__295); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vunac/Loader/Load.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry Core.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 448 "Vunac/Loader/Load.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 452 "Vunac/Loader/Load.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 468 "Vunac/Loader/Load.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__296, dtb__297) -> false
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 457 "Vunac/Loader/Load.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dLoc.t_Span) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name) else (Base_dDiagnostic.C_Check_OkC (entries)))))))))

# 522 "Vunac/Loader/Load.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__298, dtb__299) -> (if ((Frontend_dAst.v_importName dtb__298) = mc1) then true else ((v_hasImportOf dtb__299) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 513 "Vunac/Loader/Load.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import Core.t_List) (mc1 : Frontend_dAst.t_ExportItem Core.t_List) (mc2 : Frontend_dAst.t_Import Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__300 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__302, dtb__303, dtb__304) -> (if (if ((v_hasImportOf mc0) dtb__302) then true else ((v_hasImportOf mc2) dtb__302)) then (((v_namespaceImportsGo mc0) dtb__301) mc2) else (((v_namespaceImportsGo mc0) dtb__301) (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__302; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__303; Frontend_dAst.f_Import_importRef = dtb__304 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__301) mc2)
)
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 510 "Vunac/Loader/Load.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import Core.t_List) (items : Frontend_dAst.t_ExportItem Core.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) Core.C_List_Nil))))

# 135 "Vunac/Loader/Load.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module Core.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 534 "Vunac/Loader/Load.vuna"
let rec v_joinCommaNames = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__305, dtb__306) -> (match dtb__306 with
  | Core.C_List_Nil -> dtb__305
  | _ -> (String.concat "" [dtb__305; ", "; (v_joinCommaNames dtb__306)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vunac/Loader/Load.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import Core.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (prefix))) prefix)
  | Core.C_List__x58__x58_ (dtb__307, dtb__308) -> (match dtb__308 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__307))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 427 "Vunac/Loader/Load.vuna"
let v_exportBare = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (Core.v_not (Base_dLoc.v_containsDot name)) then ((Base_dCheck.v_bind (((((v_ownOrImportedTypeRef tbl) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind (((((v_ownOrImportedValueRef tbl) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__309) -> (Base_dDiagnostic.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__310) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__311) -> (if (((((v_typeRefDominates tbl) decls) prefix) tr) vr) then (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiagnostic.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((((((v_exportSelective tbl) prefix) m) (Base_dLoc.v_lastSeg name)) name) sp)))))

# 472 "Vunac/Loader/Load.vuna"
let v_exportTypeAll = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (Core.v_not (Base_dLoc.v_containsDot name)) then (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> (Base_dDiagnostic.C_Check_OkC (dtb__312))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let base = (Base_dLoc.v_lastSeg name) in (match ((Loader_dModules.v_findExportType es) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = base; Loader_dModules.f_ExportEntry_target = (dtb__313).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__313).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dResolve.v_rnAt2 sp) (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (base, m))) base) m)
  | _ -> failwith "DT: impossible branch"
))))))))

# 559 "Vunac/Loader/Load.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 563 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string Core.t_List) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__314, dtb__315) -> (if (if ((dtb__314).Loader_dModules.f_ExportEntry_kind = "ctor") then (Core.v_not ((B_dData_dList.v_memName (dtb__314).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__315) else (Core.C_List__x58__x58_ (dtb__314, ((v_filterExportMembers mc0) dtb__315))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vunac/Loader/Load.vuna"
let v_exportItemEntries = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : Frontend_dAst.t_Import Core.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__316, dtb__317) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__316) (Frontend_dAst.v_nodeRefSpan dtb__317))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__318, dtb__319, dtb__320) -> ((Base_dCheck.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__318) (Frontend_dAst.v_nodeRefSpan dtb__320))) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_filterExportMembers dtb__319) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__321, dtb__322) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__321) (Frontend_dAst.v_nodeRefSpan dtb__322))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__323, dtb__324, dtb__325) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__323)) (fun (m : string) -> (match dtb__324 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOfIn mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (if (dtb__326 = dtb__323) then (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (((v_namespaceEntry dtb__323) m), Core.C_List_Nil)))) else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (((v_namespaceEntry dtb__323) m), (Core.C_List__x58__x58_ (((v_namespaceEntry dtb__326) m), Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__327, dtb__328) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__327)) (fun (m : string) -> ((Loader_dModules.v_exportsOfIn mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vunac/Loader/Load.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 577 "Vunac/Loader/Load.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry Core.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__329, dtb__330) -> (let key = (v_exportEntryKey dtb__329) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (((v_dedupeByFullKey dtb__330) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__330) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) key) 1) mc1)) (Core.C_List__x58__x58_ (dtb__329, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vunac/Loader/Load.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry Core.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil))

# 597 "Vunac/Loader/Load.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : Frontend_dAst.t_Import Core.t_List) (mc4 : Frontend_dAst.t_ExportItem Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__332, dtb__333) -> ((Base_dCheck.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__332)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> ((Base_dCheck.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__333)) (fun (tail : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 586 "Vunac/Loader/Load.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Core.t_List) (mc3 : Frontend_dAst.t_Import Core.t_List) (mc4 : Frontend_dAst.t_ExportItem Core.t_List) -> (match mc4 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCheck.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 604 "Vunac/Loader/Load.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> (match dtb__334 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__335; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__336; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__337; Frontend_dAst.f_ModDecl_modDeclExports = dtb__338; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__339; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__340; Frontend_dAst.f_ModDecl_modDeclRef = dtb__341 } -> (if (dtb__335 = mc0) then (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit)) else (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__341)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__335))) dtb__335))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__342, dtb__343) -> (match (dtb__342).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (Core.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__342)), ((v_opaqueNamesOf mc0) dtb__343)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__343)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (Core.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__342))), ((v_opaqueNamesOf mc0) dtb__343)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vunac/Loader/Load.vuna"
let v_abstractOpaquePrefix = ":"

# 623 "Vunac/Loader/Load.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 633 "Vunac/Loader/Load.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 637 "Vunac/Loader/Load.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 642 "Vunac/Loader/Load.vuna"
let v_isEntryMainExport = (fun (e : Loader_dModules.t_ExportEntry) -> ((e).Loader_dModules.f_ExportEntry_public <> Loader_dModules.v_entryMainName))

# 662 "Vunac/Loader/Load.vuna"
let v_replaceModule = (fun (new_ : Loader_dModules.t_Module) (modules : Loader_dModules.t_Module Core.t_List) -> (Core.C_List__x58__x58_ (new_, ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not ((Loader_dModules.v_moduleNameOf m) = (Loader_dModules.v_moduleNameOf new_))))) modules))))

# 679 "Vunac/Loader/Load.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__344, dtb__345) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vunac/Loader/Load.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__346, dtb__347, dtb__348) -> (match dtb__347 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__349) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__346, dtb__349, (Frontend_dAst.v_detachedNodeRef dtb__348)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__346, (Frontend_dAst.v_detachedNodeRef dtb__348)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__346, (Frontend_dAst.v_detachedNodeRef dtb__348)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__350, dtb__351) -> (Frontend_dAst.C_ExportItem_XBare (dtb__350, (Frontend_dAst.v_detachedNodeRef dtb__351)))
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vunac/Loader/Load.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module Core.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (extraExports : Frontend_dAst.t_ExportSpec Core.t_List) (extraReexports : Frontend_dAst.t_ExportItem Core.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (match dtb__352 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__353; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__354; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__355; Frontend_dAst.f_ModDecl_modDeclExports = dtb__356; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__357; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__358; Frontend_dAst.f_ModDecl_modDeclRef = dtb__359 } -> (if dtb__354 then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__359)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (match dtb__360 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__361; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__362; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__363; Frontend_dAst.f_ModDecl_modDeclExports = dtb__364; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__365; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__366; Frontend_dAst.f_ModDecl_modDeclRef = dtb__367 } -> (if dtb__362 then (((((v_explicitExports modules) prefix) decls) imports) dtb__363) else (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 689 "Vunac/Loader/Load.vuna"
let v_showCycle = (fun (name : string) (stack : string Core.t_List) -> (Base_dLoc.v_joinArrows (B_dData_dList.v_reverse (Core.C_List__x58__x58_ (name, stack)))))

# 696 "Vunac/Loader/Load.vuna"
let v_implicitImports = (fun (dtb_u_u626 : string) (dtb_u_u629 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u630 : string) (dtb_u_u631 : string) (dtb_u_u632 : Frontend_dAst.t_Import Core.t_List) -> (let dtb_u_u633 = (Loader_dModules.v_importModuleNames dtb_u_u632) in (let dtb_u_u635 = (Base_dDiagnostic.C_Check_OkC ((if (if (dtb_u_u631 = "Core") then true else ((B_dData_dList.v_memName "Core") dtb_u_u633)) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Core"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Core.C_List_Nil))))) in (Obj.repr ((fun dtb_u_u636 -> dtb_u_u635))))))

# 696 "Vunac/Loader/Load.vuna"
let v_implicitImports_u_udirect = (fun (nFs : string) (_uroots : Frontend_dPackages_dPkg.t_Root Core.t_List) (_uimporterPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (let dtb_u_u633 = (Loader_dModules.v_importModuleNames imports) in (let dtb_u_u635 = (Base_dDiagnostic.C_Check_OkC ((if (if (currentName = "Core") then true else ((B_dData_dList.v_memName "Core") dtb_u_u633)) then Core.C_List_Nil else (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Core"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Core.C_List_Nil))))) in dtb_u_u635)))

# 705 "Vunac/Loader/Load.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCheck.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : Core.t_Unit) -> (Base_dDiagnostic.C_Check_OkC (project)))))

# 709 "Vunac/Loader/Load.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 714 "Vunac/Loader/Load.vuna"
let v_loaderFuel = 1048576

# 731 "Vunac/Loader/Load.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 738 "Vunac/Loader/Load.vuna"
let v_allowSelfAppOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) -> (if (Loader_dModules.v_isAppSourcePath label) then true else (if (Frontend_dPackages_dPkg.v_contextIsTest ctx) then (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__368) -> ((Frontend_dPackages_dPkg.v_isTestPathOf dtb__368) label)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false)))

# 749 "Vunac/Loader/Load.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__369) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (Core.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__369), Core.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 786 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__370, dtb__371) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__370, ((v_nsTakeLocal (mc0 - 1)) dtb__371))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vunac/Loader/Load.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u657 : string) (dtb_u_u660 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u661 : string) (dtb_u_u662 : string Core.t_List) (dtb_u_u663 : int) -> (if (dtb_u_u663 < 1) then (let dtb_u_u665 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun dtb_u_u666 -> dtb_u_u665)))) else (Obj.repr ((fun dtb_u_u671 -> (let dtb_u_u674 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u657) dtb_u_u660) (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u663) dtb_u_u662))) dtb_u_u661) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u671) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u674)) then (let dtb_u_u676 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u663) dtb_u_u662)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u663 })) in dtb_u_u676) else ((((((v_pathPrefixOf_u_udirect dtb_u_u657) dtb_u_u660) dtb_u_u661) dtb_u_u662) (dtb_u_u663 - 1)) dtb_u_u671))))))))
# 777 "Vunac/Loader/Load.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root Core.t_List) (importerPkg : string) (segs : string Core.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u665 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u665) else (let dtb_u_u674 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) Core.C_List_Nil) Core.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u674)) then (let dtb_u_u676 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u676) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 790 "Vunac/Loader/Load.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__374, dtb__375) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__374, dtb__375)) else ((v_nsDropLocal (mc0 - 1)) dtb__375))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vunac/Loader/Load.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u682 : string) (dtb_u_u685 : Frontend_dPackages_dPkg.t_Root Core.t_List) (dtb_u_u686 : string) -> (match dtb_u_u685 with
  | Core.C_List__x58__x58_ (dtb_u_u687, dtb_u_u688) -> (Obj.repr ((fun dtb_u_u693 -> (let dtb_u_u696 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u682) ((Loader_dModules.v_modulePath dtb_u_u687) dtb_u_u686)) dtb_u_u693) in (if dtb_u_u696 then (let dtb_u_u698 = true in dtb_u_u698) else ((((v_appModuleExistsIn_u_udirect dtb_u_u682) dtb_u_u688) dtb_u_u686) dtb_u_u693))))))
  | Core.C_List_Nil -> (let dtb_u_u701 = false in (Obj.repr ((fun dtb_u_u702 -> dtb_u_u701))))
  | _ -> failwith "DT: impossible branch"
))
# 798 "Vunac/Loader/Load.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root Core.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb_u_u687, dtb_u_u688) -> (let dtb_u_u696 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u687) mc1)) _u_ueffTok) in (if dtb_u_u696 then (let dtb_u_u698 = true in dtb_u_u698) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u688) mc1) _u_ueffTok)))
  | Core.C_List_Nil -> (let dtb_u_u701 = false in dtb_u_u701)
  | _ -> failwith "DT: impossible branch"
))

# 795 "Vunac/Loader/Load.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 795 "Vunac/Loader/Load.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 807 "Vunac/Loader/Load.vuna"
let v_entryImportsItself = (fun (mc0 : t_RootSet) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__380, dtb__381) -> (dtb__380 = (mc0).f_RootSet_rsEntryModule)
  | _ -> failwith "DT: impossible branch"
))

# 924 "Vunac/Loader/Load.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((Core.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 947 "Vunac/Loader/Load.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 935 "Vunac/Loader/Load.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dLoc.t_Span) -> Core.t_Unit Base_dDiagnostic.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__384) -> (match dtb__384 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__385; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__386; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__387; Frontend_dAst.f_ModDecl_modDeclExports = dtb__388; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__389; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__390; Frontend_dAst.f_ModDecl_modDeclRef = dtb__391 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__391)) else (if (dtb__385 <> mc1) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__391)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__385))) dtb__385) else (if (if (if (if (if dtb__386 then true else (v_notEmptyList dtb__387)) then true else (v_notEmptyList dtb__388)) then true else (v_notEmptyList dtb__389)) then true else (v_notEmptyList dtb__390)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__391)) else (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 959 "Vunac/Loader/Load.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (if ((Base_dLoc.v_normalizePath entry) = (Base_dLoc.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__392))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__392) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__393) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__393))
  | _ -> failwith "DT: impossible branch"
) else Core.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 976 "Vunac/Loader/Load.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 982 "Vunac/Loader/Load.vuna"
let v_preloadedImports = (fun (allowed : string Core.t_List B_dData_dMaybe.t_Maybe) (pkg : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (let isEntry = (fun (mc0 : Loader_dModules.t_Module) -> (if ((Loader_dModules.v_modulePackageOf mc0) = pkg) then ((Loader_dModules.v_moduleNameOf mc0) = Loader_dModules.v_entryModuleName) else false)) in (let entryNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter isEntry) preloaded)) in (let otherNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not (isEntry m)))) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic Core.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__394))) otherNames)
  | _ -> failwith "DT: impossible branch"
) in (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append entryNames) visible)) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names)))))))

# 1002 "Vunac/Loader/Load.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__395) -> (Frontend_dPackages_dPkg.v_packageExports dtb__395)
  | _ -> failwith "DT: impossible branch"
))

# 1435 "Vunac/Loader/Load.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module Core.t_List) (mc3 : Loader_dModules.t_Module Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__396, dtb__397) -> (let name = (Loader_dModules.v_moduleNameOf dtb__396) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__396) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__396)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__396).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__396)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls site) (dtb__396).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef Core.t_List) -> ((Base_dCheck.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__397)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1432 "Vunac/Loader/Load.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1479 "Vunac/Loader/Load.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__398, dtb__399) -> (match dtb__398 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__400; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 } -> (if (dtb__400 = mc1) then dtb__401 else ((v_defsOfModule dtb__399) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1483 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__402, dtb__403) -> (if ((B_dData_dList.v_memName dtb__402) dtb__403) then (v_dedupeNameList dtb__403) else (Core.C_List__x58__x58_ (dtb__402, (v_dedupeNameList dtb__403))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1469 "Vunac/Loader/Load.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (own : Loader_dMacro.t_MacroDef Core.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Core.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (Core.C_List__x58__x58_ (own, (Core.C_List__x58__x58_ (directDefs, (Core.C_List__x58__x58_ (transitiveDefs, Core.C_List_Nil))))))))))))

# 1458 "Vunac/Loader/Load.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__404, dtb__405) -> (let name = (Loader_dModules.v_moduleNameOf dtb__404) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (Core.C_List__x58__x58_ (dtb__404, dtb__405))) (Loader_dModules.v_moduleAllImportsOf dtb__404)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__405) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1455 "Vunac/Loader/Load.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) -> (((v_buildModuleTablesGo defs) modules) Core.C_List_Nil))

# 1415 "Vunac/Loader/Load.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (entryDecls : Frontend_dAst.t_Decl Core.t_List) (entryImports : Frontend_dAst.t_Import Core.t_List) (entryImplicit : Frontend_dAst.t_Import Core.t_List) (entryFixes : Frontend_dAst.t_FixityDecl Core.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl Core.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef Core.t_List) -> ((Base_dCheck.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCheck.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef Core.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1523 "Vunac/Loader/Load.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__406, dtb__407) -> (match dtb__406 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__409 } -> (if (dtb__408 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__409)) else ((v_lookupModuleMacros dtb__407) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1553 "Vunac/Loader/Load.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (Core.C_List__x58__x58_ (imp, Core.C_List_Nil)))))

# 1565 "Vunac/Loader/Load.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1559 "Vunac/Loader/Load.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__410) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__410))
  | _ -> failwith "DT: impossible branch"
))

# 1609 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__411, dtb__412) -> (Core.C_List__x58__x58_ ((dtb__411).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__412)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1584 "Vunac/Loader/Load.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1590 "Vunac/Loader/Load.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (Core.C_List__x58__x58_ (imp, Core.C_List_Nil)))))

# 1624 "Vunac/Loader/Load.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__413, dtb__414) -> (if (if (dtb__413 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__413)) then true else ((v_anyNameSuffixIn mc0) dtb__414))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1619 "Vunac/Loader/Load.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__415, dtb__416) -> (if ((v_anyNameSuffixIn dtb__415) mc1) then true else ((v_anyOpDeclared dtb__416) mc1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1645 "Vunac/Loader/Load.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__417, dtb__418) -> (Core.C_List__x58__x58_ ((dtb__417).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__418)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1634 "Vunac/Loader/Load.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__419, dtb__420, dtb__421, dtb__422) -> (Core.C_List__x58__x58_ (dtb__419, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__423, dtb__424, dtb__425, dtb__426) -> (Core.C_List__x58__x58_ (dtb__423, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__427, dtb__428, dtb__429) -> (Core.C_List__x58__x58_ (dtb__427, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__430, dtb__431, dtb__432, dtb__433) -> (Core.C_List__x58__x58_ (dtb__430, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__434, dtb__435, dtb__436, dtb__437) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (Core.C_List__x58__x58_ (dtb__438, (v_classMethodNames dtb__441)))
  | Frontend_dAst.C_Decl_DRecord (dtb__443, dtb__444, dtb__445, dtb__446, dtb__447, dtb__448, dtb__449) -> (Core.C_List__x58__x58_ (dtb__443, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__450, dtb__451, dtb__452, dtb__453, dtb__454, dtb__455, dtb__456, dtb__457, dtb__458, dtb__459) -> (Core.C_List__x58__x58_ (dtb__450, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1630 "Vunac/Loader/Load.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__460, dtb__461) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__460)) (v_definedNamesOf dtb__461))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1615 "Vunac/Loader/Load.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1649 "Vunac/Loader/Load.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__462, dtb__463) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__462) mc0) then true else ((v_anyNameIn mc0) dtb__463))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1605 "Vunac/Loader/Load.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1658 "Vunac/Loader/Load.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module Core.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__464) -> (dtb__464).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1664 "Vunac/Loader/Load.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__465, dtb__466) -> (match dtb__465 with
  | Frontend_dAst.C_Decl_DInstance (dtb__467, dtb__468, dtb__469, dtb__470) -> true
  | _ -> (v_anyInstanceDecl dtb__466)
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vunac/Loader/Load.vuna"
let v_entryModuleOfSource = (fun (pkg : string) (name : string) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (implicit : Frontend_dAst.t_Import Core.t_List) (sf : Frontend_dAst.t_SourceFile) (surface : Frontend_dCst.t_FixityFacts) -> (match (v_withSelectors (sf).Frontend_dAst.f_SourceFile_sourceFileDecls) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__471) -> (Base_dDiagnostic.C_Check_ErrC (dtb__471))
  | Base_dDiagnostic.C_Check_OkC (dtb__472) -> (match (((((((v_computeExports modules) name) (sf).Frontend_dAst.f_SourceFile_sourceFileModDecl) imports) dtb__472) (sf).Frontend_dAst.f_SourceFile_sourceFileExports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__473) -> (Base_dDiagnostic.C_Check_ErrC (dtb__473))
  | Base_dDiagnostic.C_Check_OkC (dtb__474) -> (let exports = ((B_dData_dList.v_filter v_isEntryMainExport) dtb__474) in (Base_dDiagnostic.C_Check_OkC ({ Loader_dModules.f_Module_moduleNameOf = name; Loader_dModules.f_Module_modulePackageOf = pkg; Loader_dModules.f_Module_moduleImportsOf = imports; Loader_dModules.f_Module_moduleImplicitImportsOf = implicit; Loader_dModules.f_Module_moduleDeclsOf = dtb__472; Loader_dModules.f_Module_moduleExportsOf = exports; Loader_dModules.f_Module_moduleFixitiesOf = (sf).Frontend_dAst.f_SourceFile_sourceFileFixities; Loader_dModules.f_Module_moduleMacrosOf = (sf).Frontend_dAst.f_SourceFile_sourceFileMacros; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames imports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf name) (sf).Frontend_dAst.f_SourceFile_sourceFileOpacity); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf exports); Loader_dModules.f_Module_moduleFixFactsOf = surface; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb__472) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vunac/Loader/Load.vuna"
let rec v_loadAllCore = (fun (dtb_u_u928 : string) (dtb_u_u931 : int) (dtb_u_u932 : t_RootSet) (dtb_u_u933 : string) (dtb_u_u934 : bool) (dtb_u_u935 : Loader_dModules.t_Module Core.t_List) (dtb_u_u936 : string Core.t_List) (dtb_u_u937 : Frontend_dAst.t_Import Core.t_List) -> (if (dtb_u_u931 <= 0) then (let dtb_u_u939 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun dtb_u_u940 -> dtb_u_u939)))) else (match dtb_u_u937 with
  | Core.C_List_Nil -> (let dtb_u_u942 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u935)) in (Obj.repr ((fun dtb_u_u943 -> dtb_u_u942))))
  | Core.C_List__x58__x58_ (dtb_u_u944, dtb_u_u945) -> (Obj.repr ((fun dtb_u_u950 -> (let dtb_u_u953 = (((((((((v_loadModule_u_udirect dtb_u_u928) (dtb_u_u931 - 1)) dtb_u_u932) dtb_u_u933) dtb_u_u934) dtb_u_u935) dtb_u_u936) dtb_u_u944) dtb_u_u950) in (match dtb_u_u953 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u954) -> (let dtb_u_u956 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u954)) in dtb_u_u956)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u958) -> (((((((((v_loadAllCore_u_udirect dtb_u_u928) (dtb_u_u931 - 1)) dtb_u_u932) dtb_u_u933) dtb_u_u934) dtb_u_u958) dtb_u_u936) dtb_u_u945) dtb_u_u950)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 811 "Vunac/Loader/Load.vuna"
and v_loadModule = (fun (dtb_u_u959 : string) (dtb_u_u962 : int) (dtb_u_u963 : t_RootSet) (dtb_u_u964 : string) (dtb_u_u965 : bool) (dtb_u_u966 : Loader_dModules.t_Module Core.t_List) (dtb_u_u967 : string Core.t_List) (dtb_u_u968 : Frontend_dAst.t_Import) -> (let dtb_u_u969 = (Frontend_dAst.v_importName dtb_u_u968) in (let dtb_u_u970 = (((v_visibleRootsOf dtb_u_u963) dtb_u_u965) dtb_u_u964) in (if (dtb_u_u962 <= 0) then (let dtb_u_u972 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun dtb_u_u973 -> dtb_u_u972)))) else (if (if (if ((dtb_u_u963).f_RootSet_rsEntryModule <> "") then (dtb_u_u969 = (dtb_u_u963).f_RootSet_rsEntryModule) else false) then (if (Core.v_not dtb_u_u965) then true else ((v_entryImportsItself dtb_u_u963) dtb_u_u967)) else false) then (let dtb_u_u975 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u968)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u969))) dtb_u_u969)) in (Obj.repr ((fun dtb_u_u976 -> dtb_u_u975)))) else (if ((B_dData_dList.v_memName dtb_u_u969) dtb_u_u967) then (let dtb_u_u978 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u968)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u969) dtb_u_u967)))) ((v_showCycle dtb_u_u969) dtb_u_u967))) in (Obj.repr ((fun dtb_u_u979 -> dtb_u_u978)))) else (match ((Loader_dModules.v_findModule dtb_u_u966) dtb_u_u969) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u980) -> (Obj.repr ((fun dtb_u_u985 -> (let dtb_u_u986 = Obj.obj ((if dtb_u_u965 then (let dtb_u_u989 = false in (Obj.repr ((fun dtb_u_u990 -> dtb_u_u989)))) else (((v_appModuleExists dtb_u_u959) dtb_u_u963) dtb_u_u969))) in (let dtb_u_u991 = (dtb_u_u986 dtb_u_u985) in (if dtb_u_u991 then (let dtb_u_u993 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u968)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u969, (Loader_dModules.v_joinRootDirs dtb_u_u970)))) dtb_u_u969) (Loader_dModules.v_joinRootDirs dtb_u_u970))) in dtb_u_u993) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u970) dtb_u_u964) dtb_u_u980) then (let dtb_u_u996 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u966)) in dtb_u_u996) else (let dtb_u_u999 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u968)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u969, (Loader_dModules.v_modulePackageOf dtb_u_u980)))) dtb_u_u969) (Loader_dModules.v_modulePackageOf dtb_u_u980))) in dtb_u_u999))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u969) then (Obj.repr ((fun dtb_u_u1005 -> (let dtb_u_u1008 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u959) dtb_u_u970) dtb_u_u969) dtb_u_u964) (Frontend_dAst.v_importSpan dtb_u_u968)) dtb_u_u1005) in (match dtb_u_u1008 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009) -> (match (dtb_u_u968).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1011 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1011)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1013) -> (let dtb_u_u1014 = (Base_dLoc.v_splitOnDot dtb_u_u969) in (let dtb_u_u1022 = ((((((v_pathPrefixOf_u_udirect dtb_u_u959) dtb_u_u970) dtb_u_u964) dtb_u_u1014) ((B_dData_dList.v_length dtb_u_u1014) - 1)) dtb_u_u1005) in (let dtb_u_u1023 = dtb_u_u1022 in (match dtb_u_u1023 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1024) -> (match dtb_u_u1024 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1025; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1026 } -> (let dtb_u_u1034 = (((((((((v_loadModule_u_udirect dtb_u_u959) (dtb_u_u962 - 1)) dtb_u_u963) dtb_u_u964) dtb_u_u965) dtb_u_u966) dtb_u_u967) { Frontend_dAst.f_Import_importName = dtb_u_u1025; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u968)) }) dtb_u_u1005) in (match dtb_u_u1034 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1035) -> (let dtb_u_u1037 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1035)) in dtb_u_u1037)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1039) -> (match ((Loader_dModules.v_findModule dtb_u_u1039) dtb_u_u1025) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1041 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1041)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1043) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1039) dtb_u_u1025) ((v_nsDropLocal dtb_u_u1026) dtb_u_u1014)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1045 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1045)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1047) -> (((((((((v_loadModule_u_udirect dtb_u_u959) (dtb_u_u962 - 1)) dtb_u_u963) dtb_u_u964) dtb_u_u965) dtb_u_u1039) dtb_u_u967) { Frontend_dAst.f_Import_importName = dtb_u_u1047; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u968)) }) dtb_u_u1005)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1049 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1049)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1051) -> (let dtb_u_u1052 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1051) in (let dtb_u_u1053 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1051) in (let dtb_u_u1054 = (Loader_dModules.v_isAppRoot dtb_u_u1053) in (let dtb_u_u1055 = (Loader_dModules.v_isEntryModulePath dtb_u_u1052) in (let dtb_u_u1056 = (if ((dtp_log_on 3) "Vunac.Loader.Load") then (((dtp_log_emit 3) "Vunac.Loader.Load") ("parse-module=" ^ dtb_u_u969)) else 0) in (let dtb_u_u1064 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u959) dtb_u_u1052) dtb_u_u1005) in (let dtb_u_u1072 = ((((v_parseFileWithPath_u_udirect dtb_u_u959) dtb_u_u1052) dtb_u_u1064) dtb_u_u1005) in (match dtb_u_u1072 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1073) -> (let dtb_u_u1075 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1073)) in dtb_u_u1075)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1077) -> (let dtb_u_u1078 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1077) in (let dtb_u_u1079 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1077) in (let dtb_u_u1080 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1081 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1082 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1083 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1084 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1085 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1086 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1087 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1088 = ((v_namespaceImportsOf dtb_u_u1081) dtb_u_u1086) in (match (if dtb_u_u1055 then (((v_checkEntryHeader (fun (dtb_u_u1089 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1089)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1052))) dtb_u_u1052)))) dtb_u_u969) dtb_u_u1080) else ((v_validateModuleHeader dtb_u_u969) dtb_u_u1080)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1090) -> (let dtb_u_u1092 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1090)) in dtb_u_u1092)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1094) -> (match ((Loader_dModules.v_validateImports dtb_u_u969) dtb_u_u1088) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1095) -> (let dtb_u_u1097 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1095)) in dtb_u_u1097)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1099) -> (let dtb_u_u1107 = ((((((v_implicitImports_u_udirect dtb_u_u959) (((v_visibleRootsOf dtb_u_u963) dtb_u_u1054) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053)) dtb_u_u969) dtb_u_u1088) dtb_u_u1005) in (match dtb_u_u1107 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108) -> (let dtb_u_u1110 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108)) in dtb_u_u1110)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1112) -> (let dtb_u_u1120 = (((((((((v_loadAllCore_u_udirect dtb_u_u959) (dtb_u_u962 - 1)) dtb_u_u963) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053)) dtb_u_u1054) dtb_u_u966) (Core.C_List__x58__x58_ (dtb_u_u969, dtb_u_u967))) ((B_dData_dList.v_append dtb_u_u1088) dtb_u_u1112)) dtb_u_u1005) in (match dtb_u_u1120 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121) -> (let dtb_u_u1123 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121)) in dtb_u_u1123)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1125) -> (let dtb_u_u1126 = ((Loader_dModules.v_normalizeImports dtb_u_u1125) dtb_u_u1088) in (match (v_withSelectors dtb_u_u1084) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1127) -> (let dtb_u_u1129 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1127)) in dtb_u_u1129)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1131) -> (match (((((((v_computeExports dtb_u_u1125) dtb_u_u969) dtb_u_u1080) dtb_u_u1126) dtb_u_u1084) dtb_u_u1085) dtb_u_u1086) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1132) -> (let dtb_u_u1134 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1132)) in dtb_u_u1134)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1136) -> (let dtb_u_u1137 = dtb_u_u1082 in (let dtb_u_u1138 = (if dtb_u_u1055 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1136) else dtb_u_u1136) in (let dtb_u_u1140 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u969; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1126; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1112; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1131; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1138; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1137; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1083; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1126) dtb_u_u1080)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1126) dtb_u_u1086)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u969) dtb_u_u1087); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1138); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1079; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1131) }, dtb_u_u1125)))) in dtb_u_u1140)))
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
))))) else (let dtb_u_u1143 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u968)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u969))) dtb_u_u969)) in (Obj.repr ((fun dtb_u_u1144 -> dtb_u_u1143)))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 763 "Vunac/Loader/Load.vuna"
and v_loadAllCore_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u939 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u939) else (match imports with
  | Core.C_List_Nil -> (let dtb_u_u942 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u942)
  | Core.C_List__x58__x58_ (dtb_u_u944, dtb_u_u945) -> (let dtb_u_u953 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u944) _u_ueffTok) in (match dtb_u_u953 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u954) -> (let dtb_u_u956 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u954)) in dtb_u_u956)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u958) -> (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u958) stack) dtb_u_u945) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 811 "Vunac/Loader/Load.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u969 = (Frontend_dAst.v_importName imp) in (let dtb_u_u970 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u972 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u972) else (if (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u969 = (rset).f_RootSet_rsEntryModule) else false) then (if (Core.v_not allowApp) then true else ((v_entryImportsItself rset) stack)) else false) then (let dtb_u_u975 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u969))) dtb_u_u969)) in dtb_u_u975) else (if ((B_dData_dList.v_memName dtb_u_u969) stack) then (let dtb_u_u978 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u969) stack)))) ((v_showCycle dtb_u_u969) stack))) in dtb_u_u978) else (match ((Loader_dModules.v_findModule modules) dtb_u_u969) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u980) -> (let dtb_u_u986 = Obj.obj ((if allowApp then (let dtb_u_u989 = false in (Obj.repr ((fun dtb_u_u990 -> dtb_u_u989)))) else (((v_appModuleExists nFs) rset) dtb_u_u969))) in (let dtb_u_u991 = (dtb_u_u986 _u_ueffTok) in (if dtb_u_u991 then (let dtb_u_u993 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u969, (Loader_dModules.v_joinRootDirs dtb_u_u970)))) dtb_u_u969) (Loader_dModules.v_joinRootDirs dtb_u_u970))) in dtb_u_u993) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u970) importerPkg) dtb_u_u980) then (let dtb_u_u996 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u996) else (let dtb_u_u999 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u969, (Loader_dModules.v_modulePackageOf dtb_u_u980)))) dtb_u_u969) (Loader_dModules.v_modulePackageOf dtb_u_u980))) in dtb_u_u999)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u969) then (let dtb_u_u1008 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u970) dtb_u_u969) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u1008 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1011 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1011)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1013) -> (let dtb_u_u1014 = (Base_dLoc.v_splitOnDot dtb_u_u969) in (let dtb_u_u1022 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u970) importerPkg) dtb_u_u1014) ((B_dData_dList.v_length dtb_u_u1014) - 1)) _u_ueffTok) in (let dtb_u_u1023 = dtb_u_u1022 in (match dtb_u_u1023 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1024) -> (match dtb_u_u1024 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1025; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1026 } -> (let dtb_u_u1034 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1025; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u1034 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1035) -> (let dtb_u_u1037 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1035)) in dtb_u_u1037)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1039) -> (match ((Loader_dModules.v_findModule dtb_u_u1039) dtb_u_u1025) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1041 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1041)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1043) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u1039) dtb_u_u1025) ((v_nsDropLocal dtb_u_u1026) dtb_u_u1014)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1045 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1045)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1047) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1039) stack) { Frontend_dAst.f_Import_importName = dtb_u_u1047; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1049 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1009)) in dtb_u_u1049)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1051) -> (let dtb_u_u1052 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1051) in (let dtb_u_u1053 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1051) in (let dtb_u_u1054 = (Loader_dModules.v_isAppRoot dtb_u_u1053) in (let dtb_u_u1055 = (Loader_dModules.v_isEntryModulePath dtb_u_u1052) in (let dtb_u_u1056 = (if ((dtp_log_on 3) "Vunac.Loader.Load") then (((dtp_log_emit 3) "Vunac.Loader.Load") ("parse-module=" ^ dtb_u_u969)) else 0) in (let dtb_u_u1064 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u1052) _u_ueffTok) in (let dtb_u_u1072 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u1052) dtb_u_u1064) _u_ueffTok) in (match dtb_u_u1072 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1073) -> (let dtb_u_u1075 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1073)) in dtb_u_u1075)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1077) -> (let dtb_u_u1078 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1077) in (let dtb_u_u1079 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1077) in (let dtb_u_u1080 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1081 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1082 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1083 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1084 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1085 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1086 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1087 = (dtb_u_u1078).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1088 = ((v_namespaceImportsOf dtb_u_u1081) dtb_u_u1086) in (match (if dtb_u_u1055 then (((v_checkEntryHeader (fun (dtb_u_u1089 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1089)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1052))) dtb_u_u1052)))) dtb_u_u969) dtb_u_u1080) else ((v_validateModuleHeader dtb_u_u969) dtb_u_u1080)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1090) -> (let dtb_u_u1092 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1090)) in dtb_u_u1092)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1094) -> (match ((Loader_dModules.v_validateImports dtb_u_u969) dtb_u_u1088) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1095) -> (let dtb_u_u1097 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1095)) in dtb_u_u1097)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1099) -> (let dtb_u_u1107 = ((((((v_implicitImports_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1054) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053)) dtb_u_u969) dtb_u_u1088) _u_ueffTok) in (match dtb_u_u1107 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108) -> (let dtb_u_u1110 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1108)) in dtb_u_u1110)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1112) -> (let dtb_u_u1120 = (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053)) dtb_u_u1054) modules) (Core.C_List__x58__x58_ (dtb_u_u969, stack))) ((B_dData_dList.v_append dtb_u_u1088) dtb_u_u1112)) _u_ueffTok) in (match dtb_u_u1120 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121) -> (let dtb_u_u1123 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1121)) in dtb_u_u1123)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1125) -> (let dtb_u_u1126 = ((Loader_dModules.v_normalizeImports dtb_u_u1125) dtb_u_u1088) in (match (v_withSelectors dtb_u_u1084) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1127) -> (let dtb_u_u1129 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1127)) in dtb_u_u1129)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1131) -> (match (((((((v_computeExports dtb_u_u1125) dtb_u_u969) dtb_u_u1080) dtb_u_u1126) dtb_u_u1084) dtb_u_u1085) dtb_u_u1086) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1132) -> (let dtb_u_u1134 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1132)) in dtb_u_u1134)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1136) -> (let dtb_u_u1137 = dtb_u_u1082 in (let dtb_u_u1138 = (if dtb_u_u1055 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1136) else dtb_u_u1136) in (let dtb_u_u1140 = (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u969; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1053); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1126; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1112; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1131; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1138; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1137; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1083; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1126) dtb_u_u1080)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1126) dtb_u_u1086)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u969) dtb_u_u1087); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1138); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1079; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1131) }, dtb_u_u1125)))) in dtb_u_u1140)))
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
)) else (let dtb_u_u1143 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u969))) dtb_u_u969)) in dtb_u_u1143))
  | _ -> failwith "DT: impossible branch"
)))))))

# 759 "Vunac/Loader/Load.vuna"
let v_loadAll = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((((((((v_loadAllCore nFs) fuel) rset) importerPkg) allowApp) modules) stack) imports))

# 759 "Vunac/Loader/Load.vuna"
let v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Core.t_List) (stack : string Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) _u_ueffTok -> (((((((((v_loadAllCore_u_udirect nFs) fuel) rset) importerPkg) allowApp) modules) stack) imports) _u_ueffTok))

# 1012 "Vunac/Loader/Load.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1155 : string) (dtb_u_u1158 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1159 : t_RootSet) (dtb_u_u1160 : string) (dtb_u_u1161 : bool) (dtb_u_u1162 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1163 : Frontend_dAst.t_Import Core.t_List) (dtb_u_u1164 : Frontend_dAst.t_Import Core.t_List) (dtb_u_u1165 : bool) -> (Obj.repr ((fun dtb_u_u1170 -> (let dtb_u_u1173 = (((((((((v_loadAll_u_udirect dtb_u_u1155) v_loaderFuel) dtb_u_u1159) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1158)) dtb_u_u1161) dtb_u_u1162) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1163) ((B_dData_dList.v_append dtb_u_u1164) (((v_preloadedImports (v_rootExportsOf dtb_u_u1158)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1158)) dtb_u_u1162)))) dtb_u_u1170) in (match dtb_u_u1173 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1174) -> (let dtb_u_u1176 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1174)) in dtb_u_u1176)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1178) -> (if dtb_u_u1165 then (((((((((v_loadAllCore_u_udirect dtb_u_u1155) v_loaderFuel) dtb_u_u1159) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1158)) false) dtb_u_u1178) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1158) dtb_u_u1160)) dtb_u_u1170) else (let dtb_u_u1180 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1178)) in dtb_u_u1180))
  | _ -> failwith "DT: impossible branch"
))))))

# 1012 "Vunac/Loader/Load.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (implicit : Frontend_dAst.t_Import Core.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1173 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1173 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1174) -> (let dtb_u_u1176 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1174)) in dtb_u_u1176)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1178) -> (if includeExports then (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1178) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1180 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1178)) in dtb_u_u1180))
  | _ -> failwith "DT: impossible branch"
)))

# 1042 "Vunac/Loader/Load.vuna"
let v_loadCleanEntryProject = (fun (dtb_u_u1182 : string) (dtb_u_u1185 : bool) (dtb_u_u1186 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1187 : string) (dtb_u_u1188 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1189 : Loader_dModules.t_Module) -> (let dtb_u_u1190 = (Loader_dModules.v_moduleNameOf dtb_u_u1189) in (let dtb_u_u1191 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1186) in (let dtb_u_u1192 = { (v_rootSetFor dtb_u_u1186) with f_RootSet_rsEntryModule = dtb_u_u1190 } in (let dtb_u_u1193 = (((v_preloadedImports (v_rootExportsOf dtb_u_u1186)) dtb_u_u1191) dtb_u_u1188) in (Obj.repr ((fun dtb_u_u1198 -> (let dtb_u_u1201 = (((((((((v_loadAllCore_u_udirect dtb_u_u1182) v_loaderFuel) dtb_u_u1192) dtb_u_u1191) true) dtb_u_u1188) (Core.C_List__x58__x58_ (dtb_u_u1190, Core.C_List_Nil))) dtb_u_u1193) dtb_u_u1198) in (match dtb_u_u1201 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1202) -> (let dtb_u_u1204 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1202)) in dtb_u_u1204)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1206) -> (let dtb_u_u1212 = Obj.obj ((if dtb_u_u1185 then ((((((((v_loadAllCore dtb_u_u1182) v_loaderFuel) dtb_u_u1192) dtb_u_u1191) false) dtb_u_u1206) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1186) dtb_u_u1187)) else (let dtb_u_u1215 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1206)) in (Obj.repr ((fun dtb_u_u1216 -> dtb_u_u1215)))))) in (let dtb_u_u1217 = (dtb_u_u1212 dtb_u_u1198) in (let dtb_u_u1219 = (match dtb_u_u1217 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1221) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1221))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1222) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1186)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1222; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1191; Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1191) dtb_u_u1187); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1190; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1219)))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1042 "Vunac/Loader/Load.vuna"
let v_loadCleanEntryProject_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) (entryM : Loader_dModules.t_Module) _u_ueffTok -> (let dtb_u_u1190 = (Loader_dModules.v_moduleNameOf entryM) in (let dtb_u_u1191 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1192 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1190 } in (let dtb_u_u1193 = (((v_preloadedImports (v_rootExportsOf ctx)) dtb_u_u1191) preloaded) in (let dtb_u_u1201 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1192) dtb_u_u1191) true) preloaded) (Core.C_List__x58__x58_ (dtb_u_u1190, Core.C_List_Nil))) dtb_u_u1193) _u_ueffTok) in (match dtb_u_u1201 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1202) -> (let dtb_u_u1204 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1202)) in dtb_u_u1204)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1206) -> (let dtb_u_u1212 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1192) dtb_u_u1191) false) dtb_u_u1206) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1215 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1206)) in (Obj.repr ((fun dtb_u_u1216 -> dtb_u_u1215)))))) in (let dtb_u_u1217 = (dtb_u_u1212 _u_ueffTok) in (let dtb_u_u1219 = (match dtb_u_u1217 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1221) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1221))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1222) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1222; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1191; Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1191) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1190; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1219)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1078 "Vunac/Loader/Load.vuna"
let v_loadProjectFromEntrySource = (fun (dtb_u_u1223 : string) (dtb_u_u1226 : bool) (dtb_u_u1227 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1228 : string) (dtb_u_u1229 : Loader_dModules.t_Module Core.t_List) -> (Obj.repr ((fun dtb_u_u1234 -> (let dtb_u_u1237 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1223) dtb_u_u1228) dtb_u_u1234) in (if dtb_u_u1237 then (let dtb_u_u1245 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1223) dtb_u_u1228) dtb_u_u1234) in (let dtb_u_u1253 = ((((v_parseFileWithPath_u_udirect dtb_u_u1223) dtb_u_u1228) dtb_u_u1245) dtb_u_u1234) in (match dtb_u_u1253 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1254) -> (let dtb_u_u1256 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1254)) in dtb_u_u1256)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1258) -> (let dtb_u_u1259 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1258) in (let dtb_u_u1260 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1258) in (let dtb_u_u1261 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1262 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1263 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1264 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1265 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1266 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1228) in (let dtb_u_u1267 = { (v_rootSetFor dtb_u_u1227) with f_RootSet_rsEntryModule = dtb_u_u1266 } in (match (((v_checkEntryHeader (fun (dtb_u_u1268 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1268)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1228))) dtb_u_u1228)))) dtb_u_u1266) dtb_u_u1261) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1269) -> (let dtb_u_u1271 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1269)) in dtb_u_u1271)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1273) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1262) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1274) -> (let dtb_u_u1276 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1274)) in dtb_u_u1276)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1278) -> (let dtb_u_u1286 = ((((((v_implicitImports_u_udirect dtb_u_u1223) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1227)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) dtb_u_u1266) dtb_u_u1262) dtb_u_u1234) in (match dtb_u_u1286 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1287) -> (let dtb_u_u1289 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1287)) in dtb_u_u1289)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1291) -> (if (dtb_u_u1266 = "") then (let dtb_u_u1299 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1223) dtb_u_u1227) dtb_u_u1267) dtb_u_u1228) ((v_allowSelfAppOf dtb_u_u1227) dtb_u_u1228)) dtb_u_u1229) dtb_u_u1262) dtb_u_u1291) dtb_u_u1226) dtb_u_u1234) in (let dtb_u_u1301 = (match dtb_u_u1299 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1303) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1303))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1304) -> (let dtb_u_u1305 = ((Loader_dModules.v_normalizeImports dtb_u_u1304) dtb_u_u1262) in (match (v_withSelectors dtb_u_u1265) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1306) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1306))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1307) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1227)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1307; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1305; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1291; Loader_dModules.f_Project_projectModules = dtb_u_u1304; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1263; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1264; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) dtb_u_u1228); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1266; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1260 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1301)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) dtb_u_u1266) dtb_u_u1229) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1259) dtb_u_u1260) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308) -> (let dtb_u_u1310 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308)) in dtb_u_u1310)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1312) -> (let dtb_u_u1320 = (((((((((v_loadAllCore_u_udirect dtb_u_u1223) v_loaderFuel) dtb_u_u1267) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) ((v_allowSelfAppOf dtb_u_u1227) dtb_u_u1228)) (Core.C_List__x58__x58_ (dtb_u_u1312, dtb_u_u1229))) (Core.C_List__x58__x58_ (dtb_u_u1266, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1262) ((B_dData_dList.v_append dtb_u_u1291) (((v_preloadedImports (v_rootExportsOf dtb_u_u1227)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) dtb_u_u1229)))) dtb_u_u1234) in (match dtb_u_u1320 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1321) -> (let dtb_u_u1323 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1321)) in dtb_u_u1323)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1325) -> (let dtb_u_u1331 = Obj.obj ((if dtb_u_u1226 then ((((((((v_loadAllCore dtb_u_u1223) v_loaderFuel) dtb_u_u1267) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) false) dtb_u_u1325) Core.C_List_Nil) ((v_packageExportRoots dtb_u_u1227) dtb_u_u1228)) else (let dtb_u_u1334 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1325)) in (Obj.repr ((fun dtb_u_u1335 -> dtb_u_u1334)))))) in (let dtb_u_u1336 = (dtb_u_u1331 dtb_u_u1234) in (match dtb_u_u1336 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1337) -> (let dtb_u_u1339 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1337)) in dtb_u_u1339)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1341) -> (let dtb_u_u1342 = ((Loader_dModules.v_normalizeImports dtb_u_u1341) dtb_u_u1262) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) dtb_u_u1266) dtb_u_u1341) dtb_u_u1342) dtb_u_u1291) dtb_u_u1259) dtb_u_u1260) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1343) -> (let dtb_u_u1345 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1343)) in dtb_u_u1345)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1347) -> (let dtb_u_u1349 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1227)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1347) dtb_u_u1341); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1227)) dtb_u_u1228); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1266; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1260 }) in dtb_u_u1349)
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
))) else (let dtb_u_u1352 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (dtb_u_u1228))) dtb_u_u1228) in dtb_u_u1352)))))))

# 1078 "Vunac/Loader/Load.vuna"
let v_loadProjectFromEntrySource_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1237 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1237 then (let dtb_u_u1245 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1253 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1245) _u_ueffTok) in (match dtb_u_u1253 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1254) -> (let dtb_u_u1256 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1254)) in dtb_u_u1256)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1258) -> (let dtb_u_u1259 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1258) in (let dtb_u_u1260 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1258) in (let dtb_u_u1261 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1262 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1263 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1264 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1265 = (dtb_u_u1259).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1266 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1267 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1266 } in (match (((v_checkEntryHeader (fun (dtb_u_u1268 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1268)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1266) dtb_u_u1261) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1269) -> (let dtb_u_u1271 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1269)) in dtb_u_u1271)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1273) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1262) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1274) -> (let dtb_u_u1276 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1274)) in dtb_u_u1276)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1278) -> (let dtb_u_u1286 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1266) dtb_u_u1262) _u_ueffTok) in (match dtb_u_u1286 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1287) -> (let dtb_u_u1289 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1287)) in dtb_u_u1289)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1291) -> (if (dtb_u_u1266 = "") then (let dtb_u_u1299 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1267) entry) ((v_allowSelfAppOf ctx) entry)) preloaded) dtb_u_u1262) dtb_u_u1291) includeExports) _u_ueffTok) in (let dtb_u_u1301 = (match dtb_u_u1299 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1303) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1303))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1304) -> (let dtb_u_u1305 = ((Loader_dModules.v_normalizeImports dtb_u_u1304) dtb_u_u1262) in (match (v_withSelectors dtb_u_u1265) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1306) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1306))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1307) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1307; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1305; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1291; Loader_dModules.f_Project_projectModules = dtb_u_u1304; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1263; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1264; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1266; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1260 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1301)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1266) preloaded) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1259) dtb_u_u1260) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308) -> (let dtb_u_u1310 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1308)) in dtb_u_u1310)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1312) -> (let dtb_u_u1320 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1267) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) entry)) (Core.C_List__x58__x58_ (dtb_u_u1312, preloaded))) (Core.C_List__x58__x58_ (dtb_u_u1266, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1262) ((B_dData_dList.v_append dtb_u_u1291) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1320 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1321) -> (let dtb_u_u1323 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1321)) in dtb_u_u1323)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1325) -> (let dtb_u_u1331 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1267) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1325) Core.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1334 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1325)) in (Obj.repr ((fun dtb_u_u1335 -> dtb_u_u1334)))))) in (let dtb_u_u1336 = (dtb_u_u1331 _u_ueffTok) in (match dtb_u_u1336 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1337) -> (let dtb_u_u1339 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1337)) in dtb_u_u1339)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1341) -> (let dtb_u_u1342 = ((Loader_dModules.v_normalizeImports dtb_u_u1341) dtb_u_u1262) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1266) dtb_u_u1341) dtb_u_u1342) dtb_u_u1291) dtb_u_u1259) dtb_u_u1260) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1343) -> (let dtb_u_u1345 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1343)) in dtb_u_u1345)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1347) -> (let dtb_u_u1349 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1347) dtb_u_u1341); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1266; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1260 }) in dtb_u_u1349)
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
))) else (let dtb_u_u1352 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (entry))) entry) in dtb_u_u1352))))

# 1066 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (let entryModule = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (entryModule = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) entryModule)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (if ((Loader_dModules.v_modulePackageOf dtb__568) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then ((((((v_loadCleanEntryProject nFs) includeExports) ctx) entry) preloaded) dtb__568) else (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded)
  | _ -> failwith "DT: impossible branch"
)))

# 1066 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1361 = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (dtb_u_u1361 = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) dtb_u_u1361)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1362) -> (if ((Loader_dModules.v_modulePackageOf dtb_u_u1362) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then (((((((v_loadCleanEntryProject_u_udirect nFs) includeExports) ctx) entry) preloaded) dtb_u_u1362) _u_ueffTok) else ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1062 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedModeGo nFs) includeExports) ctx) entry) preloaded))

# 1062 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))

# 1032 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1032 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 918 "Vunac/Loader/Load.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) Core.C_List_Nil))

# 918 "Vunac/Loader/Load.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) Core.C_List_Nil) _u_ueffTok))

# 1036 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1036 "Vunac/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1153 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo = (fun (dtb_u_u1387 : string) (dtb_u_u1390 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1391 : string Core.t_List) (dtb_u_u1392 : Loader_dModules.t_Module Core.t_List) -> (let dtb_u_u1393 = ((B_dData_dList.v_map (fun (dtb_u_u1408 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1408; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1391) in (let dtb_u_u1394 = (v_rootSetFor dtb_u_u1390) in (Obj.repr ((fun dtb_u_u1399 -> (let dtb_u_u1402 = (((((((((v_loadAll_u_udirect dtb_u_u1387) v_loaderFuel) dtb_u_u1394) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1390)) (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1390)) dtb_u_u1392) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1393) (((v_preloadedImports (v_rootExportsOf dtb_u_u1390)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1390)) dtb_u_u1392))) dtb_u_u1399) in (let dtb_u_u1404 = (match dtb_u_u1402 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1406) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1406))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1407) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1390)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1407; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1390); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1390); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1404))))))))

# 1153 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1393 = ((B_dData_dList.v_map (fun (dtb_u_u1408 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1408; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1394 = (v_rootSetFor ctx) in (let dtb_u_u1402 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1394) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextIsTest ctx)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1393) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1404 = (match dtb_u_u1402 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1406) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1406))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1407) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1407; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1404)))))

# 1149 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) -> ((((v_loadProjectModulesWithPreloadedGo nFs) ctx) names) preloaded))

# 1149 "Vunac/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect nFs) ctx) names) preloaded) _u_ueffTok))

# 1146 "Vunac/Loader/Load.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) Core.C_List_Nil))

# 1146 "Vunac/Loader/Load.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Core.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) Core.C_List_Nil) _u_ueffTok))

# 1184 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo = (fun (dtb_u_u1420 : string) (dtb_u_u1423 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1424 : string) (dtb_u_u1425 : string) (dtb_u_u1426 : Loader_dModules.t_Module Core.t_List) -> (Obj.repr ((fun dtb_u_u1431 -> (let dtb_u_u1434 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1420) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1424) dtb_u_u1425) dtb_u_u1431) in (match dtb_u_u1434 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1435) -> (let dtb_u_u1437 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1435)) in dtb_u_u1437)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1439) -> (let dtb_u_u1440 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1439) in (let dtb_u_u1441 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1439) in (let dtb_u_u1442 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1443 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1444 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1445 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1446 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1447 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1424) in (let dtb_u_u1448 = { (v_rootSetFor dtb_u_u1423) with f_RootSet_rsEntryModule = dtb_u_u1447 } in (match (((v_checkEntryHeader (fun (dtb_u_u1449 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (dtb_u_u1424))) dtb_u_u1424))) dtb_u_u1447) dtb_u_u1442) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450) -> (let dtb_u_u1452 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450)) in dtb_u_u1452)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1454) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1443) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1455) -> (let dtb_u_u1457 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1455)) in dtb_u_u1457)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1459) -> (let dtb_u_u1467 = ((((((v_implicitImports_u_udirect dtb_u_u1420) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1423)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1447) dtb_u_u1443) dtb_u_u1431) in (match dtb_u_u1467 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1468) -> (let dtb_u_u1470 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1468)) in dtb_u_u1470)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1472) -> (if (dtb_u_u1447 = "") then (let dtb_u_u1480 = (((((((((v_loadAllCore_u_udirect dtb_u_u1420) v_loaderFuel) dtb_u_u1448) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) ((v_allowSelfAppOf dtb_u_u1423) dtb_u_u1424)) dtb_u_u1426) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1443) ((B_dData_dList.v_append dtb_u_u1472) (((v_preloadedImports (v_rootExportsOf dtb_u_u1423)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1426)))) dtb_u_u1431) in (let dtb_u_u1482 = (match dtb_u_u1480 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1485) -> (let dtb_u_u1486 = ((Loader_dModules.v_normalizeImports dtb_u_u1485) dtb_u_u1443) in (match (v_withSelectors dtb_u_u1446) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1487) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1487))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1488) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1423)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1488; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1486; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1472; Loader_dModules.f_Project_projectModules = dtb_u_u1485; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1444; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1445; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1424); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1447; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1441 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1482)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1447) dtb_u_u1426) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1440) dtb_u_u1441) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489) -> (let dtb_u_u1491 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489)) in dtb_u_u1491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1493) -> (let dtb_u_u1501 = (((((((((v_loadAllCore_u_udirect dtb_u_u1420) v_loaderFuel) dtb_u_u1448) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) ((v_allowSelfAppOf dtb_u_u1423) dtb_u_u1424)) (Core.C_List__x58__x58_ (dtb_u_u1493, dtb_u_u1426))) (Core.C_List__x58__x58_ (dtb_u_u1447, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1443) ((B_dData_dList.v_append dtb_u_u1472) (((v_preloadedImports (v_rootExportsOf dtb_u_u1423)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1426)))) dtb_u_u1431) in (let dtb_u_u1503 = (match dtb_u_u1501 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1506) -> (let dtb_u_u1507 = ((Loader_dModules.v_normalizeImports dtb_u_u1506) dtb_u_u1443) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1447) dtb_u_u1506) dtb_u_u1507) dtb_u_u1472) dtb_u_u1440) dtb_u_u1441) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1509) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1423)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1509) dtb_u_u1506); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1423)) dtb_u_u1424); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1447; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1441 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1503))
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

# 1184 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (let dtb_u_u1434 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1434 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1435) -> (let dtb_u_u1437 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1435)) in dtb_u_u1437)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1439) -> (let dtb_u_u1440 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1439) in (let dtb_u_u1441 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1439) in (let dtb_u_u1442 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1443 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1444 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1445 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1446 = (dtb_u_u1440).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1447 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1448 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1447 } in (match (((v_checkEntryHeader (fun (dtb_u_u1449 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1447) dtb_u_u1442) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450) -> (let dtb_u_u1452 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1450)) in dtb_u_u1452)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1454) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1443) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1455) -> (let dtb_u_u1457 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1455)) in dtb_u_u1457)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1459) -> (let dtb_u_u1467 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1447) dtb_u_u1443) _u_ueffTok) in (match dtb_u_u1467 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1468) -> (let dtb_u_u1470 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1468)) in dtb_u_u1470)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1472) -> (if (dtb_u_u1447 = "") then (let dtb_u_u1480 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1448) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1443) ((B_dData_dList.v_append dtb_u_u1472) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1482 = (match dtb_u_u1480 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1484))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1485) -> (let dtb_u_u1486 = ((Loader_dModules.v_normalizeImports dtb_u_u1485) dtb_u_u1443) in (match (v_withSelectors dtb_u_u1446) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1487) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1487))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1488) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1488; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1486; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1472; Loader_dModules.f_Project_projectModules = dtb_u_u1485; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1444; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1445; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1447; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1441 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1482)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1447) preloaded) Core.C_List_Nil) Core.C_List_Nil) dtb_u_u1440) dtb_u_u1441) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489) -> (let dtb_u_u1491 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1489)) in dtb_u_u1491)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1493) -> (let dtb_u_u1501 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1448) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) (Core.C_List__x58__x58_ (dtb_u_u1493, preloaded))) (Core.C_List__x58__x58_ (dtb_u_u1447, Core.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1443) ((B_dData_dList.v_append dtb_u_u1472) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1503 = (match dtb_u_u1501 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1505))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1506) -> (let dtb_u_u1507 = ((Loader_dModules.v_normalizeImports dtb_u_u1506) dtb_u_u1443) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1447) dtb_u_u1506) dtb_u_u1507) dtb_u_u1472) dtb_u_u1440) dtb_u_u1441) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1508))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1509) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Core.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1509) dtb_u_u1506); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1447; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1441 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1503))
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

# 1180 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadProjectSourceWithPreloadedGo nFs) ctx) label) source) preloaded))

# 1180 "Vunac/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok))

# 1176 "Vunac/Loader/Load.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) Core.C_List_Nil))

# 1176 "Vunac/Loader/Load.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) Core.C_List_Nil) _u_ueffTok))

# 1257 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw = (fun (dtb_u_u1523 : string) (dtb_u_u1526 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1527 : string) (dtb_u_u1528 : string) (dtb_u_u1529 : Loader_dModules.t_Module Core.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1527) then (((((v_loadProjectSourceWithPreloadedGo dtb_u_u1523) dtb_u_u1526) dtb_u_u1527) dtb_u_u1528) dtb_u_u1529) else (Obj.repr ((fun dtb_u_u1534 -> (let dtb_u_u1537 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1523) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1527) dtb_u_u1528) dtb_u_u1534) in (match dtb_u_u1537 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538) -> (let dtb_u_u1540 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538)) in dtb_u_u1540)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1542) -> (let dtb_u_u1543 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1542) in (let dtb_u_u1544 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1542) in (let dtb_u_u1545 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1546 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1547 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1548 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1549 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1550 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1551 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1552 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1553 = (v_rootSetFor dtb_u_u1526) in (let dtb_u_u1554 = dtb_u_u1545 in (match dtb_u_u1554 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1555) -> (match dtb_u_u1555 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1556; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1557; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1558; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1559; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1560; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1561; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1562 } -> (let dtb_u_u1563 = ((v_namespaceImportsOf dtb_u_u1546) dtb_u_u1551) in (match ((Loader_dModules.v_validateImports dtb_u_u1556) dtb_u_u1563) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1564) -> (let dtb_u_u1566 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1564)) in dtb_u_u1566)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1568) -> (let dtb_u_u1576 = ((((((v_implicitImports_u_udirect dtb_u_u1523) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1526)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526)) dtb_u_u1556) dtb_u_u1563) dtb_u_u1534) in (match dtb_u_u1576 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577) -> (let dtb_u_u1579 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577)) in dtb_u_u1579)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1581) -> (let dtb_u_u1589 = (((((((((v_loadAllCore_u_udirect dtb_u_u1523) v_loaderFuel) dtb_u_u1553) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526)) ((v_allowSelfAppOf dtb_u_u1526) dtb_u_u1527)) dtb_u_u1529) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1563) ((B_dData_dList.v_append dtb_u_u1581) (((v_preloadedImports (v_rootExportsOf dtb_u_u1526)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526)) dtb_u_u1529)))) dtb_u_u1534) in (match dtb_u_u1589 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1590) -> (let dtb_u_u1592 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1590)) in dtb_u_u1592)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1594) -> (let dtb_u_u1595 = ((Loader_dModules.v_normalizeImports dtb_u_u1594) dtb_u_u1563) in (match (v_withSelectors dtb_u_u1549) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1596) -> (let dtb_u_u1598 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1596)) in dtb_u_u1598)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1600) -> (match (((((((v_computeExports dtb_u_u1594) dtb_u_u1556) dtb_u_u1545) dtb_u_u1595) dtb_u_u1549) dtb_u_u1550) dtb_u_u1551) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1601) -> (let dtb_u_u1603 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1601)) in dtb_u_u1603)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1605) -> (let dtb_u_u1606 = dtb_u_u1547 in (let dtb_u_u1608 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1526)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1581; Loader_dModules.f_Project_projectModules = (Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1556; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1595; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1581; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1600; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1605; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1606; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1548; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1595) ((B_dData_dList.v_append dtb_u_u1558) dtb_u_u1551)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1556) dtb_u_u1552); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1605); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1544; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1600) }, dtb_u_u1594)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1526); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1608))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect dtb_u_u1523) dtb_u_u1526) dtb_u_u1527) dtb_u_u1528) dtb_u_u1529) dtb_u_u1534)
  | _ -> failwith "DT: impossible branch"
)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1257 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1537 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1537 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538) -> (let dtb_u_u1540 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1538)) in dtb_u_u1540)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1542) -> (let dtb_u_u1543 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1542) in (let dtb_u_u1544 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1542) in (let dtb_u_u1545 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1546 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1547 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1548 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1549 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1550 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1551 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1552 = (dtb_u_u1543).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1553 = (v_rootSetFor ctx) in (let dtb_u_u1554 = dtb_u_u1545 in (match dtb_u_u1554 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1555) -> (match dtb_u_u1555 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1556; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1557; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1558; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1559; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1560; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1561; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1562 } -> (let dtb_u_u1563 = ((v_namespaceImportsOf dtb_u_u1546) dtb_u_u1551) in (match ((Loader_dModules.v_validateImports dtb_u_u1556) dtb_u_u1563) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1564) -> (let dtb_u_u1566 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1564)) in dtb_u_u1566)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1568) -> (let dtb_u_u1576 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1556) dtb_u_u1563) _u_ueffTok) in (match dtb_u_u1576 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577) -> (let dtb_u_u1579 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1577)) in dtb_u_u1579)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1581) -> (let dtb_u_u1589 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1553) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1563) ((B_dData_dList.v_append dtb_u_u1581) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1589 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1590) -> (let dtb_u_u1592 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1590)) in dtb_u_u1592)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1594) -> (let dtb_u_u1595 = ((Loader_dModules.v_normalizeImports dtb_u_u1594) dtb_u_u1563) in (match (v_withSelectors dtb_u_u1549) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1596) -> (let dtb_u_u1598 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1596)) in dtb_u_u1598)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1600) -> (match (((((((v_computeExports dtb_u_u1594) dtb_u_u1556) dtb_u_u1545) dtb_u_u1595) dtb_u_u1549) dtb_u_u1550) dtb_u_u1551) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1601) -> (let dtb_u_u1603 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1601)) in dtb_u_u1603)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1605) -> (let dtb_u_u1606 = dtb_u_u1547 in (let dtb_u_u1608 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Core.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1581; Loader_dModules.f_Project_projectModules = (Core.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1556; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1595; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1581; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1600; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1605; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1606; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1548; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1595) ((B_dData_dList.v_append dtb_u_u1558) dtb_u_u1551)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1556) dtb_u_u1552); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1605); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1544; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1600) }, dtb_u_u1594)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Core.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1608))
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

# 1253 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) -> (((((v_loadModuleSourceWithPreloadedRaw nFs) ctx) label) source) preloaded))

# 1253 "Vunac/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Core.t_List) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok))

# 1249 "Vunac/Loader/Load.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) Core.C_List_Nil))

# 1249 "Vunac/Loader/Load.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) Core.C_List_Nil) _u_ueffTok))

# 1332 "Vunac/Loader/Load.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1623 : string) (dtb_u_u1626 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1627 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1628 : string) (dtb_u_u1629 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1629 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1630; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1631; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1632; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1633; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1634; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1635; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1636; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1637 } -> (let dtb_u_u1638 = ((v_namespaceImportsOf dtb_u_u1631) dtb_u_u1636) in (let dtb_u_u1639 = (let dtb_u_u1674 = dtb_u_u1630 in (match dtb_u_u1674 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1675) -> (match dtb_u_u1675 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1676; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1677; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1678; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1679; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1680; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1681; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1682 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1676 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1628; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1640 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1639) in (let dtb_u_u1641 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1639) in (let dtb_u_u1642 = (v_rootSetFor dtb_u_u1626) in (match ((Loader_dModules.v_validateImports dtb_u_u1640) dtb_u_u1638) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1643) -> (let dtb_u_u1645 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1643)) in (Obj.repr ((fun dtb_u_u1646 -> dtb_u_u1645))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1647) -> (Obj.repr ((fun dtb_u_u1652 -> (let dtb_u_u1655 = ((((((v_implicitImports_u_udirect dtb_u_u1623) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1626)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1626)) dtb_u_u1641) dtb_u_u1638) dtb_u_u1652) in (match dtb_u_u1655 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1656) -> (let dtb_u_u1658 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1656)) in dtb_u_u1658)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1660) -> (let dtb_u_u1668 = (((((((((v_loadAll_u_udirect dtb_u_u1623) v_loaderFuel) dtb_u_u1642) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1626)) ((v_allowSelfAppOf dtb_u_u1626) dtb_u_u1628)) dtb_u_u1627) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1638) dtb_u_u1660)) dtb_u_u1652) in (let dtb_u_u1670 = (match dtb_u_u1668 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1672) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1672))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1673) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1673; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1673) ((B_dData_dList.v_append dtb_u_u1638) dtb_u_u1660)) dtb_u_u1632) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1670))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1332 "Vunac/Loader/Load.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1630; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1631; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1632; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1633; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1634; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1635; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1636; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1637 } -> (let dtb_u_u1638 = ((v_namespaceImportsOf dtb_u_u1631) dtb_u_u1636) in (let dtb_u_u1639 = (let dtb_u_u1674 = dtb_u_u1630 in (match dtb_u_u1674 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1675) -> (match dtb_u_u1675 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1676; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1677; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1678; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1679; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1680; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1681; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1682 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1676; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1676 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1640 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1639) in (let dtb_u_u1641 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1639) in (let dtb_u_u1642 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1640) dtb_u_u1638) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1643) -> (let dtb_u_u1645 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1643)) in dtb_u_u1645)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1647) -> (let dtb_u_u1655 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1641) dtb_u_u1638) _u_ueffTok) in (match dtb_u_u1655 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1656) -> (let dtb_u_u1658 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1656)) in dtb_u_u1658)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1660) -> (let dtb_u_u1668 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1642) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) ((v_allowSelfAppOf mc0) mc2)) mc1) Core.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1638) dtb_u_u1660)) _u_ueffTok) in (let dtb_u_u1670 = (match dtb_u_u1668 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1672) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1672))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1673) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1673; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1673) ((B_dData_dList.v_append dtb_u_u1638) dtb_u_u1660)) dtb_u_u1632) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1670))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1320 "Vunac/Loader/Load.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1683 : string) (dtb_u_u1686 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1687 : Loader_dModules.t_Module Core.t_List) (dtb_u_u1688 : string) (dtb_u_u1689 : string) -> (Obj.repr ((fun dtb_u_u1694 -> (let dtb_u_u1697 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1683) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1688) dtb_u_u1689) dtb_u_u1694) in (match dtb_u_u1697 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1698) -> (let dtb_u_u1700 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1698)) in dtb_u_u1700)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1702) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1683) dtb_u_u1686) dtb_u_u1687) dtb_u_u1688) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1702)) dtb_u_u1694)
  | _ -> failwith "DT: impossible branch"
))))))

# 1320 "Vunac/Loader/Load.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module Core.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1697 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1697 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1698) -> (let dtb_u_u1700 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1698)) in dtb_u_u1700)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1702) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1702)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1362 "Vunac/Loader/Load.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1703 : string) (dtb_u_u1706 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1707 : string) (dtb_u_u1708 : string) -> (Obj.repr ((fun dtb_u_u1713 -> (let dtb_u_u1716 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1703) dtb_u_u1706) Core.C_List_Nil) dtb_u_u1707) dtb_u_u1708) dtb_u_u1713) in (let dtb_u_u1718 = (match dtb_u_u1716 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1720) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1720))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1721) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1721)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1718))))))

# 1362 "Vunac/Loader/Load.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1716 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) Core.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1718 = (match dtb_u_u1716 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1720) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1720))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1721) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1721)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1718)))

# 1672 "Vunac/Loader/Load.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiagnostic.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiagnostic.f_DiagEdit_editNewText = "" })

# 1595 "Vunac/Loader/Load.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (Core.C_List__x58__x58_ ((v_importRemovalEdit imp), Core.C_List_Nil)) }) (((Base_dErrorCatalog_dUsage.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1693 "Vunac/Loader/Load.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__659) -> (match dtb__659 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__660, dtb__661) -> (Core.C_List__x58__x58_ (dtb__660, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__662) -> (Core.C_List__x58__x58_ (dtb__662, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__663) -> (Core.C_List__x58__x58_ (dtb__663, Core.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__664, dtb__665) -> dtb__665
  | _ -> (Core.C_List__x58__x58_ (n, Core.C_List_Nil))
)
  | _ -> (Core.C_List__x58__x58_ (n, Core.C_List_Nil))
)))

# 1682 "Vunac/Loader/Load.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1704 "Vunac/Loader/Load.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1708 "Vunac/Loader/Load.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__666, dtb__667) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (v_exportTargetOf dtb__666)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__667))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1568 "Vunac/Loader/Load.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl Core.t_List) (mc7 : string Core.t_List) (mc8 : Frontend_dAst.t_Import Core.t_List) -> (match mc8 with
  | Core.C_List__x58__x58_ (dtb__668, dtb__669) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__668))) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__668)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__668)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__668)) then true else ((v_moduleDeclaresInstance mc1) dtb__668)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__668))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__668))) in ((Base_dCheck.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__669)) (fun (more : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((if used then more else (Core.C_List__x58__x58_ ((v_unusedImportDiag dtb__668), more))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1735 "Vunac/Loader/Load.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__670, dtb__671, dtb__672, dtb__673, dtb__674, dtb__675, dtb__676) -> dtb__673
  | Frontend_dAst.C_Decl_DData (dtb__677, dtb__678, dtb__679, dtb__680, dtb__681, dtb__682, dtb__683, dtb__684, dtb__685, dtb__686) -> dtb__681
  | _ -> Core.C_List_Nil
))

# 1740 "Vunac/Loader/Load.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__687, dtb__688) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__689, dtb__690) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__691, dtb__692, dtb__693) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__694, dtb__695, dtb__696) -> ((mc0 mc1) dtb__694)
  | Frontend_dAst.C_Expr_EField (dtb__697, dtb__698, dtb__699) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__700, dtb__701, dtb__702, dtb__703) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__704, dtb__705, dtb__706) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__707, dtb__708, dtb__709, dtb__710) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__711, dtb__712, dtb__713, dtb__714, dtb__715, dtb__716) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__717, dtb__718, dtb__719) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__720, dtb__721, dtb__722) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__723, dtb__724) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__725, dtb__726) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__727, dtb__728) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__729, dtb__730) -> ((mc0 mc1) dtb__729)
  | _ -> failwith "DT: impossible branch"
))

# 1757 "Vunac/Loader/Load.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__731, dtb__732, dtb__733) -> ((mc0 mc1) dtb__731)
  | Frontend_dAst.C_Pat_PStr (dtb__734, dtb__735) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__736, dtb__737) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__738, dtb__739, dtb__740) -> ((mc0 mc1) dtb__738)
  | Frontend_dAst.C_Pat_PWild (dtb__741) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__742, dtb__743, dtb__744) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__745, dtb__746) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1716 "Vunac/Loader/Load.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1678 "Vunac/Loader/Load.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) decls))

# 1723 "Vunac/Loader/Load.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1728 "Vunac/Loader/Load.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Core.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) decls))

# 1532 "Vunac/Loader/Load.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (sourceDecls : Frontend_dAst.t_Decl Core.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl Core.t_List) (macroCalls : string Core.t_List) (reexports : string Core.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacroMap.v_macroBodyNamesOf sourceMacros)) in ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1507 "Vunac/Loader/Load.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (entryModule : string) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module Core.t_List) (macroCalls : string Core.t_List) (declsR : Frontend_dAst.t_Decl Core.t_List Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl Core.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__747) -> dtb__747
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (Core.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dCompilerObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> { ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)) with Loader_dModules.f_Namespaces_nsEntryModule = (if ((Loader_dModules.v_moduleNameOf m) = entryModule) then entryModule else "") })) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiagnostic.t_Diagnostic Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1488 "Vunac/Loader/Load.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : string) (mc5 : Loader_dModules.t_Module Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__748, dtb__749) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__748)) mc1) then ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__748)) mc2)) mc3) mc4) dtb__749)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__748, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__748).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (Core.C_List__x58__x58_ (dtb__748, dtb__749))) dtb__748))) (Loader_dModules.v_moduleDeclsOf dtb__748))))) (fun (decls2 : Frontend_dAst.t_Decl Core.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__748) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__750) -> dtb__750
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind ((((((((v_resolveModuleGo mc0) mc2) mc3) mc4) dtb__748) dtb__749) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__748)) mc2)) mc3) mc4) dtb__749)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1394 "Vunac/Loader/Load.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__751; Loader_dModules.f_Project_projectEntryImports = dtb__752; Loader_dModules.f_Project_projectImplicitImports = dtb__753; Loader_dModules.f_Project_projectModules = dtb__754; Loader_dModules.f_Project_projectEntryPkg = dtb__755; Loader_dModules.f_Project_projectEntryFixities = dtb__756; Loader_dModules.f_Project_projectEntryMacros = dtb__757; Loader_dModules.f_Project_projectEntryName = dtb__758; Loader_dModules.f_Project_projectEntryModule = dtb__759; Loader_dModules.f_Project_projectEntryFacts = dtb__760 } -> (let keep = ((B_dData_dList.v_filter (fun (n : string) -> (Core.v_not (Builtin.v_isBuiltinModule n)))) mc1) in (let projectFixities = ((v_dedupeFixitiesOf dtb__754) dtb__756) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__754) ((B_dData_dList.v_append dtb__752) dtb__753)) dtb__756) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__754) in ((Base_dCheck.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__754) dtb__751) dtb__752) dtb__753) dtb__756) dtb__760) dtb__758) dtb__759) dtb__757)))) (fun (prep : t_MacroPrep) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__760) entryVisible)) dtb__751)))) (fun (decls2 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__758) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__754) dtb__755) dtb__759) ((B_dData_dList.v_append dtb__752) dtb__753)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__754) dtb__752) entryDecls) decls3) dtb__757) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) Core.C_List_Nil)))) (fun (entryWarns : Base_dDiagnostic.t_Diagnostic Core.t_List) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) keep) tbl) prep) dtb__759) dtb__754)) (fun (p2 : (Loader_dModules.t_Module Core.t_List, Base_dDiagnostic.t_Diagnostic Core.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) }))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1381 "Vunac/Loader/Load.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) Core.C_List_Nil) project))

# 1385 "Vunac/Loader/Load.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) Core.C_List_Nil) project))

# 721 "Vunac/Loader/Load.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__761; f_RootSet_rootsDep = dtb__762; f_RootSet_rootsEntry = dtb__763; f_RootSet_rsEntryModule = dtb__764; f_RootSet_rsPackageName = dtb__765 } -> dtb__761
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vunac/Loader/Load.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__766; f_RootSet_rootsDep = dtb__767; f_RootSet_rootsEntry = dtb__768; f_RootSet_rsEntryModule = dtb__769; f_RootSet_rsPackageName = dtb__770 } -> dtb__767
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vunac/Loader/Load.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__771; f_RootSet_rootsDep = dtb__772; f_RootSet_rootsEntry = dtb__773; f_RootSet_rsEntryModule = dtb__774; f_RootSet_rsPackageName = dtb__775 } -> dtb__773
  | _ -> failwith "DT: impossible branch"
))

# 726 "Vunac/Loader/Load.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__776; f_RootSet_rootsDep = dtb__777; f_RootSet_rootsEntry = dtb__778; f_RootSet_rsEntryModule = dtb__779; f_RootSet_rsPackageName = dtb__780 } -> dtb__779
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vunac/Loader/Load.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__781; f_RootSet_rootsDep = dtb__782; f_RootSet_rootsEntry = dtb__783; f_RootSet_rsEntryModule = dtb__784; f_RootSet_rsPackageName = dtb__785 } -> dtb__785
  | _ -> failwith "DT: impossible branch"
))

# 1375 "Vunac/Loader/Load.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__786; f_ResolvedProject_rpDecls = dtb__787; f_ResolvedProject_rpModules = dtb__788 } -> dtb__786
  | _ -> failwith "DT: impossible branch"
))

# 1376 "Vunac/Loader/Load.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__789; f_ResolvedProject_rpDecls = dtb__790; f_ResolvedProject_rpModules = dtb__791 } -> dtb__790
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vunac/Loader/Load.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__792; f_ResolvedProject_rpDecls = dtb__793; f_ResolvedProject_rpModules = dtb__794 } -> dtb__794
  | _ -> failwith "DT: impossible branch"
))

# 1411 "Vunac/Loader/Load.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__795; f_MacroPrep_mpModules = dtb__796 } -> dtb__795
  | _ -> failwith "DT: impossible branch"
))

# 1412 "Vunac/Loader/Load.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__797; f_MacroPrep_mpModules = dtb__798 } -> dtb__798
  | _ -> failwith "DT: impossible branch"
))
