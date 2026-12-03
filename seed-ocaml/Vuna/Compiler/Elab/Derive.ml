open Vuna_runtime
# 33 "Vuna/Compiler/Elab/Derive.vuna"
let v_classShortName = (fun (tname : string) -> (B_dData_dTuple_dOps.v_secondOf (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot tname))))

# 37 "Vuna/Compiler/Elab/Derive.vuna"
let v_showEqClassName = "Base.Class.Eq.Eq"

# 40 "Vuna/Compiler/Elab/Derive.vuna"
let v_showOrdClassName = "Base.Class.Ord.Ord"

# 45 "Vuna/Compiler/Elab/Derive.vuna"
let v_classMethodGlobal = (fun (tname : string) (methodName : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot tname)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1 } -> (match dtb__0 with
  | B_dData_dList.C_List_Nil -> methodName
  | _ -> (String.concat "" [(Base_dSource.v_joinDots dtb__0); "."; methodName])
)
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_anyClassHasMethod = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (match dtb__2 with
  | Frontend_dAst.C_Decl_DClass (dtb__4, dtb__5, dtb__6, dtb__7, dtb__8) -> (if (if (dtb__4 = mc1) then ((B_dData_dList.v_memName mc2) ((B_dData_dList.v_map Frontend_dAst.v_classMethodName) dtb__7)) else false) then true else (((v_anyClassHasMethod dtb__3) mc1) mc2))
  | _ -> (((v_anyClassHasMethod dtb__3) mc1) mc2)
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vuna/Compiler/Elab/Derive.vuna"
let v_classMethodOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (classShort : string) (symbolName : string) (identName : string) -> (if (((v_anyClassHasMethod decls) classShort) symbolName) then symbolName else (if (((v_anyClassHasMethod decls) classShort) identName) then identName else symbolName)))

# 116 "Vuna/Compiler/Elab/Derive.vuna"
let v_recordCtorOf = (fun (dname : string) (params : string B_dData_dList.t_List) (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let s = (Frontend_dAst.v_nodeRefSpan sp) in { Frontend_dAst.f_Ctor_ctorName = dname; Frontend_dAst.f_Ctor_ctorType = (((Elab_dRecords.v_recordArrowType fields) (((Elab_dRecords.v_recordRetType dname) params) s)) s); Frontend_dAst.f_Ctor_ctorArity = (B_dData_dList.v_length fields); Frontend_dAst.f_Ctor_ctorRef = sp }))

# 158 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_exprMentionsName = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EPi (dtb__9, dtb__10, dtb__11, dtb__12, dtb__13, dtb__14) -> (if ((v_exprMentionsName mc0) dtb__12) then true else ((v_exprMentionsName mc0) dtb__13))
  | Frontend_dAst.C_Expr_EApp (dtb__15, dtb__16, dtb__17) -> (if ((v_exprMentionsName mc0) dtb__15) then true else ((v_anyExprMentions mc0) dtb__16))
  | Frontend_dAst.C_Expr_EVar (dtb__18, dtb__19) -> (dtb__18 = mc0)
  | _ -> false
))
# 164 "Vuna/Compiler/Elab/Derive.vuna"
and v_anyExprMentions = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((v_exprMentionsName mc0) dtb__20) then true else ((v_anyExprMentions mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_anyCtorMentions = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match dtb__22 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__24; Frontend_dAst.f_Ctor_ctorType = dtb__25; Frontend_dAst.f_Ctor_ctorArity = dtb__26; Frontend_dAst.f_Ctor_ctorRef = dtb__27 } -> (if ((v_exprMentionsName mc0) dtb__25) then true else ((v_anyCtorMentions mc0) dtb__23))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 146 "Vuna/Compiler/Elab/Derive.vuna"
let[@tail_mod_cons] rec v_deriveCtxParams = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> (if ((v_anyCtorMentions dtb__28) mc1) then (B_dData_dList.C_List__x58__x58_ (dtb__28, ((v_deriveCtxParams dtb__29) mc1))) else ((v_deriveCtxParams dtb__29) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Compiler/Elab/Derive.vuna"
let v_enumErr = (fun (tn : string) (sp : Frontend_dAst.t_NodeRef) -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dDiagnostics_dTc.C_TcErr_DeriveNotEnumerable ((v_classShortName tn)))) (v_classShortName tn)))

# 269 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_anyCtorNonNullary = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__30 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__32; Frontend_dAst.f_Ctor_ctorType = dtb__33; Frontend_dAst.f_Ctor_ctorArity = dtb__34; Frontend_dAst.f_Ctor_ctorRef = dtb__35 } -> (if (dtb__34 > 0) then true else (v_anyCtorNonNullary dtb__31))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ctorEnumList = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> (match dtb__36 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__38; Frontend_dAst.f_Ctor_ctorType = dtb__39; Frontend_dAst.f_Ctor_ctorArity = dtb__40; Frontend_dAst.f_Ctor_ctorRef = dtb__41 } -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListCons), mc1)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__38, mc1)), (B_dData_dList.C_List__x58__x58_ (((v_ctorEnumList dtb__37) mc1), B_dData_dList.C_List_Nil)))), mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText Frontend_dReserved.C_Reserved_RsListNil), mc1))
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveEnumerate = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> ((v_enumErr mc0) mc4)
  | B_dData_dList.C_List_Nil -> (if (v_anyCtorNonNullary mc2) then ((v_enumErr mc0) mc4) else (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (B_dData_dList.C_List_Nil, mc3, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun ("allValues", B_dData_dList.C_List_Nil, ((v_ctorEnumList mc2) mc4), mc4)), B_dData_dList.C_List_Nil)), mc4)))))
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Elab/Derive.vuna"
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

# 287 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveFieldTypeName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__59, dtb__60, dtb__61) -> (match dtb__59 with
  | Frontend_dAst.C_Expr_EVar (dtb__62, dtb__63) -> dtb__62
  | _ -> "?"
)
  | Frontend_dAst.C_Expr_EVar (dtb__64, dtb__65) -> dtb__64
  | _ -> "?"
))

# 240 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveWrapperCtor = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__66; Frontend_dAst.f_Ctor_ctorType = dtb__67; Frontend_dAst.f_Ctor_ctorArity = dtb__68; Frontend_dAst.f_Ctor_ctorRef = dtb__69 } -> (if (dtb__68 = 1) then (match (v_deriveFieldTypes dtb__67) with
  | B_dData_dList.C_List__x58__x58_ (dtb__70, dtb__71) -> (match dtb__71 with
  | B_dData_dList.C_List_Nil -> (if ((v_deriveFieldTypeName dtb__70) = mc2) then (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (B_dData_dList.C_List_Nil, mc4, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (mc1, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", mc5)), B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dtb__66, mc5)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", mc5)), B_dData_dList.C_List_Nil)), mc5)), mc5)), B_dData_dList.C_List_Nil)), mc5)))) else (((((Base_dDiagnostics_dTc.v_tcErr3 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveFieldType ((v_classShortName mc0), mc2, (v_deriveFieldTypeName dtb__70)))) (v_classShortName mc0)) mc2) (v_deriveFieldTypeName dtb__70)))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveCtorFieldCount ((v_classShortName mc0)))) (v_classShortName mc0))
)
  | B_dData_dList.C_List_Nil -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveCtorFieldCount ((v_classShortName mc0)))) (v_classShortName mc0))
  | _ -> failwith "DT: impossible branch"
) else (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveCtorFieldCount ((v_classShortName mc0)))) (v_classShortName mc0)))
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveWrapper = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc4 : Frontend_dAst.t_Expr) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | B_dData_dList.C_List_Nil -> ((((((v_deriveWrapperCtor mc0) mc1) mc2) dtb__72) mc4) mc5)
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveSingleCtor ((v_classShortName mc0)))) (v_classShortName mc0))
)
  | B_dData_dList.C_List_Nil -> (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan mc5)) (Base_dDiagnostics_dTc.C_TcErr_DeriveSingleCtor ((v_classShortName mc0)))) (v_classShortName mc0))
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Elab/Derive.vuna"
let v_applyTypeParams = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> (Frontend_dAst.C_Expr_EApp (mc0, ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, mc2)))) mc1), mc2))
))

# 293 "Vuna/Compiler/Elab/Derive.vuna"
let v_instHead = (fun (tn : string) (dname : string) (params : string B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (tn, sp)), (B_dData_dList.C_List__x58__x58_ ((((v_applyTypeParams (Frontend_dAst.C_Expr_EVar (dname, sp))) params) sp), B_dData_dList.C_List_Nil)), sp)))

# 333 "Vuna/Compiler/Elab/Derive.vuna"
let v_showOne = (fun (proj : string) (v : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (proj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (v, sp)), B_dData_dList.C_List_Nil)), sp)))

# 322 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_showFields = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showOne mc0) dtb__74) mc2), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (")", mc2)), B_dData_dList.C_List_Nil)))), mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showOne mc0) dtb__74) mc2), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (" ", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showFields mc0) dtb__75) mc2), B_dData_dList.C_List_Nil)))), mc2)), B_dData_dList.C_List_Nil)))), mc2))
)
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr (")", mc2))
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Elab/Derive.vuna"
let v_showCtor = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr ((Frontend_dAst.v_ctorShortName mc1), mc3))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr ((String.concat "" ["("; (Frontend_dAst.v_ctorShortName mc1); " "]), mc3)), (B_dData_dList.C_List__x58__x58_ ((((v_showFields mc0) mc2) mc3), B_dData_dList.C_List_Nil)))), mc3))
))

# 353 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_tupleShowElems = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showOne mc0) dtb__76) mc2), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (")", mc2)), B_dData_dList.C_List_Nil)))), mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_showOne mc0) dtb__76) mc2), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (", ", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_tupleShowElems mc0) dtb__77) mc2), B_dData_dList.C_List_Nil)))), mc2)), B_dData_dList.C_List_Nil)))), mc2))
)
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr (")", mc2))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Derive.vuna"
let v_tupleShowFields = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr ("()", mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr ("(", mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_tupleShowElems mc0) mc1) mc2), B_dData_dList.C_List_Nil)))), mc2))
))

# 383 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_hashFields = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Expr) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (((((v_hashFields mc0) mc1) dtb__79) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc1, mc4)), (B_dData_dList.C_List__x58__x58_ (mc3, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc4)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__78, mc4)), B_dData_dList.C_List_Nil)), mc4)), B_dData_dList.C_List_Nil)))), mc4))) mc4)
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Elab/Derive.vuna"
let[@tail_mod_cons] rec v_varNamesAtGo = (fun (remaining : int) (prefix : string) (n : int) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((prefix ^ (string_of_int (n - remaining))), (((v_varNamesAtGo (remaining - 1)) prefix) n)))))

# 494 "Vuna/Compiler/Elab/Derive.vuna"
let v_varNamesAt = (fun (prefix : string) (i : int) (n : int) -> (((v_varNamesAtGo (n - i)) prefix) n))

# 491 "Vuna/Compiler/Elab/Derive.vuna"
let v_varNames = (fun (prefix : string) (n : int) -> (((v_varNamesAt prefix) 0) n))

# 307 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_showAlts = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (match dtb__80 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__82; Frontend_dAst.f_Ctor_ctorType = dtb__83; Frontend_dAst.f_Ctor_ctorArity = dtb__84; Frontend_dAst.f_Ctor_ctorRef = dtb__85 } -> (let vs = ((v_varNames "fa") dtb__84) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__82, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc2)))) vs), mc2)) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = ((((v_showCtor mc0) dtb__82) vs) mc2); Frontend_dAst.f_Alt_altRef = mc2 }, (((v_showAlts mc0) dtb__81) mc2)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vuna/Compiler/Elab/Derive.vuna"
let v_showBody = (fun (proj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (scrut : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (scrut, sp)), (((v_showAlts proj) ctors) sp), sp)))

# 341 "Vuna/Compiler/Elab/Derive.vuna"
let v_tupleShowAlts = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (match dtb__86 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__88; Frontend_dAst.f_Ctor_ctorType = dtb__89; Frontend_dAst.f_Ctor_ctorArity = dtb__90; Frontend_dAst.f_Ctor_ctorRef = dtb__91 } -> (let vs = ((v_varNames "fa") dtb__90) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__88, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc2)))) vs), mc2)) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = (((v_tupleShowFields mc0) vs) mc2); Frontend_dAst.f_Alt_altRef = mc2 }, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 338 "Vuna/Compiler/Elab/Derive.vuna"
let v_tupleShowBody = (fun (proj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (scrut : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (scrut, sp)), (((v_tupleShowAlts proj) ctors) sp), sp)))

# 373 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_hashAlts = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc3 : int) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__92, dtb__93) -> (match dtb__92 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__94; Frontend_dAst.f_Ctor_ctorType = dtb__95; Frontend_dAst.f_Ctor_ctorArity = dtb__96; Frontend_dAst.f_Ctor_ctorRef = dtb__97 } -> (let vs = ((v_varNames "fa") dtb__96) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__94, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc4)))) vs), mc4)) in (let body = (((((v_hashFields mc0) mc1) vs) (Frontend_dAst.C_Expr_EInt (mc3, mc4))) mc4) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc4 }, (((((v_hashAlts mc0) mc1) dtb__93) (mc3 + 1)) mc4))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Compiler/Elab/Derive.vuna"
let v_hashBody = (fun (proj : string) (combineProj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (((((v_hashAlts proj) combineProj) ctors) 0) sp), sp)))

# 505 "Vuna/Compiler/Elab/Derive.vuna"
let v_gtBody = (fun (ltProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (ltProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), B_dData_dList.C_List_Nil)))), sp)))

# 508 "Vuna/Compiler/Elab/Derive.vuna"
let v_geBody = (fun (leProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (leProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), B_dData_dList.C_List_Nil)))), sp)))

# 517 "Vuna/Compiler/Elab/Derive.vuna"
let v_boolTrue = (fun (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_boolTrueCtor, sp)))

# 520 "Vuna/Compiler/Elab/Derive.vuna"
let v_boolFalse = (fun (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_boolFalseCtor, sp)))

# 419 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_conjFields = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__99 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__98, mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__100, mc2)), B_dData_dList.C_List_Nil)))), mc2))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("&&", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("==", mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__98, mc2)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__100, mc2)), B_dData_dList.C_List_Nil)))), mc2)), (B_dData_dList.C_List__x58__x58_ ((((v_conjFields dtb__99) dtb__101) mc2), B_dData_dList.C_List_Nil)))), mc2))
)
  | _ -> (v_boolFalse mc2)
)
  | B_dData_dList.C_List_Nil -> (v_boolTrue mc2)
  | _ -> failwith "DT: impossible branch"
))

# 408 "Vuna/Compiler/Elab/Derive.vuna"
let v_eqInner = (fun (cn : string) (ar : int) (sp : Frontend_dAst.t_NodeRef) -> (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (cn, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, sp)))) ((v_varNames "fb") ar)), sp)); Frontend_dAst.f_Alt_altBody = (((v_conjFields ((v_varNames "fa") ar)) ((v_varNames "fb") ar)) sp); Frontend_dAst.f_Alt_altRef = sp }, (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PWild (sp)); Frontend_dAst.f_Alt_altBody = (v_boolFalse sp); Frontend_dAst.f_Alt_altRef = sp }, B_dData_dList.C_List_Nil)))))

# 400 "Vuna/Compiler/Elab/Derive.vuna"
let v_eqAlt = (fun (mc0 : Frontend_dAst.t_Ctor) (mc1 : Frontend_dAst.t_NodeRef) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__102; Frontend_dAst.f_Ctor_ctorType = dtb__103; Frontend_dAst.f_Ctor_ctorArity = dtb__104; Frontend_dAst.f_Ctor_ctorRef = dtb__105 } -> (let vs = ((v_varNames "fa") dtb__104) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__102, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc1)))) vs), mc1)) in (let body = (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sy", mc1)), (((v_eqInner dtb__102) dtb__104) mc1), mc1)) in { Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc1 })))
  | _ -> failwith "DT: impossible branch"
))

# 397 "Vuna/Compiler/Elab/Derive.vuna"
let v_eqBody = (fun (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sx", sp)), ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> ((v_eqAlt c) sp))) ctors), sp)))

# 432 "Vuna/Compiler/Elab/Derive.vuna"
let v_neqBody = (fun (eqProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (eqProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), B_dData_dList.C_List_Nil)))), sp)), (v_boolFalse sp), (v_boolTrue sp), sp)))

# 469 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ltFields = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__107 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("<", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__106, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__108, mc3)), B_dData_dList.C_List_Nil)))), mc3))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("||", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("<", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__106, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__108, mc3)), B_dData_dList.C_List_Nil)))), mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("&&", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__106, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__108, mc3)), B_dData_dList.C_List_Nil)))), mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("&&", mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__108, mc3)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (dtb__106, mc3)), B_dData_dList.C_List_Nil)))), mc3)), (B_dData_dList.C_List__x58__x58_ (((((v_ltFields mc0) dtb__107) dtb__109) mc3), B_dData_dList.C_List_Nil)))), mc3)), B_dData_dList.C_List_Nil)))), mc3)), B_dData_dList.C_List_Nil)))), mc3))
)
  | _ -> (v_boolFalse mc3)
)
  | B_dData_dList.C_List_Nil -> (v_boolFalse mc3)
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ordInnerGo = (fun (mc0 : string) (mc1 : int) (mc2 : int) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc4 : int) (mc5 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__112; Frontend_dAst.f_Ctor_ctorType = dtb__113; Frontend_dAst.f_Ctor_ctorArity = dtb__114; Frontend_dAst.f_Ctor_ctorRef = dtb__115 } -> (let gs = ((v_varNames "fb") dtb__114) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__112, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc5)))) gs), mc5)) in (let body = (if (mc4 = mc1) then ((((v_ltFields mc0) ((v_varNames "fa") mc2)) gs) mc5) else (if (mc4 < mc1) then (v_boolFalse mc5) else (v_boolTrue mc5))) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc5 }, ((((((v_ordInnerGo mc0) mc1) mc2) dtb__111) (mc4 + 1)) mc5))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Compiler/Elab/Derive.vuna"
let v_ordInner = (fun (leProj : string) (i : int) (ar : int) (all : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_ordInnerGo leProj) i) ar) all) 0) sp))

# 442 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_ordAlts = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc3 : int) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (match dtb__116 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__118; Frontend_dAst.f_Ctor_ctorType = dtb__119; Frontend_dAst.f_Ctor_ctorArity = dtb__120; Frontend_dAst.f_Ctor_ctorRef = dtb__121 } -> (let vs = ((v_varNames "fa") dtb__120) in (let pat = (Frontend_dAst.C_Pat_PCon (dtb__118, ((B_dData_dList.v_map (fun (v : string) -> (Frontend_dAst.C_Pat_PVar (v, mc4)))) vs), mc4)) in (let body = (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sy", mc4)), (((((v_ordInner mc0) mc3) dtb__120) mc1) mc4), mc4)) in (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = pat; Frontend_dAst.f_Alt_altBody = body; Frontend_dAst.f_Alt_altRef = mc4 }, (((((v_ordAlts mc0) mc1) dtb__117) (mc3 + 1)) mc4))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 439 "Vuna/Compiler/Elab/Derive.vuna"
let v_ordBody = (fun (leProj : string) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (((((v_ordAlts leProj) ctors) ctors) 0) sp), sp)))

# 484 "Vuna/Compiler/Elab/Derive.vuna"
let v_leBody = (fun (ltProj : string) (sp : Frontend_dAst.t_NodeRef) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("||", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (ltProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), B_dData_dList.C_List_Nil)))), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EIf ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (ltProj, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sy", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar ("sx", sp)), B_dData_dList.C_List_Nil)))), sp)), (v_boolFalse sp), (v_boolTrue sp), sp)), B_dData_dList.C_List_Nil)))), sp)))

# 171 "Vuna/Compiler/Elab/Derive.vuna"
let v_deriveInstance = (fun (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) (params : string B_dData_dList.t_List) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (tn : string) (sp : Frontend_dAst.t_NodeRef) -> (let hd = ((((v_instHead tn) dname) params) sp) in (let used = ((v_deriveCtxParams params) ctors) in (let ctxExprs = ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (tn, sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EVar (p, sp)), B_dData_dList.C_List_Nil)), sp)))) used) in (if (tn = "Base.Class.Show.Show") then (let proj = ((v_classMethodGlobal tn) "show") in (let body = (match (Base_dTuple.v_tupleArityOfFamily dname) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> ((((v_tupleShowBody proj) ctors) "sx") sp)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_showBody proj) ctors) "sx") sp)
  | _ -> failwith "DT: impossible branch"
) in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun ("show", (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), B_dData_dList.C_List_Nil)), body, sp)), B_dData_dList.C_List_Nil)) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))) else (if (tn = "Base.Class.Eq.Eq") then (let eqName = ((((v_classMethodOf all) v_showEqClassName) "==") "eq") in (let neqName = ((((v_classMethodOf all) v_showEqClassName) "/=") "neq") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (eqName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_eqBody ctors) sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (neqName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_neqBody "==") sp), sp)), B_dData_dList.C_List_Nil)))) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))) else (if (tn = "Base.Class.Ord.Ord") then (let ltName = ((((v_classMethodOf all) v_showOrdClassName) "<") "lt") in (let leName = ((((v_classMethodOf all) v_showOrdClassName) "<=") "le") in (let gtName = ((((v_classMethodOf all) v_showOrdClassName) ">") "gt") in (let geName = ((((v_classMethodOf all) v_showOrdClassName) ">=") "ge") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (ltName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), (((v_ordBody "<=") ctors) sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (leName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_leBody "<") sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (gtName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_gtBody "<") sp), sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun (geName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sy", sp)), B_dData_dList.C_List_Nil)))), ((v_geBody "<=") sp), sp)), B_dData_dList.C_List_Nil)))))))) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))))) else (if (tn = "Base.Class.Hashable.Hashable") then (let hashProj = ((v_classMethodGlobal tn) "hash") in (let combineProj = ((v_classMethodGlobal tn) "hashCombine") in (let ms = (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Decl_DFun ("hash", (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("sx", sp)), B_dData_dList.C_List_Nil)), ((((v_hashBody hashProj) combineProj) ctors) sp), sp)), B_dData_dList.C_List_Nil)) in (Base_dDiag.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctxExprs, hd, ms, sp))))))) else (if (tn = "Base.Class.FromString.FromString") then ((((((v_deriveWrapper tn) "fromString") "String") ctors) hd) sp) else (if (tn = "Base.Class.FromInt.FromInt") then ((((((v_deriveWrapper tn) "fromInt") "Int") ctors) hd) sp) else (if (tn = "Base.Data.Float.FromFloat") then ((((((v_deriveWrapper tn) "fromFloat") "Float") ctors) hd) sp) else (if (tn = "Base.Class.Enumerate.Enumerate") then (((((v_deriveEnumerate tn) params) ctors) hd) sp) else (let kind = tn in (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dDiagnostics_dTc.C_TcErr_DeriveUnsupportedKind (kind))) kind))))))))))))))

# 131 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_derivingsForGo = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc4 : string B_dData_dList.t_List) (mc5 : Frontend_dAst.t_NodeRef) (mc6 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if (dtb__123 = Loader_dSelectors.v_selectorDerivingName) then (((((((v_derivingsForGo mc0) mc1) mc2) mc3) dtb__124) mc5) mc6) else ((Base_dCommon.v_bind ((((((v_deriveInstance mc0) mc1) mc2) mc3) dtb__123) mc5)) (fun (decl : Frontend_dAst.t_Decl) -> (((((((v_derivingsForGo mc0) mc1) mc2) mc3) dtb__124) mc5) (B_dData_dList.C_List__x58__x58_ (decl, mc6))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc6)))
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Derive.vuna"
let v_derivingsFor = (fun (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) (params : string B_dData_dList.t_List) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) (derivings : string B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (((((((v_derivingsForGo all) dname) params) ctors) derivings) sp) B_dData_dList.C_List_Nil))

# 123 "Vuna/Compiler/Elab/Derive.vuna"
let v_recordDerivingsFor = (fun (all : Frontend_dAst.t_Decl B_dData_dList.t_List) (dname : string) (params : string B_dData_dList.t_List) (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (derivings : string B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((((((v_derivingsFor all) dname) params) (B_dData_dList.C_List__x58__x58_ (((((v_recordCtorOf dname) params) fields) sp), B_dData_dList.C_List_Nil))) derivings) sp))

# 85 "Vuna/Compiler/Elab/Derive.vuna"
let rec v_collectDerivings = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | Frontend_dAst.C_Decl_DData (dtb__127, dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (if dtb__132 then ((v_collectDerivings mc0) dtb__126) else (if ((B_dData_dList.v_length dtb__131) = 0) then ((v_collectDerivings mc0) dtb__126) else ((Base_dCommon.v_bind ((((((v_derivingsFor mc0) dtb__127) dtb__128) dtb__130) dtb__131) dtb__136)) (fun (insts : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_collectDerivings mc0) dtb__126)) (fun (more : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append insts) more)))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143) -> (if dtb__141 then ((v_collectDerivings mc0) dtb__126) else (if ((B_dData_dList.v_length dtb__140) = 0) then ((v_collectDerivings mc0) dtb__126) else ((Base_dCommon.v_bind ((((((v_recordDerivingsFor mc0) dtb__137) dtb__138) dtb__139) dtb__140) dtb__143)) (fun (insts : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_collectDerivings mc0) dtb__126)) (fun (more : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append insts) more)))))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__144, dtb__145, dtb__146) -> ((v_collectDerivings mc0) dtb__126)
  | Frontend_dAst.C_Decl_DExtern (dtb__147, dtb__148, dtb__149, dtb__150) -> ((v_collectDerivings mc0) dtb__126)
  | Frontend_dAst.C_Decl_DSig (dtb__151, dtb__152, dtb__153, dtb__154) -> ((v_collectDerivings mc0) dtb__126)
  | Frontend_dAst.C_Decl_DFun (dtb__155, dtb__156, dtb__157, dtb__158) -> ((v_collectDerivings mc0) dtb__126)
  | Frontend_dAst.C_Decl_DClass (dtb__159, dtb__160, dtb__161, dtb__162, dtb__163) -> ((v_collectDerivings mc0) dtb__126)
  | Frontend_dAst.C_Decl_DInstance (dtb__164, dtb__165, dtb__166, dtb__167) -> ((v_collectDerivings mc0) dtb__126)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Elab/Derive.vuna"
let v_expandDerivings = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_collectDerivings decls) decls)) (fun (insts : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append decls) insts))))))
