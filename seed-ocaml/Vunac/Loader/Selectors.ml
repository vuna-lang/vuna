open Vuna_runtime
type t_SelectorRecord = { f_SelectorRecord_srName : string; f_SelectorRecord_srParams : string Core.t_List; f_SelectorRecord_srFields : Frontend_dAst.t_Field Core.t_List; f_SelectorRecord_srClaim : bool; f_SelectorRecord_srLinear : bool; f_SelectorRecord_srRef : Frontend_dAst.t_NodeRef }

# 24 "Vunac/Loader/Selectors.vuna"
let v_selectorDerivingName = "Selectors"

# 40 "Vunac/Loader/Selectors.vuna"
let rec v_findSelectorRecord = (fun (mc0 : string) (mc1 : t_SelectorRecord Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((dtb__0).f_SelectorRecord_srName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findSelectorRecord mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vunac/Loader/Selectors.vuna"
let[@tail_mod_cons] rec v_selectorRecords = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | Frontend_dAst.C_Decl_DRecord (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8, dtb__9, dtb__10) -> (Core.C_List__x58__x58_ ({ f_SelectorRecord_srName = dtb__4; f_SelectorRecord_srParams = dtb__5; f_SelectorRecord_srFields = dtb__6; f_SelectorRecord_srClaim = ((B_dData_dList.v_memName v_selectorDerivingName) dtb__7); f_SelectorRecord_srLinear = dtb__9; f_SelectorRecord_srRef = dtb__10 }, (v_selectorRecords dtb__3)))
  | _ -> (v_selectorRecords dtb__3)
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vunac/Loader/Selectors.vuna"
let rec v_checkDataSelectors = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__11 with
  | Frontend_dAst.C_Decl_DData (dtb__13, dtb__14, dtb__15, dtb__16, dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22) -> (if ((B_dData_dList.v_memName v_selectorDerivingName) dtb__17) then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan dtb__22)) (Base_dErrorCatalog_dResolve.C_RnError_SelectorNotRecord (dtb__13))) dtb__13) else (v_checkDataSelectors dtb__12))
  | _ -> (v_checkDataSelectors dtb__12)
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vunac/Loader/Selectors.vuna"
let[@tail_mod_cons] rec v_classMethodNames = (fun (mc0 : Frontend_dAst.t_ClassMethod Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (Core.C_List__x58__x58_ ((dtb__23).Frontend_dAst.f_ClassMethod_classMethodName, (v_classMethodNames dtb__24)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vunac/Loader/Selectors.vuna"
let[@tail_mod_cons] rec v_ctorNames = (fun (mc0 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__25, dtb__26) -> (Core.C_List__x58__x58_ ((dtb__25).Frontend_dAst.f_Ctor_ctorName, (v_ctorNames dtb__26)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Loader/Selectors.vuna"
let v_declTopNames = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__27, dtb__28, dtb__29, dtb__30) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__31, dtb__32, dtb__33, dtb__34, dtb__35, dtb__36, dtb__37, dtb__38, dtb__39, dtb__40) -> (Core.C_List__x58__x58_ (dtb__31, (v_ctorNames dtb__34)))
  | Frontend_dAst.C_Decl_DRecord (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47) -> (Core.C_List__x58__x58_ (dtb__41, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DClass (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> (Core.C_List__x58__x58_ (dtb__48, (v_classMethodNames dtb__51)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__53, dtb__54, dtb__55) -> (Core.C_List__x58__x58_ (dtb__53, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DFun (dtb__56, dtb__57, dtb__58, dtb__59) -> (Core.C_List__x58__x58_ (dtb__56, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__60, dtb__61, dtb__62, dtb__63) -> (Core.C_List__x58__x58_ (dtb__60, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vunac/Loader/Selectors.vuna"
let rec v_topLevelNames = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> ((B_dData_dList.v_append (v_declTopNames dtb__64)) (v_topLevelNames dtb__65))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vunac/Loader/Selectors.vuna"
let[@tail_mod_cons] rec v_fieldNamesOf = (fun (mc0 : Frontend_dAst.t_Field Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__66, dtb__67) -> (Core.C_List__x58__x58_ ((dtb__66).Frontend_dAst.f_Field_fieldName, (v_fieldNamesOf dtb__67)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vunac/Loader/Selectors.vuna"
let v_recordFieldNames = (fun (r : t_SelectorRecord) -> (v_fieldNamesOf (r).f_SelectorRecord_srFields))

# 105 "Vunac/Loader/Selectors.vuna"
let rec v_fieldOwnerCount = (fun (mc0 : t_SelectorRecord Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (if ((B_dData_dList.v_memName mc1) (v_recordFieldNames dtb__68)) then (1 + ((v_fieldOwnerCount dtb__69) mc1)) else ((v_fieldOwnerCount dtb__69) mc1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vunac/Loader/Selectors.vuna"
let v_fieldNameSelected = (fun (all : t_SelectorRecord Core.t_List) (r : t_SelectorRecord) (fieldName : string) -> (if (Core.v_not (r).f_SelectorRecord_srLinear) then (if (r).f_SelectorRecord_srClaim then true else (((v_fieldOwnerCount all) fieldName) = 1)) else false))

# 36 "Vunac/Loader/Selectors.vuna"
let v_selectedFieldNamesOf = (fun (all : t_SelectorRecord Core.t_List) (r : t_SelectorRecord) -> (if (r).f_SelectorRecord_srLinear then Core.C_List_Nil else ((B_dData_dList.v_filter ((v_fieldNameSelected all) r)) (v_recordFieldNames r))))

# 28 "Vunac/Loader/Selectors.vuna"
let v_selectedFieldNames = (fun (decls : Frontend_dAst.t_Decl Core.t_List) (recordName : string) -> (let all = (v_selectorRecords decls) in (match ((v_findSelectorRecord recordName) all) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> ((v_selectedFieldNamesOf all) dtb__70)
  | _ -> failwith "DT: impossible branch"
)))

# 113 "Vunac/Loader/Selectors.vuna"
let rec v_fieldClaimCount = (fun (mc0 : t_SelectorRecord Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__71, dtb__72) -> (if (if (dtb__71).f_SelectorRecord_srClaim then ((B_dData_dList.v_memName mc1) (v_recordFieldNames dtb__71)) else false) then (1 + ((v_fieldClaimCount dtb__72) mc1)) else ((v_fieldClaimCount dtb__72) mc1))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vunac/Loader/Selectors.vuna"
let[@tail_mod_cons] rec v_ownersOf = (fun (mc0 : t_SelectorRecord Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__73, dtb__74) -> (if ((B_dData_dList.v_memName mc1) (v_recordFieldNames dtb__73)) then (Core.C_List__x58__x58_ ((dtb__73).f_SelectorRecord_srName, ((v_ownersOf dtb__74) mc1))) else ((v_ownersOf dtb__74) mc1))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vunac/Loader/Selectors.vuna"
let rec v_joinWithComma = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) dtb__76) Core.C_List_Nil) then dtb__75 else (String.concat "" [dtb__75; ", "; (v_joinWithComma dtb__76)]))
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vunac/Loader/Selectors.vuna"
let v_ownersText = (fun (recs : t_SelectorRecord Core.t_List) (fieldName : string) -> (v_joinWithComma ((v_ownersOf recs) fieldName)))

# 201 "Vunac/Loader/Selectors.vuna"
let rec v_paramPis = (fun (mc0 : string Core.t_List) (mc1 : Frontend_dAst.t_NodeRef) (mc2 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (Frontend_dAst.C_Expr_EPi (dtb__77, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", mc1)), (((v_paramPis dtb__78) mc1) mc2), mc1))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vunac/Loader/Selectors.vuna"
let v_recordTypeExpr = (fun (r : t_SelectorRecord) -> (match (r).f_SelectorRecord_srParams with
  | Core.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((r).f_SelectorRecord_srName, (r).f_SelectorRecord_srRef))
  | dtb__79 -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((r).f_SelectorRecord_srName, (r).f_SelectorRecord_srRef)), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, (r).f_SelectorRecord_srRef)))) dtb__79), (r).f_SelectorRecord_srRef))
))

# 197 "Vunac/Loader/Selectors.vuna"
let v_selectorSigType = (fun (r : t_SelectorRecord) (f : Frontend_dAst.t_Field) -> (((v_paramPis (r).f_SelectorRecord_srParams) (f).Frontend_dAst.f_Field_fieldRef) (Frontend_dAst.C_Expr_EPi ("p", false, B_dData_dMaybe.C_Maybe_Nothing, (v_recordTypeExpr r), (f).Frontend_dAst.f_Field_fieldType, (f).Frontend_dAst.f_Field_fieldRef))))

# 194 "Vunac/Loader/Selectors.vuna"
let v_selectorSigDecl = (fun (r : t_SelectorRecord) (f : Frontend_dAst.t_Field) -> (Frontend_dAst.C_Decl_DSig ((f).Frontend_dAst.f_Field_fieldName, Core.C_List_Nil, ((v_selectorSigType r) f), (f).Frontend_dAst.f_Field_fieldRef)))

# 241 "Vunac/Loader/Selectors.vuna"
let v_selectorArgName = (fun (i : int) -> ("s" ^ (string_of_int i)))

# 244 "Vunac/Loader/Selectors.vuna"
let v_selectorWildName = (fun (i : int) -> ("_s" ^ (string_of_int i)))

# 229 "Vunac/Loader/Selectors.vuna"
let[@tail_mod_cons] rec v_selectorArgPatsRev = (fun (n : int) (selected : int) (ref : Frontend_dAst.t_NodeRef) -> (if (n <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((if ((n - 1) = selected) then (Frontend_dAst.C_Pat_PVar ((v_selectorArgName (n - 1)), ref)) else (Frontend_dAst.C_Pat_PVar ((v_selectorWildName (n - 1)), ref))), (((v_selectorArgPatsRev (n - 1)) selected) ref)))))

# 226 "Vunac/Loader/Selectors.vuna"
let v_selectorArgPats = (fun (n : int) (selected : int) (ref : Frontend_dAst.t_NodeRef) -> (B_dData_dList.v_reverse (((v_selectorArgPatsRev n) selected) ref)))

# 250 "Vunac/Loader/Selectors.vuna"
let rec v_fieldIndexOfGo = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Field Core.t_List) (mc2 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((dtb__80).Frontend_dAst.f_Field_fieldName = mc0) then mc2 else (((v_fieldIndexOfGo mc0) dtb__81) (mc2 + 1)))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vunac/Loader/Selectors.vuna"
let v_fieldIndexOf = (fun (name : string) (fields : Frontend_dAst.t_Field Core.t_List) -> (((v_fieldIndexOfGo name) fields) 0))

# 214 "Vunac/Loader/Selectors.vuna"
let v_selectorFunDecl = (fun (r : t_SelectorRecord) (f : Frontend_dAst.t_Field) -> (let idx = ((v_fieldIndexOf (f).Frontend_dAst.f_Field_fieldName) (r).f_SelectorRecord_srFields) in (Frontend_dAst.C_Decl_DFun ((f).Frontend_dAst.f_Field_fieldName, (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("p", (f).Frontend_dAst.f_Field_fieldRef)), Core.C_List_Nil)), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("p", (f).Frontend_dAst.f_Field_fieldRef)), (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon ((r).f_SelectorRecord_srName, (((v_selectorArgPats (B_dData_dList.v_length (r).f_SelectorRecord_srFields)) idx) (f).Frontend_dAst.f_Field_fieldRef), (f).Frontend_dAst.f_Field_fieldRef)); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_EVar ((v_selectorArgName idx), (f).Frontend_dAst.f_Field_fieldRef)); Frontend_dAst.f_Alt_altRef = (f).Frontend_dAst.f_Field_fieldRef }, Core.C_List_Nil)), (f).Frontend_dAst.f_Field_fieldRef)), (f).Frontend_dAst.f_Field_fieldRef))))

# 168 "Vunac/Loader/Selectors.vuna"
let v_checkOneField = (fun (all : t_SelectorRecord Core.t_List) (r : t_SelectorRecord) (f : Frontend_dAst.t_Field) (topNames : string Core.t_List) -> (let fieldName = (f).Frontend_dAst.f_Field_fieldName in (let owners = ((v_fieldOwnerCount all) fieldName) in (let claims = ((v_fieldClaimCount all) fieldName) in (if (claims > 1) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_nodeRefSpan (r).f_SelectorRecord_srRef)) (Base_dErrorCatalog_dResolve.C_RnError_SelectorConflict (fieldName, ((v_ownersText all) fieldName)))) fieldName) ((v_ownersText all) fieldName)) else (if (if (owners > 1) then (claims = 0) else false) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_nodeRefSpan (r).f_SelectorRecord_srRef)) (Base_dErrorCatalog_dResolve.C_RnError_SelectorShared (fieldName, ((v_ownersText all) fieldName)))) fieldName) ((v_ownersText all) fieldName)) else (if (Core.v_not (((v_fieldNameSelected all) r) fieldName)) then (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) else (if ((B_dData_dList.v_memName fieldName) topNames) then ((((Base_dErrorCatalog_dResolve.v_rnAt2 (Frontend_dAst.v_nodeRefSpan (r).f_SelectorRecord_srRef)) (Base_dErrorCatalog_dResolve.C_RnError_SelectorNameTaken (fieldName, (r).f_SelectorRecord_srName))) fieldName) (r).f_SelectorRecord_srName) else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ (((v_selectorSigDecl r) f), (Core.C_List__x58__x58_ (((v_selectorFunDecl r) f), Core.C_List_Nil))))))))))))))

# 161 "Vunac/Loader/Selectors.vuna"
let rec v_checkFieldClaims = (fun (mc0 : t_SelectorRecord Core.t_List) (mc1 : t_SelectorRecord) (mc2 : Frontend_dAst.t_Field Core.t_List) (mc3 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> ((Base_dCheck.v_bind ((((v_checkOneField mc0) mc1) dtb__82) mc3)) (fun (ds : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind ((((v_checkFieldClaims mc0) mc1) dtb__83) mc3)) (fun (more : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ds) more)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vunac/Loader/Selectors.vuna"
let v_checkRecordClaims = (fun (all : t_SelectorRecord Core.t_List) (r : t_SelectorRecord) (topNames : string Core.t_List) -> (if (r).f_SelectorRecord_srLinear then (if (r).f_SelectorRecord_srClaim then (((Base_dErrorCatalog_dResolve.v_rnAt1 (Frontend_dAst.v_nodeRefSpan (r).f_SelectorRecord_srRef)) (Base_dErrorCatalog_dResolve.C_RnError_SelectorNotRecord ((r).f_SelectorRecord_srName))) (r).f_SelectorRecord_srName) else (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))) else ((((v_checkFieldClaims all) r) (r).f_SelectorRecord_srFields) topNames)))

# 147 "Vunac/Loader/Selectors.vuna"
let rec v_checkClaimsGo = (fun (mc0 : t_SelectorRecord Core.t_List) (mc1 : t_SelectorRecord Core.t_List) (mc2 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> ((Base_dCheck.v_bind (((v_checkRecordClaims mc0) dtb__84) mc2)) (fun (ds : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (((v_checkClaimsGo mc0) dtb__85) mc2)) (fun (more : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ds) more)))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vunac/Loader/Selectors.vuna"
let v_checkClaims = (fun (recs : t_SelectorRecord Core.t_List) (topNames : string Core.t_List) -> (((v_checkClaimsGo recs) recs) topNames))

# 52 "Vunac/Loader/Selectors.vuna"
let v_selectorDecls = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (v_checkDataSelectors decls)) (fun (_u : int) -> ((v_checkClaims (v_selectorRecords decls)) (v_topLevelNames decls)))))

# 15 "Vunac/Loader/Selectors.vuna"
let v_srName = (fun (p : t_SelectorRecord) -> (match p with
  | { f_SelectorRecord_srName = dtb__86; f_SelectorRecord_srParams = dtb__87; f_SelectorRecord_srFields = dtb__88; f_SelectorRecord_srClaim = dtb__89; f_SelectorRecord_srLinear = dtb__90; f_SelectorRecord_srRef = dtb__91 } -> dtb__86
  | _ -> failwith "DT: impossible branch"
))

# 16 "Vunac/Loader/Selectors.vuna"
let v_srParams = (fun (p : t_SelectorRecord) -> (match p with
  | { f_SelectorRecord_srName = dtb__92; f_SelectorRecord_srParams = dtb__93; f_SelectorRecord_srFields = dtb__94; f_SelectorRecord_srClaim = dtb__95; f_SelectorRecord_srLinear = dtb__96; f_SelectorRecord_srRef = dtb__97 } -> dtb__93
  | _ -> failwith "DT: impossible branch"
))

# 17 "Vunac/Loader/Selectors.vuna"
let v_srFields = (fun (p : t_SelectorRecord) -> (match p with
  | { f_SelectorRecord_srName = dtb__98; f_SelectorRecord_srParams = dtb__99; f_SelectorRecord_srFields = dtb__100; f_SelectorRecord_srClaim = dtb__101; f_SelectorRecord_srLinear = dtb__102; f_SelectorRecord_srRef = dtb__103 } -> dtb__100
  | _ -> failwith "DT: impossible branch"
))

# 18 "Vunac/Loader/Selectors.vuna"
let v_srClaim = (fun (p : t_SelectorRecord) -> (match p with
  | { f_SelectorRecord_srName = dtb__104; f_SelectorRecord_srParams = dtb__105; f_SelectorRecord_srFields = dtb__106; f_SelectorRecord_srClaim = dtb__107; f_SelectorRecord_srLinear = dtb__108; f_SelectorRecord_srRef = dtb__109 } -> dtb__107
  | _ -> failwith "DT: impossible branch"
))

# 19 "Vunac/Loader/Selectors.vuna"
let v_srLinear = (fun (p : t_SelectorRecord) -> (match p with
  | { f_SelectorRecord_srName = dtb__110; f_SelectorRecord_srParams = dtb__111; f_SelectorRecord_srFields = dtb__112; f_SelectorRecord_srClaim = dtb__113; f_SelectorRecord_srLinear = dtb__114; f_SelectorRecord_srRef = dtb__115 } -> dtb__114
  | _ -> failwith "DT: impossible branch"
))

# 20 "Vunac/Loader/Selectors.vuna"
let v_srRef = (fun (p : t_SelectorRecord) -> (match p with
  | { f_SelectorRecord_srName = dtb__116; f_SelectorRecord_srParams = dtb__117; f_SelectorRecord_srFields = dtb__118; f_SelectorRecord_srClaim = dtb__119; f_SelectorRecord_srLinear = dtb__120; f_SelectorRecord_srRef = dtb__121 } -> dtb__121
  | _ -> failwith "DT: impossible branch"
))
