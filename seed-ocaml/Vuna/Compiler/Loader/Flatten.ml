open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rsEntryModule : string }

# 63 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseWith = (fun (mode : Frontend_dParser_dSupport.t_ParseMode) (path : string) (src : string) (toks : Frontend_dLexer.t_PTok B_dData_dList.t_List) -> (match ((Base_dObs.v_obsPure "vuna.parse.syntax") (fun (_u : int) -> ((((Frontend_dParser.v_parseSourceRecoveringTokens path) src) mode) toks))) with
  | Base_dDiag.C_Check_ErrC (dtb__0) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb__0)))
  | Base_dDiag.C_Check_OkC (dtb__1) -> (let parsed = (B_dData_dPair.v_firstOf (B_dData_dPair.v_firstOf dtb__1)) in (let surface = (B_dData_dPair.v_secondOf (B_dData_dPair.v_firstOf dtb__1)) in (let errs = (B_dData_dPair.v_secondOf dtb__1) in (match errs with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = parsed; B_dData_dPair.f_Pair_second = surface }))
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withChildren dtb__3) dtb__2)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPathMode = (fun (dtb_u_u13 : string) (dtb_u_u16 : Frontend_dParser_dSupport.t_ParseMode) (dtb_u_u17 : string) (dtb_u_u18 : string) -> (match ((Base_dObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource dtb_u_u18))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty dtb_u_u17) dtb_u_u20))) in (Obj.repr ((fun (dtb_u_u23 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u22))))
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith dtb_u_u16) dtb_u_u17) dtb_u_u18) dtb_u_u24) in (Obj.repr ((fun (dtb_u_u27 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u26))))
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPathMode_u_udirect = (fun (nFs : string) (mode : Frontend_dParser_dSupport.t_ParseMode) (path : string) (src : string) _u_ueffTok -> (match ((Base_dObs.v_obsPure "vuna.parse.lex") (fun (dtb_u_u19 : int) -> (Frontend_dLexer.v_lexSource src))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u20) -> (let dtb_u_u22 = (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withSpanFileIfEmpty path) dtb_u_u20))) in dtb_u_u22)
  | Base_dDiag.C_Check_OkC (dtb_u_u24) -> (let dtb_u_u26 = ((((v_parseWith mode) path) src) dtb_u_u24) in dtb_u_u26)
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPath = (fun nFs -> ((v_parseFileWithPathMode nFs) Frontend_dParser_dSupport.C_ParseMode_PmStrict))

# 51 "Vuna/Compiler/Loader/Flatten.vuna"
let v_parseFileWithPath_u_udirect = (fun _u_ueta0 _u_ueta1 _u_ueta2 _u_ueffTok -> ((Obj.magic (((v_parseFileWithPath _u_ueta0) _u_ueta1) _u_ueta2)) _u_ueffTok))

# 89 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeFixitiesGo = (fun (mc0 : (string, Frontend_dAst.t_FixityDecl) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (let key = (B_dData_dPair.v_firstOf dtb__6) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (((v_dedupeFixitiesGo dtb__7) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__7) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_secondOf dtb__6), mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureFuel = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((1 + (B_dData_dList.v_length imports)) + (((B_dData_dList.v_foldl (fun (n : int) (m : Loader_dModules.t_Module) -> (n + (B_dData_dList.v_length (Loader_dModules.v_moduleAllImportsOf m))))) 0) modules)))

# 132 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_fixityClosureGo = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (names : string B_dData_dList.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (fuel <= 0) then { B_dData_dPair.f_Pair_first = seen; B_dData_dPair.f_Pair_second = acc } else (match names with
  | B_dData_dList.C_List_Nil -> { B_dData_dPair.f_Pair_first = seen; B_dData_dPair.f_Pair_second = acc }
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (match ((Loader_dModules.v_resolveModuleName modules) dtb__9) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__11) seen) then (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) seen) acc) else (match ((Loader_dModules.v_findModule modules) dtb__11) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__12) -> (let seen2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__11) true) seen) in (let inner = (((((v_fixityClosureGo (fuel - 1)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) (Loader_dModules.v_moduleAllImportsOf dtb__12))) seen2) acc) in (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) (B_dData_dPair.v_firstOf inner)) (B_dData_dList.C_List__x58__x58_ (dtb__12, (B_dData_dPair.v_secondOf inner))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 112 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))))

# 155 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dSource.v_spanFile sp); ":"; (string_of_int (Base_dSource.v_spanStartLine sp)); ":"; (string_of_int (Base_dSource.v_spanStartCol sp))])))

# 82 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dPair.f_Pair_first = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dPair.f_Pair_second = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dPair.f_Pair_first = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dPair.f_Pair_second = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 101 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 106 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 163 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnData = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__13 with
  | Frontend_dAst.C_Decl_DData (dtb__15, dtb__16, dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23, dtb__24) -> (if (dtb__15 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__15; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__18) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DRecord (dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30, dtb__31) -> (if (dtb__25 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__25; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__25, B_dData_dList.C_List_Nil)) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DClass (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> (if (dtb__32 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__32; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__35) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DAxiom (dtb__37, dtb__38, dtb__39) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DExtern (dtb__40, dtb__41, dtb__42, dtb__43) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DSig (dtb__44, dtb__45, dtb__46, dtb__47) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DFun (dtb__48, dtb__49, dtb__50, dtb__51) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DInstance (dtb__52, dtb__53, dtb__54, dtb__55) -> ((v_findOwnData mc0) dtb__14)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__56 with
  | Frontend_dAst.C_Decl_DFun (dtb__58, dtb__59, dtb__60, dtb__61) -> (if (dtb__58 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DSig (dtb__62, dtb__63, dtb__64, dtb__65) -> (if (dtb__62 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DAxiom (dtb__66, dtb__67, dtb__68) -> (if (dtb__66 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DExtern (dtb__69, dtb__70, dtb__71, dtb__72) -> (if (dtb__69 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DData (dtb__73, dtb__74, dtb__75, dtb__76, dtb__77, dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> ((v_findOwnFn mc0) dtb__57)
  | Frontend_dAst.C_Decl_DRecord (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87, dtb__88, dtb__89) -> ((v_findOwnFn mc0) dtb__57)
  | Frontend_dAst.C_Decl_DClass (dtb__90, dtb__91, dtb__92, dtb__93, dtb__94) -> ((v_findOwnFn mc0) dtb__57)
  | Frontend_dAst.C_Decl_DInstance (dtb__95, dtb__96, dtb__97, dtb__98) -> ((v_findOwnFn mc0) dtb__57)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_kindEndsInType = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__99, dtb__100) -> (if (dtb__99 = "Type") then true else false)
  | Frontend_dAst.C_Expr_EApp (dtb__101, dtb__102, dtb__103) -> (match dtb__101 with
  | Frontend_dAst.C_Expr_EVar (dtb__104, dtb__105) -> (if (dtb__104 = "->") then (match dtb__102 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__107 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__109 with
  | B_dData_dList.C_List_Nil -> (v_kindEndsInType dtb__108)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EPi (dtb__110, dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> (v_kindEndsInType dtb__114)
  | _ -> false
))

# 196 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (match dtb__116 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__118, dtb__119, dtb__120) -> (if (dtb__118 = mc0) then (v_kindEndsInType dtb__119) else ((v_typeKindAxiom mc0) dtb__117))
  | _ -> ((v_typeKindAxiom mc0) dtb__117)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (if ((Frontend_dAst.v_ctorName dtb__121) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__121))) else ((v_findCtorNamed mc0) dtb__122))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__125; Frontend_dAst.f_ClassMethod_classMethodType = dtb__126; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__127 } -> (if (dtb__125 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__125)) else ((v_findMethodNamed mc0) dtb__124))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (match dtb__128 with
  | Frontend_dAst.C_Decl_DData (dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dPair.f_Pair_first = dtb__130; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__133))) ((v_findOwnCtorNames mc0) dtb__129))
  | Frontend_dAst.C_Decl_DRecord (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> (if (dtb__140 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__140; B_dData_dPair.f_Pair_second = dtb__140 }, ((v_findOwnCtorNames mc0) dtb__129))) else ((v_findOwnCtorNames mc0) dtb__129))
  | Frontend_dAst.C_Decl_DClass (dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dPair.f_Pair_first = dtb__147; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_classMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc0))) dtb__150))) ((v_findOwnCtorNames mc0) dtb__129))
  | Frontend_dAst.C_Decl_DAxiom (dtb__152, dtb__153, dtb__154) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DExtern (dtb__155, dtb__156, dtb__157, dtb__158) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DSig (dtb__159, dtb__160, dtb__161, dtb__162) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DFun (dtb__163, dtb__164, dtb__165, dtb__166) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DInstance (dtb__167, dtb__168, dtb__169, dtb__170) -> ((v_findOwnCtorNames mc0) dtb__129)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__171; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__171); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__172)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__173; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__173); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__174)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 264 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : string) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (match dtb__175 with
  | Frontend_dAst.C_Decl_DData (dtb__177, dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186) -> (if (dtb__177 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__177; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__177); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__177) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__180)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191, dtb__192, dtb__193) -> (if (dtb__187 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__187; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__187); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__187) (B_dData_dList.C_List__x58__x58_ (dtb__187, B_dData_dList.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__187)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3))
  | Frontend_dAst.C_Decl_DClass (dtb__194, dtb__195, dtb__196, dtb__197, dtb__198) -> (if (dtb__194 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__194; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__194); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__194) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__197)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__199, dtb__200, dtb__201) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DExtern (dtb__202, dtb__203, dtb__204, dtb__205) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__206, dtb__207, dtb__208, dtb__209) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__210, dtb__211, dtb__212, dtb__213) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__214, dtb__215, dtb__216, dtb__217) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__218, dtb__219) -> (if (if (if ((dtb__218).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__218).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__218).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__218, ((v_ctorEntriesOfType mc0) dtb__219))) else ((v_ctorEntriesOfType mc0) dtb__219))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | Frontend_dAst.C_Decl_DRecord (dtb__222, dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228) -> (if (dtb__222 = mc0) then true else ((v_isRecordDecl mc0) dtb__221))
  | _ -> ((v_isRecordDecl mc0) dtb__221)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 323 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isRecordTarget = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot target)) with
  | { B_dData_dPair.f_Pair_first = dtb__229; B_dData_dPair.f_Pair_second = dtb__230 } -> (let m = (Base_dSource.v_joinDots dtb__229) in (if (m = prefix) then ((v_isRecordDecl dtb__230) decls) else (let nd_uscrut9 = ((Loader_dModules.v_findModule modules) m) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (match dtb__231 with
  | { Loader_dModules.f_Module_moduleNameOf = dtb__232; Loader_dModules.f_Module_modulePackageOf = dtb__233; Loader_dModules.f_Module_moduleImportsOf = dtb__234; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb__235; Loader_dModules.f_Module_moduleDeclsOf = dtb__236; Loader_dModules.f_Module_moduleExportsOf = dtb__237; Loader_dModules.f_Module_moduleFixitiesOf = dtb__238; Loader_dModules.f_Module_moduleReexportsOf = dtb__239; Loader_dModules.f_Module_moduleOpaqueOf = dtb__240; Loader_dModules.f_Module_moduleExportIndexOf = dtb__241; Loader_dModules.f_Module_moduleFixFactsOf = dtb__242; Loader_dModules.f_Module_moduleHasInstances = dtb__243 } -> ((v_isRecordDecl dtb__230) dtb__236)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Loader/Flatten.vuna"
let v_typeRefDominates = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__245; Loader_dModules.f_ExportRef_refTarget = dtb__246; Loader_dModules.f_ExportRef_refParent = dtb__247 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match dtb__248 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__249; Loader_dModules.f_ExportRef_refTarget = dtb__250; Loader_dModules.f_ExportRef_refParent = dtb__251 } -> (if (if (if (dtb__245 = "type") then (dtb__249 = "ctor") else false) then (dtb__246 = dtb__250) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__246) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Loader/Flatten.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (match dtb__252 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__253; Loader_dModules.f_ExportRef_refTarget = dtb__254; Loader_dModules.f_ExportRef_refParent = dtb__255 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__253; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__254; Loader_dModules.f_ExportEntry_parent = dtb__255 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedTypeRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dPair.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (match dtb__256 with
  | { B_dData_dPair.f_Pair_first = dtb__257; B_dData_dPair.f_Pair_second = dtb__258 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__257); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 390 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (match dtb__259 with
  | Frontend_dAst.C_Decl_DData (dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266, dtb__267, dtb__268, dtb__269, dtb__270) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__261) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__264)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__260))
  | Frontend_dAst.C_Decl_DRecord (dtb__271, dtb__272, dtb__273, dtb__274, dtb__275, dtb__276, dtb__277) -> (if (dtb__271 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__271) (B_dData_dList.C_List__x58__x58_ (dtb__271, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__260))
  | Frontend_dAst.C_Decl_DClass (dtb__278, dtb__279, dtb__280, dtb__281, dtb__282) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__278) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__281)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__260))
  | Frontend_dAst.C_Decl_DAxiom (dtb__283, dtb__284, dtb__285) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DExtern (dtb__286, dtb__287, dtb__288, dtb__289) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DSig (dtb__290, dtb__291, dtb__292, dtb__293) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DFun (dtb__294, dtb__295, dtb__296, dtb__297) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DInstance (dtb__298, dtb__299, dtb__300, dtb__301) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef2 = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingValue modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (let e = (B_dData_dPair.v_secondOf p) in (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | B_dData_dList.C_List__x58__x58_ (dtb__302, dtb__303) -> (match dtb__303 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__302).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__302).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 361 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__306); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 modules) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 415 "Vuna/Compiler/Loader/Flatten.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 446 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 450 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 466 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 523 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (if ((Frontend_dAst.v_importName dtb__309) = mc1) then true else ((v_hasImportOf dtb__310) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 514 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__311, dtb__312) -> (match dtb__311 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__313, dtb__314, dtb__315) -> (if (if ((v_hasImportOf mc0) dtb__313) then true else ((v_hasImportOf mc2) dtb__313)) then (((v_namespaceImportsGo mc0) dtb__312) mc2) else (((v_namespaceImportsGo mc0) dtb__312) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__313; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__314; Frontend_dAst.f_Import_importRef = dtb__315 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__312) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 122 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 535 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__317 with
  | B_dData_dList.C_List_Nil -> dtb__316
  | _ -> (String.concat "" [dtb__316; ", "; (v_joinCommaNames dtb__317)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (match dtb__319 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__318))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 418 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportBare = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__320; B_dData_dPair.f_Pair_second = dtb__321 } -> (match dtb__320 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_ownOrImportedTypeRef modules) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_ownOrImportedValueRef modules) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__322) -> (Base_dDiag.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__323) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__324) -> (if (((((v_typeRefDominates modules) decls) prefix) tr) vr) then (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__320) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((((((v_exportSelective modules) prefix) m) dtb__321) name) sp))))
)
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTypeAll = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__325; B_dData_dPair.f_Pair_second = dtb__326 } -> (match dtb__325 with
  | B_dData_dList.C_List_Nil -> (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> (Base_dDiag.C_Check_OkC (dtb__327))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (let m = (B_dData_dPair.v_firstOf p) in (let tgt = ((B_dData_dPair.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__325) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportType es) dtb__326) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__326; Loader_dModules.f_ExportEntry_target = (dtb__328).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__328).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dRn.v_rnAt2 sp) (Base_dDiagnostics_dRn.C_RnErr_TypeNotExported (dtb__326, m))) dtb__326) m)
  | _ -> failwith "DT: impossible branch"
))))))
)
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 564 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (if (if ((dtb__329).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__329).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__330) else (B_dData_dList.C_List__x58__x58_ (dtb__329, ((v_filterExportMembers mc0) dtb__330))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportItemEntries = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__331, dtb__332) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__331) (Frontend_dAst.v_nodeRefSpan dtb__332))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__333, dtb__334, dtb__335) -> ((Base_dCommon.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__333) (Frontend_dAst.v_nodeRefSpan dtb__335))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((v_filterExportMembers dtb__334) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__336, dtb__337) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__336) (Frontend_dAst.v_nodeRefSpan dtb__337))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__338, dtb__339, dtb__340) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__338)) (fun (m : string) -> (match dtb__339 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOf mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> (if (dtb__341 = dtb__338) then (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__338) m), B_dData_dList.C_List_Nil)))) else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__338) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__341) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__342, dtb__343) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__342)) (fun (m : string) -> ((Loader_dModules.v_exportsOf mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 575 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 578 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (let key = (v_exportEntryKey dtb__344) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__346) -> (((v_dedupeByFullKey dtb__345) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__345) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__344, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 596 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__347, dtb__348) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__347)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__348)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es)))))
))

# 603 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (match dtb__349 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__350; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__351; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__352; Frontend_dAst.f_ModDecl_modDeclExports = dtb__353; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__354; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__355; Frontend_dAst.f_ModDecl_modDeclRef = dtb__356 } -> (if (dtb__350 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__356)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__350))) dtb__350))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__357, dtb__358) -> (match (dtb__357).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (B_dData_dList.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__357)), ((v_opaqueNamesOf mc0) dtb__358)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__358)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (B_dData_dList.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__357))), ((v_opaqueNamesOf mc0) dtb__358)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 619 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 622 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 632 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 636 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 654 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__361, dtb__362, dtb__363) -> (match dtb__362 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__364) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__361, dtb__364, (Frontend_dAst.v_detachedNodeRef dtb__363)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__361, (Frontend_dAst.v_detachedNodeRef dtb__363)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__361, (Frontend_dAst.v_detachedNodeRef dtb__363)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__365, dtb__366) -> (Frontend_dAst.C_ExportItem_XBare (dtb__365, (Frontend_dAst.v_detachedNodeRef dtb__366)))
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Loader/Flatten.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (extraExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (extraReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (match dtb__367 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__368; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__369; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__370; Frontend_dAst.f_ModDecl_modDeclExports = dtb__371; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__372; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__373; Frontend_dAst.f_ModDecl_modDeclRef = dtb__374 } -> (if dtb__369 then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__374)) (Base_dDiagnostics_dRn.C_RnErr_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__375) -> (match dtb__375 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__376; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__377; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__378; Frontend_dAst.f_ModDecl_modDeclExports = dtb__379; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__380; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__381; Frontend_dAst.f_ModDecl_modDeclRef = dtb__382 } -> (if dtb__377 then (((((v_explicitExports modules) prefix) decls) imports) dtb__378) else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 664 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 684 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__383) = mc1) then (dtb__383).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__384) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__386 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 689 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u636 : string) (dtb_u_u639 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u640 : string) -> (Obj.repr ((fun (dtb_u_u645 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u648 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u636) dtb_u_u639) "Prelude") dtb_u_u640) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u645) in (let dtb_u_u649 = (B_dData_dPair.v_firstOf dtb_u_u648) in (let dtb_u_u651 = ((v_implicitPreludeDeps dtb_u_u640) ((B_dData_dList.v_filter (fun (dtb_u_u653 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u653))) <> dtb_u_u640))) dtb_u_u649)) in dtb_u_u651)))))))

# 689 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u648 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u649 = (B_dData_dPair.v_firstOf dtb_u_u648) in (let dtb_u_u651 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u653 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u653))) <> importerPkg))) dtb_u_u649)) in dtb_u_u651))))

# 673 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u654 : string) (dtb_u_u657 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u658 : string) (dtb_u_u659 : string) (dtb_u_u660 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u657) dtb_u_u658)) then (let dtb_u_u662 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u663 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u662)))) else (if (dtb_u_u659 = "Prelude") then (let dtb_u_u665 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u666 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u665)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u660)) then (let dtb_u_u668 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u669 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u668)))) else (((v_implicitPreludeFrom dtb_u_u654) dtb_u_u657) dtb_u_u658)))))

# 673 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u662 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u662) else (if (currentName = "Prelude") then (let dtb_u_u665 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u665) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u668 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u668) else ((Obj.magic (((v_implicitPreludeFrom nFs) roots) importerPkg)) _u_ueffTok)))))

# 707 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 711 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 716 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 728 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (mc0).f_RootSet_rootsLib))

# 733 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsEntry = ((B_dData_dList.v_append lib) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__389), B_dData_dList.C_List_Nil))); f_RootSet_rsEntryModule = "" }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = "" }
  | _ -> failwith "DT: impossible branch"
)))

# 764 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__390, ((v_nsTakeLocal (mc0 - 1)) dtb__391))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 755 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u684 : string) (dtb_u_u687 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u688 : string) (dtb_u_u689 : string B_dData_dList.t_List) (dtb_u_u690 : int) -> (if (dtb_u_u690 < 1) then (let dtb_u_u692 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u693 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u692)))) else (Obj.repr ((fun (dtb_u_u698 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u701 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u684) dtb_u_u687) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u690) dtb_u_u689))) dtb_u_u688) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u698) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u701)) then (let dtb_u_u703 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u690) dtb_u_u689)); B_dData_dPair.f_Pair_second = dtb_u_u690 })) in dtb_u_u703) else ((Obj.magic (((((v_pathPrefixOf dtb_u_u684) dtb_u_u687) dtb_u_u688) dtb_u_u689) (dtb_u_u690 - 1))) dtb_u_u698))))))))
# 755 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u692 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u692) else (let dtb_u_u701 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u701)) then (let dtb_u_u703 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dPair.f_Pair_second = n })) in dtb_u_u703) else ((Obj.magic (((((v_pathPrefixOf nFs) roots) importerPkg) segs) (n - 1))) _u_ueffTok)))))

# 768 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395)) else ((v_nsDropLocal (mc0 - 1)) dtb__395))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u709 : string) (dtb_u_u712 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u713 : string) -> (match dtb_u_u712 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u714, dtb_u_u715) -> (Obj.repr ((fun (dtb_u_u720 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u723 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u709) ((Loader_dModules.v_modulePath dtb_u_u714) dtb_u_u713)) dtb_u_u720) in (if dtb_u_u723 then (let dtb_u_u725 = true in dtb_u_u725) else ((Obj.magic (((v_appModuleExistsIn dtb_u_u709) dtb_u_u715) dtb_u_u713)) dtb_u_u720))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u728 = false in (Obj.repr ((fun (dtb_u_u729 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u728))))
  | _ -> failwith "DT: impossible branch"
))
# 776 "Vuna/Compiler/Loader/Flatten.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u714, dtb_u_u715) -> (let dtb_u_u723 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u714) mc1)) _u_ueffTok) in (if dtb_u_u723 then (let dtb_u_u725 = true in dtb_u_u725) else ((Obj.magic (((v_appModuleExistsIn nFs) dtb_u_u715) mc1)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u728 = false in dtb_u_u728)
  | _ -> failwith "DT: impossible branch"
))

# 773 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 773 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((Obj.magic (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name)) _u_ueffTok))

# 891 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 914 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__400, dtb__401) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 902 "Vuna/Compiler/Loader/Flatten.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dSource.t_Span) -> B_dData_dUnit.t_Unit Base_dDiag.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (match dtb__402 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__403; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__404; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__405; Frontend_dAst.f_ModDecl_modDeclExports = dtb__406; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__407; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__408; Frontend_dAst.f_ModDecl_modDeclRef = dtb__409 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__409)) else (if (dtb__403 <> mc1) then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__409)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__403))) dtb__403) else (if (if (if (if (if dtb__404 then true else (v_notEmptyList dtb__405)) then true else (v_notEmptyList dtb__406)) then true else (v_notEmptyList dtb__407)) then true else (v_notEmptyList dtb__408)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__409)) else (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 1276 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__410, dtb__411) -> (B_dData_dList.C_List__x58__x58_ ((dtb__410).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__411)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1241 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1247 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1291 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__412, dtb__413) -> (if (if (dtb__412 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__412)) then true else ((v_anyNameSuffixIn mc0) dtb__413))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1286 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (if ((v_anyNameSuffixIn dtb__414) mc1) then true else ((v_anyOpDeclared dtb__415) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1312 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (B_dData_dList.C_List__x58__x58_ ((dtb__416).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__417)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1301 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__418, dtb__419, dtb__420, dtb__421) -> (B_dData_dList.C_List__x58__x58_ (dtb__418, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__422, dtb__423, dtb__424, dtb__425) -> (B_dData_dList.C_List__x58__x58_ (dtb__422, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__426, dtb__427, dtb__428) -> (B_dData_dList.C_List__x58__x58_ (dtb__426, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__429, dtb__430, dtb__431, dtb__432) -> (B_dData_dList.C_List__x58__x58_ (dtb__429, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__433, dtb__434, dtb__435, dtb__436) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__437, dtb__438, dtb__439, dtb__440, dtb__441) -> (B_dData_dList.C_List__x58__x58_ (dtb__437, (v_classMethodNames dtb__440)))
  | Frontend_dAst.C_Decl_DRecord (dtb__442, dtb__443, dtb__444, dtb__445, dtb__446, dtb__447, dtb__448) -> (B_dData_dList.C_List__x58__x58_ (dtb__442, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__449, dtb__450, dtb__451, dtb__452, dtb__453, dtb__454, dtb__455, dtb__456, dtb__457, dtb__458) -> (B_dData_dList.C_List__x58__x58_ (dtb__449, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1297 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__459, dtb__460) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__459)) (v_definedNamesOf dtb__460))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1282 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1316 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__461, dtb__462) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__461) mc0) then true else ((v_anyNameIn mc0) dtb__462))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1272 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1325 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> (dtb__463).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1331 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__464, dtb__465) -> (match dtb__464 with
  | Frontend_dAst.C_Decl_DInstance (dtb__466, dtb__467, dtb__468, dtb__469) -> true
  | _ -> (v_anyInstanceDecl dtb__465)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 741 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u840 : string) (dtb_u_u843 : int) (dtb_u_u844 : t_RootSet) (dtb_u_u845 : string) (dtb_u_u846 : bool) (dtb_u_u847 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u848 : string B_dData_dList.t_List) (dtb_u_u849 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u843 <= 0) then (let dtb_u_u851 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u852 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u851)))) else (match dtb_u_u849 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u854 = (Base_dDiag.C_Check_OkC (dtb_u_u847)) in (Obj.repr ((fun (dtb_u_u855 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u854))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u856, dtb_u_u857) -> (Obj.repr ((fun (dtb_u_u862 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u865 = (((((((((v_loadModule_u_udirect dtb_u_u840) (dtb_u_u843 - 1)) dtb_u_u844) dtb_u_u845) dtb_u_u846) dtb_u_u847) dtb_u_u848) dtb_u_u856) dtb_u_u862) in (match dtb_u_u865 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u866) -> (let dtb_u_u868 = (Base_dDiag.C_Check_ErrC (dtb_u_u866)) in dtb_u_u868)
  | Base_dDiag.C_Check_OkC (dtb_u_u870) -> ((Obj.magic ((((((((v_loadAll dtb_u_u840) (dtb_u_u843 - 1)) dtb_u_u844) dtb_u_u845) dtb_u_u846) dtb_u_u870) dtb_u_u848) dtb_u_u857)) dtb_u_u862)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 783 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u871 : string) (dtb_u_u874 : int) (dtb_u_u875 : t_RootSet) (dtb_u_u876 : string) (dtb_u_u877 : bool) (dtb_u_u878 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u879 : string B_dData_dList.t_List) (dtb_u_u880 : Frontend_dAst.t_Import) -> (let dtb_u_u881 = (Frontend_dAst.v_importName dtb_u_u880) in (let dtb_u_u882 = ((v_visibleRootsOf dtb_u_u875) dtb_u_u877) in (if (dtb_u_u874 <= 0) then (let dtb_u_u884 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u885 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u884)))) else (if (if ((dtb_u_u875).f_RootSet_rsEntryModule <> "") then (dtb_u_u881 = (dtb_u_u875).f_RootSet_rsEntryModule) else false) then (let dtb_u_u887 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u880)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u881))) dtb_u_u881)) in (Obj.repr ((fun (dtb_u_u888 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u887)))) else (match ((Loader_dModules.v_findModule dtb_u_u878) dtb_u_u881) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u889) -> (Obj.repr ((fun (dtb_u_u894 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u895 = Obj.obj ((if dtb_u_u877 then (let dtb_u_u898 = false in (Obj.repr ((fun (dtb_u_u899 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u898)))) else (((v_appModuleExists dtb_u_u871) dtb_u_u875) dtb_u_u881))) in (let dtb_u_u900 = (dtb_u_u895 dtb_u_u894) in (if dtb_u_u900 then (let dtb_u_u902 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u880)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u881, (Loader_dModules.v_joinRootDirs dtb_u_u882)))) dtb_u_u881) (Loader_dModules.v_joinRootDirs dtb_u_u882))) in dtb_u_u902) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u882) dtb_u_u876) dtb_u_u889) then (let dtb_u_u905 = (Base_dDiag.C_Check_OkC (dtb_u_u878)) in dtb_u_u905) else (let dtb_u_u908 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u880)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u881, (Loader_dModules.v_modulePackageOf dtb_u_u889)))) dtb_u_u881) (Loader_dModules.v_modulePackageOf dtb_u_u889))) in dtb_u_u908))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u881) dtb_u_u879) then (let dtb_u_u911 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u880)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u881) dtb_u_u879)))) ((v_showCycle dtb_u_u881) dtb_u_u879))) in (Obj.repr ((fun (dtb_u_u912 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u911)))) else (if (Loader_dModules.v_validModuleName dtb_u_u881) then (Obj.repr ((fun (dtb_u_u917 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u920 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u871) dtb_u_u882) dtb_u_u881) dtb_u_u876) (Frontend_dAst.v_importSpan dtb_u_u880)) dtb_u_u917) in (match dtb_u_u920 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u921) -> (match (dtb_u_u880).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u923 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u923)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u925) -> (let dtb_u_u933 = ((((((v_pathPrefixOf_u_udirect dtb_u_u871) dtb_u_u882) dtb_u_u876) (Base_dSource.v_splitOnDot dtb_u_u881)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u881)) - 1)) dtb_u_u917) in (let dtb_u_u934 = dtb_u_u933 in (match dtb_u_u934 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u935) -> (match dtb_u_u935 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u936; B_dData_dPair.f_Pair_second = dtb_u_u937 } -> (let dtb_u_u945 = (((((((((v_loadModule_u_udirect dtb_u_u871) (dtb_u_u874 - 1)) dtb_u_u875) dtb_u_u876) dtb_u_u877) dtb_u_u878) dtb_u_u879) { Frontend_dAst.f_Import_importName = dtb_u_u936; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u880)) }) dtb_u_u917) in (match dtb_u_u945 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u946) -> (let dtb_u_u948 = (Base_dDiag.C_Check_ErrC (dtb_u_u946)) in dtb_u_u948)
  | Base_dDiag.C_Check_OkC (dtb_u_u950) -> (match ((Loader_dModules.v_findModule dtb_u_u950) dtb_u_u936) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u952 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u952)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u954) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u950) dtb_u_u936) ((v_nsDropLocal dtb_u_u937) (Base_dSource.v_splitOnDot dtb_u_u881))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u956 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u956)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u958) -> ((Obj.magic ((((((((v_loadModule dtb_u_u871) (dtb_u_u874 - 1)) dtb_u_u875) dtb_u_u876) dtb_u_u877) dtb_u_u950) dtb_u_u879) { Frontend_dAst.f_Import_importName = dtb_u_u958; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u880)) })) dtb_u_u917)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u960 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u960)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u962) -> (let dtb_u_u963 = (B_dData_dPair.v_firstOf dtb_u_u962) in (let dtb_u_u964 = (B_dData_dPair.v_secondOf dtb_u_u962) in (let dtb_u_u965 = (Loader_dModules.v_isAppRoot dtb_u_u964) in (let dtb_u_u966 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u881)) else 0) in (let dtb_u_u974 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u871) dtb_u_u963) dtb_u_u917) in (let dtb_u_u982 = ((((v_parseFileWithPath_u_udirect dtb_u_u871) dtb_u_u963) dtb_u_u974) dtb_u_u917) in (match dtb_u_u982 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u983) -> (let dtb_u_u985 = (Base_dDiag.C_Check_ErrC (dtb_u_u983)) in dtb_u_u985)
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> (let dtb_u_u988 = (B_dData_dPair.v_firstOf dtb_u_u987) in (let dtb_u_u989 = (B_dData_dPair.v_secondOf dtb_u_u987) in (let dtb_u_u990 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u991 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u992 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u993 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u994 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u995 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u996 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u997 = ((v_namespaceImportsOf dtb_u_u991) dtb_u_u995) in (match ((v_validateModuleHeader dtb_u_u881) dtb_u_u990) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u998) -> (let dtb_u_u1000 = (Base_dDiag.C_Check_ErrC (dtb_u_u998)) in dtb_u_u1000)
  | Base_dDiag.C_Check_OkC (dtb_u_u1002) -> (match ((Loader_dModules.v_validateImports dtb_u_u881) dtb_u_u997) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1003) -> (let dtb_u_u1005 = (Base_dDiag.C_Check_ErrC (dtb_u_u1003)) in dtb_u_u1005)
  | Base_dDiag.C_Check_OkC (dtb_u_u1007) -> (let dtb_u_u1015 = ((((((v_implicitPrelude_u_udirect dtb_u_u871) (dtb_u_u875).f_RootSet_rootsLib) (Frontend_dPackages_dPkg.v_rootName dtb_u_u964)) dtb_u_u881) dtb_u_u997) dtb_u_u917) in (match dtb_u_u1015 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiag.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiag.C_Check_OkC (dtb_u_u1020) -> (let dtb_u_u1028 = (((((((((v_loadAll_u_udirect dtb_u_u871) (dtb_u_u874 - 1)) dtb_u_u875) (Frontend_dPackages_dPkg.v_rootName dtb_u_u964)) dtb_u_u965) dtb_u_u878) (B_dData_dList.C_List__x58__x58_ (dtb_u_u881, dtb_u_u879))) ((B_dData_dList.v_append dtb_u_u997) dtb_u_u1020)) dtb_u_u917) in (match dtb_u_u1028 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1029) -> (let dtb_u_u1031 = (Base_dDiag.C_Check_ErrC (dtb_u_u1029)) in dtb_u_u1031)
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (let dtb_u_u1034 = ((Loader_dModules.v_normalizeImports dtb_u_u1033) dtb_u_u997) in (match (v_withSelectors dtb_u_u993) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1035) -> (let dtb_u_u1037 = (Base_dDiag.C_Check_ErrC (dtb_u_u1035)) in dtb_u_u1037)
  | Base_dDiag.C_Check_OkC (dtb_u_u1039) -> (match (((((((v_computeExports dtb_u_u1033) dtb_u_u881) dtb_u_u990) dtb_u_u1034) dtb_u_u993) dtb_u_u994) dtb_u_u995) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1040) -> (let dtb_u_u1042 = (Base_dDiag.C_Check_ErrC (dtb_u_u1040)) in dtb_u_u1042)
  | Base_dDiag.C_Check_OkC (dtb_u_u1044) -> (let dtb_u_u1045 = dtb_u_u992 in (let dtb_u_u1047 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u881; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u964); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1034; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1020; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1039; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1044; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1045; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1034) dtb_u_u990)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1034) dtb_u_u995)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u881) dtb_u_u996); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1044); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u989; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1039) }, dtb_u_u1033)))) in dtb_u_u1047))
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
))))) else (let dtb_u_u1050 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u880)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u881))) dtb_u_u881)) in (Obj.repr ((fun (dtb_u_u1051 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1050))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 741 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u851 = (Base_dDiag.v_icFuel "loader") in dtb_u_u851) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u854 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u854)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u856, dtb_u_u857) -> (let dtb_u_u865 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u856) _u_ueffTok) in (match dtb_u_u865 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u866) -> (let dtb_u_u868 = (Base_dDiag.C_Check_ErrC (dtb_u_u866)) in dtb_u_u868)
  | Base_dDiag.C_Check_OkC (dtb_u_u870) -> ((Obj.magic ((((((((v_loadAll nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u870) stack) dtb_u_u857)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 783 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u881 = (Frontend_dAst.v_importName imp) in (let dtb_u_u882 = ((v_visibleRootsOf rset) allowApp) in (if (fuel <= 0) then (let dtb_u_u884 = (Base_dDiag.v_icFuel "loader") in dtb_u_u884) else (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u881 = (rset).f_RootSet_rsEntryModule) else false) then (let dtb_u_u887 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u881))) dtb_u_u881)) in dtb_u_u887) else (match ((Loader_dModules.v_findModule modules) dtb_u_u881) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u889) -> (let dtb_u_u895 = Obj.obj ((if allowApp then (let dtb_u_u898 = false in (Obj.repr ((fun (dtb_u_u899 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u898)))) else (((v_appModuleExists nFs) rset) dtb_u_u881))) in (let dtb_u_u900 = (dtb_u_u895 _u_ueffTok) in (if dtb_u_u900 then (let dtb_u_u902 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u881, (Loader_dModules.v_joinRootDirs dtb_u_u882)))) dtb_u_u881) (Loader_dModules.v_joinRootDirs dtb_u_u882))) in dtb_u_u902) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u882) importerPkg) dtb_u_u889) then (let dtb_u_u905 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u905) else (let dtb_u_u908 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u881, (Loader_dModules.v_modulePackageOf dtb_u_u889)))) dtb_u_u881) (Loader_dModules.v_modulePackageOf dtb_u_u889))) in dtb_u_u908)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u881) stack) then (let dtb_u_u911 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u881) stack)))) ((v_showCycle dtb_u_u881) stack))) in dtb_u_u911) else (if (Loader_dModules.v_validModuleName dtb_u_u881) then (let dtb_u_u920 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u882) dtb_u_u881) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u920 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u921) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u923 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u923)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u925) -> (let dtb_u_u933 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u882) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u881)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u881)) - 1)) _u_ueffTok) in (let dtb_u_u934 = dtb_u_u933 in (match dtb_u_u934 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u935) -> (match dtb_u_u935 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u936; B_dData_dPair.f_Pair_second = dtb_u_u937 } -> (let dtb_u_u945 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u936; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u945 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u946) -> (let dtb_u_u948 = (Base_dDiag.C_Check_ErrC (dtb_u_u946)) in dtb_u_u948)
  | Base_dDiag.C_Check_OkC (dtb_u_u950) -> (match ((Loader_dModules.v_findModule dtb_u_u950) dtb_u_u936) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u952 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u952)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u954) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u950) dtb_u_u936) ((v_nsDropLocal dtb_u_u937) (Base_dSource.v_splitOnDot dtb_u_u881))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u956 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u956)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u958) -> ((Obj.magic ((((((((v_loadModule nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u950) stack) { Frontend_dAst.f_Import_importName = dtb_u_u958; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) })) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u960 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u960)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u962) -> (let dtb_u_u963 = (B_dData_dPair.v_firstOf dtb_u_u962) in (let dtb_u_u964 = (B_dData_dPair.v_secondOf dtb_u_u962) in (let dtb_u_u965 = (Loader_dModules.v_isAppRoot dtb_u_u964) in (let dtb_u_u966 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u881)) else 0) in (let dtb_u_u974 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u963) _u_ueffTok) in (let dtb_u_u982 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u963) dtb_u_u974) _u_ueffTok) in (match dtb_u_u982 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u983) -> (let dtb_u_u985 = (Base_dDiag.C_Check_ErrC (dtb_u_u983)) in dtb_u_u985)
  | Base_dDiag.C_Check_OkC (dtb_u_u987) -> (let dtb_u_u988 = (B_dData_dPair.v_firstOf dtb_u_u987) in (let dtb_u_u989 = (B_dData_dPair.v_secondOf dtb_u_u987) in (let dtb_u_u990 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u991 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u992 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u993 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u994 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u995 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u996 = (dtb_u_u988).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u997 = ((v_namespaceImportsOf dtb_u_u991) dtb_u_u995) in (match ((v_validateModuleHeader dtb_u_u881) dtb_u_u990) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u998) -> (let dtb_u_u1000 = (Base_dDiag.C_Check_ErrC (dtb_u_u998)) in dtb_u_u1000)
  | Base_dDiag.C_Check_OkC (dtb_u_u1002) -> (match ((Loader_dModules.v_validateImports dtb_u_u881) dtb_u_u997) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1003) -> (let dtb_u_u1005 = (Base_dDiag.C_Check_ErrC (dtb_u_u1003)) in dtb_u_u1005)
  | Base_dDiag.C_Check_OkC (dtb_u_u1007) -> (let dtb_u_u1015 = ((((((v_implicitPrelude_u_udirect nFs) (rset).f_RootSet_rootsLib) (Frontend_dPackages_dPkg.v_rootName dtb_u_u964)) dtb_u_u881) dtb_u_u997) _u_ueffTok) in (match dtb_u_u1015 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1016) -> (let dtb_u_u1018 = (Base_dDiag.C_Check_ErrC (dtb_u_u1016)) in dtb_u_u1018)
  | Base_dDiag.C_Check_OkC (dtb_u_u1020) -> (let dtb_u_u1028 = (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u964)) dtb_u_u965) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u881, stack))) ((B_dData_dList.v_append dtb_u_u997) dtb_u_u1020)) _u_ueffTok) in (match dtb_u_u1028 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1029) -> (let dtb_u_u1031 = (Base_dDiag.C_Check_ErrC (dtb_u_u1029)) in dtb_u_u1031)
  | Base_dDiag.C_Check_OkC (dtb_u_u1033) -> (let dtb_u_u1034 = ((Loader_dModules.v_normalizeImports dtb_u_u1033) dtb_u_u997) in (match (v_withSelectors dtb_u_u993) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1035) -> (let dtb_u_u1037 = (Base_dDiag.C_Check_ErrC (dtb_u_u1035)) in dtb_u_u1037)
  | Base_dDiag.C_Check_OkC (dtb_u_u1039) -> (match (((((((v_computeExports dtb_u_u1033) dtb_u_u881) dtb_u_u990) dtb_u_u1034) dtb_u_u993) dtb_u_u994) dtb_u_u995) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1040) -> (let dtb_u_u1042 = (Base_dDiag.C_Check_ErrC (dtb_u_u1040)) in dtb_u_u1042)
  | Base_dDiag.C_Check_OkC (dtb_u_u1044) -> (let dtb_u_u1045 = dtb_u_u992 in (let dtb_u_u1047 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u881; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u964); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1034; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1020; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1039; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1044; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1045; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1034) dtb_u_u990)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1034) dtb_u_u995)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u881) dtb_u_u996); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1044); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u989; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1039) }, dtb_u_u1033)))) in dtb_u_u1047))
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
)) else (let dtb_u_u1050 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u881))) dtb_u_u881)) in dtb_u_u1050)))
  | _ -> failwith "DT: impossible branch"
))))))

# 922 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (dtb_u_u1052 : string) (dtb_u_u1055 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1056 : string) (dtb_u_u1057 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1062 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1065 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1052) dtb_u_u1056) dtb_u_u1062) in (if dtb_u_u1065 then (let dtb_u_u1073 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1052) dtb_u_u1056) dtb_u_u1062) in (let dtb_u_u1081 = ((((v_parseFileWithPath_u_udirect dtb_u_u1052) dtb_u_u1056) dtb_u_u1073) dtb_u_u1062) in (match dtb_u_u1081 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1082) -> (let dtb_u_u1084 = (Base_dDiag.C_Check_ErrC (dtb_u_u1082)) in dtb_u_u1084)
  | Base_dDiag.C_Check_OkC (dtb_u_u1086) -> (let dtb_u_u1087 = (B_dData_dPair.v_firstOf dtb_u_u1086) in (let dtb_u_u1088 = (B_dData_dPair.v_secondOf dtb_u_u1086) in (let dtb_u_u1089 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1090 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1091 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1092 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1093 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1056) in (let dtb_u_u1094 = { (v_rootSetFor dtb_u_u1055) with f_RootSet_rsEntryModule = dtb_u_u1093 } in (match (((v_checkEntryHeader (fun (dtb_u_u1095 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1095)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u1056))) dtb_u_u1056)))) dtb_u_u1093) dtb_u_u1089) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1096) -> (let dtb_u_u1098 = (Base_dDiag.C_Check_ErrC (dtb_u_u1096)) in dtb_u_u1098)
  | Base_dDiag.C_Check_OkC (dtb_u_u1100) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1090) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1101) -> (let dtb_u_u1103 = (Base_dDiag.C_Check_ErrC (dtb_u_u1101)) in dtb_u_u1103)
  | Base_dDiag.C_Check_OkC (dtb_u_u1105) -> (let dtb_u_u1113 = ((((((v_implicitPrelude_u_udirect dtb_u_u1052) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1055)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1055)) "") dtb_u_u1090) dtb_u_u1062) in (match dtb_u_u1113 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1114) -> (let dtb_u_u1116 = (Base_dDiag.C_Check_ErrC (dtb_u_u1114)) in dtb_u_u1116)
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (let dtb_u_u1126 = (((((((((v_loadAll_u_udirect dtb_u_u1052) v_loaderFuel) dtb_u_u1094) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1055)) (Loader_dModules.v_isAppSourcePath dtb_u_u1056)) dtb_u_u1057) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1090) dtb_u_u1118)) dtb_u_u1062) in (let dtb_u_u1128 = (match dtb_u_u1126 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1130) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1130))
  | Base_dDiag.C_Check_OkC (dtb_u_u1131) -> (let dtb_u_u1132 = ((Loader_dModules.v_normalizeImports dtb_u_u1131) dtb_u_u1090) in (match (v_withSelectors dtb_u_u1092) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1133))
  | Base_dDiag.C_Check_OkC (dtb_u_u1134) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1055)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1134; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1132; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1118; Loader_dModules.f_Project_projectModules = dtb_u_u1131; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1055); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1091; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1055)) dtb_u_u1056); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1093; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1088 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1128))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1136 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u1056))) dtb_u_u1056) in dtb_u_u1136)))))))

# 922 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1065 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1065 then (let dtb_u_u1073 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1081 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1073) _u_ueffTok) in (match dtb_u_u1081 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1082) -> (let dtb_u_u1084 = (Base_dDiag.C_Check_ErrC (dtb_u_u1082)) in dtb_u_u1084)
  | Base_dDiag.C_Check_OkC (dtb_u_u1086) -> (let dtb_u_u1087 = (B_dData_dPair.v_firstOf dtb_u_u1086) in (let dtb_u_u1088 = (B_dData_dPair.v_secondOf dtb_u_u1086) in (let dtb_u_u1089 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1090 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1091 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1092 = (dtb_u_u1087).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1093 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1094 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1093 } in (match (((v_checkEntryHeader (fun (dtb_u_u1095 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1095)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1093) dtb_u_u1089) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1096) -> (let dtb_u_u1098 = (Base_dDiag.C_Check_ErrC (dtb_u_u1096)) in dtb_u_u1098)
  | Base_dDiag.C_Check_OkC (dtb_u_u1100) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1090) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1101) -> (let dtb_u_u1103 = (Base_dDiag.C_Check_ErrC (dtb_u_u1101)) in dtb_u_u1103)
  | Base_dDiag.C_Check_OkC (dtb_u_u1105) -> (let dtb_u_u1113 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1090) _u_ueffTok) in (match dtb_u_u1113 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1114) -> (let dtb_u_u1116 = (Base_dDiag.C_Check_ErrC (dtb_u_u1114)) in dtb_u_u1116)
  | Base_dDiag.C_Check_OkC (dtb_u_u1118) -> (let dtb_u_u1126 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1094) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath entry)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1090) dtb_u_u1118)) _u_ueffTok) in (let dtb_u_u1128 = (match dtb_u_u1126 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1130) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1130))
  | Base_dDiag.C_Check_OkC (dtb_u_u1131) -> (let dtb_u_u1132 = ((Loader_dModules.v_normalizeImports dtb_u_u1131) dtb_u_u1090) in (match (v_withSelectors dtb_u_u1092) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1133) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1133))
  | Base_dDiag.C_Check_OkC (dtb_u_u1134) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1134; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1132; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1118; Loader_dModules.f_Project_projectModules = dtb_u_u1131; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1091; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1093; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1088 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1128))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1136 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u1136))))

# 885 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 885 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 972 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1143 : string) (dtb_u_u1146 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1147 : string B_dData_dList.t_List) (dtb_u_u1148 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1149 = ((B_dData_dList.v_map (fun (dtb_u_u1164 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1164; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1147) in (let dtb_u_u1150 = (v_rootSetFor dtb_u_u1146) in (Obj.repr ((fun (dtb_u_u1155 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1158 = (((((((((v_loadAll_u_udirect dtb_u_u1143) v_loaderFuel) dtb_u_u1150) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1146)) false) dtb_u_u1148) B_dData_dList.C_List_Nil) dtb_u_u1149) dtb_u_u1155) in (let dtb_u_u1160 = (match dtb_u_u1158 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1162) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1162))
  | Base_dDiag.C_Check_OkC (dtb_u_u1163) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1146)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1163; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1146); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1146); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1160))))))))

# 972 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1149 = ((B_dData_dList.v_map (fun (dtb_u_u1164 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1164; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1150 = (v_rootSetFor ctx) in (let dtb_u_u1158 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1150) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) preloaded) B_dData_dList.C_List_Nil) dtb_u_u1149) _u_ueffTok) in (let dtb_u_u1160 = (match dtb_u_u1158 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1162) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1162))
  | Base_dDiag.C_Check_OkC (dtb_u_u1163) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1163; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1160)))))

# 969 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 969 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 991 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1170 : string) (dtb_u_u1173 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1174 : string) (dtb_u_u1175 : string) (dtb_u_u1176 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1181 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1184 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1170) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1174) dtb_u_u1175) dtb_u_u1181) in (match dtb_u_u1184 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1185) -> (let dtb_u_u1187 = (Base_dDiag.C_Check_ErrC (dtb_u_u1185)) in dtb_u_u1187)
  | Base_dDiag.C_Check_OkC (dtb_u_u1189) -> (let dtb_u_u1190 = (B_dData_dPair.v_firstOf dtb_u_u1189) in (let dtb_u_u1191 = (B_dData_dPair.v_secondOf dtb_u_u1189) in (let dtb_u_u1192 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1193 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1194 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1195 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1196 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1174) in (let dtb_u_u1197 = { (v_rootSetFor dtb_u_u1173) with f_RootSet_rsEntryModule = dtb_u_u1196 } in (match (((v_checkEntryHeader (fun (dtb_u_u1198 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1174))) dtb_u_u1174))) dtb_u_u1196) dtb_u_u1192) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1199) -> (let dtb_u_u1201 = (Base_dDiag.C_Check_ErrC (dtb_u_u1199)) in dtb_u_u1201)
  | Base_dDiag.C_Check_OkC (dtb_u_u1203) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1193) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1204) -> (let dtb_u_u1206 = (Base_dDiag.C_Check_ErrC (dtb_u_u1204)) in dtb_u_u1206)
  | Base_dDiag.C_Check_OkC (dtb_u_u1208) -> (let dtb_u_u1216 = ((((((v_implicitPrelude_u_udirect dtb_u_u1170) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1173)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1173)) dtb_u_u1196) dtb_u_u1193) dtb_u_u1181) in (match dtb_u_u1216 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1217) -> (let dtb_u_u1219 = (Base_dDiag.C_Check_ErrC (dtb_u_u1217)) in dtb_u_u1219)
  | Base_dDiag.C_Check_OkC (dtb_u_u1221) -> (let dtb_u_u1229 = (((((((((v_loadAll_u_udirect dtb_u_u1170) v_loaderFuel) dtb_u_u1197) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1173)) (Loader_dModules.v_isAppSourcePath dtb_u_u1174)) dtb_u_u1176) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1193) dtb_u_u1221)) dtb_u_u1181) in (let dtb_u_u1231 = (match dtb_u_u1229 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1233) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1233))
  | Base_dDiag.C_Check_OkC (dtb_u_u1234) -> (let dtb_u_u1235 = ((Loader_dModules.v_normalizeImports dtb_u_u1234) dtb_u_u1193) in (match (v_withSelectors dtb_u_u1195) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1236) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1236))
  | Base_dDiag.C_Check_OkC (dtb_u_u1237) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1173)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1237; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1235; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1221; Loader_dModules.f_Project_projectModules = dtb_u_u1234; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1173); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1194; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1173)) dtb_u_u1174); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1196; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1191 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1231))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 991 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1184 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1184 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1185) -> (let dtb_u_u1187 = (Base_dDiag.C_Check_ErrC (dtb_u_u1185)) in dtb_u_u1187)
  | Base_dDiag.C_Check_OkC (dtb_u_u1189) -> (let dtb_u_u1190 = (B_dData_dPair.v_firstOf dtb_u_u1189) in (let dtb_u_u1191 = (B_dData_dPair.v_secondOf dtb_u_u1189) in (let dtb_u_u1192 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1193 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1194 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1195 = (dtb_u_u1190).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1196 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1197 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1196 } in (match (((v_checkEntryHeader (fun (dtb_u_u1198 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1196) dtb_u_u1192) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1199) -> (let dtb_u_u1201 = (Base_dDiag.C_Check_ErrC (dtb_u_u1199)) in dtb_u_u1201)
  | Base_dDiag.C_Check_OkC (dtb_u_u1203) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1193) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1204) -> (let dtb_u_u1206 = (Base_dDiag.C_Check_ErrC (dtb_u_u1204)) in dtb_u_u1206)
  | Base_dDiag.C_Check_OkC (dtb_u_u1208) -> (let dtb_u_u1216 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1196) dtb_u_u1193) _u_ueffTok) in (match dtb_u_u1216 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1217) -> (let dtb_u_u1219 = (Base_dDiag.C_Check_ErrC (dtb_u_u1217)) in dtb_u_u1219)
  | Base_dDiag.C_Check_OkC (dtb_u_u1221) -> (let dtb_u_u1229 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1197) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1193) dtb_u_u1221)) _u_ueffTok) in (let dtb_u_u1231 = (match dtb_u_u1229 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1233) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1233))
  | Base_dDiag.C_Check_OkC (dtb_u_u1234) -> (let dtb_u_u1235 = ((Loader_dModules.v_normalizeImports dtb_u_u1234) dtb_u_u1193) in (match (v_withSelectors dtb_u_u1195) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1236) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1236))
  | Base_dDiag.C_Check_OkC (dtb_u_u1237) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1237; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1235; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1221; Loader_dModules.f_Project_projectModules = dtb_u_u1234; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1194; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1196; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1191 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1231))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 987 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 987 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1042 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1244 : string) (dtb_u_u1247 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1248 : string) (dtb_u_u1249 : string) (dtb_u_u1250 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1248) then (((((v_loadProjectSourceWithPreloaded dtb_u_u1244) dtb_u_u1247) dtb_u_u1248) dtb_u_u1249) dtb_u_u1250) else (Obj.repr ((fun (dtb_u_u1255 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1258 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1244) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1248) dtb_u_u1249) dtb_u_u1255) in (match dtb_u_u1258 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1259) -> (let dtb_u_u1261 = (Base_dDiag.C_Check_ErrC (dtb_u_u1259)) in dtb_u_u1261)
  | Base_dDiag.C_Check_OkC (dtb_u_u1263) -> (let dtb_u_u1264 = (B_dData_dPair.v_firstOf dtb_u_u1263) in (let dtb_u_u1265 = (B_dData_dPair.v_secondOf dtb_u_u1263) in (let dtb_u_u1266 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1267 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1268 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1269 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1270 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1271 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1272 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1273 = (v_rootSetFor dtb_u_u1247) in (let dtb_u_u1274 = dtb_u_u1266 in (match dtb_u_u1274 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1275) -> (match dtb_u_u1275 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1276; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1277; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1278; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1279; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1280; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1281; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1282 } -> (let dtb_u_u1283 = ((v_namespaceImportsOf dtb_u_u1267) dtb_u_u1271) in (match ((Loader_dModules.v_validateImports dtb_u_u1276) dtb_u_u1283) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1284) -> (let dtb_u_u1286 = (Base_dDiag.C_Check_ErrC (dtb_u_u1284)) in dtb_u_u1286)
  | Base_dDiag.C_Check_OkC (dtb_u_u1288) -> (let dtb_u_u1296 = ((((((v_implicitPrelude_u_udirect dtb_u_u1244) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1247)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247)) dtb_u_u1276) dtb_u_u1283) dtb_u_u1255) in (match dtb_u_u1296 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (let dtb_u_u1299 = (Base_dDiag.C_Check_ErrC (dtb_u_u1297)) in dtb_u_u1299)
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (let dtb_u_u1309 = (((((((((v_loadAll_u_udirect dtb_u_u1244) v_loaderFuel) dtb_u_u1273) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247)) (Loader_dModules.v_isAppSourcePath dtb_u_u1248)) dtb_u_u1250) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1283) dtb_u_u1301)) dtb_u_u1255) in (match dtb_u_u1309 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1310) -> (let dtb_u_u1312 = (Base_dDiag.C_Check_ErrC (dtb_u_u1310)) in dtb_u_u1312)
  | Base_dDiag.C_Check_OkC (dtb_u_u1314) -> (let dtb_u_u1315 = ((Loader_dModules.v_normalizeImports dtb_u_u1314) dtb_u_u1283) in (match (v_withSelectors dtb_u_u1269) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1316) -> (let dtb_u_u1318 = (Base_dDiag.C_Check_ErrC (dtb_u_u1316)) in dtb_u_u1318)
  | Base_dDiag.C_Check_OkC (dtb_u_u1320) -> (match (((((((v_computeExports dtb_u_u1314) dtb_u_u1276) dtb_u_u1266) dtb_u_u1315) dtb_u_u1269) dtb_u_u1270) dtb_u_u1271) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1321) -> (let dtb_u_u1323 = (Base_dDiag.C_Check_ErrC (dtb_u_u1321)) in dtb_u_u1323)
  | Base_dDiag.C_Check_OkC (dtb_u_u1325) -> (let dtb_u_u1326 = dtb_u_u1268 in (let dtb_u_u1328 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1247)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1301; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1276; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1315; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1301; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1320; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1325; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1326; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1315) ((B_dData_dList.v_append dtb_u_u1278) dtb_u_u1271)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1276) dtb_u_u1272); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1325); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1265; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1320) }, dtb_u_u1314)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1247); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1328))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded dtb_u_u1244) dtb_u_u1247) dtb_u_u1248) dtb_u_u1249) dtb_u_u1250)) dtb_u_u1255)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1042 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) preloaded)) _u_ueffTok) else (let dtb_u_u1258 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1258 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1259) -> (let dtb_u_u1261 = (Base_dDiag.C_Check_ErrC (dtb_u_u1259)) in dtb_u_u1261)
  | Base_dDiag.C_Check_OkC (dtb_u_u1263) -> (let dtb_u_u1264 = (B_dData_dPair.v_firstOf dtb_u_u1263) in (let dtb_u_u1265 = (B_dData_dPair.v_secondOf dtb_u_u1263) in (let dtb_u_u1266 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1267 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1268 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1269 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1270 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1271 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1272 = (dtb_u_u1264).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1273 = (v_rootSetFor ctx) in (let dtb_u_u1274 = dtb_u_u1266 in (match dtb_u_u1274 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1275) -> (match dtb_u_u1275 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1276; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1277; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1278; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1279; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1280; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1281; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1282 } -> (let dtb_u_u1283 = ((v_namespaceImportsOf dtb_u_u1267) dtb_u_u1271) in (match ((Loader_dModules.v_validateImports dtb_u_u1276) dtb_u_u1283) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1284) -> (let dtb_u_u1286 = (Base_dDiag.C_Check_ErrC (dtb_u_u1284)) in dtb_u_u1286)
  | Base_dDiag.C_Check_OkC (dtb_u_u1288) -> (let dtb_u_u1296 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1276) dtb_u_u1283) _u_ueffTok) in (match dtb_u_u1296 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1297) -> (let dtb_u_u1299 = (Base_dDiag.C_Check_ErrC (dtb_u_u1297)) in dtb_u_u1299)
  | Base_dDiag.C_Check_OkC (dtb_u_u1301) -> (let dtb_u_u1309 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1273) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1283) dtb_u_u1301)) _u_ueffTok) in (match dtb_u_u1309 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1310) -> (let dtb_u_u1312 = (Base_dDiag.C_Check_ErrC (dtb_u_u1310)) in dtb_u_u1312)
  | Base_dDiag.C_Check_OkC (dtb_u_u1314) -> (let dtb_u_u1315 = ((Loader_dModules.v_normalizeImports dtb_u_u1314) dtb_u_u1283) in (match (v_withSelectors dtb_u_u1269) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1316) -> (let dtb_u_u1318 = (Base_dDiag.C_Check_ErrC (dtb_u_u1316)) in dtb_u_u1318)
  | Base_dDiag.C_Check_OkC (dtb_u_u1320) -> (match (((((((v_computeExports dtb_u_u1314) dtb_u_u1276) dtb_u_u1266) dtb_u_u1315) dtb_u_u1269) dtb_u_u1270) dtb_u_u1271) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1321) -> (let dtb_u_u1323 = (Base_dDiag.C_Check_ErrC (dtb_u_u1321)) in dtb_u_u1323)
  | Base_dDiag.C_Check_OkC (dtb_u_u1325) -> (let dtb_u_u1326 = dtb_u_u1268 in (let dtb_u_u1328 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1301; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1276; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1315; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1301; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1320; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1325; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1326; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1315) ((B_dData_dList.v_append dtb_u_u1278) dtb_u_u1271)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1276) dtb_u_u1272); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1325); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1265; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1320) }, dtb_u_u1314)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1328))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) preloaded)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
))))

# 1038 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1038 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1116 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1336 : string) (dtb_u_u1339 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1340 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1341 : string) (dtb_u_u1342 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1342 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1343; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1344; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1345; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1346; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1347; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1348; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1349 } -> (let dtb_u_u1350 = ((v_namespaceImportsOf dtb_u_u1344) dtb_u_u1348) in (let dtb_u_u1351 = (let dtb_u_u1386 = dtb_u_u1343 in (match dtb_u_u1386 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1387) -> (match dtb_u_u1387 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1388; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1389; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1390; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1391; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1392; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1393; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1394 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1388; B_dData_dPair.f_Pair_second = dtb_u_u1388 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = dtb_u_u1341; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1352 = (B_dData_dPair.v_firstOf dtb_u_u1351) in (let dtb_u_u1353 = (B_dData_dPair.v_secondOf dtb_u_u1351) in (let dtb_u_u1354 = (v_rootSetFor dtb_u_u1339) in (match ((Loader_dModules.v_validateImports dtb_u_u1352) dtb_u_u1350) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1355) -> (let dtb_u_u1357 = (Base_dDiag.C_Check_ErrC (dtb_u_u1355)) in (Obj.repr ((fun (dtb_u_u1358 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1357))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1359) -> (Obj.repr ((fun (dtb_u_u1364 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1367 = ((((((v_implicitPrelude_u_udirect dtb_u_u1336) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1339)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1339)) dtb_u_u1353) dtb_u_u1350) dtb_u_u1364) in (match dtb_u_u1367 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1368) -> (let dtb_u_u1370 = (Base_dDiag.C_Check_ErrC (dtb_u_u1368)) in dtb_u_u1370)
  | Base_dDiag.C_Check_OkC (dtb_u_u1372) -> (let dtb_u_u1380 = (((((((((v_loadAll_u_udirect dtb_u_u1336) v_loaderFuel) dtb_u_u1354) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1339)) (Loader_dModules.v_isAppSourcePath dtb_u_u1341)) dtb_u_u1340) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1350) dtb_u_u1372)) dtb_u_u1364) in (let dtb_u_u1382 = (match dtb_u_u1380 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1384))
  | Base_dDiag.C_Check_OkC (dtb_u_u1385) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1385; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1385) ((B_dData_dList.v_append dtb_u_u1350) dtb_u_u1372)) dtb_u_u1345) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1382))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1116 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1343; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1344; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1345; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1346; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1347; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1348; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1349 } -> (let dtb_u_u1350 = ((v_namespaceImportsOf dtb_u_u1344) dtb_u_u1348) in (let dtb_u_u1351 = (let dtb_u_u1386 = dtb_u_u1343 in (match dtb_u_u1386 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1387) -> (match dtb_u_u1387 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1388; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1389; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1390; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1391; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1392; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1393; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1394 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1388; B_dData_dPair.f_Pair_second = dtb_u_u1388 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1352 = (B_dData_dPair.v_firstOf dtb_u_u1351) in (let dtb_u_u1353 = (B_dData_dPair.v_secondOf dtb_u_u1351) in (let dtb_u_u1354 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1352) dtb_u_u1350) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1355) -> (let dtb_u_u1357 = (Base_dDiag.C_Check_ErrC (dtb_u_u1355)) in dtb_u_u1357)
  | Base_dDiag.C_Check_OkC (dtb_u_u1359) -> (let dtb_u_u1367 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1353) dtb_u_u1350) _u_ueffTok) in (match dtb_u_u1367 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1368) -> (let dtb_u_u1370 = (Base_dDiag.C_Check_ErrC (dtb_u_u1368)) in dtb_u_u1370)
  | Base_dDiag.C_Check_OkC (dtb_u_u1372) -> (let dtb_u_u1380 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1354) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) (Loader_dModules.v_isAppSourcePath mc2)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1350) dtb_u_u1372)) _u_ueffTok) in (let dtb_u_u1382 = (match dtb_u_u1380 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1384))
  | Base_dDiag.C_Check_OkC (dtb_u_u1385) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1385; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1385) ((B_dData_dList.v_append dtb_u_u1350) dtb_u_u1372)) dtb_u_u1345) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1382))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1104 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1395 : string) (dtb_u_u1398 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1399 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1400 : string) (dtb_u_u1401 : string) -> (Obj.repr ((fun (dtb_u_u1406 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1409 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1395) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1400) dtb_u_u1401) dtb_u_u1406) in (match dtb_u_u1409 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1410) -> (let dtb_u_u1412 = (Base_dDiag.C_Check_ErrC (dtb_u_u1410)) in dtb_u_u1412)
  | Base_dDiag.C_Check_OkC (dtb_u_u1414) -> ((Obj.magic (((((v_fixitiesFromParsed dtb_u_u1395) dtb_u_u1398) dtb_u_u1399) dtb_u_u1400) (B_dData_dPair.v_firstOf dtb_u_u1414))) dtb_u_u1406)
  | _ -> failwith "DT: impossible branch"
))))))

# 1104 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1409 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1409 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1410) -> (let dtb_u_u1412 = (Base_dDiag.C_Check_ErrC (dtb_u_u1410)) in dtb_u_u1412)
  | Base_dDiag.C_Check_OkC (dtb_u_u1414) -> ((Obj.magic (((((v_fixitiesFromParsed nFs) ctx) modules0) label) (B_dData_dPair.v_firstOf dtb_u_u1414))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1145 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1415 : string) (dtb_u_u1418 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1419 : string) (dtb_u_u1420 : string) -> (Obj.repr ((fun (dtb_u_u1425 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1428 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1415) dtb_u_u1418) B_dData_dList.C_List_Nil) dtb_u_u1419) dtb_u_u1420) dtb_u_u1425) in (let dtb_u_u1430 = (match dtb_u_u1428 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1432) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1432))
  | Base_dDiag.C_Check_OkC (dtb_u_u1433) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1433)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1430))))))

# 1145 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1428 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1430 = (match dtb_u_u1428 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1432) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1432))
  | Base_dDiag.C_Check_OkC (dtb_u_u1433) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1433)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1430)))

# 1339 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1262 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (B_dData_dVec.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, B_dData_dVec.C_Vec_Nil)))))

# 1351 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__620) -> (match dtb__620 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__621, dtb__622) -> (B_dData_dList.C_List__x58__x58_ (dtb__621, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__623) -> (B_dData_dList.C_List__x58__x58_ (dtb__623, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__624) -> (B_dData_dList.C_List__x58__x58_ (dtb__624, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__625, dtb__626) -> dtb__626
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1362 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1366 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__627, dtb__628) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__627) mc0) then true else ((v_anyTargetIn mc0) dtb__628))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1251 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__629, dtb__630) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf mc0) (Frontend_dAst.v_importName dtb__629))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__629)) mc4) then true else ((v_anyTargetIn mc1) ((B_dData_dList.v_map v_exportTargetOf) es))) then true else (((v_importProvidesUsedFixity mc2) mc0) dtb__629)) then true else (((v_importProvidesDeclaredFixity mc3) mc0) dtb__629)) then true else ((v_moduleDeclaresInstance mc0) dtb__629)) in ((Base_dCommon.v_bind ((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) dtb__630)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__629), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1376 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__631, dtb__632, dtb__633, dtb__634, dtb__635, dtb__636, dtb__637) -> dtb__634
  | Frontend_dAst.C_Decl_DData (dtb__638, dtb__639, dtb__640, dtb__641, dtb__642, dtb__643, dtb__644, dtb__645, dtb__646, dtb__647) -> dtb__642
  | _ -> B_dData_dList.C_List_Nil
))

# 1381 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__648, dtb__649) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__650, dtb__651) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__652, dtb__653, dtb__654) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__655, dtb__656, dtb__657) -> (B_dData_dList.C_List__x58__x58_ (dtb__655, mc0))
  | Frontend_dAst.C_Expr_EField (dtb__658, dtb__659, dtb__660) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__661, dtb__662, dtb__663, dtb__664) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__665, dtb__666, dtb__667) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__668, dtb__669, dtb__670, dtb__671) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__672, dtb__673, dtb__674, dtb__675, dtb__676, dtb__677) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__678, dtb__679, dtb__680) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__681, dtb__682, dtb__683) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__684, dtb__685) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__686, dtb__687) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__688, dtb__689) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__690, dtb__691) -> (B_dData_dList.C_List__x58__x58_ (dtb__690, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__692, dtb__693, dtb__694) -> (B_dData_dList.C_List__x58__x58_ (dtb__692, mc0))
  | Frontend_dAst.C_Pat_PStr (dtb__695, dtb__696) -> mc0
  | Frontend_dAst.C_Pat_PInt (dtb__697, dtb__698) -> mc0
  | Frontend_dAst.C_Pat_PCon (dtb__699, dtb__700, dtb__701) -> (B_dData_dList.C_List__x58__x58_ (dtb__699, mc0))
  | Frontend_dAst.C_Pat_PWild (dtb__702) -> mc0
  | Frontend_dAst.C_Pat_PAs (dtb__703, dtb__704, dtb__705) -> mc0
  | Frontend_dAst.C_Pat_PVar (dtb__706, dtb__707) -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1373 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_append ((((Frontend_dAstWalk.v_foldDecl v_exprRefStep) v_patRefStep) B_dData_dList.C_List_Nil) d)) (v_declExtraNames d)))

# 1344 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_concatMap v_expandGlobalName) (v_declRefNames d)))

# 1208 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let sourceRefs = ((B_dData_dList.v_concatMap v_declRefNames) sourceDecls) in (let interpRef = (if ((B_dData_dList.v_memName "interp") sourceRefs) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_interpMethodName) sourceRefs)) in (let names0 = ((B_dData_dList.v_concatMap v_declGlobalNames) decls) in (let names = (if interpRef then names0 else ((B_dData_dList.v_filter (fun (n : string) -> (n <> Base_dIntrinsics.v_interpMethodName))) names0)) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (let sourceNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) fixitySet))) sourceRefs)) in ((((((v_unusedImportWarningsGo modules) nameSet) sourceNames) decls) reexports) imports)))))))))))))))

# 1194 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let modules2 = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }, rest)) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWith release) modules2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dPair.f_Pair_second = warns })))))))))))

# 1180 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__708, dtb__709) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__708)) mc1) then ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__709)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__708, (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__708).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__708, dtb__709))) dtb__708))) (Loader_dModules.v_moduleDeclsOf dtb__708))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModuleGo mc0) dtb__708) dtb__709) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__708)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__709)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf p), (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf p)) (B_dData_dPair.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1169 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__710; Loader_dModules.f_Project_projectEntryImports = dtb__711; Loader_dModules.f_Project_projectImplicitImports = dtb__712; Loader_dModules.f_Project_projectModules = dtb__713; Loader_dModules.f_Project_projectEntryPkg = dtb__714; Loader_dModules.f_Project_projectEntryFixities = dtb__715; Loader_dModules.f_Project_projectEntryName = dtb__716; Loader_dModules.f_Project_projectEntryModule = dtb__717; Loader_dModules.f_Project_projectEntryFacts = dtb__718 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__713) dtb__715) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__713) ((B_dData_dList.v_append dtb__711) dtb__712)) dtb__715) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__718) entryVisible)) dtb__710)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__716) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__713) dtb__714) dtb__717) ((B_dData_dList.v_append dtb__711) dtb__712)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings dtb__713) dtb__711) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__713)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append entryWarns) (B_dData_dPair.v_secondOf p2)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = entryDecls; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf p2) } }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1157 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1161 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 721 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__719; f_RootSet_rootsEntry = dtb__720; f_RootSet_rsEntryModule = dtb__721 } -> dtb__719
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__722; f_RootSet_rootsEntry = dtb__723; f_RootSet_rsEntryModule = dtb__724 } -> dtb__723
  | _ -> failwith "DT: impossible branch"
))

# 725 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__725; f_RootSet_rootsEntry = dtb__726; f_RootSet_rsEntryModule = dtb__727 } -> dtb__727
  | _ -> failwith "DT: impossible branch"
))
