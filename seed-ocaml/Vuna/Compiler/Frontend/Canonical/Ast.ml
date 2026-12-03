open Vuna_runtime
# 45 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_noSpan = { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }

# 52 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encQty = (fun (mc0 : Frontend_dAst.t_Qty) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Qty_Q1 -> ((Base_dBytes.v_encTag 1) mc1)
  | Frontend_dAst.C_Qty_Q0 -> ((Base_dBytes.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encDataKind = (fun (mc0 : Frontend_dAst.t_DataKind) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_DataKind_DataNewtype -> ((Base_dBytes.v_encTag 1) mc1)
  | Frontend_dAst.C_DataKind_DataPlain -> ((Base_dBytes.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encDataStyle = (fun (mc0 : Frontend_dAst.t_DataStyle) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_DataStyle_DataCompact -> ((Base_dBytes.v_encTag 1) mc1)
  | Frontend_dAst.C_DataStyle_DataFull -> ((Base_dBytes.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encMaybeQty = (fun (mc0 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (B_dData_dList.C_List__x58__x58_ ("1", ((v_encQty dtb__0) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", mc1))
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encStrListGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1, dtb__2) -> ((Base_dBytes.v_encStr dtb__1) ((v_encStrListGo dtb__2) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encStrList = (fun (xs : string B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encStrListGo xs) acc))))

# 100 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encPatList = (fun (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encPatListGo xs) acc))))
# 104 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPatListGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> ((v_encPat dtb__3) ((v_encPatListGo dtb__4) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 176 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrPatList = (fun (xs : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encStrPatListGo xs) acc))))
# 180 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrPatListGo = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (match dtb__5 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__7; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__8 } -> ((Base_dBytes.v_encStr dtb__7) ((v_encPat dtb__8) ((v_encStrPatListGo dtb__6) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 235 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPat = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__9, dtb__10, dtb__11) -> ((Base_dBytes.v_encTag 6) ((Base_dBytes.v_encStr dtb__9) ((v_encStrPatList dtb__10) mc1)))
  | Frontend_dAst.C_Pat_PStr (dtb__12, dtb__13) -> ((Base_dBytes.v_encTag 5) ((Base_dBytes.v_encStr dtb__12) mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__14, dtb__15) -> ((Base_dBytes.v_encTag 4) ((Base_dBytes.v_encInt dtb__14) mc1))
  | Frontend_dAst.C_Pat_PCon (dtb__16, dtb__17, dtb__18) -> ((Base_dBytes.v_encTag 3) ((Base_dBytes.v_encStr dtb__16) ((v_encPatList dtb__17) mc1)))
  | Frontend_dAst.C_Pat_PWild (dtb__19) -> ((Base_dBytes.v_encTag 2) mc1)
  | Frontend_dAst.C_Pat_PAs (dtb__20, dtb__21, dtb__22) -> ((Base_dBytes.v_encTag 1) ((Base_dBytes.v_encStr dtb__20) ((v_encPat dtb__21) mc1)))
  | Frontend_dAst.C_Pat_PVar (dtb__23, dtb__24) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__23) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encExprList = (fun (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encExprListGo xs) acc))))
# 95 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encExprListGo = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> ((v_encExpr dtb__25) ((v_encExprListGo dtb__26) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 109 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPatExprList = (fun (xs : Frontend_dAst.t_Binding B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encPatExprListGo xs) acc))))
# 113 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPatExprListGo = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> ((v_encPat (dtb__27).Frontend_dAst.f_Binding_bindPat) ((v_encBindingSig dtb__27) ((v_encBindingValue (dtb__27).Frontend_dAst.f_Binding_bindValue) ((v_encPatExprListGo dtb__28) mc1))))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 119 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encBindingSig = (fun (b : Frontend_dAst.t_Binding) (acc : string B_dData_dList.t_List) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dBytes.v_encTag 0) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> ((Base_dBytes.v_encTag 1) ((v_encExpr (dtb__29).Frontend_dAst.f_BindingSig_sigType) acc))
  | _ -> failwith "DT: impossible branch"
))
# 126 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encBindingValue = (fun (mc0 : Frontend_dAst.t_BindingValue) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__30) -> ((Base_dBytes.v_encTag 1) ((v_encClauses dtb__30) mc1))
  | Frontend_dAst.C_BindingValue_BVal (dtb__31) -> ((Base_dBytes.v_encTag 0) ((v_encExpr dtb__31) mc1))
  | _ -> failwith "DT: impossible branch"
))
# 131 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encAltList = (fun (xs : Frontend_dAst.t_Alt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encAltListGo xs) acc))))
# 134 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encAltListGo = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> ((v_encPat (dtb__32).Frontend_dAst.f_Alt_altPat) ((v_encExpr (dtb__32).Frontend_dAst.f_Alt_altBody) ((v_encAltListGo dtb__33) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 139 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encClauses = (fun (xs : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encClausesGo xs) acc))))
# 143 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encClausesGo = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> ((v_encPatList (dtb__34).Frontend_dAst.f_LocalClause_lcPats) ((v_encExpr (dtb__34).Frontend_dAst.f_LocalClause_lcBody) ((v_encClausesGo dtb__35) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 149 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStmtList = (fun (xs : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encStmtListGo xs) acc))))
# 153 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStmtListGo = (fun (mc0 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> ((v_encDoStmt dtb__36) ((v_encStmtListGo dtb__37) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 158 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPartList = (fun (xs : Frontend_dAst.t_InterpPart B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encPartListGo xs) acc))))
# 162 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPartListGo = (fun (mc0 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> ((v_encInterpPart dtb__38) ((v_encPartListGo dtb__39) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 167 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrExprList = (fun (xs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encStrExprListGo xs) acc))))
# 171 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrExprListGo = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (match dtb__40 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__42; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 } -> ((Base_dBytes.v_encStr dtb__42) ((v_encExpr dtb__43) ((v_encStrExprListGo dtb__41) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 230 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encInterpPart = (fun (mc0 : Frontend_dAst.t_InterpPart) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__44) -> ((Base_dBytes.v_encTag 1) ((v_encExpr dtb__44) mc1))
  | Frontend_dAst.C_InterpPart_IPText (dtb__45) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__45) mc1))
  | _ -> failwith "DT: impossible branch"
))
# 245 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encDoStmt = (fun (mc0 : Frontend_dAst.t_DoStmt) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__46, dtb__47) -> ((Base_dBytes.v_encTag 2) ((v_encPatExprList dtb__46) mc1))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__48, dtb__49) -> ((Base_dBytes.v_encTag 1) ((v_encExpr dtb__48) mc1))
  | Frontend_dAst.C_DoStmt_DBind (dtb__50, dtb__51, dtb__52) -> ((Base_dBytes.v_encTag 0) ((v_encPat dtb__50) ((v_encExpr dtb__51) mc1)))
  | _ -> failwith "DT: impossible branch"
))
# 251 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encExpr = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__53, dtb__54) -> ((Base_dBytes.v_encTag 14) ((Base_dBytes.v_encStr dtb__53) mc1))
  | Frontend_dAst.C_Expr_EInterp (dtb__55, dtb__56) -> ((Base_dBytes.v_encTag 13) ((v_encPartList dtb__55) mc1))
  | Frontend_dAst.C_Expr_EDo (dtb__57, dtb__58) -> ((Base_dBytes.v_encTag 12) ((v_encStmtList dtb__57) mc1))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__59, dtb__60, dtb__61) -> ((Base_dBytes.v_encTag 11) ((v_encExpr dtb__59) ((v_encStrExprList dtb__60) mc1)))
  | Frontend_dAst.C_Expr_ERecord (dtb__62, dtb__63, dtb__64) -> ((Base_dBytes.v_encTag 10) ((Base_dBytes.v_encStr dtb__62) ((v_encStrExprList dtb__63) mc1)))
  | Frontend_dAst.C_Expr_EField (dtb__65, dtb__66, dtb__67) -> ((Base_dBytes.v_encTag 9) ((v_encExpr dtb__65) ((Base_dBytes.v_encStr dtb__66) mc1)))
  | Frontend_dAst.C_Expr_EIf (dtb__68, dtb__69, dtb__70, dtb__71) -> ((Base_dBytes.v_encTag 8) ((v_encExpr dtb__68) ((v_encExpr dtb__69) ((v_encExpr dtb__70) mc1))))
  | Frontend_dAst.C_Expr_ECase (dtb__72, dtb__73, dtb__74) -> ((Base_dBytes.v_encTag 7) ((v_encExpr dtb__72) ((v_encAltList dtb__73) mc1)))
  | Frontend_dAst.C_Expr_ELet (dtb__75, dtb__76, dtb__77, dtb__78) -> ((Base_dBytes.v_encTag 6) ((v_encPatExprList dtb__75) ((v_encExpr dtb__76) ((Base_dBytes.v_encBool dtb__77) mc1))))
  | Frontend_dAst.C_Expr_EPi (dtb__79, dtb__80, dtb__81, dtb__82, dtb__83, dtb__84) -> ((Base_dBytes.v_encTag 5) ((Base_dBytes.v_encStr dtb__79) ((Base_dBytes.v_encBool dtb__80) ((v_encMaybeQty dtb__81) ((v_encExpr dtb__82) ((v_encExpr dtb__83) mc1))))))
  | Frontend_dAst.C_Expr_EApp (dtb__85, dtb__86, dtb__87) -> ((Base_dBytes.v_encTag 4) ((v_encExpr dtb__85) ((v_encExprList dtb__86) mc1)))
  | Frontend_dAst.C_Expr_ELam (dtb__88, dtb__89, dtb__90) -> ((Base_dBytes.v_encTag 3) ((v_encStrList ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__88)) ((v_encExpr dtb__89) mc1)))
  | Frontend_dAst.C_Expr_EStr (dtb__91, dtb__92) -> ((Base_dBytes.v_encTag 2) ((Base_dBytes.v_encStr dtb__91) mc1))
  | Frontend_dAst.C_Expr_EInt (dtb__93, dtb__94) -> ((Base_dBytes.v_encTag 1) ((Base_dBytes.v_encInt dtb__93) mc1))
  | Frontend_dAst.C_Expr_EVar (dtb__95, dtb__96) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__95) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encMaybeExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__97) -> (B_dData_dList.C_List__x58__x58_ ("1", ((v_encExpr dtb__97) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", mc1))
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encCtor = (fun (mc0 : Frontend_dAst.t_Ctor) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__98; Frontend_dAst.f_Ctor_ctorType = dtb__99; Frontend_dAst.f_Ctor_ctorArity = dtb__100; Frontend_dAst.f_Ctor_ctorRef = dtb__101 } -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__98) ((v_encExpr dtb__99) ((Base_dBytes.v_encInt dtb__100) mc1))))
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encCtorListGo = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__102, dtb__103) -> ((v_encCtor dtb__102) ((v_encCtorListGo dtb__103) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encCtorList = (fun (xs : Frontend_dAst.t_Ctor B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encCtorListGo xs) acc))))

# 275 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encField = (fun (mc0 : Frontend_dAst.t_Field) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_Field_fieldName = dtb__104; Frontend_dAst.f_Field_fieldType = dtb__105; Frontend_dAst.f_Field_fieldRef = dtb__106 } -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__104) ((v_encExpr dtb__105) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encFieldListGo = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> ((v_encField dtb__107) ((v_encFieldListGo dtb__108) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encFieldList = (fun (xs : Frontend_dAst.t_Field B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encFieldListGo xs) acc))))

# 279 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassParam = (fun (mc0 : Frontend_dAst.t_ClassParam) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_ClassParam_classParamName = dtb__109; Frontend_dAst.f_ClassParam_classParamKind = dtb__110 } -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__109) ((v_encMaybeExpr dtb__110) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 207 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encClassParamListGo = (fun (mc0 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> ((v_encClassParam dtb__111) ((v_encClassParamListGo dtb__112) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 203 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassParamList = (fun (xs : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encClassParamListGo xs) acc))))

# 283 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassMethod = (fun (mc0 : Frontend_dAst.t_ClassMethod) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__113; Frontend_dAst.f_ClassMethod_classMethodType = dtb__114; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__115 } -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__113) ((v_encExpr dtb__114) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encClassMethodListGo = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> ((v_encClassMethod dtb__116) ((v_encClassMethodListGo dtb__117) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassMethodList = (fun (xs : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encClassMethodListGo xs) acc))))

# 221 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encDecls = (fun (xs : Frontend_dAst.t_Decl B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dBytes.v_lenOf xs)); ":"]), ((v_encDeclsGo xs) acc))))
# 225 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encDeclsGo = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> ((v_encDecl dtb__118) ((v_encDeclsGo dtb__119) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 287 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encDecl = (fun (mc0 : Frontend_dAst.t_Decl) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__120, dtb__121, dtb__122, dtb__123) -> ((Base_dBytes.v_encTag 7) ((v_encExprList dtb__120) ((v_encExpr dtb__121) ((v_encDecls dtb__122) mc1))))
  | Frontend_dAst.C_Decl_DClass (dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> ((Base_dBytes.v_encTag 6) ((Base_dBytes.v_encStr dtb__124) ((v_encClassParamList dtb__125) ((v_encExprList dtb__126) ((v_encClassMethodList dtb__127) mc1)))))
  | Frontend_dAst.C_Decl_DRecord (dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135) -> ((Base_dBytes.v_encTag 5) ((Base_dBytes.v_encStr dtb__129) ((v_encStrList dtb__130) ((v_encFieldList dtb__131) ((v_encStrList dtb__132) ((Base_dBytes.v_encBool dtb__133) ((Base_dBytes.v_encBool dtb__134) mc1)))))))
  | Frontend_dAst.C_Decl_DFun (dtb__136, dtb__137, dtb__138, dtb__139) -> ((Base_dBytes.v_encTag 4) ((Base_dBytes.v_encStr dtb__136) ((v_encPatList dtb__137) ((v_encExpr dtb__138) mc1))))
  | Frontend_dAst.C_Decl_DSig (dtb__140, dtb__141, dtb__142, dtb__143) -> ((Base_dBytes.v_encTag 3) ((Base_dBytes.v_encStr dtb__140) ((v_encExprList dtb__141) ((v_encExpr dtb__142) mc1))))
  | Frontend_dAst.C_Decl_DExtern (dtb__144, dtb__145, dtb__146, dtb__147) -> ((Base_dBytes.v_encTag 2) ((Base_dBytes.v_encStr dtb__144) ((Base_dBytes.v_encStr dtb__145) ((v_encExpr dtb__146) mc1))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__148, dtb__149, dtb__150) -> ((Base_dBytes.v_encTag 1) ((Base_dBytes.v_encStr dtb__148) ((v_encExpr dtb__149) mc1)))
  | Frontend_dAst.C_Decl_DData (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__151) ((v_encStrList dtb__152) ((v_encExpr dtb__153) ((v_encCtorList dtb__154) ((v_encStrList dtb__155) ((Base_dBytes.v_encBool dtb__156) ((v_encDataKind dtb__157) ((v_encDataStyle dtb__158) ((Base_dBytes.v_encBool dtb__159) mc1))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decQty = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__161) -> (match dtb__161 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__162; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 } -> (if (dtb__162 = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Qty_Q0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 })) else (if (dtb__162 = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Qty_Q1; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 325 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDataKind = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (match dtb__164 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__165; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 } -> (if (dtb__165 = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataKind_DataPlain; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 })) else (if (dtb__165 = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataKind_DataNewtype; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 339 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDataStyle = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (match dtb__167 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__168; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 } -> (if (dtb__168 = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataStyle_DataFull; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 })) else (if (dtb__168 = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataStyle_DataCompact; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 })) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 867 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decListDigits = (fun (fuel : int) (acc : int) (c : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match (Base_dBytes.v_curChar c) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (if (dtb__170 = 58) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = (Base_dBytes.v_curSkip c) })) else (if (if (dtb__170 >= 48) then (dtb__170 <= 57) else false) then (((v_decListDigits (fuel - 1)) ((acc * 10) + (dtb__170 - 48))) (Base_dBytes.v_curSkip c)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 857 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decListHead = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = (Base_dBytes.v_curChar c) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__171) -> (if (dtb__171 = 91) then (((v_decListDigits (fuel - 1)) 0) (Base_dBytes.v_curSkip c)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))

# 373 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decPat = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__172) -> (match dtb__172 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__173; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__174 } -> (if (dtb__173 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__174) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (match dtb__175 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (dtb__176, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__173 = 1) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__174) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__179; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__180 } -> (let nd_uscrut16 = ((v_decPat (fuel - 1)) dtb__180) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (match dtb__181 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (dtb__179, dtb__182, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__183 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__173 = 2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__174 })) else (if (dtb__173 = 3) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__174) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (match dtb__184 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__185; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__186 } -> (let nd_uscrut16 = ((v_decPatList (fuel - 1)) dtb__186) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__187) -> (match dtb__187 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__189 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (dtb__185, dtb__188, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__189 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__173 = 4) then (let nd_uscrut9 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__174) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (match dtb__190 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (dtb__191, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__173 = 5) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__174) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__193) -> (match dtb__193 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__194; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (dtb__194, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__173 = 6) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__174) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> (match dtb__196 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__197; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__198 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decStrPat) (fuel - 1)) dtb__198) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match dtb__199 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (dtb__197, dtb__200, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 843 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decStrPat = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> (match dtb__202 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (let nd_uscrut9 = ((v_decPat (fuel - 1)) dtb__204) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (match dtb__205 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__206; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 904 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decPatList = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decListHead fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> (match dtb__208 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 } -> ((((v_decPatListItems (fuel - 1)) dtb__209) dtb__210) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 914 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decPatListItems = (fun (fuel : int) (n : int) (bytes : Base_dBytes.t_Cur) (acc : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = bytes })) else (let nd_uscrut4 = ((v_decPat (fuel - 1)) bytes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__213 } -> ((((v_decPatListItems (fuel - 1)) (n - 1)) dtb__213) (B_dData_dList.C_List__x58__x58_ (dtb__212, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 353 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decInterpPart = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (match dtb__214 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__215; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__216 } -> (if (dtb__215 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__216) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_InterpPart_IPText (dtb__218)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__215 = 1) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__216) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (match dtb__220 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__221; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__222 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_InterpPart_IPHole (dtb__221)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__222 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 419 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decDoStmt = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__224; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__225 } -> (if (dtb__224 = 0) then (let nd_uscrut9 = ((v_decPat (fuel - 1)) dtb__225) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> (match dtb__226 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__227; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__228 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__228) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__230; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__231 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DBind (dtb__227, dtb__230, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__231 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__224 = 1) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__225) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (match dtb__232 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DExpr (dtb__233, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__224 = 2) then (let nd_uscrut9 = (((Base_dBytes.v_decList v_decBinding) (fuel - 1)) dtb__225) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> (match dtb__235 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__236; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__237 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DLet (dtb__236, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__237 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 446 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decExpr = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (match dtb__238 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__239; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__240 } -> (if (dtb__239 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match dtb__241 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__242; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__243 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (dtb__242, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__243 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 1) then (let nd_uscrut9 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__245; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__246 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt (dtb__245, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__246 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 2) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (match dtb__247 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__248; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__249 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EStr (dtb__248, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__249 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 3) then (let nd_uscrut9 = (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__251; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__252 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__252) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (match dtb__253 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__254; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELam (((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = v_noSpan })) dtb__251), dtb__254, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 4) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (match dtb__256 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__257; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__258 } -> (let nd_uscrut16 = ((v_decExprList (fuel - 1)) dtb__258) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> (match dtb__259 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__260; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__261 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp (dtb__257, dtb__260, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__261 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 5) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (match dtb__262 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__263; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__264 } -> (let nd_uscrut16 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__264) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> (match dtb__265 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__266; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__267 } -> (let nd_uscrut23 = (((Base_dBytes.v_decMaybe v_decQty) (fuel - 1)) dtb__267) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (match dtb__268 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__269; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__270 } -> (let nd_uscrut30 = ((v_decExpr (fuel - 1)) dtb__270) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> (match dtb__271 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__272; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__273 } -> (let nd_uscrut37 = ((v_decExpr (fuel - 1)) dtb__273) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__274) -> (match dtb__274 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__275; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__276 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EPi (dtb__263, dtb__266, dtb__269, dtb__272, dtb__275, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__276 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 6) then (let nd_uscrut9 = (((Base_dBytes.v_decList v_decBinding) (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__277) -> (match dtb__277 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__278; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__279 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__279) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (match dtb__280 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__281; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__282 } -> (let nd_uscrut23 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__282) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (match dtb__283 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__284; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__285 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELet (dtb__278, dtb__281, dtb__284, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__285 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 7) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (match dtb__286 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__287; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__288 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decAlt) (fuel - 1)) dtb__288) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (match dtb__289 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__290; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__291 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ECase (dtb__287, dtb__290, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__291 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 8) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (match dtb__292 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__293; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__294 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__294) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__295) -> (match dtb__295 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__296; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__297 } -> (let nd_uscrut23 = ((v_decExpr (fuel - 1)) dtb__297) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__298) -> (match dtb__298 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__299; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__300 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EIf (dtb__293, dtb__296, dtb__299, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__300 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 9) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__301) -> (match dtb__301 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__302; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__303 } -> (let nd_uscrut16 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__303) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__304) -> (match dtb__304 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__305; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__306 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EField (dtb__302, dtb__305, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__306 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 10) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__307) -> (match dtb__307 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__308; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__309 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decStrExpr) (fuel - 1)) dtb__309) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__310) -> (match dtb__310 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__311; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__312 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecord (dtb__308, dtb__311, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__312 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 11) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__313) -> (match dtb__313 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__314; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__315 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decStrExpr) (fuel - 1)) dtb__315) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__316) -> (match dtb__316 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__317; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__318 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecUpdate (dtb__314, dtb__317, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__318 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 12) then (let nd_uscrut9 = (((Base_dBytes.v_decList v_decDoStmt) (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__319) -> (match dtb__319 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__320; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__321 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EDo (dtb__320, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__321 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 13) then (let nd_uscrut9 = (((Base_dBytes.v_decList v_decInterpPart) (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__322) -> (match dtb__322 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__323; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__324 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInterp (dtb__323, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__324 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__239 = 14) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__240) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__325) -> (match dtb__325 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__326; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__327 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (dtb__326, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__327 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 758 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decBinding = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decPat (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (match dtb__328 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__329; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__330 } -> (let nd_uscrut9 = ((Base_dBytes.v_decTag fuel) dtb__330) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (match dtb__331 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__332; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__333 } -> (if (dtb__332 = 0) then (let nd_uscrut16 = ((v_decBindingValue (fuel - 1)) dtb__333) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> (match dtb__334 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__335; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__336 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = dtb__329; Frontend_dAst.f_Binding_bindValue = dtb__335; Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__336 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__332 = 1) then (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__333) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__337) -> (match dtb__337 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__338; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__339 } -> (let nd_uscrut23 = ((v_decBindingValue (fuel - 1)) dtb__339) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> (match dtb__340 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__341; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__342 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = dtb__329; Frontend_dAst.f_Binding_bindValue = dtb__341; Frontend_dAst.f_Binding_bindSig = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigType = dtb__338; Frontend_dAst.f_BindingSig_sigRef = Frontend_dAst.v_noNodeRef })); Frontend_dAst.f_Binding_bindRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__342 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 784 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decBindingValue = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__343) -> (match dtb__343 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__344; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__345 } -> (if (dtb__344 = 0) then (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__345) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__346) -> (match dtb__346 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__347; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_BindingValue_BVal (dtb__347)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__344 = 1) then (let nd_uscrut9 = (((Base_dBytes.v_decList v_decClause) (fuel - 1)) dtb__345) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> (match dtb__349 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__350; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__351 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_BindingValue_BClauses (dtb__350)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__351 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 804 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decAlt = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decPat (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (match dtb__352 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__353; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__354 } -> (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__354) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__355) -> (match dtb__355 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__356; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = dtb__353; Frontend_dAst.f_Alt_altBody = dtb__356; Frontend_dAst.f_Alt_altRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__357 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 817 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decClause = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decPatList (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__358) -> (match dtb__358 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__359; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__360 } -> (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__360) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__361) -> (match dtb__361 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__362; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__363 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_LocalClause_lcPats = dtb__359; Frontend_dAst.f_LocalClause_lcBody = dtb__362; Frontend_dAst.f_LocalClause_lcRef = Frontend_dAst.v_noNodeRef; Frontend_dAst.f_LocalClause_lcHead = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__363 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 830 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decStrExpr = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__364) -> (match dtb__364 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__366 } -> (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__366) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__367) -> (match dtb__367 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__368; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__369 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__365; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__368 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__369 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 882 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decExprList = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decListHead fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> (match dtb__370 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__371; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__372 } -> ((((v_decExprListItems (fuel - 1)) dtb__371) dtb__372) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 892 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decExprListItems = (fun (fuel : int) (n : int) (bytes : Base_dBytes.t_Cur) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = bytes })) else (let nd_uscrut4 = ((v_decExpr (fuel - 1)) bytes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> (match dtb__373 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__374; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__375 } -> ((((v_decExprListItems (fuel - 1)) (n - 1)) dtb__375) (B_dData_dList.C_List__x58__x58_ (dtb__374, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 560 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decCtor = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__376) -> (match dtb__376 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__377; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__378 } -> (if (dtb__377 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__378) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (match dtb__379 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__381) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__382) -> (match dtb__382 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__383; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__384 } -> (let nd_uscrut23 = ((Base_dBytes.v_decInt (fuel - 1)) dtb__384) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__385) -> (match dtb__385 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__386; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = dtb__380; Frontend_dAst.f_Ctor_ctorType = dtb__383; Frontend_dAst.f_Ctor_ctorArity = dtb__386; Frontend_dAst.f_Ctor_ctorRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 582 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decField = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match dtb__388 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__389; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__390 } -> (if (dtb__389 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__390) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (match dtb__391 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__392; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__393 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__393) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> (match dtb__394 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__395; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__396 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Field_fieldName = dtb__392; Frontend_dAst.f_Field_fieldType = dtb__395; Frontend_dAst.f_Field_fieldRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__396 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 601 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassParam = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__397) -> (match dtb__397 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__398; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__399 } -> (if (dtb__398 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__399) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (match dtb__400 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__401; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__402 } -> (let nd_uscrut16 = (((Base_dBytes.v_decMaybe v_decExpr) (fuel - 1)) dtb__402) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__403) -> (match dtb__403 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__404; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__405 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassParam_classParamName = dtb__401; Frontend_dAst.f_ClassParam_classParamKind = dtb__404 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__405 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 620 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassMethod = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__406) -> (match dtb__406 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__407; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__408 } -> (if (dtb__407 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__408) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__409) -> (match dtb__409 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__410; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__411 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__411) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> (match dtb__412 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__413; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__414 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassMethod_classMethodName = dtb__410; Frontend_dAst.f_ClassMethod_classMethodType = dtb__413; Frontend_dAst.f_ClassMethod_classMethodRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__414 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 639 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decDecl = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dBytes.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__415) -> (match dtb__415 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__416; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__417 } -> (if (dtb__416 = 0) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__418) -> (match dtb__418 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__419; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__420 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) dtb__420) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__421) -> (match dtb__421 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__422; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__423 } -> (let nd_uscrut23 = ((v_decExpr (fuel - 1)) dtb__423) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__424) -> (match dtb__424 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__425; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 } -> (let nd_uscrut30 = (((Base_dBytes.v_decList v_decCtor) (fuel - 1)) dtb__426) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__427) -> (match dtb__427 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__429 } -> (let nd_uscrut37 = (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) dtb__429) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__430) -> (match dtb__430 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__431; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__432 } -> (let nd_uscrut44 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__432) in (match nd_uscrut44 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (match dtb__433 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__434; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__435 } -> (let nd_uscrut51 = ((v_decDataKind (fuel - 1)) dtb__435) in (match nd_uscrut51 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__436) -> (match dtb__436 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__437; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__438 } -> (let nd_uscrut58 = ((v_decDataStyle (fuel - 1)) dtb__438) in (match nd_uscrut58 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__439) -> (match dtb__439 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__440; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__441 } -> (let nd_uscrut65 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__441) in (match nd_uscrut65 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__442) -> (match dtb__442 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__443; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__444 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DData (dtb__419, dtb__422, dtb__425, dtb__428, dtb__431, dtb__434, dtb__437, dtb__440, dtb__443, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__444 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 1) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> (match dtb__445 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__446; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__447 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__447) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__448) -> (match dtb__448 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__449; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__450 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DAxiom (dtb__446, dtb__449, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__450 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 2) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__451) -> (match dtb__451 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__452; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__453 } -> (let nd_uscrut16 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__453) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__454) -> (match dtb__454 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__455; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__456 } -> (let nd_uscrut23 = ((v_decExpr (fuel - 1)) dtb__456) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__457) -> (match dtb__457 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__458; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__459 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DExtern (dtb__452, dtb__455, dtb__458, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__459 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 3) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__460) -> (match dtb__460 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__461; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__462 } -> (let nd_uscrut16 = ((v_decExprList (fuel - 1)) dtb__462) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> (match dtb__463 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__464; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__465 } -> (let nd_uscrut23 = ((v_decExpr (fuel - 1)) dtb__465) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__466) -> (match dtb__466 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__467; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__468 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (dtb__461, dtb__464, dtb__467, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__468 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 4) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__469) -> (match dtb__469 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__470; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__471 } -> (let nd_uscrut16 = ((v_decPatList (fuel - 1)) dtb__471) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__472) -> (match dtb__472 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__473; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__474 } -> (let nd_uscrut23 = ((v_decExpr (fuel - 1)) dtb__474) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (match dtb__475 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__476; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__477 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DFun (dtb__470, dtb__473, dtb__476, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__477 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 5) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (match dtb__478 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__479; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__480 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) dtb__480) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> (match dtb__481 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__482; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__483 } -> (let nd_uscrut23 = (((Base_dBytes.v_decList v_decField) (fuel - 1)) dtb__483) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__484) -> (match dtb__484 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__485; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__486 } -> (let nd_uscrut30 = (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) dtb__486) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__487) -> (match dtb__487 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__488; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__489 } -> (let nd_uscrut37 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__489) in (match nd_uscrut37 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (match dtb__490 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__491; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__492 } -> (let nd_uscrut44 = ((Base_dBytes.v_decBool (fuel - 1)) dtb__492) in (match nd_uscrut44 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> (match dtb__493 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__494; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__495 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DRecord (dtb__479, dtb__482, dtb__485, dtb__488, dtb__491, dtb__494, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__495 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 6) then (let nd_uscrut9 = ((Base_dBytes.v_decStr (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__496) -> (match dtb__496 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__497; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__498 } -> (let nd_uscrut16 = (((Base_dBytes.v_decList v_decClassParam) (fuel - 1)) dtb__498) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__499) -> (match dtb__499 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__500; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__501 } -> (let nd_uscrut23 = ((v_decExprList (fuel - 1)) dtb__501) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__502) -> (match dtb__502 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__503; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__504 } -> (let nd_uscrut30 = (((Base_dBytes.v_decList v_decClassMethod) (fuel - 1)) dtb__504) in (match nd_uscrut30 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> (match dtb__505 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__506; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__507 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DClass (dtb__497, dtb__500, dtb__503, dtb__506, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__507 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else (if (dtb__416 = 7) then (let nd_uscrut9 = ((v_decExprList (fuel - 1)) dtb__417) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__508) -> (match dtb__508 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__509; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__510 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__510) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__511) -> (match dtb__511 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__512; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__513 } -> (let nd_uscrut23 = ((v_decDecls (fuel - 1)) dtb__513) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__514) -> (match dtb__514 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__515; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__516 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DInstance (dtb__509, dtb__512, dtb__515, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__516 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 926 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decDecls = (fun (fuel : int) (bytes : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decListHead fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (match dtb__517 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__518; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 } -> ((((v_decDeclsItems (fuel - 1)) dtb__518) dtb__519) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 936 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decDeclsItems = (fun (fuel : int) (n : int) (bytes : Base_dBytes.t_Cur) (acc : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = bytes })) else (let nd_uscrut4 = ((v_decDecl (fuel - 1)) bytes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (match dtb__520 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__521; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__522 } -> ((((v_decDeclsItems (fuel - 1)) (n - 1)) dtb__522) (B_dData_dList.C_List__x58__x58_ (dtb__521, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 948 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decPatComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decPat (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__523) -> (match dtb__523 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__524; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__525 } -> (if (Base_dBytes.v_curAtEnd dtb__525) then (B_dData_dMaybe.C_Maybe_Just (dtb__524)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 955 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExprComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decExpr (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (match dtb__526 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__527; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__528 } -> (if (Base_dBytes.v_curAtEnd dtb__528) then (B_dData_dMaybe.C_Maybe_Just (dtb__527)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 962 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDeclComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decDecl (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__529) -> (match dtb__529 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__530; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__531 } -> (if (Base_dBytes.v_curAtEnd dtb__531) then (B_dData_dMaybe.C_Maybe_Just (dtb__530)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 969 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decQtyComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decQty (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__532) -> (match dtb__532 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__533; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__534 } -> (if (Base_dBytes.v_curAtEnd dtb__534) then (B_dData_dMaybe.C_Maybe_Just (dtb__533)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 976 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decInterpPartComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decInterpPart (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (match dtb__535 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__536; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__537 } -> (if (Base_dBytes.v_curAtEnd dtb__537) then (B_dData_dMaybe.C_Maybe_Just (dtb__536)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 983 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDoStmtComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decDoStmt (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__538) -> (match dtb__538 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__539; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__540 } -> (if (Base_dBytes.v_curAtEnd dtb__540) then (B_dData_dMaybe.C_Maybe_Just (dtb__539)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 990 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decCtorComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decCtor (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__541) -> (match dtb__541 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__542; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__543 } -> (if (Base_dBytes.v_curAtEnd dtb__543) then (B_dData_dMaybe.C_Maybe_Just (dtb__542)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 997 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decFieldComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decField (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (match dtb__544 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__545; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__546 } -> (if (Base_dBytes.v_curAtEnd dtb__546) then (B_dData_dMaybe.C_Maybe_Just (dtb__545)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1004 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassParamComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decClassParam (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__547) -> (match dtb__547 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__548; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__549 } -> (if (Base_dBytes.v_curAtEnd dtb__549) then (B_dData_dMaybe.C_Maybe_Just (dtb__548)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1011 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassMethodComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decClassMethod (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> (match dtb__550 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__551; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__552 } -> (if (Base_dBytes.v_curAtEnd dtb__552) then (B_dData_dMaybe.C_Maybe_Just (dtb__551)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1018 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDeclsComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decDecls (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__553) -> (match dtb__553 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__554; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__555 } -> (if (Base_dBytes.v_curAtEnd dtb__555) then (B_dData_dMaybe.C_Maybe_Just (dtb__554)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 1033 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encExportItem = (fun (mc0 : Frontend_dAst.t_ExportItem) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__556, dtb__557, dtb__558) -> ((Base_dBytes.v_encTag 4) ((Base_dBytes.v_encStr dtb__556) (((Base_dBytes.v_encMaybe Base_dBytes.v_encStr) dtb__557) mc1)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__559, dtb__560) -> ((Base_dBytes.v_encTag 3) ((Base_dBytes.v_encStr dtb__559) mc1))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__561, dtb__562, dtb__563) -> ((Base_dBytes.v_encTag 2) ((Base_dBytes.v_encStr dtb__561) (((Base_dBytes.v_encList Base_dBytes.v_encStr) dtb__562) mc1)))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__564, dtb__565) -> ((Base_dBytes.v_encTag 1) ((Base_dBytes.v_encStr dtb__564) mc1))
  | Frontend_dAst.C_ExportItem_XBare (dtb__566, dtb__567) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__566) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encExportMembers = (fun (mc0 : Frontend_dAst.t_ExportMembers) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__568) -> ((Base_dBytes.v_encTag 2) (((Base_dBytes.v_encList Base_dBytes.v_encStr) dtb__568) mc1))
  | Frontend_dAst.C_ExportMembers_EMAll -> ((Base_dBytes.v_encTag 1) mc1)
  | Frontend_dAst.C_ExportMembers_EMNone -> ((Base_dBytes.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1045 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encExportSpec = (fun (mc0 : Frontend_dAst.t_ExportSpec) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__569, dtb__570, dtb__571) -> ((Base_dBytes.v_encTag 1) ((Base_dBytes.v_encStr dtb__569) ((v_encExportMembers dtb__570) mc1)))
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__572, dtb__573) -> ((Base_dBytes.v_encTag 0) ((Base_dBytes.v_encStr dtb__572) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1049 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encOpacity = (fun (mc0 : Frontend_dAst.t_Opacity) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Opacity_OpacityAbstract -> ((Base_dBytes.v_encTag 2) mc1)
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((Base_dBytes.v_encTag 1) mc1)
  | Frontend_dAst.C_Opacity_OpacityOpaque -> ((Base_dBytes.v_encTag 0) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1054 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encOpacitySpec = (fun (o : Frontend_dAst.t_OpacitySpec) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (o).Frontend_dAst.f_OpacitySpec_opacityName) ((v_encOpacity (o).Frontend_dAst.f_OpacitySpec_opacityKind) acc)))

# 1058 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encModDecl = (fun (m : Frontend_dAst.t_ModDecl) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (m).Frontend_dAst.f_ModDecl_modDeclName) ((Base_dBytes.v_encBool (m).Frontend_dAst.f_ModDecl_modDeclHasExportList) (((Base_dBytes.v_encList v_encExportItem) (m).Frontend_dAst.f_ModDecl_modDeclExportItems) (((Base_dBytes.v_encList v_encExportSpec) (m).Frontend_dAst.f_ModDecl_modDeclExports) (((Base_dBytes.v_encList v_encExportItem) (m).Frontend_dAst.f_ModDecl_modDeclReexports) (((Base_dBytes.v_encList v_encOpacitySpec) (m).Frontend_dAst.f_ModDecl_modDeclOpacity) acc)))))))

# 1076 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encImport = (fun (i : Frontend_dAst.t_Import) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (i).Frontend_dAst.f_Import_importName) ((Base_dBytes.v_encBool (i).Frontend_dAst.f_Import_importIsQualified) (((Base_dBytes.v_encMaybe Base_dBytes.v_encStr) (i).Frontend_dAst.f_Import_importAlias) acc))))

# 1081 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encFixity = (fun (f : Frontend_dAst.t_FixityDecl) (acc : string B_dData_dList.t_List) -> ((Base_dBytes.v_encStr (f).Frontend_dAst.f_FixityDecl_fixityOp) ((Base_dBytes.v_encInt (f).Frontend_dAst.f_FixityDecl_fixityLevel) ((Base_dBytes.v_encInt (f).Frontend_dAst.f_FixityDecl_fixityAssoc) acc))))

# 1065 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encSourceFile = (fun (f : Frontend_dAst.t_SourceFile) (acc : string B_dData_dList.t_List) -> (((Base_dBytes.v_encMaybe v_encModDecl) (f).Frontend_dAst.f_SourceFile_sourceFileModDecl) (((Base_dBytes.v_encList v_encImport) (f).Frontend_dAst.f_SourceFile_sourceFileImports) (((Base_dBytes.v_encList v_encFixity) (f).Frontend_dAst.f_SourceFile_sourceFileFixities) (((Base_dBytes.v_encList v_encDecl) (f).Frontend_dAst.f_SourceFile_sourceFileDecls) (((Base_dBytes.v_encList v_encExportSpec) (f).Frontend_dAst.f_SourceFile_sourceFileExports) (((Base_dBytes.v_encList v_encExportItem) (f).Frontend_dAst.f_SourceFile_sourceFileReexports) (((Base_dBytes.v_encList v_encOpacitySpec) (f).Frontend_dAst.f_SourceFile_sourceFileOpacity) acc))))))))

# 1086 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExportItem = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dBytes.v_thenPair ((Base_dBytes.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dBytes.t_Cur) -> (if (tag = 0) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (n, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tag = 1) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XTypeAll (n, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tag = 2) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) b2)) (fun (ms : string B_dData_dList.t_List) (b3 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XTypeSome (n, ms, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))) else (if (tag = 3) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XModule (n, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tag = 4) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decMaybe Base_dBytes.v_decStr) (fuel - 1)) b2)) (fun (alias : string B_dData_dMaybe.t_Maybe) (b3 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (n, alias, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))) else B_dData_dMaybe.C_Maybe_Nothing)))))))))

# 1102 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExportMembers = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dBytes.v_thenPair ((Base_dBytes.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dBytes.t_Cur) -> (if (tag = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = b1 })) else (if (tag = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMAll; B_dData_dTuple.f_Tuple2_t2_u1 = b1 })) else (if (tag = 2) then ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList Base_dBytes.v_decStr) (fuel - 1)) b1)) (fun (ms : string B_dData_dList.t_List) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportMembers_EMOnly (ms)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else B_dData_dMaybe.C_Maybe_Nothing)))))))

# 1116 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExportSpec = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dBytes.v_thenPair ((Base_dBytes.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dBytes.t_Cur) -> (if (tag = 0) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportSpec_ESValue (n, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))) else (if (tag = 1) then ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((v_decExportMembers (fuel - 1)) b2)) (fun (ms : Frontend_dAst.t_ExportMembers) (b3 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportSpec_ESType (n, ms, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 1129 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decOpacity = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dBytes.v_thenPair ((Base_dBytes.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dBytes.t_Cur) -> (if (tag = 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Opacity_OpacityOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = b1 })) else (if (tag = 1) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Opacity_OpacityTransparent; B_dData_dTuple.f_Tuple2_t2_u1 = b1 })) else (if (tag = 2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Opacity_OpacityAbstract; B_dData_dTuple.f_Tuple2_t2_u1 = b1 })) else B_dData_dMaybe.C_Maybe_Nothing)))))))

# 1143 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decOpacitySpec = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((v_decOpacity (fuel - 1)) b1)) (fun (kind : Frontend_dAst.t_Opacity) (b2 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_OpacitySpec_opacityName = name; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = v_noSpan }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 1150 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decModDecl = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decBool (fuel - 1)) b1)) (fun (hasList : bool) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decExportItem) (fuel - 1)) b2)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (b3 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decExportSpec) (fuel - 1)) b3)) (fun (exports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (b4 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decExportItem) (fuel - 1)) b4)) (fun (reexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (b5 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decOpacitySpec) (fuel - 1)) b5)) (fun (opacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) (b6 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = hasList; Frontend_dAst.f_ModDecl_modDeclExportItems = items; Frontend_dAst.f_ModDecl_modDeclExports = exports; Frontend_dAst.f_ModDecl_modDeclReexports = reexports; Frontend_dAst.f_ModDecl_modDeclOpacity = opacity; Frontend_dAst.f_ModDecl_modDeclRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b6 })))))))))))))))

# 1157 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decImport = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decBool (fuel - 1)) b1)) (fun (qual : bool) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decMaybe Base_dBytes.v_decStr) (fuel - 1)) b2)) (fun (alias : string B_dData_dMaybe.t_Maybe) (b3 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = qual; Frontend_dAst.f_Import_importAlias = alias; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 1164 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decFixity = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decStr (fuel - 1)) c)) (fun (op : string) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decInt (fuel - 1)) b1)) (fun (level : int) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair ((Base_dBytes.v_decInt (fuel - 1)) b2)) (fun (assoc : int) (b3 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_FixityDecl_fixityOp = op; Frontend_dAst.f_FixityDecl_fixityLevel = level; Frontend_dAst.f_FixityDecl_fixityAssoc = assoc; Frontend_dAst.f_FixityDecl_fixityRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 1177 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decSourceFileGo = (fun (fuel : int) (c : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decMaybe v_decModDecl) (fuel - 1)) c)) (fun (modDecl : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (b1 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decImport) (fuel - 1)) b1)) (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (b2 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decFixity) (fuel - 1)) b2)) (fun (fixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (b3 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decDecl) (fuel - 1)) b3)) (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (b4 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decExportSpec) (fuel - 1)) b4)) (fun (exports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (b5 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decExportItem) (fuel - 1)) b5)) (fun (reexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (b6 : Base_dBytes.t_Cur) -> ((Base_dBytes.v_thenPair (((Base_dBytes.v_decList v_decOpacitySpec) (fuel - 1)) b6)) (fun (opacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) (b7 : Base_dBytes.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_SourceFile_sourceFileModDecl = modDecl; Frontend_dAst.f_SourceFile_sourceFileImports = imports; Frontend_dAst.f_SourceFile_sourceFileFixities = fixities; Frontend_dAst.f_SourceFile_sourceFileDecls = decls; Frontend_dAst.f_SourceFile_sourceFileExports = exports; Frontend_dAst.f_SourceFile_sourceFileReexports = reexports; Frontend_dAst.f_SourceFile_sourceFileOpacity = opacity }; B_dData_dTuple.f_Tuple2_t2_u1 = b7 })))))))))))))))))

# 1171 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decSourceFileComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decSourceFileGo (String.length s)) (Base_dBytes.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__574) -> (match dtb__574 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__575; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__576 } -> (if (Base_dBytes.v_curAtEnd dtb__576) then (B_dData_dMaybe.C_Maybe_Just (dtb__575)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
