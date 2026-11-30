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
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__13 with
  | Frontend_dAst.C_Decl_DData (dtb__15, dtb__16, dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23) -> (if (dtb__15 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__15; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__18) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DRecord (dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30, dtb__31) -> (if (dtb__24 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__24; B_dData_dPair.f_Pair_second = (B_dData_dList.C_List__x58__x58_ (dtb__24, B_dData_dList.C_List_Nil)) })) else ((v_findOwnData mc0) dtb__14))
  | Frontend_dAst.C_Decl_DTrait (dtb__32, dtb__33, dtb__34, dtb__35, dtb__36) -> (if (dtb__32 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__32; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) dtb__35) })) else ((v_findOwnData mc0) dtb__14))
  | _ -> ((v_findOwnData mc0) dtb__14)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnFn = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (match dtb__37 with
  | Frontend_dAst.C_Decl_DFun (dtb__39, dtb__40, dtb__41, dtb__42) -> (if (dtb__39 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__38))
  | Frontend_dAst.C_Decl_DSig (dtb__43, dtb__44, dtb__45, dtb__46) -> (if (dtb__43 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__38))
  | Frontend_dAst.C_Decl_DAxiom (dtb__47, dtb__48, dtb__49) -> (if (dtb__47 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__38))
  | Frontend_dAst.C_Decl_DExtern (dtb__50, dtb__51, dtb__52, dtb__53) -> (if (dtb__50 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc0)) else ((v_findOwnFn mc0) dtb__38))
  | Frontend_dAst.C_Decl_DData (dtb__54, dtb__55, dtb__56, dtb__57, dtb__58, dtb__59, dtb__60, dtb__61, dtb__62) -> ((v_findOwnFn mc0) dtb__38)
  | Frontend_dAst.C_Decl_DRecord (dtb__63, dtb__64, dtb__65, dtb__66, dtb__67, dtb__68, dtb__69, dtb__70) -> ((v_findOwnFn mc0) dtb__38)
  | Frontend_dAst.C_Decl_DTrait (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> ((v_findOwnFn mc0) dtb__38)
  | Frontend_dAst.C_Decl_DInstance (dtb__76, dtb__77, dtb__78, dtb__79) -> ((v_findOwnFn mc0) dtb__38)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_kindEndsInType = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__80, dtb__81) -> (if (dtb__80 = "Type") then true else false)
  | Frontend_dAst.C_Expr_EApp (dtb__82, dtb__83, dtb__84) -> (match dtb__82 with
  | Frontend_dAst.C_Expr_EVar (dtb__85, dtb__86) -> (if (dtb__85 = "->") then (match dtb__83 with
  | B_dData_dList.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__88 with
  | B_dData_dList.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__90 with
  | B_dData_dList.C_List_Nil -> (v_kindEndsInType dtb__89)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
) else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EPi (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> (v_kindEndsInType dtb__95)
  | _ -> false
))

# 208 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_typeKindAxiom = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | Frontend_dAst.C_Decl_DAxiom (dtb__99, dtb__100, dtb__101) -> (if (dtb__99 = mc0) then (v_kindEndsInType dtb__100) else ((v_typeKindAxiom mc0) dtb__98))
  | _ -> ((v_typeKindAxiom mc0) dtb__98)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (if ((Frontend_dAst.v_ctorName dtb__102) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_ctorName dtb__102))) else ((v_findCtorNamed mc0) dtb__103))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findMethodNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_TraitMethod B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { Frontend_dAst.f_TraitMethod_traitMethodName = dtb__106; Frontend_dAst.f_TraitMethod_traitMethodType = dtb__107; Frontend_dAst.f_TraitMethod_traitMethodRef = dtb__108 } -> (if (dtb__106 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__106)) else ((v_findMethodNamed mc0) dtb__105))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_findOwnCtorNames = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__109, dtb__110) -> (match dtb__109 with
  | Frontend_dAst.C_Decl_DData (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115, dtb__116, dtb__117, dtb__118, dtb__119) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dPair.f_Pair_first = dtb__111; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_ctorName c) })) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc0))) dtb__114))) ((v_findOwnCtorNames mc0) dtb__110))
  | Frontend_dAst.C_Decl_DRecord (dtb__120, dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126, dtb__127) -> (if (dtb__120 = mc0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__120; B_dData_dPair.f_Pair_second = dtb__120 }, ((v_findOwnCtorNames mc0) dtb__110))) else ((v_findOwnCtorNames mc0) dtb__110))
  | Frontend_dAst.C_Decl_DTrait (dtb__128, dtb__129, dtb__130, dtb__131, dtb__132) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_TraitMethod) -> { B_dData_dPair.f_Pair_first = dtb__128; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_traitMethodName m) })) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_TraitMethod) -> ((Frontend_dAst.v_traitMethodName m) = mc0))) dtb__131))) ((v_findOwnCtorNames mc0) dtb__110))
  | _ -> ((v_findOwnCtorNames mc0) dtb__110)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__133; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc0) dtb__133); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownCtorEntries mc0) mc1) dtb__134)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ownDataCtorEntries = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = dtb__135; Loader_dModules.f_ExportEntry_target = (((Loader_dModules.v_ctorCanonical mc0) mc1) dtb__135); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle mc0) mc1) }, (((v_ownDataCtorEntries mc0) mc1) dtb__136)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownSelectorEntries = (fun (prefix : string) (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) -> ((B_dData_dList.v_map (fun (f : string) -> { Loader_dModules.f_ExportEntry_kind = "val"; Loader_dModules.f_ExportEntry_public = f; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle prefix) f); Loader_dModules.f_ExportEntry_parent = ((Loader_dModules.v_mangle prefix) dname) })) ((Loader_dSelectors.v_selectedFieldNames all) dname)))

# 272 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownTypeEntries = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : string) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__137, dtb__138) -> (match dtb__137 with
  | Frontend_dAst.C_Decl_DData (dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144, dtb__145, dtb__146, dtb__147) -> (if (dtb__139 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__139; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__139); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownDataCtorEntries mc1) dtb__139) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) dtb__142)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__138) mc3))
  | Frontend_dAst.C_Decl_DRecord (dtb__148, dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (if (dtb__148 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__148; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__148); Loader_dModules.f_ExportEntry_parent = "" }, ((B_dData_dList.v_append (((v_ownCtorEntries mc1) dtb__148) (B_dData_dList.C_List__x58__x58_ (dtb__148, B_dData_dList.C_List_Nil)))) (((v_ownSelectorEntries mc1) mc0) dtb__148)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__138) mc3))
  | Frontend_dAst.C_Decl_DTrait (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> (if (dtb__156 = mc3) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__156; Loader_dModules.f_ExportEntry_target = ((Loader_dModules.v_mangle mc1) dtb__156); Loader_dModules.f_ExportEntry_parent = "" }, (((v_ownCtorEntries mc1) dtb__156) ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) dtb__159)))))) else ((((v_ownTypeEntries mc0) mc1) dtb__138) mc3))
  | _ -> ((((v_ownTypeEntries mc0) mc1) dtb__138) mc3)
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_ctorEntriesOfType = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (if (if ((dtb__161).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((dtb__161).Loader_dModules.f_ExportEntry_kind = "val")) then ((dtb__161).Loader_dModules.f_ExportEntry_parent = mc0) else false) then (B_dData_dList.C_List__x58__x58_ (dtb__161, ((v_ctorEntriesOfType mc0) dtb__162))) else ((v_ctorEntriesOfType mc0) dtb__162))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (match dtb__163 with
  | Frontend_dAst.C_Decl_DRecord (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> (if (dtb__165 = mc0) then true else ((v_isRecordDecl mc0) dtb__164))
  | _ -> ((v_isRecordDecl mc0) dtb__164)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isRecordTarget = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot target)) with
  | { B_dData_dPair.f_Pair_first = dtb__173; B_dData_dPair.f_Pair_second = dtb__174 } -> (let m = (Base_dSource.v_joinDots dtb__173) in (if (m = prefix) then ((v_isRecordDecl dtb__174) decls) else (let nd_uscrut9 = ((Loader_dModules.v_findModule modules) m) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (match dtb__175 with
  | { Loader_dModules.f_Module_moduleNameOf = dtb__176; Loader_dModules.f_Module_modulePackageOf = dtb__177; Loader_dModules.f_Module_moduleImportsOf = dtb__178; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb__179; Loader_dModules.f_Module_moduleDeclsOf = dtb__180; Loader_dModules.f_Module_moduleExportsOf = dtb__181; Loader_dModules.f_Module_moduleFixitiesOf = dtb__182; Loader_dModules.f_Module_moduleReexportsOf = dtb__183; Loader_dModules.f_Module_moduleOpaqueOf = dtb__184; Loader_dModules.f_Module_moduleExportIndexOf = dtb__185; Loader_dModules.f_Module_moduleFixFactsOf = dtb__186 } -> ((v_isRecordDecl dtb__174) dtb__180)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Loader/Flatten.vuna"
let v_typeRefDominates = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> (match dtb__187 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__188; Loader_dModules.f_ExportRef_refTarget = dtb__189; Loader_dModules.f_ExportRef_refParent = dtb__190 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__191) -> (match dtb__191 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__192; Loader_dModules.f_ExportRef_refTarget = dtb__193; Loader_dModules.f_ExportRef_refParent = dtb__194 } -> (if (if (if (dtb__188 = "type") then (dtb__192 = "ctor") else false) then (dtb__189 = dtb__193) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__189) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Loader/Flatten.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (match dtb__195 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__196; Loader_dModules.f_ExportRef_refTarget = dtb__197; Loader_dModules.f_ExportRef_refParent = dtb__198 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__196; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__197; Loader_dModules.f_ExportEntry_parent = dtb__198 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedTypeRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dPair.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match dtb__199 with
  | { B_dData_dPair.f_Pair_first = dtb__200; B_dData_dPair.f_Pair_second = dtb__201 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__200); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 394 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (match dtb__202 with
  | Frontend_dAst.C_Decl_DData (dtb__204, dtb__205, dtb__206, dtb__207, dtb__208, dtb__209, dtb__210, dtb__211, dtb__212) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__204) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__207)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__203))
  | Frontend_dAst.C_Decl_DRecord (dtb__213, dtb__214, dtb__215, dtb__216, dtb__217, dtb__218, dtb__219, dtb__220) -> (if (dtb__213 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__213) (B_dData_dList.C_List__x58__x58_ (dtb__213, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__203)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__203))
  | Frontend_dAst.C_Decl_DTrait (dtb__221, dtb__222, dtb__223, dtb__224, dtb__225) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__221) ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_TraitMethod) -> ((Frontend_dAst.v_traitMethodName m) = mc1))) dtb__224)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__203))
  | _ -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__203)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef2 = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingValue modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (let e = (B_dData_dPair.v_secondOf p) in (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (match dtb__227 with
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__226).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__226).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 365 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__230); Loader_dModules.f_ExportRef_refParent = "" }))))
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
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 520 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> (if ((Frontend_dAst.v_importName dtb__233) = mc1) then true else ((v_hasImportOf dtb__234) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> (match dtb__235 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__237, dtb__238, dtb__239) -> (if (if ((v_hasImportOf mc0) dtb__237) then true else ((v_hasImportOf mc2) dtb__237)) then (((v_namespaceImportsGo mc0) dtb__236) mc2) else (((v_namespaceImportsGo mc0) dtb__236) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__237; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__238; Frontend_dAst.f_Import_importRef = dtb__239 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__236) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 122 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 532 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> (match dtb__241 with
  | B_dData_dList.C_List_Nil -> dtb__240
  | _ -> (String.concat "" [dtb__240; ", "; (v_joinCommaNames dtb__241)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 525 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__242, dtb__243) -> (match dtb__243 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__242))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 418 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportBare = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__244; B_dData_dPair.f_Pair_second = dtb__245 } -> (match dtb__244 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_ownOrImportedTypeRef modules) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_ownOrImportedValueRef modules) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (Base_dDiag.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (if (((((v_typeRefDominates modules) decls) prefix) tr) vr) then (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__244) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((((((v_exportSelective modules) prefix) m) dtb__245) name) sp))))
)
  | _ -> failwith "DT: impossible branch"
))

# 470 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTypeAll = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dPair.f_Pair_first = dtb__249; B_dData_dPair.f_Pair_second = dtb__250 } -> (match dtb__249 with
  | B_dData_dList.C_List_Nil -> (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (Base_dDiag.C_Check_OkC (dtb__251))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dPair.t_Pair) -> (let m = (B_dData_dPair.v_firstOf p) in (let tgt = ((B_dData_dPair.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__249) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportType es) dtb__250) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__250; Loader_dModules.f_ExportEntry_target = (dtb__252).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__252).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dRn.v_rnAt2 sp) (Base_dDiagnostics_dRn.C_RnErr_TypeNotExported (dtb__250, m))) dtb__250) m)
  | _ -> failwith "DT: impossible branch"
))))))
)
  | _ -> failwith "DT: impossible branch"
))

# 557 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 561 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (if (if ((dtb__253).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__253).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__254) else (B_dData_dList.C_List__x58__x58_ (dtb__253, ((v_filterExportMembers mc0) dtb__254))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportItemEntries = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__255, dtb__256) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__255) (Frontend_dAst.v_nodeRefSpan dtb__256))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__257, dtb__258, dtb__259) -> ((Base_dCommon.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__257) (Frontend_dAst.v_nodeRefSpan dtb__259))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((v_filterExportMembers dtb__258) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__260, dtb__261) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__260) (Frontend_dAst.v_nodeRefSpan dtb__261))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__262, dtb__263, dtb__264) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__262)) (fun (m : string) -> (match dtb__263 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOf mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> (if (dtb__265 = dtb__262) then (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__262) m), B_dData_dList.C_List_Nil)))) else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__262) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__265) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__266, dtb__267) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__266)) (fun (m : string) -> ((Loader_dModules.v_exportsOf mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 572 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 575 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__268, dtb__269) -> (let key = (v_exportEntryKey dtb__268) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (((v_dedupeByFullKey dtb__269) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__269) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__268, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 593 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__271, dtb__272) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__271)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__272)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es)))))
))

# 600 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (match dtb__273 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__274; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__275; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__276; Frontend_dAst.f_ModDecl_modDeclExports = dtb__277; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__278; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__279; Frontend_dAst.f_ModDecl_modDeclRef = dtb__280 } -> (if (dtb__274 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__280)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__274))) dtb__274))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 608 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (match (dtb__281).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (B_dData_dList.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__281)), ((v_opaqueNamesOf mc0) dtb__282)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__282)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (B_dData_dList.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__281))), ((v_opaqueNamesOf mc0) dtb__282)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 619 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 629 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 633 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 651 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 655 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__285, dtb__286, dtb__287) -> (match dtb__286 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__288) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__285, dtb__288, (Frontend_dAst.v_detachedNodeRef dtb__287)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__285, (Frontend_dAst.v_detachedNodeRef dtb__287)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__285, (Frontend_dAst.v_detachedNodeRef dtb__287)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__289, dtb__290) -> (Frontend_dAst.C_ExportItem_XBare (dtb__289, (Frontend_dAst.v_detachedNodeRef dtb__290)))
  | _ -> failwith "DT: impossible branch"
))

# 637 "Vuna/Compiler/Loader/Flatten.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (extraExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (extraReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (match dtb__291 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__292; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__293; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__294; Frontend_dAst.f_ModDecl_modDeclExports = dtb__295; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__296; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__297; Frontend_dAst.f_ModDecl_modDeclRef = dtb__298 } -> (if dtb__293 then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__298)) (Base_dDiagnostics_dRn.C_RnErr_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__299) -> (match dtb__299 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__300; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__301; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__302; Frontend_dAst.f_ModDecl_modDeclExports = dtb__303; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__304; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__305; Frontend_dAst.f_ModDecl_modDeclRef = dtb__306 } -> (if dtb__301 then (((((v_explicitExports modules) prefix) decls) imports) dtb__302) else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 661 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 681 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__307, dtb__308) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__307) = mc1) then (dtb__307).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__308) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 694 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> (match dtb__310 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 686 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u564 : string) (dtb_u_u567 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u568 : string) -> (Obj.repr ((fun (dtb_u_u573 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u576 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u564) dtb_u_u567) "Prelude") dtb_u_u568) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u573) in (let dtb_u_u577 = (B_dData_dPair.v_firstOf dtb_u_u576) in (let dtb_u_u579 = ((v_implicitPreludeDeps dtb_u_u568) ((B_dData_dList.v_filter (fun (dtb_u_u581 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u581))) <> dtb_u_u568))) dtb_u_u577)) in dtb_u_u579)))))))

# 686 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u576 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u577 = (B_dData_dPair.v_firstOf dtb_u_u576) in (let dtb_u_u579 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u581 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dPair.t_Pair) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dPair.v_secondOf (Obj.magic dtb_u_u581))) <> importerPkg))) dtb_u_u577)) in dtb_u_u579))))

# 670 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u582 : string) (dtb_u_u585 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u586 : string) (dtb_u_u587 : string) (dtb_u_u588 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u585) dtb_u_u586)) then (let dtb_u_u590 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u591 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u590)))) else (if (dtb_u_u587 = "Prelude") then (let dtb_u_u593 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u594 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u593)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u588)) then (let dtb_u_u596 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u597 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u596)))) else (((v_implicitPreludeFrom dtb_u_u582) dtb_u_u585) dtb_u_u586)))))

# 670 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u590 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u590) else (if (currentName = "Prelude") then (let dtb_u_u593 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u593) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u596 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u596) else ((Obj.magic (((v_implicitPreludeFrom nFs) roots) importerPkg)) _u_ueffTok)))))

# 704 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 708 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 713 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 739 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__313, ((v_nsTakeLocal (mc0 - 1)) dtb__314))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u607 : string) (dtb_u_u610 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u611 : string) (dtb_u_u612 : string B_dData_dList.t_List) (dtb_u_u613 : int) -> (if (dtb_u_u613 < 1) then (let dtb_u_u615 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u616 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u615)))) else (Obj.repr ((fun (dtb_u_u621 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u624 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u607) dtb_u_u610) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u613) dtb_u_u612))) dtb_u_u611) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u621) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u624)) then (let dtb_u_u626 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u613) dtb_u_u612)); B_dData_dPair.f_Pair_second = dtb_u_u613 })) in dtb_u_u626) else ((Obj.magic (((((v_pathPrefixOf dtb_u_u607) dtb_u_u610) dtb_u_u611) dtb_u_u612) (dtb_u_u613 - 1))) dtb_u_u621))))))))
# 730 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u615 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u615) else (let dtb_u_u624 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dPair.v_firstOf dtb_u_u624)) then (let dtb_u_u626 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dPair.f_Pair_second = n })) in dtb_u_u626) else ((Obj.magic (((((v_pathPrefixOf nFs) roots) importerPkg) segs) (n - 1))) _u_ueffTok)))))

# 743 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__317, dtb__318) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__317, dtb__318)) else ((v_nsDropLocal (mc0 - 1)) dtb__318))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u632 : string) (dtb_u_u635 : int) (dtb_u_u636 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u637 : string) (dtb_u_u638 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u639 : string B_dData_dList.t_List) (dtb_u_u640 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u635 <= 0) then (let dtb_u_u642 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u643 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u642)))) else (match dtb_u_u640 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u645 = (Base_dDiag.C_Check_OkC (dtb_u_u638)) in (Obj.repr ((fun (dtb_u_u646 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u645))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u647, dtb_u_u648) -> (Obj.repr ((fun (dtb_u_u653 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u656 = ((((((((v_loadModule_u_udirect dtb_u_u632) (dtb_u_u635 - 1)) dtb_u_u636) dtb_u_u637) dtb_u_u638) dtb_u_u639) dtb_u_u647) dtb_u_u653) in (match dtb_u_u656 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u657) -> (let dtb_u_u659 = (Base_dDiag.C_Check_ErrC (dtb_u_u657)) in dtb_u_u659)
  | Base_dDiag.C_Check_OkC (dtb_u_u661) -> ((Obj.magic (((((((v_loadAll dtb_u_u632) (dtb_u_u635 - 1)) dtb_u_u636) dtb_u_u637) dtb_u_u661) dtb_u_u639) dtb_u_u648)) dtb_u_u653)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 747 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u662 : string) (dtb_u_u665 : int) (dtb_u_u666 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u667 : string) (dtb_u_u668 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u669 : string B_dData_dList.t_List) (dtb_u_u670 : Frontend_dAst.t_Import) -> (let dtb_u_u671 = (Frontend_dAst.v_importName dtb_u_u670) in (if (dtb_u_u665 <= 0) then (let dtb_u_u673 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u674 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u673)))) else (match ((Loader_dModules.v_findModule dtb_u_u668) dtb_u_u671) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u675) -> (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u666) dtb_u_u667) dtb_u_u675) then (let dtb_u_u677 = (Base_dDiag.C_Check_OkC (dtb_u_u668)) in (Obj.repr ((fun (dtb_u_u678 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u677)))) else (let dtb_u_u680 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u670)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u671, (Loader_dModules.v_modulePackageOf dtb_u_u675)))) dtb_u_u671) (Loader_dModules.v_modulePackageOf dtb_u_u675))) in (Obj.repr ((fun (dtb_u_u681 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u680)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u671) dtb_u_u669) then (let dtb_u_u683 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u670)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u671) dtb_u_u669)))) ((v_showCycle dtb_u_u671) dtb_u_u669))) in (Obj.repr ((fun (dtb_u_u684 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u683)))) else (if (Loader_dModules.v_validModuleName dtb_u_u671) then (Obj.repr ((fun (dtb_u_u689 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u692 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u662) dtb_u_u666) dtb_u_u671) dtb_u_u667) (Frontend_dAst.v_importSpan dtb_u_u670)) dtb_u_u689) in (match dtb_u_u692 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u693) -> (match (dtb_u_u670).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u695 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u695)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u697) -> (let dtb_u_u705 = ((((((v_pathPrefixOf_u_udirect dtb_u_u662) dtb_u_u666) dtb_u_u667) (Base_dSource.v_splitOnDot dtb_u_u671)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u671)) - 1)) dtb_u_u689) in (let dtb_u_u706 = dtb_u_u705 in (match dtb_u_u706 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u707) -> (match dtb_u_u707 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u708; B_dData_dPair.f_Pair_second = dtb_u_u709 } -> (let dtb_u_u717 = ((((((((v_loadModule_u_udirect dtb_u_u662) (dtb_u_u665 - 1)) dtb_u_u666) dtb_u_u667) dtb_u_u668) dtb_u_u669) { Frontend_dAst.f_Import_importName = dtb_u_u708; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u670)) }) dtb_u_u689) in (match dtb_u_u717 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u718) -> (let dtb_u_u720 = (Base_dDiag.C_Check_ErrC (dtb_u_u718)) in dtb_u_u720)
  | Base_dDiag.C_Check_OkC (dtb_u_u722) -> (match ((Loader_dModules.v_findModule dtb_u_u722) dtb_u_u708) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u724 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u724)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u726) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u722) dtb_u_u708) ((v_nsDropLocal dtb_u_u709) (Base_dSource.v_splitOnDot dtb_u_u671))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u728 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u728)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u730) -> ((Obj.magic (((((((v_loadModule dtb_u_u662) (dtb_u_u665 - 1)) dtb_u_u666) dtb_u_u667) dtb_u_u722) dtb_u_u669) { Frontend_dAst.f_Import_importName = dtb_u_u730; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u670)) })) dtb_u_u689)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u732 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u732)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u734) -> (let dtb_u_u735 = (B_dData_dPair.v_firstOf dtb_u_u734) in (let dtb_u_u736 = (B_dData_dPair.v_secondOf dtb_u_u734) in (let dtb_u_u737 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u671)) else 0) in (let dtb_u_u745 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u662) dtb_u_u735) dtb_u_u689) in (let dtb_u_u753 = ((((v_parseFileWithPath_u_udirect dtb_u_u662) dtb_u_u735) dtb_u_u745) dtb_u_u689) in (match dtb_u_u753 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u754) -> (let dtb_u_u756 = (Base_dDiag.C_Check_ErrC (dtb_u_u754)) in dtb_u_u756)
  | Base_dDiag.C_Check_OkC (dtb_u_u758) -> (let dtb_u_u759 = (B_dData_dPair.v_firstOf dtb_u_u758) in (let dtb_u_u760 = (B_dData_dPair.v_secondOf dtb_u_u758) in (let dtb_u_u761 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u762 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u763 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u764 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u765 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u766 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u767 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u768 = ((v_namespaceImportsOf dtb_u_u762) dtb_u_u766) in (match ((v_validateModuleHeader dtb_u_u671) dtb_u_u761) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u769) -> (let dtb_u_u771 = (Base_dDiag.C_Check_ErrC (dtb_u_u769)) in dtb_u_u771)
  | Base_dDiag.C_Check_OkC (dtb_u_u773) -> (match ((Loader_dModules.v_validateImports dtb_u_u671) dtb_u_u768) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u774) -> (let dtb_u_u776 = (Base_dDiag.C_Check_ErrC (dtb_u_u774)) in dtb_u_u776)
  | Base_dDiag.C_Check_OkC (dtb_u_u778) -> (let dtb_u_u786 = ((((((v_implicitPrelude_u_udirect dtb_u_u662) dtb_u_u666) (Frontend_dPackages_dPkg.v_rootName dtb_u_u736)) dtb_u_u671) dtb_u_u768) dtb_u_u689) in (match dtb_u_u786 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u787) -> (let dtb_u_u789 = (Base_dDiag.C_Check_ErrC (dtb_u_u787)) in dtb_u_u789)
  | Base_dDiag.C_Check_OkC (dtb_u_u791) -> (let dtb_u_u799 = ((((((((v_loadAll_u_udirect dtb_u_u662) (dtb_u_u665 - 1)) dtb_u_u666) (Frontend_dPackages_dPkg.v_rootName dtb_u_u736)) dtb_u_u668) (B_dData_dList.C_List__x58__x58_ (dtb_u_u671, dtb_u_u669))) ((B_dData_dList.v_append dtb_u_u768) dtb_u_u791)) dtb_u_u689) in (match dtb_u_u799 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u800) -> (let dtb_u_u802 = (Base_dDiag.C_Check_ErrC (dtb_u_u800)) in dtb_u_u802)
  | Base_dDiag.C_Check_OkC (dtb_u_u804) -> (let dtb_u_u805 = ((Loader_dModules.v_normalizeImports dtb_u_u804) dtb_u_u768) in (match (v_withSelectors dtb_u_u764) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u806) -> (let dtb_u_u808 = (Base_dDiag.C_Check_ErrC (dtb_u_u806)) in dtb_u_u808)
  | Base_dDiag.C_Check_OkC (dtb_u_u810) -> (match (((((((v_computeExports dtb_u_u804) dtb_u_u671) dtb_u_u761) dtb_u_u805) dtb_u_u764) dtb_u_u765) dtb_u_u766) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u811) -> (let dtb_u_u813 = (Base_dDiag.C_Check_ErrC (dtb_u_u811)) in dtb_u_u813)
  | Base_dDiag.C_Check_OkC (dtb_u_u815) -> (let dtb_u_u816 = dtb_u_u763 in (let dtb_u_u818 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u671; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u736); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u805; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u791; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u810; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u815; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u816; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u805) dtb_u_u761)) ((Loader_dModules.v_reexportedImportNames dtb_u_u805) dtb_u_u766)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u671) dtb_u_u767); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u815); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u760 }, dtb_u_u804)))) in dtb_u_u818))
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
))))) else (let dtb_u_u821 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u670)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u671))) dtb_u_u671)) in (Obj.repr ((fun (dtb_u_u822 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u821))))))
  | _ -> failwith "DT: impossible branch"
))))
# 716 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u642 = (Base_dDiag.v_icFuel "loader") in dtb_u_u642) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u645 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u645)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u647, dtb_u_u648) -> (let dtb_u_u656 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) dtb_u_u647) _u_ueffTok) in (match dtb_u_u656 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u657) -> (let dtb_u_u659 = (Base_dDiag.C_Check_ErrC (dtb_u_u657)) in dtb_u_u659)
  | Base_dDiag.C_Check_OkC (dtb_u_u661) -> ((Obj.magic (((((((v_loadAll nFs) (fuel - 1)) roots) importerPkg) dtb_u_u661) stack) dtb_u_u648)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 747 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u671 = (Frontend_dAst.v_importName imp) in (if (fuel <= 0) then (let dtb_u_u673 = (Base_dDiag.v_icFuel "loader") in dtb_u_u673) else (match ((Loader_dModules.v_findModule modules) dtb_u_u671) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u675) -> (if (((Loader_dModules.v_moduleVisibleTo roots) importerPkg) dtb_u_u675) then (let dtb_u_u677 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u677) else (let dtb_u_u680 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u671, (Loader_dModules.v_modulePackageOf dtb_u_u675)))) dtb_u_u671) (Loader_dModules.v_modulePackageOf dtb_u_u675))) in dtb_u_u680))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u671) stack) then (let dtb_u_u683 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u671) stack)))) ((v_showCycle dtb_u_u671) stack))) in dtb_u_u683) else (if (Loader_dModules.v_validModuleName dtb_u_u671) then (let dtb_u_u692 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) roots) dtb_u_u671) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u692 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u693) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u695 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u695)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u697) -> (let dtb_u_u705 = ((((((v_pathPrefixOf_u_udirect nFs) roots) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u671)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u671)) - 1)) _u_ueffTok) in (let dtb_u_u706 = dtb_u_u705 in (match dtb_u_u706 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u707) -> (match dtb_u_u707 with
  | { B_dData_dPair.f_Pair_first = dtb_u_u708; B_dData_dPair.f_Pair_second = dtb_u_u709 } -> (let dtb_u_u717 = ((((((((v_loadModule_u_udirect nFs) (fuel - 1)) roots) importerPkg) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u708; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u717 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u718) -> (let dtb_u_u720 = (Base_dDiag.C_Check_ErrC (dtb_u_u718)) in dtb_u_u720)
  | Base_dDiag.C_Check_OkC (dtb_u_u722) -> (match ((Loader_dModules.v_findModule dtb_u_u722) dtb_u_u708) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u724 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u724)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u726) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u722) dtb_u_u708) ((v_nsDropLocal dtb_u_u709) (Base_dSource.v_splitOnDot dtb_u_u671))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u728 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u728)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u730) -> ((Obj.magic (((((((v_loadModule nFs) (fuel - 1)) roots) importerPkg) dtb_u_u722) stack) { Frontend_dAst.f_Import_importName = dtb_u_u730; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) })) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u732 = (Base_dDiag.C_Check_ErrC (dtb_u_u693)) in dtb_u_u732)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u734) -> (let dtb_u_u735 = (B_dData_dPair.v_firstOf dtb_u_u734) in (let dtb_u_u736 = (B_dData_dPair.v_secondOf dtb_u_u734) in (let dtb_u_u737 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u671)) else 0) in (let dtb_u_u745 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u735) _u_ueffTok) in (let dtb_u_u753 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u735) dtb_u_u745) _u_ueffTok) in (match dtb_u_u753 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u754) -> (let dtb_u_u756 = (Base_dDiag.C_Check_ErrC (dtb_u_u754)) in dtb_u_u756)
  | Base_dDiag.C_Check_OkC (dtb_u_u758) -> (let dtb_u_u759 = (B_dData_dPair.v_firstOf dtb_u_u758) in (let dtb_u_u760 = (B_dData_dPair.v_secondOf dtb_u_u758) in (let dtb_u_u761 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u762 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u763 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u764 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u765 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u766 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u767 = (dtb_u_u759).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u768 = ((v_namespaceImportsOf dtb_u_u762) dtb_u_u766) in (match ((v_validateModuleHeader dtb_u_u671) dtb_u_u761) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u769) -> (let dtb_u_u771 = (Base_dDiag.C_Check_ErrC (dtb_u_u769)) in dtb_u_u771)
  | Base_dDiag.C_Check_OkC (dtb_u_u773) -> (match ((Loader_dModules.v_validateImports dtb_u_u671) dtb_u_u768) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u774) -> (let dtb_u_u776 = (Base_dDiag.C_Check_ErrC (dtb_u_u774)) in dtb_u_u776)
  | Base_dDiag.C_Check_OkC (dtb_u_u778) -> (let dtb_u_u786 = ((((((v_implicitPrelude_u_udirect nFs) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u736)) dtb_u_u671) dtb_u_u768) _u_ueffTok) in (match dtb_u_u786 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u787) -> (let dtb_u_u789 = (Base_dDiag.C_Check_ErrC (dtb_u_u787)) in dtb_u_u789)
  | Base_dDiag.C_Check_OkC (dtb_u_u791) -> (let dtb_u_u799 = ((((((((v_loadAll_u_udirect nFs) (fuel - 1)) roots) (Frontend_dPackages_dPkg.v_rootName dtb_u_u736)) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u671, stack))) ((B_dData_dList.v_append dtb_u_u768) dtb_u_u791)) _u_ueffTok) in (match dtb_u_u799 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u800) -> (let dtb_u_u802 = (Base_dDiag.C_Check_ErrC (dtb_u_u800)) in dtb_u_u802)
  | Base_dDiag.C_Check_OkC (dtb_u_u804) -> (let dtb_u_u805 = ((Loader_dModules.v_normalizeImports dtb_u_u804) dtb_u_u768) in (match (v_withSelectors dtb_u_u764) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u806) -> (let dtb_u_u808 = (Base_dDiag.C_Check_ErrC (dtb_u_u806)) in dtb_u_u808)
  | Base_dDiag.C_Check_OkC (dtb_u_u810) -> (match (((((((v_computeExports dtb_u_u804) dtb_u_u671) dtb_u_u761) dtb_u_u805) dtb_u_u764) dtb_u_u765) dtb_u_u766) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u811) -> (let dtb_u_u813 = (Base_dDiag.C_Check_ErrC (dtb_u_u811)) in dtb_u_u813)
  | Base_dDiag.C_Check_OkC (dtb_u_u815) -> (let dtb_u_u816 = dtb_u_u763 in (let dtb_u_u818 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u671; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u736); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u805; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u791; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u810; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u815; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u816; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u805) dtb_u_u761)) ((Loader_dModules.v_reexportedImportNames dtb_u_u805) dtb_u_u766)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u671) dtb_u_u767); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u815); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u760 }, dtb_u_u804)))) in dtb_u_u818))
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
)) else (let dtb_u_u821 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u671))) dtb_u_u671)) in dtb_u_u821)))
  | _ -> failwith "DT: impossible branch"
))))

# 846 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (acc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 858 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (dtb_u_u828 : string) (dtb_u_u831 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u832 : string) (dtb_u_u833 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u838 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u841 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u828) dtb_u_u832) dtb_u_u838) in (if dtb_u_u841 then (let dtb_u_u849 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u828) dtb_u_u832) dtb_u_u838) in (let dtb_u_u857 = ((((v_parseFileWithPath_u_udirect dtb_u_u828) dtb_u_u832) dtb_u_u849) dtb_u_u838) in (match dtb_u_u857 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u858) -> (let dtb_u_u860 = (Base_dDiag.C_Check_ErrC (dtb_u_u858)) in dtb_u_u860)
  | Base_dDiag.C_Check_OkC (dtb_u_u862) -> (let dtb_u_u863 = (B_dData_dPair.v_firstOf dtb_u_u862) in (let dtb_u_u864 = (B_dData_dPair.v_secondOf dtb_u_u862) in (let dtb_u_u865 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u866 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u867 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u868 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u869 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u870 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u871 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u872 = dtb_u_u865 in (match dtb_u_u872 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u866) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u873) -> (let dtb_u_u875 = (Base_dDiag.C_Check_ErrC (dtb_u_u873)) in dtb_u_u875)
  | Base_dDiag.C_Check_OkC (dtb_u_u877) -> (let dtb_u_u885 = ((((((v_implicitPrelude_u_udirect dtb_u_u828) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u831)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u831)) "") dtb_u_u866) dtb_u_u838) in (match dtb_u_u885 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u886) -> (let dtb_u_u888 = (Base_dDiag.C_Check_ErrC (dtb_u_u886)) in dtb_u_u888)
  | Base_dDiag.C_Check_OkC (dtb_u_u890) -> (let dtb_u_u898 = ((((((((v_loadAll_u_udirect dtb_u_u828) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u831)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u831)) dtb_u_u833) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u866) dtb_u_u890)) dtb_u_u838) in (let dtb_u_u900 = (match dtb_u_u898 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u902) -> (Base_dDiag.C_Check_ErrC (dtb_u_u902))
  | Base_dDiag.C_Check_OkC (dtb_u_u903) -> (let dtb_u_u904 = ((Loader_dModules.v_normalizeImports dtb_u_u903) dtb_u_u866) in (match (v_withSelectors dtb_u_u868) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u905) -> (Base_dDiag.C_Check_ErrC (dtb_u_u905))
  | Base_dDiag.C_Check_OkC (dtb_u_u906) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u831)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u906; Loader_dModules.f_Project_projectEntryImports = dtb_u_u904; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u890; Loader_dModules.f_Project_projectModules = dtb_u_u903; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u831); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u867; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u831)) dtb_u_u832); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u864 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u900))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u907) -> (match dtb_u_u907 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u908; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u909; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u910; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u911; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u912; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u913; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u914 } -> (let dtb_u_u916 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u914))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u832))) dtb_u_u832)) in dtb_u_u916)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u919 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u832))) dtb_u_u832) in dtb_u_u919)))))))

# 858 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u841 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u841 then (let dtb_u_u849 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u857 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u849) _u_ueffTok) in (match dtb_u_u857 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u858) -> (let dtb_u_u860 = (Base_dDiag.C_Check_ErrC (dtb_u_u858)) in dtb_u_u860)
  | Base_dDiag.C_Check_OkC (dtb_u_u862) -> (let dtb_u_u863 = (B_dData_dPair.v_firstOf dtb_u_u862) in (let dtb_u_u864 = (B_dData_dPair.v_secondOf dtb_u_u862) in (let dtb_u_u865 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u866 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u867 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u868 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u869 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u870 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u871 = (dtb_u_u863).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u872 = dtb_u_u865 in (match dtb_u_u872 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u866) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u873) -> (let dtb_u_u875 = (Base_dDiag.C_Check_ErrC (dtb_u_u873)) in dtb_u_u875)
  | Base_dDiag.C_Check_OkC (dtb_u_u877) -> (let dtb_u_u885 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u866) _u_ueffTok) in (match dtb_u_u885 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u886) -> (let dtb_u_u888 = (Base_dDiag.C_Check_ErrC (dtb_u_u886)) in dtb_u_u888)
  | Base_dDiag.C_Check_OkC (dtb_u_u890) -> (let dtb_u_u898 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u866) dtb_u_u890)) _u_ueffTok) in (let dtb_u_u900 = (match dtb_u_u898 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u902) -> (Base_dDiag.C_Check_ErrC (dtb_u_u902))
  | Base_dDiag.C_Check_OkC (dtb_u_u903) -> (let dtb_u_u904 = ((Loader_dModules.v_normalizeImports dtb_u_u903) dtb_u_u866) in (match (v_withSelectors dtb_u_u868) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u905) -> (Base_dDiag.C_Check_ErrC (dtb_u_u905))
  | Base_dDiag.C_Check_OkC (dtb_u_u906) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u906; Loader_dModules.f_Project_projectEntryImports = dtb_u_u904; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u890; Loader_dModules.f_Project_projectModules = dtb_u_u903; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u867; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u864 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u900))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u907) -> (match dtb_u_u907 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u908; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u909; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u910; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u911; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u912; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u913; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u914 } -> (let dtb_u_u916 = ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb_u_u914))) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)) in dtb_u_u916)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u919 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u919))))

# 841 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 841 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 909 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u926 : string) (dtb_u_u929 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u930 : string B_dData_dList.t_List) (dtb_u_u931 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u932 = ((B_dData_dList.v_map (fun (dtb_u_u946 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u946; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u930) in (Obj.repr ((fun (dtb_u_u937 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u940 = ((((((((v_loadAll_u_udirect dtb_u_u926) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u929)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u929)) dtb_u_u931) B_dData_dList.C_List_Nil) dtb_u_u932) dtb_u_u937) in (let dtb_u_u942 = (match dtb_u_u940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u944) -> (Base_dDiag.C_Check_ErrC (dtb_u_u944))
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u929)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u945; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u929); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u929); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u942)))))))

# 909 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u932 = ((B_dData_dList.v_map (fun (dtb_u_u946 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u946; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u940 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) dtb_u_u932) _u_ueffTok) in (let dtb_u_u942 = (match dtb_u_u940 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u944) -> (Base_dDiag.C_Check_ErrC (dtb_u_u944))
  | Base_dDiag.C_Check_OkC (dtb_u_u945) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u945; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u942))))

# 906 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 906 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 928 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u952 : string) (dtb_u_u955 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u956 : string) (dtb_u_u957 : string) (dtb_u_u958 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u963 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u966 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u952) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u956) dtb_u_u957) dtb_u_u963) in (match dtb_u_u966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u967) -> (let dtb_u_u969 = (Base_dDiag.C_Check_ErrC (dtb_u_u967)) in dtb_u_u969)
  | Base_dDiag.C_Check_OkC (dtb_u_u971) -> (let dtb_u_u972 = (B_dData_dPair.v_firstOf dtb_u_u971) in (let dtb_u_u973 = (B_dData_dPair.v_secondOf dtb_u_u971) in (let dtb_u_u974 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u975 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u976 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u977 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u978 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u979 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u980 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u981 = dtb_u_u974 in (match dtb_u_u981 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u975) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u982) -> (let dtb_u_u984 = (Base_dDiag.C_Check_ErrC (dtb_u_u982)) in dtb_u_u984)
  | Base_dDiag.C_Check_OkC (dtb_u_u986) -> (let dtb_u_u994 = ((((((v_implicitPrelude_u_udirect dtb_u_u952) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u955)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u955)) "") dtb_u_u975) dtb_u_u963) in (match dtb_u_u994 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u995) -> (let dtb_u_u997 = (Base_dDiag.C_Check_ErrC (dtb_u_u995)) in dtb_u_u997)
  | Base_dDiag.C_Check_OkC (dtb_u_u999) -> (let dtb_u_u1007 = ((((((((v_loadAll_u_udirect dtb_u_u952) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u955)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u955)) dtb_u_u958) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u975) dtb_u_u999)) dtb_u_u963) in (let dtb_u_u1009 = (match dtb_u_u1007 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1011) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1011))
  | Base_dDiag.C_Check_OkC (dtb_u_u1012) -> (let dtb_u_u1013 = ((Loader_dModules.v_normalizeImports dtb_u_u1012) dtb_u_u975) in (match (v_withSelectors dtb_u_u977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1014) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1014))
  | Base_dDiag.C_Check_OkC (dtb_u_u1015) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u955)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1015; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1013; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u999; Loader_dModules.f_Project_projectModules = dtb_u_u1012; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u955); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u976; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u955)) dtb_u_u956); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u973 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1009))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1016) -> (match dtb_u_u1016 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1017; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1018; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1019; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1020; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1021; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1022; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1023 } -> (let dtb_u_u1025 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u956))) dtb_u_u956) in dtb_u_u1025)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 928 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u966 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u966 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u967) -> (let dtb_u_u969 = (Base_dDiag.C_Check_ErrC (dtb_u_u967)) in dtb_u_u969)
  | Base_dDiag.C_Check_OkC (dtb_u_u971) -> (let dtb_u_u972 = (B_dData_dPair.v_firstOf dtb_u_u971) in (let dtb_u_u973 = (B_dData_dPair.v_secondOf dtb_u_u971) in (let dtb_u_u974 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u975 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u976 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u977 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u978 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u979 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u980 = (dtb_u_u972).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u981 = dtb_u_u974 in (match dtb_u_u981 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u975) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u982) -> (let dtb_u_u984 = (Base_dDiag.C_Check_ErrC (dtb_u_u982)) in dtb_u_u984)
  | Base_dDiag.C_Check_OkC (dtb_u_u986) -> (let dtb_u_u994 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u975) _u_ueffTok) in (match dtb_u_u994 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u995) -> (let dtb_u_u997 = (Base_dDiag.C_Check_ErrC (dtb_u_u995)) in dtb_u_u997)
  | Base_dDiag.C_Check_OkC (dtb_u_u999) -> (let dtb_u_u1007 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u975) dtb_u_u999)) _u_ueffTok) in (let dtb_u_u1009 = (match dtb_u_u1007 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1011) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1011))
  | Base_dDiag.C_Check_OkC (dtb_u_u1012) -> (let dtb_u_u1013 = ((Loader_dModules.v_normalizeImports dtb_u_u1012) dtb_u_u975) in (match (v_withSelectors dtb_u_u977) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1014) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1014))
  | Base_dDiag.C_Check_OkC (dtb_u_u1015) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1015; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1013; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u999; Loader_dModules.f_Project_projectModules = dtb_u_u1012; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u976; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryFacts = dtb_u_u973 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1009))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1016) -> (match dtb_u_u1016 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1017; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1018; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1019; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1020; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1021; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1022; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1023 } -> (let dtb_u_u1025 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label) in dtb_u_u1025)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 924 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 924 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 978 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1033 : string) (dtb_u_u1036 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1037 : string) (dtb_u_u1038 : string) (dtb_u_u1039 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1044 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1047 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1033) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1037) dtb_u_u1038) dtb_u_u1044) in (match dtb_u_u1047 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1048) -> (let dtb_u_u1050 = (Base_dDiag.C_Check_ErrC (dtb_u_u1048)) in dtb_u_u1050)
  | Base_dDiag.C_Check_OkC (dtb_u_u1052) -> (let dtb_u_u1053 = (B_dData_dPair.v_firstOf dtb_u_u1052) in (let dtb_u_u1054 = (B_dData_dPair.v_secondOf dtb_u_u1052) in (let dtb_u_u1055 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1056 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1057 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1058 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1059 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1060 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1061 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1062 = dtb_u_u1055 in (match dtb_u_u1062 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1063) -> (match dtb_u_u1063 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1064; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1065; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1066; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1067; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1068; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1069; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1070 } -> (let dtb_u_u1071 = ((v_namespaceImportsOf dtb_u_u1056) dtb_u_u1060) in (match ((Loader_dModules.v_validateImports dtb_u_u1064) dtb_u_u1071) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1072) -> (let dtb_u_u1074 = (Base_dDiag.C_Check_ErrC (dtb_u_u1072)) in dtb_u_u1074)
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (let dtb_u_u1084 = ((((((v_implicitPrelude_u_udirect dtb_u_u1033) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1036)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1036)) dtb_u_u1064) dtb_u_u1071) dtb_u_u1044) in (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1085) -> (let dtb_u_u1087 = (Base_dDiag.C_Check_ErrC (dtb_u_u1085)) in dtb_u_u1087)
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (let dtb_u_u1097 = ((((((((v_loadAll_u_udirect dtb_u_u1033) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1036)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1036)) dtb_u_u1039) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1071) dtb_u_u1089)) dtb_u_u1044) in (match dtb_u_u1097 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1098) -> (let dtb_u_u1100 = (Base_dDiag.C_Check_ErrC (dtb_u_u1098)) in dtb_u_u1100)
  | Base_dDiag.C_Check_OkC (dtb_u_u1102) -> (let dtb_u_u1103 = ((Loader_dModules.v_normalizeImports dtb_u_u1102) dtb_u_u1071) in (match (v_withSelectors dtb_u_u1058) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1104) -> (let dtb_u_u1106 = (Base_dDiag.C_Check_ErrC (dtb_u_u1104)) in dtb_u_u1106)
  | Base_dDiag.C_Check_OkC (dtb_u_u1108) -> (match (((((((v_computeExports dtb_u_u1102) dtb_u_u1064) dtb_u_u1055) dtb_u_u1103) dtb_u_u1058) dtb_u_u1059) dtb_u_u1060) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1109) -> (let dtb_u_u1111 = (Base_dDiag.C_Check_ErrC (dtb_u_u1109)) in dtb_u_u1111)
  | Base_dDiag.C_Check_OkC (dtb_u_u1113) -> (let dtb_u_u1114 = dtb_u_u1057 in (let dtb_u_u1116 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1036)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1103; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1089; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1064; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1036); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1103; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1089; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1108; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1113; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1114; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1103) ((B_dData_dList.v_append dtb_u_u1066) dtb_u_u1060)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1064) dtb_u_u1061); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1113); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1054 }, dtb_u_u1102)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1036); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1036); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1116))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded dtb_u_u1033) dtb_u_u1036) dtb_u_u1037) dtb_u_u1038) dtb_u_u1039)) dtb_u_u1044)
  | _ -> failwith "DT: impossible branch"
)))))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 978 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1047 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1047 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1048) -> (let dtb_u_u1050 = (Base_dDiag.C_Check_ErrC (dtb_u_u1048)) in dtb_u_u1050)
  | Base_dDiag.C_Check_OkC (dtb_u_u1052) -> (let dtb_u_u1053 = (B_dData_dPair.v_firstOf dtb_u_u1052) in (let dtb_u_u1054 = (B_dData_dPair.v_secondOf dtb_u_u1052) in (let dtb_u_u1055 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1056 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1057 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1058 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1059 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1060 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1061 = (dtb_u_u1053).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1062 = dtb_u_u1055 in (match dtb_u_u1062 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1063) -> (match dtb_u_u1063 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1064; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1065; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1066; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1067; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1068; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1069; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1070 } -> (let dtb_u_u1071 = ((v_namespaceImportsOf dtb_u_u1056) dtb_u_u1060) in (match ((Loader_dModules.v_validateImports dtb_u_u1064) dtb_u_u1071) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1072) -> (let dtb_u_u1074 = (Base_dDiag.C_Check_ErrC (dtb_u_u1072)) in dtb_u_u1074)
  | Base_dDiag.C_Check_OkC (dtb_u_u1076) -> (let dtb_u_u1084 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1064) dtb_u_u1071) _u_ueffTok) in (match dtb_u_u1084 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1085) -> (let dtb_u_u1087 = (Base_dDiag.C_Check_ErrC (dtb_u_u1085)) in dtb_u_u1087)
  | Base_dDiag.C_Check_OkC (dtb_u_u1089) -> (let dtb_u_u1097 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1071) dtb_u_u1089)) _u_ueffTok) in (match dtb_u_u1097 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1098) -> (let dtb_u_u1100 = (Base_dDiag.C_Check_ErrC (dtb_u_u1098)) in dtb_u_u1100)
  | Base_dDiag.C_Check_OkC (dtb_u_u1102) -> (let dtb_u_u1103 = ((Loader_dModules.v_normalizeImports dtb_u_u1102) dtb_u_u1071) in (match (v_withSelectors dtb_u_u1058) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1104) -> (let dtb_u_u1106 = (Base_dDiag.C_Check_ErrC (dtb_u_u1104)) in dtb_u_u1106)
  | Base_dDiag.C_Check_OkC (dtb_u_u1108) -> (match (((((((v_computeExports dtb_u_u1102) dtb_u_u1064) dtb_u_u1055) dtb_u_u1103) dtb_u_u1058) dtb_u_u1059) dtb_u_u1060) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1109) -> (let dtb_u_u1111 = (Base_dDiag.C_Check_ErrC (dtb_u_u1109)) in dtb_u_u1111)
  | Base_dDiag.C_Check_OkC (dtb_u_u1113) -> (let dtb_u_u1114 = dtb_u_u1057 in (let dtb_u_u1116 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1103; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1089; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1064; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1103; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1089; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1108; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1113; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1114; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1103) ((B_dData_dList.v_append dtb_u_u1066) dtb_u_u1060)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1064) dtb_u_u1061); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1113); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1054 }, dtb_u_u1102)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1116))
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

# 974 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 974 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1046 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1124 : string) (dtb_u_u1127 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1128 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1129 : string) (dtb_u_u1130 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1130 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1131; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1132; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1133; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1134; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1135; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1136; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1137 } -> (let dtb_u_u1138 = ((v_namespaceImportsOf dtb_u_u1132) dtb_u_u1136) in (let dtb_u_u1139 = (let dtb_u_u1173 = dtb_u_u1131 in (match dtb_u_u1173 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1174) -> (match dtb_u_u1174 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1175; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1176; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1177; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1178; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1179; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1180; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1181 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1175; B_dData_dPair.f_Pair_second = dtb_u_u1175 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = dtb_u_u1129; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1140 = (B_dData_dPair.v_firstOf dtb_u_u1139) in (let dtb_u_u1141 = (B_dData_dPair.v_secondOf dtb_u_u1139) in (match ((Loader_dModules.v_validateImports dtb_u_u1140) dtb_u_u1138) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1142) -> (let dtb_u_u1144 = (Base_dDiag.C_Check_ErrC (dtb_u_u1142)) in (Obj.repr ((fun (dtb_u_u1145 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1144))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> (Obj.repr ((fun (dtb_u_u1151 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1154 = ((((((v_implicitPrelude_u_udirect dtb_u_u1124) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1127)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1127)) dtb_u_u1141) dtb_u_u1138) dtb_u_u1151) in (match dtb_u_u1154 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1155) -> (let dtb_u_u1157 = (Base_dDiag.C_Check_ErrC (dtb_u_u1155)) in dtb_u_u1157)
  | Base_dDiag.C_Check_OkC (dtb_u_u1159) -> (let dtb_u_u1167 = ((((((((v_loadAll_u_udirect dtb_u_u1124) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots dtb_u_u1127)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1127)) dtb_u_u1128) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1138) dtb_u_u1159)) dtb_u_u1151) in (let dtb_u_u1169 = (match dtb_u_u1167 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1171) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1171))
  | Base_dDiag.C_Check_OkC (dtb_u_u1172) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1172; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1172) ((B_dData_dList.v_append dtb_u_u1138) dtb_u_u1159)) dtb_u_u1133) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1169))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1046 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1131; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1132; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1133; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1134; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1135; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1136; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1137 } -> (let dtb_u_u1138 = ((v_namespaceImportsOf dtb_u_u1132) dtb_u_u1136) in (let dtb_u_u1139 = (let dtb_u_u1173 = dtb_u_u1131 in (match dtb_u_u1173 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1174) -> (match dtb_u_u1174 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1175; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1176; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1177; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1178; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1179; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1180; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1181 } -> { B_dData_dPair.f_Pair_first = dtb_u_u1175; B_dData_dPair.f_Pair_second = dtb_u_u1175 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1140 = (B_dData_dPair.v_firstOf dtb_u_u1139) in (let dtb_u_u1141 = (B_dData_dPair.v_secondOf dtb_u_u1139) in (match ((Loader_dModules.v_validateImports dtb_u_u1140) dtb_u_u1138) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1142) -> (let dtb_u_u1144 = (Base_dDiag.C_Check_ErrC (dtb_u_u1142)) in dtb_u_u1144)
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> (let dtb_u_u1154 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1141) dtb_u_u1138) _u_ueffTok) in (match dtb_u_u1154 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1155) -> (let dtb_u_u1157 = (Base_dDiag.C_Check_ErrC (dtb_u_u1155)) in dtb_u_u1157)
  | Base_dDiag.C_Check_OkC (dtb_u_u1159) -> (let dtb_u_u1167 = ((((((((v_loadAll_u_udirect nFs) v_loaderFuel) (Frontend_dPackages_dPkg.v_contextRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1138) dtb_u_u1159)) _u_ueffTok) in (let dtb_u_u1169 = (match dtb_u_u1167 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1171) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1171))
  | Base_dDiag.C_Check_OkC (dtb_u_u1172) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb_u_u1172; B_dData_dPair.f_Pair_second = (((v_fixitiesVisibleFrom dtb_u_u1172) ((B_dData_dList.v_append dtb_u_u1138) dtb_u_u1159)) dtb_u_u1133) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1169))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1182 : string) (dtb_u_u1185 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1186 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1187 : string) (dtb_u_u1188 : string) -> (Obj.repr ((fun (dtb_u_u1193 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1196 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1182) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1187) dtb_u_u1188) dtb_u_u1193) in (match dtb_u_u1196 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> (let dtb_u_u1199 = (Base_dDiag.C_Check_ErrC (dtb_u_u1197)) in dtb_u_u1199)
  | Base_dDiag.C_Check_OkC (dtb_u_u1201) -> ((Obj.magic (((((v_fixitiesFromParsed dtb_u_u1182) dtb_u_u1185) dtb_u_u1186) dtb_u_u1187) (B_dData_dPair.v_firstOf dtb_u_u1201))) dtb_u_u1193)
  | _ -> failwith "DT: impossible branch"
))))))

# 1034 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1196 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1196 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1197) -> (let dtb_u_u1199 = (Base_dDiag.C_Check_ErrC (dtb_u_u1197)) in dtb_u_u1199)
  | Base_dDiag.C_Check_OkC (dtb_u_u1201) -> ((Obj.magic (((((v_fixitiesFromParsed nFs) ctx) modules0) label) (B_dData_dPair.v_firstOf dtb_u_u1201))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1074 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1202 : string) (dtb_u_u1205 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1206 : string) (dtb_u_u1207 : string) -> (Obj.repr ((fun (dtb_u_u1212 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1215 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1202) dtb_u_u1205) B_dData_dList.C_List_Nil) dtb_u_u1206) dtb_u_u1207) dtb_u_u1212) in (let dtb_u_u1217 = (match dtb_u_u1215 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1219) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1219))
  | Base_dDiag.C_Check_OkC (dtb_u_u1220) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1220)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1217))))))

# 1074 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1215 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1217 = (match dtb_u_u1215 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1219) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1219))
  | Base_dDiag.C_Check_OkC (dtb_u_u1220) -> (Base_dDiag.C_Check_OkC ((B_dData_dPair.v_secondOf dtb_u_u1220)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1217)))

# 1200 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__479, dtb__480) -> (B_dData_dList.C_List__x58__x58_ ((dtb__479).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__480)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1171 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1166 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (imp : Frontend_dAst.t_Import) -> ((v_importFixityOps modules) imp))) imports))

# 1215 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__481, dtb__482) -> (if (if (dtb__481 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__481)) then true else ((v_anyNameSuffixIn mc0) dtb__482))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1210 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__483, dtb__484) -> (if ((v_anyNameSuffixIn dtb__483) mc1) then true else ((v_anyOpDeclared dtb__484) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1235 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_traitMethodNames = (fun (mc0 : Frontend_dAst.t_TraitMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__485, dtb__486) -> (B_dData_dList.C_List__x58__x58_ ((dtb__485).Frontend_dAst.f_TraitMethod_traitMethodName, (v_traitMethodNames dtb__486)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1225 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__487, dtb__488, dtb__489, dtb__490) -> (B_dData_dList.C_List__x58__x58_ (dtb__487, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__491, dtb__492, dtb__493, dtb__494) -> (B_dData_dList.C_List__x58__x58_ (dtb__491, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__495, dtb__496, dtb__497) -> (B_dData_dList.C_List__x58__x58_ (dtb__495, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__498, dtb__499, dtb__500, dtb__501) -> (B_dData_dList.C_List__x58__x58_ (dtb__498, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__502, dtb__503, dtb__504, dtb__505) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DTrait (dtb__506, dtb__507, dtb__508, dtb__509, dtb__510) -> (B_dData_dList.C_List__x58__x58_ (dtb__506, (v_traitMethodNames dtb__509)))
  | Frontend_dAst.C_Decl_DRecord (dtb__511, dtb__512, dtb__513, dtb__514, dtb__515, dtb__516, dtb__517, dtb__518) -> (B_dData_dList.C_List__x58__x58_ (dtb__511, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__519, dtb__520, dtb__521, dtb__522, dtb__523, dtb__524, dtb__525, dtb__526, dtb__527) -> (B_dData_dList.C_List__x58__x58_ (dtb__519, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1221 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__528, dtb__529) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__528)) (v_definedNamesOf dtb__529))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1206 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1239 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__530, dtb__531) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__530) mc0) then true else ((v_anyNameIn mc0) dtb__531))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1196 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1251 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__532, dtb__533) -> (match dtb__532 with
  | Frontend_dAst.C_Decl_DInstance (dtb__534, dtb__535, dtb__536, dtb__537) -> true
  | _ -> (v_anyInstanceDecl dtb__533)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1245 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__538) -> (v_anyInstanceDecl (Loader_dModules.v_moduleDeclsOf dtb__538))
  | _ -> failwith "DT: impossible branch"
))

# 1259 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1186 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (B_dData_dVec.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, B_dData_dVec.C_Vec_Nil)))))

# 1271 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__539) -> (match dtb__539 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__540, dtb__541) -> (B_dData_dList.C_List__x58__x58_ (dtb__540, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__542) -> (B_dData_dList.C_List__x58__x58_ (dtb__542, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__543) -> (B_dData_dList.C_List__x58__x58_ (dtb__543, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__544, dtb__545) -> dtb__545
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1282 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1286 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__546, dtb__547) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__546) mc0) then true else ((v_anyTargetIn mc0) dtb__547))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1175 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__548, dtb__549) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf mc0) (Frontend_dAst.v_importName dtb__548))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__548)) mc4) then true else ((v_anyTargetIn mc1) ((B_dData_dList.v_map v_exportTargetOf) es))) then true else (((v_importProvidesUsedFixity mc2) mc0) dtb__548)) then true else (((v_importProvidesDeclaredFixity mc3) mc0) dtb__548)) then true else ((v_moduleDeclaresInstance mc0) dtb__548)) in ((Base_dCommon.v_bind ((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) dtb__549)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__548), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1296 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__550, dtb__551, dtb__552, dtb__553) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DTrait (dtb__554, dtb__555, dtb__556, dtb__557, dtb__558) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DFun (dtb__559, dtb__560, dtb__561, dtb__562) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DSig (dtb__563, dtb__564, dtb__565, dtb__566) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DExtern (dtb__567, dtb__568, dtb__569, dtb__570) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DAxiom (dtb__571, dtb__572, dtb__573) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__574, dtb__575, dtb__576, dtb__577, dtb__578, dtb__579, dtb__580, dtb__581) -> dtb__577
  | Frontend_dAst.C_Decl_DData (dtb__582, dtb__583, dtb__584, dtb__585, dtb__586, dtb__587, dtb__588, dtb__589, dtb__590) -> dtb__586
  | _ -> failwith "DT: impossible branch"
))

# 1306 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__591, dtb__592) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__593, dtb__594) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__595, dtb__596, dtb__597) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__598, dtb__599, dtb__600) -> (B_dData_dList.C_List__x58__x58_ (dtb__598, mc0))
  | Frontend_dAst.C_Expr_EField (dtb__601, dtb__602, dtb__603) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__604, dtb__605, dtb__606, dtb__607) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__608, dtb__609, dtb__610) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__611, dtb__612, dtb__613, dtb__614) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__615, dtb__616, dtb__617, dtb__618, dtb__619, dtb__620) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__621, dtb__622, dtb__623) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__624, dtb__625, dtb__626) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__627, dtb__628) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__629, dtb__630) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__631, dtb__632) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__633, dtb__634) -> (B_dData_dList.C_List__x58__x58_ (dtb__633, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1323 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__635, dtb__636, dtb__637) -> (B_dData_dList.C_List__x58__x58_ (dtb__635, mc0))
  | Frontend_dAst.C_Pat_PStr (dtb__638, dtb__639) -> mc0
  | Frontend_dAst.C_Pat_PInt (dtb__640, dtb__641) -> mc0
  | Frontend_dAst.C_Pat_PCon (dtb__642, dtb__643, dtb__644) -> (B_dData_dList.C_List__x58__x58_ (dtb__642, mc0))
  | Frontend_dAst.C_Pat_PWild (dtb__645) -> mc0
  | Frontend_dAst.C_Pat_PAs (dtb__646, dtb__647, dtb__648) -> mc0
  | Frontend_dAst.C_Pat_PVar (dtb__649, dtb__650) -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1293 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_append ((((Frontend_dAstWalk.v_foldDecl v_exprRefStep) v_patRefStep) B_dData_dList.C_List_Nil) d)) (v_declExtraNames d)))

# 1264 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_concatMap v_expandGlobalName) (v_declRefNames d)))

# 1137 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let sourceRefs = ((B_dData_dList.v_concatMap v_declRefNames) sourceDecls) in (let interpRef = (if ((B_dData_dList.v_memName "interp") sourceRefs) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_interpMethodName) sourceRefs)) in (let names0 = ((B_dData_dList.v_concatMap v_declGlobalNames) decls) in (let names = (if interpRef then names0 else ((B_dData_dList.v_filter (fun (n : string) -> (n <> Base_dIntrinsics.v_interpMethodName))) names0)) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (let sourceNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) fixitySet))) sourceRefs)) in ((((((v_unusedImportWarningsGo modules) nameSet) sourceNames) decls) reexports) imports)))))))))))))))

# 1123 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let modules2 = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf }, rest)) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWith release) modules2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf }; B_dData_dPair.f_Pair_second = warns })))))))))))

# 1109 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__651, dtb__652) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__651)) mc1) then ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__652)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__651, (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__651).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__651, dtb__652))) dtb__651))) (Loader_dModules.v_moduleDeclsOf dtb__651))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModuleGo mc0) dtb__651) dtb__652) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__651)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__652)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ ((B_dData_dPair.v_firstOf p), (B_dData_dPair.v_firstOf p2))); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append (B_dData_dPair.v_secondOf p)) (B_dData_dPair.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1098 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__653; Loader_dModules.f_Project_projectEntryImports = dtb__654; Loader_dModules.f_Project_projectImplicitImports = dtb__655; Loader_dModules.f_Project_projectModules = dtb__656; Loader_dModules.f_Project_projectEntryPkg = dtb__657; Loader_dModules.f_Project_projectEntryFixities = dtb__658; Loader_dModules.f_Project_projectEntryName = dtb__659; Loader_dModules.f_Project_projectEntryFacts = dtb__660 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__656) dtb__658) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__656) ((B_dData_dList.v_append dtb__654) dtb__655)) dtb__658) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__660) entryVisible)) dtb__653)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__659) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> (((((Loader_dResolve.v_resolveEntry mc0) dtb__656) dtb__657) ((B_dData_dList.v_append dtb__654) dtb__655)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings dtb__656) dtb__654) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__656)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dPair.t_Pair) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append entryWarns) (B_dData_dPair.v_secondOf p2)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = entryDecls; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_firstOf p2) } }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1086 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1090 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 1333 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefNames = (fun (p : Frontend_dAst.t_Pat) -> (((Frontend_dAstWalk.v_foldPat v_patRefStep) B_dData_dList.C_List_Nil) p))

# 1337 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefNames = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_exprRefStep) B_dData_dList.C_List_Nil) e))
