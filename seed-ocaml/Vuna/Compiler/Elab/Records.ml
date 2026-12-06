open Vuna_runtime
type t_RecordFieldMeta = { f_RecordFieldMeta_recordFieldName : string; f_RecordFieldMeta_recordFieldType : Frontend_dAst.t_Expr; f_RecordFieldMeta_recordFieldIndex : int }
and t_RecordMeta = { f_RecordMeta_recordMetaName : string; f_RecordMeta_recordMetaParams : string B_dData_dList.t_List; f_RecordMeta_recordMetaFields : t_RecordFieldMeta B_dData_dList.t_List; f_RecordMeta_recordMetaDerivings : string B_dData_dList.t_List; f_RecordMeta_recordMetaDerivingVia : bool; f_RecordMeta_recordMetaCtor : string; f_RecordMeta_recordMetaLinear : bool }

# 40 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_recordFieldPairs = (fun (mc0 : t_RecordFieldMeta B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__0).f_RecordFieldMeta_recordFieldName; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__0).f_RecordFieldMeta_recordFieldType }, (v_recordFieldPairs dtb__1)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 45 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_recordFieldNames = (fun (mc0 : t_RecordFieldMeta B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (B_dData_dList.C_List__x58__x58_ ((dtb__2).f_RecordFieldMeta_recordFieldName, (v_recordFieldNames dtb__3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Elab/Records.vuna"
let rec v_lookupRecord = (fun (mc0 : string) (mc1 : t_RecordMeta B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (if ((dtb__4).f_RecordMeta_recordMetaName = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__4)) else ((v_lookupRecord mc0) dtb__5))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_fieldNamesOf = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__6, dtb__7) -> (match dtb__6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__8; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__9 } -> (B_dData_dList.C_List__x58__x58_ (dtb__8, (v_fieldNamesOf dtb__7)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Elab/Records.vuna"
let rec v_lookupProvided = (fun (mc0 : string) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> (if (dtb__12 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__13)) else ((v_lookupProvided mc0) dtb__11))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Elab/Records.vuna"
let rec v_hasDuplicateFieldNames = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__16; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__17 } -> (match ((v_lookupProvided dtb__16) dtb__15) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_hasDuplicateFieldNames dtb__15)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Elab/Records.vuna"
let v_missingFieldMsg = (fun (sp : Base_dLoc.t_Span) (fname : string) -> ((Base_dErrorCatalog_dCatalogSupport.v_withDiagSpan sp) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_RecordMissingField (fname))) (((dtp_arrayInsertAt [||]) 0) fname))))

# 72 "Vuna/Compiler/Elab/Records.vuna"
let v_unknownFieldMsg = (fun (sp : Base_dLoc.t_Span) (fname : string) -> ((Base_dErrorCatalog_dCatalogSupport.v_withDiagSpan sp) ((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_RecordUnknownField (fname))) (((dtp_arrayInsertAt [||]) 0) fname))))

# 75 "Vuna/Compiler/Elab/Records.vuna"
let v_duplicateFieldMsg = (fun (sp : Base_dLoc.t_Span) -> ((Base_dErrorCatalog_dCatalogSupport.v_withDiagSpan sp) ((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_RecordDuplicateField) [||])))

# 78 "Vuna/Compiler/Elab/Records.vuna"
let rec v_hasUnknownFields = (fun (mc0 : string B_dData_dList.t_List) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (match dtb__19 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__21; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__22 } -> (if ((B_dData_dList.v_memName dtb__21) mc0) then ((v_hasUnknownFields mc0) dtb__20) else true)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Elab/Records.vuna"
let rec v_firstUnknownFieldMsg = (fun (mc0 : Base_dLoc.t_Span) (mc1 : string B_dData_dList.t_List) mc2 -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (match dtb__23 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__26 } -> (if ((B_dData_dList.v_memName dtb__25) mc1) then (((v_firstUnknownFieldMsg mc0) mc1) dtb__24) else ((v_unknownFieldMsg mc0) dtb__25))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((v_unknownFieldMsg mc0) "")
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_recordFieldsOf = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> (B_dData_dList.C_List__x58__x58_ ({ f_RecordFieldMeta_recordFieldName = (Frontend_dAst.v_fieldName dtb__27); f_RecordFieldMeta_recordFieldType = (Frontend_dAst.v_fieldType dtb__27); f_RecordFieldMeta_recordFieldIndex = mc1 }, ((v_recordFieldsOf dtb__28) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 105 "Vuna/Compiler/Elab/Records.vuna"
let v_recordParamVarExprs = (fun (params : string B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, (Frontend_dAst.v_detachedNodeRef sp))))) params))

# 108 "Vuna/Compiler/Elab/Records.vuna"
let v_recordRetType = (fun (dname : string) (params : string B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (dname, (Frontend_dAst.v_detachedNodeRef sp))), ((v_recordParamVarExprs params) sp), (Frontend_dAst.v_detachedNodeRef sp))))

# 119 "Vuna/Compiler/Elab/Records.vuna"
let rec v_recordArrowTypeGo = (fun (mc0 : int) (mc1 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc2 : Frontend_dAst.t_Expr) (mc3 : Base_dLoc.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (Frontend_dAst.C_Expr_EPi ((Frontend_dReserved.v_recordArgBinderName mc0), false, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.v_fieldType dtb__29), ((((v_recordArrowTypeGo (mc0 + 1)) dtb__30) mc2) mc3), (Frontend_dAst.v_detachedNodeRef mc3)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Records.vuna"
let v_recordArrowType = (fun (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (ret : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> ((((v_recordArrowTypeGo 0) fields) ret) sp))

# 132 "Vuna/Compiler/Elab/Records.vuna"
let rec v_recordParamPis = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dLoc.t_Span) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> (Frontend_dAst.C_Expr_EPi (dtb__31, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef mc2))), (((v_recordParamPis dtb__32) mc1) mc2), (Frontend_dAst.v_detachedNodeRef mc2)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vuna/Compiler/Elab/Records.vuna"
let v_recordCtorType = (fun (params : string B_dData_dList.t_List) (fields : Frontend_dAst.t_Field B_dData_dList.t_List) (ret : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (((v_recordParamPis params) (((v_recordArrowType fields) ret) sp)) sp))

# 174 "Vuna/Compiler/Elab/Records.vuna"
let rec v_desugarPatternFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record pattern desugar") else (match pat with
  | Frontend_dAst.C_Pat_PWild (dtb__33) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PWild (dtb__33))))
  | Frontend_dAst.C_Pat_PVar (dtb__34, dtb__35) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PVar (dtb__34, dtb__35))))
  | Frontend_dAst.C_Pat_PAs (dtb__36, dtb__37, dtb__38) -> ((Base_dCheck.v_bind (((v_desugarPatternFuel (fuel - 1)) records) dtb__37)) (fun (p : Frontend_dAst.t_Pat) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PAs (dtb__36, p, dtb__38))))))
  | Frontend_dAst.C_Pat_PInt (dtb__39, dtb__40) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PInt (dtb__39, dtb__40))))
  | Frontend_dAst.C_Pat_PStr (dtb__41, dtb__42) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PStr (dtb__41, dtb__42))))
  | Frontend_dAst.C_Pat_PCon (dtb__43, dtb__44, dtb__45) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (x : Frontend_dAst.t_Pat) -> (((v_desugarPatternFuel (fuel - 1)) records) x))) dtb__44)) (fun (ps : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PCon (dtb__43, ps, dtb__45))))))
  | Frontend_dAst.C_Pat_PRecord (dtb__46, dtb__47, dtb__48) -> (match ((v_lookupRecord dtb__46) records) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__48)) (Base_dErrorCatalog_dElab.C_TcError_UnknownRecord (dtb__46))) dtb__46)
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> (if (v_hasDuplicateFieldNames dtb__47) then (Base_dDiagnostic.C_Check_ErrC ((v_duplicateFieldMsg (Frontend_dAst.v_nodeRefSpan dtb__48)))) else (if ((v_hasUnknownFields (v_recordFieldNames (dtb__49).f_RecordMeta_recordMetaFields)) dtb__47) then (Base_dDiagnostic.C_Check_ErrC ((((v_firstUnknownFieldMsg (Frontend_dAst.v_nodeRefSpan dtb__48)) (v_recordFieldNames (dtb__49).f_RecordMeta_recordMetaFields)) dtb__47))) else ((Base_dCheck.v_bind (((((v_desugarRecordPatternFieldsFuel (fuel - 1)) records) (dtb__49).f_RecordMeta_recordMetaFields) dtb__47) (Frontend_dAst.v_nodeRefSpan dtb__48))) (fun (ps : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Pat_PCon ((dtb__49).f_RecordMeta_recordMetaCtor, ps, dtb__48))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 191 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarRecordPatternFieldsFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (fdefs : t_RecordFieldMeta B_dData_dList.t_List) (provided : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record pattern desugar") else (match fdefs with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match ((v_lookupProvided (dtb__50).f_RecordFieldMeta_recordFieldName) provided) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind (((((v_desugarRecordPatternFieldsFuel (fuel - 1)) records) dtb__51) provided) sp)) (fun (ps : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef sp))), ps))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__52) -> ((Base_dCheck.v_bind (((v_desugarPatternFuel (fuel - 1)) records) dtb__52)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (((((v_desugarRecordPatternFieldsFuel (fuel - 1)) records) dtb__51) provided) sp)) (fun (ps : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (p2, ps))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 171 "Vuna/Compiler/Elab/Records.vuna"
let v_desugarPattern = (fun (records : t_RecordMeta B_dData_dList.t_List) (pat : Frontend_dAst.t_Pat) -> (((v_desugarPatternFuel ((Frontend_dAstWeight.v_patBudget 64) pat)) records) pat))

# 331 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_recordInstancePatsFrom = (fun (i : int) (remaining : int) (sp : Base_dLoc.t_Span) -> (if (remaining <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ((Frontend_dReserved.v_recordHiddenFieldBinderName i), (Frontend_dAst.v_detachedNodeRef sp))), (((v_recordInstancePatsFrom (i + 1)) (remaining - 1)) sp)))))

# 327 "Vuna/Compiler/Elab/Records.vuna"
let v_recordInstancePats = (fun (n : int) (sp : Base_dLoc.t_Span) -> (((v_recordInstancePatsFrom 0) n) sp))

# 340 "Vuna/Compiler/Elab/Records.vuna"
let v_hasFieldInstanceDecl = (fun (rname : string) (params : string B_dData_dList.t_List) (ctor : string) (n : int) (fi : int) (fname : string) (fty : Frontend_dAst.t_Expr) -> (let fsp = (Frontend_dAst.v_exprSpan fty) in (let fref = (Frontend_dAst.v_detachedNodeRef fsp) in (let recType = (match params with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar (rname, fref))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (rname, fref)), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, fref)))) params), fref))
) in (let label = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_hasFieldLabelName, fref)), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (fname, fref)), B_dData_dList.C_List_Nil)), fref)) in (let head = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_hasFieldClassName, fref)), (B_dData_dList.C_List__x58__x58_ (label, (B_dData_dList.C_List__x58__x58_ (recType, (B_dData_dList.C_List__x58__x58_ (fty, B_dData_dList.C_List_Nil)))))), fref)) in (let pats = ((v_recordInstancePats n) fsp) in (let body = (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar ("p", fref)), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = (Frontend_dAst.C_Pat_PCon (ctor, pats, fref)); Frontend_dAst.f_Alt_altBody = (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_recordHiddenFieldBinderName fi), fref)); Frontend_dAst.f_Alt_altRef = fref }, B_dData_dList.C_List_Nil)), fref)) in (let meth = (Frontend_dAst.C_Decl_DFun (Base_dIntrinsics.v_hasFieldMethodName, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PVar ("p", fref)), B_dData_dList.C_List_Nil)), body, fref)) in (Frontend_dAst.C_Decl_DInstance (B_dData_dList.C_List_Nil, head, (B_dData_dList.C_List__x58__x58_ (meth, B_dData_dList.C_List_Nil)), fref)))))))))))

# 320 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_recordHasFieldInstancesGo = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : int) (mc4 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : int) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (match dtb__53 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__55; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__56 } -> (B_dData_dList.C_List__x58__x58_ ((((((((v_hasFieldInstanceDecl mc0) mc1) mc2) mc3) mc5) dtb__55) dtb__56), ((((((v_recordHasFieldInstancesGo mc0) mc1) mc2) mc3) dtb__54) (mc5 + 1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Elab/Records.vuna"
let v_recordHasFieldInstancesOf = (fun (r : t_RecordMeta) -> ((((((v_recordHasFieldInstancesGo (r).f_RecordMeta_recordMetaName) (r).f_RecordMeta_recordMetaParams) (r).f_RecordMeta_recordMetaCtor) (B_dData_dList.v_length (r).f_RecordMeta_recordMetaFields)) (v_recordFieldPairs (r).f_RecordMeta_recordMetaFields)) 0))

# 303 "Vuna/Compiler/Elab/Records.vuna"
let rec v_recordHasFieldInstances = (fun (mc0 : t_RecordMeta B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> ((B_dData_dList.v_append (v_recordHasFieldInstancesOf dtb__57)) (v_recordHasFieldInstances dtb__58))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 383 "Vuna/Compiler/Elab/Records.vuna"
let v_ctorName = (fun (dname : string) -> dname)

# 89 "Vuna/Compiler/Elab/Records.vuna"
let[@tail_mod_cons] rec v_recordsOfDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__59 with
  | Frontend_dAst.C_Decl_DRecord (dtb__61, dtb__62, dtb__63, dtb__64, dtb__65, dtb__66, dtb__67) -> (B_dData_dList.C_List__x58__x58_ ({ f_RecordMeta_recordMetaName = dtb__61; f_RecordMeta_recordMetaParams = dtb__62; f_RecordMeta_recordMetaFields = ((v_recordFieldsOf dtb__63) 0); f_RecordMeta_recordMetaDerivings = dtb__64; f_RecordMeta_recordMetaDerivingVia = dtb__65; f_RecordMeta_recordMetaCtor = (v_ctorName dtb__61); f_RecordMeta_recordMetaLinear = dtb__66 }, (v_recordsOfDecls dtb__60)))
  | _ -> (v_recordsOfDecls dtb__60)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Elab/Records.vuna"
let rec v_expandCaseAsGo = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : Frontend_dAst.t_Pat) (mc2 : Frontend_dAst.t_Expr) (mc3 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | Frontend_dAst.C_Pat_PAs (dtb__68, dtb__69, dtb__70) -> ((((v_expandCaseAsGo mc0) dtb__69) (Frontend_dAst.C_Expr_ELet ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (Frontend_dAst.C_Pat_PVar (dtb__68, dtb__70)); Frontend_dAst.f_Binding_bindValue = (Frontend_dAst.C_BindingValue_BVal (mc0)); Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = dtb__70 }, B_dData_dList.C_List_Nil)), mc2, false, dtb__70))) mc3)
  | _ -> { Frontend_dAst.f_Alt_altPat = mc1; Frontend_dAst.f_Alt_altBody = mc2; Frontend_dAst.f_Alt_altRef = mc3 }
))

# 391 "Vuna/Compiler/Elab/Records.vuna"
let v_expandCaseAs = (fun (scrut : Frontend_dAst.t_Expr) (alt : Frontend_dAst.t_Alt) -> ((((v_expandCaseAsGo scrut) (alt).Frontend_dAst.f_Alt_altPat) (alt).Frontend_dAst.f_Alt_altBody) (alt).Frontend_dAst.f_Alt_altRef))

# 203 "Vuna/Compiler/Elab/Records.vuna"
let rec v_desugarExprFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (e : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else (match e with
  | Frontend_dAst.C_Expr_EVar (dtb__71, dtb__72) -> (Base_dDiagnostic.C_Check_OkC (e))
  | Frontend_dAst.C_Expr_EInt (dtb__73, dtb__74) -> (Base_dDiagnostic.C_Check_OkC (e))
  | Frontend_dAst.C_Expr_EStr (dtb__75, dtb__76) -> (Base_dDiagnostic.C_Check_OkC (e))
  | Frontend_dAst.C_Expr_EFloat (dtb__77, dtb__78) -> (Base_dDiagnostic.C_Check_OkC (e))
  | Frontend_dAst.C_Expr_ELam (dtb__79, dtb__80, dtb__81) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__80)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELam (dtb__79, b2, dtb__81))))))
  | Frontend_dAst.C_Expr_EApp (dtb__82, dtb__83, dtb__84) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__82)) (fun (f2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarExprFuel (fuel - 1)) records)) dtb__83)) (fun (a2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (f2, a2, dtb__84))))))))
  | Frontend_dAst.C_Expr_ELet (dtb__85, dtb__86, dtb__87, dtb__88) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarBindFuel (fuel - 1)) records)) dtb__85)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__86)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (b2, body2, dtb__87, dtb__88))))))))
  | Frontend_dAst.C_Expr_ECase (dtb__89, dtb__90, dtb__91) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__89)) (fun (s2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarAltFuel (fuel - 1)) records)) dtb__90)) (fun (a2 : Frontend_dAst.t_Alt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ECase (s2, ((B_dData_dList.v_map (v_expandCaseAs s2)) a2), dtb__91))))))))
  | Frontend_dAst.C_Expr_EIf (dtb__92, dtb__93, dtb__94, dtb__95) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__92)) (fun (c2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__93)) (fun (t2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__94)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EIf (c2, t2, e2, dtb__95))))))))))
  | Frontend_dAst.C_Expr_EField (dtb__96, dtb__97, dtb__98) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__96)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EField (b, dtb__97, dtb__98))))))
  | Frontend_dAst.C_Expr_ERecord (dtb__99, dtb__100, dtb__101) -> (match ((v_lookupRecord dtb__99) records) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__101)) (Base_dErrorCatalog_dElab.C_TcError_UnknownRecord (dtb__99))) dtb__99)
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> (if (v_hasDuplicateFieldNames dtb__100) then (Base_dDiagnostic.C_Check_ErrC ((v_duplicateFieldMsg (Frontend_dAst.v_nodeRefSpan dtb__101)))) else (if ((v_hasUnknownFields (v_recordFieldNames (dtb__102).f_RecordMeta_recordMetaFields)) dtb__100) then (Base_dDiagnostic.C_Check_ErrC ((((v_firstUnknownFieldMsg (Frontend_dAst.v_nodeRefSpan dtb__101)) (v_recordFieldNames (dtb__102).f_RecordMeta_recordMetaFields)) dtb__100))) else ((Base_dCheck.v_bind (((((v_desugarRecordValuesFuel (fuel - 1)) records) (dtb__102).f_RecordMeta_recordMetaFields) dtb__100) (Frontend_dAst.v_nodeRefSpan dtb__101))) (fun (vs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((dtb__102).f_RecordMeta_recordMetaCtor, dtb__101)), vs, dtb__101))))))))
  | _ -> failwith "DT: impossible branch"
)
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__103, dtb__104, dtb__105) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__103)) (fun (b : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarFieldValueFuel (fuel - 1)) records)) dtb__104)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecUpdate (b, fs, dtb__105))))))))
  | Frontend_dAst.C_Expr_EDo (dtb__106, dtb__107) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarDoStmtFuel (fuel - 1)) records)) dtb__106)) (fun (s2 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EDo (s2, dtb__107))))))
  | Frontend_dAst.C_Expr_EPi (dtb__108, dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__111)) (fun (d2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__112)) (fun (c2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__108, dtb__109, dtb__110, d2, c2, dtb__113))))))))
  | Frontend_dAst.C_Expr_EInterp (dtb__114, dtb__115) -> (Base_dDiagnostic.v_icInternal "unreordered infix/paren in elaboration")
  | _ -> failwith "DT: impossible branch"
)))
# 230 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarDoStmtFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (stmt : Frontend_dAst.t_DoStmt) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else (match stmt with
  | Frontend_dAst.C_DoStmt_DBind (dtb__116, dtb__117, dtb__118) -> ((Base_dCheck.v_bind (((v_desugarPatternFuel (fuel - 1)) records) dtb__116)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__117)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DBind (p2, e2, dtb__118))))))))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__119, dtb__120) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) dtb__119)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DExpr (e2, dtb__120))))))
  | Frontend_dAst.C_DoStmt_DLet (dtb__121, dtb__122) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarBindFuel (fuel - 1)) records)) dtb__121)) (fun (b2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_DoStmt_DLet (b2, dtb__122))))))
  | _ -> failwith "DT: impossible branch"
)))
# 240 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarRecordValuesFuel = (fun (mc0 : int) (mc1 : t_RecordMeta B_dData_dList.t_List) (mc2 : t_RecordFieldMeta B_dData_dList.t_List) (mc3 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else (match ((v_lookupProvided (dtb__123).f_RecordFieldMeta_recordFieldName) mc3) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (((v_missingFieldMsg mc4) (dtb__123).f_RecordFieldMeta_recordFieldName)))
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (mc0 - 1)) mc1) dtb__125)) (fun (v2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind (((((v_desugarRecordValuesFuel (mc0 - 1)) mc1) dtb__124) mc3) mc4)) (fun (vs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (v2, vs))))))))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 251 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarFieldValueFuel = (fun (mc0 : int) (mc1 : t_RecordMeta B_dData_dList.t_List) (mc2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__126; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__127 } -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else ((Base_dCheck.v_bind (((v_desugarExprFuel (mc0 - 1)) mc1) dtb__127)) (fun (v2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__126; B_dData_dTuple.f_Tuple2_t2_u1 = v2 })))))
  | _ -> failwith "DT: impossible branch"
))
# 258 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarBindFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (b : Frontend_dAst.t_Binding) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else ((Base_dCheck.v_bind (((v_desugarPatternFuel (fuel - 1)) records) (b).Frontend_dAst.f_Binding_bindPat)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (((v_desugarBindingValueFuel (fuel - 1)) records) (b).Frontend_dAst.f_Binding_bindValue)) (fun (v2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((v_desugarBindingSigFuel (fuel - 1)) records) (b).Frontend_dAst.f_Binding_bindSig)) (fun (s2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ({ b with Frontend_dAst.f_Binding_bindPat = p2; Frontend_dAst.f_Binding_bindValue = v2; Frontend_dAst.f_Binding_bindSig = s2 }))))))))))
# 267 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarBindingValueFuel = (fun (mc0 : int) (mc1 : t_RecordMeta B_dData_dList.t_List) (mc2 : Frontend_dAst.t_BindingValue) -> (match mc2 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__128) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarLocalClauseFuel mc0) mc1)) dtb__128)) (fun (c2 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (c2))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__129) -> ((Base_dCheck.v_bind (((v_desugarExprFuel mc0) mc1) dtb__129)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))
# 275 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarBindingSigFuel = (fun (mc0 : int) (mc1 : t_RecordMeta B_dData_dList.t_List) (mc2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((v_desugarExprFuel mc0) mc1) cx))) (dtb__130).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((v_desugarExprFuel mc0) mc1) (dtb__130).Frontend_dAst.f_BindingSig_sigType)) (fun (t2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ dtb__130 with Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = t2 }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))
# 283 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarLocalClauseFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (clause : Frontend_dAst.t_LocalClause) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((v_desugarPatternFuel (fuel - 1)) records)) (clause).Frontend_dAst.f_LocalClause_lcPats)) (fun (p2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) (clause).Frontend_dAst.f_LocalClause_lcBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ clause with Frontend_dAst.f_LocalClause_lcPats = p2; Frontend_dAst.f_LocalClause_lcBody = b2 }))))))))
# 292 "Vuna/Compiler/Elab/Records.vuna"
and v_desugarAltFuel = (fun (fuel : int) (records : t_RecordMeta B_dData_dList.t_List) (alt : Frontend_dAst.t_Alt) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "record desugar") else ((Base_dCheck.v_bind (((v_desugarPatternFuel (fuel - 1)) records) (alt).Frontend_dAst.f_Alt_altPat)) (fun (p2 : Frontend_dAst.t_Pat) -> ((Base_dCheck.v_bind (((v_desugarExprFuel (fuel - 1)) records) (alt).Frontend_dAst.f_Alt_altBody)) (fun (b2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ alt with Frontend_dAst.f_Alt_altPat = p2; Frontend_dAst.f_Alt_altBody = b2 }))))))))

# 386 "Vuna/Compiler/Elab/Records.vuna"
let v_desugarExpr = (fun (a1 : t_RecordMeta B_dData_dList.t_List) (a2 : Frontend_dAst.t_Expr) -> (((v_desugarExprFuel ((Frontend_dAstWeight.v_exprBudget 512) a2)) a1) a2))

# 151 "Vuna/Compiler/Elab/Records.vuna"
let rec v_desugarRecordDecl = (fun (records : t_RecordMeta B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (match d with
  | Frontend_dAst.C_Decl_DFun (dtb__131, dtb__132, dtb__133, dtb__134) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (v_desugarPattern records)) dtb__132)) (fun (pats2 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((v_desugarExpr records) dtb__133)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__131, pats2, body2, dtb__134))))))))
  | Frontend_dAst.C_Decl_DData (dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> (Base_dDiagnostic.C_Check_OkC (d))
  | Frontend_dAst.C_Decl_DRecord (dtb__145, dtb__146, dtb__147, dtb__148, dtb__149, dtb__150, dtb__151) -> (Base_dDiagnostic.C_Check_OkC (d))
  | Frontend_dAst.C_Decl_DClass (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (Base_dDiagnostic.C_Check_OkC (d))
  | Frontend_dAst.C_Decl_DInstance (dtb__157, dtb__158, dtb__159, dtb__160) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (v_desugarRecordDecl records)) dtb__159)) (fun (ms : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (dtb__157, dtb__158, ms, dtb__160))))))
  | Frontend_dAst.C_Decl_DSig (dtb__161, dtb__162, dtb__163, dtb__164) -> (Base_dDiagnostic.C_Check_OkC (d))
  | Frontend_dAst.C_Decl_DAxiom (dtb__165, dtb__166, dtb__167) -> (Base_dDiagnostic.C_Check_OkC (d))
  | Frontend_dAst.C_Decl_DExtern (dtb__168, dtb__169, dtb__170, dtb__171) -> (Base_dDiagnostic.C_Check_OkC (d))
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Elab/Records.vuna"
let v_desugarRecords = (fun (records : t_RecordMeta B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCheck.v_traverse (v_desugarRecordDecl records)) decls))

# 373 "Vuna/Compiler/Elab/Records.vuna"
let v_prepareDeclsWithRecords = (fun (auxRecords : t_RecordMeta B_dData_dList.t_List) (decls0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let records = ((B_dData_dList.v_append auxRecords) (v_recordsOfDecls decls0)) in ((Base_dCheck.v_bind ((v_desugarRecords records) decls0)) (fun (ds : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = records; B_dData_dTuple.f_Tuple2_t2_u1 = ds }))))))

# 369 "Vuna/Compiler/Elab/Records.vuna"
let v_prepareDeclsWith = (fun (auxDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (decls0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_prepareDeclsWithRecords (v_recordsOfDecls auxDecls)) decls0))

# 364 "Vuna/Compiler/Elab/Records.vuna"
let v_prepareDecls = (fun (decls0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_prepareDeclsWith B_dData_dList.C_List_Nil) decls0))

# 23 "Vuna/Compiler/Elab/Records.vuna"
let v_recordFieldName = (fun (p : t_RecordFieldMeta) -> (match p with
  | { f_RecordFieldMeta_recordFieldName = dtb__172; f_RecordFieldMeta_recordFieldType = dtb__173; f_RecordFieldMeta_recordFieldIndex = dtb__174 } -> dtb__172
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Compiler/Elab/Records.vuna"
let v_recordFieldType = (fun (p : t_RecordFieldMeta) -> (match p with
  | { f_RecordFieldMeta_recordFieldName = dtb__175; f_RecordFieldMeta_recordFieldType = dtb__176; f_RecordFieldMeta_recordFieldIndex = dtb__177 } -> dtb__176
  | _ -> failwith "DT: impossible branch"
))

# 25 "Vuna/Compiler/Elab/Records.vuna"
let v_recordFieldIndex = (fun (p : t_RecordFieldMeta) -> (match p with
  | { f_RecordFieldMeta_recordFieldName = dtb__178; f_RecordFieldMeta_recordFieldType = dtb__179; f_RecordFieldMeta_recordFieldIndex = dtb__180 } -> dtb__180
  | _ -> failwith "DT: impossible branch"
))

# 30 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaName = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__181; f_RecordMeta_recordMetaParams = dtb__182; f_RecordMeta_recordMetaFields = dtb__183; f_RecordMeta_recordMetaDerivings = dtb__184; f_RecordMeta_recordMetaDerivingVia = dtb__185; f_RecordMeta_recordMetaCtor = dtb__186; f_RecordMeta_recordMetaLinear = dtb__187 } -> dtb__181
  | _ -> failwith "DT: impossible branch"
))

# 31 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaParams = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__188; f_RecordMeta_recordMetaParams = dtb__189; f_RecordMeta_recordMetaFields = dtb__190; f_RecordMeta_recordMetaDerivings = dtb__191; f_RecordMeta_recordMetaDerivingVia = dtb__192; f_RecordMeta_recordMetaCtor = dtb__193; f_RecordMeta_recordMetaLinear = dtb__194 } -> dtb__189
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaFields = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__195; f_RecordMeta_recordMetaParams = dtb__196; f_RecordMeta_recordMetaFields = dtb__197; f_RecordMeta_recordMetaDerivings = dtb__198; f_RecordMeta_recordMetaDerivingVia = dtb__199; f_RecordMeta_recordMetaCtor = dtb__200; f_RecordMeta_recordMetaLinear = dtb__201 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaDerivings = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__202; f_RecordMeta_recordMetaParams = dtb__203; f_RecordMeta_recordMetaFields = dtb__204; f_RecordMeta_recordMetaDerivings = dtb__205; f_RecordMeta_recordMetaDerivingVia = dtb__206; f_RecordMeta_recordMetaCtor = dtb__207; f_RecordMeta_recordMetaLinear = dtb__208 } -> dtb__205
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaDerivingVia = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__209; f_RecordMeta_recordMetaParams = dtb__210; f_RecordMeta_recordMetaFields = dtb__211; f_RecordMeta_recordMetaDerivings = dtb__212; f_RecordMeta_recordMetaDerivingVia = dtb__213; f_RecordMeta_recordMetaCtor = dtb__214; f_RecordMeta_recordMetaLinear = dtb__215 } -> dtb__213
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaCtor = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__216; f_RecordMeta_recordMetaParams = dtb__217; f_RecordMeta_recordMetaFields = dtb__218; f_RecordMeta_recordMetaDerivings = dtb__219; f_RecordMeta_recordMetaDerivingVia = dtb__220; f_RecordMeta_recordMetaCtor = dtb__221; f_RecordMeta_recordMetaLinear = dtb__222 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Elab/Records.vuna"
let v_recordMetaLinear = (fun (p : t_RecordMeta) -> (match p with
  | { f_RecordMeta_recordMetaName = dtb__223; f_RecordMeta_recordMetaParams = dtb__224; f_RecordMeta_recordMetaFields = dtb__225; f_RecordMeta_recordMetaDerivings = dtb__226; f_RecordMeta_recordMetaDerivingVia = dtb__227; f_RecordMeta_recordMetaCtor = dtb__228; f_RecordMeta_recordMetaLinear = dtb__229 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))
