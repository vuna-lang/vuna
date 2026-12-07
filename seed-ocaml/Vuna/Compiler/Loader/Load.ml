open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }
and t_ResolvedProject = { f_ResolvedProject_rpWarnings : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List; f_ResolvedProject_rpDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List; f_ResolvedProject_rpModules : Loader_dModules.t_Module Vuna_dCore.t_List }
and t_MacroPrep = { f_MacroPrep_mpEnv : Loader_dMacro.t_MacroEnv; f_MacroPrep_mpModules : (string, Frontend_dAst.t_MacroDecl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }

# 67 "Vuna/Compiler/Loader/Load.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok Vuna_dCore.t_List) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__0) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiagnostic.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let surface = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let errs = (B_dData_dTuple_dOps.v_secondOf dtb__1) in (match errs with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = parsed; B_dData_dTuple.f_Tuple2_t2_u1 = surface }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dState.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun (dtb_u_u23 : Vuna_dCore.t_EffUnit) -> dtb_u_u22))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : Vuna_dCore.t_EffUnit) -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dState.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dState.C_ParseMode_PmStrict))

# 55 "Vuna/Compiler/Loader/Load.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 82 "Vuna/Compiler/Loader/Load.vuna"
let v_parseHeaderWithPath = (fun (dtb_u_u31 : string) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource dtb_u_u34) dtb_u_u35))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty dtb_u_u34) dtb_u_u37))) in (Obj.repr ((fun (dtb_u_u40 : Vuna_dCore.t_EffUnit) -> dtb_u_u39))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in (Obj.repr ((fun (dtb_u_u44 : Vuna_dCore.t_EffUnit) -> dtb_u_u43))))
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Loader/Load.vuna"
let v_parseHeaderWithPath_u_udirect = (fun (nFs : string) (path : string) (src : string) _u_ueffTok -> (match ((Base_dCompilerObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource path) src))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withSpanFileIfEmpty path) dtb_u_u37))) in dtb_u_u39)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u41)) in dtb_u_u43)
  | _ -> failwith "DT: impossible branch"
))

# 101 "Vuna/Compiler/Loader/Load.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__8, dtb__9) -> (let key = (B_dData_dTuple_dOps.v_firstOf dtb__8) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_dedupeFixitiesGo dtb__9) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__9) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) key) 1) mc1)) (Vuna_dCore.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__8), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 144 "Vuna/Compiler/Loader/Load.vuna"
let rec v_fixityClosureGo = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (names : string Vuna_dCore.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : Loader_dModules.t_Module Vuna_dCore.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = seen; B_dData_dTuple.f_Tuple2_t2_u1 = acc } else (match names with
  | Vuna_dCore.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = seen; B_dData_dTuple.f_Tuple2_t2_u1 = acc }
  | Vuna_dCore.C_List__x58__x58_ (dtb__11, dtb__12) -> (match ((Loader_dModules.v_resolveModuleName modules) dtb__11) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__13) seen) then (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc) else (match ((Loader_dModules.v_findModule modules) dtb__13) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (let seen2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__13) true) seen) in (let inner = (((((v_fixityClosureGo (fuel - 1)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) (Loader_dModules.v_moduleAllImportsOf dtb__14))) seen2) acc) in (((((v_fixityClosureGo (fuel - 1)) modules) dtb__12) (B_dData_dTuple_dOps.v_firstOf inner)) (Vuna_dCore.C_List__x58__x58_ (dtb__14, (B_dData_dTuple_dOps.v_secondOf inner))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 124 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil))))

# 167 "Vuna/Compiler/Loader/Load.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dLoc.v_spanFile sp); ":"; (string_of_int (Base_dLoc.v_spanStartLine sp)); ":"; (string_of_int (Base_dLoc.v_spanStartCol sp))])))

# 94 "Vuna/Compiler/Loader/Load.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (local : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dTuple.f_Tuple2_t2_u1 = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dTuple.f_Tuple2_t2_u1 = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil))

# 113 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (local : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 118 "Vuna/Compiler/Loader/Load.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 175 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findOwnData = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__15, dtb__16) -> (match dtb__15 with
  | Frontend_dAst.C_Decl_DData (dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> (if (dtb__17 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__20) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DRecord (dtb__27, dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> (if (dtb__27 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__27; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (dtb__27, Vuna_dCore.C_List_Nil)) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DClass (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (if (dtb__34 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__34; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__37) })) else ((v_findOwnData mc0) dtb__16))
  | Frontend_dAst.C_Decl_DAxiom (dtb__39, dtb__40, dtb__41) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DExtern (dtb__42, dtb__43, dtb__44, dtb__45) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DSig (dtb__46, dtb__47, dtb__48, dtb__49) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DFun (dtb__50, dtb__51, dtb__52, dtb__53) -> ((v_findOwnData mc0) dtb__16)
  | Frontend_dAst.C_Decl_DInstance (dtb__54, dtb__55, dtb__56, dtb__57) -> ((v_findOwnData mc0) dtb__16)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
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
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Loader/Load.vuna"
let rec v_kindEndsInType = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__101, dtb__102) -> (if (dtb__101 = "Type") then true else false)
  | Frontend_dAst.C_Expr_EApp (dtb__103, dtb__104, dtb__105) -> (match dtb__103 with
  | Frontend_dAst.C_Expr_EVar (dtb__106, dtb__107) -> (if (dtb__106 = "->") then (match dtb__104 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__111 with
  | Vuna_dCore.C_List_Nil -> (v_kindEndsInType dtb__110)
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

# 208 "Vuna/Compiler/Loader/Load.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__120, dtb__121, dtb__122) -> (if (dtb__120 = mc0) then (v_kindEndsInType dtb__121) else ((v_typeKindAxiom mc0) dtb__119))
  | _ -> ((v_typeKindAxiom mc0) dtb__119)
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__123, dtb__124) -> (if ((Frontend_dAst.v_ctorName dtb__123) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__123))) else ((v_findCtorNamed mc0) dtb__124))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__127; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__128; Frontend_dAst.f_ClassMethod_classMethodType = dtb__129; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__130 } -> (if (dtb__127 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__127)) else ((v_findMethodNamed mc0) dtb__126))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Loader/Load.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | Frontend_dAst.C_Decl_DData (dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__136))) ((v_findOwnCtorNames mc0) dtb__132))
  | Frontend_dAst.C_Decl_DRecord (dtb__143, dtb__144, dtb__145, dtb__146, dtb__147, dtb__148, dtb__149) -> (if (dtb__143 = mc0) then (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__143; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__143 }, ((v_findOwnCtorNames mc0) dtb__132))) else ((v_findOwnCtorNames mc0) dtb__132))
  | Frontend_dAst.C_Decl_DClass (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_classMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc0))) dtb__153))) ((v_findOwnCtorNames mc0) dtb__132))
  | Frontend_dAst.C_Decl_DAxiom (dtb__155, dtb__156, dtb__157) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DExtern (dtb__158, dtb__159, dtb__160, dtb__161) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DSig (dtb__162, dtb__163, dtb__164, dtb__165) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DFun (dtb__166, dtb__167, dtb__168, dtb__169) -> ((v_findOwnCtorNames mc0) dtb__132)
  | Frontend_dAst.C_Decl_DInstance (dtb__170, dtb__171, dtb__172, dtb__173) -> ((v_findOwnCtorNames mc0) dtb__132)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__174, dtb__175) -> (Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__174; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__174); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__175)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__176, dtb__177) -> (Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__176; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__176); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__177)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Loader/Load.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl Vuna_dCore.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 276 "Vuna/Compiler/Loader/Load.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc3 : string) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__178 with
  | Frontend_dAst.C_Decl_DData (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188, dtb__189) -> (if (dtb__180 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__180; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__180); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__180) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__183)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (if (dtb__190 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__190; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__190); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__190) (Vuna_dCore.C_List__x58__x58_ (dtb__190, Vuna_dCore.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__190)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3))
  | Frontend_dAst.C_Decl_DClass (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> (if (dtb__197 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__197; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__197); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__197) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__200)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__202, dtb__203, dtb__204) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DExtern (dtb__205, dtb__206, dtb__207, dtb__208) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__209, dtb__210, dtb__211, dtb__212) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__213, dtb__214, dtb__215, dtb__216) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__217, dtb__218, dtb__219, dtb__220) -> ((((v_ownTypeEntries mc0) mc1) dtb__179) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__221, dtb__222) -> (if (if (if ((dtb__221).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__221).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__221).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (Vuna_dCore.C_List__x58__x58_ (dtb__221, ((v_ctorEntriesOfType mc0) dtb__222))) else ((v_ctorEntriesOfType mc0) dtb__222))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Loader/Load.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__223, dtb__224) -> (match dtb__223 with
  | Frontend_dAst.C_Decl_DRecord (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231) -> (if (dtb__225 = mc0) then true else ((v_isRecordDecl mc0) dtb__224))
  | _ -> ((v_isRecordDecl mc0) dtb__224)
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Loader/Load.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (prefix : string) (target : string) -> (let m = (Base_dLoc.v_prefixOfName target) in (let base = (Base_dLoc.v_lastSeg target) in (if (m = prefix) then ((v_isRecordDecl base) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> ((v_isRecordDecl base) (Loader_dModules.v_moduleDeclsOf dtb__232))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))))

# 324 "Vuna/Compiler/Loader/Load.vuna"
let v_typeRefDominates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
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

# 352 "Vuna/Compiler/Loader/Load.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match dtb__241 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__242; Loader_dModules.f_ExportRef_refTarget = dtb__243; Loader_dModules.f_ExportRef_refParent = dtb__244 } -> (Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__242; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__243; Loader_dModules.f_ExportEntry_parent = dtb__244 }, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 357 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedTypeRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__245) -> (match dtb__245 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__246; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__247 } -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__246); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 398 "Vuna/Compiler/Loader/Load.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__248, dtb__249) -> (match dtb__248 with
  | Frontend_dAst.C_Decl_DData (dtb__250, dtb__251, dtb__252, dtb__253, dtb__254, dtb__255, dtb__256, dtb__257, dtb__258, dtb__259) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__250) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__253)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__249))
  | Frontend_dAst.C_Decl_DRecord (dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266) -> (if (dtb__260 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__260) (Vuna_dCore.C_List__x58__x58_ (dtb__260, Vuna_dCore.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__249))
  | Frontend_dAst.C_Decl_DClass (dtb__267, dtb__268, dtb__269, dtb__270, dtb__271) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__267) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__270)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__249))
  | Frontend_dAst.C_Decl_DAxiom (dtb__272, dtb__273, dtb__274) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DExtern (dtb__275, dtb__276, dtb__277, dtb__278) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DSig (dtb__279, dtb__280, dtb__281, dtb__282) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DFun (dtb__283, dtb__284, dtb__285, dtb__286) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | Frontend_dAst.C_Decl_DInstance (dtb__287, dtb__288, dtb__289, dtb__290) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__249)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedValueRef2 = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingValueIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (Obj.magic (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | Vuna_dCore.C_List__x58__x58_ (dtb__291, dtb__292) -> (match dtb__292 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__293, dtb__294) -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousConstructorExport (name))) name)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__291).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__291).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 369 "Vuna/Compiler/Loader/Load.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__295) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__295); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Loader/Load.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 447 "Vuna/Compiler/Loader/Load.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 451 "Vuna/Compiler/Loader/Load.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 467 "Vuna/Compiler/Loader/Load.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__296, dtb__297) -> false
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 456 "Vuna/Compiler/Loader/Load.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dLoc.t_Span) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name) else (Base_dDiagnostic.C_Check_OkC (entries)))))))))

# 521 "Vuna/Compiler/Loader/Load.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__298, dtb__299) -> (if ((Frontend_dAst.v_importName dtb__298) = mc1) then true else ((v_hasImportOf dtb__299) mc1))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 512 "Vuna/Compiler/Loader/Load.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc1 : Frontend_dAst.t_ExportItem Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__300, dtb__301) -> (match dtb__300 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__302, dtb__303, dtb__304) -> (if (if ((v_hasImportOf mc0) dtb__302) then true else ((v_hasImportOf mc2) dtb__302)) then (((v_namespaceImportsGo mc0) dtb__301) mc2) else (((v_namespaceImportsGo mc0) dtb__301) (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__302; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__303; Frontend_dAst.f_Import_importRef = dtb__304 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__301) mc2)
)
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vuna/Compiler/Loader/Load.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (items : Frontend_dAst.t_ExportItem Vuna_dCore.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) Vuna_dCore.C_List_Nil))))

# 134 "Vuna/Compiler/Loader/Load.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 533 "Vuna/Compiler/Loader/Load.vuna"
let rec v_joinCommaNames = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__305, dtb__306) -> (match dtb__306 with
  | Vuna_dCore.C_List_Nil -> dtb__305
  | _ -> (String.concat "" [dtb__305; ", "; (v_joinCommaNames dtb__306)])
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 526 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | Vuna_dCore.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (prefix))) prefix)
  | Vuna_dCore.C_List__x58__x58_ (dtb__307, dtb__308) -> (match dtb__308 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__307))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 426 "Vuna/Compiler/Loader/Load.vuna"
let v_exportBare = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (Vuna_dCore.v_not (Base_dLoc.v_containsDot name)) then ((Base_dCheck.v_bind (((((v_ownOrImportedTypeRef tbl) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind (((((v_ownOrImportedValueRef tbl) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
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

# 471 "Vuna/Compiler/Loader/Load.vuna"
let v_exportTypeAll = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) (sp : Base_dLoc.t_Span) -> (if (Vuna_dCore.v_not (Base_dLoc.v_containsDot name)) then (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__312) -> (Base_dDiagnostic.C_Check_OkC (dtb__312))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((Loader_dModules.v_modulesExportingTypeIn tbl) (Loader_dModules.v_openModuleNames imports)) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnAt1 sp) (Base_dErrorCatalog_dResolve.C_RnError_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((v_resolveImportPrefix imports) (Base_dLoc.v_prefixOfName name))) (fun (m : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (let base = (Base_dLoc.v_lastSeg name) in (match ((Loader_dModules.v_findExportType es) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = base; Loader_dModules.f_ExportEntry_target = (dtb__313).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__313).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dResolve.v_rnAt2 sp) (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (base, m))) base) m)
  | _ -> failwith "DT: impossible branch"
))))))))

# 558 "Vuna/Compiler/Loader/Load.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 562 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__314, dtb__315) -> (if (if ((dtb__314).Loader_dModules.f_ExportEntry_kind = "ctor") then (Vuna_dCore.v_not ((B_dData_dList.v_memName (dtb__314).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__315) else (Vuna_dCore.C_List__x58__x58_ (dtb__314, ((v_filterExportMembers mc0) dtb__315))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Compiler/Loader/Load.vuna"
let v_exportItemEntries = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc3 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__316, dtb__317) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__316) (Frontend_dAst.v_nodeRefSpan dtb__317))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__318, dtb__319, dtb__320) -> ((Base_dCheck.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__318) (Frontend_dAst.v_nodeRefSpan dtb__320))) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_filterExportMembers dtb__319) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__321, dtb__322) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__321) (Frontend_dAst.v_nodeRefSpan dtb__322))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__323, dtb__324, dtb__325) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__323)) (fun (m : string) -> (match dtb__324 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOfIn mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (if (dtb__326 = dtb__323) then (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (((v_namespaceEntry dtb__323) m), Vuna_dCore.C_List_Nil)))) else (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (((v_namespaceEntry dtb__323) m), (Vuna_dCore.C_List__x58__x58_ (((v_namespaceEntry dtb__326) m), Vuna_dCore.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__327, dtb__328) -> ((Base_dCheck.v_bind ((v_resolveImportPrefix mc3) dtb__327)) (fun (m : string) -> ((Loader_dModules.v_exportsOfIn mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Compiler/Loader/Load.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 576 "Vuna/Compiler/Loader/Load.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__329, dtb__330) -> (let key = (v_exportEntryKey dtb__329) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (((v_dedupeByFullKey dtb__330) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__330) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) key) 1) mc1)) (Vuna_dCore.C_List__x58__x58_ (dtb__329, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Loader/Load.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) Vuna_dCore.C_List_Nil))

# 596 "Vuna/Compiler/Loader/Load.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc3 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc4 : Frontend_dAst.t_ExportItem Vuna_dCore.t_List) -> (match mc4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__332, dtb__333) -> ((Base_dCheck.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__332)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__333)) (fun (tail : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Loader/Load.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc3 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc4 : Frontend_dAst.t_ExportItem Vuna_dCore.t_List) -> (match mc4 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCheck.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 603 "Vuna/Compiler/Loader/Load.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> (match dtb__334 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__335; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__336; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__337; Frontend_dAst.f_ModDecl_modDeclExports = dtb__338; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__339; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__340; Frontend_dAst.f_ModDecl_modDeclRef = dtb__341 } -> (if (dtb__335 = mc0) then (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_Unit_MkUnit)) else (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__341)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__335))) dtb__335))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__342, dtb__343) -> (match (dtb__342).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (Vuna_dCore.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__342)), ((v_opaqueNamesOf mc0) dtb__343)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__343)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (Vuna_dCore.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__342))), ((v_opaqueNamesOf mc0) dtb__343)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Loader/Load.vuna"
let v_abstractOpaquePrefix = ":"

# 622 "Vuna/Compiler/Loader/Load.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 632 "Vuna/Compiler/Loader/Load.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 636 "Vuna/Compiler/Loader/Load.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 642 "Vuna/Compiler/Loader/Load.vuna"
let v_isEntryMainExport = (fun (e : Loader_dModules.t_ExportEntry) -> ((e).Loader_dModules.f_ExportEntry_public <> Loader_dModules.v_entryMainName))

# 662 "Vuna/Compiler/Loader/Load.vuna"
let v_replaceModule = (fun (new_ : Loader_dModules.t_Module) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Vuna_dCore.C_List__x58__x58_ (new_, ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Vuna_dCore.v_not ((Loader_dModules.v_moduleNameOf m) = (Loader_dModules.v_moduleNameOf new_))))) modules))))

# 679 "Vuna/Compiler/Loader/Load.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__344, dtb__345) -> true
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Compiler/Loader/Load.vuna"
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

# 665 "Vuna/Compiler/Loader/Load.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (extraExports : Frontend_dAst.t_ExportSpec Vuna_dCore.t_List) (extraReexports : Frontend_dAst.t_ExportItem Vuna_dCore.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (match dtb__352 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__353; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__354; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__355; Frontend_dAst.f_ModDecl_modDeclExports = dtb__356; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__357; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__358; Frontend_dAst.f_ModDecl_modDeclRef = dtb__359 } -> (if dtb__354 then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__359)) (Base_dErrorCatalog_dResolve.C_RnError_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (match dtb__360 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__361; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__362; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__363; Frontend_dAst.f_ModDecl_modDeclExports = dtb__364; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__365; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__366; Frontend_dAst.f_ModDecl_modDeclRef = dtb__367 } -> (if dtb__362 then (((((v_explicitExports modules) prefix) decls) imports) dtb__363) else (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 689 "Vuna/Compiler/Loader/Load.vuna"
let v_showCycle = (fun (name : string) (stack : string Vuna_dCore.t_List) -> (Base_dLoc.v_joinArrows (B_dData_dList.v_reverse (Vuna_dCore.C_List__x58__x58_ (name, stack)))))

# 718 "Vuna/Compiler/Loader/Load.vuna"
let rec v_implicitImportsEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__368, dtb__369) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__368) = mc1) then (dtb__368).Frontend_dPackages_dPkg.f_Root_rootImplicitImports else ((v_implicitImportsEnabled dtb__369) mc1))
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitBaseDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__370, dtb__371) -> (match dtb__371 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Base"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Vuna_dCore.C_List_Nil))))
  | _ -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsPackageGraph)) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousImplicit ((Base_dLoc.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))) (Base_dLoc.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitImports = (fun (dtb_u_u636 : string) (dtb_u_u639 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (dtb_u_u640 : string) (dtb_u_u641 : string) (dtb_u_u642 : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (if (Vuna_dCore.v_not ((v_implicitImportsEnabled dtb_u_u639) dtb_u_u640)) then (let dtb_u_u644 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u645 : Vuna_dCore.t_EffUnit) -> dtb_u_u644)))) else (let dtb_u_u646 = (Loader_dModules.v_importModuleNames dtb_u_u642) in (let dtb_u_u647 = (if (if (dtb_u_u641 = "Vuna.Core") then true else ((B_dData_dList.v_memName "Vuna.Core") dtb_u_u646)) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Vuna.Core"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Vuna_dCore.C_List_Nil))) in (if (if (dtb_u_u641 = "Base") then true else ((B_dData_dList.v_memName "Base") dtb_u_u646)) then (let dtb_u_u649 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u647)) in (Obj.repr ((fun (dtb_u_u650 : Vuna_dCore.t_EffUnit) -> dtb_u_u649)))) else (Obj.repr ((fun (dtb_u_u655 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u658 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u636) dtb_u_u639) "Base") dtb_u_u640) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) dtb_u_u655) in (let dtb_u_u659 = ((B_dData_dList.v_filter (fun (dtb_u_u668 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u668))) <> dtb_u_u640))) (B_dData_dTuple_dOps.v_firstOf dtb_u_u658)) in (match ((v_implicitBaseDeps dtb_u_u640) dtb_u_u659) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u660) -> (let dtb_u_u662 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u660)) in dtb_u_u662)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u664) -> (let dtb_u_u666 = (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append dtb_u_u647) dtb_u_u664))) in dtb_u_u666)
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 698 "Vuna/Compiler/Loader/Load.vuna"
let v_implicitImports_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) _u_ueffTok -> (if (Vuna_dCore.v_not ((v_implicitImportsEnabled roots) importerPkg)) then (let dtb_u_u644 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u644) else (let dtb_u_u646 = (Loader_dModules.v_importModuleNames imports) in (let dtb_u_u647 = (if (if (currentName = "Vuna.Core") then true else ((B_dData_dList.v_memName "Vuna.Core") dtb_u_u646)) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Vuna.Core"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, Vuna_dCore.C_List_Nil))) in (if (if (currentName = "Base") then true else ((B_dData_dList.v_memName "Base") dtb_u_u646)) then (let dtb_u_u649 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u647)) in dtb_u_u649) else (let dtb_u_u658 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Base") importerPkg) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) _u_ueffTok) in (let dtb_u_u659 = ((B_dData_dList.v_filter (fun (dtb_u_u668 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u668))) <> importerPkg))) (B_dData_dTuple_dOps.v_firstOf dtb_u_u658)) in (match ((v_implicitBaseDeps importerPkg) dtb_u_u659) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u660) -> (let dtb_u_u662 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u660)) in dtb_u_u662)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u664) -> (let dtb_u_u666 = (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append dtb_u_u647) dtb_u_u664))) in dtb_u_u666)
  | _ -> failwith "DT: impossible branch"
))))))))

# 734 "Vuna/Compiler/Loader/Load.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCheck.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : Vuna_dCore.t_Unit) -> (Base_dDiagnostic.C_Check_OkC (project)))))

# 738 "Vuna/Compiler/Loader/Load.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiagnostic.t_Diagnostic) -> (if ((Base_dLoc.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 743 "Vuna/Compiler/Loader/Load.vuna"
let v_loaderFuel = 1048576

# 760 "Vuna/Compiler/Loader/Load.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 767 "Vuna/Compiler/Loader/Load.vuna"
let v_allowSelfAppOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) -> (if (Loader_dModules.v_isAppSourcePath label) then true else (if (Frontend_dPackages_dPkg.v_contextIsTest ctx) then (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> ((Frontend_dPackages_dPkg.v_isTestPathOf dtb__376) label)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
) else false)))

# 778 "Vuna/Compiler/Loader/Load.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__377) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (Vuna_dCore.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__377), Vuna_dCore.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 821 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__378, dtb__379) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ (dtb__378, ((v_nsTakeLocal (mc0 - 1)) dtb__379))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 812 "Vuna/Compiler/Loader/Load.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u689 : string) (dtb_u_u692 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (dtb_u_u693 : string) (dtb_u_u694 : string Vuna_dCore.t_List) (dtb_u_u695 : int) -> (if (dtb_u_u695 < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u698 : Vuna_dCore.t_EffUnit) -> dtb_u_u697)))) else (Obj.repr ((fun (dtb_u_u703 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u689) dtb_u_u692) (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694))) dtb_u_u693) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) dtb_u_u703) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u695 })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect dtb_u_u689) dtb_u_u692) dtb_u_u693) dtb_u_u694) (dtb_u_u695 - 1)) dtb_u_u703))))))))
# 812 "Vuna/Compiler/Loader/Load.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (importerPkg : string) (segs : string Vuna_dCore.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u697) else (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dLoc.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 825 "Vuna/Compiler/Loader/Load.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__382, dtb__383) -> (if (mc0 <= 0) then (Vuna_dCore.C_List__x58__x58_ (dtb__382, dtb__383)) else ((v_nsDropLocal (mc0 - 1)) dtb__383))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vuna/Compiler/Loader/Load.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u714 : string) (dtb_u_u717 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (dtb_u_u718 : string) -> (match dtb_u_u717 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (Obj.repr ((fun (dtb_u_u725 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u714) ((Loader_dModules.v_modulePath dtb_u_u719) dtb_u_u718)) dtb_u_u725) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect dtb_u_u714) dtb_u_u720) dtb_u_u718) dtb_u_u725))))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u733 = false in (Obj.repr ((fun (dtb_u_u734 : Vuna_dCore.t_EffUnit) -> dtb_u_u733))))
  | _ -> failwith "DT: impossible branch"
))
# 833 "Vuna/Compiler/Loader/Load.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root Vuna_dCore.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u719) mc1)) _u_ueffTok) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u720) mc1) _u_ueffTok)))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u733 = false in dtb_u_u733)
  | _ -> failwith "DT: impossible branch"
))

# 830 "Vuna/Compiler/Loader/Load.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 830 "Vuna/Compiler/Loader/Load.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 842 "Vuna/Compiler/Loader/Load.vuna"
let v_entryImportsItself = (fun (mc0 : t_RootSet) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List_Nil -> false
  | Vuna_dCore.C_List__x58__x58_ (dtb__388, dtb__389) -> (dtb__388 = (mc0).f_RootSet_rsEntryModule)
  | _ -> failwith "DT: impossible branch"
))

# 856 "Vuna/Compiler/Loader/Load.vuna"
let v_builtinContext = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (Frontend_dPackages_dPkg.v_contextForBuiltin (Frontend_dPackages_dPkg.v_contextAllRoots ctx)))

# 875 "Vuna/Compiler/Loader/Load.vuna"
let v_isBuiltinModuleName = (fun (name : string) -> (Builtin.v_isBuiltinModule name))

# 880 "Vuna/Compiler/Loader/Load.vuna"
let v_builtinFileExists = (fun (dtb_u_u746 : string) (dtb_u_u749 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u750 : string) -> (Obj.repr ((fun (dtb_u_u755 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u758 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u746) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u749)) dtb_u_u750) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u749)) Base_dLoc.v_spanEmpty) dtb_u_u755) in (match dtb_u_u758 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u759) -> (let dtb_u_u761 = true in dtb_u_u761)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u763) -> (let dtb_u_u765 = false in dtb_u_u765)
  | _ -> failwith "DT: impossible branch"
))))))

# 880 "Vuna/Compiler/Loader/Load.vuna"
let v_builtinFileExists_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (name : string) _u_ueffTok -> (let dtb_u_u758 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) name) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) Base_dLoc.v_spanEmpty) _u_ueffTok) in (match dtb_u_u758 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u759) -> (let dtb_u_u761 = true in dtb_u_u761)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u763) -> (let dtb_u_u765 = false in dtb_u_u765)
  | _ -> failwith "DT: impossible branch"
)))

# 918 "Vuna/Compiler/Loader/Load.vuna"
let rec v_mergeBuiltinResults = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List Base_dDiagnostic.t_Check Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__394, dtb__395) -> ((Base_dCheck.v_bind dtb__394) (fun (mods : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let modNames = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) mods) in ((v_mergeBuiltinResults ((B_dData_dList.v_append mods) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) modNames)))) mc0))) dtb__395))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1041 "Vuna/Compiler/Loader/Load.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((Vuna_dCore.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 1064 "Vuna/Compiler/Loader/Load.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__396, dtb__397) -> true
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1052 "Vuna/Compiler/Loader/Load.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dLoc.t_Span) -> Vuna_dCore.t_Unit Base_dDiagnostic.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (match dtb__398 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__399; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__400; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__401; Frontend_dAst.f_ModDecl_modDeclExports = dtb__402; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__403; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__404; Frontend_dAst.f_ModDecl_modDeclRef = dtb__405 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__405)) else (if (dtb__399 <> mc1) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__405)) (Base_dErrorCatalog_dResolve.C_RnError_ModuleNameMismatch (dtb__399))) dtb__399) else (if (if (if (if (if dtb__400 then true else (v_notEmptyList dtb__401)) then true else (v_notEmptyList dtb__402)) then true else (v_notEmptyList dtb__403)) then true else (v_notEmptyList dtb__404)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__405)) else (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 1076 "Vuna/Compiler/Loader/Load.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (if ((Base_dLoc.v_normalizePath entry) = (Base_dLoc.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__406))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__406) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__407) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__407))
  | _ -> failwith "DT: impossible branch"
) else Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 1093 "Vuna/Compiler/Loader/Load.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 1099 "Vuna/Compiler/Loader/Load.vuna"
let v_preloadedImports = (fun (allowed : string Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (pkg : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let isEntry = (fun (mc0 : Loader_dModules.t_Module) -> (if ((Loader_dModules.v_modulePackageOf mc0) = pkg) then ((Loader_dModules.v_moduleNameOf mc0) = Loader_dModules.v_entryModuleName) else false)) in (let entryNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter isEntry) preloaded)) in (let otherNames = ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Vuna_dCore.v_not (isEntry m)))) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic Vuna_dCore.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__408) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__408))) otherNames)
  | _ -> failwith "DT: impossible branch"
) in (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append entryNames) visible)) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names)))))))

# 1119 "Vuna/Compiler/Loader/Load.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> (Frontend_dPackages_dPkg.v_packageExports dtb__409)
  | _ -> failwith "DT: impossible branch"
))

# 1572 "Vuna/Compiler/Loader/Load.vuna"
let rec v_processModuleMacrosGo = (fun (mc0 : bool) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc3 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__410, dtb__411) -> (let name = (Loader_dModules.v_moduleNameOf dtb__410) in (let imports = (Loader_dModules.v_moduleAllImportsOf dtb__410) in (let ns = ((((Loader_dResolve.v_namespacesOfWithTbl mc0) mc1) (Loader_dModules.v_moduleDeclsOf dtb__410)) imports) in (let site = { Loader_dMacro.f_MacroSite_macroSiteModule = name; Loader_dMacro.f_MacroSite_macroSiteLabel = name; Loader_dMacro.f_MacroSite_macroSitePrefix = name; Loader_dMacro.f_MacroSite_macroSiteModules = mc2; Loader_dMacro.f_MacroSite_macroSiteNamespaces = ns; Loader_dMacro.f_MacroSite_macroSiteImports = imports; Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf (dtb__410).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible mc2) dtb__410)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls site) (dtb__410).Loader_dModules.f_Module_moduleMacrosOf)) (fun (defs : Loader_dMacro.t_MacroDef Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((v_processModuleMacrosGo mc0) mc1) mc2) dtb__411)) (fun (rest2 : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = defs }, rest2))))))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1569 "Vuna/Compiler/Loader/Load.vuna"
let v_processModuleMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) -> ((((v_processModuleMacrosGo release) tbl) modules) modules))

# 1616 "Vuna/Compiler/Loader/Load.vuna"
let rec v_defsOfModule = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__412, dtb__413) -> (match dtb__412 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__414; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__415 } -> (if (dtb__414 = mc1) then dtb__415 else ((v_defsOfModule dtb__413) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1620 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_dedupeNameList = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__416, dtb__417) -> (if ((B_dData_dList.v_memName dtb__416) dtb__417) then (v_dedupeNameList dtb__417) else (Vuna_dCore.C_List__x58__x58_ (dtb__416, (v_dedupeNameList dtb__417))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1606 "Vuna/Compiler/Loader/Load.vuna"
let v_macroTiers = (fun (defs : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (own : Loader_dMacro.t_MacroDef Vuna_dCore.t_List) -> (let directNames = (v_dedupeNameList ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) in (let closure = ((v_fixityClosureModules modules) imports) in (let directDefs = ((B_dData_dList.v_concatMap (fun (n : string) -> ((v_defsOfModule defs) n))) directNames) in (let transitive = ((B_dData_dList.v_filter (fun (m : Loader_dModules.t_Module) -> (Vuna_dCore.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf m)) directNames)))) closure) in (let transitiveDefs = ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((v_defsOfModule defs) (Loader_dModules.v_moduleNameOf m)))) transitive) in (Vuna_dCore.C_List__x58__x58_ (own, (Vuna_dCore.C_List__x58__x58_ (directDefs, (Vuna_dCore.C_List__x58__x58_ (transitiveDefs, Vuna_dCore.C_List_Nil))))))))))))

# 1595 "Vuna/Compiler/Loader/Load.vuna"
let rec v_buildModuleTablesGo = (fun (mc0 : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__418, dtb__419) -> (let name = (Loader_dModules.v_moduleNameOf dtb__418) in (let own = ((v_defsOfModule mc0) name) in ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers mc0) (Vuna_dCore.C_List__x58__x58_ (dtb__418, dtb__419))) (Loader_dModules.v_moduleAllImportsOf dtb__418)) own))) (fun (t : Loader_dMacro.t_MacroTable) -> (((v_buildModuleTablesGo mc0) dtb__419) (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = name; B_dData_dTuple.f_Tuple2_t2_u1 = t }, mc2)))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 1592 "Vuna/Compiler/Loader/Load.vuna"
let v_buildModuleTables = (fun (defs : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) -> (((v_buildModuleTablesGo defs) modules) Vuna_dCore.C_List_Nil))

# 1552 "Vuna/Compiler/Loader/Load.vuna"
let v_prepMacros = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (entryImports : Frontend_dAst.t_Import Vuna_dCore.t_List) (entryImplicit : Frontend_dAst.t_Import Vuna_dCore.t_List) (entryFixes : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) (entryFacts : Frontend_dCst.t_FixityFacts) (entryName : string) (entryModule : string) (entryMacros : Frontend_dAst.t_MacroDecl Vuna_dCore.t_List) -> (let entryNs = ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl) entryDecls) ((B_dData_dList.v_append entryImports) entryImplicit)) in (let entrySite = { Loader_dMacro.f_MacroSite_macroSiteModule = entryModule; Loader_dMacro.f_MacroSite_macroSiteLabel = entryName; Loader_dMacro.f_MacroSite_macroSitePrefix = entryModule; Loader_dMacro.f_MacroSite_macroSiteModules = modules; Loader_dMacro.f_MacroSite_macroSiteNamespaces = entryNs; Loader_dMacro.f_MacroSite_macroSiteImports = ((B_dData_dList.v_append entryImports) entryImplicit); Loader_dMacro.f_MacroSite_macroSiteFixity = ((Loader_dFixity.v_tableOf entryFacts) (((v_fixitiesVisibleFrom modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryFixes)) } in ((Base_dCheck.v_bind ((Loader_dMacro.v_processDecls entrySite) entryMacros)) (fun (entryDefs : Loader_dMacro.t_MacroDef Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((v_processModuleMacros release) tbl) modules)) (fun (modDefs : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (Loader_dMacro.v_buildTable ((((v_macroTiers modDefs) modules) ((B_dData_dList.v_append entryImports) entryImplicit)) entryDefs))) (fun (entryTable : Loader_dMacro.t_MacroTable) -> ((Base_dCheck.v_bind ((v_buildModuleTables modDefs) modules)) (fun (moduleTables : (string, Loader_dMacro.t_MacroTable) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ f_MacroPrep_mpEnv = { Loader_dMacro.f_MacroEnv_macroEnvEntry = entryTable; Loader_dMacro.f_MacroEnv_macroEnvModules = moduleTables }; f_MacroPrep_mpModules = ((B_dData_dList.v_map (fun (p : (string, Loader_dMacro.t_MacroDef Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_map Loader_dMacro.v_macroDeclOfDef) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) modDefs) })))))))))))))

# 1660 "Vuna/Compiler/Loader/Load.vuna"
let rec v_lookupModuleMacros = (fun (mc0 : (string, Frontend_dAst.t_MacroDecl Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__420, dtb__421) -> (match dtb__420 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__422; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__423 } -> (if (dtb__422 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__423)) else ((v_lookupModuleMacros dtb__421) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1690 "Vuna/Compiler/Loader/Load.vuna"
let v_importMacroNames = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map Frontend_dAst.v_macroName) (Loader_dModules.v_moduleMacrosOf m)))) ((v_fixityClosureModules modules) (Vuna_dCore.C_List__x58__x58_ (imp, Vuna_dCore.C_List_Nil)))))

# 1702 "Vuna/Compiler/Loader/Load.vuna"
let v_exportEntryPublic = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_public)

# 1696 "Vuna/Compiler/Loader/Load.vuna"
let v_importPublicNames = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__424) -> ((B_dData_dList.v_map v_exportEntryPublic) (Loader_dModules.v_moduleExportsOf dtb__424))
  | _ -> failwith "DT: impossible branch"
))

# 1746 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__425, dtb__426) -> (Vuna_dCore.C_List__x58__x58_ ((dtb__425).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__426)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1721 "Vuna/Compiler/Loader/Load.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1727 "Vuna/Compiler/Loader/Load.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (Vuna_dCore.C_List__x58__x58_ (imp, Vuna_dCore.C_List_Nil)))))

# 1761 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__427, dtb__428) -> (if (if (dtb__427 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__427)) then true else ((v_anyNameSuffixIn mc0) dtb__428))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1756 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__429, dtb__430) -> (if ((v_anyNameSuffixIn dtb__429) mc1) then true else ((v_anyOpDeclared dtb__430) mc1))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1782 "Vuna/Compiler/Loader/Load.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__431, dtb__432) -> (Vuna_dCore.C_List__x58__x58_ ((dtb__431).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__432)))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1771 "Vuna/Compiler/Loader/Load.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__433, dtb__434, dtb__435, dtb__436) -> (Vuna_dCore.C_List__x58__x58_ (dtb__433, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__437, dtb__438, dtb__439, dtb__440) -> (Vuna_dCore.C_List__x58__x58_ (dtb__437, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__441, dtb__442, dtb__443) -> (Vuna_dCore.C_List__x58__x58_ (dtb__441, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__444, dtb__445, dtb__446, dtb__447) -> (Vuna_dCore.C_List__x58__x58_ (dtb__444, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__448, dtb__449, dtb__450, dtb__451) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__452, dtb__453, dtb__454, dtb__455, dtb__456) -> (Vuna_dCore.C_List__x58__x58_ (dtb__452, (v_classMethodNames dtb__455)))
  | Frontend_dAst.C_Decl_DRecord (dtb__457, dtb__458, dtb__459, dtb__460, dtb__461, dtb__462, dtb__463) -> (Vuna_dCore.C_List__x58__x58_ (dtb__457, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__464, dtb__465, dtb__466, dtb__467, dtb__468, dtb__469, dtb__470, dtb__471, dtb__472, dtb__473) -> (Vuna_dCore.C_List__x58__x58_ (dtb__464, Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1767 "Vuna/Compiler/Loader/Load.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__474, dtb__475) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__474)) (v_definedNamesOf dtb__475))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1752 "Vuna/Compiler/Loader/Load.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1786 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__476, dtb__477) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__476) mc0) then true else ((v_anyNameIn mc0) dtb__477))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1742 "Vuna/Compiler/Loader/Load.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1795 "Vuna/Compiler/Loader/Load.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (dtb__478).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1801 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__479, dtb__480) -> (match dtb__479 with
  | Frontend_dAst.C_Decl_DInstance (dtb__481, dtb__482, dtb__483, dtb__484) -> true
  | _ -> (v_anyInstanceDecl dtb__480)
)
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Loader/Load.vuna"
let v_entryModuleOfSource = (fun (pkg : string) (name : string) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (implicit : Frontend_dAst.t_Import Vuna_dCore.t_List) (sf : Frontend_dAst.t_SourceFile) (surface : Frontend_dCst.t_FixityFacts) -> (match (v_withSelectors (sf).Frontend_dAst.f_SourceFile_sourceFileDecls) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__485) -> (Base_dDiagnostic.C_Check_ErrC (dtb__485))
  | Base_dDiagnostic.C_Check_OkC (dtb__486) -> (match (((((((v_computeExports modules) name) (sf).Frontend_dAst.f_SourceFile_sourceFileModDecl) imports) dtb__486) (sf).Frontend_dAst.f_SourceFile_sourceFileExports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__487) -> (Base_dDiagnostic.C_Check_ErrC (dtb__487))
  | Base_dDiagnostic.C_Check_OkC (dtb__488) -> (let exports = ((B_dData_dList.v_filter v_isEntryMainExport) dtb__488) in (Base_dDiagnostic.C_Check_OkC ({ Loader_dModules.f_Module_moduleNameOf = name; Loader_dModules.f_Module_modulePackageOf = pkg; Loader_dModules.f_Module_moduleImportsOf = imports; Loader_dModules.f_Module_moduleImplicitImportsOf = implicit; Loader_dModules.f_Module_moduleDeclsOf = dtb__486; Loader_dModules.f_Module_moduleExportsOf = exports; Loader_dModules.f_Module_moduleFixitiesOf = (sf).Frontend_dAst.f_SourceFile_sourceFileFixities; Loader_dModules.f_Module_moduleMacrosOf = (sf).Frontend_dAst.f_SourceFile_sourceFileMacros; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames imports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf name) (sf).Frontend_dAst.f_SourceFile_sourceFileOpacity); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf exports); Loader_dModules.f_Module_moduleFixFactsOf = surface; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb__486) })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 798 "Vuna/Compiler/Loader/Load.vuna"
let rec v_loadAllCore = (fun (dtb_u_u990 : string) (dtb_u_u993 : int) (dtb_u_u994 : t_RootSet) (dtb_u_u995 : string) (dtb_u_u996 : bool) (dtb_u_u997 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u998 : string Vuna_dCore.t_List) (dtb_u_u999 : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (if (dtb_u_u993 <= 0) then (let dtb_u_u1001 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u1002 : Vuna_dCore.t_EffUnit) -> dtb_u_u1001)))) else (match dtb_u_u999 with
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u1004 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u997)) in (Obj.repr ((fun (dtb_u_u1005 : Vuna_dCore.t_EffUnit) -> dtb_u_u1004))))
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u1006, dtb_u_u1007) -> (Obj.repr ((fun (dtb_u_u1012 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1015 = (((((((((v_loadModule_u_udirect dtb_u_u990) (dtb_u_u993 - 1)) dtb_u_u994) dtb_u_u995) dtb_u_u996) dtb_u_u997) dtb_u_u998) dtb_u_u1006) dtb_u_u1012) in (match dtb_u_u1015 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1020) -> (((((((((v_loadAllCore_u_udirect dtb_u_u990) (dtb_u_u993 - 1)) dtb_u_u994) dtb_u_u995) dtb_u_u996) dtb_u_u1020) dtb_u_u998) dtb_u_u1007) dtb_u_u1012)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 928 "Vuna/Compiler/Loader/Load.vuna"
and v_loadModule = (fun (dtb_u_u1021 : string) (dtb_u_u1024 : int) (dtb_u_u1025 : t_RootSet) (dtb_u_u1026 : string) (dtb_u_u1027 : bool) (dtb_u_u1028 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u1029 : string Vuna_dCore.t_List) (dtb_u_u1030 : Frontend_dAst.t_Import) -> (let dtb_u_u1031 = (Frontend_dAst.v_importName dtb_u_u1030) in (let dtb_u_u1032 = (((v_visibleRootsOf dtb_u_u1025) dtb_u_u1027) dtb_u_u1026) in (if (dtb_u_u1024 <= 0) then (let dtb_u_u1034 = (Base_dDiagnostic.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u1035 : Vuna_dCore.t_EffUnit) -> dtb_u_u1034)))) else (if (if (if ((dtb_u_u1025).f_RootSet_rsEntryModule <> "") then (dtb_u_u1031 = (dtb_u_u1025).f_RootSet_rsEntryModule) else false) then (if (Vuna_dCore.v_not dtb_u_u1027) then true else ((v_entryImportsItself dtb_u_u1025) dtb_u_u1029)) else false) then (let dtb_u_u1037 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u1031))) dtb_u_u1031)) in (Obj.repr ((fun (dtb_u_u1038 : Vuna_dCore.t_EffUnit) -> dtb_u_u1037)))) else (if ((B_dData_dList.v_memName dtb_u_u1031) dtb_u_u1029) then (let dtb_u_u1040 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u1031) dtb_u_u1029)))) ((v_showCycle dtb_u_u1031) dtb_u_u1029))) in (Obj.repr ((fun (dtb_u_u1041 : Vuna_dCore.t_EffUnit) -> dtb_u_u1040)))) else (match ((Loader_dModules.v_findModule dtb_u_u1028) dtb_u_u1031) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1042) -> (Obj.repr ((fun (dtb_u_u1047 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1048 = Obj.obj ((if dtb_u_u1027 then (let dtb_u_u1051 = false in (Obj.repr ((fun (dtb_u_u1052 : Vuna_dCore.t_EffUnit) -> dtb_u_u1051)))) else (((v_appModuleExists dtb_u_u1021) dtb_u_u1025) dtb_u_u1031))) in (let dtb_u_u1053 = (dtb_u_u1048 dtb_u_u1047) in (if dtb_u_u1053 then (let dtb_u_u1055 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u1031, (Loader_dModules.v_joinRootDirs dtb_u_u1032)))) dtb_u_u1031) (Loader_dModules.v_joinRootDirs dtb_u_u1032))) in dtb_u_u1055) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u1032) dtb_u_u1026) dtb_u_u1042) then (let dtb_u_u1058 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1028)) in dtb_u_u1058) else (let dtb_u_u1061 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u1031, (Loader_dModules.v_modulePackageOf dtb_u_u1042)))) dtb_u_u1031) (Loader_dModules.v_modulePackageOf dtb_u_u1042))) in dtb_u_u1061))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Loader_dModules.v_validModuleName dtb_u_u1031) then (Obj.repr ((fun (dtb_u_u1067 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1070 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u1021) dtb_u_u1032) dtb_u_u1031) dtb_u_u1026) (Frontend_dAst.v_importSpan dtb_u_u1030)) dtb_u_u1067) in (match dtb_u_u1070 with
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
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1161) -> (let dtb_u_u1169 = ((((((v_implicitImports_u_udirect dtb_u_u1021) (((v_visibleRootsOf dtb_u_u1025) dtb_u_u1116) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1031) dtb_u_u1150) dtb_u_u1067) in (match dtb_u_u1169 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170) -> (let dtb_u_u1172 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170)) in dtb_u_u1172)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1174) -> (let dtb_u_u1182 = (((((((((v_loadAllCore_u_udirect dtb_u_u1021) (dtb_u_u1024 - 1)) dtb_u_u1025) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1116) dtb_u_u1028) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1031, dtb_u_u1029))) ((B_dData_dList.v_append dtb_u_u1150) dtb_u_u1174)) dtb_u_u1067) in (match dtb_u_u1182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183) -> (let dtb_u_u1185 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183)) in dtb_u_u1185)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1187) -> (let dtb_u_u1188 = ((Loader_dModules.v_normalizeImports dtb_u_u1187) dtb_u_u1150) in (match (v_withSelectors dtb_u_u1146) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189) -> (let dtb_u_u1191 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189)) in dtb_u_u1191)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1193) -> (match (((((((v_computeExports dtb_u_u1187) dtb_u_u1031) dtb_u_u1142) dtb_u_u1188) dtb_u_u1146) dtb_u_u1147) dtb_u_u1148) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194) -> (let dtb_u_u1196 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194)) in dtb_u_u1196)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1198) -> (let dtb_u_u1199 = dtb_u_u1144 in (let dtb_u_u1200 = (if dtb_u_u1117 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1198) else dtb_u_u1198) in (let dtb_u_u1202 = (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1031; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1188; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1174; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1193; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1200; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1199; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1145; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1188) dtb_u_u1142)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1188) dtb_u_u1148)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1031) dtb_u_u1149); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1200); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1141; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1193) }, dtb_u_u1187)))) in dtb_u_u1202)))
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
))))) else (let dtb_u_u1205 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan dtb_u_u1030)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_InvalidModuleName (dtb_u_u1031))) dtb_u_u1031)) in (Obj.repr ((fun (dtb_u_u1206 : Vuna_dCore.t_EffUnit) -> dtb_u_u1205)))))
  | _ -> failwith "DT: impossible branch"
)))))))
# 798 "Vuna/Compiler/Loader/Load.vuna"
and v_loadAllCore_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (stack : string Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u1001 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u1001) else (match imports with
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u1004 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u1004)
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u1006, dtb_u_u1007) -> (let dtb_u_u1015 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u1006) _u_ueffTok) in (match dtb_u_u1015 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1020) -> (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u1020) stack) dtb_u_u1007) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 928 "Vuna/Compiler/Loader/Load.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (stack : string Vuna_dCore.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u1031 = (Frontend_dAst.v_importName imp) in (let dtb_u_u1032 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u1034 = (Base_dDiagnostic.v_icFuel "loader") in dtb_u_u1034) else (if (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u1031 = (rset).f_RootSet_rsEntryModule) else false) then (if (Vuna_dCore.v_not allowApp) then true else ((v_entryImportsItself rset) stack)) else false) then (let dtb_u_u1037 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ReservedEntryModule (dtb_u_u1031))) dtb_u_u1031)) in dtb_u_u1037) else (if ((B_dData_dList.v_memName dtb_u_u1031) stack) then (let dtb_u_u1040 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ImportCycle (((v_showCycle dtb_u_u1031) stack)))) ((v_showCycle dtb_u_u1031) stack))) in dtb_u_u1040) else (match ((Loader_dModules.v_findModule modules) dtb_u_u1031) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1042) -> (let dtb_u_u1048 = Obj.obj ((if allowApp then (let dtb_u_u1051 = false in (Obj.repr ((fun (dtb_u_u1052 : Vuna_dCore.t_EffUnit) -> dtb_u_u1051)))) else (((v_appModuleExists nFs) rset) dtb_u_u1031))) in (let dtb_u_u1053 = (dtb_u_u1048 _u_ueffTok) in (if dtb_u_u1053 then (let dtb_u_u1055 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotFound (dtb_u_u1031, (Loader_dModules.v_joinRootDirs dtb_u_u1032)))) dtb_u_u1031) (Loader_dModules.v_joinRootDirs dtb_u_u1032))) in dtb_u_u1055) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u1032) importerPkg) dtb_u_u1042) then (let dtb_u_u1058 = (Base_dDiagnostic.C_Check_OkC (modules)) in dtb_u_u1058) else (let dtb_u_u1061 = ((Base_dDiagnostic.v_onErrDiag (v_withImportSpan imp)) (((Base_dErrorCatalog_dLoad.v_ldErr2 (Base_dErrorCatalog_dLoad.C_LdError_ModuleNotExported (dtb_u_u1031, (Loader_dModules.v_modulePackageOf dtb_u_u1042)))) dtb_u_u1031) (Loader_dModules.v_modulePackageOf dtb_u_u1042))) in dtb_u_u1061)))))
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
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1161) -> (let dtb_u_u1169 = ((((((v_implicitImports_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u1116) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1031) dtb_u_u1150) _u_ueffTok) in (match dtb_u_u1169 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170) -> (let dtb_u_u1172 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1170)) in dtb_u_u1172)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1174) -> (let dtb_u_u1182 = (((((((((v_loadAllCore_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115)) dtb_u_u1116) modules) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1031, stack))) ((B_dData_dList.v_append dtb_u_u1150) dtb_u_u1174)) _u_ueffTok) in (match dtb_u_u1182 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183) -> (let dtb_u_u1185 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1183)) in dtb_u_u1185)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1187) -> (let dtb_u_u1188 = ((Loader_dModules.v_normalizeImports dtb_u_u1187) dtb_u_u1150) in (match (v_withSelectors dtb_u_u1146) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189) -> (let dtb_u_u1191 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1189)) in dtb_u_u1191)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1193) -> (match (((((((v_computeExports dtb_u_u1187) dtb_u_u1031) dtb_u_u1142) dtb_u_u1188) dtb_u_u1146) dtb_u_u1147) dtb_u_u1148) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194) -> (let dtb_u_u1196 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1194)) in dtb_u_u1196)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1198) -> (let dtb_u_u1199 = dtb_u_u1144 in (let dtb_u_u1200 = (if dtb_u_u1117 then ((B_dData_dList.v_filter v_isEntryMainExport) dtb_u_u1198) else dtb_u_u1198) in (let dtb_u_u1202 = (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1031; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u1115); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1188; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1174; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1193; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1200; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1199; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1145; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1188) dtb_u_u1142)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1188) dtb_u_u1148)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1031) dtb_u_u1149); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1200); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1141; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1193) }, dtb_u_u1187)))) in dtb_u_u1202)))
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

# 1159 "Vuna/Compiler/Loader/Load.vuna"
let v_loadCleanEntryProject = (fun (dtb_u_u1207 : string) (dtb_u_u1210 : bool) (dtb_u_u1211 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1212 : string) (dtb_u_u1213 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u1214 : Loader_dModules.t_Module) -> (let dtb_u_u1215 = (Loader_dModules.v_moduleNameOf dtb_u_u1214) in (let dtb_u_u1216 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1211) in (let dtb_u_u1217 = { (v_rootSetFor dtb_u_u1211) with f_RootSet_rsEntryModule = dtb_u_u1215 } in (let dtb_u_u1218 = (((v_preloadedImports (v_rootExportsOf dtb_u_u1211)) dtb_u_u1216) dtb_u_u1213) in (Obj.repr ((fun (dtb_u_u1223 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1226 = (((((((((v_loadAllCore_u_udirect dtb_u_u1207) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) true) dtb_u_u1213) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1215, Vuna_dCore.C_List_Nil))) dtb_u_u1218) dtb_u_u1223) in (match dtb_u_u1226 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227) -> (let dtb_u_u1229 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227)) in dtb_u_u1229)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1231) -> (let dtb_u_u1237 = Obj.obj ((if dtb_u_u1210 then ((((((((v_loadAllCore dtb_u_u1207) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) false) dtb_u_u1231) Vuna_dCore.C_List_Nil) ((v_packageExportRoots dtb_u_u1211) dtb_u_u1212)) else (let dtb_u_u1240 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1231)) in (Obj.repr ((fun (dtb_u_u1241 : Vuna_dCore.t_EffUnit) -> dtb_u_u1240)))))) in (let dtb_u_u1242 = (dtb_u_u1237 dtb_u_u1223) in (let dtb_u_u1244 = (match dtb_u_u1242 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1247) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1211)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1247; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1216; Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1216) dtb_u_u1212); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1215; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1244)))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1159 "Vuna/Compiler/Loader/Load.vuna"
let v_loadCleanEntryProject_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) (entryM : Loader_dModules.t_Module) _u_ueffTok -> (let dtb_u_u1215 = (Loader_dModules.v_moduleNameOf entryM) in (let dtb_u_u1216 = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (let dtb_u_u1217 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1215 } in (let dtb_u_u1218 = (((v_preloadedImports (v_rootExportsOf ctx)) dtb_u_u1216) preloaded) in (let dtb_u_u1226 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) true) preloaded) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1215, Vuna_dCore.C_List_Nil))) dtb_u_u1218) _u_ueffTok) in (match dtb_u_u1226 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227) -> (let dtb_u_u1229 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1227)) in dtb_u_u1229)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1231) -> (let dtb_u_u1237 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1217) dtb_u_u1216) false) dtb_u_u1231) Vuna_dCore.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1240 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1231)) in (Obj.repr ((fun (dtb_u_u1241 : Vuna_dCore.t_EffUnit) -> dtb_u_u1240)))))) in (let dtb_u_u1242 = (dtb_u_u1237 _u_ueffTok) in (let dtb_u_u1244 = (match dtb_u_u1242 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1246))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1247) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1247; Loader_dModules.f_Project_projectEntryPkg = dtb_u_u1216; Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf dtb_u_u1216) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1215; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1244)))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1316 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo = (fun (dtb_u_u1248 : string) (dtb_u_u1251 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1252 : string) (dtb_u_u1253 : string) (dtb_u_u1254 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1259 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1262 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1248) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1252) dtb_u_u1253) dtb_u_u1259) in (match dtb_u_u1262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1268 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1267) in (let dtb_u_u1269 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1267) in (let dtb_u_u1270 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1271 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1272 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1273 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1274 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1275 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1252) in (let dtb_u_u1276 = { (v_rootSetFor dtb_u_u1251) with f_RootSet_rsEntryModule = dtb_u_u1275 } in (match (((v_checkEntryHeader (fun (dtb_u_u1277 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (dtb_u_u1252))) dtb_u_u1252))) dtb_u_u1275) dtb_u_u1270) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278) -> (let dtb_u_u1280 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278)) in dtb_u_u1280)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1282) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1271) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283) -> (let dtb_u_u1285 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283)) in dtb_u_u1285)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1287) -> (let dtb_u_u1295 = ((((((v_implicitImports_u_udirect dtb_u_u1248) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1251)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1275) dtb_u_u1271) dtb_u_u1259) in (match dtb_u_u1295 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296) -> (let dtb_u_u1298 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296)) in dtb_u_u1298)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1300) -> (if (dtb_u_u1275 = "") then (let dtb_u_u1308 = (((((((((v_loadAllCore_u_udirect dtb_u_u1248) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) ((v_allowSelfAppOf dtb_u_u1251) dtb_u_u1252)) dtb_u_u1254) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf dtb_u_u1251)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1254)))) dtb_u_u1259) in (let dtb_u_u1310 = (match dtb_u_u1308 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1313) -> (let dtb_u_u1314 = ((Loader_dModules.v_normalizeImports dtb_u_u1313) dtb_u_u1271) in (match (v_withSelectors dtb_u_u1274) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1316) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1251)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1316; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1314; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1300; Loader_dModules.f_Project_projectModules = dtb_u_u1313; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1272; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1273; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1252); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1310)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1275) dtb_u_u1254) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1319 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317)) in dtb_u_u1319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1321) -> (let dtb_u_u1329 = (((((((((v_loadAllCore_u_udirect dtb_u_u1248) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) ((v_allowSelfAppOf dtb_u_u1251) dtb_u_u1252)) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1321, dtb_u_u1254))) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1275, Vuna_dCore.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf dtb_u_u1251)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1254)))) dtb_u_u1259) in (let dtb_u_u1331 = (match dtb_u_u1329 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1334) -> (let dtb_u_u1335 = ((Loader_dModules.v_normalizeImports dtb_u_u1334) dtb_u_u1271) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1275) dtb_u_u1334) dtb_u_u1335) dtb_u_u1300) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1337) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1251)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1337) dtb_u_u1334); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1251)) dtb_u_u1252); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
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

# 1316 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1262 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1268 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1267) in (let dtb_u_u1269 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1267) in (let dtb_u_u1270 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1271 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1272 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1273 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1274 = (dtb_u_u1268).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1275 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1276 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1275 } in (match (((v_checkEntryHeader (fun (dtb_u_u1277 : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1275) dtb_u_u1270) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278) -> (let dtb_u_u1280 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1278)) in dtb_u_u1280)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1282) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1271) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283) -> (let dtb_u_u1285 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1283)) in dtb_u_u1285)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1287) -> (let dtb_u_u1295 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1275) dtb_u_u1271) _u_ueffTok) in (match dtb_u_u1295 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296) -> (let dtb_u_u1298 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1296)) in dtb_u_u1298)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1300) -> (if (dtb_u_u1275 = "") then (let dtb_u_u1308 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1310 = (match dtb_u_u1308 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1312))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1313) -> (let dtb_u_u1314 = ((Loader_dModules.v_normalizeImports dtb_u_u1313) dtb_u_u1271) in (match (v_withSelectors dtb_u_u1274) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1315))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1316) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1316; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1314; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1300; Loader_dModules.f_Project_projectModules = dtb_u_u1313; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1272; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1273; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1310)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1275) preloaded) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1319 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1317)) in dtb_u_u1319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1321) -> (let dtb_u_u1329 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1276) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1321, preloaded))) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1275, Vuna_dCore.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1271) ((B_dData_dList.v_append dtb_u_u1300) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1331 = (match dtb_u_u1329 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1333))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1334) -> (let dtb_u_u1335 = ((Loader_dModules.v_normalizeImports dtb_u_u1334) dtb_u_u1271) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1275) dtb_u_u1334) dtb_u_u1335) dtb_u_u1300) dtb_u_u1268) dtb_u_u1269) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1337) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1337) dtb_u_u1334); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1275; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1269 })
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

# 1394 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw = (fun (dtb_u_u1338 : string) (dtb_u_u1341 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1342 : bool) (dtb_u_u1343 : string) (dtb_u_u1344 : string) (dtb_u_u1345 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1343) then (((((v_loadProjectSourceWithPreloadedGo dtb_u_u1338) dtb_u_u1341) dtb_u_u1343) dtb_u_u1344) dtb_u_u1345) else (Obj.repr ((fun (dtb_u_u1350 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1353 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1338) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1343) dtb_u_u1344) dtb_u_u1350) in (match dtb_u_u1353 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354) -> (let dtb_u_u1356 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354)) in dtb_u_u1356)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1358) -> (let dtb_u_u1359 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1358) in (let dtb_u_u1360 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1358) in (let dtb_u_u1361 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1362 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1363 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1364 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1365 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1366 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1367 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1368 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1369 = (v_rootSetFor dtb_u_u1341) in (let dtb_u_u1370 = dtb_u_u1361 in (match dtb_u_u1370 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1371) -> (match dtb_u_u1371 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1372; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1373; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1374; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1375; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1376; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1377; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1378 } -> (let dtb_u_u1379 = ((v_namespaceImportsOf dtb_u_u1362) dtb_u_u1367) in (match ((Loader_dModules.v_validateImports dtb_u_u1372) dtb_u_u1379) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380) -> (let dtb_u_u1382 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380)) in dtb_u_u1382)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1384) -> (let dtb_u_u1390 = Obj.obj ((if dtb_u_u1342 then (((((v_implicitImports dtb_u_u1338) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1341)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341)) dtb_u_u1372) dtb_u_u1379) else (let dtb_u_u1393 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1394 : Vuna_dCore.t_EffUnit) -> dtb_u_u1393)))))) in (let dtb_u_u1395 = (dtb_u_u1390 dtb_u_u1350) in (match dtb_u_u1395 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396) -> (let dtb_u_u1398 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396)) in dtb_u_u1398)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1400) -> (let dtb_u_u1408 = (((((((((v_loadAllCore_u_udirect dtb_u_u1338) v_loaderFuel) dtb_u_u1369) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341)) ((v_allowSelfAppOf dtb_u_u1341) dtb_u_u1343)) dtb_u_u1345) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1379) ((B_dData_dList.v_append dtb_u_u1400) (((v_preloadedImports (v_rootExportsOf dtb_u_u1341)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341)) dtb_u_u1345)))) dtb_u_u1350) in (match dtb_u_u1408 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409) -> (let dtb_u_u1411 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409)) in dtb_u_u1411)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1413) -> (let dtb_u_u1414 = ((Loader_dModules.v_normalizeImports dtb_u_u1413) dtb_u_u1379) in (match (v_withSelectors dtb_u_u1365) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415) -> (let dtb_u_u1417 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415)) in dtb_u_u1417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1419) -> (match (((((((v_computeExports dtb_u_u1413) dtb_u_u1372) dtb_u_u1361) dtb_u_u1414) dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420) -> (let dtb_u_u1422 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420)) in dtb_u_u1422)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1424) -> (let dtb_u_u1425 = dtb_u_u1363 in (let dtb_u_u1427 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1341)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1400; Loader_dModules.f_Project_projectModules = (Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1372; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1414; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1400; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1419; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1424; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1425; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1364; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1414) ((B_dData_dList.v_append dtb_u_u1374) dtb_u_u1367)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1372) dtb_u_u1368); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1424); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1360; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1419) }, dtb_u_u1413)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1341); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1427))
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

# 1394 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloadedRaw_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (injectPrelude : bool) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1353 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1353 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354) -> (let dtb_u_u1356 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1354)) in dtb_u_u1356)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1358) -> (let dtb_u_u1359 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1358) in (let dtb_u_u1360 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1358) in (let dtb_u_u1361 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1362 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1363 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1364 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1365 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1366 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1367 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1368 = (dtb_u_u1359).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1369 = (v_rootSetFor ctx) in (let dtb_u_u1370 = dtb_u_u1361 in (match dtb_u_u1370 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1371) -> (match dtb_u_u1371 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1372; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1373; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1374; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1375; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1376; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1377; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1378 } -> (let dtb_u_u1379 = ((v_namespaceImportsOf dtb_u_u1362) dtb_u_u1367) in (match ((Loader_dModules.v_validateImports dtb_u_u1372) dtb_u_u1379) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380) -> (let dtb_u_u1382 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1380)) in dtb_u_u1382)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1384) -> (let dtb_u_u1390 = Obj.obj ((if injectPrelude then (((((v_implicitImports nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1372) dtb_u_u1379) else (let dtb_u_u1393 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u1394 : Vuna_dCore.t_EffUnit) -> dtb_u_u1393)))))) in (let dtb_u_u1395 = (dtb_u_u1390 _u_ueffTok) in (match dtb_u_u1395 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396) -> (let dtb_u_u1398 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1396)) in dtb_u_u1398)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1400) -> (let dtb_u_u1408 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1369) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) label)) preloaded) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1379) ((B_dData_dList.v_append dtb_u_u1400) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1408 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409) -> (let dtb_u_u1411 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1409)) in dtb_u_u1411)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1413) -> (let dtb_u_u1414 = ((Loader_dModules.v_normalizeImports dtb_u_u1413) dtb_u_u1379) in (match (v_withSelectors dtb_u_u1365) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415) -> (let dtb_u_u1417 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1415)) in dtb_u_u1417)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1419) -> (match (((((((v_computeExports dtb_u_u1413) dtb_u_u1372) dtb_u_u1361) dtb_u_u1414) dtb_u_u1365) dtb_u_u1366) dtb_u_u1367) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420) -> (let dtb_u_u1422 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1420)) in dtb_u_u1422)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1424) -> (let dtb_u_u1425 = dtb_u_u1363 in (let dtb_u_u1427 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1400; Loader_dModules.f_Project_projectModules = (Vuna_dCore.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1372; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1414; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1400; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1419; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1424; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1425; Loader_dModules.f_Module_moduleMacrosOf = dtb_u_u1364; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1414) ((B_dData_dList.v_append dtb_u_u1374) dtb_u_u1367)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1372) dtb_u_u1368); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1424); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1360; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1419) }, dtb_u_u1413)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1427))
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

# 889 "Vuna/Compiler/Loader/Load.vuna"
let v_injectOne = (fun (dtb_u_u1429 : string) (dtb_u_u1432 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1433 : string) (dtb_u_u1434 : string) (dtb_u_u1435 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (if (if (Vuna_dCore.v_not (Builtin.v_isBuiltinModule dtb_u_u1433)) then ((B_dData_dList.v_memName dtb_u_u1433) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) dtb_u_u1435)) else false) then (let dtb_u_u1437 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1435)) in (Obj.repr ((fun (dtb_u_u1438 : Vuna_dCore.t_EffUnit) -> dtb_u_u1437)))) else (Obj.repr ((fun (dtb_u_u1443 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1444 = Obj.obj ((if (Builtin.v_isBuiltinModule dtb_u_u1433) then (let dtb_u_u1447 = false in (Obj.repr ((fun (dtb_u_u1448 : Vuna_dCore.t_EffUnit) -> dtb_u_u1447)))) else (((v_builtinFileExists dtb_u_u1429) dtb_u_u1432) dtb_u_u1433))) in (let dtb_u_u1449 = (dtb_u_u1444 dtb_u_u1443) in (if dtb_u_u1449 then (let dtb_u_u1451 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1435)) in dtb_u_u1451) else (let dtb_u_u1460 = (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect dtb_u_u1429) dtb_u_u1432) false) (String.concat "" ["@builtin/"; dtb_u_u1433; ".vuna"])) dtb_u_u1434) dtb_u_u1435) dtb_u_u1443) in (match dtb_u_u1460 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1461) -> (let dtb_u_u1463 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1461)) in dtb_u_u1463)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1465) -> (match ((Loader_dModules.v_findModule (dtb_u_u1465).Loader_dModules.f_Project_projectModules) dtb_u_u1433) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1467 = (Base_dDiagnostic.v_icInternal ("builtin module not found: " ^ dtb_u_u1433)) in dtb_u_u1467)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1469) -> (let dtb_u_u1470 = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) dtb_u_u1435) in (let dtb_u_u1471 = ((B_dData_dList.v_filter (fun (dtb_u_u1476 : Loader_dModules.t_Module) -> (if (Vuna_dCore.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb_u_u1476)) dtb_u_u1470)) then ((Loader_dModules.v_moduleNameOf dtb_u_u1476) <> dtb_u_u1433) else false))) (dtb_u_u1465).Loader_dModules.f_Project_projectModules) in (let dtb_u_u1473 = (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (dtb_u_u1475 : Loader_dModules.t_Module) -> ((Loader_dModules.v_moduleNameOf dtb_u_u1475) <> dtb_u_u1433))) dtb_u_u1435)) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1469, dtb_u_u1471))))) in dtb_u_u1473)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))

# 889 "Vuna/Compiler/Loader/Load.vuna"
let v_injectOne_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (name : string) (source : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (if (if (Vuna_dCore.v_not (Builtin.v_isBuiltinModule name)) then ((B_dData_dList.v_memName name) ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) preloaded)) else false) then (let dtb_u_u1437 = (Base_dDiagnostic.C_Check_OkC (preloaded)) in dtb_u_u1437) else (let dtb_u_u1444 = Obj.obj ((if (Builtin.v_isBuiltinModule name) then (let dtb_u_u1447 = false in (Obj.repr ((fun (dtb_u_u1448 : Vuna_dCore.t_EffUnit) -> dtb_u_u1447)))) else (((v_builtinFileExists nFs) ctx) name))) in (let dtb_u_u1449 = (dtb_u_u1444 _u_ueffTok) in (if dtb_u_u1449 then (let dtb_u_u1451 = (Base_dDiagnostic.C_Check_OkC (preloaded)) in dtb_u_u1451) else (let dtb_u_u1460 = (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) false) (String.concat "" ["@builtin/"; name; ".vuna"])) source) preloaded) _u_ueffTok) in (match dtb_u_u1460 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1461) -> (let dtb_u_u1463 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1461)) in dtb_u_u1463)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1465) -> (match ((Loader_dModules.v_findModule (dtb_u_u1465).Loader_dModules.f_Project_projectModules) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u1467 = (Base_dDiagnostic.v_icInternal ("builtin module not found: " ^ name)) in dtb_u_u1467)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1469) -> (let dtb_u_u1470 = ((B_dData_dList.v_map Loader_dModules.v_moduleNameOf) preloaded) in (let dtb_u_u1471 = ((B_dData_dList.v_filter (fun (dtb_u_u1476 : Loader_dModules.t_Module) -> (if (Vuna_dCore.v_not ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb_u_u1476)) dtb_u_u1470)) then ((Loader_dModules.v_moduleNameOf dtb_u_u1476) <> name) else false))) (dtb_u_u1465).Loader_dModules.f_Project_projectModules) in (let dtb_u_u1473 = (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_filter (fun (dtb_u_u1475 : Loader_dModules.t_Module) -> ((Loader_dModules.v_moduleNameOf dtb_u_u1475) <> name))) preloaded)) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1469, dtb_u_u1471))))) in dtb_u_u1473)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))

# 864 "Vuna/Compiler/Loader/Load.vuna"
let rec v_injectChain = (fun dtb_u_u1477 (dtb_u_u1480 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u1481 : Frontend_dPackages_dPkg.t_PackageContext) -> (match dtb_u_u1480 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u1482, dtb_u_u1483) -> (fun (dtb_u_u1484 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1489 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1492 = ((((((v_injectOne_u_udirect dtb_u_u1477) dtb_u_u1481) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1482)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u1482)) dtb_u_u1484) dtb_u_u1489) in (match dtb_u_u1492 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493) -> (let dtb_u_u1495 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1493)) in dtb_u_u1495)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1497) -> (((((v_injectChain_u_udirect dtb_u_u1477) dtb_u_u1483) dtb_u_u1481) dtb_u_u1497) dtb_u_u1489)
  | _ -> failwith "DT: impossible branch"
))))))
  | Vuna_dCore.C_List_Nil -> (fun (dtb_u_u1498 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let dtb_u_u1500 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1498)) in (Obj.repr ((fun (dtb_u_u1501 : Vuna_dCore.t_EffUnit) -> dtb_u_u1500)))))
  | _ -> failwith "DT: impossible branch"
))
# 864 "Vuna/Compiler/Loader/Load.vuna"
and v_injectChain_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueta3 _u_ueffTok -> ((Obj.magic ((((v_injectChain _u_ueta0) _u_ueta1) _u_ueta2) _u_ueta3)) _u_ueffTok))

# 859 "Vuna/Compiler/Loader/Load.vuna"
let v_injectBuiltinModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) -> ((((v_injectChain nFs) Builtin.v_builtinModuleSources) (v_builtinContext ctx)) preloaded))

# 859 "Vuna/Compiler/Loader/Load.vuna"
let v_injectBuiltinModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (((((v_injectChain_u_udirect nFs) Builtin.v_builtinModuleSources) (v_builtinContext ctx)) preloaded) _u_ueffTok))

# 788 "Vuna/Compiler/Loader/Load.vuna"
let v_loadAll = (fun (dtb_u_u1507 : string) (dtb_u_u1510 : int) (dtb_u_u1511 : t_RootSet) (dtb_u_u1512 : string) (dtb_u_u1513 : bool) (dtb_u_u1514 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u1515 : string Vuna_dCore.t_List) (dtb_u_u1516 : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1521 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1524 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1507) (Frontend_dPackages_dPkg.v_contextForBuiltin (dtb_u_u1511).f_RootSet_rootsEntry)) dtb_u_u1514) dtb_u_u1521) in (match dtb_u_u1524 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1525) -> (let dtb_u_u1527 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1525)) in dtb_u_u1527)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1529) -> (((((((((v_loadAllCore_u_udirect dtb_u_u1507) dtb_u_u1510) dtb_u_u1511) dtb_u_u1512) dtb_u_u1513) dtb_u_u1529) dtb_u_u1515) dtb_u_u1516) dtb_u_u1521)
  | _ -> failwith "DT: impossible branch"
))))))

# 788 "Vuna/Compiler/Loader/Load.vuna"
let v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (stack : string Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1524 = ((((v_injectBuiltinModules_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextForBuiltin (rset).f_RootSet_rootsEntry)) modules) _u_ueffTok) in (match dtb_u_u1524 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1525) -> (let dtb_u_u1527 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1525)) in dtb_u_u1527)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1529) -> (((((((((v_loadAllCore_u_udirect nFs) fuel) rset) importerPkg) allowApp) dtb_u_u1529) stack) imports) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1129 "Vuna/Compiler/Loader/Load.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1530 : string) (dtb_u_u1533 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1534 : t_RootSet) (dtb_u_u1535 : string) (dtb_u_u1536 : bool) (dtb_u_u1537 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u1538 : Frontend_dAst.t_Import Vuna_dCore.t_List) (dtb_u_u1539 : Frontend_dAst.t_Import Vuna_dCore.t_List) (dtb_u_u1540 : bool) -> (Obj.repr ((fun (dtb_u_u1545 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1548 = (((((((((v_loadAll_u_udirect dtb_u_u1530) v_loaderFuel) dtb_u_u1534) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1533)) dtb_u_u1536) dtb_u_u1537) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1538) ((B_dData_dList.v_append dtb_u_u1539) (((v_preloadedImports (v_rootExportsOf dtb_u_u1533)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1533)) dtb_u_u1537)))) dtb_u_u1545) in (match dtb_u_u1548 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1549) -> (let dtb_u_u1551 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1549)) in dtb_u_u1551)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1553) -> (if dtb_u_u1540 then (((((((((v_loadAllCore_u_udirect dtb_u_u1530) v_loaderFuel) dtb_u_u1534) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1533)) false) dtb_u_u1553) Vuna_dCore.C_List_Nil) ((v_packageExportRoots dtb_u_u1533) dtb_u_u1535)) dtb_u_u1545) else (let dtb_u_u1555 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1553)) in dtb_u_u1555))
  | _ -> failwith "DT: impossible branch"
))))))

# 1129 "Vuna/Compiler/Loader/Load.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (implicit : Frontend_dAst.t_Import Vuna_dCore.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1548 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1548 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1549) -> (let dtb_u_u1551 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1549)) in dtb_u_u1551)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1553) -> (if includeExports then (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1553) Vuna_dCore.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1555 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1553)) in dtb_u_u1555))
  | _ -> failwith "DT: impossible branch"
)))

# 1200 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectFromEntrySource = (fun (dtb_u_u1557 : string) (dtb_u_u1560 : bool) (dtb_u_u1561 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1562 : string) (dtb_u_u1563 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1568 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1571 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1557) dtb_u_u1562) dtb_u_u1568) in (if dtb_u_u1571 then (let dtb_u_u1579 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1557) dtb_u_u1562) dtb_u_u1568) in (let dtb_u_u1587 = ((((v_parseFileWithPath_u_udirect dtb_u_u1557) dtb_u_u1562) dtb_u_u1579) dtb_u_u1568) in (match dtb_u_u1587 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1588) -> (let dtb_u_u1590 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1588)) in dtb_u_u1590)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1592) -> (let dtb_u_u1593 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1592) in (let dtb_u_u1594 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1592) in (let dtb_u_u1595 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1596 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1597 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1598 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1599 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1600 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1562) in (let dtb_u_u1601 = { (v_rootSetFor dtb_u_u1561) with f_RootSet_rsEntryModule = dtb_u_u1600 } in (match (((v_checkEntryHeader (fun (dtb_u_u1602 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1602)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (dtb_u_u1562))) dtb_u_u1562)))) dtb_u_u1600) dtb_u_u1595) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1603) -> (let dtb_u_u1605 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1603)) in dtb_u_u1605)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1607) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1596) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1608) -> (let dtb_u_u1610 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1608)) in dtb_u_u1610)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1612) -> (let dtb_u_u1620 = ((((((v_implicitImports_u_udirect dtb_u_u1557) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1561)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) dtb_u_u1600) dtb_u_u1596) dtb_u_u1568) in (match dtb_u_u1620 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1621) -> (let dtb_u_u1623 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1621)) in dtb_u_u1623)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1625) -> (if (dtb_u_u1600 = "") then (let dtb_u_u1633 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1557) dtb_u_u1561) dtb_u_u1601) dtb_u_u1562) ((v_allowSelfAppOf dtb_u_u1561) dtb_u_u1562)) dtb_u_u1563) dtb_u_u1596) dtb_u_u1625) dtb_u_u1560) dtb_u_u1568) in (let dtb_u_u1635 = (match dtb_u_u1633 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1638) -> (let dtb_u_u1639 = ((Loader_dModules.v_normalizeImports dtb_u_u1638) dtb_u_u1596) in (match (v_withSelectors dtb_u_u1599) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1640) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1640))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1641) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1561)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1641; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1639; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1625; Loader_dModules.f_Project_projectModules = dtb_u_u1638; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1597; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1598; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) dtb_u_u1562); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1600; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1594 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1635)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) dtb_u_u1600) dtb_u_u1563) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) dtb_u_u1593) dtb_u_u1594) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1642) -> (let dtb_u_u1644 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1642)) in dtb_u_u1644)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1646) -> (let dtb_u_u1654 = (((((((((v_loadAllCore_u_udirect dtb_u_u1557) v_loaderFuel) dtb_u_u1601) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) ((v_allowSelfAppOf dtb_u_u1561) dtb_u_u1562)) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1646, dtb_u_u1563))) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1600, Vuna_dCore.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1596) ((B_dData_dList.v_append dtb_u_u1625) (((v_preloadedImports (v_rootExportsOf dtb_u_u1561)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) dtb_u_u1563)))) dtb_u_u1568) in (match dtb_u_u1654 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1655) -> (let dtb_u_u1657 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1655)) in dtb_u_u1657)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1659) -> (let dtb_u_u1665 = Obj.obj ((if dtb_u_u1560 then ((((((((v_loadAllCore dtb_u_u1557) v_loaderFuel) dtb_u_u1601) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) false) dtb_u_u1659) Vuna_dCore.C_List_Nil) ((v_packageExportRoots dtb_u_u1561) dtb_u_u1562)) else (let dtb_u_u1668 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1659)) in (Obj.repr ((fun (dtb_u_u1669 : Vuna_dCore.t_EffUnit) -> dtb_u_u1668)))))) in (let dtb_u_u1670 = (dtb_u_u1665 dtb_u_u1568) in (match dtb_u_u1670 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1671) -> (let dtb_u_u1673 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1671)) in dtb_u_u1673)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1675) -> (let dtb_u_u1676 = ((Loader_dModules.v_normalizeImports dtb_u_u1675) dtb_u_u1596) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) dtb_u_u1600) dtb_u_u1675) dtb_u_u1676) dtb_u_u1625) dtb_u_u1593) dtb_u_u1594) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677) -> (let dtb_u_u1679 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677)) in dtb_u_u1679)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1681) -> (let dtb_u_u1683 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1561)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1681) dtb_u_u1675); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1561)) dtb_u_u1562); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1600; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1594 }) in dtb_u_u1683)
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
))) else (let dtb_u_u1686 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (dtb_u_u1562))) dtb_u_u1562) in dtb_u_u1686)))))))

# 1200 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectFromEntrySource_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1571 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1571 then (let dtb_u_u1579 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1587 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1579) _u_ueffTok) in (match dtb_u_u1587 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1588) -> (let dtb_u_u1590 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1588)) in dtb_u_u1590)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1592) -> (let dtb_u_u1593 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1592) in (let dtb_u_u1594 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1592) in (let dtb_u_u1595 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1596 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1597 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1598 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileMacros in (let dtb_u_u1599 = (dtb_u_u1593).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1600 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1601 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1600 } in (match (((v_checkEntryHeader (fun (dtb_u_u1602 : Base_dLoc.t_Span) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan dtb_u_u1602)) ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1600) dtb_u_u1595) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1603) -> (let dtb_u_u1605 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1603)) in dtb_u_u1605)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1607) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1596) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1608) -> (let dtb_u_u1610 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1608)) in dtb_u_u1610)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1612) -> (let dtb_u_u1620 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1600) dtb_u_u1596) _u_ueffTok) in (match dtb_u_u1620 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1621) -> (let dtb_u_u1623 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1621)) in dtb_u_u1623)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1625) -> (if (dtb_u_u1600 = "") then (let dtb_u_u1633 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1601) entry) ((v_allowSelfAppOf ctx) entry)) preloaded) dtb_u_u1596) dtb_u_u1625) includeExports) _u_ueffTok) in (let dtb_u_u1635 = (match dtb_u_u1633 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1637))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1638) -> (let dtb_u_u1639 = ((Loader_dModules.v_normalizeImports dtb_u_u1638) dtb_u_u1596) in (match (v_withSelectors dtb_u_u1599) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1640) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1640))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1641) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1641; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1639; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1625; Loader_dModules.f_Project_projectModules = dtb_u_u1638; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1597; Loader_dModules.f_Project_projectEntryMacros = dtb_u_u1598; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1600; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1594 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1635)) else (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1600) preloaded) Vuna_dCore.C_List_Nil) Vuna_dCore.C_List_Nil) dtb_u_u1593) dtb_u_u1594) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1642) -> (let dtb_u_u1644 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1642)) in dtb_u_u1644)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1646) -> (let dtb_u_u1654 = (((((((((v_loadAllCore_u_udirect nFs) v_loaderFuel) dtb_u_u1601) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) ((v_allowSelfAppOf ctx) entry)) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1646, preloaded))) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u1600, Vuna_dCore.C_List_Nil))) ((B_dData_dList.v_append dtb_u_u1596) ((B_dData_dList.v_append dtb_u_u1625) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1654 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1655) -> (let dtb_u_u1657 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1655)) in dtb_u_u1657)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1659) -> (let dtb_u_u1665 = Obj.obj ((if includeExports then ((((((((v_loadAllCore nFs) v_loaderFuel) dtb_u_u1601) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1659) Vuna_dCore.C_List_Nil) ((v_packageExportRoots ctx) entry)) else (let dtb_u_u1668 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u1659)) in (Obj.repr ((fun (dtb_u_u1669 : Vuna_dCore.t_EffUnit) -> dtb_u_u1668)))))) in (let dtb_u_u1670 = (dtb_u_u1665 _u_ueffTok) in (match dtb_u_u1670 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1671) -> (let dtb_u_u1673 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1671)) in dtb_u_u1673)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1675) -> (let dtb_u_u1676 = ((Loader_dModules.v_normalizeImports dtb_u_u1675) dtb_u_u1596) in (match (((((((v_entryModuleOfSource (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1600) dtb_u_u1675) dtb_u_u1676) dtb_u_u1625) dtb_u_u1593) dtb_u_u1594) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677) -> (let dtb_u_u1679 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1677)) in dtb_u_u1679)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1681) -> (let dtb_u_u1683 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = ((v_replaceModule dtb_u_u1681) dtb_u_u1675); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1600; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1594 }) in dtb_u_u1683)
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
))) else (let dtb_u_u1686 = ((Base_dErrorCatalog_dLoad.v_ldErr1 (Base_dErrorCatalog_dLoad.C_LdError_EntryFileNotFound (entry))) entry) in dtb_u_u1686))))

# 1188 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let entryModule = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (entryModule = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) entryModule)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__651) -> (if ((Loader_dModules.v_modulePackageOf dtb__651) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then ((((((v_loadCleanEntryProject nFs) includeExports) ctx) entry) preloaded) dtb__651) else (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_loadProjectFromEntrySource nFs) includeExports) ctx) entry) preloaded)
  | _ -> failwith "DT: impossible branch"
)))

# 1188 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedModeGo_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1695 = (Loader_dModules.v_entryModuleOfPath entry) in (match (if (dtb_u_u1695 = "") then B_dData_dMaybe.C_Maybe_Nothing else ((Loader_dModules.v_findModule preloaded) dtb_u_u1695)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1696) -> (if ((Loader_dModules.v_modulePackageOf dtb_u_u1696) = (Frontend_dPackages_dPkg.v_contextPackageName ctx)) then (((((((v_loadCleanEntryProject_u_udirect nFs) includeExports) ctx) entry) preloaded) dtb_u_u1696) _u_ueffTok) else ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectFromEntrySource_u_udirect nFs) includeExports) ctx) entry) preloaded) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1179 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode = (fun (dtb_u_u1697 : string) (dtb_u_u1700 : bool) (dtb_u_u1701 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1702 : string) (dtb_u_u1703 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1708 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1711 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1697) dtb_u_u1701) dtb_u_u1703) dtb_u_u1708) in (match dtb_u_u1711 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1712) -> (let dtb_u_u1714 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1712)) in dtb_u_u1714)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1716) -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect dtb_u_u1697) dtb_u_u1700) dtb_u_u1701) dtb_u_u1702) dtb_u_u1716) dtb_u_u1708)
  | _ -> failwith "DT: impossible branch"
))))))

# 1179 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1711 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1711 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1712) -> (let dtb_u_u1714 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1712)) in dtb_u_u1714)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1716) -> ((((((v_loadProjectWithPreloadedModeGo_u_udirect nFs) includeExports) ctx) entry) dtb_u_u1716) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1149 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1149 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 1035 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) Vuna_dCore.C_List_Nil))

# 1035 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) Vuna_dCore.C_List_Nil) _u_ueffTok))

# 1153 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1153 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1280 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo = (fun (dtb_u_u1734 : string) (dtb_u_u1737 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1738 : string Vuna_dCore.t_List) (dtb_u_u1739 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (let dtb_u_u1740 = ((B_dData_dList.v_map (fun (dtb_u_u1755 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1755; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1738) in (let dtb_u_u1741 = (v_rootSetFor dtb_u_u1737) in (Obj.repr ((fun (dtb_u_u1746 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1749 = (((((((((v_loadAll_u_udirect dtb_u_u1734) v_loaderFuel) dtb_u_u1741) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1737)) (Frontend_dPackages_dPkg.v_contextIsTest dtb_u_u1737)) dtb_u_u1739) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1740) (((v_preloadedImports (v_rootExportsOf dtb_u_u1737)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1737)) dtb_u_u1739))) dtb_u_u1746) in (let dtb_u_u1751 = (match dtb_u_u1749 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1753) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1753))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1754) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1737)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1754; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1737); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1737); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1751))))))))

# 1280 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloadedGo_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Vuna_dCore.t_List) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1740 = ((B_dData_dList.v_map (fun (dtb_u_u1755 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1755; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1741 = (v_rootSetFor ctx) in (let dtb_u_u1749 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1741) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Frontend_dPackages_dPkg.v_contextIsTest ctx)) preloaded) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1740) (((v_preloadedImports (v_rootExportsOf ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1751 = (match dtb_u_u1749 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1753) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1753))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1754) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1754; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryMacros = Vuna_dCore.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1751)))))

# 1271 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1756 : string) (dtb_u_u1759 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1760 : string Vuna_dCore.t_List) (dtb_u_u1761 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1766 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1769 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1756) dtb_u_u1759) dtb_u_u1761) dtb_u_u1766) in (match dtb_u_u1769 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1770) -> (let dtb_u_u1772 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1770)) in dtb_u_u1772)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1774) -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect dtb_u_u1756) dtb_u_u1759) dtb_u_u1760) dtb_u_u1774) dtb_u_u1766)
  | _ -> failwith "DT: impossible branch"
))))))

# 1271 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Vuna_dCore.t_List) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1769 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1769 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1770) -> (let dtb_u_u1772 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1770)) in dtb_u_u1772)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1774) -> (((((v_loadProjectModulesWithPreloadedGo_u_udirect nFs) ctx) names) dtb_u_u1774) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1268 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Vuna_dCore.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) Vuna_dCore.C_List_Nil))

# 1268 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string Vuna_dCore.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) Vuna_dCore.C_List_Nil) _u_ueffTok))

# 1307 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1780 : string) (dtb_u_u1783 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1784 : string) (dtb_u_u1785 : string) (dtb_u_u1786 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1791 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1794 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1780) dtb_u_u1783) dtb_u_u1786) dtb_u_u1791) in (match dtb_u_u1794 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1795) -> (let dtb_u_u1797 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1795)) in dtb_u_u1797)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1799) -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect dtb_u_u1780) dtb_u_u1783) dtb_u_u1784) dtb_u_u1785) dtb_u_u1799) dtb_u_u1791)
  | _ -> failwith "DT: impossible branch"
))))))

# 1307 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1794 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1794 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1795) -> (let dtb_u_u1797 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1795)) in dtb_u_u1797)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1799) -> ((((((v_loadProjectSourceWithPreloadedGo_u_udirect nFs) ctx) label) source) dtb_u_u1799) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1303 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) Vuna_dCore.C_List_Nil))

# 1303 "Vuna/Compiler/Loader/Load.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) Vuna_dCore.C_List_Nil) _u_ueffTok))

# 1385 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1806 : string) (dtb_u_u1809 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1810 : string) (dtb_u_u1811 : string) (dtb_u_u1812 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (Obj.repr ((fun (dtb_u_u1817 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1820 = ((((v_injectBuiltinModules_u_udirect dtb_u_u1806) dtb_u_u1809) dtb_u_u1812) dtb_u_u1817) in (match dtb_u_u1820 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1821) -> (let dtb_u_u1823 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1821)) in dtb_u_u1823)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1825) -> (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect dtb_u_u1806) dtb_u_u1809) true) dtb_u_u1810) dtb_u_u1811) dtb_u_u1825) dtb_u_u1817)
  | _ -> failwith "DT: impossible branch"
))))))

# 1385 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module Vuna_dCore.t_List) _u_ueffTok -> (let dtb_u_u1820 = ((((v_injectBuiltinModules_u_udirect nFs) ctx) preloaded) _u_ueffTok) in (match dtb_u_u1820 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1821) -> (let dtb_u_u1823 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1821)) in dtb_u_u1823)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1825) -> (((((((v_loadModuleSourceWithPreloadedRaw_u_udirect nFs) ctx) true) label) source) dtb_u_u1825) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1381 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) Vuna_dCore.C_List_Nil))

# 1381 "Vuna/Compiler/Loader/Load.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) Vuna_dCore.C_List_Nil) _u_ueffTok))

# 1469 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1832 : string) (dtb_u_u1835 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1836 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u1837 : string) (dtb_u_u1838 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1838 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1839; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1840; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1841; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1842; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1843; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1844; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1845; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1846 } -> (let dtb_u_u1847 = ((v_namespaceImportsOf dtb_u_u1840) dtb_u_u1845) in (let dtb_u_u1848 = (let dtb_u_u1883 = dtb_u_u1839 in (match dtb_u_u1883 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1884) -> (match dtb_u_u1884 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1885; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1886; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1887; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1888; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1889; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1890; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1891 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1885; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1885 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1837; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1849 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1848) in (let dtb_u_u1850 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1848) in (let dtb_u_u1851 = (v_rootSetFor dtb_u_u1835) in (match ((Loader_dModules.v_validateImports dtb_u_u1849) dtb_u_u1847) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1852) -> (let dtb_u_u1854 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1852)) in (Obj.repr ((fun (dtb_u_u1855 : Vuna_dCore.t_EffUnit) -> dtb_u_u1854))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1856) -> (Obj.repr ((fun (dtb_u_u1861 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1864 = ((((((v_implicitImports_u_udirect dtb_u_u1832) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1835)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1835)) dtb_u_u1850) dtb_u_u1847) dtb_u_u1861) in (match dtb_u_u1864 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1865) -> (let dtb_u_u1867 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1865)) in dtb_u_u1867)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1869) -> (let dtb_u_u1877 = (((((((((v_loadAll_u_udirect dtb_u_u1832) v_loaderFuel) dtb_u_u1851) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1835)) ((v_allowSelfAppOf dtb_u_u1835) dtb_u_u1837)) dtb_u_u1836) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1847) dtb_u_u1869)) dtb_u_u1861) in (let dtb_u_u1879 = (match dtb_u_u1877 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1881) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1881))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1882) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1882; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1882) ((B_dData_dList.v_append dtb_u_u1847) dtb_u_u1869)) dtb_u_u1841) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1879))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1469 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1839; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1840; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1841; Frontend_dAst.f_SourceFile_sourceFileMacros = dtb_u_u1842; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1843; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1844; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1845; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1846 } -> (let dtb_u_u1847 = ((v_namespaceImportsOf dtb_u_u1840) dtb_u_u1845) in (let dtb_u_u1848 = (let dtb_u_u1883 = dtb_u_u1839 in (match dtb_u_u1883 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1884) -> (match dtb_u_u1884 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1885; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1886; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1887; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1888; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1889; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1890; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1891 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1885; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1885 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1849 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1848) in (let dtb_u_u1850 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1848) in (let dtb_u_u1851 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1849) dtb_u_u1847) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1852) -> (let dtb_u_u1854 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1852)) in dtb_u_u1854)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1856) -> (let dtb_u_u1864 = ((((((v_implicitImports_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1850) dtb_u_u1847) _u_ueffTok) in (match dtb_u_u1864 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1865) -> (let dtb_u_u1867 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1865)) in dtb_u_u1867)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1869) -> (let dtb_u_u1877 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1851) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) ((v_allowSelfAppOf mc0) mc2)) mc1) Vuna_dCore.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1847) dtb_u_u1869)) _u_ueffTok) in (let dtb_u_u1879 = (match dtb_u_u1877 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1881) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1881))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1882) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1882; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1882) ((B_dData_dList.v_append dtb_u_u1847) dtb_u_u1869)) dtb_u_u1841) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1879))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1457 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1892 : string) (dtb_u_u1895 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1896 : Loader_dModules.t_Module Vuna_dCore.t_List) (dtb_u_u1897 : string) (dtb_u_u1898 : string) -> (Obj.repr ((fun (dtb_u_u1903 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1906 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1892) Frontend_dParser_dState.C_ParseMode_PmTool) dtb_u_u1897) dtb_u_u1898) dtb_u_u1903) in (match dtb_u_u1906 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1907) -> (let dtb_u_u1909 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1907)) in dtb_u_u1909)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1911) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1892) dtb_u_u1895) dtb_u_u1896) dtb_u_u1897) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1911)) dtb_u_u1903)
  | _ -> failwith "DT: impossible branch"
))))))

# 1457 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1906 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dState.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1906 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1907) -> (let dtb_u_u1909 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1907)) in dtb_u_u1909)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1911) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1911)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1499 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1912 : string) (dtb_u_u1915 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1916 : string) (dtb_u_u1917 : string) -> (Obj.repr ((fun (dtb_u_u1922 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u1925 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1912) dtb_u_u1915) Vuna_dCore.C_List_Nil) dtb_u_u1916) dtb_u_u1917) dtb_u_u1922) in (let dtb_u_u1927 = (match dtb_u_u1925 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1929) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1929))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1930) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1930)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1927))))))

# 1499 "Vuna/Compiler/Loader/Load.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1925 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) Vuna_dCore.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1927 = (match dtb_u_u1925 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u1929) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u1929))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u1930) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1930)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1927)))

# 1809 "Vuna/Compiler/Loader/Load.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiagnostic.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiagnostic.f_DiagEdit_editNewText = "" })

# 1732 "Vuna/Compiler/Loader/Load.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (Vuna_dCore.C_List__x58__x58_ ((v_importRemovalEdit imp), Vuna_dCore.C_List_Nil)) }) (((Base_dErrorCatalog_dUsage.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dErrorCatalog_dUsage.C_WarnError_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (Vuna_dCore.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, Vuna_dCore.C_Vec_Nil)))))

# 1830 "Vuna/Compiler/Loader/Load.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__706) -> (match dtb__706 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__707, dtb__708) -> (Vuna_dCore.C_List__x58__x58_ (dtb__707, Vuna_dCore.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__709) -> (Vuna_dCore.C_List__x58__x58_ (dtb__709, Vuna_dCore.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__710) -> (Vuna_dCore.C_List__x58__x58_ (dtb__710, Vuna_dCore.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__711, dtb__712) -> dtb__712
  | _ -> (Vuna_dCore.C_List__x58__x58_ (n, Vuna_dCore.C_List_Nil))
)
  | _ -> (Vuna_dCore.C_List__x58__x58_ (n, Vuna_dCore.C_List_Nil))
)))

# 1819 "Vuna/Compiler/Loader/Load.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1841 "Vuna/Compiler/Loader/Load.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1845 "Vuna/Compiler/Loader/Load.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__713, dtb__714) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (v_exportTargetOf dtb__713)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__714))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1705 "Vuna/Compiler/Loader/Load.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc5 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc6 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (mc7 : string Vuna_dCore.t_List) (mc8 : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (match mc8 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__715, dtb__716) -> ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__715))) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (let used = (if (if (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__715)) mc7) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__715)) then true else (((v_importProvidesDeclaredFixity mc6) mc1) dtb__715)) then true else ((v_moduleDeclaresInstance mc1) dtb__715)) then true else ((v_anyNameIn mc4) ((v_importMacroNames mc1) dtb__715))) then true else ((v_anyNameIn mc5) ((v_importPublicNames mc1) dtb__715))) in ((Base_dCheck.v_bind (((((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) dtb__716)) (fun (more : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((if used then more else (Vuna_dCore.C_List__x58__x58_ ((v_unusedImportDiag dtb__715), more))))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1872 "Vuna/Compiler/Loader/Load.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__717, dtb__718, dtb__719, dtb__720, dtb__721, dtb__722, dtb__723) -> dtb__720
  | Frontend_dAst.C_Decl_DData (dtb__724, dtb__725, dtb__726, dtb__727, dtb__728, dtb__729, dtb__730, dtb__731, dtb__732, dtb__733) -> dtb__728
  | _ -> Vuna_dCore.C_List_Nil
))

# 1877 "Vuna/Compiler/Loader/Load.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__734, dtb__735) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__736, dtb__737) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__738, dtb__739, dtb__740) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__741, dtb__742, dtb__743) -> ((mc0 mc1) dtb__741)
  | Frontend_dAst.C_Expr_EField (dtb__744, dtb__745, dtb__746) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__747, dtb__748, dtb__749, dtb__750) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__751, dtb__752, dtb__753) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__754, dtb__755, dtb__756, dtb__757) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__758, dtb__759, dtb__760, dtb__761, dtb__762, dtb__763) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__764, dtb__765, dtb__766) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__767, dtb__768, dtb__769) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__770, dtb__771) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__772, dtb__773) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__774, dtb__775) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__776, dtb__777) -> ((mc0 mc1) dtb__776)
  | _ -> failwith "DT: impossible branch"
))

# 1894 "Vuna/Compiler/Loader/Load.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__778, dtb__779, dtb__780) -> ((mc0 mc1) dtb__778)
  | Frontend_dAst.C_Pat_PStr (dtb__781, dtb__782) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__783, dtb__784) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__785, dtb__786, dtb__787) -> ((mc0 mc1) dtb__785)
  | Frontend_dAst.C_Pat_PWild (dtb__788) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__789, dtb__790, dtb__791) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__792, dtb__793) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1853 "Vuna/Compiler/Loader/Load.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1815 "Vuna/Compiler/Loader/Load.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) decls))

# 1860 "Vuna/Compiler/Loader/Load.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1865 "Vuna/Compiler/Loader/Load.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)) decls))

# 1669 "Vuna/Compiler/Loader/Load.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (sourceDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (sourceMacros : Frontend_dAst.t_MacroDecl Vuna_dCore.t_List) (macroCalls : string Vuna_dCore.t_List) (reexports : string Vuna_dCore.t_List) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) fixitySet))) sourceDecls) in (let macroCallSet = (B_dContainer_dHashMap.v_ofNames macroCalls) in (let macroBodySet = (B_dContainer_dHashMap.v_ofNames (Frontend_dMacroMap.v_macroBodyNamesOf sourceMacros)) in ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) macroCallSet) macroBodySet) decls) reexports) imports))))))))))))))

# 1644 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prep : t_MacroPrep) (entryModule : string) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module Vuna_dCore.t_List) (macroCalls : string Vuna_dCore.t_List) (declsR : Frontend_dAst.t_Decl Vuna_dCore.t_List Base_dDiagnostic.t_Check) -> ((Base_dCheck.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let macros = (match ((v_lookupModuleMacros (prep).f_MacroPrep_mpModules) (Loader_dModules.v_moduleNameOf m)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__794) -> dtb__794
  | B_dData_dMaybe.C_Maybe_Nothing -> (Loader_dModules.v_moduleMacrosOf m)
  | _ -> failwith "DT: impossible branch"
) in (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (Vuna_dCore.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dCompilerObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> { ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)) with Loader_dModules.f_Namespaces_nsEntryModule = (if ((Loader_dModules.v_moduleNameOf m) = entryModule) then entryModule else "") })) in ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleMacrosOf m)) macroCalls) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleMacrosOf = macros; Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns }))))))))))))))

# 1625 "Vuna/Compiler/Loader/Load.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string Vuna_dCore.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : t_MacroPrep) (mc4 : string) (mc5 : Loader_dModules.t_Module Vuna_dCore.t_List) -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__795, dtb__796) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__795)) mc1) then ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__795)) mc2)) mc3) mc4) dtb__796)) (fun (p2 : (Loader_dModules.t_Module Vuna_dCore.t_List, Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__795, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__795).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (Vuna_dCore.C_List__x58__x58_ (dtb__795, dtb__796))) dtb__795))) (Loader_dModules.v_moduleDeclsOf dtb__795))))) (fun (decls2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let name = (Loader_dModules.v_moduleNameOf dtb__795) in (let table = (match ((Loader_dMacro.v_tableForSite (mc3).f_MacroPrep_mpEnv) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__797) -> dtb__797
  | B_dData_dMaybe.C_Maybe_Nothing -> Loader_dMacro.v_emptyMacroTable
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCheck.v_bind ((((((((v_resolveModuleGo mc0) mc2) mc3) mc4) dtb__795) dtb__796) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (mc3).f_MacroPrep_mpEnv) name) table) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Loader_dModules.v_moduleNameOf dtb__795)) mc2)) mc3) mc4) dtb__796)) (fun (p2 : (Loader_dModules.t_Module Vuna_dCore.t_List, Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1531 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string Vuna_dCore.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__798; Loader_dModules.f_Project_projectEntryImports = dtb__799; Loader_dModules.f_Project_projectImplicitImports = dtb__800; Loader_dModules.f_Project_projectModules = dtb__801; Loader_dModules.f_Project_projectEntryPkg = dtb__802; Loader_dModules.f_Project_projectEntryFixities = dtb__803; Loader_dModules.f_Project_projectEntryMacros = dtb__804; Loader_dModules.f_Project_projectEntryName = dtb__805; Loader_dModules.f_Project_projectEntryModule = dtb__806; Loader_dModules.f_Project_projectEntryFacts = dtb__807 } -> (let keep = ((B_dData_dList.v_filter (fun (n : string) -> (Vuna_dCore.v_not (Builtin.v_isBuiltinModule n)))) mc1) in (let projectFixities = ((v_dedupeFixitiesOf dtb__801) dtb__803) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__801) ((B_dData_dList.v_append dtb__799) dtb__800)) dtb__803) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__801) in ((Base_dCheck.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.macros") (fun (_u : int) -> (((((((((((v_prepMacros mc0) tbl) dtb__801) dtb__798) dtb__799) dtb__800) dtb__803) dtb__807) dtb__805) dtb__806) dtb__804)))) (fun (prep : t_MacroPrep) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__807) entryVisible)) dtb__798)))) (fun (decls2 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((((Loader_dExpand.v_expandDecls (prep).f_MacroPrep_mpEnv) dtb__805) ((prep).f_MacroPrep_mpEnv).Loader_dMacro.f_MacroEnv_macroEnvEntry) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__801) dtb__802) dtb__806) ((B_dData_dList.v_append dtb__799) dtb__800)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCompilerObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((((v_unusedImportWarnings tbl) dtb__801) dtb__799) entryDecls) decls3) dtb__804) (Frontend_dMacroMap.v_macroCallNamesOfDecls decls2)) Vuna_dCore.C_List_Nil)))) (fun (entryWarns : Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((v_resolveModulesKeep mc0) keep) tbl) prep) dtb__806) dtb__801)) (fun (p2 : (Loader_dModules.t_Module Vuna_dCore.t_List, Base_dDiagnostic.t_Diagnostic Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) }))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1518 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) Vuna_dCore.C_List_Nil) project))

# 1522 "Vuna/Compiler/Loader/Load.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) Vuna_dCore.C_List_Nil) project))

# 750 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__808; f_RootSet_rootsDep = dtb__809; f_RootSet_rootsEntry = dtb__810; f_RootSet_rsEntryModule = dtb__811; f_RootSet_rsPackageName = dtb__812 } -> dtb__808
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__813; f_RootSet_rootsDep = dtb__814; f_RootSet_rootsEntry = dtb__815; f_RootSet_rsEntryModule = dtb__816; f_RootSet_rsPackageName = dtb__817 } -> dtb__814
  | _ -> failwith "DT: impossible branch"
))

# 752 "Vuna/Compiler/Loader/Load.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__818; f_RootSet_rootsDep = dtb__819; f_RootSet_rootsEntry = dtb__820; f_RootSet_rsEntryModule = dtb__821; f_RootSet_rsPackageName = dtb__822 } -> dtb__820
  | _ -> failwith "DT: impossible branch"
))

# 755 "Vuna/Compiler/Loader/Load.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__823; f_RootSet_rootsDep = dtb__824; f_RootSet_rootsEntry = dtb__825; f_RootSet_rsEntryModule = dtb__826; f_RootSet_rsPackageName = dtb__827 } -> dtb__826
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Loader/Load.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__828; f_RootSet_rootsDep = dtb__829; f_RootSet_rootsEntry = dtb__830; f_RootSet_rsEntryModule = dtb__831; f_RootSet_rsPackageName = dtb__832 } -> dtb__832
  | _ -> failwith "DT: impossible branch"
))

# 1512 "Vuna/Compiler/Loader/Load.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__833; f_ResolvedProject_rpDecls = dtb__834; f_ResolvedProject_rpModules = dtb__835 } -> dtb__833
  | _ -> failwith "DT: impossible branch"
))

# 1513 "Vuna/Compiler/Loader/Load.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__836; f_ResolvedProject_rpDecls = dtb__837; f_ResolvedProject_rpModules = dtb__838 } -> dtb__837
  | _ -> failwith "DT: impossible branch"
))

# 1514 "Vuna/Compiler/Loader/Load.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__839; f_ResolvedProject_rpDecls = dtb__840; f_ResolvedProject_rpModules = dtb__841 } -> dtb__841
  | _ -> failwith "DT: impossible branch"
))

# 1548 "Vuna/Compiler/Loader/Load.vuna"
let v_mpEnv = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__842; f_MacroPrep_mpModules = dtb__843 } -> dtb__842
  | _ -> failwith "DT: impossible branch"
))

# 1549 "Vuna/Compiler/Loader/Load.vuna"
let v_mpModules = (fun (p : t_MacroPrep) -> (match p with
  | { f_MacroPrep_mpEnv = dtb__844; f_MacroPrep_mpModules = dtb__845 } -> dtb__845
  | _ -> failwith "DT: impossible branch"
))
