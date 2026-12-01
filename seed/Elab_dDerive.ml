open Vuna_runtime
# 32 "Vuna/Compiler/Elab/Derive.vuna"
let v_traitShortName = (fun (tname : string) -> (B_dData_dPair.v_secondOf (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot tname))))

# 36 "Vuna/Compiler/Elab/Derive.vuna"
let v_showEqClassName = "Base.Trait.Eq.Eq"

# 39 "Vuna/Compiler/Elab/Derive.vuna"
let v_showOrdClassName = "Base.Trait.Ord.Ord"

# 44 "Vuna/Compiler/Elab/Derive.vuna"
let v_traitMethodGlobal = (fun (tname : string) (methodName : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot tname)) with
  | { B_dData_dPair.f_Pair_first = dtb__0; B_dData_dPair.f_Pair_second = dtb__1 } -> (match dtb__0 with
  | B_dData_dList.C_List_Nil -> methodName
  | _ -> (String.concat "" [(Base_dSource.v_joinDots dtb__0); "."; methodName])
)
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_anyTraitHasMethod = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | Frontend_dAst.C_Decl_DTrait (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8) -> (if (if (dtb__4 = mc1) then ((B_dData_dList.v_memName mc2) ((B_dData_dList.v_map Frontend_dAst.v_traitMethodName) dtb__7)) else false) then true else (((v_anyTraitHasMethod dtb__3) mc1) mc2))
  | _ -> (((v_anyTraitHasMethod dtb__3) mc1) mc2)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Elab/Derive.vuna"
let v_traitMethodOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (classShort : string) (symbolName : string) (identName : string) -> (if (((v_anyTraitHasMethod decls) classShort) symbolName) then symbolName else (if (((v_anyTraitHasMethod decls) classShort) identName) then identName else symbolName)))

# 117 "Vuna/Compiler/Elab/Derive.vuna"
let v_recordCtorOf = (fun (dname : string) (params : string B_dData_dList.t_List) (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let s = (Frontend_dAst.v_nodeRefSpan sp) in { Frontend_dAst.f_Ctor_ctorName = dname; Frontend_dAst.f_Ctor_ctorType = (((Elab_dRecords.v_recordArrowType fields) (((Elab_dRecords.v_recordRetType dname) params) s)) s); Frontend_dAst.f_Ctor_ctorArity = (B_dData_dList.v_length fields); Frontend_dAst.f_Ctor_ctorRef = sp }))

# 159 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_exprMentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EPi (dtb__9, dtb__10, dtb__11, dtb__12, dtb__13, dtb__14) -> (if ((v_exprMentionsName mc0) dtb__12) then true else ((v_exprMentionsName mc0) dtb__13))
  | Frontend_dAst.C_Expr_EApp (dtb__15, dtb__16, dtb__17) -> (if ((v_exprMentionsName mc0) dtb__15) then true else ((v_anyExprMentions mc0) dtb__16))
  | Frontend_dAst.C_Expr_EVar (dtb__18, dtb__19) -> (dtb__18 = mc0)
  | _ -> false
))
# 165 "Vuna/Compiler/Elab/Derive.vuna"
and v_anyExprMentions = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((v_exprMentionsName mc0) dtb__20) then true else ((v_anyExprMentions mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_anyCtorMentions = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__24; Frontend_dAst.f_Ctor_ctorType = dtb__25; Frontend_dAst.f_Ctor_ctorArity = dtb__26; Frontend_dAst.f_Ctor_ctorRef = dtb__27 } -> (if ((v_exprMentionsName mc0) dtb__25) then true else ((v_anyCtorMentions mc0) dtb__23))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 147 "Vuna/Compiler/Elab/Derive.vuna"
let[@tail_mod_cons] rec v_deriveCtxParams = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if ((v_anyCtorMentions dtb__28) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__28, ((v_deriveCtxParams dtb__29) mc1))) else ((v_deriveCtxParams dtb__29) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 262 "Vuna/Compiler/Elab/Derive.vuna"
let v_enumErr = (fun (tn : string) (sp : Frontend_dAst.t_NodeRef) -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dDiagnostics_dTc.C_TcErr_DeriveNotEnumerable ((v_traitShortName tn)))) (v_traitShortName tn)))

# 266 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_anyCtorNonNullary = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__30 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__32; Frontend_dAst.f_Ctor_ctorType = dtb__33; Frontend_dAst.f_Ctor_ctorArity = dtb__34; Frontend_dAst.f_Ctor_ctorRef = dtb__35 } -> (if (dtb__34 > 0) then true else (v_anyCtorNonNullary dtb__31))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ctorEnumList = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__38; Frontend_dAst.f_Ctor_ctorType = dtb__39; Frontend_dAst.f_Ctor_ctorArity = dtb__40; Frontend_dAst.f_Ctor_ctorRef = dtb__41 } -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), mc1)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__38, mc1)), (B_dData_dList.C_List__x58__x58_ (((v_ctorEnumList dtb__37) mc1), B_dData_dList.C_List_Nil)))), mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), mc1))
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveEnumerate = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> ((v_enumErr mc0) mc4)
  | B_dData_dList.C_List_Nil -> (if (v_anyCtorNonNullary mc2) then ((v_enumErr mc0) mc4) else (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (B_dData_dList.C_List_Nil, mc3, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun ("allValues", B_dData_dList.C_List_Nil, ((v_ctorEnumList mc2) mc4), mc4)), B_dData_dList.C_List_Nil)), mc4)))))
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Elab/Derive.vuna"
let[@tail_mod_cons] rec v_deriveFieldTypes = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49) -> (B_dData_dList.C_List__x58__x58_ (dtb__47, (v_deriveFieldTypes dtb__48)))
  | Frontend_dAst.C_Expr_EApp (dtb__50, dtb__51, dtb__52) -> (match dtb__50 with
  | Frontend_dAst.C_Expr_EVar (dtb__53, dtb__54) -> (if (dtb__53 = "->") then (match dtb__51 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (match dtb__56 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__58 with
  | B_dData_dList.C_List_Nil -> (B_dData_dList.C_List__x58__x58_ (dtb__55, (v_deriveFieldTypes dtb__57)))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 284 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveFieldTypeName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__59, dtb__60, dtb__61) -> (match dtb__59 with
  | Frontend_dAst.C_Expr_EVar (dtb__62, dtb__63) -> dtb__62
  | _ -> "?"
)
  | Frontend_dAst.C_Expr_EVar (dtb__64, dtb__65) -> dtb__64
  | _ -> "?"
))

# 237 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveWrapperCtor = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__66; Frontend_dAst.f_Ctor_ctorType = dtb__67; Frontend_dAst.f_Ctor_ctorArity = dtb__68; Frontend_dAst.f_Ctor_ctorRef = dtb__69 } -> (if (dtb__68 = 1) then (match (v_deriveFieldTypes dtb__67) with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__71 with
  | B_dData_dList.C_List_Nil -> (if ((v_deriveFieldTypeName dtb__70) = mc2) then (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (B_dData_dList.C_List_Nil, mc4, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (mc1, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", mc5)), B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__66, mc5)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", mc5)), B_dData_dList.C_List_Nil)), mc5)), mc5)), B_dData_dList.C_List_Nil)), mc5)))) else (((((Base_dDiagnostics_dTc.v_tcErr3 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveFieldType ((v_traitShortName mc0), mc2, (v_deriveFieldTypeName dtb__70)))) (v_traitShortName mc0)) mc2) (v_deriveFieldTypeName dtb__70)))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveCtorFieldCount ((v_traitShortName mc0)))) (v_traitShortName mc0))
)
  | B_dData_dList.C_List_Nil -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveCtorFieldCount ((v_traitShortName mc0)))) (v_traitShortName mc0))
  | _ -> failwith "DT: impossible branch"
) else (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveCtorFieldCount ((v_traitShortName mc0)))) (v_traitShortName mc0)))
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveWrapper = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | B_dData_dList.C_List_Nil -> ((((((v_deriveWrapperCtor mc0) mc1) mc2) dtb__72) mc4) mc5)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveSingleCtor ((v_traitShortName mc0)))) (v_traitShortName mc0))
)
  | B_dData_dList.C_List_Nil -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveSingleCtor ((v_traitShortName mc0)))) (v_traitShortName mc0))
  | _ -> failwith "DT: impossible branch"
))

# 294 "Vuna/Compiler/Elab/Derive.vuna"
let v_applyTypeParams = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, mc2)))) mc1), mc2))
))

# 290 "Vuna/Compiler/Elab/Derive.vuna"
let v_instHead = (fun (tn : string) (dname : string) (params : string B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (tn, sp)), (B_dData_dList.C_List__x58__x58_ ((((v_applyTypeParams (Frontend_dAst.C_Expr_EVar (dname, sp))) params) sp), B_dData_dList.C_List_Nil)), sp)))

# 330 "Vuna/Compiler/Elab/Derive.vuna"
let v_showOne = (fun (proj : string) (v : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (proj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (v, sp)), B_dData_dList.C_List_Nil)), sp)))

# 319 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_showFields = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showOne mc0) dtb__74) mc2), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (")", mc2)), B_dData_dList.C_List_Nil)))), mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showOne mc0) dtb__74) mc2), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (" ", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showFields mc0) dtb__75) mc2), B_dData_dList.C_List_Nil)))), mc2)), B_dData_dList.C_List_Nil)))), mc2))
)
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr (")", mc2))
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Elab/Derive.vuna"
let v_showCtor = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr ((Frontend_dAst.v_ctorShortName mc1), mc3))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr ((String.concat "" ["("; (Frontend_dAst.v_ctorShortName mc1); " "]), mc3)), (B_dData_dList.C_List__x58__x58_ ((((v_showFields mc0) mc2) mc3), B_dData_dList.C_List_Nil)))), mc3))
))

# 354 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_hashFields = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (((((v_hashFields mc0) mc1) dtb__77) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, mc4)), (B_dData_dList.C_List__x58__x58_ (mc3, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc4)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__76, mc4)), B_dData_dList.C_List_Nil)), mc4)), B_dData_dList.C_List_Nil)))), mc4))) mc4)
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Elab/Derive.vuna"
let[@tail_mod_cons] rec v_varNamesAtGo = (fun (remaining : int) (prefix : string) (n : int) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((prefix ^ (string_of_int (n - remaining))), (((v_varNamesAtGo (remaining - 1)) prefix) n)))))

# 465 "Vuna/Compiler/Elab/Derive.vuna"
let v_varNamesAt = (fun (prefix : string) (i : int) (n : int) -> (((v_varNamesAtGo (n - i)) prefix) n))

# 462 "Vuna/Compiler/Elab/Derive.vuna"
let v_varNames = (fun (prefix : string) (n : int) -> (((v_varNamesAt prefix) 0) n))

# 304 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_showAlts = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__78 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__80; Frontend_dAst.f_Ctor_ctorType = dtb__81; Frontend_dAst.f_Ctor_ctorArity = dtb__82; Frontend_dAst.f_Ctor_ctorRef = dtb__83 } -> (let vs = ((v_varNames "fa") dtb__82) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__80, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc2)))) vs), mc2)) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = ((((v_showCtor mc0) dtb__80) vs) mc2); Frontend_dAst.f_Alt_altRef = mc2 }, (((v_showAlts mc0) dtb__79) mc2)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vuna/Compiler/Elab/Derive.vuna"
let v_showBody = (fun (proj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (scrut : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (scrut, sp)), (((v_showAlts proj) ctors) sp), sp)))

# 344 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_hashAlts = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc3 : int) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__84 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__86; Frontend_dAst.f_Ctor_ctorType = dtb__87; Frontend_dAst.f_Ctor_ctorArity = dtb__88; Frontend_dAst.f_Ctor_ctorRef = dtb__89 } -> (let vs = ((v_varNames "fa") dtb__88) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__86, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc4)))) vs), mc4)) in (let body = (((((v_hashFields mc0) mc1) vs) (Frontend_dAst.C_Expr_EInt (mc3, mc4))) mc4) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc4 }, (((((v_hashAlts mc0) mc1) dtb__85) (mc3 + 1)) mc4))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Elab/Derive.vuna"
let v_hashBody = (fun (proj : string) (combineProj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (((((v_hashAlts proj) combineProj) ctors) 0) sp), sp)))

# 476 "Vuna/Compiler/Elab/Derive.vuna"
let v_gtBody = (fun (ltProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (ltProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), B_dData_dList.C_List_Nil)))), sp)))

# 479 "Vuna/Compiler/Elab/Derive.vuna"
let v_geBody = (fun (leProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (leProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), B_dData_dList.C_List_Nil)))), sp)))

# 488 "Vuna/Compiler/Elab/Derive.vuna"
let v_boolTrue = (fun (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_boolTrueCtor, sp)))

# 491 "Vuna/Compiler/Elab/Derive.vuna"
let v_boolFalse = (fun (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_boolFalseCtor, sp)))

# 390 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_conjFields = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (match dtb__91 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__90, mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__92, mc2)), B_dData_dList.C_List_Nil)))), mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("&&", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__90, mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__92, mc2)), B_dData_dList.C_List_Nil)))), mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_conjFields dtb__91) dtb__93) mc2), B_dData_dList.C_List_Nil)))), mc2))
)
  | _ -> (v_boolFalse mc2)
)
  | B_dData_dList.C_List_Nil -> (v_boolTrue mc2)
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Elab/Derive.vuna"
let v_eqInner = (fun (cn : string) (ar : int) (sp : Frontend_dAst.t_NodeRef) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (cn, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, sp)))) ((v_varNames "fb") ar)), sp)); Frontend_dAst.f_Alt_altBody = (((v_conjFields ((v_varNames "fa") ar)) ((v_varNames "fb") ar)) sp); Frontend_dAst.f_Alt_altRef = sp }, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PWild (sp)); Frontend_dAst.f_Alt_altBody = (v_boolFalse sp); Frontend_dAst.f_Alt_altRef = sp }, B_dData_dList.C_List_Nil)))))

# 371 "Vuna/Compiler/Elab/Derive.vuna"
let v_eqAlt = (fun (mc0 : Frontend_dAst.t_Ctor) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__94; Frontend_dAst.f_Ctor_ctorType = dtb__95; Frontend_dAst.f_Ctor_ctorArity = dtb__96; Frontend_dAst.f_Ctor_ctorRef = dtb__97 } -> (let vs = ((v_varNames "fa") dtb__96) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__94, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc1)))) vs), mc1)) in (let body = (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sy", mc1)), (((v_eqInner dtb__94) dtb__96) mc1), mc1)) in { Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc1 })))
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Compiler/Elab/Derive.vuna"
let v_eqBody = (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sx", sp)), ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> ((v_eqAlt c) sp))) ctors), sp)))

# 403 "Vuna/Compiler/Elab/Derive.vuna"
let v_neqBody = (fun (eqProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (eqProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), B_dData_dList.C_List_Nil)))), sp)), (v_boolFalse sp), (v_boolTrue sp), sp)))

# 440 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ltFields = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__99 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("<", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__98, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__100, mc3)), B_dData_dList.C_List_Nil)))), mc3))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("||", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("<", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__98, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__100, mc3)), B_dData_dList.C_List_Nil)))), mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("&&", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__98, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__100, mc3)), B_dData_dList.C_List_Nil)))), mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("&&", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__100, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__98, mc3)), B_dData_dList.C_List_Nil)))), mc3)), (B_dData_dList.C_List__x58__x58_ (((((v_ltFields mc0) dtb__99) dtb__101) mc3), B_dData_dList.C_List_Nil)))), mc3)), B_dData_dList.C_List_Nil)))), mc3)), B_dData_dList.C_List_Nil)))), mc3))
)
  | _ -> (v_boolFalse mc3)
)
  | B_dData_dList.C_List_Nil -> (v_boolFalse mc3)
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ordInnerGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc4 : int) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> (match dtb__102 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__104; Frontend_dAst.f_Ctor_ctorType = dtb__105; Frontend_dAst.f_Ctor_ctorArity = dtb__106; Frontend_dAst.f_Ctor_ctorRef = dtb__107 } -> (let gs = ((v_varNames "fb") dtb__106) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__104, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc5)))) gs), mc5)) in (let body = (if (mc4 = mc1) then ((((v_ltFields mc0) ((v_varNames "fa") mc2)) gs) mc5) else (if (mc4 < mc1) then (v_boolFalse mc5) else (v_boolTrue mc5))) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc5 }, ((((((v_ordInnerGo mc0) mc1) mc2) dtb__103) (mc4 + 1)) mc5))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Elab/Derive.vuna"
let v_ordInner = (fun (leProj : string) (i : int) (ar : int) (all : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_ordInnerGo leProj) i) ar) all) 0) sp))

# 413 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ordAlts = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc3 : int) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__108 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__110; Frontend_dAst.f_Ctor_ctorType = dtb__111; Frontend_dAst.f_Ctor_ctorArity = dtb__112; Frontend_dAst.f_Ctor_ctorRef = dtb__113 } -> (let vs = ((v_varNames "fa") dtb__112) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__110, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc4)))) vs), mc4)) in (let body = (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sy", mc4)), (((((v_ordInner mc0) mc3) dtb__112) mc1) mc4), mc4)) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc4 }, (((((v_ordAlts mc0) mc1) dtb__109) (mc3 + 1)) mc4))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 410 "Vuna/Compiler/Elab/Derive.vuna"
let v_ordBody = (fun (leProj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (((((v_ordAlts leProj) ctors) ctors) 0) sp), sp)))

# 455 "Vuna/Compiler/Elab/Derive.vuna"
let v_leBody = (fun (ltProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("||", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (ltProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), B_dData_dList.C_List_Nil)))), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (ltProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), B_dData_dList.C_List_Nil)))), sp)), (v_boolFalse sp), (v_boolTrue sp), sp)), B_dData_dList.C_List_Nil)))), sp)))

# 172 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveInstance = (fun (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) (params : string B_dData_dList.t_List) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (tn : string) (sp : Frontend_dAst.t_NodeRef) -> (let hd = ((((v_instHead tn) dname) params) sp) in (let used = ((v_deriveCtxParams params) ctors) in (let ctxExprs = ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (tn, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (p, sp)), B_dData_dList.C_List_Nil)), sp)))) used) in (if (tn = "Base.Trait.Show.Show") then (let proj = ((v_traitMethodGlobal tn) "show") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun ("show", (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), B_dData_dList.C_List_Nil)), ((((v_showBody proj) ctors) "sx") sp), sp)), B_dData_dList.C_List_Nil)) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp)))))) else (if (tn = "Base.Trait.Eq.Eq") then (let eqName = ((((v_traitMethodOf all) v_showEqClassName) "==") "eq") in (let neqName = ((((v_traitMethodOf all) v_showEqClassName) "/=") "neq") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (eqName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_eqBody ctors) sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (neqName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_neqBody "==") sp), sp)), B_dData_dList.C_List_Nil)))) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))) else (if (tn = "Base.Trait.Ord.Ord") then (let ltName = ((((v_traitMethodOf all) v_showOrdClassName) "<") "lt") in (let leName = ((((v_traitMethodOf all) v_showOrdClassName) "<=") "le") in (let gtName = ((((v_traitMethodOf all) v_showOrdClassName) ">") "gt") in (let geName = ((((v_traitMethodOf all) v_showOrdClassName) ">=") "ge") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (ltName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), (((v_ordBody "<=") ctors) sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (leName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_leBody "<") sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (gtName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_gtBody "<") sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (geName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_geBody "<=") sp), sp)), B_dData_dList.C_List_Nil)))))))) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))))) else (if (tn = "Base.Trait.Hashable.Hashable") then (let hashProj = ((v_traitMethodGlobal tn) "hash") in (let combineProj = ((v_traitMethodGlobal tn) "hashCombine") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun ("hash", (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), B_dData_dList.C_List_Nil)), ((((v_hashBody hashProj) combineProj) ctors) sp), sp)), B_dData_dList.C_List_Nil)) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))) else (if (tn = "Base.Trait.FromString.FromString") then ((((((v_deriveWrapper tn) "fromString") "String") ctors) hd) sp) else (if (tn = "Base.Trait.FromInt.FromInt") then ((((((v_deriveWrapper tn) "fromInt") "Int") ctors) hd) sp) else (if (tn = "Base.Data.Float.FromFloat") then ((((((v_deriveWrapper tn) "fromFloat") "Float") ctors) hd) sp) else (if (tn = "Base.Trait.Enumerate.Enumerate") then (((((v_deriveEnumerate tn) params) ctors) hd) sp) else (let kind = tn in (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dDiagnostics_dTc.C_TcErr_DeriveUnsupportedKind (kind))) kind))))))))))))))

# 132 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_derivingsForGo = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_NodeRef) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__114, dtb__115) -> (if (dtb__114 = Loader_dSelectors.v_selectorDerivingName) then (((((((v_derivingsForGo mc0) mc1) mc2) mc3) dtb__115) mc5) mc6) else ((Base_dCommon.v_bind ((((((v_deriveInstance mc0) mc1) mc2) mc3) dtb__114) mc5)) (fun (decl : Frontend_dAst.t_Decl) -> (((((((v_derivingsForGo mc0) mc1) mc2) mc3) dtb__115) mc5) (B_dData_dList.C_List__x58__x58_ (decl, mc6))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc6)))
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Elab/Derive.vuna"
let v_derivingsFor = (fun (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) (params : string B_dData_dList.t_List) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (derivings : string B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (((((((v_derivingsForGo all) dname) params) ctors) derivings) sp) B_dData_dList.C_List_Nil))

# 124 "Vuna/Compiler/Elab/Derive.vuna"
let v_recordDerivingsFor = (fun (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) (params : string B_dData_dList.t_List) (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (derivings : string B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_derivingsFor all) dname) params) (B_dData_dList.C_List__x58__x58_ (((((v_recordCtorOf dname) params) fields) sp), B_dData_dList.C_List_Nil))) derivings) sp))

# 84 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_collectDerivings = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (let nd_uscrut5 = dtb__116 in (match nd_uscrut5 with
  | Frontend_dAst.C_Decl_DInstance (dtb__118, dtb__119, dtb__120, dtb__121) -> ((v_collectDerivings mc0) dtb__117)
  | Frontend_dAst.C_Decl_DTrait (dtb__122, dtb__123, dtb__124, dtb__125, dtb__126) -> ((v_collectDerivings mc0) dtb__117)
  | Frontend_dAst.C_Decl_DRecord (dtb__127, dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133) -> (if dtb__131 then ((v_collectDerivings mc0) dtb__117) else (if ((B_dData_dList.v_length dtb__130) = 0) then ((v_collectDerivings mc0) dtb__117) else ((Base_dCommon.v_bind ((((((v_recordDerivingsFor mc0) dtb__127) dtb__128) dtb__129) dtb__130) dtb__133)) (fun (insts : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_collectDerivings mc0) dtb__117)) (fun (more : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append insts) more)))))))))
  | Frontend_dAst.C_Decl_DFun (dtb__134, dtb__135, dtb__136, dtb__137) -> ((v_collectDerivings mc0) dtb__117)
  | Frontend_dAst.C_Decl_DSig (dtb__138, dtb__139, dtb__140, dtb__141) -> ((v_collectDerivings mc0) dtb__117)
  | Frontend_dAst.C_Decl_DExtern (dtb__142, dtb__143, dtb__144, dtb__145) -> ((v_collectDerivings mc0) dtb__117)
  | Frontend_dAst.C_Decl_DAxiom (dtb__146, dtb__147, dtb__148) -> ((v_collectDerivings mc0) dtb__117)
  | Frontend_dAst.C_Decl_DData (dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158) -> (if dtb__154 then ((v_collectDerivings mc0) dtb__117) else (if ((B_dData_dList.v_length dtb__153) = 0) then ((v_collectDerivings mc0) dtb__117) else ((Base_dCommon.v_bind ((((((v_derivingsFor mc0) dtb__149) dtb__150) dtb__152) dtb__153) dtb__158)) (fun (insts : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_collectDerivings mc0) dtb__117)) (fun (more : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append insts) more)))))))))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 59 "Vuna/Compiler/Elab/Derive.vuna"
let v_expandDerivings = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_collectDerivings decls) decls)) (fun (insts : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) insts))))))
