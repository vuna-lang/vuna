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

# 550 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (if ((Frontend_dAst.v_importName dtb__309) = mc1) then true else ((v_hasImportOf dtb__310) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 541 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__311, dtb__312) -> (match dtb__311 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__313, dtb__314, dtb__315) -> (if (if ((v_hasImportOf mc0) dtb__313) then true else ((v_hasImportOf mc2) dtb__313)) then (((v_namespaceImportsGo mc0) dtb__312) mc2) else (((v_namespaceImportsGo mc0) dtb__312) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__313; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__314; Frontend_dAst.f_Import_importRef = dtb__315 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__312) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 538 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 122 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 562 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__317 with
  | B_dData_dList.C_List_Nil -> dtb__316
  | _ -> (String.concat "" [dtb__316; ", "; (v_joinCommaNames dtb__317)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 587 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 591 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__329, dtb__330) -> (if (if ((dtb__329).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__329).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__330) else (B_dData_dList.C_List__x58__x58_ (dtb__329, ((v_filterExportMembers mc0) dtb__330))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 567 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 602 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 605 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__344, dtb__345) -> (let key = (v_exportEntryKey dtb__344) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__346) -> (((v_dedupeByFullKey dtb__345) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__345) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__344, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 599 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 623 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__347, dtb__348) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__347)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__348)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es)))))
))

# 630 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (match dtb__349 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__350; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__351; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__352; Frontend_dAst.f_ModDecl_modDeclExports = dtb__353; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__354; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__355; Frontend_dAst.f_ModDecl_modDeclRef = dtb__356 } -> (if (dtb__350 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__356)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__350))) dtb__350))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 638 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 646 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 649 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 659 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 663 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 681 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 685 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 667 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 691 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 711 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__383, dtb__384) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__383) = mc1) then (dtb__383).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__384) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__386 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u644 : string) (dtb_u_u647 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u648 : string) -> (Obj.repr ((fun (dtb_u_u653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u656 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u644) dtb_u_u647) "Prelude") dtb_u_u648) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u653) in (let dtb_u_u657 = (B_dData_dPair.v_firstOf dtb_u_u656) in (let dtb_u_u659 = ((v_implicitPreludeDeps dtb_u_u648) ((B_dData_dList.v_filter (fun (dtb_u_u661 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u661))) <> dtb_u_u648))) dtb_u_u657)) in dtb_u_u659)))))))

# 716 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u656 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u657 = (B_dData_dPair.v_firstOf dtb_u_u656) in (let dtb_u_u659 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u661 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u661))) <> importerPkg))) dtb_u_u657)) in dtb_u_u659))))

# 700 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u662 : string) (dtb_u_u665 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u666 : string) (dtb_u_u667 : string) (dtb_u_u668 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u665) dtb_u_u666)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u671 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u670)))) else (if (dtb_u_u667 = "Prelude") then (let dtb_u_u673 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u674 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u673)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u668)) then (let dtb_u_u676 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u676)))) else (((v_implicitPreludeFrom dtb_u_u662) dtb_u_u665) dtb_u_u666)))))

# 700 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u670 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u670) else (if (currentName = "Prelude") then (let dtb_u_u673 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u673) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u676 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u676) else ((Obj.magic (((v_implicitPreludeFrom nFs) roots) importerPkg)) _u_ueffTok)))))

# 734 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 738 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 743 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 769 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__389, dtb__390) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__389, ((v_nsTakeLocal (mc0 - 1)) dtb__390))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 760 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u687 : string) (dtb_u_u690 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u691 : string) (dtb_u_u692 : string B_dData_dList.t_List) (dtb_u_u693 : int) -> (if (dtb_u_u693 < 1) then (let dtb_u_u695 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u696 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u695)))) else (Obj.repr ((fun (dtb_u_u701 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u704 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u687) dtb_u_u690) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u693) dtb_u_u692))) dtb_u_u691) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u701) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u704)) then (let dtb_u_u706 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u693) dtb_u_u692)); B_dData_dPair.f_Pair_second = dtb_u_u693 })) in dtb_u_u706) else ((Obj.magic (((((v_pathPrefixOf dtb_u_u687) dtb_u_u690) dtb_u_u691) dtb_u_u692) (dtb_u_u693 - 1))) dtb_u_u701))))))))
# 760 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u695 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u695) else (let dtb_u_u704 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u704)) then (let dtb_u_u706 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dPair.f_Pair_second = n })) in dtb_u_u706) else ((Obj.magic (((((v_pathPrefixOf nFs) roots) importerPkg) segs) (n - 1))) _u_ueffTok)))))

# 773 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__393, dtb__394)) else ((v_nsDropLocal (mc0 - 1)) dtb__394))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 876 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (acc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 1232 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__395, dtb__396) -> (B_dData_dList.C_List__x58__x58_ ((dtb__395).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__396)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1203 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1198 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (imp : Frontend_dAst.t_Import) -> ((v_importFixityOps modules) imp))) imports))

# 1247 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__397, dtb__398) -> (if (if (dtb__397 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__397)) then true else ((v_anyNameSuffixIn mc0) dtb__398))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1242 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__399, dtb__400) -> (if ((v_anyNameSuffixIn dtb__399) mc1) then true else ((v_anyOpDeclared dtb__400) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1268 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_traitMethodNames = (fun (mc0 : Frontend_dAst.t_TraitMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__401, dtb__402) -> (B_dData_dList.C_List__x58__x58_ ((dtb__401).Frontend_dAst.f_TraitMethod_traitMethodName, (v_traitMethodNames dtb__402)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1257 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 1253 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__444, dtb__445) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__444)) (v_definedNamesOf dtb__445))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1238 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1272 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__446, dtb__447) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__446) mc0) then true else ((v_anyNameIn mc0) dtb__447))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1228 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1281 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__448) -> (dtb__448).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1287 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__449, dtb__450) -> (match dtb__449 with
  | Frontend_dAst.C_Decl_DInstance (dtb__451, dtb__452, dtb__453, dtb__454) -> true
  | _ -> (v_anyInstanceDecl dtb__450)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 746 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u802 : string) (dtb_u_u805 : int) (dtb_u_u806 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u807 : string) (dtb_u_u808 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u809 : string B_dData_dList.t_List) (dtb_u_u810 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u805 <= 0) then (let dtb_u_u812 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u813 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u812)))) else (match dtb_u_u810 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u815 = (Base_dDiag.C_Check_OkC (dtb_u_u808)) in (Obj.repr ((fun (dtb_u_u816 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u815))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u817, dtb_u_u818) -> (Obj.repr ((fun (dtb_u_u823 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u826 = ((((((((v_loadModule_u_udirect dtb_u_u802) (dtb_u_u805 - 1)) dtb_u_u806) dtb_u_u807) dtb_u_u808) dtb_u_u809) dtb_u_u817) dtb_u_u823) in (match dtb_u_u826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u827) -> (let dtb_u_u829 = (Base_dDiag.C_Check_ErrC (dtb_u_u827)) in dtb_u_u829)
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> ((Obj.magic (((((((v_loadAll dtb_u_u802) (dtb_u_u805 - 1)) dtb_u_u806) dtb_u_u807) dtb_u_u831) dtb_u_u809) dtb_u_u818)) dtb_u_u823)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 777 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u832 : string) (dtb_u_u835 : int) (dtb_u_u836 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u837 : string) (dtb_u_u838 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u839 : string B_dData_dList.t_List) (dtb_u_u840 : Frontend_dAst.t_Import) -> (let dtb_u_u841 = (Frontend_dAst.v_importName dtb_u_u840) in (if (dtb_u_u835 <= 0) then (let dtb_u_u843 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u844 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u843)))) else (match ((Loader_dModules.v_findModule dtb_u_u838) dtb_u_u841) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u845) -> (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u836) dtb_u_u837) dtb_u_u845) then (let dtb_u_u847 = (Base_dDiag.C_Check_OkC (dtb_u_u838)) in (Obj.repr ((fun (dtb_u_u848 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u847)))) else (let dtb_u_u850 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u840)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u841, (Loader_dModules.v_modulePackageOf dtb_u_u845)))) dtb_u_u841) (Loader_dModules.v_modulePackageOf dtb_u_u845))) in (Obj.repr ((fun (dtb_u_u851 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u850)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u841) dtb_u_u839) then (let dtb_u_u853 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u840)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u841) dtb_u_u839)))) ((v_showCycle dtb_u_u841) dtb_u_u839))) in (Obj.repr ((fun (dtb_u_u854 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u853)))) else (if (Loader_dModules.v_validModuleName dtb_u_u841) then (Obj.repr ((fun (dtb_u_u859 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u862 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u832) dtb_u_u836) dtb_u_u841) dtb_u_u837) (Frontend_dAst.v_importSpan dtb_u_u840)) dtb_u_u859) in (match dtb_u_u862 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u863) -> (match (dtb_u_u840).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u865 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u865)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u867) -> (let dtb_u_u875 = ((((((v_pathPrefixOf_u_udirect dtb_u_u832) dtb_u_u836) dtb_u_u837) (Base_dSource.v_splitOnDot dtb_u_u841)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u841)) - 1)) dtb_u_u859) in (let dtb_u_u876 = dtb_u_u875 in (match dtb_u_u876 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u877) -> (match dtb_u_u877 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u878; B_dData_dPair.f_Pair_second = dtb_u_u879 } -> (let dtb_u_u887 = ((((((((v_loadModule_u_udirect dtb_u_u832) (dtb_u_u835 - 1)) dtb_u_u836) dtb_u_u837) dtb_u_u838) dtb_u_u839) { Frontend_dAst.f_Import_importName = dtb_u_u878; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u840)) }) dtb_u_u859) in (match dtb_u_u887 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u888) -> (let dtb_u_u890 = (Base_dDiag.C_Check_ErrC (dtb_u_u888)) in dtb_u_u890)
  | Base_dDiag.C_Check_OkC (dtb_u_u892) -> (match ((Loader_dModules.v_findModule dtb_u_u892) dtb_u_u878) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u894 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u894)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u896) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u892) dtb_u_u878) ((v_nsDropLocal dtb_u_u879) (Base_dSource.v_splitOnDot dtb_u_u841))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u898 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u898)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u900) -> ((Obj.magic (((((((v_loadModule dtb_u_u832) (dtb_u_u835 - 1)) dtb_u_u836) dtb_u_u837) dtb_u_u892) dtb_u_u839) { Frontend_dAst.f_Import_importName = dtb_u_u900; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u840)) })) dtb_u_u859)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u902 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u902)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u904) -> (let dtb_u_u905 = (B_dData_dPair.v_firstOf dtb_u_u904) in (let dtb_u_u906 = (B_dData_dPair.v_secondOf dtb_u_u904) in (let dtb_u_u907 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u841)) else 0) in (let dtb_u_u915 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u832) dtb_u_u905) dtb_u_u859) in (let dtb_u_u923 = ((((v_parseFileWithPath_u_udirect dtb_u_u832) dtb_u_u905) dtb_u_u915) dtb_u_u859) in (match dtb_u_u923 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u924) -> (let dtb_u_u926 = (Base_dDiag.C_Check_ErrC (dtb_u_u924)) in dtb_u_u926)
  | Base_dDiag.C_Check_OkC (dtb_u_u928) -> (let dtb_u_u929 = (B_dData_dPair.v_firstOf dtb_u_u928) in (let dtb_u_u930 = (B_dData_dPair.v_secondOf dtb_u_u928) in (let dtb_u_u931 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u932 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u933 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u934 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u935 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u936 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u937 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u938 = ((v_namespaceImportsOf dtb_u_u932) dtb_u_u936) in (match ((v_validateModuleHeader dtb_u_u841) dtb_u_u931) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u939) -> (let dtb_u_u941 = (Base_dDiag.C_Check_ErrC (dtb_u_u939)) in dtb_u_u941)
  | Base_dDiag.C_Check_OkC (dtb_u_u943) -> (match ((Loader_dModules.v_validateImports dtb_u_u841) dtb_u_u938) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u944) -> (let dtb_u_u946 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u946)
  | Base_dDiag.C_Check_OkC (dtb_u_u948) -> (let dtb_u_u956 = ((((((v_implicitPrelude_u_udirect dtb_u_u832) dtb_u_u836) (Frontend_dPackages_dPkg.v_rootName dtb_u_u906)) dtb_u_u841) dtb_u_u938) dtb_u_u859) in (match dtb_u_u956 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u957) -> (let dtb_u_u959 = (Base_dDiag.C_Check_ErrC (dtb_u_u957)) in dtb_u_u959)
  | Base_dDiag.C_Check_OkC (dtb_u_u961) -> (let dtb_u_u969 = ((((((((v_loadAll_u_udirect dtb_u_u832) (dtb_u_u835 - 1)) dtb_u_u836) (Frontend_dPackages_dPkg.v_rootName dtb_u_u906)) dtb_u_u838) (B_dData_dList.C_List__x58__x58_ (dtb_u_u841, dtb_u_u839))) ((B_dData_dList.v_append dtb_u_u938) dtb_u_u961)) dtb_u_u859) in (match dtb_u_u969 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u970) -> (let dtb_u_u972 = (Base_dDiag.C_Check_ErrC (dtb_u_u970)) in dtb_u_u972)
  | Base_dDiag.C_Check_OkC (dtb_u_u974) -> (let dtb_u_u975 = ((Loader_dModules.v_normalizeImports dtb_u_u974) dtb_u_u938) in (match (v_withSelectors dtb_u_u934) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u976) -> (let dtb_u_u978 = (Base_dDiag.C_Check_ErrC (dtb_u_u976)) in dtb_u_u978)
  | Base_dDiag.C_Check_OkC (dtb_u_u980) -> (match (((((((v_computeExports dtb_u_u974) dtb_u_u841) dtb_u_u931) dtb_u_u975) dtb_u_u934) dtb_u_u935) dtb_u_u936) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u981) -> (let dtb_u_u983 = (Base_dDiag.C_Check_ErrC (dtb_u_u981)) in dtb_u_u983)
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (let dtb_u_u986 = dtb_u_u933 in (let dtb_u_u988 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u841; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u906); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u975; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u961; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u980; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u985; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u986; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u975) dtb_u_u931)) ((Loader_dModules.v_reexportedImportNames dtb_u_u975) dtb_u_u936)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u841) dtb_u_u937); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u985); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u930; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u980) }, dtb_u_u974)))) in dtb_u_u988))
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
))))) else (let dtb_u_u991 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u840)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u841))) dtb_u_u841)) in (Obj.repr ((fun (dtb_u_u992 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u991))))))
  | _ -> failwith "DT: impossible branch"
))))
# 746 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u812 = (Base_dDiag.v_icFuel "loader") in dtb_u_u812) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u815 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u815)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u817, dtb_u_u818) -> (let dtb_u_u826 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) dtb_u_u817) _u_ueffTok) in (match dtb_u_u826 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u827) -> (let dtb_u_u829 = (Base_dDiag.C_Check_ErrC (dtb_u_u827)) in dtb_u_u829)
  | Base_dDiag.C_Check_OkC (dtb_u_u831) -> ((Obj.magic (((((((v_loadAll nFs) (fuel - 1)) roots) importerPkg) dtb_u_u831) stack) dtb_u_u818)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 777 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u841 = (Frontend_dAst.v_importName imp) in (if (fuel <= 0) then (let dtb_u_u843 = (Base_dDiag.v_icFuel "loader") in dtb_u_u843) else (match ((Loader_dModules.v_findModule modules) dtb_u_u841) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u845) -> (if (((Loader_dModules.v_moduleVisibleTo roots) importerPkg) dtb_u_u845) then (let dtb_u_u847 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u847) else (let dtb_u_u850 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u841, (Loader_dModules.v_modulePackageOf dtb_u_u845)))) dtb_u_u841) (Loader_dModules.v_modulePackageOf dtb_u_u845))) in dtb_u_u850))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u841) stack) then (let dtb_u_u853 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u841) stack)))) ((v_showCycle dtb_u_u841) stack))) in dtb_u_u853) else (if (Loader_dModules.v_validModuleName dtb_u_u841) then (let dtb_u_u862 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) roots) dtb_u_u841) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u862 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u863) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u865 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u865)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u867) -> (let dtb_u_u875 = ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u841)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u841)) - 1)) _u_ueffTok) in (let dtb_u_u876 = dtb_u_u875 in (match dtb_u_u876 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u877) -> (match dtb_u_u877 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u878; B_dData_dPair.f_Pair_second = dtb_u_u879 } -> (let dtb_u_u887 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u878; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u887 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u888) -> (let dtb_u_u890 = (Base_dDiag.C_Check_ErrC (dtb_u_u888)) in dtb_u_u890)
  | Base_dDiag.C_Check_OkC (dtb_u_u892) -> (match ((Loader_dModules.v_findModule dtb_u_u892) dtb_u_u878) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u894 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u894)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u896) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u892) dtb_u_u878) ((v_nsDropLocal dtb_u_u879) (Base_dSource.v_splitOnDot dtb_u_u841))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u898 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u898)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u900) -> ((Obj.magic (((((((v_loadModule nFs) (fuel - 1)) roots) importerPkg) dtb_u_u892) stack) { Frontend_dAst.f_Import_importName = dtb_u_u900; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) })) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u902 = (Base_dDiag.C_Check_ErrC (dtb_u_u863)) in dtb_u_u902)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u904) -> (let dtb_u_u905 = (B_dData_dPair.v_firstOf dtb_u_u904) in (let dtb_u_u906 = (B_dData_dPair.v_secondOf dtb_u_u904) in (let dtb_u_u907 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u841)) else 0) in (let dtb_u_u915 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u905) _u_ueffTok) in (let dtb_u_u923 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u905) dtb_u_u915) _u_ueffTok) in (match dtb_u_u923 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u924) -> (let dtb_u_u926 = (Base_dDiag.C_Check_ErrC (dtb_u_u924)) in dtb_u_u926)
  | Base_dDiag.C_Check_OkC (dtb_u_u928) -> (let dtb_u_u929 = (B_dData_dPair.v_firstOf dtb_u_u928) in (let dtb_u_u930 = (B_dData_dPair.v_secondOf dtb_u_u928) in (let dtb_u_u931 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u932 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u933 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u934 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u935 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u936 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u937 = (dtb_u_u929).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u938 = ((v_namespaceImportsOf dtb_u_u932) dtb_u_u936) in (match ((v_validateModuleHeader dtb_u_u841) dtb_u_u931) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u939) -> (let dtb_u_u941 = (Base_dDiag.C_Check_ErrC (dtb_u_u939)) in dtb_u_u941)
  | Base_dDiag.C_Check_OkC (dtb_u_u943) -> (match ((Loader_dModules.v_validateImports dtb_u_u841) dtb_u_u938) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u944) -> (let dtb_u_u946 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u946)
  | Base_dDiag.C_Check_OkC (dtb_u_u948) -> (let dtb_u_u956 = ((((((v_implicitPrelude_u_udirect nFs) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u906)) dtb_u_u841) dtb_u_u938) _u_ueffTok) in (match dtb_u_u956 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u957) -> (let dtb_u_u959 = (Base_dDiag.C_Check_ErrC (dtb_u_u957)) in dtb_u_u959)
  | Base_dDiag.C_Check_OkC (dtb_u_u961) -> (let dtb_u_u969 = ((((((((v_loadAll_u_udirect nFs) (fuel - 1)) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u906)) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u841, stack))) ((B_dData_dList.v_append dtb_u_u938) dtb_u_u961)) _u_ueffTok) in (match dtb_u_u969 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u970) -> (let dtb_u_u972 = (Base_dDiag.C_Check_ErrC (dtb_u_u970)) in dtb_u_u972)
  | Base_dDiag.C_Check_OkC (dtb_u_u974) -> (let dtb_u_u975 = ((Loader_dModules.v_normalizeImports dtb_u_u974) dtb_u_u938) in (match (v_withSelectors dtb_u_u934) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u976) -> (let dtb_u_u978 = (Base_dDiag.C_Check_ErrC (dtb_u_u976)) in dtb_u_u978)
  | Base_dDiag.C_Check_OkC (dtb_u_u980) -> (match (((((((v_computeExports dtb_u_u974) dtb_u_u841) dtb_u_u931) dtb_u_u975) dtb_u_u934) dtb_u_u935) dtb_u_u936) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u981) -> (let dtb_u_u983 = (Base_dDiag.C_Check_ErrC (dtb_u_u981)) in dtb_u_u983)
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (let dtb_u_u986 = dtb_u_u933 in (let dtb_u_u988 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u841; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u906); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u975; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u961; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u980; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u985; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u986; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u975) dtb_u_u931)) ((Loader_dModules.v_reexportedImportNames dtb_u_u975) dtb_u_u936)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u841) dtb_u_u937); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u985); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u930; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u980) }, dtb_u_u974)))) in dtb_u_u988))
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
)) else (let dtb_u_u991 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u841))) dtb_u_u841)) in dtb_u_u991)))
  | _ -> failwith "DT: impossible branch"
))))

# 888 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (dtb_u_u993 : string) (dtb_u_u996 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u997 : string) (dtb_u_u998 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1003 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1006 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u993) dtb_u_u997) dtb_u_u1003) in (if dtb_u_u1006 then (let dtb_u_u1014 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u993) dtb_u_u997) dtb_u_u1003) in (let dtb_u_u1022 = ((((v_parseFileWithPath_u_udirect dtb_u_u993) dtb_u_u997) dtb_u_u1014) dtb_u_u1003) in (match dtb_u_u1022 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1023) -> (let dtb_u_u1025 = (Base_dDiag.C_Check_ErrC (dtb_u_u1023)) in dtb_u_u1025)
  | Base_dDiag.C_Check_OkC (dtb_u_u1027) -> (let dtb_u_u1028 = (B_dData_dPair.v_firstOf dtb_u_u1027) in (let dtb_u_u1029 = (B_dData_dPair.v_secondOf dtb_u_u1027) in (let dtb_u_u1030 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1031 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1032 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1033 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1034 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1035 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1036 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1037 = dtb_u_u1030 in (match dtb_u_u1037 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1031) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1038) -> (let dtb_u_u1040 = (Base_dDiag.C_Check_ErrC (dtb_u_u1038)) in dtb_u_u1040)
  | Base_dDiag.C_Check_OkC (dtb_u_u1042) -> (let dtb_u_u1050 = ((((((v_implicitPrelude_u_udirect dtb_u_u993) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u996)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u996)) "") dtb_u_u1031) dtb_u_u1003) in (match dtb_u_u1050 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1051) -> (let dtb_u_u1053 = (Base_dDiag.C_Check_ErrC (dtb_u_u1051)) in dtb_u_u1053)
  | Base_dDiag.C_Check_OkC (dtb_u_u1055) -> (let dtb_u_u1063 = ((((((((v_loadAll_u_udirect dtb_u_u993) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u996)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u996)) dtb_u_u998) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1031) dtb_u_u1055)) dtb_u_u1003) in (let dtb_u_u1065 = (match dtb_u_u1063 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1067))
  | Base_dDiag.C_Check_OkC (dtb_u_u1068) -> (let dtb_u_u1069 = ((Loader_dModules.v_normalizeImports dtb_u_u1068) dtb_u_u1031) in (match (v_withSelectors dtb_u_u1033) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1070) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1070))
  | Base_dDiag.C_Check_OkC (dtb_u_u1071) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u996)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1071; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1069; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1055; Loader_dModules.f_Project_projectModules = dtb_u_u1068; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u996); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1032; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u996)) dtb_u_u997); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1029 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1065))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1072) -> (match dtb_u_u1072 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1073; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1074; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1075; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1076; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1077; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1078; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1079 } -> (let dtb_u_u1081 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u1079))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u997))) dtb_u_u997)) in dtb_u_u1081)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1084 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u997))) dtb_u_u997) in dtb_u_u1084)))))))

# 888 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1006 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1006 then (let dtb_u_u1014 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1022 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1014) _u_ueffTok) in (match dtb_u_u1022 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1023) -> (let dtb_u_u1025 = (Base_dDiag.C_Check_ErrC (dtb_u_u1023)) in dtb_u_u1025)
  | Base_dDiag.C_Check_OkC (dtb_u_u1027) -> (let dtb_u_u1028 = (B_dData_dPair.v_firstOf dtb_u_u1027) in (let dtb_u_u1029 = (B_dData_dPair.v_secondOf dtb_u_u1027) in (let dtb_u_u1030 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1031 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1032 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1033 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1034 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1035 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1036 = (dtb_u_u1028).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1037 = dtb_u_u1030 in (match dtb_u_u1037 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1031) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1038) -> (let dtb_u_u1040 = (Base_dDiag.C_Check_ErrC (dtb_u_u1038)) in dtb_u_u1040)
  | Base_dDiag.C_Check_OkC (dtb_u_u1042) -> (let dtb_u_u1050 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1031) _u_ueffTok) in (match dtb_u_u1050 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1051) -> (let dtb_u_u1053 = (Base_dDiag.C_Check_ErrC (dtb_u_u1051)) in dtb_u_u1053)
  | Base_dDiag.C_Check_OkC (dtb_u_u1055) -> (let dtb_u_u1063 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1031) dtb_u_u1055)) _u_ueffTok) in (let dtb_u_u1065 = (match dtb_u_u1063 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1067) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1067))
  | Base_dDiag.C_Check_OkC (dtb_u_u1068) -> (let dtb_u_u1069 = ((Loader_dModules.v_normalizeImports dtb_u_u1068) dtb_u_u1031) in (match (v_withSelectors dtb_u_u1033) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1070) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1070))
  | Base_dDiag.C_Check_OkC (dtb_u_u1071) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1071; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1069; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1055; Loader_dModules.f_Project_projectModules = dtb_u_u1068; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1032; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1029 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1065))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1072) -> (match dtb_u_u1072 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1073; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1074; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1075; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1076; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1077; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1078; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1079 } -> (let dtb_u_u1081 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u1079))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)) in dtb_u_u1081)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1084 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u1084))))

# 871 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 871 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 939 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1091 : string) (dtb_u_u1094 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1095 : string B_dData_dList.t_List) (dtb_u_u1096 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1097 = ((B_dData_dList.v_map (fun (dtb_u_u1111 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1111; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1095) in (Obj.repr ((fun (dtb_u_u1102 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1105 = ((((((((v_loadAll_u_udirect dtb_u_u1091) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1094)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1094)) dtb_u_u1096) B_dData_dList.C_List_Nil) dtb_u_u1097) dtb_u_u1102) in (let dtb_u_u1107 = (match dtb_u_u1105 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1109) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1109))
  | Base_dDiag.C_Check_OkC (dtb_u_u1110) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1094)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1110; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1094); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1094); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1107)))))))

# 939 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1097 = ((B_dData_dList.v_map (fun (dtb_u_u1111 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1111; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1105 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) dtb_u_u1097) _u_ueffTok) in (let dtb_u_u1107 = (match dtb_u_u1105 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1109) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1109))
  | Base_dDiag.C_Check_OkC (dtb_u_u1110) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1110; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1107))))

# 936 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 936 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 958 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1117 : string) (dtb_u_u1120 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1121 : string) (dtb_u_u1122 : string) (dtb_u_u1123 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1128 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1131 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1117) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1121) dtb_u_u1122) dtb_u_u1128) in (match dtb_u_u1131 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1132) -> (let dtb_u_u1134 = (Base_dDiag.C_Check_ErrC (dtb_u_u1132)) in dtb_u_u1134)
  | Base_dDiag.C_Check_OkC (dtb_u_u1136) -> (let dtb_u_u1137 = (B_dData_dPair.v_firstOf dtb_u_u1136) in (let dtb_u_u1138 = (B_dData_dPair.v_secondOf dtb_u_u1136) in (let dtb_u_u1139 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1140 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1141 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1142 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1143 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1144 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1145 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1146 = dtb_u_u1139 in (match dtb_u_u1146 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1140) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1147) -> (let dtb_u_u1149 = (Base_dDiag.C_Check_ErrC (dtb_u_u1147)) in dtb_u_u1149)
  | Base_dDiag.C_Check_OkC (dtb_u_u1151) -> (let dtb_u_u1159 = ((((((v_implicitPrelude_u_udirect dtb_u_u1117) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1120)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1120)) "") dtb_u_u1140) dtb_u_u1128) in (match dtb_u_u1159 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1160) -> (let dtb_u_u1162 = (Base_dDiag.C_Check_ErrC (dtb_u_u1160)) in dtb_u_u1162)
  | Base_dDiag.C_Check_OkC (dtb_u_u1164) -> (let dtb_u_u1172 = ((((((((v_loadAll_u_udirect dtb_u_u1117) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1120)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1120)) dtb_u_u1123) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1140) dtb_u_u1164)) dtb_u_u1128) in (let dtb_u_u1174 = (match dtb_u_u1172 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiag.C_Check_OkC (dtb_u_u1177) -> (let dtb_u_u1178 = ((Loader_dModules.v_normalizeImports dtb_u_u1177) dtb_u_u1140) in (match (v_withSelectors dtb_u_u1142) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1179))
  | Base_dDiag.C_Check_OkC (dtb_u_u1180) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1120)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1180; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1178; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1164; Loader_dModules.f_Project_projectModules = dtb_u_u1177; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1120); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1141; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1120)) dtb_u_u1121); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1138 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1181) -> (match dtb_u_u1181 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1182; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1183; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1184; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1185; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1186; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1187; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1188 } -> (let dtb_u_u1190 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1121))) dtb_u_u1121) in dtb_u_u1190)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 958 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1131 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1131 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1132) -> (let dtb_u_u1134 = (Base_dDiag.C_Check_ErrC (dtb_u_u1132)) in dtb_u_u1134)
  | Base_dDiag.C_Check_OkC (dtb_u_u1136) -> (let dtb_u_u1137 = (B_dData_dPair.v_firstOf dtb_u_u1136) in (let dtb_u_u1138 = (B_dData_dPair.v_secondOf dtb_u_u1136) in (let dtb_u_u1139 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1140 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1141 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1142 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1143 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1144 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1145 = (dtb_u_u1137).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1146 = dtb_u_u1139 in (match dtb_u_u1146 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1140) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1147) -> (let dtb_u_u1149 = (Base_dDiag.C_Check_ErrC (dtb_u_u1147)) in dtb_u_u1149)
  | Base_dDiag.C_Check_OkC (dtb_u_u1151) -> (let dtb_u_u1159 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1140) _u_ueffTok) in (match dtb_u_u1159 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1160) -> (let dtb_u_u1162 = (Base_dDiag.C_Check_ErrC (dtb_u_u1160)) in dtb_u_u1162)
  | Base_dDiag.C_Check_OkC (dtb_u_u1164) -> (let dtb_u_u1172 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1140) dtb_u_u1164)) _u_ueffTok) in (let dtb_u_u1174 = (match dtb_u_u1172 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiag.C_Check_OkC (dtb_u_u1177) -> (let dtb_u_u1178 = ((Loader_dModules.v_normalizeImports dtb_u_u1177) dtb_u_u1140) in (match (v_withSelectors dtb_u_u1142) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1179))
  | Base_dDiag.C_Check_OkC (dtb_u_u1180) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1180; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1178; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1164; Loader_dModules.f_Project_projectModules = dtb_u_u1177; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1141; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1138 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1181) -> (match dtb_u_u1181 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1182; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1183; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1184; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1185; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1186; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1187; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1188 } -> (let dtb_u_u1190 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label) in dtb_u_u1190)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 954 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 954 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1010 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1198 : string) (dtb_u_u1201 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1202 : string) (dtb_u_u1203 : string) (dtb_u_u1204 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1212 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1198) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1202) dtb_u_u1203) dtb_u_u1209) in (match dtb_u_u1212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1213) -> (let dtb_u_u1215 = (Base_dDiag.C_Check_ErrC (dtb_u_u1213)) in dtb_u_u1215)
  | Base_dDiag.C_Check_OkC (dtb_u_u1217) -> (let dtb_u_u1218 = (B_dData_dPair.v_firstOf dtb_u_u1217) in (let dtb_u_u1219 = (B_dData_dPair.v_secondOf dtb_u_u1217) in (let dtb_u_u1220 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1221 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1222 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1223 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1224 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1225 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1226 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1227 = dtb_u_u1220 in (match dtb_u_u1227 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1228) -> (match dtb_u_u1228 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1229; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1230; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1231; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1232; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1233; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1234; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1235 } -> (let dtb_u_u1236 = ((v_namespaceImportsOf dtb_u_u1221) dtb_u_u1225) in (match ((Loader_dModules.v_validateImports dtb_u_u1229) dtb_u_u1236) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1237) -> (let dtb_u_u1239 = (Base_dDiag.C_Check_ErrC (dtb_u_u1237)) in dtb_u_u1239)
  | Base_dDiag.C_Check_OkC (dtb_u_u1241) -> (let dtb_u_u1249 = ((((((v_implicitPrelude_u_udirect dtb_u_u1198) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1201)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1201)) dtb_u_u1229) dtb_u_u1236) dtb_u_u1209) in (match dtb_u_u1249 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (let dtb_u_u1252 = (Base_dDiag.C_Check_ErrC (dtb_u_u1250)) in dtb_u_u1252)
  | Base_dDiag.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1262 = ((((((((v_loadAll_u_udirect dtb_u_u1198) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1201)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1201)) dtb_u_u1204) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1236) dtb_u_u1254)) dtb_u_u1209) in (match dtb_u_u1262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiag.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiag.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1268 = ((Loader_dModules.v_normalizeImports dtb_u_u1267) dtb_u_u1236) in (match (v_withSelectors dtb_u_u1223) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (let dtb_u_u1271 = (Base_dDiag.C_Check_ErrC (dtb_u_u1269)) in dtb_u_u1271)
  | Base_dDiag.C_Check_OkC (dtb_u_u1273) -> (match (((((((v_computeExports dtb_u_u1267) dtb_u_u1229) dtb_u_u1220) dtb_u_u1268) dtb_u_u1223) dtb_u_u1224) dtb_u_u1225) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1274) -> (let dtb_u_u1276 = (Base_dDiag.C_Check_ErrC (dtb_u_u1274)) in dtb_u_u1276)
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (let dtb_u_u1279 = dtb_u_u1222 in (let dtb_u_u1281 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1201)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1254; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1229; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1201); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1268; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1254; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1273; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1278; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1279; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1268) ((B_dData_dList.v_append dtb_u_u1231) dtb_u_u1225)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1229) dtb_u_u1226); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1278); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1219; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1273) }, dtb_u_u1267)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1201); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1201); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1281))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded dtb_u_u1198) dtb_u_u1201) dtb_u_u1202) dtb_u_u1203) dtb_u_u1204)) dtb_u_u1209)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1010 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1212 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1213) -> (let dtb_u_u1215 = (Base_dDiag.C_Check_ErrC (dtb_u_u1213)) in dtb_u_u1215)
  | Base_dDiag.C_Check_OkC (dtb_u_u1217) -> (let dtb_u_u1218 = (B_dData_dPair.v_firstOf dtb_u_u1217) in (let dtb_u_u1219 = (B_dData_dPair.v_secondOf dtb_u_u1217) in (let dtb_u_u1220 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1221 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1222 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1223 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1224 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1225 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1226 = (dtb_u_u1218).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1227 = dtb_u_u1220 in (match dtb_u_u1227 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1228) -> (match dtb_u_u1228 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1229; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1230; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1231; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1232; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1233; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1234; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1235 } -> (let dtb_u_u1236 = ((v_namespaceImportsOf dtb_u_u1221) dtb_u_u1225) in (match ((Loader_dModules.v_validateImports dtb_u_u1229) dtb_u_u1236) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1237) -> (let dtb_u_u1239 = (Base_dDiag.C_Check_ErrC (dtb_u_u1237)) in dtb_u_u1239)
  | Base_dDiag.C_Check_OkC (dtb_u_u1241) -> (let dtb_u_u1249 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1229) dtb_u_u1236) _u_ueffTok) in (match dtb_u_u1249 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (let dtb_u_u1252 = (Base_dDiag.C_Check_ErrC (dtb_u_u1250)) in dtb_u_u1252)
  | Base_dDiag.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1262 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1236) dtb_u_u1254)) _u_ueffTok) in (match dtb_u_u1262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiag.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiag.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1268 = ((Loader_dModules.v_normalizeImports dtb_u_u1267) dtb_u_u1236) in (match (v_withSelectors dtb_u_u1223) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1269) -> (let dtb_u_u1271 = (Base_dDiag.C_Check_ErrC (dtb_u_u1269)) in dtb_u_u1271)
  | Base_dDiag.C_Check_OkC (dtb_u_u1273) -> (match (((((((v_computeExports dtb_u_u1267) dtb_u_u1229) dtb_u_u1220) dtb_u_u1268) dtb_u_u1223) dtb_u_u1224) dtb_u_u1225) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1274) -> (let dtb_u_u1276 = (Base_dDiag.C_Check_ErrC (dtb_u_u1274)) in dtb_u_u1276)
  | Base_dDiag.C_Check_OkC (dtb_u_u1278) -> (let dtb_u_u1279 = dtb_u_u1222 in (let dtb_u_u1281 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1254; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1229; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1268; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1254; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1273; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1278; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1279; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1268) ((B_dData_dList.v_append dtb_u_u1231) dtb_u_u1225)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1229) dtb_u_u1226); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1278); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1219; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1273) }, dtb_u_u1267)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1281))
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

# 1006 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1006 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1078 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1289 : string) (dtb_u_u1292 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1293 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1294 : string) (dtb_u_u1295 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1295 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1296; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1297; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1298; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1299; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1300; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1301; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1302 } -> (let dtb_u_u1303 = ((v_namespaceImportsOf dtb_u_u1297) dtb_u_u1301) in (let dtb_u_u1304 = (let dtb_u_u1338 = dtb_u_u1296 in (match dtb_u_u1338 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1339) -> (match dtb_u_u1339 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1340; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1341; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1342; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1343; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1344; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1345; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1346 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1340; B_dData_dPair.f_Pair_second = dtb_u_u1340 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = dtb_u_u1294; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1305 = (B_dData_dPair.v_firstOf dtb_u_u1304) in (let dtb_u_u1306 = (B_dData_dPair.v_secondOf dtb_u_u1304) in (match ((Loader_dModules.v_validateImports dtb_u_u1305) dtb_u_u1303) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (let dtb_u_u1309 = (Base_dDiag.C_Check_ErrC (dtb_u_u1307)) in (Obj.repr ((fun (dtb_u_u1310 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1309))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1311) -> (Obj.repr ((fun (dtb_u_u1316 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1319 = ((((((v_implicitPrelude_u_udirect dtb_u_u1289) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1292)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1292)) dtb_u_u1306) dtb_u_u1303) dtb_u_u1316) in (match dtb_u_u1319 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1320) -> (let dtb_u_u1322 = (Base_dDiag.C_Check_ErrC (dtb_u_u1320)) in dtb_u_u1322)
  | Base_dDiag.C_Check_OkC (dtb_u_u1324) -> (let dtb_u_u1332 = ((((((((v_loadAll_u_udirect dtb_u_u1289) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1292)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1292)) dtb_u_u1293) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1303) dtb_u_u1324)) dtb_u_u1316) in (let dtb_u_u1334 = (match dtb_u_u1332 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiag.C_Check_OkC (dtb_u_u1337) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1337; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1337) ((B_dData_dList.v_append dtb_u_u1303) dtb_u_u1324)) dtb_u_u1298) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1334))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1078 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1296; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1297; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1298; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1299; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1300; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1301; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1302 } -> (let dtb_u_u1303 = ((v_namespaceImportsOf dtb_u_u1297) dtb_u_u1301) in (let dtb_u_u1304 = (let dtb_u_u1338 = dtb_u_u1296 in (match dtb_u_u1338 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1339) -> (match dtb_u_u1339 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1340; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1341; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1342; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1343; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1344; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1345; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1346 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1340; B_dData_dPair.f_Pair_second = dtb_u_u1340 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1305 = (B_dData_dPair.v_firstOf dtb_u_u1304) in (let dtb_u_u1306 = (B_dData_dPair.v_secondOf dtb_u_u1304) in (match ((Loader_dModules.v_validateImports dtb_u_u1305) dtb_u_u1303) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1307) -> (let dtb_u_u1309 = (Base_dDiag.C_Check_ErrC (dtb_u_u1307)) in dtb_u_u1309)
  | Base_dDiag.C_Check_OkC (dtb_u_u1311) -> (let dtb_u_u1319 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1306) dtb_u_u1303) _u_ueffTok) in (match dtb_u_u1319 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1320) -> (let dtb_u_u1322 = (Base_dDiag.C_Check_ErrC (dtb_u_u1320)) in dtb_u_u1322)
  | Base_dDiag.C_Check_OkC (dtb_u_u1324) -> (let dtb_u_u1332 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1303) dtb_u_u1324)) _u_ueffTok) in (let dtb_u_u1334 = (match dtb_u_u1332 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1336) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1336))
  | Base_dDiag.C_Check_OkC (dtb_u_u1337) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1337; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1337) ((B_dData_dList.v_append dtb_u_u1303) dtb_u_u1324)) dtb_u_u1298) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1334))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1066 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1347 : string) (dtb_u_u1350 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1351 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1352 : string) (dtb_u_u1353 : string) -> (Obj.repr ((fun (dtb_u_u1358 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1361 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1347) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1352) dtb_u_u1353) dtb_u_u1358) in (match dtb_u_u1361 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1362) -> (let dtb_u_u1364 = (Base_dDiag.C_Check_ErrC (dtb_u_u1362)) in dtb_u_u1364)
  | Base_dDiag.C_Check_OkC (dtb_u_u1366) -> ((Obj.magic (((((v_fixitiesFromParsed dtb_u_u1347) dtb_u_u1350) dtb_u_u1351) dtb_u_u1352) (B_dData_dPair.v_firstOf dtb_u_u1366))) dtb_u_u1358)
  | _ -> failwith "DT: impossible branch"
))))))

# 1066 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1361 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1361 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1362) -> (let dtb_u_u1364 = (Base_dDiag.C_Check_ErrC (dtb_u_u1362)) in dtb_u_u1364)
  | Base_dDiag.C_Check_OkC (dtb_u_u1366) -> ((Obj.magic (((((v_fixitiesFromParsed nFs) ctx) modules0) label) (B_dData_dPair.v_firstOf dtb_u_u1366))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1106 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1367 : string) (dtb_u_u1370 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1371 : string) (dtb_u_u1372 : string) -> (Obj.repr ((fun (dtb_u_u1377 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1380 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1367) dtb_u_u1370) B_dData_dList.C_List_Nil) dtb_u_u1371) dtb_u_u1372) dtb_u_u1377) in (let dtb_u_u1382 = (match dtb_u_u1380 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1384))
  | Base_dDiag.C_Check_OkC (dtb_u_u1385) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1385)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1382))))))

# 1106 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1380 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1382 = (match dtb_u_u1380 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1384) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1384))
  | Base_dDiag.C_Check_OkC (dtb_u_u1385) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1385)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1382)))

# 1295 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1218 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (B_dData_dVec.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, B_dData_dVec.C_Vec_Nil)))))

# 1307 "Vuna/Compiler/Loader/Flatten.vuna"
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

# 1318 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1322 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__622) mc0) then true else ((v_anyTargetIn mc0) dtb__623))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1207 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__624, dtb__625) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf mc0) (Frontend_dAst.v_importName dtb__624))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__624)) mc4) then true else ((v_anyTargetIn mc1) ((B_dData_dList.v_map v_exportTargetOf) es))) then true else (((v_importProvidesUsedFixity mc2) mc0) dtb__624)) then true else (((v_importProvidesDeclaredFixity mc3) mc0) dtb__624)) then true else ((v_moduleDeclaresInstance mc0) dtb__624)) in ((Base_dCommon.v_bind ((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) dtb__625)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__624), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1332 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__626, dtb__627, dtb__628, dtb__629, dtb__630, dtb__631, dtb__632) -> dtb__629
  | Frontend_dAst.C_Decl_DData (dtb__633, dtb__634, dtb__635, dtb__636, dtb__637, dtb__638, dtb__639, dtb__640, dtb__641, dtb__642) -> dtb__637
  | _ -> B_dData_dList.C_List_Nil
))

# 1337 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__643, dtb__644) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__645, dtb__646) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__647, dtb__648, dtb__649) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__650, dtb__651, dtb__652) -> (B_dData_dList.C_List__x58__x58_ (dtb__650, mc0))
  | Frontend_dAst.C_Expr_EField (dtb__653, dtb__654, dtb__655) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__656, dtb__657, dtb__658, dtb__659) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__660, dtb__661, dtb__662) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__663, dtb__664, dtb__665, dtb__666) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__667, dtb__668, dtb__669, dtb__670, dtb__671, dtb__672) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__673, dtb__674, dtb__675) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__676, dtb__677, dtb__678) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__679, dtb__680) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__681, dtb__682) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__683, dtb__684) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__685, dtb__686) -> (B_dData_dList.C_List__x58__x58_ (dtb__685, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1354 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__687, dtb__688, dtb__689) -> (B_dData_dList.C_List__x58__x58_ (dtb__687, mc0))
  | Frontend_dAst.C_Pat_PStr (dtb__690, dtb__691) -> mc0
  | Frontend_dAst.C_Pat_PInt (dtb__692, dtb__693) -> mc0
  | Frontend_dAst.C_Pat_PCon (dtb__694, dtb__695, dtb__696) -> (B_dData_dList.C_List__x58__x58_ (dtb__694, mc0))
  | Frontend_dAst.C_Pat_PWild (dtb__697) -> mc0
  | Frontend_dAst.C_Pat_PAs (dtb__698, dtb__699, dtb__700) -> mc0
  | Frontend_dAst.C_Pat_PVar (dtb__701, dtb__702) -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1329 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_append ((((Frontend_dAstWalk.v_foldDecl v_exprRefStep) v_patRefStep) B_dData_dList.C_List_Nil) d)) (v_declExtraNames d)))

# 1300 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_concatMap v_expandGlobalName) (v_declRefNames d)))

# 1169 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let sourceRefs = ((B_dData_dList.v_concatMap v_declRefNames) sourceDecls) in (let interpRef = (if ((B_dData_dList.v_memName "interp") sourceRefs) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_interpMethodName) sourceRefs)) in (let names0 = ((B_dData_dList.v_concatMap v_declGlobalNames) decls) in (let names = (if interpRef then names0 else ((B_dData_dList.v_filter (fun (n : string) -> (n <> Base_dIntrinsics.v_interpMethodName))) names0)) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (let sourceNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) fixitySet))) sourceRefs)) in ((((((v_unusedImportWarningsGo modules) nameSet) sourceNames) decls) reexports) imports)))))))))))))))

# 1155 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let modules2 = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }, rest)) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWith release) modules2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dPair.f_Pair_second = warns })))))))))))

# 1141 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__703, dtb__704) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__703)) mc1) then ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__704)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__703, (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__703).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__703, dtb__704))) dtb__703))) (Loader_dModules.v_moduleDeclsOf dtb__703))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModuleGo mc0) dtb__703) dtb__704) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__703)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__704)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf p), (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf p)) (B_dData_dPair.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1130 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__705; Loader_dModules.f_Project_projectEntryImports = dtb__706; Loader_dModules.f_Project_projectImplicitImports = dtb__707; Loader_dModules.f_Project_projectModules = dtb__708; Loader_dModules.f_Project_projectEntryPkg = dtb__709; Loader_dModules.f_Project_projectEntryFixities = dtb__710; Loader_dModules.f_Project_projectEntryName = dtb__711; Loader_dModules.f_Project_projectEntryFacts = dtb__712 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__708) dtb__710) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__708) ((B_dData_dList.v_append dtb__706) dtb__707)) dtb__710) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__712) entryVisible)) dtb__705)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__711) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> (((((Loader_dResolve.v_resolveEntry mc0) dtb__708) dtb__709) ((B_dData_dList.v_append dtb__706) dtb__707)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings dtb__708) dtb__706) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__708)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append entryWarns) (B_dData_dPair.v_secondOf p2)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = entryDecls; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf p2) } }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1118 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1122 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 1364 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefNames = (fun (p : Frontend_dAst.t_Pat) -> (((Frontend_dAstWalk.v_foldPat v_patRefStep) B_dData_dList.C_List_Nil) p))

# 1368 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefNames = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_exprRefStep) B_dData_dList.C_List_Nil) e))
