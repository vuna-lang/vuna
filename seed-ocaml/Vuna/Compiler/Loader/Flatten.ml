open Vuna_runtime
type t_RootSet = { f_RootSet_rootsLib : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsDep : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rootsEntry : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List; f_RootSet_rsEntryModule : string; f_RootSet_rsPackageName : string }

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

# 345 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_isRecordDecl = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (match dtb__222 with
  | Frontend_dAst.C_Decl_DRecord (dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (if (dtb__224 = mc0) then true else ((v_isRecordDecl mc0) dtb__223))
  | _ -> ((v_isRecordDecl mc0) dtb__223)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isRecordTarget = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (target : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot target)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (let m = (Base_dSource.v_joinDots dtb__231) in (if (m = prefix) then ((v_isRecordDecl dtb__232) decls) else (let nd_uscrut9 = ((Loader_dModules.v_findModule modules) m) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (match dtb__233 with
  | { Loader_dModules.f_Module_moduleNameOf = dtb__234; Loader_dModules.f_Module_modulePackageOf = dtb__235; Loader_dModules.f_Module_moduleImportsOf = dtb__236; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb__237; Loader_dModules.f_Module_moduleDeclsOf = dtb__238; Loader_dModules.f_Module_moduleExportsOf = dtb__239; Loader_dModules.f_Module_moduleFixitiesOf = dtb__240; Loader_dModules.f_Module_moduleReexportsOf = dtb__241; Loader_dModules.f_Module_moduleOpaqueOf = dtb__242; Loader_dModules.f_Module_moduleExportIndexOf = dtb__243; Loader_dModules.f_Module_moduleFixFactsOf = dtb__244; Loader_dModules.f_Module_moduleHasInstances = dtb__245 } -> ((v_isRecordDecl dtb__232) dtb__238)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 321 "Vuna/Compiler/Loader/Flatten.vuna"
let v_typeRefDominates = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc2 : string) (mc3 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) (mc4 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__246) -> (match dtb__246 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__247; Loader_dModules.f_ExportRef_refTarget = dtb__248; Loader_dModules.f_ExportRef_refParent = dtb__249 } -> (let nd_uscrut10 = mc4 in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__251; Loader_dModules.f_ExportRef_refTarget = dtb__252; Loader_dModules.f_ExportRef_refParent = dtb__253 } -> (if (if (if (dtb__247 = "type") then (dtb__251 = "ctor") else false) then (dtb__248 = dtb__252) else false) then ((((v_isRecordTarget mc0) mc1) mc2) dtb__248) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Loader/Flatten.vuna"
let v_refEntryList = (fun (mc0 : string) (mc1 : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__254) -> (match dtb__254 with
  | { Loader_dModules.f_ExportRef_refKind = dtb__255; Loader_dModules.f_ExportRef_refTarget = dtb__256; Loader_dModules.f_ExportRef_refParent = dtb__257 } -> (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = dtb__255; Loader_dModules.f_ExportEntry_public = mc0; Loader_dModules.f_ExportEntry_target = dtb__256; Loader_dModules.f_ExportEntry_parent = dtb__257 }, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 358 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedTypeRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = ((v_findOwnData name) decls) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = "" }))))))
)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (match dtb__258 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__259; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__260 } -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "type"; Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__259); Loader_dModules.f_ExportRef_refParent = "" }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 399 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_ownCtorEntriesNamed = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__261, dtb__262) -> (match dtb__261 with
  | Frontend_dAst.C_Decl_DData (dtb__263, dtb__264, dtb__265, dtb__266, dtb__267, dtb__268, dtb__269, dtb__270, dtb__271, dtb__272) -> ((B_dData_dList.v_append (((v_ownDataCtorEntries mc0) dtb__263) ((B_dData_dList.v_map Frontend_dAst.v_ctorName) ((B_dData_dList.v_filter (fun (c : Frontend_dAst.t_Ctor) -> ((Frontend_dAst.v_ctorName c) = mc1))) dtb__266)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__262))
  | Frontend_dAst.C_Decl_DRecord (dtb__273, dtb__274, dtb__275, dtb__276, dtb__277, dtb__278, dtb__279) -> (if (dtb__273 = mc1) then ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__273) (B_dData_dList.C_List__x58__x58_ (dtb__273, B_dData_dList.C_List_Nil)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__262)) else (((v_ownCtorEntriesNamed mc0) mc1) dtb__262))
  | Frontend_dAst.C_Decl_DClass (dtb__280, dtb__281, dtb__282, dtb__283, dtb__284) -> ((B_dData_dList.v_append (((v_ownCtorEntries mc0) dtb__280) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) ((B_dData_dList.v_filter (fun (m : Frontend_dAst.t_ClassMethod) -> ((Frontend_dAst.v_classMethodName m) = mc1))) dtb__283)))) (((v_ownCtorEntriesNamed mc0) mc1) dtb__262))
  | Frontend_dAst.C_Decl_DAxiom (dtb__285, dtb__286, dtb__287) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__262)
  | Frontend_dAst.C_Decl_DExtern (dtb__288, dtb__289, dtb__290, dtb__291) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__262)
  | Frontend_dAst.C_Decl_DSig (dtb__292, dtb__293, dtb__294, dtb__295) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__262)
  | Frontend_dAst.C_Decl_DFun (dtb__296, dtb__297, dtb__298, dtb__299) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__262)
  | Frontend_dAst.C_Decl_DInstance (dtb__300, dtb__301, dtb__302, dtb__303) -> (((v_ownCtorEntriesNamed mc0) mc1) dtb__262)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef2 = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let nd_uscrut5 = (((v_ownCtorEntriesNamed prefix) name) decls) in (match nd_uscrut5 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingValue modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "name") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let e = (B_dData_dTuple_dOps.v_secondOf p) in (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportRef_refTarget = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (e).Loader_dModules.f_ExportEntry_parent })))))))
)))
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__305 with
  | B_dData_dList.C_List__x58__x58_ (dtb__306, dtb__307) -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousConstructorExport (name))) name)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = "ctor"; Loader_dModules.f_ExportRef_refTarget = (dtb__304).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportRef_refParent = (dtb__304).Loader_dModules.f_ExportEntry_parent }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 370 "Vuna/Compiler/Loader/Flatten.vuna"
let v_ownOrImportedValueRef = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (match ((v_findOwnFn name) decls) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__308) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Loader_dModules.f_ExportRef_refKind = (if ((v_typeKindAxiom name) decls) then "type" else "val"); Loader_dModules.f_ExportRef_refTarget = ((Loader_dModules.v_mangle prefix) dtb__308); Loader_dModules.f_ExportRef_refParent = "" }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_ownOrImportedValueRef2 modules) prefix) decls) imports) name)
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Compiler/Loader/Flatten.vuna"
let v_bareEntries = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prefix : string) (name : string) (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((B_dData_dList.v_append entries) (((v_ownSelectorEntries prefix) decls) name)))

# 455 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameExportEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = (e).Loader_dModules.f_ExportEntry_kind; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (e).Loader_dModules.f_ExportEntry_parent })

# 459 "Vuna/Compiler/Loader/Flatten.vuna"
let v_renameTypeEntry = (fun (public : string) (e : Loader_dModules.t_ExportEntry) -> { Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = public; Loader_dModules.f_ExportEntry_target = (e).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" })

# 475 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isEmptyEntries = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__309, dtb__310) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 464 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSelective = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (_uprefix : string) (m : string) (base : string) (name : string) (sp : Base_dSource.t_Span) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let values = ((B_dData_dList.v_map (v_renameExportEntry base)) ((Loader_dModules.v_findExportValues es) base)) in (let types = ((B_dData_dList.v_map (v_renameTypeEntry base)) ((Loader_dModules.v_findExportTypes es) base)) in (let entries = ((B_dData_dList.v_append values) types) in (if (v_isEmptyEntries entries) then (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name) else (Base_dDiag.C_Check_OkC (entries)))))))))

# 532 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_hasImportOf = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__311, dtb__312) -> (if ((Frontend_dAst.v_importName dtb__311) = mc1) then true else ((v_hasImportOf dtb__312) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 523 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_namespaceImportsGo = (fun (mc0 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc1 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__313, dtb__314) -> (match dtb__313 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__315, dtb__316, dtb__317) -> (if (if ((v_hasImportOf mc0) dtb__315) then true else ((v_hasImportOf mc2) dtb__315)) then (((v_namespaceImportsGo mc0) dtb__314) mc2) else (((v_namespaceImportsGo mc0) dtb__314) (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = dtb__315; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = dtb__316; Frontend_dAst.f_Import_importRef = dtb__317 }, mc2))))
  | _ -> (((v_namespaceImportsGo mc0) dtb__314) mc2)
)
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 520 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceImportsOf = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> ((B_dData_dList.v_append imports) (B_dData_dList.v_reverse (((v_namespaceImportsGo imports) items) B_dData_dList.C_List_Nil))))

# 131 "Vuna/Compiler/Loader/Flatten.vuna"
let v_modulesImportedBy = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (sf : Frontend_dAst.t_SourceFile) -> ((v_fixityClosureModules modules) ((v_namespaceImportsOf (sf).Frontend_dAst.f_SourceFile_sourceFileImports) (sf).Frontend_dAst.f_SourceFile_sourceFileReexports)))

# 544 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_joinCommaNames = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__318, dtb__319) -> (match dtb__319 with
  | B_dData_dList.C_List_Nil -> dtb__318
  | _ -> (String.concat "" [dtb__318; ", "; (v_joinCommaNames dtb__319)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveImportPrefix = (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (prefix : string) -> (let nd_uscrut2 = ((Loader_dModules.v_qualifierCandidates imports) prefix) in (match nd_uscrut2 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_ModuleNotImported (prefix))) prefix)
  | B_dData_dList.C_List__x58__x58_ (dtb__320, dtb__321) -> (match dtb__321 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__320))
  | _ -> (((Base_dDiagnostics_dRn.v_rnNoLoc2 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousModule (prefix, (v_joinCommaNames nd_uscrut2)))) prefix) (v_joinCommaNames nd_uscrut2))
)
  | _ -> failwith "DT: impossible branch"
)))

# 427 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportBare = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__322; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__323 } -> (match dtb__322 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (((((v_ownOrImportedTypeRef modules) prefix) decls) imports) name)) (fun (tr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> ((Base_dCommon.v_bind (((((v_ownOrImportedValueRef modules) prefix) decls) imports) name)) (fun (vr : Loader_dModules.t_ExportRef B_dData_dMaybe.t_Maybe) -> (match tr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__324) -> (Base_dDiag.C_Check_OkC (((v_refEntryList name) vr)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__325) -> (match vr with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (if (((((v_typeRefDominates modules) decls) prefix) tr) vr) then (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((v_refEntryList name) tr)))) else (Base_dDiag.C_Check_OkC (((((v_bareEntries decls) prefix) name) ((B_dData_dList.v_append ((v_refEntryList name) tr)) ((v_refEntryList name) vr))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__322) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((((((v_exportSelective modules) prefix) m) dtb__323) name) sp))))
)
  | _ -> failwith "DT: impossible branch"
))

# 479 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTypeAll = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) (sp : Base_dSource.t_Span) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__327; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__328 } -> (match dtb__327 with
  | B_dData_dList.C_List_Nil -> (match ((((v_ownTypeEntries decls) prefix) decls) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> (Base_dDiag.C_Check_OkC (dtb__329))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCommon.v_bind (((Loader_dModules.v_modulesExportingType modules) imports) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dDiagnostics_dRn.v_rnAt1 sp) (Base_dDiagnostics_dRn.C_RnErr_CannotExportUnknownName (name))) name))
  | _ -> ((Base_dCommon.v_bind ((((Loader_dModules.v_unifyEntryPairs prefix) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (let m = (B_dData_dTuple_dOps.v_firstOf p) in (let tgt = ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target in ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = name; Loader_dModules.f_ExportEntry_target = tgt; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType tgt) es)))))))))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (let mprefix = (Base_dSource.v_joinDots dtb__327) in ((Base_dCommon.v_bind ((v_resolveImportPrefix imports) mprefix)) (fun (m : string) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf modules) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportType es) dtb__328) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_ExportEntry_kind = "type"; Loader_dModules.f_ExportEntry_public = dtb__328; Loader_dModules.f_ExportEntry_target = (dtb__330).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = "" }, ((v_ctorEntriesOfType (dtb__330).Loader_dModules.f_ExportEntry_target) es)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dRn.v_rnAt2 sp) (Base_dDiagnostics_dRn.C_RnErr_TypeNotExported (dtb__328, m))) dtb__328) m)
  | _ -> failwith "DT: impossible branch"
))))))
)
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Loader/Flatten.vuna"
let v_namespaceEntry = (fun (path : string) (target : string) -> { Loader_dModules.f_ExportEntry_kind = "module"; Loader_dModules.f_ExportEntry_public = path; Loader_dModules.f_ExportEntry_target = target; Loader_dModules.f_ExportEntry_parent = "" })

# 573 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_filterExportMembers = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__331, dtb__332) -> (if (if ((dtb__331).Loader_dModules.f_ExportEntry_kind = "ctor") then (B_dData_dBool.v_not ((B_dData_dList.v_memName (dtb__331).Loader_dModules.f_ExportEntry_public) mc0)) else false) then ((v_filterExportMembers mc0) dtb__332) else (B_dData_dList.C_List__x58__x58_ (dtb__331, ((v_filterExportMembers mc0) dtb__332))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportItemEntries = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem) -> (match mc4 with
  | Frontend_dAst.C_ExportItem_XBare (dtb__333, dtb__334) -> ((((((v_exportBare mc0) mc1) mc2) mc3) dtb__333) (Frontend_dAst.v_nodeRefSpan dtb__334))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__335, dtb__336, dtb__337) -> ((Base_dCommon.v_bind ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__335) (Frontend_dAst.v_nodeRefSpan dtb__337))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((v_filterExportMembers dtb__336) es)))))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__338, dtb__339) -> ((((((v_exportTypeAll mc0) mc1) mc2) mc3) dtb__338) (Frontend_dAst.v_nodeRefSpan dtb__339))
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__340, dtb__341, dtb__342) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__340)) (fun (m : string) -> (match dtb__341 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Loader_dModules.v_exportsOf mc0) m)
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (if (dtb__343 = dtb__340) then (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__340) m), B_dData_dList.C_List_Nil)))) else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__340) m), (B_dData_dList.C_List__x58__x58_ (((v_namespaceEntry dtb__343) m), B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__344, dtb__345) -> ((Base_dCommon.v_bind ((v_resolveImportPrefix mc3) dtb__344)) (fun (m : string) -> ((Loader_dModules.v_exportsOf mc0) m)))
  | _ -> failwith "DT: impossible branch"
))

# 584 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportEntryKey = (fun (e : Loader_dModules.t_ExportEntry) -> (String.concat "" [(e).Loader_dModules.f_ExportEntry_kind; "|"; (e).Loader_dModules.f_ExportEntry_public; "|"; (e).Loader_dModules.f_ExportEntry_target; "|"; (e).Loader_dModules.f_ExportEntry_parent]))

# 587 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_dedupeByFullKey = (fun (mc0 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__346, dtb__347) -> (let key = (v_exportEntryKey dtb__346) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> (((v_dedupeByFullKey dtb__347) mc1) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dedupeByFullKey dtb__347) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) 1) mc1)) (B_dData_dList.C_List__x58__x58_ (dtb__346, mc2)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 581 "Vuna/Compiler/Loader/Flatten.vuna"
let v_dedupeExportEntries = (fun (entries : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (((v_dedupeByFullKey entries) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil))

# 605 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_exportItemsAll = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> ((Base_dCommon.v_bind (((((v_exportItemEntries mc0) mc1) mc2) mc3) dtb__349)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) dtb__350)) (fun (tail : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append es) tail)))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 596 "Vuna/Compiler/Loader/Flatten.vuna"
let v_explicitExports = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc4 : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> ((Base_dCommon.v_bind (((((v_exportItemsAll mc0) mc1) mc2) mc3) mc4)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((v_dedupeExportEntries es)))))
))

# 612 "Vuna/Compiler/Loader/Flatten.vuna"
let v_validateModuleHeader = (fun (mc0 : string) (mc1 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (match dtb__351 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__352; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__353; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__354; Frontend_dAst.f_ModDecl_modDeclExports = dtb__355; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__356; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__357; Frontend_dAst.f_ModDecl_modDeclRef = dtb__358 } -> (if (dtb__352 = mc0) then (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) else (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__358)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__352))) dtb__352))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 620 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_opaqueNamesOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (match (dtb__359).Frontend_dAst.f_OpacitySpec_opacityKind with
  | Frontend_dAst.C_Opacity_OpacityOpaque -> (B_dData_dList.C_List__x58__x58_ (((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__359)), ((v_opaqueNamesOf mc0) dtb__360)))
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((v_opaqueNamesOf mc0) dtb__360)
  | Frontend_dAst.C_Opacity_OpacityAbstract -> (B_dData_dList.C_List__x58__x58_ ((":" ^ ((Loader_dModules.v_mangle mc0) (Frontend_dAst.v_opacitySpecName dtb__359))), ((v_opaqueNamesOf mc0) dtb__360)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Loader/Flatten.vuna"
let v_abstractOpaquePrefix = ":"

# 631 "Vuna/Compiler/Loader/Flatten.vuna"
let v_opaqueBaseName = (fun (name : string) -> (if ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name) then (((dtp_substring (String.length v_abstractOpaquePrefix)) ((String.length name) - (String.length v_abstractOpaquePrefix))) name) else name))

# 641 "Vuna/Compiler/Loader/Flatten.vuna"
let v_isAbstractOpaqueName = (fun (name : string) -> ((B_dData_dString.v_startsWith v_abstractOpaquePrefix) name))

# 645 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withSelectors = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Loader_dSelectors.v_selectorDecls decls)) (fun (gen : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) gen))))))

# 663 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportSpecToItem = (fun (mc0 : Frontend_dAst.t_ExportSpec) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__363, dtb__364, dtb__365) -> (match dtb__364 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__366) -> (Frontend_dAst.C_ExportItem_XTypeSome (dtb__363, dtb__366, (Frontend_dAst.v_detachedNodeRef dtb__365)))
  | Frontend_dAst.C_ExportMembers_EMAll -> (Frontend_dAst.C_ExportItem_XTypeAll (dtb__363, (Frontend_dAst.v_detachedNodeRef dtb__365)))
  | Frontend_dAst.C_ExportMembers_EMNone -> (Frontend_dAst.C_ExportItem_XBare (dtb__363, (Frontend_dAst.v_detachedNodeRef dtb__365)))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__367, dtb__368) -> (Frontend_dAst.C_ExportItem_XBare (dtb__367, (Frontend_dAst.v_detachedNodeRef dtb__368)))
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vuna/Compiler/Loader/Flatten.vuna"
let v_computeExports = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (hdr : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (extraExports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (extraReexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) -> (let newItems = ((B_dData_dList.v_append ((B_dData_dList.v_map v_exportSpecToItem) extraExports)) extraReexports) in (let explicit = (((((v_explicitExports modules) prefix) decls) imports) newItems) in (if (v_notEmpty newItems) then (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> explicit
  | B_dData_dMaybe.C_Maybe_Just (dtb__369) -> (match dtb__369 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__370; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__371; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__372; Frontend_dAst.f_ModDecl_modDeclExports = dtb__373; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__374; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__375; Frontend_dAst.f_ModDecl_modDeclRef = dtb__376 } -> (if dtb__371 then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__376)) (Base_dDiagnostics_dRn.C_RnErr_DuplicateExport ("module header"))) "module header") else explicit)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut9 = hdr in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__377) -> (match dtb__377 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__378; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__379; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__380; Frontend_dAst.f_ModDecl_modDeclExports = dtb__381; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__382; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__383; Frontend_dAst.f_ModDecl_modDeclRef = dtb__384 } -> (if dtb__379 then (((((v_explicitExports modules) prefix) decls) imports) dtb__380) else (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))

# 673 "Vuna/Compiler/Loader/Flatten.vuna"
let v_showCycle = (fun (name : string) (stack : string B_dData_dList.t_List) -> (Base_dSource.v_joinArrows (B_dData_dList.v_reverse (B_dData_dList.C_List__x58__x58_ (name, stack)))))

# 693 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_implicitPreludeEnabled = (fun (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__385, dtb__386) -> (if ((Frontend_dPackages_dPkg.v_rootName dtb__385) = mc1) then (dtb__385).Frontend_dPackages_dPkg.f_Root_rootImplicitPrelude else ((v_implicitPreludeEnabled dtb__386) mc1))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeDeps = (fun (mc0 : string) (mc1 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__387, dtb__388) -> (match dtb__388 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Import_importName = "Prelude"; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil))))
  | _ -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withAbsent Base_dDiag.C_NoSourceReason_NsPackageGraph)) ((Base_dDiagnostics_dRn.v_rnNoLoc1 (Base_dDiagnostics_dRn.C_RnErr_AmbiguousPrelude ((Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))) (Base_dSource.v_joinArrows ((B_dData_dList.v_map (fun (c : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> (Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic c))))) mc1))))
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom = (fun (dtb_u_u650 : string) (dtb_u_u653 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u654 : string) -> (Obj.repr ((fun (dtb_u_u659 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u662 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u650) dtb_u_u653) "Prelude") dtb_u_u654) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u659) in (let dtb_u_u663 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u662) in (let dtb_u_u665 = ((v_implicitPreludeDeps dtb_u_u654) ((B_dData_dList.v_filter (fun (dtb_u_u667 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u667))) <> dtb_u_u654))) dtb_u_u663)) in dtb_u_u665)))))))

# 698 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPreludeFrom_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) _u_ueffTok -> (let dtb_u_u662 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) "Prelude") importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (let dtb_u_u663 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u662) in (let dtb_u_u665 = ((v_implicitPreludeDeps importerPkg) ((B_dData_dList.v_filter (fun (dtb_u_u667 : (string, Frontend_dPackages_dPkg.t_Root) B_dData_dTuple.t_Tuple2) -> ((Frontend_dPackages_dPkg.v_rootName (B_dData_dTuple_dOps.v_secondOf (Obj.magic dtb_u_u667))) <> importerPkg))) dtb_u_u663)) in dtb_u_u665))))

# 682 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude = (fun (dtb_u_u668 : string) (dtb_u_u671 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u672 : string) (dtb_u_u673 : string) (dtb_u_u674 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled dtb_u_u671) dtb_u_u672)) then (let dtb_u_u676 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u677 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u676)))) else (if (dtb_u_u673 = "Prelude") then (let dtb_u_u679 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u680 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u679)))) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames dtb_u_u674)) then (let dtb_u_u682 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u683 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u682)))) else (((v_implicitPreludeFrom dtb_u_u668) dtb_u_u671) dtb_u_u672)))))

# 682 "Vuna/Compiler/Loader/Flatten.vuna"
let v_implicitPrelude_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (currentName : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (B_dData_dBool.v_not ((v_implicitPreludeEnabled roots) importerPkg)) then (let dtb_u_u676 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u676) else (if (currentName = "Prelude") then (let dtb_u_u679 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u679) else (if ((B_dData_dList.v_memName "Prelude") (Loader_dModules.v_importModuleNames imports)) then (let dtb_u_u682 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u682) else ((Obj.magic (((v_implicitPreludeFrom nFs) roots) importerPkg)) _u_ueffTok)))))

# 716 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withLayerCheck = (fun (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (project : Loader_dModules.t_Project) -> ((Base_dCommon.v_bind ((Loader_dLayers.v_checkProjectLayers roots) project)) (fun (_u : B_dData_dUnit.t_Unit) -> (Base_dDiag.C_Check_OkC (project)))))

# 720 "Vuna/Compiler/Loader/Flatten.vuna"
let v_withImportSpan = (fun (imp : Frontend_dAst.t_Import) (e : Base_dDiag.t_Diagnostic) -> (if ((Base_dSource.v_spanFile (Frontend_dAst.v_importSpan imp)) = "") then e else ((Base_dDiag.v_withFallbackSpan (Frontend_dAst.v_importSpan imp)) e)))

# 725 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loaderFuel = 1048576

# 742 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleRootsOf = (fun (mc0 : t_RootSet) (mc1 : bool) (mc2 : string) -> (if mc1 then (mc0).f_RootSet_rootsEntry else (if (mc2 = (mc0).f_RootSet_rsPackageName) then (mc0).f_RootSet_rootsLib else (mc0).f_RootSet_rootsDep)))

# 748 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootSetFor = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (let lib = (Frontend_dPackages_dPkg.v_contextRoots ctx) in (let deps = ((B_dData_dList.v_append lib) (Frontend_dPackages_dPkg.v_contextAppRoots ctx)) in (let name = (Frontend_dPackages_dPkg.v_contextPackageName ctx) in (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = deps; f_RootSet_rootsEntry = ((B_dData_dList.v_append deps) (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageAppRoot dtb__391), B_dData_dList.C_List_Nil))); f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | B_dData_dMaybe.C_Maybe_Nothing -> { f_RootSet_rootsLib = lib; f_RootSet_rootsDep = lib; f_RootSet_rootsEntry = lib; f_RootSet_rsEntryModule = ""; f_RootSet_rsPackageName = name }
  | _ -> failwith "DT: impossible branch"
)))))

# 781 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_nsTakeLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__392, dtb__393) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__392, ((v_nsTakeLocal (mc0 - 1)) dtb__393))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 772 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_pathPrefixOf = (fun (dtb_u_u701 : string) (dtb_u_u704 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u705 : string) (dtb_u_u706 : string B_dData_dList.t_List) (dtb_u_u707 : int) -> (if (dtb_u_u707 < 1) then (let dtb_u_u709 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u710 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u709)))) else (Obj.repr ((fun (dtb_u_u715 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u718 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect dtb_u_u701) dtb_u_u704) (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u707) dtb_u_u706))) dtb_u_u705) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) dtb_u_u715) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u718)) then (let dtb_u_u720 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_joinDots ((v_nsTakeLocal dtb_u_u707) dtb_u_u706)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u707 })) in dtb_u_u720) else ((Obj.magic (((((v_pathPrefixOf dtb_u_u701) dtb_u_u704) dtb_u_u705) dtb_u_u706) (dtb_u_u707 - 1))) dtb_u_u715))))))))
# 772 "Vuna/Compiler/Loader/Flatten.vuna"
and v_pathPrefixOf_u_udirect = (fun (nFs : string) (roots : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (importerPkg : string) (segs : string B_dData_dList.t_List) (n : int) _u_ueffTok -> (if (n < 1) then (let dtb_u_u709 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u709) else (let dtb_u_u718 = (((((((Loader_dModules.v_collectModuleFiles_u_udirect nFs) roots) (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs))) importerPkg) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil) _u_ueffTok) in (if (v_notEmpty (B_dData_dTuple_dOps.v_firstOf dtb_u_u718)) then (let dtb_u_u720 = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_joinDots ((v_nsTakeLocal n) segs)); B_dData_dTuple.f_Tuple2_t2_u1 = n })) in dtb_u_u720) else ((Obj.magic (((((v_pathPrefixOf nFs) roots) importerPkg) segs) (n - 1))) _u_ueffTok)))))

# 785 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_nsDropLocal = (fun (mc0 : int) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397)) else ((v_nsDropLocal (mc0 - 1)) dtb__397))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 793 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_appModuleExistsIn = (fun (dtb_u_u726 : string) (dtb_u_u729 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (dtb_u_u730 : string) -> (match dtb_u_u729 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u731, dtb_u_u732) -> (Obj.repr ((fun (dtb_u_u737 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u740 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u726) ((Loader_dModules.v_modulePath dtb_u_u731) dtb_u_u730)) dtb_u_u737) in (if dtb_u_u740 then (let dtb_u_u742 = true in dtb_u_u742) else ((Obj.magic (((v_appModuleExistsIn dtb_u_u726) dtb_u_u732) dtb_u_u730)) dtb_u_u737))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u745 = false in (Obj.repr ((fun (dtb_u_u746 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u745))))
  | _ -> failwith "DT: impossible branch"
))
# 793 "Vuna/Compiler/Loader/Flatten.vuna"
and v_appModuleExistsIn_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_Root B_dData_dList.t_List) (mc1 : string) _u_ueffTok -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u731, dtb_u_u732) -> (let dtb_u_u740 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) ((Loader_dModules.v_modulePath dtb_u_u731) mc1)) _u_ueffTok) in (if dtb_u_u740 then (let dtb_u_u742 = true in dtb_u_u742) else ((Obj.magic (((v_appModuleExistsIn nFs) dtb_u_u732) mc1)) _u_ueffTok)))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u745 = false in dtb_u_u745)
  | _ -> failwith "DT: impossible branch"
))

# 790 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists = (fun (nFs : string) (rset : t_RootSet) (name : string) -> (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name))

# 790 "Vuna/Compiler/Loader/Flatten.vuna"
let v_appModuleExists_u_udirect = (fun (nFs : string) (rset : t_RootSet) (name : string) _u_ueffTok -> ((Obj.magic (((v_appModuleExistsIn nFs) ((B_dData_dList.v_filter Loader_dModules.v_isAppRoot) (rset).f_RootSet_rootsEntry)) name)) _u_ueffTok))

# 908 "Vuna/Compiler/Loader/Flatten.vuna"
let v_entryScopeOf = (fun (pkg : string) (path : string) -> (let name = (((B_dData_dList.v_foldl (fun (_uacc : string) (seg : string) -> (Obj.magic seg))) path) ((B_dData_dString.v_split "/") path)) in (if ((B_dData_dString.v_endsWith ".vuna") name) then (((B_dData_dString.v_substring 0) ((B_dData_dNat.v_minus (B_dData_dString.v_byteLength name)) 5)) name) else (if (name = "") then pkg else name))))

# 931 "Vuna/Compiler/Loader/Flatten.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__402, dtb__403) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 919 "Vuna/Compiler/Loader/Flatten.vuna"
let v_checkEntryHeader = (fun (mc0 : (Base_dSource.t_Span) -> B_dData_dUnit.t_Unit Base_dDiag.t_Check) (mc1 : string) (mc2 : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__404) -> (match dtb__404 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb__405; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb__406; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb__407; Frontend_dAst.f_ModDecl_modDeclExports = dtb__408; Frontend_dAst.f_ModDecl_modDeclReexports = dtb__409; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb__410; Frontend_dAst.f_ModDecl_modDeclRef = dtb__411 } -> (if (mc1 = "") then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__411)) else (if (dtb__405 <> mc1) then (((Base_dDiagnostics_dRn.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__411)) (Base_dDiagnostics_dRn.C_RnErr_ModuleNameMismatch (dtb__405))) dtb__405) else (if (if (if (if (if dtb__406 then true else (v_notEmptyList dtb__407)) then true else (v_notEmptyList dtb__408)) then true else (v_notEmptyList dtb__409)) then true else (v_notEmptyList dtb__410)) then (mc0 (Frontend_dAst.v_nodeRefSpan dtb__411)) else (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dUnit.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 943 "Vuna/Compiler/Loader/Flatten.vuna"
let v_packageExportRoots = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> (match (Frontend_dPackages_dPkg.v_contextPackageOf ctx) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> (if ((Base_dSource.v_normalizePath entry) = (Base_dSource.v_normalizePath (Frontend_dPackages_dPkg.v_packageEntry dtb__412))) then (match (Frontend_dPackages_dPkg.v_packageExports dtb__412) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__413) -> ((B_dData_dList.v_map (fun (n : string) -> { Frontend_dAst.f_Import_importName = n; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) ((B_dData_dList.v_filter (fun (n : string) -> (n <> (Loader_dModules.v_entryModuleOfPath entry)))) dtb__413))
  | _ -> failwith "DT: impossible branch"
) else B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 1333 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_fixityOpsOf = (fun (mc0 : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (B_dData_dList.C_List__x58__x58_ ((dtb__414).Frontend_dAst.f_FixityDecl_fixityOp, (v_fixityOpsOf dtb__415)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1298 "Vuna/Compiler/Loader/Flatten.vuna"
let v_visibleFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) imports)))

# 1304 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importFixityOps = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((B_dData_dList.v_concatMap (fun (m : Loader_dModules.t_Module) -> (v_fixityOpsOf (Loader_dModules.v_moduleFixitiesOf m)))) ((v_fixityClosureModules modules) (B_dData_dList.C_List__x58__x58_ (imp, B_dData_dList.C_List_Nil)))))

# 1348 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameSuffixIn = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__416, dtb__417) -> (if (if (dtb__416 = mc0) then true else ((B_dData_dString.v_endsWith ("." ^ mc0)) dtb__416)) then true else ((v_anyNameSuffixIn mc0) dtb__417))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1343 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyOpDeclared = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__418, dtb__419) -> (if ((v_anyNameSuffixIn dtb__418) mc1) then true else ((v_anyOpDeclared dtb__419) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1369 "Vuna/Compiler/Loader/Flatten.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__420, dtb__421) -> (B_dData_dList.C_List__x58__x58_ ((dtb__420).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__421)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1358 "Vuna/Compiler/Loader/Flatten.vuna"
let v_definedNamesOfDecl = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DFun (dtb__422, dtb__423, dtb__424, dtb__425) -> (B_dData_dList.C_List__x58__x58_ (dtb__422, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__426, dtb__427, dtb__428, dtb__429) -> (B_dData_dList.C_List__x58__x58_ (dtb__426, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__430, dtb__431, dtb__432) -> (B_dData_dList.C_List__x58__x58_ (dtb__430, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__433, dtb__434, dtb__435, dtb__436) -> (B_dData_dList.C_List__x58__x58_ (dtb__433, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__437, dtb__438, dtb__439, dtb__440) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__441, dtb__442, dtb__443, dtb__444, dtb__445) -> (B_dData_dList.C_List__x58__x58_ (dtb__441, (v_classMethodNames dtb__444)))
  | Frontend_dAst.C_Decl_DRecord (dtb__446, dtb__447, dtb__448, dtb__449, dtb__450, dtb__451, dtb__452) -> (B_dData_dList.C_List__x58__x58_ (dtb__446, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DData (dtb__453, dtb__454, dtb__455, dtb__456, dtb__457, dtb__458, dtb__459, dtb__460, dtb__461, dtb__462) -> (B_dData_dList.C_List__x58__x58_ (dtb__453, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1354 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_definedNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__463, dtb__464) -> ((B_dData_dList.v_append (v_definedNamesOfDecl dtb__463)) (v_definedNamesOf dtb__464))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1339 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesDeclaredFixity = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyOpDeclared ((v_importFixityOps modules) imp)) (v_definedNamesOf decls)))

# 1373 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyNameIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__465, dtb__466) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__465) mc0) then true else ((v_anyNameIn mc0) dtb__466))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1329 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importProvidesUsedFixity = (fun (sourceNames : (string, bool) B_dContainer_dHashMap.t_HashMap) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> ((v_anyNameIn sourceNames) ((v_importFixityOps modules) imp)))

# 1382 "Vuna/Compiler/Loader/Flatten.vuna"
let v_moduleDeclaresInstance = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) -> (match ((Loader_dModules.v_findModule modules) (Frontend_dAst.v_importName imp)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__467) -> (dtb__467).Loader_dModules.f_Module_moduleHasInstances
  | _ -> failwith "DT: impossible branch"
))

# 1388 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyInstanceDecl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__468, dtb__469) -> (match dtb__468 with
  | Frontend_dAst.C_Decl_DInstance (dtb__470, dtb__471, dtb__472, dtb__473) -> true
  | _ -> (v_anyInstanceDecl dtb__469)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 758 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_loadAll = (fun (dtb_u_u863 : string) (dtb_u_u866 : int) (dtb_u_u867 : t_RootSet) (dtb_u_u868 : string) (dtb_u_u869 : bool) (dtb_u_u870 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u871 : string B_dData_dList.t_List) (dtb_u_u872 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (if (dtb_u_u866 <= 0) then (let dtb_u_u874 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u875 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u874)))) else (match dtb_u_u872 with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u877 = (Base_dDiag.C_Check_OkC (dtb_u_u870)) in (Obj.repr ((fun (dtb_u_u878 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u877))))
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u879, dtb_u_u880) -> (Obj.repr ((fun (dtb_u_u885 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u888 = (((((((((v_loadModule_u_udirect dtb_u_u863) (dtb_u_u866 - 1)) dtb_u_u867) dtb_u_u868) dtb_u_u869) dtb_u_u870) dtb_u_u871) dtb_u_u879) dtb_u_u885) in (match dtb_u_u888 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u889) -> (let dtb_u_u891 = (Base_dDiag.C_Check_ErrC (dtb_u_u889)) in dtb_u_u891)
  | Base_dDiag.C_Check_OkC (dtb_u_u893) -> ((Obj.magic ((((((((v_loadAll dtb_u_u863) (dtb_u_u866 - 1)) dtb_u_u867) dtb_u_u868) dtb_u_u869) dtb_u_u893) dtb_u_u871) dtb_u_u880)) dtb_u_u885)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))
# 800 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule = (fun (dtb_u_u894 : string) (dtb_u_u897 : int) (dtb_u_u898 : t_RootSet) (dtb_u_u899 : string) (dtb_u_u900 : bool) (dtb_u_u901 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u902 : string B_dData_dList.t_List) (dtb_u_u903 : Frontend_dAst.t_Import) -> (let dtb_u_u904 = (Frontend_dAst.v_importName dtb_u_u903) in (let dtb_u_u905 = (((v_visibleRootsOf dtb_u_u898) dtb_u_u900) dtb_u_u899) in (if (dtb_u_u897 <= 0) then (let dtb_u_u907 = (Base_dDiag.v_icFuel "loader") in (Obj.repr ((fun (dtb_u_u908 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u907)))) else (if (if ((dtb_u_u898).f_RootSet_rsEntryModule <> "") then (dtb_u_u904 = (dtb_u_u898).f_RootSet_rsEntryModule) else false) then (let dtb_u_u910 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u903)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u904))) dtb_u_u904)) in (Obj.repr ((fun (dtb_u_u911 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u910)))) else (match ((Loader_dModules.v_findModule dtb_u_u901) dtb_u_u904) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u912) -> (Obj.repr ((fun (dtb_u_u917 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u918 = Obj.obj ((if dtb_u_u900 then (let dtb_u_u921 = false in (Obj.repr ((fun (dtb_u_u922 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u921)))) else (((v_appModuleExists dtb_u_u894) dtb_u_u898) dtb_u_u904))) in (let dtb_u_u923 = (dtb_u_u918 dtb_u_u917) in (if dtb_u_u923 then (let dtb_u_u925 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u903)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u904, (Loader_dModules.v_joinRootDirs dtb_u_u905)))) dtb_u_u904) (Loader_dModules.v_joinRootDirs dtb_u_u905))) in dtb_u_u925) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u905) dtb_u_u899) dtb_u_u912) then (let dtb_u_u928 = (Base_dDiag.C_Check_OkC (dtb_u_u901)) in dtb_u_u928) else (let dtb_u_u931 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u903)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u904, (Loader_dModules.v_modulePackageOf dtb_u_u912)))) dtb_u_u904) (Loader_dModules.v_modulePackageOf dtb_u_u912))) in dtb_u_u931))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u904) dtb_u_u902) then (let dtb_u_u934 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u903)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u904) dtb_u_u902)))) ((v_showCycle dtb_u_u904) dtb_u_u902))) in (Obj.repr ((fun (dtb_u_u935 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u934)))) else (if (Loader_dModules.v_validModuleName dtb_u_u904) then (Obj.repr ((fun (dtb_u_u940 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u943 = ((((((Loader_dModules.v_findModuleFile_u_udirect dtb_u_u894) dtb_u_u905) dtb_u_u904) dtb_u_u899) (Frontend_dAst.v_importSpan dtb_u_u903)) dtb_u_u940) in (match dtb_u_u943 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u944) -> (match (dtb_u_u903).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u946 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u946)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u948) -> (let dtb_u_u956 = ((((((v_pathPrefixOf_u_udirect dtb_u_u894) dtb_u_u905) dtb_u_u899) (Base_dSource.v_splitOnDot dtb_u_u904)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u904)) - 1)) dtb_u_u940) in (let dtb_u_u957 = dtb_u_u956 in (match dtb_u_u957 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u958) -> (match dtb_u_u958 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u959; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u960 } -> (let dtb_u_u968 = (((((((((v_loadModule_u_udirect dtb_u_u894) (dtb_u_u897 - 1)) dtb_u_u898) dtb_u_u899) dtb_u_u900) dtb_u_u901) dtb_u_u902) { Frontend_dAst.f_Import_importName = dtb_u_u959; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u903)) }) dtb_u_u940) in (match dtb_u_u968 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u969) -> (let dtb_u_u971 = (Base_dDiag.C_Check_ErrC (dtb_u_u969)) in dtb_u_u971)
  | Base_dDiag.C_Check_OkC (dtb_u_u973) -> (match ((Loader_dModules.v_findModule dtb_u_u973) dtb_u_u959) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u975 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u975)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u977) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u973) dtb_u_u959) ((v_nsDropLocal dtb_u_u960) (Base_dSource.v_splitOnDot dtb_u_u904))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u979 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u979)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u981) -> ((Obj.magic ((((((((v_loadModule dtb_u_u894) (dtb_u_u897 - 1)) dtb_u_u898) dtb_u_u899) dtb_u_u900) dtb_u_u973) dtb_u_u902) { Frontend_dAst.f_Import_importName = dtb_u_u981; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan dtb_u_u903)) })) dtb_u_u940)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u983 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u983)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (let dtb_u_u986 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u985) in (let dtb_u_u987 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u985) in (let dtb_u_u988 = (Loader_dModules.v_isAppRoot dtb_u_u987) in (let dtb_u_u989 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u904)) else 0) in (let dtb_u_u997 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u894) dtb_u_u986) dtb_u_u940) in (let dtb_u_u1005 = ((((v_parseFileWithPath_u_udirect dtb_u_u894) dtb_u_u986) dtb_u_u997) dtb_u_u940) in (match dtb_u_u1005 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1006) -> (let dtb_u_u1008 = (Base_dDiag.C_Check_ErrC (dtb_u_u1006)) in dtb_u_u1008)
  | Base_dDiag.C_Check_OkC (dtb_u_u1010) -> (let dtb_u_u1011 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1010) in (let dtb_u_u1012 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1010) in (let dtb_u_u1013 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1014 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1015 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1016 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1017 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1018 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1019 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1020 = ((v_namespaceImportsOf dtb_u_u1014) dtb_u_u1018) in (match ((v_validateModuleHeader dtb_u_u904) dtb_u_u1013) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1021) -> (let dtb_u_u1023 = (Base_dDiag.C_Check_ErrC (dtb_u_u1021)) in dtb_u_u1023)
  | Base_dDiag.C_Check_OkC (dtb_u_u1025) -> (match ((Loader_dModules.v_validateImports dtb_u_u904) dtb_u_u1020) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1026) -> (let dtb_u_u1028 = (Base_dDiag.C_Check_ErrC (dtb_u_u1026)) in dtb_u_u1028)
  | Base_dDiag.C_Check_OkC (dtb_u_u1030) -> (let dtb_u_u1038 = ((((((v_implicitPrelude_u_udirect dtb_u_u894) (((v_visibleRootsOf dtb_u_u898) dtb_u_u988) (Frontend_dPackages_dPkg.v_rootName dtb_u_u987))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u987)) dtb_u_u904) dtb_u_u1020) dtb_u_u940) in (match dtb_u_u1038 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1039) -> (let dtb_u_u1041 = (Base_dDiag.C_Check_ErrC (dtb_u_u1039)) in dtb_u_u1041)
  | Base_dDiag.C_Check_OkC (dtb_u_u1043) -> (let dtb_u_u1051 = (((((((((v_loadAll_u_udirect dtb_u_u894) (dtb_u_u897 - 1)) dtb_u_u898) (Frontend_dPackages_dPkg.v_rootName dtb_u_u987)) dtb_u_u988) dtb_u_u901) (B_dData_dList.C_List__x58__x58_ (dtb_u_u904, dtb_u_u902))) ((B_dData_dList.v_append dtb_u_u1020) dtb_u_u1043)) dtb_u_u940) in (match dtb_u_u1051 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1052) -> (let dtb_u_u1054 = (Base_dDiag.C_Check_ErrC (dtb_u_u1052)) in dtb_u_u1054)
  | Base_dDiag.C_Check_OkC (dtb_u_u1056) -> (let dtb_u_u1057 = ((Loader_dModules.v_normalizeImports dtb_u_u1056) dtb_u_u1020) in (match (v_withSelectors dtb_u_u1016) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1058) -> (let dtb_u_u1060 = (Base_dDiag.C_Check_ErrC (dtb_u_u1058)) in dtb_u_u1060)
  | Base_dDiag.C_Check_OkC (dtb_u_u1062) -> (match (((((((v_computeExports dtb_u_u1056) dtb_u_u904) dtb_u_u1013) dtb_u_u1057) dtb_u_u1016) dtb_u_u1017) dtb_u_u1018) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (let dtb_u_u1065 = (Base_dDiag.C_Check_ErrC (dtb_u_u1063)) in dtb_u_u1065)
  | Base_dDiag.C_Check_OkC (dtb_u_u1067) -> (let dtb_u_u1068 = dtb_u_u1015 in (let dtb_u_u1070 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u904; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u987); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1057; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1043; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1062; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1067; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1068; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1057) dtb_u_u1013)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1057) dtb_u_u1018)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u904) dtb_u_u1019); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1067); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1012; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1062) }, dtb_u_u1056)))) in dtb_u_u1070))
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
))))) else (let dtb_u_u1073 = ((Base_dDiag.v_onErrDiag (v_withImportSpan dtb_u_u903)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u904))) dtb_u_u904)) in (Obj.repr ((fun (dtb_u_u1074 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1073))))))
  | _ -> failwith "DT: impossible branch"
))))))
# 758 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadAll_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (if (fuel <= 0) then (let dtb_u_u874 = (Base_dDiag.v_icFuel "loader") in dtb_u_u874) else (match imports with
  | B_dData_dList.C_List_Nil -> (let dtb_u_u877 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u877)
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u879, dtb_u_u880) -> (let dtb_u_u888 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) dtb_u_u879) _u_ueffTok) in (match dtb_u_u888 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u889) -> (let dtb_u_u891 = (Base_dDiag.C_Check_ErrC (dtb_u_u889)) in dtb_u_u891)
  | Base_dDiag.C_Check_OkC (dtb_u_u893) -> ((Obj.magic ((((((((v_loadAll nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u893) stack) dtb_u_u880)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))
# 800 "Vuna/Compiler/Loader/Flatten.vuna"
and v_loadModule_u_udirect = (fun (nFs : string) (fuel : int) (rset : t_RootSet) (importerPkg : string) (allowApp : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (stack : string B_dData_dList.t_List) (imp : Frontend_dAst.t_Import) _u_ueffTok -> (let dtb_u_u904 = (Frontend_dAst.v_importName imp) in (let dtb_u_u905 = (((v_visibleRootsOf rset) allowApp) importerPkg) in (if (fuel <= 0) then (let dtb_u_u907 = (Base_dDiag.v_icFuel "loader") in dtb_u_u907) else (if (if ((rset).f_RootSet_rsEntryModule <> "") then (dtb_u_u904 = (rset).f_RootSet_rsEntryModule) else false) then (let dtb_u_u910 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ReservedEntryModule (dtb_u_u904))) dtb_u_u904)) in dtb_u_u910) else (match ((Loader_dModules.v_findModule modules) dtb_u_u904) with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u912) -> (let dtb_u_u918 = Obj.obj ((if allowApp then (let dtb_u_u921 = false in (Obj.repr ((fun (dtb_u_u922 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u921)))) else (((v_appModuleExists nFs) rset) dtb_u_u904))) in (let dtb_u_u923 = (dtb_u_u918 _u_ueffTok) in (if dtb_u_u923 then (let dtb_u_u925 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotFound (dtb_u_u904, (Loader_dModules.v_joinRootDirs dtb_u_u905)))) dtb_u_u904) (Loader_dModules.v_joinRootDirs dtb_u_u905))) in dtb_u_u925) else (if (((Loader_dModules.v_moduleVisibleTo dtb_u_u905) importerPkg) dtb_u_u912) then (let dtb_u_u928 = (Base_dDiag.C_Check_OkC (modules)) in dtb_u_u928) else (let dtb_u_u931 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) (((Base_dDiagnostics_dLoader.v_ldErr2 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleNotExported (dtb_u_u904, (Loader_dModules.v_modulePackageOf dtb_u_u912)))) dtb_u_u904) (Loader_dModules.v_modulePackageOf dtb_u_u912))) in dtb_u_u931)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((B_dData_dList.v_memName dtb_u_u904) stack) then (let dtb_u_u934 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ImportCycle (((v_showCycle dtb_u_u904) stack)))) ((v_showCycle dtb_u_u904) stack))) in dtb_u_u934) else (if (Loader_dModules.v_validModuleName dtb_u_u904) then (let dtb_u_u943 = ((((((Loader_dModules.v_findModuleFile_u_udirect nFs) dtb_u_u905) dtb_u_u904) importerPkg) (Frontend_dAst.v_importSpan imp)) _u_ueffTok) in (match dtb_u_u943 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u944) -> (match (imp).Frontend_dAst.f_Import_importAlias with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u946 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u946)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u948) -> (let dtb_u_u956 = ((((((v_pathPrefixOf_u_udirect nFs) dtb_u_u905) importerPkg) (Base_dSource.v_splitOnDot dtb_u_u904)) ((B_dData_dList.v_length (Base_dSource.v_splitOnDot dtb_u_u904)) - 1)) _u_ueffTok) in (let dtb_u_u957 = dtb_u_u956 in (match dtb_u_u957 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u958) -> (match dtb_u_u958 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u959; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u960 } -> (let dtb_u_u968 = (((((((((v_loadModule_u_udirect nFs) (fuel - 1)) rset) importerPkg) allowApp) modules) stack) { Frontend_dAst.f_Import_importName = dtb_u_u959; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) }) _u_ueffTok) in (match dtb_u_u968 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u969) -> (let dtb_u_u971 = (Base_dDiag.C_Check_ErrC (dtb_u_u969)) in dtb_u_u971)
  | Base_dDiag.C_Check_OkC (dtb_u_u973) -> (match ((Loader_dModules.v_findModule dtb_u_u973) dtb_u_u959) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u975 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u975)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u977) -> (match (((Loader_dModules.v_walkNamespaceIndex dtb_u_u973) dtb_u_u959) ((v_nsDropLocal dtb_u_u960) (Base_dSource.v_splitOnDot dtb_u_u904))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u979 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u979)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u981) -> ((Obj.magic ((((((((v_loadModule nFs) (fuel - 1)) rset) importerPkg) allowApp) dtb_u_u973) stack) { Frontend_dAst.f_Import_importName = dtb_u_u981; Frontend_dAst.f_Import_importIsQualified = true; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_importSpan imp)) })) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u983 = (Base_dDiag.C_Check_ErrC (dtb_u_u944)) in dtb_u_u983)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb_u_u985) -> (let dtb_u_u986 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u985) in (let dtb_u_u987 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u985) in (let dtb_u_u988 = (Loader_dModules.v_isAppRoot dtb_u_u987) in (let dtb_u_u989 = (if ((dtp_log_on 3) "Vuna.Compiler.Loader.Flatten") then (((dtp_log_emit 3) "Vuna.Compiler.Loader.Flatten") ("parse-module=" ^ dtb_u_u904)) else 0) in (let dtb_u_u997 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u986) _u_ueffTok) in (let dtb_u_u1005 = ((((v_parseFileWithPath_u_udirect nFs) dtb_u_u986) dtb_u_u997) _u_ueffTok) in (match dtb_u_u1005 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1006) -> (let dtb_u_u1008 = (Base_dDiag.C_Check_ErrC (dtb_u_u1006)) in dtb_u_u1008)
  | Base_dDiag.C_Check_OkC (dtb_u_u1010) -> (let dtb_u_u1011 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1010) in (let dtb_u_u1012 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1010) in (let dtb_u_u1013 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1014 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1015 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1016 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1017 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1018 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1019 = (dtb_u_u1011).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1020 = ((v_namespaceImportsOf dtb_u_u1014) dtb_u_u1018) in (match ((v_validateModuleHeader dtb_u_u904) dtb_u_u1013) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1021) -> (let dtb_u_u1023 = (Base_dDiag.C_Check_ErrC (dtb_u_u1021)) in dtb_u_u1023)
  | Base_dDiag.C_Check_OkC (dtb_u_u1025) -> (match ((Loader_dModules.v_validateImports dtb_u_u904) dtb_u_u1020) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1026) -> (let dtb_u_u1028 = (Base_dDiag.C_Check_ErrC (dtb_u_u1026)) in dtb_u_u1028)
  | Base_dDiag.C_Check_OkC (dtb_u_u1030) -> (let dtb_u_u1038 = ((((((v_implicitPrelude_u_udirect nFs) (((v_visibleRootsOf rset) dtb_u_u988) (Frontend_dPackages_dPkg.v_rootName dtb_u_u987))) (Frontend_dPackages_dPkg.v_rootName dtb_u_u987)) dtb_u_u904) dtb_u_u1020) _u_ueffTok) in (match dtb_u_u1038 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1039) -> (let dtb_u_u1041 = (Base_dDiag.C_Check_ErrC (dtb_u_u1039)) in dtb_u_u1041)
  | Base_dDiag.C_Check_OkC (dtb_u_u1043) -> (let dtb_u_u1051 = (((((((((v_loadAll_u_udirect nFs) (fuel - 1)) rset) (Frontend_dPackages_dPkg.v_rootName dtb_u_u987)) dtb_u_u988) modules) (B_dData_dList.C_List__x58__x58_ (dtb_u_u904, stack))) ((B_dData_dList.v_append dtb_u_u1020) dtb_u_u1043)) _u_ueffTok) in (match dtb_u_u1051 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1052) -> (let dtb_u_u1054 = (Base_dDiag.C_Check_ErrC (dtb_u_u1052)) in dtb_u_u1054)
  | Base_dDiag.C_Check_OkC (dtb_u_u1056) -> (let dtb_u_u1057 = ((Loader_dModules.v_normalizeImports dtb_u_u1056) dtb_u_u1020) in (match (v_withSelectors dtb_u_u1016) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1058) -> (let dtb_u_u1060 = (Base_dDiag.C_Check_ErrC (dtb_u_u1058)) in dtb_u_u1060)
  | Base_dDiag.C_Check_OkC (dtb_u_u1062) -> (match (((((((v_computeExports dtb_u_u1056) dtb_u_u904) dtb_u_u1013) dtb_u_u1057) dtb_u_u1016) dtb_u_u1017) dtb_u_u1018) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1063) -> (let dtb_u_u1065 = (Base_dDiag.C_Check_ErrC (dtb_u_u1063)) in dtb_u_u1065)
  | Base_dDiag.C_Check_OkC (dtb_u_u1067) -> (let dtb_u_u1068 = dtb_u_u1015 in (let dtb_u_u1070 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u904; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_rootName dtb_u_u987); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1057; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1043; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1062; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1067; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1068; Loader_dModules.f_Module_moduleReexportsOf = ((B_dData_dList.v_append ((Loader_dModules.v_reexportedImportNamesOfHeader dtb_u_u1057) dtb_u_u1013)) ((Loader_dModules.v_reexportedImportNames dtb_u_u1057) dtb_u_u1018)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u904) dtb_u_u1019); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1067); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1012; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1062) }, dtb_u_u1056)))) in dtb_u_u1070))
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
)) else (let dtb_u_u1073 = ((Base_dDiag.v_onErrDiag (v_withImportSpan imp)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_InvalidModuleName (dtb_u_u904))) dtb_u_u904)) in dtb_u_u1073)))
  | _ -> failwith "DT: impossible branch"
))))))

# 958 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadEntryClosure = (fun (dtb_u_u1075 : string) (dtb_u_u1078 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1079 : t_RootSet) (dtb_u_u1080 : string) (dtb_u_u1081 : bool) (dtb_u_u1082 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1083 : Frontend_dAst.t_Import B_dData_dList.t_List) (dtb_u_u1084 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1089 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1092 = (((((((((v_loadAll_u_udirect dtb_u_u1075) v_loaderFuel) dtb_u_u1079) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1078)) dtb_u_u1081) dtb_u_u1082) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1083) dtb_u_u1084)) dtb_u_u1089) in (match dtb_u_u1092 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1093) -> (let dtb_u_u1095 = (Base_dDiag.C_Check_ErrC (dtb_u_u1093)) in dtb_u_u1095)
  | Base_dDiag.C_Check_OkC (dtb_u_u1097) -> ((Obj.magic ((((((((v_loadAll dtb_u_u1075) v_loaderFuel) dtb_u_u1079) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1078)) false) dtb_u_u1097) B_dData_dList.C_List_Nil) ((v_packageExportRoots dtb_u_u1078) dtb_u_u1080))) dtb_u_u1089)
  | _ -> failwith "DT: impossible branch"
))))))

# 958 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadEntryClosure_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (rset : t_RootSet) (entry : string) (allowApp : bool) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (implicit : Frontend_dAst.t_Import B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1092 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) allowApp) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append imports) implicit)) _u_ueffTok) in (match dtb_u_u1092 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1093) -> (let dtb_u_u1095 = (Base_dDiag.C_Check_ErrC (dtb_u_u1093)) in dtb_u_u1095)
  | Base_dDiag.C_Check_OkC (dtb_u_u1097) -> ((Obj.magic ((((((((v_loadAll nFs) v_loaderFuel) rset) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) dtb_u_u1097) B_dData_dList.C_List_Nil) ((v_packageExportRoots ctx) entry))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 978 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded = (fun (dtb_u_u1098 : string) (dtb_u_u1101 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1102 : string) (dtb_u_u1103 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1108 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1111 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u1098) dtb_u_u1102) dtb_u_u1108) in (if dtb_u_u1111 then (let dtb_u_u1119 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u1098) dtb_u_u1102) dtb_u_u1108) in (let dtb_u_u1127 = ((((v_parseFileWithPath_u_udirect dtb_u_u1098) dtb_u_u1102) dtb_u_u1119) dtb_u_u1108) in (match dtb_u_u1127 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1128) -> (let dtb_u_u1130 = (Base_dDiag.C_Check_ErrC (dtb_u_u1128)) in dtb_u_u1130)
  | Base_dDiag.C_Check_OkC (dtb_u_u1132) -> (let dtb_u_u1133 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1132) in (let dtb_u_u1134 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1132) in (let dtb_u_u1135 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1136 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1137 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1138 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1139 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1102) in (let dtb_u_u1140 = { (v_rootSetFor dtb_u_u1101) with f_RootSet_rsEntryModule = dtb_u_u1139 } in (match (((v_checkEntryHeader (fun (dtb_u_u1141 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1141)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (dtb_u_u1102))) dtb_u_u1102)))) dtb_u_u1139) dtb_u_u1135) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1142) -> (let dtb_u_u1144 = (Base_dDiag.C_Check_ErrC (dtb_u_u1142)) in dtb_u_u1144)
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1136) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1147) -> (let dtb_u_u1149 = (Base_dDiag.C_Check_ErrC (dtb_u_u1147)) in dtb_u_u1149)
  | Base_dDiag.C_Check_OkC (dtb_u_u1151) -> (let dtb_u_u1159 = ((((((v_implicitPrelude_u_udirect dtb_u_u1098) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1101)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1101)) "") dtb_u_u1136) dtb_u_u1108) in (match dtb_u_u1159 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1160) -> (let dtb_u_u1162 = (Base_dDiag.C_Check_ErrC (dtb_u_u1160)) in dtb_u_u1162)
  | Base_dDiag.C_Check_OkC (dtb_u_u1164) -> (let dtb_u_u1172 = (((((((((v_loadEntryClosure_u_udirect dtb_u_u1098) dtb_u_u1101) dtb_u_u1140) dtb_u_u1102) (Loader_dModules.v_isAppSourcePath dtb_u_u1102)) dtb_u_u1103) dtb_u_u1136) dtb_u_u1164) dtb_u_u1108) in (let dtb_u_u1174 = (match dtb_u_u1172 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiag.C_Check_OkC (dtb_u_u1177) -> (let dtb_u_u1178 = ((Loader_dModules.v_normalizeImports dtb_u_u1177) dtb_u_u1136) in (match (v_withSelectors dtb_u_u1138) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1179))
  | Base_dDiag.C_Check_OkC (dtb_u_u1180) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1101)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1180; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1178; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1164; Loader_dModules.f_Project_projectModules = dtb_u_u1177; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1101); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1137; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1101)) dtb_u_u1102); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1139; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1134 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1182 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (dtb_u_u1102))) dtb_u_u1102) in dtb_u_u1182)))))))

# 978 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1111 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) entry) _u_ueffTok) in (if dtb_u_u1111 then (let dtb_u_u1119 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) entry) _u_ueffTok) in (let dtb_u_u1127 = ((((v_parseFileWithPath_u_udirect nFs) entry) dtb_u_u1119) _u_ueffTok) in (match dtb_u_u1127 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1128) -> (let dtb_u_u1130 = (Base_dDiag.C_Check_ErrC (dtb_u_u1128)) in dtb_u_u1130)
  | Base_dDiag.C_Check_OkC (dtb_u_u1132) -> (let dtb_u_u1133 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1132) in (let dtb_u_u1134 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1132) in (let dtb_u_u1135 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1136 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1137 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1138 = (dtb_u_u1133).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1139 = (Loader_dModules.v_entryModuleOfPath entry) in (let dtb_u_u1140 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1139 } in (match (((v_checkEntryHeader (fun (dtb_u_u1141 : Base_dSource.t_Span) -> ((Base_dDiag.v_onErrDiag (Base_dDiag.v_withFallbackSpan dtb_u_u1141)) ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntryFile (entry))) entry)))) dtb_u_u1139) dtb_u_u1135) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1142) -> (let dtb_u_u1144 = (Base_dDiag.C_Check_ErrC (dtb_u_u1142)) in dtb_u_u1144)
  | Base_dDiag.C_Check_OkC (dtb_u_u1146) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1136) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1147) -> (let dtb_u_u1149 = (Base_dDiag.C_Check_ErrC (dtb_u_u1147)) in dtb_u_u1149)
  | Base_dDiag.C_Check_OkC (dtb_u_u1151) -> (let dtb_u_u1159 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) "") dtb_u_u1136) _u_ueffTok) in (match dtb_u_u1159 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1160) -> (let dtb_u_u1162 = (Base_dDiag.C_Check_ErrC (dtb_u_u1160)) in dtb_u_u1162)
  | Base_dDiag.C_Check_OkC (dtb_u_u1164) -> (let dtb_u_u1172 = (((((((((v_loadEntryClosure_u_udirect nFs) ctx) dtb_u_u1140) entry) (Loader_dModules.v_isAppSourcePath entry)) preloaded) dtb_u_u1136) dtb_u_u1164) _u_ueffTok) in (let dtb_u_u1174 = (match dtb_u_u1172 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1176) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1176))
  | Base_dDiag.C_Check_OkC (dtb_u_u1177) -> (let dtb_u_u1178 = ((Loader_dModules.v_normalizeImports dtb_u_u1177) dtb_u_u1136) in (match (v_withSelectors dtb_u_u1138) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1179) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1179))
  | Base_dDiag.C_Check_OkC (dtb_u_u1180) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1180; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1178; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1164; Loader_dModules.f_Project_projectModules = dtb_u_u1177; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1137; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) entry); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1139; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1134 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1174))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))) else (let dtb_u_u1182 = ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_EntryFileNotFound (entry))) entry) in dtb_u_u1182))))

# 902 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) -> ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil))

# 902 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProject_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> ((Obj.magic ((((v_loadProjectWithPreloaded nFs) ctx) entry) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1028 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded = (fun (dtb_u_u1189 : string) (dtb_u_u1192 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1193 : string B_dData_dList.t_List) (dtb_u_u1194 : Loader_dModules.t_Module B_dData_dList.t_List) -> (let dtb_u_u1195 = ((B_dData_dList.v_map (fun (dtb_u_u1210 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1210; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) dtb_u_u1193) in (let dtb_u_u1196 = (v_rootSetFor dtb_u_u1192) in (Obj.repr ((fun (dtb_u_u1201 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1204 = (((((((((v_loadAll_u_udirect dtb_u_u1189) v_loaderFuel) dtb_u_u1196) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1192)) false) dtb_u_u1194) B_dData_dList.C_List_Nil) dtb_u_u1195) dtb_u_u1201) in (let dtb_u_u1206 = (match dtb_u_u1204 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1208) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1208))
  | Base_dDiag.C_Check_OkC (dtb_u_u1209) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1192)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1209; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1192); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1192); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1206))))))))

# 1028 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModulesWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1195 = ((B_dData_dList.v_map (fun (dtb_u_u1210 : string) -> { Frontend_dAst.f_Import_importName = dtb_u_u1210; Frontend_dAst.f_Import_importIsQualified = false; Frontend_dAst.f_Import_importAlias = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef })) names) in (let dtb_u_u1196 = (v_rootSetFor ctx) in (let dtb_u_u1204 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1196) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) false) preloaded) B_dData_dList.C_List_Nil) dtb_u_u1195) _u_ueffTok) in (let dtb_u_u1206 = (match dtb_u_u1204 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1208) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1208))
  | Base_dDiag.C_Check_OkC (dtb_u_u1209) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectModules = dtb_u_u1209; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts })
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1206)))))

# 1025 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) -> ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil))

# 1025 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectModules_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (names : string B_dData_dList.t_List) _u_ueffTok -> ((Obj.magic ((((v_loadProjectModulesWithPreloaded nFs) ctx) names) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1047 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded = (fun (dtb_u_u1216 : string) (dtb_u_u1219 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1220 : string) (dtb_u_u1221 : string) (dtb_u_u1222 : Loader_dModules.t_Module B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u1227 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1230 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1216) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1220) dtb_u_u1221) dtb_u_u1227) in (match dtb_u_u1230 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1231) -> (let dtb_u_u1233 = (Base_dDiag.C_Check_ErrC (dtb_u_u1231)) in dtb_u_u1233)
  | Base_dDiag.C_Check_OkC (dtb_u_u1235) -> (let dtb_u_u1236 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1235) in (let dtb_u_u1237 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1235) in (let dtb_u_u1238 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1239 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1240 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1241 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1242 = (Loader_dModules.v_entryModuleOfPath dtb_u_u1220) in (let dtb_u_u1243 = { (v_rootSetFor dtb_u_u1219) with f_RootSet_rsEntryModule = dtb_u_u1242 } in (match (((v_checkEntryHeader (fun (dtb_u_u1244 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (dtb_u_u1220))) dtb_u_u1220))) dtb_u_u1242) dtb_u_u1238) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1245) -> (let dtb_u_u1247 = (Base_dDiag.C_Check_ErrC (dtb_u_u1245)) in dtb_u_u1247)
  | Base_dDiag.C_Check_OkC (dtb_u_u1249) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1239) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (let dtb_u_u1252 = (Base_dDiag.C_Check_ErrC (dtb_u_u1250)) in dtb_u_u1252)
  | Base_dDiag.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1262 = ((((((v_implicitPrelude_u_udirect dtb_u_u1216) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1219)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1219)) dtb_u_u1242) dtb_u_u1239) dtb_u_u1227) in (match dtb_u_u1262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiag.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiag.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1275 = (((((((((v_loadAll_u_udirect dtb_u_u1216) v_loaderFuel) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1219)) (Loader_dModules.v_isAppSourcePath dtb_u_u1220)) dtb_u_u1222) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1239) dtb_u_u1267)) dtb_u_u1227) in (let dtb_u_u1277 = (match dtb_u_u1275 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1279) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1279))
  | Base_dDiag.C_Check_OkC (dtb_u_u1280) -> (let dtb_u_u1281 = ((Loader_dModules.v_normalizeImports dtb_u_u1280) dtb_u_u1239) in (match (v_withSelectors dtb_u_u1241) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1282) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1282))
  | Base_dDiag.C_Check_OkC (dtb_u_u1283) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1219)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1283; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1281; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1267; Loader_dModules.f_Project_projectModules = dtb_u_u1280; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1219); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1240; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1219)) dtb_u_u1220); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1242; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1237 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1277))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1047 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u1230 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1230 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1231) -> (let dtb_u_u1233 = (Base_dDiag.C_Check_ErrC (dtb_u_u1231)) in dtb_u_u1233)
  | Base_dDiag.C_Check_OkC (dtb_u_u1235) -> (let dtb_u_u1236 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1235) in (let dtb_u_u1237 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1235) in (let dtb_u_u1238 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1239 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1240 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1241 = (dtb_u_u1236).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1242 = (Loader_dModules.v_entryModuleOfPath label) in (let dtb_u_u1243 = { (v_rootSetFor ctx) with f_RootSet_rsEntryModule = dtb_u_u1242 } in (match (((v_checkEntryHeader (fun (dtb_u_u1244 : Base_dSource.t_Span) -> ((Base_dDiagnostics_dLoader.v_ldErr1 (Base_dDiagnostics_dLoader.C_LdDiag_ModuleHeaderInEntrySource (label))) label))) dtb_u_u1242) dtb_u_u1238) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1245) -> (let dtb_u_u1247 = (Base_dDiag.C_Check_ErrC (dtb_u_u1245)) in dtb_u_u1247)
  | Base_dDiag.C_Check_OkC (dtb_u_u1249) -> (match ((Loader_dModules.v_validateImports "<entry>") dtb_u_u1239) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1250) -> (let dtb_u_u1252 = (Base_dDiag.C_Check_ErrC (dtb_u_u1250)) in dtb_u_u1252)
  | Base_dDiag.C_Check_OkC (dtb_u_u1254) -> (let dtb_u_u1262 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1242) dtb_u_u1239) _u_ueffTok) in (match dtb_u_u1262 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1263) -> (let dtb_u_u1265 = (Base_dDiag.C_Check_ErrC (dtb_u_u1263)) in dtb_u_u1265)
  | Base_dDiag.C_Check_OkC (dtb_u_u1267) -> (let dtb_u_u1275 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1243) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1239) dtb_u_u1267)) _u_ueffTok) in (let dtb_u_u1277 = (match dtb_u_u1275 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1279) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1279))
  | Base_dDiag.C_Check_OkC (dtb_u_u1280) -> (let dtb_u_u1281 = ((Loader_dModules.v_normalizeImports dtb_u_u1280) dtb_u_u1239) in (match (v_withSelectors dtb_u_u1241) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1282) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1282))
  | Base_dDiag.C_Check_OkC (dtb_u_u1283) -> ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = dtb_u_u1283; Loader_dModules.f_Project_projectEntryImports = dtb_u_u1281; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1267; Loader_dModules.f_Project_projectModules = dtb_u_u1280; Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = dtb_u_u1240; Loader_dModules.f_Project_projectEntryName = ((v_entryScopeOf (Frontend_dPackages_dPkg.v_contextPackageName ctx)) label); Loader_dModules.f_Project_projectEntryModule = dtb_u_u1242; Loader_dModules.f_Project_projectEntryFacts = dtb_u_u1237 })
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1277))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1043 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1043 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadProjectSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1098 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded = (fun (dtb_u_u1290 : string) (dtb_u_u1293 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1294 : string) (dtb_u_u1295 : string) (dtb_u_u1296 : Loader_dModules.t_Module B_dData_dList.t_List) -> (if (Loader_dModules.v_isEntryModulePath dtb_u_u1294) then (((((v_loadProjectSourceWithPreloaded dtb_u_u1290) dtb_u_u1293) dtb_u_u1294) dtb_u_u1295) dtb_u_u1296) else (Obj.repr ((fun (dtb_u_u1301 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1304 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1290) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1294) dtb_u_u1295) dtb_u_u1301) in (match dtb_u_u1304 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1305) -> (let dtb_u_u1307 = (Base_dDiag.C_Check_ErrC (dtb_u_u1305)) in dtb_u_u1307)
  | Base_dDiag.C_Check_OkC (dtb_u_u1309) -> (let dtb_u_u1310 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1309) in (let dtb_u_u1311 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1309) in (let dtb_u_u1312 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1313 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1314 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1315 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1316 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1317 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1318 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1319 = (v_rootSetFor dtb_u_u1293) in (let dtb_u_u1320 = dtb_u_u1312 in (match dtb_u_u1320 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1321) -> (match dtb_u_u1321 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1322; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1323; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1324; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1325; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1326; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1327; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1328 } -> (let dtb_u_u1329 = ((v_namespaceImportsOf dtb_u_u1313) dtb_u_u1317) in (match ((Loader_dModules.v_validateImports dtb_u_u1322) dtb_u_u1329) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1330) -> (let dtb_u_u1332 = (Base_dDiag.C_Check_ErrC (dtb_u_u1330)) in dtb_u_u1332)
  | Base_dDiag.C_Check_OkC (dtb_u_u1334) -> (let dtb_u_u1342 = ((((((v_implicitPrelude_u_udirect dtb_u_u1290) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1293)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1293)) dtb_u_u1322) dtb_u_u1329) dtb_u_u1301) in (match dtb_u_u1342 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1343) -> (let dtb_u_u1345 = (Base_dDiag.C_Check_ErrC (dtb_u_u1343)) in dtb_u_u1345)
  | Base_dDiag.C_Check_OkC (dtb_u_u1347) -> (let dtb_u_u1355 = (((((((((v_loadAll_u_udirect dtb_u_u1290) v_loaderFuel) dtb_u_u1319) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1293)) (Loader_dModules.v_isAppSourcePath dtb_u_u1294)) dtb_u_u1296) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1329) dtb_u_u1347)) dtb_u_u1301) in (match dtb_u_u1355 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1356) -> (let dtb_u_u1358 = (Base_dDiag.C_Check_ErrC (dtb_u_u1356)) in dtb_u_u1358)
  | Base_dDiag.C_Check_OkC (dtb_u_u1360) -> (let dtb_u_u1361 = ((Loader_dModules.v_normalizeImports dtb_u_u1360) dtb_u_u1329) in (match (v_withSelectors dtb_u_u1315) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1362) -> (let dtb_u_u1364 = (Base_dDiag.C_Check_ErrC (dtb_u_u1362)) in dtb_u_u1364)
  | Base_dDiag.C_Check_OkC (dtb_u_u1366) -> (match (((((((v_computeExports dtb_u_u1360) dtb_u_u1322) dtb_u_u1312) dtb_u_u1361) dtb_u_u1315) dtb_u_u1316) dtb_u_u1317) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1367) -> (let dtb_u_u1369 = (Base_dDiag.C_Check_ErrC (dtb_u_u1367)) in dtb_u_u1369)
  | Base_dDiag.C_Check_OkC (dtb_u_u1371) -> (let dtb_u_u1372 = dtb_u_u1314 in (let dtb_u_u1374 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1293)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1347; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1322; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1293); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1361; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1347; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1366; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1371; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1372; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1361) ((B_dData_dList.v_append dtb_u_u1324) dtb_u_u1317)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1322) dtb_u_u1318); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1371); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1311; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1366) }, dtb_u_u1360)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1293); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1293); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1374))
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
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Obj.magic (((((v_loadProjectSourceWithPreloaded dtb_u_u1290) dtb_u_u1293) dtb_u_u1294) dtb_u_u1295) dtb_u_u1296)) dtb_u_u1301)
  | _ -> failwith "DT: impossible branch"
))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))))

# 1098 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSourceWithPreloaded_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (preloaded : Loader_dModules.t_Module B_dData_dList.t_List) _u_ueffTok -> (if (Loader_dModules.v_isEntryModulePath label) then ((Obj.magic (((((v_loadProjectSourceWithPreloaded nFs) ctx) label) source) preloaded)) _u_ueffTok) else (let dtb_u_u1304 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1304 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1305) -> (let dtb_u_u1307 = (Base_dDiag.C_Check_ErrC (dtb_u_u1305)) in dtb_u_u1307)
  | Base_dDiag.C_Check_OkC (dtb_u_u1309) -> (let dtb_u_u1310 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1309) in (let dtb_u_u1311 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1309) in (let dtb_u_u1312 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileModDecl in (let dtb_u_u1313 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileImports in (let dtb_u_u1314 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileFixities in (let dtb_u_u1315 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileDecls in (let dtb_u_u1316 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileExports in (let dtb_u_u1317 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileReexports in (let dtb_u_u1318 = (dtb_u_u1310).Frontend_dAst.f_SourceFile_sourceFileOpacity in (let dtb_u_u1319 = (v_rootSetFor ctx) in (let dtb_u_u1320 = dtb_u_u1312 in (match dtb_u_u1320 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1321) -> (match dtb_u_u1321 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1322; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1323; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1324; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1325; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1326; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1327; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1328 } -> (let dtb_u_u1329 = ((v_namespaceImportsOf dtb_u_u1313) dtb_u_u1317) in (match ((Loader_dModules.v_validateImports dtb_u_u1322) dtb_u_u1329) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1330) -> (let dtb_u_u1332 = (Base_dDiag.C_Check_ErrC (dtb_u_u1330)) in dtb_u_u1332)
  | Base_dDiag.C_Check_OkC (dtb_u_u1334) -> (let dtb_u_u1342 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) dtb_u_u1322) dtb_u_u1329) _u_ueffTok) in (match dtb_u_u1342 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1343) -> (let dtb_u_u1345 = (Base_dDiag.C_Check_ErrC (dtb_u_u1343)) in dtb_u_u1345)
  | Base_dDiag.C_Check_OkC (dtb_u_u1347) -> (let dtb_u_u1355 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1319) (Frontend_dPackages_dPkg.v_contextPackageName ctx)) (Loader_dModules.v_isAppSourcePath label)) preloaded) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1329) dtb_u_u1347)) _u_ueffTok) in (match dtb_u_u1355 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1356) -> (let dtb_u_u1358 = (Base_dDiag.C_Check_ErrC (dtb_u_u1356)) in dtb_u_u1358)
  | Base_dDiag.C_Check_OkC (dtb_u_u1360) -> (let dtb_u_u1361 = ((Loader_dModules.v_normalizeImports dtb_u_u1360) dtb_u_u1329) in (match (v_withSelectors dtb_u_u1315) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1362) -> (let dtb_u_u1364 = (Base_dDiag.C_Check_ErrC (dtb_u_u1362)) in dtb_u_u1364)
  | Base_dDiag.C_Check_OkC (dtb_u_u1366) -> (match (((((((v_computeExports dtb_u_u1360) dtb_u_u1322) dtb_u_u1312) dtb_u_u1361) dtb_u_u1315) dtb_u_u1316) dtb_u_u1317) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1367) -> (let dtb_u_u1369 = (Base_dDiag.C_Check_ErrC (dtb_u_u1367)) in dtb_u_u1369)
  | Base_dDiag.C_Check_OkC (dtb_u_u1371) -> (let dtb_u_u1372 = dtb_u_u1314 in (let dtb_u_u1374 = ((v_withLayerCheck (Frontend_dPackages_dPkg.v_contextAllRoots ctx)) { Loader_dModules.f_Project_projectEntryDecls = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryImports = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectImplicitImports = dtb_u_u1347; Loader_dModules.f_Project_projectModules = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = dtb_u_u1322; Loader_dModules.f_Module_modulePackageOf = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Module_moduleImportsOf = dtb_u_u1361; Loader_dModules.f_Module_moduleImplicitImportsOf = dtb_u_u1347; Loader_dModules.f_Module_moduleDeclsOf = dtb_u_u1366; Loader_dModules.f_Module_moduleExportsOf = dtb_u_u1371; Loader_dModules.f_Module_moduleFixitiesOf = dtb_u_u1372; Loader_dModules.f_Module_moduleReexportsOf = ((Loader_dModules.v_reexportedImportNames dtb_u_u1361) ((B_dData_dList.v_append dtb_u_u1324) dtb_u_u1317)); Loader_dModules.f_Module_moduleOpaqueOf = ((v_opaqueNamesOf dtb_u_u1322) dtb_u_u1318); Loader_dModules.f_Module_moduleExportIndexOf = (Loader_dModules.v_exportIndexOf dtb_u_u1371); Loader_dModules.f_Module_moduleFixFactsOf = dtb_u_u1311; Loader_dModules.f_Module_moduleHasInstances = (v_anyInstanceDecl dtb_u_u1366) }, dtb_u_u1360)); Loader_dModules.f_Project_projectEntryPkg = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryFixities = B_dData_dList.C_List_Nil; Loader_dModules.f_Project_projectEntryName = (Frontend_dPackages_dPkg.v_contextPackageName ctx); Loader_dModules.f_Project_projectEntryModule = ""; Loader_dModules.f_Project_projectEntryFacts = Frontend_dCst.v_emptyFixityFacts }) in dtb_u_u1374))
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

# 1094 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) -> (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil))

# 1094 "Vuna/Compiler/Loader/Flatten.vuna"
let v_loadModuleSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> ((Obj.magic (((((v_loadModuleSourceWithPreloaded nFs) ctx) label) source) B_dData_dList.C_List_Nil)) _u_ueffTok))

# 1172 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed = (fun (dtb_u_u1382 : string) (dtb_u_u1385 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1386 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1387 : string) (dtb_u_u1388 : Frontend_dAst.t_SourceFile) -> (match dtb_u_u1388 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1389; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1390; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1391; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1392; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1393; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1394; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1395 } -> (let dtb_u_u1396 = ((v_namespaceImportsOf dtb_u_u1390) dtb_u_u1394) in (let dtb_u_u1397 = (let dtb_u_u1432 = dtb_u_u1389 in (match dtb_u_u1432 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1433) -> (match dtb_u_u1433 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1434; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1435; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1436; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1437; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1438; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1439; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1440 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1434; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1434 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1387; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1398 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1397) in (let dtb_u_u1399 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1397) in (let dtb_u_u1400 = (v_rootSetFor dtb_u_u1385) in (match ((Loader_dModules.v_validateImports dtb_u_u1398) dtb_u_u1396) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1401) -> (let dtb_u_u1403 = (Base_dDiag.C_Check_ErrC (dtb_u_u1401)) in (Obj.repr ((fun (dtb_u_u1404 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u1403))))
  | Base_dDiag.C_Check_OkC (dtb_u_u1405) -> (Obj.repr ((fun (dtb_u_u1410 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1413 = ((((((v_implicitPrelude_u_udirect dtb_u_u1382) (Frontend_dPackages_dPkg.v_contextAllRoots dtb_u_u1385)) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1385)) dtb_u_u1399) dtb_u_u1396) dtb_u_u1410) in (match dtb_u_u1413 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1414) -> (let dtb_u_u1416 = (Base_dDiag.C_Check_ErrC (dtb_u_u1414)) in dtb_u_u1416)
  | Base_dDiag.C_Check_OkC (dtb_u_u1418) -> (let dtb_u_u1426 = (((((((((v_loadAll_u_udirect dtb_u_u1382) v_loaderFuel) dtb_u_u1400) (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u1385)) (Loader_dModules.v_isAppSourcePath dtb_u_u1387)) dtb_u_u1386) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1396) dtb_u_u1418)) dtb_u_u1410) in (let dtb_u_u1428 = (match dtb_u_u1426 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1430) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1430))
  | Base_dDiag.C_Check_OkC (dtb_u_u1431) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1431; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1431) ((B_dData_dList.v_append dtb_u_u1396) dtb_u_u1418)) dtb_u_u1391) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1428))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1172 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesFromParsed_u_udirect = (fun (nFs : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : Frontend_dAst.t_SourceFile) _u_ueffTok -> (match mc3 with
  | { Frontend_dAst.f_SourceFile_sourceFileModDecl = dtb_u_u1389; Frontend_dAst.f_SourceFile_sourceFileImports = dtb_u_u1390; Frontend_dAst.f_SourceFile_sourceFileFixities = dtb_u_u1391; Frontend_dAst.f_SourceFile_sourceFileDecls = dtb_u_u1392; Frontend_dAst.f_SourceFile_sourceFileExports = dtb_u_u1393; Frontend_dAst.f_SourceFile_sourceFileReexports = dtb_u_u1394; Frontend_dAst.f_SourceFile_sourceFileOpacity = dtb_u_u1395 } -> (let dtb_u_u1396 = ((v_namespaceImportsOf dtb_u_u1390) dtb_u_u1394) in (let dtb_u_u1397 = (let dtb_u_u1432 = dtb_u_u1389 in (match dtb_u_u1432 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u1433) -> (match dtb_u_u1433 with
  | { Frontend_dAst.f_ModDecl_modDeclName = dtb_u_u1434; Frontend_dAst.f_ModDecl_modDeclHasExportList = dtb_u_u1435; Frontend_dAst.f_ModDecl_modDeclExportItems = dtb_u_u1436; Frontend_dAst.f_ModDecl_modDeclExports = dtb_u_u1437; Frontend_dAst.f_ModDecl_modDeclReexports = dtb_u_u1438; Frontend_dAst.f_ModDecl_modDeclOpacity = dtb_u_u1439; Frontend_dAst.f_ModDecl_modDeclRef = dtb_u_u1440 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1434; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u1434 }
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = "" }
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u1398 = (B_dData_dTuple_dOps.v_firstOf dtb_u_u1397) in (let dtb_u_u1399 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u1397) in (let dtb_u_u1400 = (v_rootSetFor mc0) in (match ((Loader_dModules.v_validateImports dtb_u_u1398) dtb_u_u1396) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1401) -> (let dtb_u_u1403 = (Base_dDiag.C_Check_ErrC (dtb_u_u1401)) in dtb_u_u1403)
  | Base_dDiag.C_Check_OkC (dtb_u_u1405) -> (let dtb_u_u1413 = ((((((v_implicitPrelude_u_udirect nFs) (Frontend_dPackages_dPkg.v_contextAllRoots mc0)) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) dtb_u_u1399) dtb_u_u1396) _u_ueffTok) in (match dtb_u_u1413 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1414) -> (let dtb_u_u1416 = (Base_dDiag.C_Check_ErrC (dtb_u_u1414)) in dtb_u_u1416)
  | Base_dDiag.C_Check_OkC (dtb_u_u1418) -> (let dtb_u_u1426 = (((((((((v_loadAll_u_udirect nFs) v_loaderFuel) dtb_u_u1400) (Frontend_dPackages_dPkg.v_contextPackageName mc0)) (Loader_dModules.v_isAppSourcePath mc2)) mc1) B_dData_dList.C_List_Nil) ((B_dData_dList.v_append dtb_u_u1396) dtb_u_u1418)) _u_ueffTok) in (let dtb_u_u1428 = (match dtb_u_u1426 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1430) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1430))
  | Base_dDiag.C_Check_OkC (dtb_u_u1431) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u1431; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_fixitiesVisibleFrom dtb_u_u1431) ((B_dData_dList.v_append dtb_u_u1396) dtb_u_u1418)) dtb_u_u1391) }))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1428))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))

# 1160 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn = (fun (dtb_u_u1441 : string) (dtb_u_u1444 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1445 : Loader_dModules.t_Module B_dData_dList.t_List) (dtb_u_u1446 : string) (dtb_u_u1447 : string) -> (Obj.repr ((fun (dtb_u_u1452 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1455 = (((((v_parseFileWithPathMode_u_udirect dtb_u_u1441) Frontend_dParser_dSupport.C_ParseMode_PmTool) dtb_u_u1446) dtb_u_u1447) dtb_u_u1452) in (match dtb_u_u1455 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1456) -> (let dtb_u_u1458 = (Base_dDiag.C_Check_ErrC (dtb_u_u1456)) in dtb_u_u1458)
  | Base_dDiag.C_Check_OkC (dtb_u_u1460) -> ((Obj.magic (((((v_fixitiesFromParsed dtb_u_u1441) dtb_u_u1444) dtb_u_u1445) dtb_u_u1446) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1460))) dtb_u_u1452)
  | _ -> failwith "DT: impossible branch"
))))))

# 1160 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSourceIn_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (modules0 : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1455 = (((((v_parseFileWithPathMode_u_udirect nFs) Frontend_dParser_dSupport.C_ParseMode_PmTool) label) source) _u_ueffTok) in (match dtb_u_u1455 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1456) -> (let dtb_u_u1458 = (Base_dDiag.C_Check_ErrC (dtb_u_u1456)) in dtb_u_u1458)
  | Base_dDiag.C_Check_OkC (dtb_u_u1460) -> ((Obj.magic (((((v_fixitiesFromParsed nFs) ctx) modules0) label) (B_dData_dTuple_dOps.v_firstOf dtb_u_u1460))) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)))

# 1202 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource = (fun (dtb_u_u1461 : string) (dtb_u_u1464 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u1465 : string) (dtb_u_u1466 : string) -> (Obj.repr ((fun (dtb_u_u1471 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u1474 = ((((((v_fixitiesForSourceIn_u_udirect dtb_u_u1461) dtb_u_u1464) B_dData_dList.C_List_Nil) dtb_u_u1465) dtb_u_u1466) dtb_u_u1471) in (let dtb_u_u1476 = (match dtb_u_u1474 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1478) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1478))
  | Base_dDiag.C_Check_OkC (dtb_u_u1479) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1479)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1476))))))

# 1202 "Vuna/Compiler/Loader/Flatten.vuna"
let v_fixitiesForSource_u_udirect = (fun (nFs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) _u_ueffTok -> (let dtb_u_u1474 = ((((((v_fixitiesForSourceIn_u_udirect nFs) ctx) B_dData_dList.C_List_Nil) label) source) _u_ueffTok) in (let dtb_u_u1476 = (match dtb_u_u1474 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u1478) -> (Base_dDiag.C_Check_ErrC (dtb_u_u1478))
  | Base_dDiag.C_Check_OkC (dtb_u_u1479) -> (Base_dDiag.C_Check_OkC ((B_dData_dTuple_dOps.v_secondOf dtb_u_u1479)))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u1476)))

# 1396 "Vuna/Compiler/Loader/Flatten.vuna"
let v_importRemovalEdit = (fun (imp : Frontend_dAst.t_Import) -> { Base_dDiag.f_DiagEdit_editSpan = (Frontend_dAst.v_importSpan imp); Base_dDiag.f_DiagEdit_editNewText = "" })

# 1319 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportDiag = (fun (imp : Frontend_dAst.t_Import) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = ("remove unused import " ^ (imp).Frontend_dAst.f_Import_importName); Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ((v_importRemovalEdit imp), B_dData_dList.C_List_Nil)) }) (((Base_dDiagnostics_dWarning.v_warnDiagAt (Frontend_dAst.v_importSpan imp)) (Base_dDiagnostics_dWarning.C_WarnErr_UnusedImport ((imp).Frontend_dAst.f_Import_importName))) (B_dData_dVec.C_Vec__x58__x58_ ((imp).Frontend_dAst.f_Import_importName, B_dData_dVec.C_Vec_Nil)))))

# 1408 "Vuna/Compiler/Loader/Flatten.vuna"
let v_expandGlobalName = (fun (n : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify n) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__628) -> (match dtb__628 with
  | Frontend_dReserved.C_Reserved_RsFieldSel (dtb__629, dtb__630) -> (B_dData_dList.C_List__x58__x58_ (dtb__629, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoIgnore (dtb__631) -> (B_dData_dList.C_List__x58__x58_ (dtb__631, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsDoBind (dtb__632) -> (B_dData_dList.C_List__x58__x58_ (dtb__632, B_dData_dList.C_List_Nil))
  | Frontend_dReserved.C_Reserved_RsOverCtor (dtb__633, dtb__634) -> dtb__634
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (n, B_dData_dList.C_List_Nil))
)))

# 1419 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exportTargetOf = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 1423 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_anyTargetIn = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__635, dtb__636) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__635) mc0) then true else ((v_anyTargetIn mc0) dtb__636))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1308 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_unusedImportWarningsGo = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__637, dtb__638) -> ((Base_dCommon.v_bind ((Loader_dModules.v_exportsOf mc0) (Frontend_dAst.v_importName dtb__637))) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let used = (if (if (if (if ((B_dData_dList.v_memName (Frontend_dAst.v_importName dtb__637)) mc4) then true else ((v_anyTargetIn mc1) ((B_dData_dList.v_map v_exportTargetOf) es))) then true else (((v_importProvidesUsedFixity mc2) mc0) dtb__637)) then true else (((v_importProvidesDeclaredFixity mc3) mc0) dtb__637)) then true else ((v_moduleDeclaresInstance mc0) dtb__637)) in ((Base_dCommon.v_bind ((((((v_unusedImportWarningsGo mc0) mc1) mc2) mc3) mc4) dtb__638)) (fun (more : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((if used then more else (B_dData_dList.C_List__x58__x58_ ((v_unusedImportDiag dtb__637), more))))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1433 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declExtraNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DRecord (dtb__639, dtb__640, dtb__641, dtb__642, dtb__643, dtb__644, dtb__645) -> dtb__642
  | Frontend_dAst.C_Decl_DData (dtb__646, dtb__647, dtb__648, dtb__649, dtb__650, dtb__651, dtb__652, dtb__653, dtb__654, dtb__655) -> dtb__650
  | _ -> B_dData_dList.C_List_Nil
))

# 1438 "Vuna/Compiler/Loader/Flatten.vuna"
let v_exprRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__656, dtb__657) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__658, dtb__659) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__660, dtb__661, dtb__662) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__663, dtb__664, dtb__665) -> (B_dData_dList.C_List__x58__x58_ (dtb__663, mc0))
  | Frontend_dAst.C_Expr_EField (dtb__666, dtb__667, dtb__668) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__669, dtb__670, dtb__671, dtb__672) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__673, dtb__674, dtb__675) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__676, dtb__677, dtb__678, dtb__679) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__680, dtb__681, dtb__682, dtb__683, dtb__684, dtb__685) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__686, dtb__687, dtb__688) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__689, dtb__690, dtb__691) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__692, dtb__693) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__694, dtb__695) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__696, dtb__697) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__698, dtb__699) -> (B_dData_dList.C_List__x58__x58_ (dtb__698, mc0))
  | _ -> failwith "DT: impossible branch"
))

# 1455 "Vuna/Compiler/Loader/Flatten.vuna"
let v_patRefStep = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Pat) -> (match mc1 with
  | Frontend_dAst.C_Pat_PRecord (dtb__700, dtb__701, dtb__702) -> (B_dData_dList.C_List__x58__x58_ (dtb__700, mc0))
  | Frontend_dAst.C_Pat_PStr (dtb__703, dtb__704) -> mc0
  | Frontend_dAst.C_Pat_PInt (dtb__705, dtb__706) -> mc0
  | Frontend_dAst.C_Pat_PCon (dtb__707, dtb__708, dtb__709) -> (B_dData_dList.C_List__x58__x58_ (dtb__707, mc0))
  | Frontend_dAst.C_Pat_PWild (dtb__710) -> mc0
  | Frontend_dAst.C_Pat_PAs (dtb__711, dtb__712, dtb__713) -> mc0
  | Frontend_dAst.C_Pat_PVar (dtb__714, dtb__715) -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1430 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declRefNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_append ((((Frontend_dAstWalk.v_foldDecl v_exprRefStep) v_patRefStep) B_dData_dList.C_List_Nil) d)) (v_declExtraNames d)))

# 1401 "Vuna/Compiler/Loader/Flatten.vuna"
let v_declGlobalNames = (fun (d : Frontend_dAst.t_Decl) -> ((B_dData_dList.v_concatMap v_expandGlobalName) (v_declRefNames d)))

# 1265 "Vuna/Compiler/Loader/Flatten.vuna"
let v_unusedImportWarnings = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (sourceDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (reexports : string B_dData_dList.t_List) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.names") (fun (_u : int) -> (let sourceRefs = ((B_dData_dList.v_concatMap v_declRefNames) sourceDecls) in (let interpRef = (if ((B_dData_dList.v_memName "interp") sourceRefs) then true else ((B_dData_dList.v_memName Base_dIntrinsics.v_interpMethodName) sourceRefs)) in (let names0 = ((B_dData_dList.v_concatMap v_declGlobalNames) decls) in (let names = (if interpRef then names0 else ((B_dData_dList.v_filter (fun (n : string) -> (n <> Base_dIntrinsics.v_interpMethodName))) names0)) in (let nameSet = (B_dContainer_dHashMap.v_ofNames names) in (let fixitySet = (B_dContainer_dHashMap.v_ofNames ((v_visibleFixityOps modules) imports)) in ((Base_dObs.v_obsCheck "vuna.resolve.warn.sources") (fun (_u : int) -> ((Base_dObs.v_obsCheck "vuna.resolve.warn.imports") (fun (_u : int) -> (let sourceNames = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_filter (fun (n : string) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) fixitySet))) sourceRefs)) in ((((((v_unusedImportWarningsGo modules) nameSet) sourceNames) decls) reexports) imports)))))))))))))))

# 1251 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveModuleGo = (fun (release : bool) (m : Loader_dModules.t_Module) (rest : Loader_dModules.t_Module B_dData_dList.t_List) (declsR : Frontend_dAst.t_Decl B_dData_dList.t_List Base_dDiag.t_Check) -> ((Base_dCommon.v_bind declsR) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let modules2 = (B_dData_dList.C_List__x58__x58_ ({ Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = decls3; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }, rest)) in (let ns = ((Base_dObs.v_obsPure "vuna.resolve.ns") (fun (_u : int) -> ((((Loader_dResolve.v_namespacesOfWith release) modules2) decls3) (Loader_dModules.v_moduleAllImportsOf m)))) in ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.module") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveProgram modules2) (Loader_dModules.v_moduleNameOf m)) (Loader_dModules.v_moduleNameOf m)) ns) (Loader_dModules.v_moduleAllImportsOf m)) decls3)))) (fun (d1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings modules2) (m).Loader_dModules.f_Module_moduleImportsOf) d1) decls3) (Loader_dModules.v_moduleReexportsOf m))))) (fun (warns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Loader_dModules.f_Module_moduleNameOf = (Loader_dModules.v_moduleNameOf m); Loader_dModules.f_Module_modulePackageOf = (Loader_dModules.v_modulePackageOf m); Loader_dModules.f_Module_moduleImportsOf = (m).Loader_dModules.f_Module_moduleImportsOf; Loader_dModules.f_Module_moduleImplicitImportsOf = (m).Loader_dModules.f_Module_moduleImplicitImportsOf; Loader_dModules.f_Module_moduleDeclsOf = d1; Loader_dModules.f_Module_moduleExportsOf = (m).Loader_dModules.f_Module_moduleExportsOf; Loader_dModules.f_Module_moduleFixitiesOf = (Loader_dModules.v_moduleFixitiesOf m); Loader_dModules.f_Module_moduleReexportsOf = (Loader_dModules.v_moduleReexportsOf m); Loader_dModules.f_Module_moduleOpaqueOf = (Loader_dModules.v_moduleOpaqueOf m); Loader_dModules.f_Module_moduleExportIndexOf = (m).Loader_dModules.f_Module_moduleExportIndexOf; Loader_dModules.f_Module_moduleFixFactsOf = (m).Loader_dModules.f_Module_moduleFixFactsOf; Loader_dModules.f_Module_moduleHasInstances = (m).Loader_dModules.f_Module_moduleHasInstances }; B_dData_dTuple.f_Tuple2_t2_u1 = warns })))))))))))

# 1237 "Vuna/Compiler/Loader/Flatten.vuna"
let rec v_resolveModulesKeep = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Module B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__716, dtb__717) -> (if ((B_dData_dList.v_memName (Loader_dModules.v_moduleNameOf dtb__716)) mc1) then ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__717)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__716, (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p2) })))) else ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf (dtb__716).Loader_dModules.f_Module_moduleFixFactsOf) ((v_moduleFixitiesVisible (B_dData_dList.C_List__x58__x58_ (dtb__716, dtb__717))) dtb__716))) (Loader_dModules.v_moduleDeclsOf dtb__716))))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_resolveModuleGo mc0) dtb__716) dtb__717) ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls (Loader_dModules.v_moduleNameOf dtb__716)) decls2))))) (fun (p : (Loader_dModules.t_Module, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__717)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf p2))); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (B_dData_dTuple_dOps.v_secondOf p2)) })))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1226 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectKeeping = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : Loader_dModules.t_Project) -> (match mc2 with
  | { Loader_dModules.f_Project_projectEntryDecls = dtb__718; Loader_dModules.f_Project_projectEntryImports = dtb__719; Loader_dModules.f_Project_projectImplicitImports = dtb__720; Loader_dModules.f_Project_projectModules = dtb__721; Loader_dModules.f_Project_projectEntryPkg = dtb__722; Loader_dModules.f_Project_projectEntryFixities = dtb__723; Loader_dModules.f_Project_projectEntryName = dtb__724; Loader_dModules.f_Project_projectEntryModule = dtb__725; Loader_dModules.f_Project_projectEntryFacts = dtb__726 } -> (let projectFixities = ((v_dedupeFixitiesOf dtb__721) dtb__723) in (let entryVisible = (((v_fixitiesVisibleFrom dtb__721) ((B_dData_dList.v_append dtb__719) dtb__720)) dtb__723) in ((Base_dCommon.v_bind (Loader_dFixity.v_checkUniqueFixities projectFixities)) (fun (_u : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.reorder") (fun (_u : int) -> ((Loader_dFixity.v_reorderProgram ((Loader_dFixity.v_tableOf dtb__726) entryVisible)) dtb__718)))) (fun (decls2 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.expand") (fun (_u : int) -> ((Loader_dExpand.v_expandDecls dtb__724) decls2)))) (fun (decls3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.entry") (fun (_u : int) -> ((((((Loader_dResolve.v_resolveEntry mc0) dtb__721) dtb__722) dtb__725) ((B_dData_dList.v_append dtb__719) dtb__720)) decls3)))) (fun (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.resolve.warn") (fun (_u : int) -> (((((v_unusedImportWarnings dtb__721) dtb__719) entryDecls) decls3) B_dData_dList.C_List_Nil)))) (fun (entryWarns : Base_dDiag.t_Diagnostic B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_resolveModulesKeep mc0) mc1) dtb__721)) (fun (p2 : (Loader_dModules.t_Module B_dData_dList.t_List, Base_dDiag.t_Diagnostic B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((B_dData_dList.v_append entryWarns) (B_dData_dTuple_dOps.v_secondOf p2)); B_dData_dTuple.f_Tuple3_t3_u1 = entryDecls; B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_firstOf p2) }))))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1214 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProject = (fun (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping false) B_dData_dList.C_List_Nil) project))

# 1218 "Vuna/Compiler/Loader/Flatten.vuna"
let v_resolveProjectWith = (fun (release : bool) (project : Loader_dModules.t_Project) -> (((v_resolveProjectKeeping release) B_dData_dList.C_List_Nil) project))

# 732 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsLib = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__727; f_RootSet_rootsDep = dtb__728; f_RootSet_rootsEntry = dtb__729; f_RootSet_rsEntryModule = dtb__730; f_RootSet_rsPackageName = dtb__731 } -> dtb__727
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsDep = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__732; f_RootSet_rootsDep = dtb__733; f_RootSet_rootsEntry = dtb__734; f_RootSet_rsEntryModule = dtb__735; f_RootSet_rsPackageName = dtb__736 } -> dtb__733
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rootsEntry = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__737; f_RootSet_rootsDep = dtb__738; f_RootSet_rootsEntry = dtb__739; f_RootSet_rsEntryModule = dtb__740; f_RootSet_rsPackageName = dtb__741 } -> dtb__739
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsEntryModule = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__742; f_RootSet_rootsDep = dtb__743; f_RootSet_rootsEntry = dtb__744; f_RootSet_rsEntryModule = dtb__745; f_RootSet_rsPackageName = dtb__746 } -> dtb__745
  | _ -> failwith "DT: impossible branch"
))

# 739 "Vuna/Compiler/Loader/Flatten.vuna"
let v_rsPackageName = (fun (p : t_RootSet) -> (match p with
  | { f_RootSet_rootsLib = dtb__747; f_RootSet_rootsDep = dtb__748; f_RootSet_rootsEntry = dtb__749; f_RootSet_rsEntryModule = dtb__750; f_RootSet_rsPackageName = dtb__751 } -> dtb__751
  | _ -> failwith "DT: impossible branch"
))
