open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }
and t_ResolvedProject = { f_ResolvedProject_rpWarnings : Base_dDiag.t_Diagnostic B_dData_dList.t_List; f_ResolvedProject_rpDecls : Frontend_dAst.t_Decl B_dData_dList.t_List; f_ResolvedProject_rpModules : Loader_dModules.t_Module B_dData_dList.t_List }

# 64 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dSupport.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match ((Base_dObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiag.C_Check_ErrC (dtb__0) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiag.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let surface = (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb__1)) in (let errs = (B_dData_dTuple_dOps.v_secondOf dtb__1) in (match errs with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = parsed; B_dData_dTuple.f_Tuple2_t2_u1 = surface }))
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dSupport.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u22))))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dSupport.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dSupport.C_ParseMode_PmStrict))

# 52 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 79 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseHeaderWithPath = (fun (dtb_u_u31 : string) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (match ((Base_dObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource dtb_u_u34) dtb_u_u35))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty dtb_u_u34) dtb_u_u37))) in (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u39))))
  | Base_dDiag.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiag.C_Check_OkC (dtb_u_u41)) in (Obj.repr ((fun (dtb_u_u44 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u43))))
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseHeaderWithPath_u_udirect = (fun (nFs : string) (path : string) (src : string) _u_ueffTok -> (match ((Base_dObs.v_obsPure "vuna.parse.header") (fun (dtb_u_u36 : int) -> ((Frontend_dParser.v_parseHeaderSource path) src))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u37) -> (let dtb_u_u39 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb_u_u37))) in dtb_u_u39)
  | Base_dDiag.C_Check_OkC (dtb_u_u41) -> (let dtb_u_u43 = (Base_dDiag.C_Check_OkC (dtb_u_u41)) in dtb_u_u43)
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (let key = (B_dData_dTuple_dOps.v_firstOf dtb__8) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (((v_dedupeFixitiesGo dtb__9) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__9) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__8), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 137 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 141 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 121 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_reverse (B_dData_dTuple_dOps.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))))

# 164 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dSource.v_spanFile sp); ":"; (string_of_int (Base_dSource.v_spanStartLine sp)); ":"; (string_of_int (Base_dSource.v_spanStartCol sp))])))

# 91 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dTuple.f_Tuple2_t2_u1 = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dTuple.f_Tuple2_t2_u1 = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 110 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 115 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 172 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 188 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 213 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 205 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__120, dtb__121, dtb__122) -> (if (dtb__120 = mc0) then (v_kindEndsInType dtb__121) else ((v_typeKindAxiom mc0) dtb__119))
  | _ -> ((v_typeKindAxiom mc0) dtb__119)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if ((Frontend_dAst.v_ctorName dtb__123) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__123))) else ((v_findCtorNamed mc0) dtb__124))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__127; Frontend_dAst.f_ClassMethod_classMethodType = dtb__128; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__129 } -> (if (dtb__127 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__127)) else ((v_findMethodNamed mc0) dtb__126))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 255 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__173; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__173); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__174)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__175; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__175); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__176)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 302 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 273 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 310 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (if (if (if ((dtb__220).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__220).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__220).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__220, ((v_ctorEntriesOfType mc0) dtb__221))) else ((v_ctorEntriesOfType mc0) dtb__221))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 342 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Frontend_dAst.C_Decl_DRecord (dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (if (dtb__224 = mc0) then true else ((v_isRecordDecl mc0) dtb__223))
  | _ -> ((v_isRecordDecl mc0) dtb__223)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 329 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isRecordTarget = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot target)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (let m = (Base_dSource.v_joinDots dtb__231) in (if (m = prefix) then ((v_isRecordDecl dtb__232) decls) else (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) m) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> ((v_isRecordDecl dtb__232) (Loader_dModules.v_moduleDeclsOf dtb__233))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 350 "Vuna/Compiler/Loader/Flatten.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (match dtb__242 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__243; Loader_dModules.f_ExportRef_refTarget = dtb__244; Loader_dModules.f_ExportRef_refParent = dtb__245 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__243; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__244; Loader_dModules.f_ExportEntry_parent = dtb__245 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 396 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 376 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 367 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__296) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__296); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 tbl) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vuna/Compiler/Loader/Flatten.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 452 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 456 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 472 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__297, dtb__298) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 531 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__299, dtb__300) -> (if ((Frontend_dAst.v_importName dtb__299) = mc1) then true else ((v_hasImportOf dtb__300) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 522 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__301 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__303, dtb__304, dtb__305) -> (if (if ((v_hasImportOf mc0) dtb__303) then true else ((v_hasImportOf mc2) dtb__303)) then (((v_namespaceImportsGo mc0) dtb__302) mc2) else (((v_namespaceImportsGo mc0) dtb__302) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__303; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__304; Frontend_dAst.f_Import_importRef = dtb__305 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__302) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 519 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 131 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 543 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> (match dtb__307 with
  | B_dData_dList.C_List_Nil -> dtb__306
  | _ -> (String.concat "" [dtb__306; ", "; (v_joinCommaNames dtb__307)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 536 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> (match dtb__309 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__308))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 424 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 476 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 568 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 572 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__319, dtb__320) -> (if (if ((dtb__319).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__319).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__320) else (B_dData_dList.C_List__x58__x58_ (dtb__319, ((v_filterExportMembers mc0) dtb__320))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 583 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 586 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__334, dtb__335) -> (let key = (v_exportEntryKey dtb__334) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> (((v_dedupeByFullKey dtb__335) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__335) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__334, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 606 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__337, dtb__338) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__337)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__338)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> (let tbl = (Loader_dModules.v_moduleTblOf mc0) in ((Base_dCommon.v_bind (((((v_exportItemsAll tbl) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es))))))
))

# 613 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (match dtb__339 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__340; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__341; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__342; Frontend_dAst.f_ModDecl_modDeclExports = dtb__343; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__344; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__345; Frontend_dAst.f_ModDecl_modDeclRef = dtb__346 } -> (if (dtb__340 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__346)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__340))) dtb__340))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 629 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 632 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 642 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 646 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 664 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 668 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 650 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 674 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 694 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__373, dtb__374) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__373) = mc1) then (dtb__373).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__374) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 707 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__376 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u638 : string) (dtb_u_u641 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u642 : string) -> (Obj.repr ((fun (dtb_u_u647 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u650 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u638) dtb_u_u641) "Prelude") dtb_u_u642) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u647) in (let dtb_u_u651 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u650) in (let dtb_u_u653 = ((v_implicitPreludeDeps dtb_u_u642) ((B_dData_dList.v_filter (fun (dtb_u_u655 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u655))) <> dtb_u_u642))) dtb_u_u651)) in dtb_u_u653)))))))

# 699 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u650 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u651 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u650) in (let dtb_u_u653 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u655 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u655))) <> importerPkg))) dtb_u_u651)) in dtb_u_u653))))

# 683 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u656 : string) (dtb_u_u659 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u660 : string) (dtb_u_u661 : string) (dtb_u_u662 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u659) dtb_u_u660)) then (let dtb_u_u664 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u665 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u664)))) else (if (dtb_u_u661 = "Prelude") then (let dtb_u_u667 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u668 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u667)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u662)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u671 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u670)))) else (((v_implicitPreludeFrom dtb_u_u656) dtb_u_u659) dtb_u_u660)))))

# 683 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u664 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u664) else (if (currentName = "Prelude") then (let dtb_u_u667 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u667) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u670) else ((((v_implicitPreludeFrom_u_udirect nFs) roots) importerPkg) _u_ueffTok)))))

# 717 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 721 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 726 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 743 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 749 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__379), B_dData_dList.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 782 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__380, ((v_nsTakeLocal (mc0 - 1)) dtb__381))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u689 : string) (dtb_u_u692 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u693 : string) (dtb_u_u694 : string B_dData_dList.t_List) (dtb_u_u695 : int) -> (if (dtb_u_u695 < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u698 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u697)))) else (Obj.repr ((fun (dtb_u_u703 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u689) dtb_u_u692) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694))) dtb_u_u693) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u703) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u695) dtb_u_u694)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u695 })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect dtb_u_u689) dtb_u_u692) dtb_u_u693) dtb_u_u694) (dtb_u_u695 - 1)) dtb_u_u703))))))))
# 773 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u697 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u697) else (let dtb_u_u706 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u706)) then (let dtb_u_u708 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u708) else ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) segs) (n - 1)) _u_ueffTok)))))

# 786 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385)) else ((v_nsDropLocal (mc0 - 1)) dtb__385))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 794 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u714 : string) (dtb_u_u717 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u718 : string) -> (match dtb_u_u717 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (Obj.repr ((fun (dtb_u_u725 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u714) ((Loader_dModules.v_modulePath dtb_u_u719) dtb_u_u718)) dtb_u_u725) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect dtb_u_u714) dtb_u_u720) dtb_u_u718) dtb_u_u725))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u733 = false in (Obj.repr ((fun (dtb_u_u734 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u733))))
  | _ -> failwith "DT: impossible branch"
))
# 794 "Vuna/Compiler/Loader/Flatten.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u719, dtb_u_u720) -> (let dtb_u_u728 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u719) mc1)) _u_ueffTok) in (if dtb_u_u728 then (let dtb_u_u730 = true in dtb_u_u730) else ((((v_appModuleExistsIn_u_udirect nFs) dtb_u_u720) mc1) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u733 = false in dtb_u_u733)
  | _ -> failwith "DT: impossible branch"
))

# 791 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 791 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((((v_appModuleExistsIn_u_udirect nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name) _u_ueffTok))

# 909 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 932 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 920 "Vuna/Compiler/Loader/Flatten.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dSource.t_Span) -> B_dData_dUnit.t_Unit Base_dDiag.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__392) -> (match dtb__392 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__393; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__394; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__395; Frontend_dAst.f_ModDecl_modDeclExports = dtb__396; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__397; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__398; Frontend_dAst.f_ModDecl_modDeclRef = dtb__399 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__399)) else (if (dtb__393 <> mc1) then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__399)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__393))) dtb__393) else (if (if (if (if (if dtb__394 then true else (v_notEmptyList dtb__395)) then true else (v_notEmptyList dtb__396)) then true else (v_notEmptyList dtb__397)) then true else (v_notEmptyList dtb__398)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__399)) else (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 944 "Vuna/Compiler/Loader/Flatten.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (if ((Base_dSource.v_normalizePath entry) = (Base_dSource.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__400))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__400) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__401))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 961 "Vuna/Compiler/Loader/Flatten.vuna"
let v_preloadedImportNamesOf = (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_append ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImportsOf)) ((B_dData_dList.v_map Frontend_dAst.v_importName) (m).Loader_dModules.f_Module_moduleImplicitImportsOf)))

# 967 "Vuna/Compiler/Loader/Flatten.vuna"
let v_preloadedImports = (fun (allowed : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_concatMap v_preloadedImportNamesOf) preloaded)) in (let visible = (match allowed with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> ((B_dData_dList.v_filter (fun (n : string) -> ((B_dData_dList.v_memName n) dtb__402))) names)
  | _ -> failwith "DT: impossible branch"
) in ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) visible))))

# 980 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootExportsOf = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (Frontend_dPackages_dPkg.v_packageExports dtb__403)
  | _ -> failwith "DT: impossible branch"
))

# 1382 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__404, dtb__405) -> (B_dData_dList.C_List__x58__x58_ ((dtb__404).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__405)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1347 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1353 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1397 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407) -> (if (if (dtb__406 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__406)) then true else ((v_anyNameSuffixIn mc0) dtb__407))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1392 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__408, dtb__409) -> (if ((v_anyNameSuffixIn dtb__408) mc1) then true else ((v_anyOpDeclared dtb__409) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1418 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (B_dData_dList.C_List__x58__x58_ ((dtb__410).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__411)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1407 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__412, dtb__413, dtb__414, dtb__415) -> (B_dData_dList.C_List__x58__x58_ (dtb__412, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__416, dtb__417, dtb__418, dtb__419) -> (B_dData_dList.C_List__x58__x58_ (dtb__416, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__420, dtb__421, dtb__422) -> (B_dData_dList.C_List__x58__x58_ (dtb__420, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__423, dtb__424, dtb__425, dtb__426) -> (B_dData_dList.C_List__x58__x58_ (dtb__423, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__427, dtb__428, dtb__429, dtb__430) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__431, dtb__432, dtb__433, dtb__434, dtb__435) -> (B_dData_dList.C_List__x58__x58_ (dtb__431, (v_classMethodNames dtb__434)))
  | Frontend_dAst.C_Decl_DRecord (dtb__436, dtb__437, dtb__438, dtb__439, dtb__440, dtb__441, dtb__442) -> (B_dData_dList.C_List__x58__x58_ (dtb__436, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__443, dtb__444, dtb__445, dtb__446, dtb__447, dtb__448, dtb__449, dtb__450, dtb__451, dtb__452) -> (B_dData_dList.C_List__x58__x58_ (dtb__443, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1403 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__453, dtb__454) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__453)) (v_definedNamesOf dtb__454))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1388 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1422 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__455, dtb__456) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__455) mc0) then true else ((v_anyNameIn mc0) dtb__456))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1378 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1431 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__457) -> (dtb__457).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1437 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | Frontend_dAst.C_Decl_DInstance (dtb__460, dtb__461, dtb__462, dtb__463) -> true
  | _ -> (v_anyInstanceDecl dtb__459)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 759 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u861 : string) (dtb_u_u864 : int) (dtb_u_u865 : t_RootSet) (dtb_u_u866 : string) (dtb_u_u867 : bool) (dtb_u_u868 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u869 : string B_dData_dList.t_List) (dtb_u_u870 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u864 <= 0) then (let dtb_u_u872 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u873 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u872)))) else (match dtb_u_u870 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u875 = (Base_dDiag.C_Check_OkC (dtb_u_u868)) in (Obj.repr ((fun (dtb_u_u876 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u875))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u877, dtb_u_u878) -> (Obj.repr ((fun (dtb_u_u883 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u886 = (((((((((v_loadModule_u_udirect dtb_u_u861) (dtb_u_u864 - 1)) dtb_u_u865) dtb_u_u866) dtb_u_u867) dtb_u_u868) dtb_u_u869) dtb_u_u877) dtb_u_u883) in (match dtb_u_u886 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u887) -> (let dtb_u_u889 = (Base_dDiag.C_Check_ErrC (dtb_u_u887)) in dtb_u_u889)
  | Base_dDiag.C_Check_OkC (dtb_u_u891) -> (((((((((v_loadAll_u_udirect dtb_u_u861) (dtb_u_u864 - 1)) dtb_u_u865) dtb_u_u866) dtb_u_u867) dtb_u_u891) dtb_u_u869) dtb_u_u878) dtb_u_u883)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 801 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u892 : string) (dtb_u_u895 : int) (dtb_u_u896 : t_RootSet) (dtb_u_u897 : string) (dtb_u_u898 : bool) (dtb_u_u899 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u900 : string B_dData_dList.t_List) (dtb_u_u901 : Frontend_dAst.t_Import) -> (let dtb_u_u902 = (Frontend_dAst.v_importName dtb_u_u901) in (let dtb_u_u903 = (((v_visibleRootsOf dtb_u_u896) dtb_u_u898) dtb_u_u897) in (if (dtb_u_u895 <= 0) then (let dtb_u_u905 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u906 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u905)))) else (if (if ((dtb_u_u896).f_RootSet_rsEntryModule <> "") then (dtb_u_u902 = (dtb_u_u896).f_RootSet_rsEntryModule) else false) then (let dtb_u_u908 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u901)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u902))) dtb_u_u902)) in (Obj.repr ((fun (dtb_u_u909 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u908)))) else (match ((Loader_dModules.v_findModule dtb_u_u899) dtb_u_u902) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u910) -> (Obj.repr ((fun (dtb_u_u915 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u916 = Obj.obj ((if dtb_u_u898 then (let dtb_u_u919 = false in (Obj.repr ((fun (dtb_u_u920 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u919)))) else (((v_appModuleExists dtb_u_u892) dtb_u_u896) dtb_u_u902))) in (let dtb_u_u921 = (dtb_u_u916 dtb_u_u915) in (if dtb_u_u921 then (let dtb_u_u923 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u901)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u902, (Loader_dModules.v_joinRootDirs dtb_u_u903)))) dtb_u_u902) (Loader_dModules.v_joinRootDirs dtb_u_u903))) in dtb_u_u923) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u903) dtb_u_u897) dtb_u_u910) then (let dtb_u_u926 = (Base_dDiag.C_Check_OkC (dtb_u_u899)) in dtb_u_u926) else (let dtb_u_u929 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u901)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u902, (Loader_dModules.v_modulePackageOf dtb_u_u910)))) dtb_u_u902) (Loader_dModules.v_modulePackageOf dtb_u_u910))) in dtb_u_u929))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u902) dtb_u_u900) then (let dtb_u_u932 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u901)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u902) dtb_u_u900)))) ((v_showCycle dtb_u_u902) dtb_u_u900))) in (Obj.repr ((fun (dtb_u_u933 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u932)))) else (if (Loader_dModules.v_validModuleName dtb_u_u902) then (Obj.repr ((fun (dtb_u_u938 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u941 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u892) dtb_u_u903) dtb_u_u902) dtb_u_u897) (Frontend_dAst.v_importSpan dtb_u_u901)) dtb_u_u938) in (match dtb_u_u941 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u942) -> (match (dtb_u_u901).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u944 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u944)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u946) -> (let dtb_u_u954 = ((((((v_pathPrefixOf_u_udirect dtb_u_u892) dtb_u_u903) dtb_u_u897) (Base_dSource.v_splitOnDot dtb_u_u902)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u902)) - 1)) dtb_u_u938) in (let dtb_u_u955 = dtb_u_u954 in (match dtb_u_u955 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u956) -> (match dtb_u_u956 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u957; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u958 } -> (let dtb_u_u966 = (((((((((v_loadModule_u_udirect dtb_u_u892) (dtb_u_u895 - 1)) dtb_u_u896) dtb_u_u897) dtb_u_u898) dtb_u_u899) dtb_u_u900) { Frontend_dAst.f_Import_importName = dtb_u_u957; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u901)) }) dtb_u_u938) in (match dtb_u_u966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u967) -> (let dtb_u_u969 = (Base_dDiag.C_Check_ErrC (dtb_u_u967)) in dtb_u_u969)
  | Base_dDiag.C_Check_OkC (dtb_u_u971) -> (match ((Loader_dModules.v_findModule dtb_u_u971) dtb_u_u957) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u973 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u973)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u975) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u971) dtb_u_u957) ((v_nsDropLocal dtb_u_u958) (Base_dSource.v_splitOnDot dtb_u_u902))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u977 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u977)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u979) -> (((((((((v_loadModule_u_udirect dtb_u_u892) (dtb_u_u895 - 1)) dtb_u_u896) dtb_u_u897) dtb_u_u898) dtb_u_u971) dtb_u_u900) { Frontend_dAst.f_Import_importName = dtb_u_u979; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u901)) }) dtb_u_u938)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u981 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u981)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u983) -> (let dtb_u_u984 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u983) in (let dtb_u_u985 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u983) in (let dtb_u_u986 = (Loader_dModules.v_isAppRoot dtb_u_u985) in (let dtb_u_u987 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u902)) else 0) in (let dtb_u_u995 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u892) dtb_u_u984) dtb_u_u938) in (let dtb_u_u1003 = ((((v_parseFileWithPath_u_udirect dtb_u_u892) dtb_u_u984) dtb_u_u995) dtb_u_u938) in (match dtb_u_u1003 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1004) -> (let dtb_u_u1006 = (Base_dDiag.C_Check_ErrC (dtb_u_u1004)) in dtb_u_u1006)
  | Base_dDiag.C_Check_OkC (dtb_u_u1008) -> (let dtb_u_u1009 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1008) in (let dtb_u_u1010 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1008) in (let dtb_u_u1011 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1012 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1013 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1014 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1015 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1016 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1017 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1018 = ((v_namespaceImportsOf dtb_u_u1012) dtb_u_u1016) in (match ((v_validateModuleHeader dtb_u_u902) dtb_u_u1011) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1019) -> (let dtb_u_u1021 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1021)
  | Base_dDiag.C_Check_OkC (dtb_u_u1023) -> (match ((Loader_dModules.v_validateImports dtb_u_u902) dtb_u_u1018) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1024) -> (let dtb_u_u1026 = (Base_dDiag.C_Check_ErrC (dtb_u_u1024)) in dtb_u_u1026)
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (let dtb_u_u1036 = ((((((v_implicitPrelude_u_udirect dtb_u_u892) (((v_visibleRootsOf dtb_u_u896) dtb_u_u986) (Frontend_dPackages_dPkg.v_rootName dtb_u_u985))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u985)) dtb_u_u902) dtb_u_u1018) dtb_u_u938) in (match dtb_u_u1036 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1037) -> (let dtb_u_u1039 = (Base_dDiag.C_Check_ErrC (dtb_u_u1037)) in dtb_u_u1039)
  | Base_dDiag.C_Check_OkC (dtb_u_u1041) -> (let dtb_u_u1049 = (((((((((v_loadAll_u_udirect dtb_u_u892) (dtb_u_u895 - 1)) dtb_u_u896) (Frontend_dPackages_dPkg.v_rootName dtb_u_u985)) dtb_u_u986) dtb_u_u899) (B_dData_dList.C_List__x58__x58_ (dtb_u_u902, dtb_u_u900))) ((B_dData_dList.v_append dtb_u_u1018) dtb_u_u1041)) dtb_u_u938) in (match dtb_u_u1049 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1050) -> (let dtb_u_u1052 = (Base_dDiag.C_Check_ErrC (dtb_u_u1050)) in dtb_u_u1052)
  | Base_dDiag.C_Check_OkC (dtb_u_u1054) -> (let dtb_u_u1055 = ((Loader_dModules.v_normalizeImports dtb_u_u1054) dtb_u_u1018) in (match (v_withSelectors dtb_u_u1014) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1056) -> (let dtb_u_u1058 = (Base_dDiag.C_Check_ErrC (dtb_u_u1056)) in dtb_u_u1058)
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (match (((((((v_computeExports dtb_u_u1054) dtb_u_u902) dtb_u_u1011) dtb_u_u1055) dtb_u_u1014) dtb_u_u1015) dtb_u_u1016) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (let dtb_u_u1063 = (Base_dDiag.C_Check_ErrC (dtb_u_u1061)) in dtb_u_u1063)
  | Base_dDiag.C_Check_OkC (dtb_u_u1065) -> (let dtb_u_u1066 = dtb_u_u1013 in (let dtb_u_u1068 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u902; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u985); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1055; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1041; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1060; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1065; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1066; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1055) dtb_u_u1011)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1055) dtb_u_u1016)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u902) dtb_u_u1017); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1065); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1010; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1060) }, dtb_u_u1054)))) in dtb_u_u1068))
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
)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
))))) else (let dtb_u_u1071 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u901)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u902))) dtb_u_u902)) in (Obj.repr ((fun (dtb_u_u1072 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1071))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 759 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u872 = (Base_dDiag.v_icFuel "loader") in dtb_u_u872) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u875 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u875)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u877, dtb_u_u878) -> (let dtb_u_u886 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u877) _u_ueffTok) in (match dtb_u_u886 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u887) -> (let dtb_u_u889 = (Base_dDiag.C_Check_ErrC (dtb_u_u887)) in dtb_u_u889)
  | Base_dDiag.C_Check_OkC (dtb_u_u891) -> (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u891) stack) dtb_u_u878) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 801 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u902 = (Frontend_dAst.v_importName imp) in (let dtb_u_u903 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u905 = (Base_dDiag.v_icFuel "loader") in dtb_u_u905) else (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u902 = (rset).f_RootSet_rsEntryModule) else false) then (let dtb_u_u908 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u902))) dtb_u_u902)) in dtb_u_u908) else (match ((Loader_dModules.v_findModule modules) dtb_u_u902) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u910) -> (let dtb_u_u916 = Obj.obj ((if allowApp then (let dtb_u_u919 = false in (Obj.repr ((fun (dtb_u_u920 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u919)))) else (((v_appModuleExists nFs) rset) dtb_u_u902))) in (let dtb_u_u921 = (dtb_u_u916 _u_ueffTok) in (if dtb_u_u921 then (let dtb_u_u923 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u902, (Loader_dModules.v_joinRootDirs dtb_u_u903)))) dtb_u_u902) (Loader_dModules.v_joinRootDirs dtb_u_u903))) in dtb_u_u923) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u903) importerPkg) dtb_u_u910) then (let dtb_u_u926 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u926) else (let dtb_u_u929 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u902, (Loader_dModules.v_modulePackageOf dtb_u_u910)))) dtb_u_u902) (Loader_dModules.v_modulePackageOf dtb_u_u910))) in dtb_u_u929)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u902) stack) then (let dtb_u_u932 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u902) stack)))) ((v_showCycle dtb_u_u902) stack))) in dtb_u_u932) else (if (Loader_dModules.v_validModuleName dtb_u_u902) then (let dtb_u_u941 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u903) dtb_u_u902) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u941 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u942) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u944 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u944)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u946) -> (let dtb_u_u954 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u903) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u902)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u902)) - 1)) _u_ueffTok) in (let dtb_u_u955 = dtb_u_u954 in (match dtb_u_u955 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u956) -> (match dtb_u_u956 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u957; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u958 } -> (let dtb_u_u966 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u957; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u967) -> (let dtb_u_u969 = (Base_dDiag.C_Check_ErrC (dtb_u_u967)) in dtb_u_u969)
  | Base_dDiag.C_Check_OkC (dtb_u_u971) -> (match ((Loader_dModules.v_findModule dtb_u_u971) dtb_u_u957) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u973 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u973)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u975) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u971) dtb_u_u957) ((v_nsDropLocal dtb_u_u958) (Base_dSource.v_splitOnDot dtb_u_u902))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u977 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u977)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u979) -> (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u971) stack) { Frontend_dAst.f_Import_importName = dtb_u_u979; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u981 = (Base_dDiag.C_Check_ErrC (dtb_u_u942)) in dtb_u_u981)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u983) -> (let dtb_u_u984 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u983) in (let dtb_u_u985 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u983) in (let dtb_u_u986 = (Loader_dModules.v_isAppRoot dtb_u_u985) in (let dtb_u_u987 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u902)) else 0) in (let dtb_u_u995 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u984) _u_ueffTok) in (let dtb_u_u1003 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u984) dtb_u_u995) _u_ueffTok) in (match dtb_u_u1003 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1004) -> (let dtb_u_u1006 = (Base_dDiag.C_Check_ErrC (dtb_u_u1004)) in dtb_u_u1006)
  | Base_dDiag.C_Check_OkC (dtb_u_u1008) -> (let dtb_u_u1009 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1008) in (let dtb_u_u1010 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1008) in (let dtb_u_u1011 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1012 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1013 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1014 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1015 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1016 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1017 = (dtb_u_u1009).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1018 = ((v_namespaceImportsOf dtb_u_u1012) dtb_u_u1016) in (match ((v_validateModuleHeader dtb_u_u902) dtb_u_u1011) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1019) -> (let dtb_u_u1021 = (Base_dDiag.C_Check_ErrC (dtb_u_u1019)) in dtb_u_u1021)
  | Base_dDiag.C_Check_OkC (dtb_u_u1023) -> (match ((Loader_dModules.v_validateImports dtb_u_u902) dtb_u_u1018) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1024) -> (let dtb_u_u1026 = (Base_dDiag.C_Check_ErrC (dtb_u_u1024)) in dtb_u_u1026)
  | Base_dDiag.C_Check_OkC (dtb_u_u1028) -> (let dtb_u_u1036 = ((((((v_implicitPrelude_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u986) (Frontend_dPackages_dPkg.v_rootName dtb_u_u985))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u985)) dtb_u_u902) dtb_u_u1018) _u_ueffTok) in (match dtb_u_u1036 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1037) -> (let dtb_u_u1039 = (Base_dDiag.C_Check_ErrC (dtb_u_u1037)) in dtb_u_u1039)
  | Base_dDiag.C_Check_OkC (dtb_u_u1041) -> (let dtb_u_u1049 = (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u985)) dtb_u_u986) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u902, stack))) ((B_dData_dList.v_append dtb_u_u1018) dtb_u_u1041)) _u_ueffTok) in (match dtb_u_u1049 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1050) -> (let dtb_u_u1052 = (Base_dDiag.C_Check_ErrC (dtb_u_u1050)) in dtb_u_u1052)
  | Base_dDiag.C_Check_OkC (dtb_u_u1054) -> (let dtb_u_u1055 = ((Loader_dModules.v_normalizeImports dtb_u_u1054) dtb_u_u1018) in (match (v_withSelectors dtb_u_u1014) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1056) -> (let dtb_u_u1058 = (Base_dDiag.C_Check_ErrC (dtb_u_u1056)) in dtb_u_u1058)
  | Base_dDiag.C_Check_OkC (dtb_u_u1060) -> (match (((((((v_computeExports dtb_u_u1054) dtb_u_u902) dtb_u_u1011) dtb_u_u1055) dtb_u_u1014) dtb_u_u1015) dtb_u_u1016) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (let dtb_u_u1063 = (Base_dDiag.C_Check_ErrC (dtb_u_u1061)) in dtb_u_u1063)
  | Base_dDiag.C_Check_OkC (dtb_u_u1065) -> (let dtb_u_u1066 = dtb_u_u1013 in (let dtb_u_u1068 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u902; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u985); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1055; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1041; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1060; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1065; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1066; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1055) dtb_u_u1011)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1055) dtb_u_u1016)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u902) dtb_u_u1017); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1065); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1010; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1060) }, dtb_u_u1054)))) in dtb_u_u1068))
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
)))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u1071 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u902))) dtb_u_u902)) in dtb_u_u1071)))
  | _ -> failwith "DT: impossible branch"
))))))

# 990 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1073 : string) (dtb_u_u1076 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1077 : t_RootSet) (dtb_u_u1078 : string) (dtb_u_u1079 : bool) (dtb_u_u1080 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1081 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1082 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1083 : bool) -> (Obj.repr ((fun (dtb_u_u1088 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1091 = (((((((((v_loadAll_u_udirect dtb_u_u1073) v_loaderFuel) dtb_u_u1077) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1076)) dtb_u_u1079) dtb_u_u1080) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1081) ((B_dData_dList.v_append dtb_u_u1082) ((v_preloadedImports (v_rootExportsOf dtb_u_u1076)) dtb_u_u1080)))) dtb_u_u1088) in (match dtb_u_u1091 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1092) -> (let dtb_u_u1094 = (Base_dDiag.C_Check_ErrC (dtb_u_u1092)) in dtb_u_u1094)
  | Base_dDiag.C_Check_OkC (dtb_u_u1096) -> (if dtb_u_u1083 then (((((((((v_loadAll_u_udirect dtb_u_u1073) v_loaderFuel) dtb_u_u1077) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1076)) false) dtb_u_u1096) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1076) dtb_u_u1078)) dtb_u_u1088) else (let dtb_u_u1098 = (Base_dDiag.C_Check_OkC (dtb_u_u1096)) in dtb_u_u1098))
  | _ -> failwith "DT: impossible branch"
))))))

# 990 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicit : Frontend_dAst.t_Import B_dData_dList.t_List) (includeExports : bool) _u_ueffTok -> (let dtb_u_u1091 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append imports) ((B_dData_dList.v_append implicit) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1091 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1092) -> (let dtb_u_u1094 = (Base_dDiag.C_Check_ErrC (dtb_u_u1092)) in dtb_u_u1094)
  | Base_dDiag.C_Check_OkC (dtb_u_u1096) -> (if includeExports then (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1096) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry)) _u_ueffTok) else (let dtb_u_u1098 = (Base_dDiag.C_Check_OkC (dtb_u_u1096)) in dtb_u_u1098))
  | _ -> failwith "DT: impossible branch"
)))

# 1018 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedMode = (fun (dtb_u_u1100 : string) (dtb_u_u1103 : bool) (dtb_u_u1104 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1105 : string) (dtb_u_u1106 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1111 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1114 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1100) dtb_u_u1105) dtb_u_u1111) in (if dtb_u_u1114 then (let dtb_u_u1122 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1100) dtb_u_u1105) dtb_u_u1111) in (let dtb_u_u1130 = ((((v_parseFileWithPath_u_udirect dtb_u_u1100) dtb_u_u1105) dtb_u_u1122) dtb_u_u1111) in (match dtb_u_u1130 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1131) -> (let dtb_u_u1133 = (Base_dDiag.C_Check_ErrC (dtb_u_u1131)) in dtb_u_u1133)
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (let dtb_u_u1136 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1135) in (let dtb_u_u1137 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1135) in (let dtb_u_u1138 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1139 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1140 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1141 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1142 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1105) in (let dtb_u_u1143 = { (v_rootSetFor dtb_u_u1104) with f_RootSet_rsEntryModule = dtb_u_u1142 } in (match (((v_checkEntryHeader (fun (dtb_u_u1144 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1144)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u1105))) dtb_u_u1105)))) dtb_u_u1142) dtb_u_u1138) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1145) -> (let dtb_u_u1147 = (Base_dDiag.C_Check_ErrC (dtb_u_u1145)) in dtb_u_u1147)
  | Base_dDiag.C_Check_OkC (dtb_u_u1149) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1139) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1150) -> (let dtb_u_u1152 = (Base_dDiag.C_Check_ErrC (dtb_u_u1150)) in dtb_u_u1152)
  | Base_dDiag.C_Check_OkC (dtb_u_u1154) -> (let dtb_u_u1162 = ((((((v_implicitPrelude_u_udirect dtb_u_u1100) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1104)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1104)) "") dtb_u_u1139) dtb_u_u1111) in (match dtb_u_u1162 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1163) -> (let dtb_u_u1165 = (Base_dDiag.C_Check_ErrC (dtb_u_u1163)) in dtb_u_u1165)
  | Base_dDiag.C_Check_OkC (dtb_u_u1167) -> (let dtb_u_u1175 = ((((((((((v_loadEntryClosure_u_udirect dtb_u_u1100) dtb_u_u1104) dtb_u_u1143) dtb_u_u1105) (Loader_dModules.v_isAppSourcePath dtb_u_u1105)) dtb_u_u1106) dtb_u_u1139) dtb_u_u1167) dtb_u_u1103) dtb_u_u1111) in (let dtb_u_u1177 = (match dtb_u_u1175 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1179))
  | Base_dDiag.C_Check_OkC (dtb_u_u1180) -> (let dtb_u_u1181 = ((Loader_dModules.v_normalizeImports dtb_u_u1180) dtb_u_u1139) in (match (v_withSelectors dtb_u_u1141) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1182) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1182))
  | Base_dDiag.C_Check_OkC (dtb_u_u1183) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1104)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1183; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1181; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1167; Loader_dModules.f_Project_projectModules = dtb_u_u1180; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1104); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1140; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1104)) dtb_u_u1105); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1142; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1137 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1177))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1185 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u1105))) dtb_u_u1105) in dtb_u_u1185)))))))

# 1018 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedMode_u_udirect = (fun (nFs : string) (includeExports : bool) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1114 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1114 then (let dtb_u_u1122 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1130 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1122) _u_ueffTok) in (match dtb_u_u1130 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1131) -> (let dtb_u_u1133 = (Base_dDiag.C_Check_ErrC (dtb_u_u1131)) in dtb_u_u1133)
  | Base_dDiag.C_Check_OkC (dtb_u_u1135) -> (let dtb_u_u1136 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1135) in (let dtb_u_u1137 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1135) in (let dtb_u_u1138 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1139 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1140 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1141 = (dtb_u_u1136).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1142 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1143 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1142 } in (match (((v_checkEntryHeader (fun (dtb_u_u1144 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1144)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1142) dtb_u_u1138) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1145) -> (let dtb_u_u1147 = (Base_dDiag.C_Check_ErrC (dtb_u_u1145)) in dtb_u_u1147)
  | Base_dDiag.C_Check_OkC (dtb_u_u1149) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1139) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1150) -> (let dtb_u_u1152 = (Base_dDiag.C_Check_ErrC (dtb_u_u1150)) in dtb_u_u1152)
  | Base_dDiag.C_Check_OkC (dtb_u_u1154) -> (let dtb_u_u1162 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1139) _u_ueffTok) in (match dtb_u_u1162 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1163) -> (let dtb_u_u1165 = (Base_dDiag.C_Check_ErrC (dtb_u_u1163)) in dtb_u_u1165)
  | Base_dDiag.C_Check_OkC (dtb_u_u1167) -> (let dtb_u_u1175 = ((((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1143) entry) (Loader_dModules.v_isAppSourcePath entry)) preloaded) dtb_u_u1139) dtb_u_u1167) includeExports) _u_ueffTok) in (let dtb_u_u1177 = (match dtb_u_u1175 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1179))
  | Base_dDiag.C_Check_OkC (dtb_u_u1180) -> (let dtb_u_u1181 = ((Loader_dModules.v_normalizeImports dtb_u_u1180) dtb_u_u1139) in (match (v_withSelectors dtb_u_u1141) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1182) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1182))
  | Base_dDiag.C_Check_OkC (dtb_u_u1183) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1183; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1181; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1167; Loader_dModules.f_Project_projectModules = dtb_u_u1180; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1140; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1142; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1137 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1177))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1185 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u1185))))

# 1010 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) true) ctx) entry) preloaded))

# 1010 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) true) ctx) entry) preloaded) _u_ueffTok))

# 903 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 903 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (((((v_loadProjectWithPreloaded_u_udirect nFs) ctx) entry) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1014 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedNoExports = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) -> (((((v_loadProjectWithPreloadedMode nFs) false) ctx) entry) preloaded))

# 1014 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloadedNoExports_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> ((((((v_loadProjectWithPreloadedMode_u_udirect nFs) false) ctx) entry) preloaded) _u_ueffTok))

# 1068 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1204 : string) (dtb_u_u1207 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1208 : string B_dData_dList.t_List) (dtb_u_u1209 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1210 = ((B_dData_dList.v_map (fun (dtb_u_u1225 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1225; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1208) in (let dtb_u_u1211 = (v_rootSetFor dtb_u_u1207) in (Obj.repr ((fun (dtb_u_u1216 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1219 = (((((((((v_loadAll_u_udirect dtb_u_u1204) v_loaderFuel) dtb_u_u1211) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1207)) false) dtb_u_u1209) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1210) ((v_preloadedImports (v_rootExportsOf dtb_u_u1207)) dtb_u_u1209))) dtb_u_u1216) in (let dtb_u_u1221 = (match dtb_u_u1219 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1223) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1223))
  | Base_dDiag.C_Check_OkC (dtb_u_u1224) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1207)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1224; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1207); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1207); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1221))))))))

# 1068 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1210 = ((B_dData_dList.v_map (fun (dtb_u_u1225 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1225; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1211 = (v_rootSetFor ctx) in (let dtb_u_u1219 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1211) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1210) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded))) _u_ueffTok) in (let dtb_u_u1221 = (match dtb_u_u1219 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1223) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1223))
  | Base_dDiag.C_Check_OkC (dtb_u_u1224) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1224; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1221)))))

# 1065 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 1065 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> (((((v_loadProjectModulesWithPreloaded_u_udirect nFs) ctx) names) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1095 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1231 : string) (dtb_u_u1234 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1235 : string) (dtb_u_u1236 : string) (dtb_u_u1237 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1242 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1245 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1231) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1235) dtb_u_u1236) dtb_u_u1242) in (match dtb_u_u1245 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1246) -> (let dtb_u_u1248 = (Base_dDiag.C_Check_ErrC (dtb_u_u1246)) in dtb_u_u1248)
  | Base_dDiag.C_Check_OkC (dtb_u_u1250) -> (let dtb_u_u1251 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1250) in (let dtb_u_u1252 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1250) in (let dtb_u_u1253 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1254 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1255 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1256 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1257 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1235) in (let dtb_u_u1258 = { (v_rootSetFor dtb_u_u1234) with f_RootSet_rsEntryModule = dtb_u_u1257 } in (match (((v_checkEntryHeader (fun (dtb_u_u1259 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1235))) dtb_u_u1235))) dtb_u_u1257) dtb_u_u1253) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1260) -> (let dtb_u_u1262 = (Base_dDiag.C_Check_ErrC (dtb_u_u1260)) in dtb_u_u1262)
  | Base_dDiag.C_Check_OkC (dtb_u_u1264) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1254) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1265) -> (let dtb_u_u1267 = (Base_dDiag.C_Check_ErrC (dtb_u_u1265)) in dtb_u_u1267)
  | Base_dDiag.C_Check_OkC (dtb_u_u1269) -> (let dtb_u_u1277 = ((((((v_implicitPrelude_u_udirect dtb_u_u1231) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1234)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1234)) dtb_u_u1257) dtb_u_u1254) dtb_u_u1242) in (match dtb_u_u1277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1278) -> (let dtb_u_u1280 = (Base_dDiag.C_Check_ErrC (dtb_u_u1278)) in dtb_u_u1280)
  | Base_dDiag.C_Check_OkC (dtb_u_u1282) -> (let dtb_u_u1290 = (((((((((v_loadAll_u_udirect dtb_u_u1231) v_loaderFuel) dtb_u_u1258) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1234)) (Loader_dModules.v_isAppSourcePath dtb_u_u1235)) dtb_u_u1237) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1254) ((B_dData_dList.v_append dtb_u_u1282) ((v_preloadedImports (v_rootExportsOf dtb_u_u1234)) dtb_u_u1237)))) dtb_u_u1242) in (let dtb_u_u1292 = (match dtb_u_u1290 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1294) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1294))
  | Base_dDiag.C_Check_OkC (dtb_u_u1295) -> (let dtb_u_u1296 = ((Loader_dModules.v_normalizeImports dtb_u_u1295) dtb_u_u1254) in (match (v_withSelectors dtb_u_u1256) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1297))
  | Base_dDiag.C_Check_OkC (dtb_u_u1298) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1234)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1298; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1296; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1282; Loader_dModules.f_Project_projectModules = dtb_u_u1295; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1234); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1255; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1234)) dtb_u_u1235); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1257; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1252 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1292))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1095 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1245 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1245 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1246) -> (let dtb_u_u1248 = (Base_dDiag.C_Check_ErrC (dtb_u_u1246)) in dtb_u_u1248)
  | Base_dDiag.C_Check_OkC (dtb_u_u1250) -> (let dtb_u_u1251 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1250) in (let dtb_u_u1252 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1250) in (let dtb_u_u1253 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1254 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1255 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1256 = (dtb_u_u1251).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1257 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1258 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1257 } in (match (((v_checkEntryHeader (fun (dtb_u_u1259 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1257) dtb_u_u1253) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1260) -> (let dtb_u_u1262 = (Base_dDiag.C_Check_ErrC (dtb_u_u1260)) in dtb_u_u1262)
  | Base_dDiag.C_Check_OkC (dtb_u_u1264) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1254) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1265) -> (let dtb_u_u1267 = (Base_dDiag.C_Check_ErrC (dtb_u_u1265)) in dtb_u_u1267)
  | Base_dDiag.C_Check_OkC (dtb_u_u1269) -> (let dtb_u_u1277 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1257) dtb_u_u1254) _u_ueffTok) in (match dtb_u_u1277 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1278) -> (let dtb_u_u1280 = (Base_dDiag.C_Check_ErrC (dtb_u_u1278)) in dtb_u_u1280)
  | Base_dDiag.C_Check_OkC (dtb_u_u1282) -> (let dtb_u_u1290 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1258) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1254) ((B_dData_dList.v_append dtb_u_u1282) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (let dtb_u_u1292 = (match dtb_u_u1290 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1294) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1294))
  | Base_dDiag.C_Check_OkC (dtb_u_u1295) -> (let dtb_u_u1296 = ((Loader_dModules.v_normalizeImports dtb_u_u1295) dtb_u_u1254) in (match (v_withSelectors dtb_u_u1256) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1297))
  | Base_dDiag.C_Check_OkC (dtb_u_u1298) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1298; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1296; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1282; Loader_dModules.f_Project_projectModules = dtb_u_u1295; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1255; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1257; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1252 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1292))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1091 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1091 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1146 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1305 : string) (dtb_u_u1308 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1309 : string) (dtb_u_u1310 : string) (dtb_u_u1311 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1309) then (((((v_loadProjectSourceWithPreloaded dtb_u_u1305) dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1311) else (Obj.repr ((fun (dtb_u_u1316 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1319 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1305) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1309) dtb_u_u1310) dtb_u_u1316) in (match dtb_u_u1319 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1320) -> (let dtb_u_u1322 = (Base_dDiag.C_Check_ErrC (dtb_u_u1320)) in dtb_u_u1322)
  | Base_dDiag.C_Check_OkC (dtb_u_u1324) -> (let dtb_u_u1325 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1324) in (let dtb_u_u1326 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1324) in (let dtb_u_u1327 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1328 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1329 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1330 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1331 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1332 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1333 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1334 = (v_rootSetFor dtb_u_u1308) in (let dtb_u_u1335 = dtb_u_u1327 in (match dtb_u_u1335 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1336) -> (match dtb_u_u1336 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1337; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1338; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1339; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1340; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1341; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1342; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1343 } -> (let dtb_u_u1344 = ((v_namespaceImportsOf dtb_u_u1328) dtb_u_u1332) in (match ((Loader_dModules.v_validateImports dtb_u_u1337) dtb_u_u1344) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_ErrC (dtb_u_u1345)) in dtb_u_u1347)
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> (let dtb_u_u1357 = ((((((v_implicitPrelude_u_udirect dtb_u_u1305) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1308)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308)) dtb_u_u1337) dtb_u_u1344) dtb_u_u1316) in (match dtb_u_u1357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1358) -> (let dtb_u_u1360 = (Base_dDiag.C_Check_ErrC (dtb_u_u1358)) in dtb_u_u1360)
  | Base_dDiag.C_Check_OkC (dtb_u_u1362) -> (let dtb_u_u1370 = (((((((((v_loadAll_u_udirect dtb_u_u1305) v_loaderFuel) dtb_u_u1334) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308)) (Loader_dModules.v_isAppSourcePath dtb_u_u1309)) dtb_u_u1311) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1344) ((B_dData_dList.v_append dtb_u_u1362) ((v_preloadedImports (v_rootExportsOf dtb_u_u1308)) dtb_u_u1311)))) dtb_u_u1316) in (match dtb_u_u1370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1371) -> (let dtb_u_u1373 = (Base_dDiag.C_Check_ErrC (dtb_u_u1371)) in dtb_u_u1373)
  | Base_dDiag.C_Check_OkC (dtb_u_u1375) -> (let dtb_u_u1376 = ((Loader_dModules.v_normalizeImports dtb_u_u1375) dtb_u_u1344) in (match (v_withSelectors dtb_u_u1330) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (let dtb_u_u1379 = (Base_dDiag.C_Check_ErrC (dtb_u_u1377)) in dtb_u_u1379)
  | Base_dDiag.C_Check_OkC (dtb_u_u1381) -> (match (((((((v_computeExports dtb_u_u1375) dtb_u_u1337) dtb_u_u1327) dtb_u_u1376) dtb_u_u1330) dtb_u_u1331) dtb_u_u1332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1382) -> (let dtb_u_u1384 = (Base_dDiag.C_Check_ErrC (dtb_u_u1382)) in dtb_u_u1384)
  | Base_dDiag.C_Check_OkC (dtb_u_u1386) -> (let dtb_u_u1387 = dtb_u_u1329 in (let dtb_u_u1389 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1308)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1362; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1337; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1376; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1362; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1381; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1386; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1387; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1376) ((B_dData_dList.v_append dtb_u_u1339) dtb_u_u1332)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1337) dtb_u_u1333); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1386); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1326; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1381) }, dtb_u_u1375)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1308); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1389))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_loadProjectSourceWithPreloaded_u_udirect dtb_u_u1305) dtb_u_u1308) dtb_u_u1309) dtb_u_u1310) dtb_u_u1311) dtb_u_u1316)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1146 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((((((v_loadProjectSourceWithPreloaded_u_udirect nFs) ctx) label) source) preloaded) _u_ueffTok) else (let dtb_u_u1319 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1319 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1320) -> (let dtb_u_u1322 = (Base_dDiag.C_Check_ErrC (dtb_u_u1320)) in dtb_u_u1322)
  | Base_dDiag.C_Check_OkC (dtb_u_u1324) -> (let dtb_u_u1325 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1324) in (let dtb_u_u1326 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1324) in (let dtb_u_u1327 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1328 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1329 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1330 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1331 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1332 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1333 = (dtb_u_u1325).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1334 = (v_rootSetFor ctx) in (let dtb_u_u1335 = dtb_u_u1327 in (match dtb_u_u1335 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1336) -> (match dtb_u_u1336 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1337; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1338; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1339; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1340; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1341; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1342; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1343 } -> (let dtb_u_u1344 = ((v_namespaceImportsOf dtb_u_u1328) dtb_u_u1332) in (match ((Loader_dModules.v_validateImports dtb_u_u1337) dtb_u_u1344) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1345) -> (let dtb_u_u1347 = (Base_dDiag.C_Check_ErrC (dtb_u_u1345)) in dtb_u_u1347)
  | Base_dDiag.C_Check_OkC (dtb_u_u1349) -> (let dtb_u_u1357 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1337) dtb_u_u1344) _u_ueffTok) in (match dtb_u_u1357 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1358) -> (let dtb_u_u1360 = (Base_dDiag.C_Check_ErrC (dtb_u_u1358)) in dtb_u_u1360)
  | Base_dDiag.C_Check_OkC (dtb_u_u1362) -> (let dtb_u_u1370 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1334) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1344) ((B_dData_dList.v_append dtb_u_u1362) ((v_preloadedImports (v_rootExportsOf ctx)) preloaded)))) _u_ueffTok) in (match dtb_u_u1370 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1371) -> (let dtb_u_u1373 = (Base_dDiag.C_Check_ErrC (dtb_u_u1371)) in dtb_u_u1373)
  | Base_dDiag.C_Check_OkC (dtb_u_u1375) -> (let dtb_u_u1376 = ((Loader_dModules.v_normalizeImports dtb_u_u1375) dtb_u_u1344) in (match (v_withSelectors dtb_u_u1330) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1377) -> (let dtb_u_u1379 = (Base_dDiag.C_Check_ErrC (dtb_u_u1377)) in dtb_u_u1379)
  | Base_dDiag.C_Check_OkC (dtb_u_u1381) -> (match (((((((v_computeExports dtb_u_u1375) dtb_u_u1337) dtb_u_u1327) dtb_u_u1376) dtb_u_u1330) dtb_u_u1331) dtb_u_u1332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1382) -> (let dtb_u_u1384 = (Base_dDiag.C_Check_ErrC (dtb_u_u1382)) in dtb_u_u1384)
  | Base_dDiag.C_Check_OkC (dtb_u_u1386) -> (let dtb_u_u1387 = dtb_u_u1329 in (let dtb_u_u1389 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1362; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1337; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1376; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1362; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1381; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1386; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1387; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1376) ((B_dData_dList.v_append dtb_u_u1339) dtb_u_u1332)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1337) dtb_u_u1333); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1386); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1326; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1381) }, dtb_u_u1375)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1389))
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
))))))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1142 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1142 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((((((v_loadModuleSourceWithPreloaded_u_udirect nFs) ctx) label) source) B_dData_dList.C_List_Nil) _u_ueffTok))

# 1220 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1397 : string) (dtb_u_u1400 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1401 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1402 : string) (dtb_u_u1403 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1403 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1404; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1405; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1406; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1407; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1408; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1409; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1410 } -> (let dtb_u_u1411 = ((v_namespaceImportsOf dtb_u_u1405) dtb_u_u1409) in (let dtb_u_u1412 = (let dtb_u_u1447 = dtb_u_u1404 in (match dtb_u_u1447 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1448) -> (match dtb_u_u1448 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1449; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1450; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1451; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1452; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1453; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1454; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1455 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1449; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1449 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1402; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1413 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1412) in (let dtb_u_u1414 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1412) in (let dtb_u_u1415 = (v_rootSetFor dtb_u_u1400) in (match ((Loader_dModules.v_validateImports dtb_u_u1413) dtb_u_u1411) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1416) -> (let dtb_u_u1418 = (Base_dDiag.C_Check_ErrC (dtb_u_u1416)) in (Obj.repr ((fun (dtb_u_u1419 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1418))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1420) -> (Obj.repr ((fun (dtb_u_u1425 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1428 = ((((((v_implicitPrelude_u_udirect dtb_u_u1397) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1400)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1400)) dtb_u_u1414) dtb_u_u1411) dtb_u_u1425) in (match dtb_u_u1428 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1429) -> (let dtb_u_u1431 = (Base_dDiag.C_Check_ErrC (dtb_u_u1429)) in dtb_u_u1431)
  | Base_dDiag.C_Check_OkC (dtb_u_u1433) -> (let dtb_u_u1441 = (((((((((v_loadAll_u_udirect dtb_u_u1397) v_loaderFuel) dtb_u_u1415) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1400)) (Loader_dModules.v_isAppSourcePath dtb_u_u1402)) dtb_u_u1401) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1411) dtb_u_u1433)) dtb_u_u1425) in (let dtb_u_u1443 = (match dtb_u_u1441 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1445) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1445))
  | Base_dDiag.C_Check_OkC (dtb_u_u1446) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1446; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1446) ((B_dData_dList.v_append dtb_u_u1411) dtb_u_u1433)) dtb_u_u1406) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1443))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1220 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1404; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1405; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1406; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1407; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1408; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1409; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1410 } -> (let dtb_u_u1411 = ((v_namespaceImportsOf dtb_u_u1405) dtb_u_u1409) in (let dtb_u_u1412 = (let dtb_u_u1447 = dtb_u_u1404 in (match dtb_u_u1447 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1448) -> (match dtb_u_u1448 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1449; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1450; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1451; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1452; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1453; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1454; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1455 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1449; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1449 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1413 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1412) in (let dtb_u_u1414 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1412) in (let dtb_u_u1415 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1413) dtb_u_u1411) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1416) -> (let dtb_u_u1418 = (Base_dDiag.C_Check_ErrC (dtb_u_u1416)) in dtb_u_u1418)
  | Base_dDiag.C_Check_OkC (dtb_u_u1420) -> (let dtb_u_u1428 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1414) dtb_u_u1411) _u_ueffTok) in (match dtb_u_u1428 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1429) -> (let dtb_u_u1431 = (Base_dDiag.C_Check_ErrC (dtb_u_u1429)) in dtb_u_u1431)
  | Base_dDiag.C_Check_OkC (dtb_u_u1433) -> (let dtb_u_u1441 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1415) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) (Loader_dModules.v_isAppSourcePath mc2)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1411) dtb_u_u1433)) _u_ueffTok) in (let dtb_u_u1443 = (match dtb_u_u1441 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1445) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1445))
  | Base_dDiag.C_Check_OkC (dtb_u_u1446) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1446; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1446) ((B_dData_dList.v_append dtb_u_u1411) dtb_u_u1433)) dtb_u_u1406) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1443))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1208 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1456 : string) (dtb_u_u1459 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1460 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1461 : string) (dtb_u_u1462 : string) -> (Obj.repr ((fun (dtb_u_u1467 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1470 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1456) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1461) dtb_u_u1462) dtb_u_u1467) in (match dtb_u_u1470 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1471) -> (let dtb_u_u1473 = (Base_dDiag.C_Check_ErrC (dtb_u_u1471)) in dtb_u_u1473)
  | Base_dDiag.C_Check_OkC (dtb_u_u1475) -> ((((((v_fixitiesFromParsed_u_udirect dtb_u_u1456) dtb_u_u1459) dtb_u_u1460) dtb_u_u1461) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1475)) dtb_u_u1467)
  | _ -> failwith "DT: impossible branch"
))))))

# 1208 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1470 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1470 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1471) -> (let dtb_u_u1473 = (Base_dDiag.C_Check_ErrC (dtb_u_u1471)) in dtb_u_u1473)
  | Base_dDiag.C_Check_OkC (dtb_u_u1475) -> ((((((v_fixitiesFromParsed_u_udirect nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1475)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1250 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1476 : string) (dtb_u_u1479 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1480 : string) (dtb_u_u1481 : string) -> (Obj.repr ((fun (dtb_u_u1486 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1489 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1476) dtb_u_u1479) B_dData_dList.C_List_Nil) dtb_u_u1480) dtb_u_u1481) dtb_u_u1486) in (let dtb_u_u1491 = (match dtb_u_u1489 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1493) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1493))
  | Base_dDiag.C_Check_OkC (dtb_u_u1494) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1494)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1491))))))

# 1250 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1489 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1491 = (match dtb_u_u1489 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1493) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1493))
  | Base_dDiag.C_Check_OkC (dtb_u_u1494) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1494)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1491)))

# 1445 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1368 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (((dtp_arrayInsertAt [||]) 0) (imp).Frontend_dAst.f_Import_importName))))

# 1466 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (match dtb__618 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__619, dtb__620) -> (B_dData_dList.C_List__x58__x58_ (dtb__619, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__621) -> (B_dData_dList.C_List__x58__x58_ (dtb__621, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__622) -> (B_dData_dList.C_List__x58__x58_ (dtb__622, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__623, dtb__624) -> dtb__624
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1455 "Vuna/Compiler/Loader/Flatten.vuna"
let v_insertGlobalName = (fun (keep : bool) (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (((B_dData_dList.v_foldl (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (e : string) -> (if (if keep then true else (e <> Base_dIntrinsics.v_interpMethodName)) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) e) true) t) else t))) tbl) (v_expandGlobalName n)))

# 1477 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1481 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyExportTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__625, dtb__626) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (v_exportTargetOf dtb__625)) mc0) then true else ((v_anyExportTargetIn mc0) dtb__626))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1357 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc5 : string B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__627, dtb__628) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOfIn mc0) (Frontend_dAst.v_importName dtb__627))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__627)) mc5) then true else ((v_anyExportTargetIn mc2) es)) then true else (((v_importProvidesUsedFixity mc3) mc1) dtb__627)) then true else (((v_importProvidesDeclaredFixity mc4) mc1) dtb__627)) then true else ((v_moduleDeclaresInstance mc1) dtb__627)) in ((Base_dCommon.v_bind (((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) mc5) dtb__628)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__627), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1508 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__629, dtb__630, dtb__631, dtb__632, dtb__633, dtb__634, dtb__635) -> dtb__632
  | Frontend_dAst.C_Decl_DData (dtb__636, dtb__637, dtb__638, dtb__639, dtb__640, dtb__641, dtb__642, dtb__643, dtb__644, dtb__645) -> dtb__640
  | _ -> B_dData_dList.C_List_Nil
))

# 1513 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__646, dtb__647) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__648, dtb__649) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__650, dtb__651, dtb__652) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__653, dtb__654, dtb__655) -> ((mc0 mc1) dtb__653)
  | Frontend_dAst.C_Expr_EField (dtb__656, dtb__657, dtb__658) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__659, dtb__660, dtb__661, dtb__662) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__663, dtb__664, dtb__665) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__666, dtb__667, dtb__668, dtb__669) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__670, dtb__671, dtb__672, dtb__673, dtb__674, dtb__675) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__676, dtb__677, dtb__678) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__679, dtb__680, dtb__681) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__682, dtb__683) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__684, dtb__685) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__686, dtb__687) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__688, dtb__689) -> ((mc0 mc1) dtb__688)
  | _ -> failwith "DT: impossible branch"
))

# 1530 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStepWith = (fun mc0 mc1 (mc2 : Frontend_dAst.t_Pat) -> (match mc2 with
  | Frontend_dAst.C_Pat_PRecord (dtb__690, dtb__691, dtb__692) -> ((mc0 mc1) dtb__690)
  | Frontend_dAst.C_Pat_PStr (dtb__693, dtb__694) -> mc1
  | Frontend_dAst.C_Pat_PInt (dtb__695, dtb__696) -> mc1
  | Frontend_dAst.C_Pat_PCon (dtb__697, dtb__698, dtb__699) -> ((mc0 mc1) dtb__697)
  | Frontend_dAst.C_Pat_PWild (dtb__700) -> mc1
  | Frontend_dAst.C_Pat_PAs (dtb__701, dtb__702, dtb__703) -> mc1
  | Frontend_dAst.C_Pat_PVar (dtb__704, dtb__705) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1489 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefFold = (fun f acc (d : Frontend_dAst.t_Decl) -> (let acc1 = ((((Frontend_dAstWalk.v_foldDecl (v_exprRefStepWith f)) (v_patRefStepWith f)) acc) d) in (((B_dData_dList.v_foldl f) acc1) (v_declExtraNames d))))

# 1451 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalTbl = (fun (keepInterp : bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (v_insertGlobalName keepInterp)) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1496 "Vuna/Compiler/Loader/Flatten.vuna"
let v_anyDeclRef = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (found : bool) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (acc : bool) (n : string) -> (if acc then true else (pred n)))) found) d))) false) decls))

# 1501 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefTbl = (fun (pred : (string) -> bool) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (((B_dData_dList.v_foldl (fun (tbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Frontend_dAst.t_Decl) -> (((v_declRefFold (fun (t : (string, bool) B_dContainer_dHashMap.t_HashMap) (n : string) -> (if (pred n) then (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) true) t) else t))) tbl) d))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) decls))

# 1324 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in (let interpRef = ((v_anyDeclRef (fun (n : string) -> (if (n = "interp") then true else (n = Base_dIntrinsics.v_interpMethodName)))) sourceDecls) in (let nameSet = ((v_declGlobalTbl interpRef) decls) in (let sourceNames = ((v_declRefTbl (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) fixitySet))) sourceDecls) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (((((((v_unusedImportWarningsGo tbl) modules) nameSet) sourceNames) decls) reexports) imports))))))))))))

# 1308 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let m2 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances } in (let modules2 = (B_dData_dList.C_List__x58__x58_ (m2, rest)) in (let tbl2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf m)) m2) tbl) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWithTbl release) tbl2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((v_unusedImportWarnings tbl2) modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns })))))))))))))

# 1294 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc3 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__706, dtb__707) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__706)) mc1) then ((Base_dCommon.v_bind ((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__706)) mc2)) dtb__707)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__706, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__706).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__706, dtb__707))) dtb__706))) (Loader_dModules.v_moduleDeclsOf dtb__706))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_resolveModuleGo mc0) mc2) dtb__706) dtb__707) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__706)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind ((((v_resolveModulesKeep mc0) mc1) ((((B_dContainer_dHashMap.v_remove B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Loader_dModules.v_moduleNameOf dtb__706)) mc2)) dtb__707)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1281 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__708; Loader_dModules.f_Project_projectEntryImports = dtb__709; Loader_dModules.f_Project_projectImplicitImports = dtb__710; Loader_dModules.f_Project_projectModules = dtb__711; Loader_dModules.f_Project_projectEntryPkg = dtb__712; Loader_dModules.f_Project_projectEntryFixities = dtb__713; Loader_dModules.f_Project_projectEntryName = dtb__714; Loader_dModules.f_Project_projectEntryModule = dtb__715; Loader_dModules.f_Project_projectEntryFacts = dtb__716 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__711) dtb__713) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__711) ((B_dData_dList.v_append dtb__709) dtb__710)) dtb__713) in (let tbl = (Loader_dModules.v_moduleTblOf dtb__711) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__716) entryVisible)) dtb__708)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__714) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__711) dtb__712) dtb__715) ((B_dData_dList.v_append dtb__709) dtb__710)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> ((((((v_unusedImportWarnings tbl) dtb__711) dtb__709) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModulesKeep mc0) mc1) tbl) dtb__711)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ f_ResolvedProject_rpWarnings = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); f_ResolvedProject_rpDecls = entryDecls; f_ResolvedProject_rpModules = (B_dData_dTuple_dOps.v_firstOf p2) })))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1269 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1273 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 733 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__717; f_RootSet_rootsDep = dtb__718; f_RootSet_rootsEntry = dtb__719; f_RootSet_rsEntryModule = dtb__720; f_RootSet_rsPackageName = dtb__721 } -> dtb__717
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__722; f_RootSet_rootsDep = dtb__723; f_RootSet_rootsEntry = dtb__724; f_RootSet_rsEntryModule = dtb__725; f_RootSet_rsPackageName = dtb__726 } -> dtb__723
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__727; f_RootSet_rootsDep = dtb__728; f_RootSet_rootsEntry = dtb__729; f_RootSet_rsEntryModule = dtb__730; f_RootSet_rsPackageName = dtb__731 } -> dtb__729
  | _ -> failwith "DT: impossible branch"
))

# 738 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__732; f_RootSet_rootsDep = dtb__733; f_RootSet_rootsEntry = dtb__734; f_RootSet_rsEntryModule = dtb__735; f_RootSet_rsPackageName = dtb__736 } -> dtb__735
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__737; f_RootSet_rootsDep = dtb__738; f_RootSet_rootsEntry = dtb__739; f_RootSet_rsEntryModule = dtb__740; f_RootSet_rsPackageName = dtb__741 } -> dtb__741
  | _ -> failwith "DT: impossible branch"
))

# 1263 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rpWarnings = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__742; f_ResolvedProject_rpDecls = dtb__743; f_ResolvedProject_rpModules = dtb__744 } -> dtb__742
  | _ -> failwith "DT: impossible branch"
))

# 1264 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rpDecls = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__745; f_ResolvedProject_rpDecls = dtb__746; f_ResolvedProject_rpModules = dtb__747 } -> dtb__746
  | _ -> failwith "DT: impossible branch"
))

# 1265 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rpModules = (fun (p : t_ResolvedProject) -> (match p with
  | { f_ResolvedProject_rpWarnings = dtb__748; f_ResolvedProject_rpDecls = dtb__749; f_ResolvedProject_rpModules = dtb__750 } -> dtb__750
  | _ -> failwith "DT: impossible branch"
))
