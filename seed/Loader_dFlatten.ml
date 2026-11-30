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
  | { Loader_dModules.f_Module_moduleNameOf = dtb__232; Loader_dModules.f_Module_modulePackageOf = dtb__233; Loader_dModules.f_Module_moduleImportsOf = dtb__234; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb__235; Loader_dModules.f_Module_moduleDeclsOf = dtb__236; Loader_dModules.f_Module_moduleExportsOf = dtb__237; Loader_dModules.f_Module_moduleFixitiesOf = dtb__238; Loader_dModules.f_Module_moduleReexportsOf = dtb__239; Loader_dModules.f_Module_moduleOpaqueOf = dtb__240; Loader_dModules.f_Module_moduleExportIndexOf = dtb__241; Loader_dModules.f_Module_moduleFixFactsOf = dtb__242 } -> ((v_isRecordDecl dtb__230) dtb__236)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 337 "Vuna/Compiler/Loader/Flatten.vuna"
let v_typeRefDominates = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (match dtb__243 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__244; Loader_dModules.f_ExportRef_refTarget = dtb__245; Loader_dModules.f_ExportRef_refParent = dtb__246 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (match dtb__247 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__248; Loader_dModules.f_ExportRef_refTarget = dtb__249; Loader_dModules.f_ExportRef_refParent = dtb__250 } -> (if (if (if (dtb__244 = "type") then (dtb__248 = "ctor") else false) then (dtb__245 = dtb__249) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__245) else false)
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (match dtb__251 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__252; Loader_dModules.f_ExportRef_refTarget = dtb__253; Loader_dModules.f_ExportRef_refParent = dtb__254 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__252; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__253; Loader_dModules.f_ExportEntry_parent = dtb__254 }, B_dData_dList.C_List_Nil))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> (match dtb__255 with
  | { B_dData_dPair.f_Pair_first = dtb__256; B_dData_dPair.f_Pair_second = dtb__257 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__256); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 414 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__258, dtb__259) -> (let nd_uscrut6 = dtb__258 in (match nd_uscrut6 with
  | Frontend_dAst.C_Decl_DInstance (dtb__260, dtb__261, dtb__262, dtb__263) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__259)
  | Frontend_dAst.C_Decl_DTrait (dtb__264, dtb__265, dtb__266, dtb__267, dtb__268) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__264) ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_TraitMethod) -> ((Frontend_dAst.v_traitMethodName m) = mc1))) dtb__267)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__259))
  | Frontend_dAst.C_Decl_DRecord (dtb__269, dtb__270, dtb__271, dtb__272, dtb__273, dtb__274, dtb__275) -> (if (dtb__269 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__269) (B_dData_dList.C_List__x58__x58_ (dtb__269, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__259)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__259))
  | Frontend_dAst.C_Decl_DFun (dtb__276, dtb__277, dtb__278, dtb__279) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__259)
  | Frontend_dAst.C_Decl_DSig (dtb__280, dtb__281, dtb__282, dtb__283) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__259)
  | Frontend_dAst.C_Decl_DExtern (dtb__284, dtb__285, dtb__286, dtb__287) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__259)
  | Frontend_dAst.C_Decl_DAxiom (dtb__288, dtb__289, dtb__290) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__259)
  | Frontend_dAst.C_Decl_DData (dtb__291, dtb__292, dtb__293, dtb__294, dtb__295, dtb__296, dtb__297, dtb__298, dtb__299, dtb__300) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__291) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__294)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__259))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__302 with
  | B_dData_dList.C_List__x58__x58_ (dtb__303, dtb__304) -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__301).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__301).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 385 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__305) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__305); Loader_dModules.f_ExportRef_refParent = "" }))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 547 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> (if ((Frontend_dAst.v_importName dtb__308) = mc1) then true else ((v_hasImportOf dtb__309) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__310, dtb__311) -> (match dtb__310 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__312, dtb__313, dtb__314) -> (if (if ((v_hasImportOf mc0) dtb__312) then true else ((v_hasImportOf mc2) dtb__312)) then (((v_namespaceImportsGo mc0) dtb__311) mc2) else (((v_namespaceImportsGo mc0) dtb__311) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__312; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__313; Frontend_dAst.f_Import_importRef = dtb__314 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__311) mc2)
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
  | B_dData_dList.C_List__x58__x58_ (dtb__315, dtb__316) -> (match dtb__316 with
  | B_dData_dList.C_List_Nil -> dtb__315
  | _ -> (String.concat "" [dtb__315; ", "; (v_joinCommaNames dtb__316)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__317, dtb__318) -> (match dtb__318 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__317))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 445 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportBare = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__319; B_dData_dPair.f_Pair_second = dtb__320 } -> (match dtb__319 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_ownOrImportedTypeRef modules) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_ownOrImportedValueRef modules) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__321) -> (Base_dDiag.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__322) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__323) -> (if (((((v_typeRefDominates modules) decls) prefix) tr) vr) then (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__319) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((((((v_exportSelective modules) prefix) m) dtb__320) name) sp))))
)
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTypeAll = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__324; B_dData_dPair.f_Pair_second = dtb__325 } -> (match dtb__324 with
  | B_dData_dList.C_List_Nil -> (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (Base_dDiag.C_Check_OkC (dtb__326))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (let m = (B_dData_dPair.v_firstOf p) in (let tgt = ((B_dData_dPair.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__324) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportType es) dtb__325) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__325; Loader_dModules.f_ExportEntry_target = (dtb__327).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__327).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dRn.v_rnAt2 sp) (Base_dDiagnostics_dRn.C_RnErr_TypeNotExported (dtb__325, m))) dtb__325) m)
  | _ -> failwith "DT: impossible branch"
))))))
)
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 588 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (if (if ((dtb__328).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__328).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__329) else (B_dData_dList.C_List__x58__x58_ (dtb__328, ((v_filterExportMembers mc0) dtb__329))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportItemEntries = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__330, dtb__331) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__330) (Frontend_dAst.v_nodeRefSpan dtb__331))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__332, dtb__333, dtb__334) -> ((Base_dCommon.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__332) (Frontend_dAst.v_nodeRefSpan dtb__334))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((v_filterExportMembers dtb__333) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__335, dtb__336) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__335) (Frontend_dAst.v_nodeRefSpan dtb__336))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__337, dtb__338, dtb__339) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__337)) (fun (m : string) -> (match dtb__338 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOf mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> (if (dtb__340 = dtb__337) then (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__337) m), B_dData_dList.C_List_Nil)))) else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__337) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__340) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__341, dtb__342) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__341)) (fun (m : string) -> ((Loader_dModules.v_exportsOf mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 602 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__343, dtb__344) -> (let key = (v_exportEntryKey dtb__343) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__345) -> (((v_dedupeByFullKey dtb__344) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__344) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__343, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 620 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__346)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__347)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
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
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> (match dtb__348 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__349; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__350; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__351; Frontend_dAst.f_ModDecl_modDeclExports = dtb__352; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__353; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__354; Frontend_dAst.f_ModDecl_modDeclRef = dtb__355 } -> (if (dtb__349 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__355)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__349))) dtb__349))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__356, dtb__357) -> (match (dtb__356).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (B_dData_dList.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__356)), ((v_opaqueNamesOf mc0) dtb__357)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__357)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (B_dData_dList.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__356))), ((v_opaqueNamesOf mc0) dtb__357)))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 682 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__360, dtb__361, dtb__362) -> (match dtb__361 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__363) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__360, dtb__363, (Frontend_dAst.v_detachedNodeRef dtb__362)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__360, (Frontend_dAst.v_detachedNodeRef dtb__362)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__360, (Frontend_dAst.v_detachedNodeRef dtb__362)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__364, dtb__365) -> (Frontend_dAst.C_ExportItem_XBare (dtb__364, (Frontend_dAst.v_detachedNodeRef dtb__365)))
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Loader/Flatten.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (extraExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (extraReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__366) -> (match dtb__366 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__367; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__368; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__369; Frontend_dAst.f_ModDecl_modDeclExports = dtb__370; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__371; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__372; Frontend_dAst.f_ModDecl_modDeclRef = dtb__373 } -> (if dtb__368 then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__373)) (Base_dDiagnostics_dRn.C_RnErr_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__374) -> (match dtb__374 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__375; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__376; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__377; Frontend_dAst.f_ModDecl_modDeclExports = dtb__378; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__379; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__380; Frontend_dAst.f_ModDecl_modDeclRef = dtb__381 } -> (if dtb__376 then (((((v_explicitExports modules) prefix) decls) imports) dtb__377) else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 688 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 708 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__382) = mc1) then (dtb__382).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__383) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__385) -> (match dtb__385 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u643 : string) (dtb_u_u646 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u647 : string) -> (Obj.repr ((fun (dtb_u_u652 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u655 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u643) dtb_u_u646) "Prelude") dtb_u_u647) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u652) in (let dtb_u_u656 = (B_dData_dPair.v_firstOf dtb_u_u655) in (let dtb_u_u658 = ((v_implicitPreludeDeps dtb_u_u647) ((B_dData_dList.v_filter (fun (dtb_u_u660 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u660))) <> dtb_u_u647))) dtb_u_u656)) in dtb_u_u658)))))))

# 713 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u655 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u656 = (B_dData_dPair.v_firstOf dtb_u_u655) in (let dtb_u_u658 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u660 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u660))) <> importerPkg))) dtb_u_u656)) in dtb_u_u658))))

# 697 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u661 : string) (dtb_u_u664 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u665 : string) (dtb_u_u666 : string) (dtb_u_u667 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u664) dtb_u_u665)) then (let dtb_u_u669 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u670 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u669)))) else (if (dtb_u_u666 = "Prelude") then (let dtb_u_u672 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u673 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u672)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u667)) then (let dtb_u_u675 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u676 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u675)))) else (((v_implicitPreludeFrom dtb_u_u661) dtb_u_u664) dtb_u_u665)))))

# 697 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u669 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u669) else (if (currentName = "Prelude") then (let dtb_u_u672 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u672) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u675 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u675) else ((Obj.magic (((v_implicitPreludeFrom nFs) roots) importerPkg)) _u_ueffTok)))))

# 731 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 735 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 740 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 766 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__388, ((v_nsTakeLocal (mc0 - 1)) dtb__389))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u686 : string) (dtb_u_u689 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u690 : string) (dtb_u_u691 : string B_dData_dList.t_List) (dtb_u_u692 : int) -> (if (dtb_u_u692 < 1) then (let dtb_u_u694 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u695 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u694)))) else (Obj.repr ((fun (dtb_u_u700 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u703 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u686) dtb_u_u689) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u692) dtb_u_u691))) dtb_u_u690) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u700) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u703)) then (let dtb_u_u705 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u692) dtb_u_u691)); B_dData_dPair.f_Pair_second = dtb_u_u692 })) in dtb_u_u705) else ((Obj.magic (((((v_pathPrefixOf dtb_u_u686) dtb_u_u689) dtb_u_u690) dtb_u_u691) (dtb_u_u692 - 1))) dtb_u_u700))))))))
# 757 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u694 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u694) else (let dtb_u_u703 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u703)) then (let dtb_u_u705 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dPair.f_Pair_second = n })) in dtb_u_u705) else ((Obj.magic (((((v_pathPrefixOf nFs) roots) importerPkg) segs) (n - 1))) _u_ueffTok)))))

# 770 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__392, dtb__393) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__392, dtb__393)) else ((v_nsDropLocal (mc0 - 1)) dtb__393))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 743 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u711 : string) (dtb_u_u714 : int) (dtb_u_u715 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u716 : string) (dtb_u_u717 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u718 : string B_dData_dList.t_List) (dtb_u_u719 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u714 <= 0) then (let dtb_u_u721 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u722 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u721)))) else (match dtb_u_u719 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u724 = (Base_dDiag.C_Check_OkC (dtb_u_u717)) in (Obj.repr ((fun (dtb_u_u725 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u724))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u726, dtb_u_u727) -> (Obj.repr ((fun (dtb_u_u732 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u735 = ((((((((v_loadModule_u_udirect dtb_u_u711) (dtb_u_u714 - 1)) dtb_u_u715) dtb_u_u716) dtb_u_u717) dtb_u_u718) dtb_u_u726) dtb_u_u732) in (match dtb_u_u735 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u736) -> (let dtb_u_u738 = (Base_dDiag.C_Check_ErrC (dtb_u_u736)) in dtb_u_u738)
  | Base_dDiag.C_Check_OkC (dtb_u_u740) -> ((Obj.magic (((((((v_loadAll dtb_u_u711) (dtb_u_u714 - 1)) dtb_u_u715) dtb_u_u716) dtb_u_u740) dtb_u_u718) dtb_u_u727)) dtb_u_u732)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 774 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u741 : string) (dtb_u_u744 : int) (dtb_u_u745 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u746 : string) (dtb_u_u747 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u748 : string B_dData_dList.t_List) (dtb_u_u749 : Frontend_dAst.t_Import) -> (let dtb_u_u750 = (Frontend_dAst.v_importName dtb_u_u749) in (if (dtb_u_u744 <= 0) then (let dtb_u_u752 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u753 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u752)))) else (match ((Loader_dModules.v_findModule dtb_u_u747) dtb_u_u750) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u754) -> (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u745) dtb_u_u746) dtb_u_u754) then (let dtb_u_u756 = (Base_dDiag.C_Check_OkC (dtb_u_u747)) in (Obj.repr ((fun (dtb_u_u757 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u756)))) else (let dtb_u_u759 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u749)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u750, (Loader_dModules.v_modulePackageOf dtb_u_u754)))) dtb_u_u750) (Loader_dModules.v_modulePackageOf dtb_u_u754))) in (Obj.repr ((fun (dtb_u_u760 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u759)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u750) dtb_u_u748) then (let dtb_u_u762 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u749)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u750) dtb_u_u748)))) ((v_showCycle dtb_u_u750) dtb_u_u748))) in (Obj.repr ((fun (dtb_u_u763 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u762)))) else (if (Loader_dModules.v_validModuleName dtb_u_u750) then (Obj.repr ((fun (dtb_u_u768 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u771 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u741) dtb_u_u745) dtb_u_u750) dtb_u_u746) (Frontend_dAst.v_importSpan dtb_u_u749)) dtb_u_u768) in (match dtb_u_u771 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u772) -> (match (dtb_u_u749).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u774 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u774)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u776) -> (let dtb_u_u784 = ((((((v_pathPrefixOf_u_udirect dtb_u_u741) dtb_u_u745) dtb_u_u746) (Base_dSource.v_splitOnDot dtb_u_u750)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u750)) - 1)) dtb_u_u768) in (let dtb_u_u785 = dtb_u_u784 in (match dtb_u_u785 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u786) -> (match dtb_u_u786 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u787; B_dData_dPair.f_Pair_second = dtb_u_u788 } -> (let dtb_u_u796 = ((((((((v_loadModule_u_udirect dtb_u_u741) (dtb_u_u744 - 1)) dtb_u_u745) dtb_u_u746) dtb_u_u747) dtb_u_u748) { Frontend_dAst.f_Import_importName = dtb_u_u787; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u749)) }) dtb_u_u768) in (match dtb_u_u796 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u797) -> (let dtb_u_u799 = (Base_dDiag.C_Check_ErrC (dtb_u_u797)) in dtb_u_u799)
  | Base_dDiag.C_Check_OkC (dtb_u_u801) -> (match ((Loader_dModules.v_findModule dtb_u_u801) dtb_u_u787) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u803 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u803)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u805) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u801) dtb_u_u787) ((v_nsDropLocal dtb_u_u788) (Base_dSource.v_splitOnDot dtb_u_u750))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u807 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u807)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u809) -> ((Obj.magic (((((((v_loadModule dtb_u_u741) (dtb_u_u744 - 1)) dtb_u_u745) dtb_u_u746) dtb_u_u801) dtb_u_u748) { Frontend_dAst.f_Import_importName = dtb_u_u809; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u749)) })) dtb_u_u768)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u811 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u811)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u813) -> (let dtb_u_u814 = (B_dData_dPair.v_firstOf dtb_u_u813) in (let dtb_u_u815 = (B_dData_dPair.v_secondOf dtb_u_u813) in (let dtb_u_u816 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u750)) else 0) in (let dtb_u_u824 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u741) dtb_u_u814) dtb_u_u768) in (let dtb_u_u832 = ((((v_parseFileWithPath_u_udirect dtb_u_u741) dtb_u_u814) dtb_u_u824) dtb_u_u768) in (match dtb_u_u832 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u833) -> (let dtb_u_u835 = (Base_dDiag.C_Check_ErrC (dtb_u_u833)) in dtb_u_u835)
  | Base_dDiag.C_Check_OkC (dtb_u_u837) -> (let dtb_u_u838 = (B_dData_dPair.v_firstOf dtb_u_u837) in (let dtb_u_u839 = (B_dData_dPair.v_secondOf dtb_u_u837) in (let dtb_u_u840 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u841 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u842 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u843 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u844 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u845 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u846 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u847 = ((v_namespaceImportsOf dtb_u_u841) dtb_u_u845) in (match ((v_validateModuleHeader dtb_u_u750) dtb_u_u840) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u848) -> (let dtb_u_u850 = (Base_dDiag.C_Check_ErrC (dtb_u_u848)) in dtb_u_u850)
  | Base_dDiag.C_Check_OkC (dtb_u_u852) -> (match ((Loader_dModules.v_validateImports dtb_u_u750) dtb_u_u847) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u853) -> (let dtb_u_u855 = (Base_dDiag.C_Check_ErrC (dtb_u_u853)) in dtb_u_u855)
  | Base_dDiag.C_Check_OkC (dtb_u_u857) -> (let dtb_u_u865 = ((((((v_implicitPrelude_u_udirect dtb_u_u741) dtb_u_u745) (Frontend_dPackages_dPkg.v_rootName dtb_u_u815)) dtb_u_u750) dtb_u_u847) dtb_u_u768) in (match dtb_u_u865 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u866) -> (let dtb_u_u868 = (Base_dDiag.C_Check_ErrC (dtb_u_u866)) in dtb_u_u868)
  | Base_dDiag.C_Check_OkC (dtb_u_u870) -> (let dtb_u_u878 = ((((((((v_loadAll_u_udirect dtb_u_u741) (dtb_u_u744 - 1)) dtb_u_u745) (Frontend_dPackages_dPkg.v_rootName dtb_u_u815)) dtb_u_u747) (B_dData_dList.C_List__x58__x58_ (dtb_u_u750, dtb_u_u748))) ((B_dData_dList.v_append dtb_u_u847) dtb_u_u870)) dtb_u_u768) in (match dtb_u_u878 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u879) -> (let dtb_u_u881 = (Base_dDiag.C_Check_ErrC (dtb_u_u879)) in dtb_u_u881)
  | Base_dDiag.C_Check_OkC (dtb_u_u883) -> (let dtb_u_u884 = ((Loader_dModules.v_normalizeImports dtb_u_u883) dtb_u_u847) in (match (v_withSelectors dtb_u_u843) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> (let dtb_u_u887 = (Base_dDiag.C_Check_ErrC (dtb_u_u885)) in dtb_u_u887)
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (match (((((((v_computeExports dtb_u_u883) dtb_u_u750) dtb_u_u840) dtb_u_u884) dtb_u_u843) dtb_u_u844) dtb_u_u845) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u890) -> (let dtb_u_u892 = (Base_dDiag.C_Check_ErrC (dtb_u_u890)) in dtb_u_u892)
  | Base_dDiag.C_Check_OkC (dtb_u_u894) -> (let dtb_u_u895 = dtb_u_u842 in (let dtb_u_u897 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u750; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u815); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u884; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u870; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u889; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u894; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u895; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u884) dtb_u_u840)) ((Loader_dModules.v_reexportedImportNames dtb_u_u884) dtb_u_u845)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u750) dtb_u_u846); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u894); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u839 }, dtb_u_u883)))) in dtb_u_u897))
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
))))) else (let dtb_u_u900 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u749)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u750))) dtb_u_u750)) in (Obj.repr ((fun (dtb_u_u901 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u900))))))
  | _ -> failwith "DT: impossible branch"
))))
# 743 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u721 = (Base_dDiag.v_icFuel "loader") in dtb_u_u721) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u724 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u724)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u726, dtb_u_u727) -> (let dtb_u_u735 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) dtb_u_u726) _u_ueffTok) in (match dtb_u_u735 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u736) -> (let dtb_u_u738 = (Base_dDiag.C_Check_ErrC (dtb_u_u736)) in dtb_u_u738)
  | Base_dDiag.C_Check_OkC (dtb_u_u740) -> ((Obj.magic (((((((v_loadAll nFs) (fuel - 1)) roots) importerPkg) dtb_u_u740) stack) dtb_u_u727)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 774 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u750 = (Frontend_dAst.v_importName imp) in (if (fuel <= 0) then (let dtb_u_u752 = (Base_dDiag.v_icFuel "loader") in dtb_u_u752) else (match ((Loader_dModules.v_findModule modules) dtb_u_u750) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u754) -> (if (((Loader_dModules.v_moduleVisibleTo roots) importerPkg) dtb_u_u754) then (let dtb_u_u756 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u756) else (let dtb_u_u759 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u750, (Loader_dModules.v_modulePackageOf dtb_u_u754)))) dtb_u_u750) (Loader_dModules.v_modulePackageOf dtb_u_u754))) in dtb_u_u759))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u750) stack) then (let dtb_u_u762 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u750) stack)))) ((v_showCycle dtb_u_u750) stack))) in dtb_u_u762) else (if (Loader_dModules.v_validModuleName dtb_u_u750) then (let dtb_u_u771 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) roots) dtb_u_u750) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u771 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u772) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u774 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u774)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u776) -> (let dtb_u_u784 = ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u750)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u750)) - 1)) _u_ueffTok) in (let dtb_u_u785 = dtb_u_u784 in (match dtb_u_u785 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u786) -> (match dtb_u_u786 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u787; B_dData_dPair.f_Pair_second = dtb_u_u788 } -> (let dtb_u_u796 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u787; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u796 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u797) -> (let dtb_u_u799 = (Base_dDiag.C_Check_ErrC (dtb_u_u797)) in dtb_u_u799)
  | Base_dDiag.C_Check_OkC (dtb_u_u801) -> (match ((Loader_dModules.v_findModule dtb_u_u801) dtb_u_u787) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u803 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u803)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u805) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u801) dtb_u_u787) ((v_nsDropLocal dtb_u_u788) (Base_dSource.v_splitOnDot dtb_u_u750))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u807 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u807)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u809) -> ((Obj.magic (((((((v_loadModule nFs) (fuel - 1)) roots) importerPkg) dtb_u_u801) stack) { Frontend_dAst.f_Import_importName = dtb_u_u809; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) })) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u811 = (Base_dDiag.C_Check_ErrC (dtb_u_u772)) in dtb_u_u811)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u813) -> (let dtb_u_u814 = (B_dData_dPair.v_firstOf dtb_u_u813) in (let dtb_u_u815 = (B_dData_dPair.v_secondOf dtb_u_u813) in (let dtb_u_u816 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u750)) else 0) in (let dtb_u_u824 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u814) _u_ueffTok) in (let dtb_u_u832 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u814) dtb_u_u824) _u_ueffTok) in (match dtb_u_u832 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u833) -> (let dtb_u_u835 = (Base_dDiag.C_Check_ErrC (dtb_u_u833)) in dtb_u_u835)
  | Base_dDiag.C_Check_OkC (dtb_u_u837) -> (let dtb_u_u838 = (B_dData_dPair.v_firstOf dtb_u_u837) in (let dtb_u_u839 = (B_dData_dPair.v_secondOf dtb_u_u837) in (let dtb_u_u840 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u841 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u842 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u843 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u844 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u845 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u846 = (dtb_u_u838).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u847 = ((v_namespaceImportsOf dtb_u_u841) dtb_u_u845) in (match ((v_validateModuleHeader dtb_u_u750) dtb_u_u840) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u848) -> (let dtb_u_u850 = (Base_dDiag.C_Check_ErrC (dtb_u_u848)) in dtb_u_u850)
  | Base_dDiag.C_Check_OkC (dtb_u_u852) -> (match ((Loader_dModules.v_validateImports dtb_u_u750) dtb_u_u847) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u853) -> (let dtb_u_u855 = (Base_dDiag.C_Check_ErrC (dtb_u_u853)) in dtb_u_u855)
  | Base_dDiag.C_Check_OkC (dtb_u_u857) -> (let dtb_u_u865 = ((((((v_implicitPrelude_u_udirect nFs) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u815)) dtb_u_u750) dtb_u_u847) _u_ueffTok) in (match dtb_u_u865 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u866) -> (let dtb_u_u868 = (Base_dDiag.C_Check_ErrC (dtb_u_u866)) in dtb_u_u868)
  | Base_dDiag.C_Check_OkC (dtb_u_u870) -> (let dtb_u_u878 = ((((((((v_loadAll_u_udirect nFs) (fuel - 1)) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u815)) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u750, stack))) ((B_dData_dList.v_append dtb_u_u847) dtb_u_u870)) _u_ueffTok) in (match dtb_u_u878 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u879) -> (let dtb_u_u881 = (Base_dDiag.C_Check_ErrC (dtb_u_u879)) in dtb_u_u881)
  | Base_dDiag.C_Check_OkC (dtb_u_u883) -> (let dtb_u_u884 = ((Loader_dModules.v_normalizeImports dtb_u_u883) dtb_u_u847) in (match (v_withSelectors dtb_u_u843) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u885) -> (let dtb_u_u887 = (Base_dDiag.C_Check_ErrC (dtb_u_u885)) in dtb_u_u887)
  | Base_dDiag.C_Check_OkC (dtb_u_u889) -> (match (((((((v_computeExports dtb_u_u883) dtb_u_u750) dtb_u_u840) dtb_u_u884) dtb_u_u843) dtb_u_u844) dtb_u_u845) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u890) -> (let dtb_u_u892 = (Base_dDiag.C_Check_ErrC (dtb_u_u890)) in dtb_u_u892)
  | Base_dDiag.C_Check_OkC (dtb_u_u894) -> (let dtb_u_u895 = dtb_u_u842 in (let dtb_u_u897 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u750; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u815); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u884; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u870; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u889; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u894; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u895; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u884) dtb_u_u840)) ((Loader_dModules.v_reexportedImportNames dtb_u_u884) dtb_u_u845)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u750) dtb_u_u846); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u894); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u839 }, dtb_u_u883)))) in dtb_u_u897))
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
)) else (let dtb_u_u900 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u750))) dtb_u_u750)) in dtb_u_u900)))
  | _ -> failwith "DT: impossible branch"
))))

# 873 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (acc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 885 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (dtb_u_u907 : string) (dtb_u_u910 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u911 : string) (dtb_u_u912 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u917 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u920 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u907) dtb_u_u911) dtb_u_u917) in (if dtb_u_u920 then (let dtb_u_u928 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u907) dtb_u_u911) dtb_u_u917) in (let dtb_u_u936 = ((((v_parseFileWithPath_u_udirect dtb_u_u907) dtb_u_u911) dtb_u_u928) dtb_u_u917) in (match dtb_u_u936 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u937) -> (let dtb_u_u939 = (Base_dDiag.C_Check_ErrC (dtb_u_u937)) in dtb_u_u939)
  | Base_dDiag.C_Check_OkC (dtb_u_u941) -> (let dtb_u_u942 = (B_dData_dPair.v_firstOf dtb_u_u941) in (let dtb_u_u943 = (B_dData_dPair.v_secondOf dtb_u_u941) in (let dtb_u_u944 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u945 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u946 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u947 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u948 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u949 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u950 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u951 = dtb_u_u944 in (match dtb_u_u951 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u945) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u952) -> (let dtb_u_u954 = (Base_dDiag.C_Check_ErrC (dtb_u_u952)) in dtb_u_u954)
  | Base_dDiag.C_Check_OkC (dtb_u_u956) -> (let dtb_u_u964 = ((((((v_implicitPrelude_u_udirect dtb_u_u907) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u910)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u910)) "") dtb_u_u945) dtb_u_u917) in (match dtb_u_u964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u965) -> (let dtb_u_u967 = (Base_dDiag.C_Check_ErrC (dtb_u_u965)) in dtb_u_u967)
  | Base_dDiag.C_Check_OkC (dtb_u_u969) -> (let dtb_u_u977 = ((((((((v_loadAll_u_udirect dtb_u_u907) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u910)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u910)) dtb_u_u912) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u945) dtb_u_u969)) dtb_u_u917) in (let dtb_u_u979 = (match dtb_u_u977 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u981) -> (Base_dDiag.C_Check_ErrC (dtb_u_u981))
  | Base_dDiag.C_Check_OkC (dtb_u_u982) -> (let dtb_u_u983 = ((Loader_dModules.v_normalizeImports dtb_u_u982) dtb_u_u945) in (match (v_withSelectors dtb_u_u947) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u984) -> (Base_dDiag.C_Check_ErrC (dtb_u_u984))
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u910)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u985; Loader_dModules.f_Project_projectEntryImports = dtb_u_u983; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u969; Loader_dModules.f_Project_projectModules = dtb_u_u982; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u910); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u946; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u910)) dtb_u_u911); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u943 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u979))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u986) -> (match dtb_u_u986 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u987; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u988; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u989; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u990; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u991; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u992; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u993 } -> (let dtb_u_u995 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u993))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u911))) dtb_u_u911)) in dtb_u_u995)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u998 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u911))) dtb_u_u911) in dtb_u_u998)))))))

# 885 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u920 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u920 then (let dtb_u_u928 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u936 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u928) _u_ueffTok) in (match dtb_u_u936 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u937) -> (let dtb_u_u939 = (Base_dDiag.C_Check_ErrC (dtb_u_u937)) in dtb_u_u939)
  | Base_dDiag.C_Check_OkC (dtb_u_u941) -> (let dtb_u_u942 = (B_dData_dPair.v_firstOf dtb_u_u941) in (let dtb_u_u943 = (B_dData_dPair.v_secondOf dtb_u_u941) in (let dtb_u_u944 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u945 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u946 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u947 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u948 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u949 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u950 = (dtb_u_u942).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u951 = dtb_u_u944 in (match dtb_u_u951 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u945) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u952) -> (let dtb_u_u954 = (Base_dDiag.C_Check_ErrC (dtb_u_u952)) in dtb_u_u954)
  | Base_dDiag.C_Check_OkC (dtb_u_u956) -> (let dtb_u_u964 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u945) _u_ueffTok) in (match dtb_u_u964 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u965) -> (let dtb_u_u967 = (Base_dDiag.C_Check_ErrC (dtb_u_u965)) in dtb_u_u967)
  | Base_dDiag.C_Check_OkC (dtb_u_u969) -> (let dtb_u_u977 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u945) dtb_u_u969)) _u_ueffTok) in (let dtb_u_u979 = (match dtb_u_u977 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u981) -> (Base_dDiag.C_Check_ErrC (dtb_u_u981))
  | Base_dDiag.C_Check_OkC (dtb_u_u982) -> (let dtb_u_u983 = ((Loader_dModules.v_normalizeImports dtb_u_u982) dtb_u_u945) in (match (v_withSelectors dtb_u_u947) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u984) -> (Base_dDiag.C_Check_ErrC (dtb_u_u984))
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u985; Loader_dModules.f_Project_projectEntryImports = dtb_u_u983; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u969; Loader_dModules.f_Project_projectModules = dtb_u_u982; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u946; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u943 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u979))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u986) -> (match dtb_u_u986 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u987; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u988; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u989; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u990; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u991; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u992; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u993 } -> (let dtb_u_u995 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u993))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)) in dtb_u_u995)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u998 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u998))))

# 868 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 868 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 936 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1005 : string) (dtb_u_u1008 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1009 : string B_dData_dList.t_List) (dtb_u_u1010 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1011 = ((B_dData_dList.v_map (fun (dtb_u_u1025 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1025; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1009) in (Obj.repr ((fun (dtb_u_u1016 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1019 = ((((((((v_loadAll_u_udirect dtb_u_u1005) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1008)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1008)) dtb_u_u1010) B_dData_dList.C_List_Nil) dtb_u_u1011) dtb_u_u1016) in (let dtb_u_u1021 = (match dtb_u_u1019 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1023) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1023))
  | Base_dDiag.C_Check_OkC (dtb_u_u1024) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1008)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1024; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1008); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1008); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1021)))))))

# 936 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1011 = ((B_dData_dList.v_map (fun (dtb_u_u1025 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1025; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1019 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) dtb_u_u1011) _u_ueffTok) in (let dtb_u_u1021 = (match dtb_u_u1019 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1023) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1023))
  | Base_dDiag.C_Check_OkC (dtb_u_u1024) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1024; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1021))))

# 933 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 933 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 955 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1031 : string) (dtb_u_u1034 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1035 : string) (dtb_u_u1036 : string) (dtb_u_u1037 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1042 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1045 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1031) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1035) dtb_u_u1036) dtb_u_u1042) in (match dtb_u_u1045 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1046) -> (let dtb_u_u1048 = (Base_dDiag.C_Check_ErrC (dtb_u_u1046)) in dtb_u_u1048)
  | Base_dDiag.C_Check_OkC (dtb_u_u1050) -> (let dtb_u_u1051 = (B_dData_dPair.v_firstOf dtb_u_u1050) in (let dtb_u_u1052 = (B_dData_dPair.v_secondOf dtb_u_u1050) in (let dtb_u_u1053 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1054 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1055 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1056 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1057 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1058 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1059 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1060 = dtb_u_u1053 in (match dtb_u_u1060 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1054) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (let dtb_u_u1063 = (Base_dDiag.C_Check_ErrC (dtb_u_u1061)) in dtb_u_u1063)
  | Base_dDiag.C_Check_OkC (dtb_u_u1065) -> (let dtb_u_u1073 = ((((((v_implicitPrelude_u_udirect dtb_u_u1031) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1034)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1034)) "") dtb_u_u1054) dtb_u_u1042) in (match dtb_u_u1073 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1074) -> (let dtb_u_u1076 = (Base_dDiag.C_Check_ErrC (dtb_u_u1074)) in dtb_u_u1076)
  | Base_dDiag.C_Check_OkC (dtb_u_u1078) -> (let dtb_u_u1086 = ((((((((v_loadAll_u_udirect dtb_u_u1031) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1034)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1034)) dtb_u_u1037) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1054) dtb_u_u1078)) dtb_u_u1042) in (let dtb_u_u1088 = (match dtb_u_u1086 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (let dtb_u_u1092 = ((Loader_dModules.v_normalizeImports dtb_u_u1091) dtb_u_u1054) in (match (v_withSelectors dtb_u_u1056) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1093) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1093))
  | Base_dDiag.C_Check_OkC (dtb_u_u1094) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1034)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1094; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1092; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1078; Loader_dModules.f_Project_projectModules = dtb_u_u1091; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1034); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1055; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1034)) dtb_u_u1035); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1052 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1088))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1095) -> (match dtb_u_u1095 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1096; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1097; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1098; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1099; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1100; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1101; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1102 } -> (let dtb_u_u1104 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1035))) dtb_u_u1035) in dtb_u_u1104)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 955 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1045 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1045 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1046) -> (let dtb_u_u1048 = (Base_dDiag.C_Check_ErrC (dtb_u_u1046)) in dtb_u_u1048)
  | Base_dDiag.C_Check_OkC (dtb_u_u1050) -> (let dtb_u_u1051 = (B_dData_dPair.v_firstOf dtb_u_u1050) in (let dtb_u_u1052 = (B_dData_dPair.v_secondOf dtb_u_u1050) in (let dtb_u_u1053 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1054 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1055 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1056 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1057 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1058 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1059 = (dtb_u_u1051).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1060 = dtb_u_u1053 in (match dtb_u_u1060 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1054) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1061) -> (let dtb_u_u1063 = (Base_dDiag.C_Check_ErrC (dtb_u_u1061)) in dtb_u_u1063)
  | Base_dDiag.C_Check_OkC (dtb_u_u1065) -> (let dtb_u_u1073 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1054) _u_ueffTok) in (match dtb_u_u1073 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1074) -> (let dtb_u_u1076 = (Base_dDiag.C_Check_ErrC (dtb_u_u1074)) in dtb_u_u1076)
  | Base_dDiag.C_Check_OkC (dtb_u_u1078) -> (let dtb_u_u1086 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1054) dtb_u_u1078)) _u_ueffTok) in (let dtb_u_u1088 = (match dtb_u_u1086 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1090) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1090))
  | Base_dDiag.C_Check_OkC (dtb_u_u1091) -> (let dtb_u_u1092 = ((Loader_dModules.v_normalizeImports dtb_u_u1091) dtb_u_u1054) in (match (v_withSelectors dtb_u_u1056) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1093) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1093))
  | Base_dDiag.C_Check_OkC (dtb_u_u1094) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1094; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1092; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1078; Loader_dModules.f_Project_projectModules = dtb_u_u1091; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1055; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1052 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1088))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1095) -> (match dtb_u_u1095 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1096; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1097; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1098; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1099; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1100; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1101; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1102 } -> (let dtb_u_u1104 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label) in dtb_u_u1104)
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
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1112 : string) (dtb_u_u1115 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1116 : string) (dtb_u_u1117 : string) (dtb_u_u1118 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1123 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1126 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1112) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1116) dtb_u_u1117) dtb_u_u1123) in (match dtb_u_u1126 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1127) -> (let dtb_u_u1129 = (Base_dDiag.C_Check_ErrC (dtb_u_u1127)) in dtb_u_u1129)
  | Base_dDiag.C_Check_OkC (dtb_u_u1131) -> (let dtb_u_u1132 = (B_dData_dPair.v_firstOf dtb_u_u1131) in (let dtb_u_u1133 = (B_dData_dPair.v_secondOf dtb_u_u1131) in (let dtb_u_u1134 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1135 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1136 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1137 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1138 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1139 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1140 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1141 = dtb_u_u1134 in (match dtb_u_u1141 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1142) -> (match dtb_u_u1142 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1143; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1144; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1145; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1146; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1147; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1148; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1149 } -> (let dtb_u_u1150 = ((v_namespaceImportsOf dtb_u_u1135) dtb_u_u1139) in (match ((Loader_dModules.v_validateImports dtb_u_u1143) dtb_u_u1150) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1151) -> (let dtb_u_u1153 = (Base_dDiag.C_Check_ErrC (dtb_u_u1151)) in dtb_u_u1153)
  | Base_dDiag.C_Check_OkC (dtb_u_u1155) -> (let dtb_u_u1163 = ((((((v_implicitPrelude_u_udirect dtb_u_u1112) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1115)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1115)) dtb_u_u1143) dtb_u_u1150) dtb_u_u1123) in (match dtb_u_u1163 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1164) -> (let dtb_u_u1166 = (Base_dDiag.C_Check_ErrC (dtb_u_u1164)) in dtb_u_u1166)
  | Base_dDiag.C_Check_OkC (dtb_u_u1168) -> (let dtb_u_u1176 = ((((((((v_loadAll_u_udirect dtb_u_u1112) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1115)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1115)) dtb_u_u1118) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1150) dtb_u_u1168)) dtb_u_u1123) in (match dtb_u_u1176 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1177) -> (let dtb_u_u1179 = (Base_dDiag.C_Check_ErrC (dtb_u_u1177)) in dtb_u_u1179)
  | Base_dDiag.C_Check_OkC (dtb_u_u1181) -> (let dtb_u_u1182 = ((Loader_dModules.v_normalizeImports dtb_u_u1181) dtb_u_u1150) in (match (v_withSelectors dtb_u_u1137) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1183) -> (let dtb_u_u1185 = (Base_dDiag.C_Check_ErrC (dtb_u_u1183)) in dtb_u_u1185)
  | Base_dDiag.C_Check_OkC (dtb_u_u1187) -> (match (((((((v_computeExports dtb_u_u1181) dtb_u_u1143) dtb_u_u1134) dtb_u_u1182) dtb_u_u1137) dtb_u_u1138) dtb_u_u1139) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1188) -> (let dtb_u_u1190 = (Base_dDiag.C_Check_ErrC (dtb_u_u1188)) in dtb_u_u1190)
  | Base_dDiag.C_Check_OkC (dtb_u_u1192) -> (let dtb_u_u1193 = dtb_u_u1136 in (let dtb_u_u1195 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1115)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1182; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1168; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1143; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1115); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1182; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1168; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1187; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1192; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1193; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1182) ((B_dData_dList.v_append dtb_u_u1145) dtb_u_u1139)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1143) dtb_u_u1140); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1192); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1133 }, dtb_u_u1181)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1115); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1115); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1195))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded dtb_u_u1112) dtb_u_u1115) dtb_u_u1116) dtb_u_u1117) dtb_u_u1118)) dtb_u_u1123)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1005 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1126 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1126 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1127) -> (let dtb_u_u1129 = (Base_dDiag.C_Check_ErrC (dtb_u_u1127)) in dtb_u_u1129)
  | Base_dDiag.C_Check_OkC (dtb_u_u1131) -> (let dtb_u_u1132 = (B_dData_dPair.v_firstOf dtb_u_u1131) in (let dtb_u_u1133 = (B_dData_dPair.v_secondOf dtb_u_u1131) in (let dtb_u_u1134 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1135 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1136 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1137 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1138 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1139 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1140 = (dtb_u_u1132).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1141 = dtb_u_u1134 in (match dtb_u_u1141 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1142) -> (match dtb_u_u1142 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1143; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1144; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1145; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1146; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1147; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1148; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1149 } -> (let dtb_u_u1150 = ((v_namespaceImportsOf dtb_u_u1135) dtb_u_u1139) in (match ((Loader_dModules.v_validateImports dtb_u_u1143) dtb_u_u1150) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1151) -> (let dtb_u_u1153 = (Base_dDiag.C_Check_ErrC (dtb_u_u1151)) in dtb_u_u1153)
  | Base_dDiag.C_Check_OkC (dtb_u_u1155) -> (let dtb_u_u1163 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1143) dtb_u_u1150) _u_ueffTok) in (match dtb_u_u1163 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1164) -> (let dtb_u_u1166 = (Base_dDiag.C_Check_ErrC (dtb_u_u1164)) in dtb_u_u1166)
  | Base_dDiag.C_Check_OkC (dtb_u_u1168) -> (let dtb_u_u1176 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1150) dtb_u_u1168)) _u_ueffTok) in (match dtb_u_u1176 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1177) -> (let dtb_u_u1179 = (Base_dDiag.C_Check_ErrC (dtb_u_u1177)) in dtb_u_u1179)
  | Base_dDiag.C_Check_OkC (dtb_u_u1181) -> (let dtb_u_u1182 = ((Loader_dModules.v_normalizeImports dtb_u_u1181) dtb_u_u1150) in (match (v_withSelectors dtb_u_u1137) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1183) -> (let dtb_u_u1185 = (Base_dDiag.C_Check_ErrC (dtb_u_u1183)) in dtb_u_u1185)
  | Base_dDiag.C_Check_OkC (dtb_u_u1187) -> (match (((((((v_computeExports dtb_u_u1181) dtb_u_u1143) dtb_u_u1134) dtb_u_u1182) dtb_u_u1137) dtb_u_u1138) dtb_u_u1139) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1188) -> (let dtb_u_u1190 = (Base_dDiag.C_Check_ErrC (dtb_u_u1188)) in dtb_u_u1190)
  | Base_dDiag.C_Check_OkC (dtb_u_u1192) -> (let dtb_u_u1193 = dtb_u_u1136 in (let dtb_u_u1195 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1182; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1168; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1143; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1182; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1168; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1187; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1192; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1193; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1182) ((B_dData_dList.v_append dtb_u_u1145) dtb_u_u1139)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1143) dtb_u_u1140); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1192); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1133 }, dtb_u_u1181)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1195))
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
let v_fixitiesFromParsed = (fun (dtb_u_u1203 : string) (dtb_u_u1206 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1207 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1208 : string) (dtb_u_u1209 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1209 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1210; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1211; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1212; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1213; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1214; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1215; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1216 } -> (let dtb_u_u1217 = ((v_namespaceImportsOf dtb_u_u1211) dtb_u_u1215) in (let dtb_u_u1218 = (let dtb_u_u1252 = dtb_u_u1210 in (match dtb_u_u1252 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1253) -> (match dtb_u_u1253 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1254; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1255; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1256; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1257; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1258; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1259; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1260 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1254; B_dData_dPair.f_Pair_second = dtb_u_u1254 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = dtb_u_u1208; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1219 = (B_dData_dPair.v_firstOf dtb_u_u1218) in (let dtb_u_u1220 = (B_dData_dPair.v_secondOf dtb_u_u1218) in (match ((Loader_dModules.v_validateImports dtb_u_u1219) dtb_u_u1217) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1221) -> (let dtb_u_u1223 = (Base_dDiag.C_Check_ErrC (dtb_u_u1221)) in (Obj.repr ((fun (dtb_u_u1224 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1223))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1225) -> (Obj.repr ((fun (dtb_u_u1230 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1233 = ((((((v_implicitPrelude_u_udirect dtb_u_u1203) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1206)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1206)) dtb_u_u1220) dtb_u_u1217) dtb_u_u1230) in (match dtb_u_u1233 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1234) -> (let dtb_u_u1236 = (Base_dDiag.C_Check_ErrC (dtb_u_u1234)) in dtb_u_u1236)
  | Base_dDiag.C_Check_OkC (dtb_u_u1238) -> (let dtb_u_u1246 = ((((((((v_loadAll_u_udirect dtb_u_u1203) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1206)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1206)) dtb_u_u1207) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1217) dtb_u_u1238)) dtb_u_u1230) in (let dtb_u_u1248 = (match dtb_u_u1246 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1250))
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1251; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1251) ((B_dData_dList.v_append dtb_u_u1217) dtb_u_u1238)) dtb_u_u1212) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1248))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1073 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1210; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1211; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1212; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1213; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1214; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1215; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1216 } -> (let dtb_u_u1217 = ((v_namespaceImportsOf dtb_u_u1211) dtb_u_u1215) in (let dtb_u_u1218 = (let dtb_u_u1252 = dtb_u_u1210 in (match dtb_u_u1252 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1253) -> (match dtb_u_u1253 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1254; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1255; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1256; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1257; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1258; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1259; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1260 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1254; B_dData_dPair.f_Pair_second = dtb_u_u1254 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1219 = (B_dData_dPair.v_firstOf dtb_u_u1218) in (let dtb_u_u1220 = (B_dData_dPair.v_secondOf dtb_u_u1218) in (match ((Loader_dModules.v_validateImports dtb_u_u1219) dtb_u_u1217) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1221) -> (let dtb_u_u1223 = (Base_dDiag.C_Check_ErrC (dtb_u_u1221)) in dtb_u_u1223)
  | Base_dDiag.C_Check_OkC (dtb_u_u1225) -> (let dtb_u_u1233 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1220) dtb_u_u1217) _u_ueffTok) in (match dtb_u_u1233 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1234) -> (let dtb_u_u1236 = (Base_dDiag.C_Check_ErrC (dtb_u_u1234)) in dtb_u_u1236)
  | Base_dDiag.C_Check_OkC (dtb_u_u1238) -> (let dtb_u_u1246 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1217) dtb_u_u1238)) _u_ueffTok) in (let dtb_u_u1248 = (match dtb_u_u1246 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1250))
  | Base_dDiag.C_Check_OkC (dtb_u_u1251) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1251; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1251) ((B_dData_dList.v_append dtb_u_u1217) dtb_u_u1238)) dtb_u_u1212) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1248))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1061 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1261 : string) (dtb_u_u1264 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1265 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1266 : string) (dtb_u_u1267 : string) -> (Obj.repr ((fun (dtb_u_u1272 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1275 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1261) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1266) dtb_u_u1267) dtb_u_u1272) in (match dtb_u_u1275 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1276) -> (let dtb_u_u1278 = (Base_dDiag.C_Check_ErrC (dtb_u_u1276)) in dtb_u_u1278)
  | Base_dDiag.C_Check_OkC (dtb_u_u1280) -> ((Obj.magic (((((v_fixitiesFromParsed dtb_u_u1261) dtb_u_u1264) dtb_u_u1265) dtb_u_u1266) (B_dData_dPair.v_firstOf dtb_u_u1280))) dtb_u_u1272)
  | _ -> failwith "DT: impossible branch"
))))))

# 1061 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1275 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1275 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1276) -> (let dtb_u_u1278 = (Base_dDiag.C_Check_ErrC (dtb_u_u1276)) in dtb_u_u1278)
  | Base_dDiag.C_Check_OkC (dtb_u_u1280) -> ((Obj.magic (((((v_fixitiesFromParsed nFs) ctx) modules0) label) (B_dData_dPair.v_firstOf dtb_u_u1280))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1101 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1281 : string) (dtb_u_u1284 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1285 : string) (dtb_u_u1286 : string) -> (Obj.repr ((fun (dtb_u_u1291 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1294 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1281) dtb_u_u1284) B_dData_dList.C_List_Nil) dtb_u_u1285) dtb_u_u1286) dtb_u_u1291) in (let dtb_u_u1296 = (match dtb_u_u1294 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1298) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1298))
  | Base_dDiag.C_Check_OkC (dtb_u_u1299) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1299)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1296))))))

# 1101 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1294 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1296 = (match dtb_u_u1294 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1298) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1298))
  | Base_dDiag.C_Check_OkC (dtb_u_u1299) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1299)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1296)))

# 1227 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__554, dtb__555) -> (B_dData_dList.C_List__x58__x58_ ((dtb__554).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__555)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1198 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1193 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (imp : Frontend_dAst.t_Import) -> ((v_importFixityOps modules) imp))) imports))

# 1242 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__556, dtb__557) -> (if (if (dtb__556 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__556)) then true else ((v_anyNameSuffixIn mc0) dtb__557))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1237 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__558, dtb__559) -> (if ((v_anyNameSuffixIn dtb__558) mc1) then true else ((v_anyOpDeclared dtb__559) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1263 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_traitMethodNames = (fun (mc0 : Frontend_dAst.t_TraitMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__560, dtb__561) -> (B_dData_dList.C_List__x58__x58_ ((dtb__560).Frontend_dAst.f_TraitMethod_traitMethodName, (v_traitMethodNames dtb__561)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1252 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__562, dtb__563, dtb__564, dtb__565) -> (B_dData_dList.C_List__x58__x58_ (dtb__562, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__566, dtb__567, dtb__568, dtb__569) -> (B_dData_dList.C_List__x58__x58_ (dtb__566, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__570, dtb__571, dtb__572) -> (B_dData_dList.C_List__x58__x58_ (dtb__570, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__573, dtb__574, dtb__575, dtb__576) -> (B_dData_dList.C_List__x58__x58_ (dtb__573, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__577, dtb__578, dtb__579, dtb__580) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DTrait (dtb__581, dtb__582, dtb__583, dtb__584, dtb__585) -> (B_dData_dList.C_List__x58__x58_ (dtb__581, (v_traitMethodNames dtb__584)))
  | Frontend_dAst.C_Decl_DRecord (dtb__586, dtb__587, dtb__588, dtb__589, dtb__590, dtb__591, dtb__592) -> (B_dData_dList.C_List__x58__x58_ (dtb__586, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__593, dtb__594, dtb__595, dtb__596, dtb__597, dtb__598, dtb__599, dtb__600, dtb__601, dtb__602) -> (B_dData_dList.C_List__x58__x58_ (dtb__593, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1248 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__603, dtb__604) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__603)) (v_definedNamesOf dtb__604))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1233 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1267 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__605, dtb__606) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__605) mc0) then true else ((v_anyNameIn mc0) dtb__606))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1223 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1279 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__607, dtb__608) -> (match dtb__607 with
  | Frontend_dAst.C_Decl_DInstance (dtb__609, dtb__610, dtb__611, dtb__612) -> true
  | _ -> (v_anyInstanceDecl dtb__608)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1273 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (v_anyInstanceDecl (Loader_dModules.v_moduleDeclsOf dtb__613))
  | _ -> failwith "DT: impossible branch"
))

# 1287 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1213 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (B_dData_dVec.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, B_dData_dVec.C_Vec_Nil)))))

# 1299 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (match dtb__614 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__615, dtb__616) -> (B_dData_dList.C_List__x58__x58_ (dtb__615, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__617) -> (B_dData_dList.C_List__x58__x58_ (dtb__617, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__618) -> (B_dData_dList.C_List__x58__x58_ (dtb__618, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__619, dtb__620) -> dtb__620
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1310 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1314 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__621, dtb__622) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__621) mc0) then true else ((v_anyTargetIn mc0) dtb__622))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1202 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__623, dtb__624) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf mc0) (Frontend_dAst.v_importName dtb__623))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__623)) mc4) then true else ((v_anyTargetIn mc1) ((B_dData_dList.v_map v_exportTargetOf) es))) then true else (((v_importProvidesUsedFixity mc2) mc0) dtb__623)) then true else (((v_importProvidesDeclaredFixity mc3) mc0) dtb__623)) then true else ((v_moduleDeclaresInstance mc0) dtb__623)) in ((Base_dCommon.v_bind ((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) dtb__624)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__623), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1324 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__625, dtb__626, dtb__627, dtb__628) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DTrait (dtb__629, dtb__630, dtb__631, dtb__632, dtb__633) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DFun (dtb__634, dtb__635, dtb__636, dtb__637) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DSig (dtb__638, dtb__639, dtb__640, dtb__641) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DExtern (dtb__642, dtb__643, dtb__644, dtb__645) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DAxiom (dtb__646, dtb__647, dtb__648) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__649, dtb__650, dtb__651, dtb__652, dtb__653, dtb__654, dtb__655) -> dtb__652
  | Frontend_dAst.C_Decl_DData (dtb__656, dtb__657, dtb__658, dtb__659, dtb__660, dtb__661, dtb__662, dtb__663, dtb__664, dtb__665) -> dtb__660
  | _ -> failwith "DT: impossible branch"
))

# 1334 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__666, dtb__667) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__668, dtb__669) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__670, dtb__671, dtb__672) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__673, dtb__674, dtb__675) -> (B_dData_dList.C_List__x58__x58_ (dtb__673, mc0))
  | Frontend_dAst.C_Expr_EField (dtb__676, dtb__677, dtb__678) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__679, dtb__680, dtb__681, dtb__682) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__683, dtb__684, dtb__685) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__686, dtb__687, dtb__688, dtb__689) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__690, dtb__691, dtb__692, dtb__693, dtb__694, dtb__695) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__696, dtb__697, dtb__698) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__699, dtb__700, dtb__701) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__702, dtb__703) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__704, dtb__705) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__706, dtb__707) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__708, dtb__709) -> (B_dData_dList.C_List__x58__x58_ (dtb__708, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1351 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__710, dtb__711, dtb__712) -> (B_dData_dList.C_List__x58__x58_ (dtb__710, mc0))
  | Frontend_dAst.C_Pat_PStr (dtb__713, dtb__714) -> mc0
  | Frontend_dAst.C_Pat_PInt (dtb__715, dtb__716) -> mc0
  | Frontend_dAst.C_Pat_PCon (dtb__717, dtb__718, dtb__719) -> (B_dData_dList.C_List__x58__x58_ (dtb__717, mc0))
  | Frontend_dAst.C_Pat_PWild (dtb__720) -> mc0
  | Frontend_dAst.C_Pat_PAs (dtb__721, dtb__722, dtb__723) -> mc0
  | Frontend_dAst.C_Pat_PVar (dtb__724, dtb__725) -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1321 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_append ((((Frontend_dAstWalk.v_foldDecl v_exprRefStep) v_patRefStep) B_dData_dList.C_List_Nil) d)) (v_declExtraNames d)))

# 1292 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_concatMap v_expandGlobalName) (v_declRefNames d)))

# 1164 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let sourceRefs = ((B_dData_dList.v_concatMap v_declRefNames) sourceDecls) in (let interpRef = (if ((B_dData_dList.v_memName "interp") sourceRefs) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_interpMethodName) sourceRefs)) in (let names0 = ((B_dData_dList.v_concatMap v_declGlobalNames) decls) in (let names = (if interpRef then names0 else ((B_dData_dList.v_filter (fun (n : string) -> (n <> Base_dIntrinsics.v_interpMethodName))) names0)) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (let sourceNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) fixitySet))) sourceRefs)) in ((((((v_unusedImportWarningsGo modules) nameSet) sourceNames) decls) reexports) imports)))))))))))))))

# 1150 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let modules2 = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf }, rest)) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWith release) modules2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf }; B_dData_dPair.f_Pair_second = warns })))))))))))

# 1136 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__726, dtb__727) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__726)) mc1) then ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__727)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__726, (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__726).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__726, dtb__727))) dtb__726))) (Loader_dModules.v_moduleDeclsOf dtb__726))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModuleGo mc0) dtb__726) dtb__727) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__726)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__727)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf p), (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf p)) (B_dData_dPair.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1125 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__728; Loader_dModules.f_Project_projectEntryImports = dtb__729; Loader_dModules.f_Project_projectImplicitImports = dtb__730; Loader_dModules.f_Project_projectModules = dtb__731; Loader_dModules.f_Project_projectEntryPkg = dtb__732; Loader_dModules.f_Project_projectEntryFixities = dtb__733; Loader_dModules.f_Project_projectEntryName = dtb__734; Loader_dModules.f_Project_projectEntryFacts = dtb__735 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__731) dtb__733) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__731) ((B_dData_dList.v_append dtb__729) dtb__730)) dtb__733) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__735) entryVisible)) dtb__728)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__734) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> (((((Loader_dResolve.v_resolveEntry mc0) dtb__731) dtb__732) ((B_dData_dList.v_append dtb__729) dtb__730)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings dtb__731) dtb__729) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__731)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append entryWarns) (B_dData_dPair.v_secondOf p2)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = entryDecls; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf p2) } }))))))))))))))))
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
