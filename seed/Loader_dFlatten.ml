open Vuna_runtime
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
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (let key = (B_dData_dPair.v_firstOf dtb__6) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (((v_dedupeFixitiesGo dtb__7) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeFixitiesGo dtb__7) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_secondOf dtb__6), mc2)))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__11) seen) then (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) seen) acc) else (match ((Loader_dModules.v_findModule modules) dtb__11) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) seen) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__12) -> (let seen2 = (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__11) true) seen) in (let inner = (((((v_fixityClosureGo (fuel - 1)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) (Loader_dModules.v_moduleAllImportsOf dtb__12))) seen2) acc) in (((((v_fixityClosureGo (fuel - 1)) modules) dtb__10) (B_dData_dPair.v_firstOf inner)) (B_dData_dList.C_List__x58__x58_ (dtb__12, (B_dData_dPair.v_secondOf inner))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 112 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityClosureModules = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (B_dData_dList.v_reverse (B_dData_dPair.v_secondOf (((((v_fixityClosureGo ((v_fixityClosureFuel modules) imports)) modules) ((B_dData_dList.v_map Frontend_dAst.v_importName) imports)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))))

# 155 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixityDeclKey = (fun (d : Frontend_dAst.t_FixityDecl) -> (let sp = (Frontend_dAst.v_fixitySpan d) in (String.concat "" [(d).Frontend_dAst.f_FixityDecl_fixityOp; "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityLevel); "|"; (string_of_int (d).Frontend_dAst.f_FixityDecl_fixityAssoc); "|"; (Base_dSource.v_spanFile sp); ":"; (string_of_int (Base_dSource.v_spanStartLine sp)); ":"; (string_of_int (Base_dSource.v_spanStartCol sp))])))

# 82 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeFixitiesOf = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (((v_dedupeFixitiesGo ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dPair.f_Pair_first = (String.concat "" [(Loader_dModules.v_moduleNameOf m); "|"; (v_fixityDeclKey d)]); B_dData_dPair.f_Pair_second = d })) (Loader_dModules.v_moduleFixitiesOf m)))) modules)) ((B_dData_dList.v_map (fun (d : Frontend_dAst.t_FixityDecl) -> { B_dData_dPair.f_Pair_first = ("|entry|" ^ (v_fixityDeclKey d)); B_dData_dPair.f_Pair_second = d })) local))) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 101 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesVisibleFrom = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (local : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((v_dedupeFixitiesOf ((v_fixityClosureModules modules) imports)) local))

# 106 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleFixitiesVisible = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (m : Loader_dModules.t_Module) -> (((v_fixitiesVisibleFrom modules) (Loader_dModules.v_moduleAllImportsOf m)) (Loader_dModules.v_moduleFixitiesOf m)))

# 164 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isPrivateName = (fun (name : string) -> ((B_dData_dString.v_startsWith "_") name))

# 167 "Vuna/Compiler/Loader/Flatten.vuna"
let v_privateExportMsg = (fun (prefix : string) (sp : Base_dSource.t_Span) (name : string) -> ((((((Base_dDiag.v_diagAt sp) Base_dDiag.C_Severity_SevError) Base_dDiag.C_Phase_PhLoad) Base_dDiag.C_Category_CatPackage) "") (String.concat "" [prefix; ": cannot export private name "; name; " (names starting with _ are module-private)"])))

# 179 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnData = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (let nd_uscrut5 = dtb__13 in (match nd_uscrut5 with
  | Frontend_dAst.C_Decl_DInstance (dtb__15, dtb__16, dtb__17, dtb__18) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DTrait (dtb__19, dtb__20, dtb__21, dtb__22, dtb__23) -> (if (dtb__19 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__19; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) dtb__22) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DRecord (dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> (if (dtb__24 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__24; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__24, B_dData_dList.C_List_Nil)) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DFun (dtb__31, dtb__32, dtb__33, dtb__34) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DSig (dtb__35, dtb__36, dtb__37, dtb__38) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DExtern (dtb__39, dtb__40, dtb__41, dtb__42) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DAxiom (dtb__43, dtb__44, dtb__45) -> ((v_findOwnData mc0) dtb__14)
  | Frontend_dAst.C_Decl_DData (dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53, dtb__54, dtb__55) -> (if (dtb__46 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__46; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__49) })) else ((v_findOwnData mc0) dtb__14))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> (match dtb__56 with
  | Frontend_dAst.C_Decl_DFun (dtb__58, dtb__59, dtb__60, dtb__61) -> (if (dtb__58 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DSig (dtb__62, dtb__63, dtb__64, dtb__65) -> (if (dtb__62 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DAxiom (dtb__66, dtb__67, dtb__68) -> (if (dtb__66 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DExtern (dtb__69, dtb__70, dtb__71, dtb__72) -> (if (dtb__69 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__57))
  | Frontend_dAst.C_Decl_DData (dtb__73, dtb__74, dtb__75, dtb__76, dtb__77, dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> ((v_findOwnFn mc0) dtb__57)
  | Frontend_dAst.C_Decl_DRecord (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87, dtb__88, dtb__89) -> ((v_findOwnFn mc0) dtb__57)
  | Frontend_dAst.C_Decl_DTrait (dtb__90, dtb__91, dtb__92, dtb__93, dtb__94) -> ((v_findOwnFn mc0) dtb__57)
  | Frontend_dAst.C_Decl_DInstance (dtb__95, dtb__96, dtb__97, dtb__98) -> ((v_findOwnFn mc0) dtb__57)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 215 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (match dtb__116 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__118, dtb__119, dtb__120) -> (if (dtb__118 = mc0) then (v_kindEndsInType dtb__119) else ((v_typeKindAxiom mc0) dtb__117))
  | _ -> ((v_typeKindAxiom mc0) dtb__117)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (if ((Frontend_dAst.v_ctorName dtb__121) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__121))) else ((v_findCtorNamed mc0) dtb__122))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_TraitMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | { Frontend_dAst.f_TraitMethod_traitMethodName = dtb__125; Frontend_dAst.f_TraitMethod_traitMethodType = dtb__126; Frontend_dAst.f_TraitMethod_traitMethodRef = dtb__127 } -> (if (dtb__125 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__125)) else ((v_findMethodNamed mc0) dtb__124))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (let nd_uscrut5 = dtb__128 in (match nd_uscrut5 with
  | Frontend_dAst.C_Decl_DInstance (dtb__130, dtb__131, dtb__132, dtb__133) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DTrait (dtb__134, dtb__135, dtb__136, dtb__137, dtb__138) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_TraitMethod) -> { B_dData_dPair.f_Pair_first = dtb__134; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_traitMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_TraitMethod) -> ((Frontend_dAst.v_traitMethodName m) = mc0))) dtb__137))) ((v_findOwnCtorNames mc0) dtb__129))
  | Frontend_dAst.C_Decl_DRecord (dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144, dtb__145) -> (if (dtb__139 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__139; B_dData_dPair.f_Pair_second = dtb__139 }, ((v_findOwnCtorNames mc0) dtb__129))) else ((v_findOwnCtorNames mc0) dtb__129))
  | Frontend_dAst.C_Decl_DFun (dtb__146, dtb__147, dtb__148, dtb__149) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DSig (dtb__150, dtb__151, dtb__152, dtb__153) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DExtern (dtb__154, dtb__155, dtb__156, dtb__157) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DAxiom (dtb__158, dtb__159, dtb__160) -> ((v_findOwnCtorNames mc0) dtb__129)
  | Frontend_dAst.C_Decl_DData (dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dPair.f_Pair_first = dtb__161; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__164))) ((v_findOwnCtorNames mc0) dtb__129))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__171; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__171); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__172)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__173; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__173); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__174)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 318 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 286 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : string) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (let nd_uscrut7 = dtb__175 in (match nd_uscrut7 with
  | Frontend_dAst.C_Decl_DInstance (dtb__177, dtb__178, dtb__179, dtb__180) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DTrait (dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> (if (dtb__181 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__181; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__181); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__181) ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) dtb__184)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191, dtb__192) -> (if (dtb__186 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__186; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__186); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__186) (B_dData_dList.C_List__x58__x58_ (dtb__186, B_dData_dList.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__186)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3))
  | Frontend_dAst.C_Decl_DFun (dtb__193, dtb__194, dtb__195, dtb__196) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__197, dtb__198, dtb__199, dtb__200) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DExtern (dtb__201, dtb__202, dtb__203, dtb__204) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DAxiom (dtb__205, dtb__206, dtb__207) -> ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3)
  | Frontend_dAst.C_Decl_DData (dtb__208, dtb__209, dtb__210, dtb__211, dtb__212, dtb__213, dtb__214, dtb__215, dtb__216, dtb__217) -> (if (dtb__208 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__208; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__208); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__208) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__211)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__176) mc3))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__218, dtb__219) -> (if (if (if ((dtb__218).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__218).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__218).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__218, ((v_ctorEntriesOfType mc0) dtb__219))) else ((v_ctorEntriesOfType mc0) dtb__219))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | Frontend_dAst.C_Decl_DRecord (dtb__222, dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228) -> (if (dtb__222 = mc0) then true else ((v_isRecordDecl mc0) dtb__221))
  | _ -> ((v_isRecordDecl mc0) dtb__221)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 337 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 368 "Vuna/Compiler/Loader/Flatten.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (match dtb__252 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__253; Loader_dModules.f_ExportRef_refTarget = dtb__254; Loader_dModules.f_ExportRef_refParent = dtb__255 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__253; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__254; Loader_dModules.f_ExportEntry_parent = dtb__255 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 414 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (let nd_uscrut6 = dtb__259 in (match nd_uscrut6 with
  | Frontend_dAst.C_Decl_DInstance (dtb__261, dtb__262, dtb__263, dtb__264) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DTrait (dtb__265, dtb__266, dtb__267, dtb__268, dtb__269) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__265) ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_TraitMethod) -> ((Frontend_dAst.v_traitMethodName m) = mc1))) dtb__268)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__260))
  | Frontend_dAst.C_Decl_DRecord (dtb__270, dtb__271, dtb__272, dtb__273, dtb__274, dtb__275, dtb__276) -> (if (dtb__270 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__270) (B_dData_dList.C_List__x58__x58_ (dtb__270, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__260))
  | Frontend_dAst.C_Decl_DFun (dtb__277, dtb__278, dtb__279, dtb__280) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DSig (dtb__281, dtb__282, dtb__283, dtb__284) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DExtern (dtb__285, dtb__286, dtb__287, dtb__288) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DAxiom (dtb__289, dtb__290, dtb__291) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__260)
  | Frontend_dAst.C_Decl_DData (dtb__292, dtb__293, dtb__294, dtb__295, dtb__296, dtb__297, dtb__298, dtb__299, dtb__300, dtb__301) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__292) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__295)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__260))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 385 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__306); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 modules) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vuna/Compiler/Loader/Flatten.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 473 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 477 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 493 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 547 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (if ((Frontend_dAst.v_importName dtb__309) = mc1) then true else ((v_hasImportOf dtb__310) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__311, dtb__312) -> (match dtb__311 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__313, dtb__314, dtb__315) -> (if (if ((v_hasImportOf mc0) dtb__313) then true else ((v_hasImportOf mc2) dtb__313)) then (((v_namespaceImportsGo mc0) dtb__312) mc2) else (((v_namespaceImportsGo mc0) dtb__312) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__313; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__314; Frontend_dAst.f_Import_importRef = dtb__315 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__312) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 122 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 559 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__317 with
  | B_dData_dList.C_List_Nil -> dtb__316
  | _ -> (String.concat "" [dtb__316; ", "; (v_joinCommaNames dtb__317)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (match dtb__319 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__318))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 445 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 497 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 584 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 588 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (if (if ((dtb__329).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__329).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__330) else (B_dData_dList.C_List__x58__x58_ (dtb__329, ((v_filterExportMembers mc0) dtb__330))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 599 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 602 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (let key = (v_exportEntryKey dtb__344) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__346) -> (((v_dedupeByFullKey dtb__345) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__345) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__344, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 620 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__347, dtb__348) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__347)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__348)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 611 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es)))))
))

# 627 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (match dtb__349 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__350; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__351; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__352; Frontend_dAst.f_ModDecl_modDeclExports = dtb__353; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__354; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__355; Frontend_dAst.f_ModDecl_modDeclRef = dtb__356 } -> (if (dtb__350 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__356)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__350))) dtb__350))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 643 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 646 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 656 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 660 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 678 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 682 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 664 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 688 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 708 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__383) = mc1) then (dtb__383).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__384) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__386 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u644 : string) (dtb_u_u647 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u648 : string) -> (Obj.repr ((fun (dtb_u_u653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u656 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u644) dtb_u_u647) "Prelude") dtb_u_u648) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u653) in (let dtb_u_u657 = (B_dData_dPair.v_firstOf dtb_u_u656) in (let dtb_u_u659 = ((v_implicitPreludeDeps dtb_u_u648) ((B_dData_dList.v_filter (fun (dtb_u_u661 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u661))) <> dtb_u_u648))) dtb_u_u657)) in dtb_u_u659)))))))

# 713 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u656 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u657 = (B_dData_dPair.v_firstOf dtb_u_u656) in (let dtb_u_u659 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u661 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u661))) <> importerPkg))) dtb_u_u657)) in dtb_u_u659))))

# 697 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u662 : string) (dtb_u_u665 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u665) dtb_u_u666)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u671 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u670)))) else (if (dtb_u_u667 = "Prelude") then (let dtb_u_u673 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u674 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u673)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u668)) then (let dtb_u_u676 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u676)))) else (((v_implicitPreludeFrom dtb_u_u662) dtb_u_u665) dtb_u_u666)))))

# 697 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u670) else (if (currentName = "Prelude") then (let dtb_u_u673 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u673) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u676 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u676) else ((Obj.magic (((v_implicitPreludeFrom nFs) roots) importerPkg)) _u_ueffTok)))))

# 731 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 735 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 740 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 766 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__389, dtb__390) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__389, ((v_nsTakeLocal (mc0 - 1)) dtb__390))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u687 : string) (dtb_u_u690 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u691 : string) (dtb_u_u692 : string B_dData_dList.t_List) (dtb_u_u693 : int) -> (if (dtb_u_u693 < 1) then (let dtb_u_u695 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u696 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u695)))) else (Obj.repr ((fun (dtb_u_u701 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u704 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u687) dtb_u_u690) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u693) dtb_u_u692))) dtb_u_u691) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u701) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u704)) then (let dtb_u_u706 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u693) dtb_u_u692)); B_dData_dPair.f_Pair_second = dtb_u_u693 })) in dtb_u_u706) else ((Obj.magic (((((v_pathPrefixOf dtb_u_u687) dtb_u_u690) dtb_u_u691) dtb_u_u692) (dtb_u_u693 - 1))) dtb_u_u701))))))))
# 757 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u695 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u695) else (let dtb_u_u704 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u704)) then (let dtb_u_u706 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dPair.f_Pair_second = n })) in dtb_u_u706) else ((Obj.magic (((((v_pathPrefixOf nFs) roots) importerPkg) segs) (n - 1))) _u_ueffTok)))))

# 770 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394)) else ((v_nsDropLocal (mc0 - 1)) dtb__394))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 873 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (acc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 1227 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__395, dtb__396) -> (B_dData_dList.C_List__x58__x58_ ((dtb__395).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__396)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1198 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1193 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (imp : Frontend_dAst.t_Import) -> ((v_importFixityOps modules) imp))) imports))

# 1242 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__397, dtb__398) -> (if (if (dtb__397 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__397)) then true else ((v_anyNameSuffixIn mc0) dtb__398))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1237 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__399, dtb__400) -> (if ((v_anyNameSuffixIn dtb__399) mc1) then true else ((v_anyOpDeclared dtb__400) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1263 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_traitMethodNames = (fun (mc0 : Frontend_dAst.t_TraitMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__401, dtb__402) -> (B_dData_dList.C_List__x58__x58_ ((dtb__401).Frontend_dAst.f_TraitMethod_traitMethodName, (v_traitMethodNames dtb__402)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1252 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__403, dtb__404, dtb__405, dtb__406) -> (B_dData_dList.C_List__x58__x58_ (dtb__403, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__407, dtb__408, dtb__409, dtb__410) -> (B_dData_dList.C_List__x58__x58_ (dtb__407, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__411, dtb__412, dtb__413) -> (B_dData_dList.C_List__x58__x58_ (dtb__411, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__414, dtb__415, dtb__416, dtb__417) -> (B_dData_dList.C_List__x58__x58_ (dtb__414, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__418, dtb__419, dtb__420, dtb__421) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DTrait (dtb__422, dtb__423, dtb__424, dtb__425, dtb__426) -> (B_dData_dList.C_List__x58__x58_ (dtb__422, (v_traitMethodNames dtb__425)))
  | Frontend_dAst.C_Decl_DRecord (dtb__427, dtb__428, dtb__429, dtb__430, dtb__431, dtb__432, dtb__433) -> (B_dData_dList.C_List__x58__x58_ (dtb__427, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__434, dtb__435, dtb__436, dtb__437, dtb__438, dtb__439, dtb__440, dtb__441, dtb__442, dtb__443) -> (B_dData_dList.C_List__x58__x58_ (dtb__434, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1248 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__444, dtb__445) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__444)) (v_definedNamesOf dtb__445))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1233 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1267 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__446) mc0) then true else ((v_anyNameIn mc0) dtb__447))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1223 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1279 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__448, dtb__449) -> (match dtb__448 with
  | Frontend_dAst.C_Decl_DInstance (dtb__450, dtb__451, dtb__452, dtb__453) -> true
  | _ -> (v_anyInstanceDecl dtb__449)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 743 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u799 : string) (dtb_u_u802 : int) (dtb_u_u803 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u804 : string) (dtb_u_u805 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u806 : string B_dData_dList.t_List) (dtb_u_u807 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u802 <= 0) then (let dtb_u_u809 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u810 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u809)))) else (match dtb_u_u807 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u812 = (Base_dDiag.C_Check_OkC (dtb_u_u805)) in (Obj.repr ((fun (dtb_u_u813 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u812))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u814, dtb_u_u815) -> (Obj.repr ((fun (dtb_u_u820 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u823 = ((((((((v_loadModule_u_udirect dtb_u_u799) (dtb_u_u802 - 1)) dtb_u_u803) dtb_u_u804) dtb_u_u805) dtb_u_u806) dtb_u_u814) dtb_u_u820) in (match dtb_u_u823 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u824) -> (let dtb_u_u826 = (Base_dDiag.C_Check_ErrC (dtb_u_u824)) in dtb_u_u826)
  | Base_dDiag.C_Check_OkC (dtb_u_u828) -> ((Obj.magic (((((((v_loadAll dtb_u_u799) (dtb_u_u802 - 1)) dtb_u_u803) dtb_u_u804) dtb_u_u828) dtb_u_u806) dtb_u_u815)) dtb_u_u820)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 774 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u829 : string) (dtb_u_u832 : int) (dtb_u_u833 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u834 : string) (dtb_u_u835 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u836 : string B_dData_dList.t_List) (dtb_u_u837 : Frontend_dAst.t_Import) -> (let dtb_u_u838 = (Frontend_dAst.v_importName dtb_u_u837) in (if (dtb_u_u832 <= 0) then (let dtb_u_u840 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u841 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u840)))) else (match ((Loader_dModules.v_findModule dtb_u_u835) dtb_u_u838) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u842) -> (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u833) dtb_u_u834) dtb_u_u842) then (let dtb_u_u844 = (Base_dDiag.C_Check_OkC (dtb_u_u835)) in (Obj.repr ((fun (dtb_u_u845 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u844)))) else (let dtb_u_u847 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u837)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u838, (Loader_dModules.v_modulePackageOf dtb_u_u842)))) dtb_u_u838) (Loader_dModules.v_modulePackageOf dtb_u_u842))) in (Obj.repr ((fun (dtb_u_u848 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u847)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u838) dtb_u_u836) then (let dtb_u_u850 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u837)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u838) dtb_u_u836)))) ((v_showCycle dtb_u_u838) dtb_u_u836))) in (Obj.repr ((fun (dtb_u_u851 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u850)))) else (if (Loader_dModules.v_validModuleName dtb_u_u838) then (Obj.repr ((fun (dtb_u_u856 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u859 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u829) dtb_u_u833) dtb_u_u838) dtb_u_u834) (Frontend_dAst.v_importSpan dtb_u_u837)) dtb_u_u856) in (match dtb_u_u859 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u860) -> (match (dtb_u_u837).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u862 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u862)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u864) -> (let dtb_u_u872 = ((((((v_pathPrefixOf_u_udirect dtb_u_u829) dtb_u_u833) dtb_u_u834) (Base_dSource.v_splitOnDot dtb_u_u838)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u838)) - 1)) dtb_u_u856) in (let dtb_u_u873 = dtb_u_u872 in (match dtb_u_u873 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u874) -> (match dtb_u_u874 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u875; B_dData_dPair.f_Pair_second = dtb_u_u876 } -> (let dtb_u_u884 = ((((((((v_loadModule_u_udirect dtb_u_u829) (dtb_u_u832 - 1)) dtb_u_u833) dtb_u_u834) dtb_u_u835) dtb_u_u836) { Frontend_dAst.f_Import_importName = dtb_u_u875; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u837)) }) dtb_u_u856) in (match dtb_u_u884 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> (let dtb_u_u887 = (Base_dDiag.C_Check_ErrC (dtb_u_u885)) in dtb_u_u887)
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (match ((Loader_dModules.v_findModule dtb_u_u889) dtb_u_u875) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u891 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u891)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u893) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u889) dtb_u_u875) ((v_nsDropLocal dtb_u_u876) (Base_dSource.v_splitOnDot dtb_u_u838))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u895 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u895)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u897) -> ((Obj.magic (((((((v_loadModule dtb_u_u829) (dtb_u_u832 - 1)) dtb_u_u833) dtb_u_u834) dtb_u_u889) dtb_u_u836) { Frontend_dAst.f_Import_importName = dtb_u_u897; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u837)) })) dtb_u_u856)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u899 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u899)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u901) -> (let dtb_u_u902 = (B_dData_dPair.v_firstOf dtb_u_u901) in (let dtb_u_u903 = (B_dData_dPair.v_secondOf dtb_u_u901) in (let dtb_u_u904 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u838)) else 0) in (let dtb_u_u912 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u829) dtb_u_u902) dtb_u_u856) in (let dtb_u_u920 = ((((v_parseFileWithPath_u_udirect dtb_u_u829) dtb_u_u902) dtb_u_u912) dtb_u_u856) in (match dtb_u_u920 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u921) -> (let dtb_u_u923 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u923)
  | Base_dDiag.C_Check_OkC (dtb_u_u925) -> (let dtb_u_u926 = (B_dData_dPair.v_firstOf dtb_u_u925) in (let dtb_u_u927 = (B_dData_dPair.v_secondOf dtb_u_u925) in (let dtb_u_u928 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u929 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u930 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u931 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u932 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u933 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u934 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u935 = ((v_namespaceImportsOf dtb_u_u929) dtb_u_u933) in (match ((v_validateModuleHeader dtb_u_u838) dtb_u_u928) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u936) -> (let dtb_u_u938 = (Base_dDiag.C_Check_ErrC (dtb_u_u936)) in dtb_u_u938)
  | Base_dDiag.C_Check_OkC (dtb_u_u940) -> (match ((Loader_dModules.v_validateImports dtb_u_u838) dtb_u_u935) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiag.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((((v_implicitPrelude_u_udirect dtb_u_u829) dtb_u_u833) (Frontend_dPackages_dPkg.v_rootName dtb_u_u903)) dtb_u_u838) dtb_u_u935) dtb_u_u856) in (match dtb_u_u953 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u954) -> (let dtb_u_u956 = (Base_dDiag.C_Check_ErrC (dtb_u_u954)) in dtb_u_u956)
  | Base_dDiag.C_Check_OkC (dtb_u_u958) -> (let dtb_u_u966 = ((((((((v_loadAll_u_udirect dtb_u_u829) (dtb_u_u832 - 1)) dtb_u_u833) (Frontend_dPackages_dPkg.v_rootName dtb_u_u903)) dtb_u_u835) (B_dData_dList.C_List__x58__x58_ (dtb_u_u838, dtb_u_u836))) ((B_dData_dList.v_append dtb_u_u935) dtb_u_u958)) dtb_u_u856) in (match dtb_u_u966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u967) -> (let dtb_u_u969 = (Base_dDiag.C_Check_ErrC (dtb_u_u967)) in dtb_u_u969)
  | Base_dDiag.C_Check_OkC (dtb_u_u971) -> (let dtb_u_u972 = ((Loader_dModules.v_normalizeImports dtb_u_u971) dtb_u_u935) in (match (v_withSelectors dtb_u_u931) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u973) -> (let dtb_u_u975 = (Base_dDiag.C_Check_ErrC (dtb_u_u973)) in dtb_u_u975)
  | Base_dDiag.C_Check_OkC (dtb_u_u977) -> (match (((((((v_computeExports dtb_u_u971) dtb_u_u838) dtb_u_u928) dtb_u_u972) dtb_u_u931) dtb_u_u932) dtb_u_u933) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u978) -> (let dtb_u_u980 = (Base_dDiag.C_Check_ErrC (dtb_u_u978)) in dtb_u_u980)
  | Base_dDiag.C_Check_OkC (dtb_u_u982) -> (let dtb_u_u983 = dtb_u_u930 in (let dtb_u_u985 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u838; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u903); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u972; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u958; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u977; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u982; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u983; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u972) dtb_u_u928)) ((Loader_dModules.v_reexportedImportNames dtb_u_u972) dtb_u_u933)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u838) dtb_u_u934); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u982); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u927; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u977) }, dtb_u_u971)))) in dtb_u_u985))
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
))))))
  | _ -> failwith "DT: impossible branch"
))))) else (let dtb_u_u988 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u837)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u838))) dtb_u_u838)) in (Obj.repr ((fun (dtb_u_u989 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u988))))))
  | _ -> failwith "DT: impossible branch"
))))
# 743 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u809 = (Base_dDiag.v_icFuel "loader") in dtb_u_u809) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u812 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u812)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u814, dtb_u_u815) -> (let dtb_u_u823 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) dtb_u_u814) _u_ueffTok) in (match dtb_u_u823 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u824) -> (let dtb_u_u826 = (Base_dDiag.C_Check_ErrC (dtb_u_u824)) in dtb_u_u826)
  | Base_dDiag.C_Check_OkC (dtb_u_u828) -> ((Obj.magic (((((((v_loadAll nFs) (fuel - 1)) roots) importerPkg) dtb_u_u828) stack) dtb_u_u815)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 774 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u838 = (Frontend_dAst.v_importName imp) in (if (fuel <= 0) then (let dtb_u_u840 = (Base_dDiag.v_icFuel "loader") in dtb_u_u840) else (match ((Loader_dModules.v_findModule modules) dtb_u_u838) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u842) -> (if (((Loader_dModules.v_moduleVisibleTo roots) importerPkg) dtb_u_u842) then (let dtb_u_u844 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u844) else (let dtb_u_u847 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u838, (Loader_dModules.v_modulePackageOf dtb_u_u842)))) dtb_u_u838) (Loader_dModules.v_modulePackageOf dtb_u_u842))) in dtb_u_u847))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u838) stack) then (let dtb_u_u850 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u838) stack)))) ((v_showCycle dtb_u_u838) stack))) in dtb_u_u850) else (if (Loader_dModules.v_validModuleName dtb_u_u838) then (let dtb_u_u859 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) roots) dtb_u_u838) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u859 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u860) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u862 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u862)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u864) -> (let dtb_u_u872 = ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u838)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u838)) - 1)) _u_ueffTok) in (let dtb_u_u873 = dtb_u_u872 in (match dtb_u_u873 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u874) -> (match dtb_u_u874 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u875; B_dData_dPair.f_Pair_second = dtb_u_u876 } -> (let dtb_u_u884 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u875; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u884 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> (let dtb_u_u887 = (Base_dDiag.C_Check_ErrC (dtb_u_u885)) in dtb_u_u887)
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (match ((Loader_dModules.v_findModule dtb_u_u889) dtb_u_u875) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u891 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u891)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u893) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u889) dtb_u_u875) ((v_nsDropLocal dtb_u_u876) (Base_dSource.v_splitOnDot dtb_u_u838))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u895 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u895)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u897) -> ((Obj.magic (((((((v_loadModule nFs) (fuel - 1)) roots) importerPkg) dtb_u_u889) stack) { Frontend_dAst.f_Import_importName = dtb_u_u897; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) })) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u899 = (Base_dDiag.C_Check_ErrC (dtb_u_u860)) in dtb_u_u899)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u901) -> (let dtb_u_u902 = (B_dData_dPair.v_firstOf dtb_u_u901) in (let dtb_u_u903 = (B_dData_dPair.v_secondOf dtb_u_u901) in (let dtb_u_u904 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u838)) else 0) in (let dtb_u_u912 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u902) _u_ueffTok) in (let dtb_u_u920 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u902) dtb_u_u912) _u_ueffTok) in (match dtb_u_u920 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u921) -> (let dtb_u_u923 = (Base_dDiag.C_Check_ErrC (dtb_u_u921)) in dtb_u_u923)
  | Base_dDiag.C_Check_OkC (dtb_u_u925) -> (let dtb_u_u926 = (B_dData_dPair.v_firstOf dtb_u_u925) in (let dtb_u_u927 = (B_dData_dPair.v_secondOf dtb_u_u925) in (let dtb_u_u928 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u929 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u930 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u931 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u932 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u933 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u934 = (dtb_u_u926).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u935 = ((v_namespaceImportsOf dtb_u_u929) dtb_u_u933) in (match ((v_validateModuleHeader dtb_u_u838) dtb_u_u928) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u936) -> (let dtb_u_u938 = (Base_dDiag.C_Check_ErrC (dtb_u_u936)) in dtb_u_u938)
  | Base_dDiag.C_Check_OkC (dtb_u_u940) -> (match ((Loader_dModules.v_validateImports dtb_u_u838) dtb_u_u935) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u941) -> (let dtb_u_u943 = (Base_dDiag.C_Check_ErrC (dtb_u_u941)) in dtb_u_u943)
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> (let dtb_u_u953 = ((((((v_implicitPrelude_u_udirect nFs) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u903)) dtb_u_u838) dtb_u_u935) _u_ueffTok) in (match dtb_u_u953 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u954) -> (let dtb_u_u956 = (Base_dDiag.C_Check_ErrC (dtb_u_u954)) in dtb_u_u956)
  | Base_dDiag.C_Check_OkC (dtb_u_u958) -> (let dtb_u_u966 = ((((((((v_loadAll_u_udirect nFs) (fuel - 1)) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u903)) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u838, stack))) ((B_dData_dList.v_append dtb_u_u935) dtb_u_u958)) _u_ueffTok) in (match dtb_u_u966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u967) -> (let dtb_u_u969 = (Base_dDiag.C_Check_ErrC (dtb_u_u967)) in dtb_u_u969)
  | Base_dDiag.C_Check_OkC (dtb_u_u971) -> (let dtb_u_u972 = ((Loader_dModules.v_normalizeImports dtb_u_u971) dtb_u_u935) in (match (v_withSelectors dtb_u_u931) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u973) -> (let dtb_u_u975 = (Base_dDiag.C_Check_ErrC (dtb_u_u973)) in dtb_u_u975)
  | Base_dDiag.C_Check_OkC (dtb_u_u977) -> (match (((((((v_computeExports dtb_u_u971) dtb_u_u838) dtb_u_u928) dtb_u_u972) dtb_u_u931) dtb_u_u932) dtb_u_u933) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u978) -> (let dtb_u_u980 = (Base_dDiag.C_Check_ErrC (dtb_u_u978)) in dtb_u_u980)
  | Base_dDiag.C_Check_OkC (dtb_u_u982) -> (let dtb_u_u983 = dtb_u_u930 in (let dtb_u_u985 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u838; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u903); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u972; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u958; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u977; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u982; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u983; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u972) dtb_u_u928)) ((Loader_dModules.v_reexportedImportNames dtb_u_u972) dtb_u_u933)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u838) dtb_u_u934); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u982); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u927; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u977) }, dtb_u_u971)))) in dtb_u_u985))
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
))))))
  | _ -> failwith "DT: impossible branch"
)) else (let dtb_u_u988 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u838))) dtb_u_u838)) in dtb_u_u988)))
  | _ -> failwith "DT: impossible branch"
))))

# 885 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (dtb_u_u990 : string) (dtb_u_u993 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u994 : string) (dtb_u_u995 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1000 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1003 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u990) dtb_u_u994) dtb_u_u1000) in (if dtb_u_u1003 then (let dtb_u_u1011 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u990) dtb_u_u994) dtb_u_u1000) in (let dtb_u_u1019 = ((((v_parseFileWithPath_u_udirect dtb_u_u990) dtb_u_u994) dtb_u_u1011) dtb_u_u1000) in (match dtb_u_u1019 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1020) -> (let dtb_u_u1022 = (Base_dDiag.C_Check_ErrC (dtb_u_u1020)) in dtb_u_u1022)
  | Base_dDiag.C_Check_OkC (dtb_u_u1024) -> (let dtb_u_u1025 = (B_dData_dPair.v_firstOf dtb_u_u1024) in (let dtb_u_u1026 = (B_dData_dPair.v_secondOf dtb_u_u1024) in (let dtb_u_u1027 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1028 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1029 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1030 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1031 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1032 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1033 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1034 = dtb_u_u1027 in (match dtb_u_u1034 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1028) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1035) -> (let dtb_u_u1037 = (Base_dDiag.C_Check_ErrC (dtb_u_u1035)) in dtb_u_u1037)
  | Base_dDiag.C_Check_OkC (dtb_u_u1039) -> (let dtb_u_u1047 = ((((((v_implicitPrelude_u_udirect dtb_u_u990) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u993)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u993)) "") dtb_u_u1028) dtb_u_u1000) in (match dtb_u_u1047 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1048) -> (let dtb_u_u1050 = (Base_dDiag.C_Check_ErrC (dtb_u_u1048)) in dtb_u_u1050)
  | Base_dDiag.C_Check_OkC (dtb_u_u1052) -> (let dtb_u_u1060 = ((((((((v_loadAll_u_udirect dtb_u_u990) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u993)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u993)) dtb_u_u995) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1028) dtb_u_u1052)) dtb_u_u1000) in (let dtb_u_u1062 = (match dtb_u_u1060 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1064) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1064))
  | Base_dDiag.C_Check_OkC (dtb_u_u1065) -> (let dtb_u_u1066 = ((Loader_dModules.v_normalizeImports dtb_u_u1065) dtb_u_u1028) in (match (v_withSelectors dtb_u_u1030) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1067))
  | Base_dDiag.C_Check_OkC (dtb_u_u1068) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u993)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1068; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1066; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1052; Loader_dModules.f_Project_projectModules = dtb_u_u1065; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u993); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1029; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u993)) dtb_u_u994); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1026 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1062))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1069) -> (match dtb_u_u1069 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1070; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1071; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1072; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1073; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1074; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1075; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1076 } -> (let dtb_u_u1078 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u1076))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u994))) dtb_u_u994)) in dtb_u_u1078)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1081 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u994))) dtb_u_u994) in dtb_u_u1081)))))))

# 885 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1003 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1003 then (let dtb_u_u1011 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1019 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1011) _u_ueffTok) in (match dtb_u_u1019 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1020) -> (let dtb_u_u1022 = (Base_dDiag.C_Check_ErrC (dtb_u_u1020)) in dtb_u_u1022)
  | Base_dDiag.C_Check_OkC (dtb_u_u1024) -> (let dtb_u_u1025 = (B_dData_dPair.v_firstOf dtb_u_u1024) in (let dtb_u_u1026 = (B_dData_dPair.v_secondOf dtb_u_u1024) in (let dtb_u_u1027 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1028 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1029 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1030 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1031 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1032 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1033 = (dtb_u_u1025).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1034 = dtb_u_u1027 in (match dtb_u_u1034 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1028) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1035) -> (let dtb_u_u1037 = (Base_dDiag.C_Check_ErrC (dtb_u_u1035)) in dtb_u_u1037)
  | Base_dDiag.C_Check_OkC (dtb_u_u1039) -> (let dtb_u_u1047 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1028) _u_ueffTok) in (match dtb_u_u1047 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1048) -> (let dtb_u_u1050 = (Base_dDiag.C_Check_ErrC (dtb_u_u1048)) in dtb_u_u1050)
  | Base_dDiag.C_Check_OkC (dtb_u_u1052) -> (let dtb_u_u1060 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1028) dtb_u_u1052)) _u_ueffTok) in (let dtb_u_u1062 = (match dtb_u_u1060 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1064) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1064))
  | Base_dDiag.C_Check_OkC (dtb_u_u1065) -> (let dtb_u_u1066 = ((Loader_dModules.v_normalizeImports dtb_u_u1065) dtb_u_u1028) in (match (v_withSelectors dtb_u_u1030) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1067))
  | Base_dDiag.C_Check_OkC (dtb_u_u1068) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1068; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1066; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1052; Loader_dModules.f_Project_projectModules = dtb_u_u1065; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1029; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1026 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1062))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1069) -> (match dtb_u_u1069 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1070; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1071; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1072; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1073; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1074; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1075; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1076 } -> (let dtb_u_u1078 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u1076))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)) in dtb_u_u1078)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1081 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u1081))))

# 868 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 868 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 936 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1088 : string) (dtb_u_u1091 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1092 : string B_dData_dList.t_List) (dtb_u_u1093 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1094 = ((B_dData_dList.v_map (fun (dtb_u_u1108 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1108; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1092) in (Obj.repr ((fun (dtb_u_u1099 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1102 = ((((((((v_loadAll_u_udirect dtb_u_u1088) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1091)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1091)) dtb_u_u1093) B_dData_dList.C_List_Nil) dtb_u_u1094) dtb_u_u1099) in (let dtb_u_u1104 = (match dtb_u_u1102 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1106) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1106))
  | Base_dDiag.C_Check_OkC (dtb_u_u1107) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1091)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1107; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1091); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1091); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1104)))))))

# 936 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1094 = ((B_dData_dList.v_map (fun (dtb_u_u1108 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1108; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1102 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) dtb_u_u1094) _u_ueffTok) in (let dtb_u_u1104 = (match dtb_u_u1102 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1106) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1106))
  | Base_dDiag.C_Check_OkC (dtb_u_u1107) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1107; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1104))))

# 933 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 933 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 955 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1114 : string) (dtb_u_u1117 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1118 : string) (dtb_u_u1119 : string) (dtb_u_u1120 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1125 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1128 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1114) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1118) dtb_u_u1119) dtb_u_u1125) in (match dtb_u_u1128 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1129) -> (let dtb_u_u1131 = (Base_dDiag.C_Check_ErrC (dtb_u_u1129)) in dtb_u_u1131)
  | Base_dDiag.C_Check_OkC (dtb_u_u1133) -> (let dtb_u_u1134 = (B_dData_dPair.v_firstOf dtb_u_u1133) in (let dtb_u_u1135 = (B_dData_dPair.v_secondOf dtb_u_u1133) in (let dtb_u_u1136 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1137 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1138 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1139 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1140 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1141 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1142 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1143 = dtb_u_u1136 in (match dtb_u_u1143 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1137) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1144) -> (let dtb_u_u1146 = (Base_dDiag.C_Check_ErrC (dtb_u_u1144)) in dtb_u_u1146)
  | Base_dDiag.C_Check_OkC (dtb_u_u1148) -> (let dtb_u_u1156 = ((((((v_implicitPrelude_u_udirect dtb_u_u1114) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1117)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1117)) "") dtb_u_u1137) dtb_u_u1125) in (match dtb_u_u1156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1157) -> (let dtb_u_u1159 = (Base_dDiag.C_Check_ErrC (dtb_u_u1157)) in dtb_u_u1159)
  | Base_dDiag.C_Check_OkC (dtb_u_u1161) -> (let dtb_u_u1169 = ((((((((v_loadAll_u_udirect dtb_u_u1114) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1117)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1117)) dtb_u_u1120) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1137) dtb_u_u1161)) dtb_u_u1125) in (let dtb_u_u1171 = (match dtb_u_u1169 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1173) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1173))
  | Base_dDiag.C_Check_OkC (dtb_u_u1174) -> (let dtb_u_u1175 = ((Loader_dModules.v_normalizeImports dtb_u_u1174) dtb_u_u1137) in (match (v_withSelectors dtb_u_u1139) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiag.C_Check_OkC (dtb_u_u1177) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1117)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1177; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1175; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1161; Loader_dModules.f_Project_projectModules = dtb_u_u1174; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1117); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1138; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1117)) dtb_u_u1118); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1135 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1171))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1178) -> (match dtb_u_u1178 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1179; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1180; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1181; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1182; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1183; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1184; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1185 } -> (let dtb_u_u1187 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1118))) dtb_u_u1118) in dtb_u_u1187)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 955 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1128 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1128 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1129) -> (let dtb_u_u1131 = (Base_dDiag.C_Check_ErrC (dtb_u_u1129)) in dtb_u_u1131)
  | Base_dDiag.C_Check_OkC (dtb_u_u1133) -> (let dtb_u_u1134 = (B_dData_dPair.v_firstOf dtb_u_u1133) in (let dtb_u_u1135 = (B_dData_dPair.v_secondOf dtb_u_u1133) in (let dtb_u_u1136 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1137 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1138 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1139 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1140 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1141 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1142 = (dtb_u_u1134).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1143 = dtb_u_u1136 in (match dtb_u_u1143 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1137) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1144) -> (let dtb_u_u1146 = (Base_dDiag.C_Check_ErrC (dtb_u_u1144)) in dtb_u_u1146)
  | Base_dDiag.C_Check_OkC (dtb_u_u1148) -> (let dtb_u_u1156 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1137) _u_ueffTok) in (match dtb_u_u1156 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1157) -> (let dtb_u_u1159 = (Base_dDiag.C_Check_ErrC (dtb_u_u1157)) in dtb_u_u1159)
  | Base_dDiag.C_Check_OkC (dtb_u_u1161) -> (let dtb_u_u1169 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1137) dtb_u_u1161)) _u_ueffTok) in (let dtb_u_u1171 = (match dtb_u_u1169 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1173) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1173))
  | Base_dDiag.C_Check_OkC (dtb_u_u1174) -> (let dtb_u_u1175 = ((Loader_dModules.v_normalizeImports dtb_u_u1174) dtb_u_u1137) in (match (v_withSelectors dtb_u_u1139) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiag.C_Check_OkC (dtb_u_u1177) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1177; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1175; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1161; Loader_dModules.f_Project_projectModules = dtb_u_u1174; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1138; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1135 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1171))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1178) -> (match dtb_u_u1178 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1179; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1180; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1181; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1182; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1183; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1184; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1185 } -> (let dtb_u_u1187 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label) in dtb_u_u1187)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 951 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 951 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1005 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1195 : string) (dtb_u_u1198 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1199 : string) (dtb_u_u1200 : string) (dtb_u_u1201 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1206 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1209 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1195) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1199) dtb_u_u1200) dtb_u_u1206) in (match dtb_u_u1209 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1210) -> (let dtb_u_u1212 = (Base_dDiag.C_Check_ErrC (dtb_u_u1210)) in dtb_u_u1212)
  | Base_dDiag.C_Check_OkC (dtb_u_u1214) -> (let dtb_u_u1215 = (B_dData_dPair.v_firstOf dtb_u_u1214) in (let dtb_u_u1216 = (B_dData_dPair.v_secondOf dtb_u_u1214) in (let dtb_u_u1217 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1218 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1219 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1220 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1221 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1222 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1223 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1224 = dtb_u_u1217 in (match dtb_u_u1224 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1225) -> (match dtb_u_u1225 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1226; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1227; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1228; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1229; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1230; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1231; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1232 } -> (let dtb_u_u1233 = ((v_namespaceImportsOf dtb_u_u1218) dtb_u_u1222) in (match ((Loader_dModules.v_validateImports dtb_u_u1226) dtb_u_u1233) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1234) -> (let dtb_u_u1236 = (Base_dDiag.C_Check_ErrC (dtb_u_u1234)) in dtb_u_u1236)
  | Base_dDiag.C_Check_OkC (dtb_u_u1238) -> (let dtb_u_u1246 = ((((((v_implicitPrelude_u_udirect dtb_u_u1195) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1198)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1198)) dtb_u_u1226) dtb_u_u1233) dtb_u_u1206) in (match dtb_u_u1246 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1247) -> (let dtb_u_u1249 = (Base_dDiag.C_Check_ErrC (dtb_u_u1247)) in dtb_u_u1249)
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (let dtb_u_u1259 = ((((((((v_loadAll_u_udirect dtb_u_u1195) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1198)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1198)) dtb_u_u1201) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1233) dtb_u_u1251)) dtb_u_u1206) in (match dtb_u_u1259 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1260) -> (let dtb_u_u1262 = (Base_dDiag.C_Check_ErrC (dtb_u_u1260)) in dtb_u_u1262)
  | Base_dDiag.C_Check_OkC (dtb_u_u1264) -> (let dtb_u_u1265 = ((Loader_dModules.v_normalizeImports dtb_u_u1264) dtb_u_u1233) in (match (v_withSelectors dtb_u_u1220) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1266) -> (let dtb_u_u1268 = (Base_dDiag.C_Check_ErrC (dtb_u_u1266)) in dtb_u_u1268)
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (match (((((((v_computeExports dtb_u_u1264) dtb_u_u1226) dtb_u_u1217) dtb_u_u1265) dtb_u_u1220) dtb_u_u1221) dtb_u_u1222) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1271) -> (let dtb_u_u1273 = (Base_dDiag.C_Check_ErrC (dtb_u_u1271)) in dtb_u_u1273)
  | Base_dDiag.C_Check_OkC (dtb_u_u1275) -> (let dtb_u_u1276 = dtb_u_u1219 in (let dtb_u_u1278 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1198)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1265; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1251; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1226; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1198); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1265; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1251; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1270; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1275; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1276; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1265) ((B_dData_dList.v_append dtb_u_u1228) dtb_u_u1222)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1226) dtb_u_u1223); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1275); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1216; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1270) }, dtb_u_u1264)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1198); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1198); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1278))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded dtb_u_u1195) dtb_u_u1198) dtb_u_u1199) dtb_u_u1200) dtb_u_u1201)) dtb_u_u1206)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1005 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1209 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1209 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1210) -> (let dtb_u_u1212 = (Base_dDiag.C_Check_ErrC (dtb_u_u1210)) in dtb_u_u1212)
  | Base_dDiag.C_Check_OkC (dtb_u_u1214) -> (let dtb_u_u1215 = (B_dData_dPair.v_firstOf dtb_u_u1214) in (let dtb_u_u1216 = (B_dData_dPair.v_secondOf dtb_u_u1214) in (let dtb_u_u1217 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1218 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1219 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1220 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1221 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1222 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1223 = (dtb_u_u1215).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1224 = dtb_u_u1217 in (match dtb_u_u1224 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1225) -> (match dtb_u_u1225 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1226; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1227; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1228; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1229; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1230; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1231; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1232 } -> (let dtb_u_u1233 = ((v_namespaceImportsOf dtb_u_u1218) dtb_u_u1222) in (match ((Loader_dModules.v_validateImports dtb_u_u1226) dtb_u_u1233) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1234) -> (let dtb_u_u1236 = (Base_dDiag.C_Check_ErrC (dtb_u_u1234)) in dtb_u_u1236)
  | Base_dDiag.C_Check_OkC (dtb_u_u1238) -> (let dtb_u_u1246 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1226) dtb_u_u1233) _u_ueffTok) in (match dtb_u_u1246 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1247) -> (let dtb_u_u1249 = (Base_dDiag.C_Check_ErrC (dtb_u_u1247)) in dtb_u_u1249)
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (let dtb_u_u1259 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1233) dtb_u_u1251)) _u_ueffTok) in (match dtb_u_u1259 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1260) -> (let dtb_u_u1262 = (Base_dDiag.C_Check_ErrC (dtb_u_u1260)) in dtb_u_u1262)
  | Base_dDiag.C_Check_OkC (dtb_u_u1264) -> (let dtb_u_u1265 = ((Loader_dModules.v_normalizeImports dtb_u_u1264) dtb_u_u1233) in (match (v_withSelectors dtb_u_u1220) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1266) -> (let dtb_u_u1268 = (Base_dDiag.C_Check_ErrC (dtb_u_u1266)) in dtb_u_u1268)
  | Base_dDiag.C_Check_OkC (dtb_u_u1270) -> (match (((((((v_computeExports dtb_u_u1264) dtb_u_u1226) dtb_u_u1217) dtb_u_u1265) dtb_u_u1220) dtb_u_u1221) dtb_u_u1222) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1271) -> (let dtb_u_u1273 = (Base_dDiag.C_Check_ErrC (dtb_u_u1271)) in dtb_u_u1273)
  | Base_dDiag.C_Check_OkC (dtb_u_u1275) -> (let dtb_u_u1276 = dtb_u_u1219 in (let dtb_u_u1278 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1265; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1251; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1226; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1265; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1251; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1270; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1275; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1276; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1265) ((B_dData_dList.v_append dtb_u_u1228) dtb_u_u1222)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1226) dtb_u_u1223); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1275); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1216; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1270) }, dtb_u_u1264)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1278))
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
)))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1001 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1001 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1073 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1286 : string) (dtb_u_u1289 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1290 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1291 : string) (dtb_u_u1292 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1292 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1293; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1294; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1295; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1296; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1297; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1298; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1299 } -> (let dtb_u_u1300 = ((v_namespaceImportsOf dtb_u_u1294) dtb_u_u1298) in (let dtb_u_u1301 = (let dtb_u_u1335 = dtb_u_u1293 in (match dtb_u_u1335 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1336) -> (match dtb_u_u1336 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1337; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1338; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1339; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1340; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1341; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1342; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1343 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1337; B_dData_dPair.f_Pair_second = dtb_u_u1337 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = dtb_u_u1291; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1302 = (B_dData_dPair.v_firstOf dtb_u_u1301) in (let dtb_u_u1303 = (B_dData_dPair.v_secondOf dtb_u_u1301) in (match ((Loader_dModules.v_validateImports dtb_u_u1302) dtb_u_u1300) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1304) -> (let dtb_u_u1306 = (Base_dDiag.C_Check_ErrC (dtb_u_u1304)) in (Obj.repr ((fun (dtb_u_u1307 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1306))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1308) -> (Obj.repr ((fun (dtb_u_u1313 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1316 = ((((((v_implicitPrelude_u_udirect dtb_u_u1286) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1289)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1289)) dtb_u_u1303) dtb_u_u1300) dtb_u_u1313) in (match dtb_u_u1316 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1319 = (Base_dDiag.C_Check_ErrC (dtb_u_u1317)) in dtb_u_u1319)
  | Base_dDiag.C_Check_OkC (dtb_u_u1321) -> (let dtb_u_u1329 = ((((((((v_loadAll_u_udirect dtb_u_u1286) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1289)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1289)) dtb_u_u1290) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1300) dtb_u_u1321)) dtb_u_u1313) in (let dtb_u_u1331 = (match dtb_u_u1329 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1333))
  | Base_dDiag.C_Check_OkC (dtb_u_u1334) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1334; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1334) ((B_dData_dList.v_append dtb_u_u1300) dtb_u_u1321)) dtb_u_u1295) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1331))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1073 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1293; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1294; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1295; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1296; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1297; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1298; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1299 } -> (let dtb_u_u1300 = ((v_namespaceImportsOf dtb_u_u1294) dtb_u_u1298) in (let dtb_u_u1301 = (let dtb_u_u1335 = dtb_u_u1293 in (match dtb_u_u1335 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1336) -> (match dtb_u_u1336 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1337; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1338; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1339; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1340; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1341; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1342; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1343 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1337; B_dData_dPair.f_Pair_second = dtb_u_u1337 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1302 = (B_dData_dPair.v_firstOf dtb_u_u1301) in (let dtb_u_u1303 = (B_dData_dPair.v_secondOf dtb_u_u1301) in (match ((Loader_dModules.v_validateImports dtb_u_u1302) dtb_u_u1300) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1304) -> (let dtb_u_u1306 = (Base_dDiag.C_Check_ErrC (dtb_u_u1304)) in dtb_u_u1306)
  | Base_dDiag.C_Check_OkC (dtb_u_u1308) -> (let dtb_u_u1316 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1303) dtb_u_u1300) _u_ueffTok) in (match dtb_u_u1316 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1317) -> (let dtb_u_u1319 = (Base_dDiag.C_Check_ErrC (dtb_u_u1317)) in dtb_u_u1319)
  | Base_dDiag.C_Check_OkC (dtb_u_u1321) -> (let dtb_u_u1329 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1300) dtb_u_u1321)) _u_ueffTok) in (let dtb_u_u1331 = (match dtb_u_u1329 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1333) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1333))
  | Base_dDiag.C_Check_OkC (dtb_u_u1334) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1334; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1334) ((B_dData_dList.v_append dtb_u_u1300) dtb_u_u1321)) dtb_u_u1295) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1331))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1061 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1344 : string) (dtb_u_u1347 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1348 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1349 : string) (dtb_u_u1350 : string) -> (Obj.repr ((fun (dtb_u_u1355 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1358 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1344) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1349) dtb_u_u1350) dtb_u_u1355) in (match dtb_u_u1358 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1359) -> (let dtb_u_u1361 = (Base_dDiag.C_Check_ErrC (dtb_u_u1359)) in dtb_u_u1361)
  | Base_dDiag.C_Check_OkC (dtb_u_u1363) -> ((Obj.magic (((((v_fixitiesFromParsed dtb_u_u1344) dtb_u_u1347) dtb_u_u1348) dtb_u_u1349) (B_dData_dPair.v_firstOf dtb_u_u1363))) dtb_u_u1355)
  | _ -> failwith "DT: impossible branch"
))))))

# 1061 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1358 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1358 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1359) -> (let dtb_u_u1361 = (Base_dDiag.C_Check_ErrC (dtb_u_u1359)) in dtb_u_u1361)
  | Base_dDiag.C_Check_OkC (dtb_u_u1363) -> ((Obj.magic (((((v_fixitiesFromParsed nFs) ctx) modules0) label) (B_dData_dPair.v_firstOf dtb_u_u1363))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1101 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1364 : string) (dtb_u_u1367 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1368 : string) (dtb_u_u1369 : string) -> (Obj.repr ((fun (dtb_u_u1374 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1377 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1364) dtb_u_u1367) B_dData_dList.C_List_Nil) dtb_u_u1368) dtb_u_u1369) dtb_u_u1374) in (let dtb_u_u1379 = (match dtb_u_u1377 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1381) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1381))
  | Base_dDiag.C_Check_OkC (dtb_u_u1382) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1382)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1379))))))

# 1101 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1377 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1379 = (match dtb_u_u1377 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1381) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1381))
  | Base_dDiag.C_Check_OkC (dtb_u_u1382) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1382)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1379)))

# 1273 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (v_anyInstanceDecl (Loader_dModules.v_moduleDeclsOf dtb__614))
  | _ -> failwith "DT: impossible branch"
))

# 1287 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1213 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (B_dData_dVec.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, B_dData_dVec.C_Vec_Nil)))))

# 1299 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__615) -> (match dtb__615 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__616, dtb__617) -> (B_dData_dList.C_List__x58__x58_ (dtb__616, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__618) -> (B_dData_dList.C_List__x58__x58_ (dtb__618, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__619) -> (B_dData_dList.C_List__x58__x58_ (dtb__619, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__620, dtb__621) -> dtb__621
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1310 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1314 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__622) mc0) then true else ((v_anyTargetIn mc0) dtb__623))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1202 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__624, dtb__625) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf mc0) (Frontend_dAst.v_importName dtb__624))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__624)) mc4) then true else ((v_anyTargetIn mc1) ((B_dData_dList.v_map v_exportTargetOf) es))) then true else (((v_importProvidesUsedFixity mc2) mc0) dtb__624)) then true else (((v_importProvidesDeclaredFixity mc3) mc0) dtb__624)) then true else ((v_moduleDeclaresInstance mc0) dtb__624)) in ((Base_dCommon.v_bind ((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) dtb__625)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__624), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1324 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__626, dtb__627, dtb__628, dtb__629) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DTrait (dtb__630, dtb__631, dtb__632, dtb__633, dtb__634) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DFun (dtb__635, dtb__636, dtb__637, dtb__638) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DSig (dtb__639, dtb__640, dtb__641, dtb__642) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DExtern (dtb__643, dtb__644, dtb__645, dtb__646) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DAxiom (dtb__647, dtb__648, dtb__649) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__650, dtb__651, dtb__652, dtb__653, dtb__654, dtb__655, dtb__656) -> dtb__653
  | Frontend_dAst.C_Decl_DData (dtb__657, dtb__658, dtb__659, dtb__660, dtb__661, dtb__662, dtb__663, dtb__664, dtb__665, dtb__666) -> dtb__661
  | _ -> failwith "DT: impossible branch"
))

# 1334 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__667, dtb__668) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__669, dtb__670) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__671, dtb__672, dtb__673) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__674, dtb__675, dtb__676) -> (B_dData_dList.C_List__x58__x58_ (dtb__674, mc0))
  | Frontend_dAst.C_Expr_EField (dtb__677, dtb__678, dtb__679) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__680, dtb__681, dtb__682, dtb__683) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__684, dtb__685, dtb__686) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__687, dtb__688, dtb__689, dtb__690) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__691, dtb__692, dtb__693, dtb__694, dtb__695, dtb__696) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__697, dtb__698, dtb__699) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__700, dtb__701, dtb__702) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__703, dtb__704) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__705, dtb__706) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__707, dtb__708) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__709, dtb__710) -> (B_dData_dList.C_List__x58__x58_ (dtb__709, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__711, dtb__712, dtb__713) -> (B_dData_dList.C_List__x58__x58_ (dtb__711, mc0))
  | Frontend_dAst.C_Pat_PStr (dtb__714, dtb__715) -> mc0
  | Frontend_dAst.C_Pat_PInt (dtb__716, dtb__717) -> mc0
  | Frontend_dAst.C_Pat_PCon (dtb__718, dtb__719, dtb__720) -> (B_dData_dList.C_List__x58__x58_ (dtb__718, mc0))
  | Frontend_dAst.C_Pat_PWild (dtb__721) -> mc0
  | Frontend_dAst.C_Pat_PAs (dtb__722, dtb__723, dtb__724) -> mc0
  | Frontend_dAst.C_Pat_PVar (dtb__725, dtb__726) -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1321 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_append ((((Frontend_dAstWalk.v_foldDecl v_exprRefStep) v_patRefStep) B_dData_dList.C_List_Nil) d)) (v_declExtraNames d)))

# 1292 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_concatMap v_expandGlobalName) (v_declRefNames d)))

# 1164 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let sourceRefs = ((B_dData_dList.v_concatMap v_declRefNames) sourceDecls) in (let interpRef = (if ((B_dData_dList.v_memName "interp") sourceRefs) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_interpMethodName) sourceRefs)) in (let names0 = ((B_dData_dList.v_concatMap v_declGlobalNames) decls) in (let names = (if interpRef then names0 else ((B_dData_dList.v_filter (fun (n : string) -> (n <> Base_dIntrinsics.v_interpMethodName))) names0)) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (let sourceNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) fixitySet))) sourceRefs)) in ((((((v_unusedImportWarningsGo modules) nameSet) sourceNames) decls) reexports) imports)))))))))))))))

# 1150 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let modules2 = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }, rest)) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWith release) modules2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dPair.f_Pair_second = warns })))))))))))

# 1136 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__727, dtb__728) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__727)) mc1) then ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__728)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__727, (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__727).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__727, dtb__728))) dtb__727))) (Loader_dModules.v_moduleDeclsOf dtb__727))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModuleGo mc0) dtb__727) dtb__728) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__727)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__728)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf p), (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf p)) (B_dData_dPair.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1125 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__729; Loader_dModules.f_Project_projectEntryImports = dtb__730; Loader_dModules.f_Project_projectImplicitImports = dtb__731; Loader_dModules.f_Project_projectModules = dtb__732; Loader_dModules.f_Project_projectEntryPkg = dtb__733; Loader_dModules.f_Project_projectEntryFixities = dtb__734; Loader_dModules.f_Project_projectEntryName = dtb__735; Loader_dModules.f_Project_projectEntryFacts = dtb__736 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__732) dtb__734) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__732) ((B_dData_dList.v_append dtb__730) dtb__731)) dtb__734) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__736) entryVisible)) dtb__729)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__735) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> (((((Loader_dResolve.v_resolveEntry mc0) dtb__732) dtb__733) ((B_dData_dList.v_append dtb__730) dtb__731)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings dtb__732) dtb__730) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__732)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append entryWarns) (B_dData_dPair.v_secondOf p2)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = entryDecls; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf p2) } }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1113 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1117 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 1361 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefNames = (fun (p : Frontend_dAst.t_Pat) -> (((Frontend_dAstWalk.v_foldPat v_patRefStep) B_dData_dList.C_List_Nil) p))

# 1365 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefNames = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_exprRefStep) B_dData_dList.C_List_Nil) e))
