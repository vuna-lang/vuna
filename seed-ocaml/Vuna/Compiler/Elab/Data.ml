open Vuna_runtime
# 78 "Vuna/Compiler/Elab/Data.vuna"
let rec v_kindResultLevel = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__0) -> (B_dData_dMaybe.C_Maybe_Just (dtb__0))
  | Core_dTerm.C_Term_TPi (dtb__1, dtb__2, dtb__3, dtb__4, dtb__5) -> (v_kindResultLevel dtb__5)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 138 "Vuna/Compiler/Elab/Data.vuna"
let rec v_famSpineHead = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TRecord (dtb__6, dtb__7) -> (dtb__6 = mc0)
  | Core_dTerm.C_Term_TApp (dtb__8, dtb__9, dtb__10, dtb__11) -> ((v_famSpineHead mc0) dtb__8)
  | Core_dTerm.C_Term_TGlobal (dtb__12) -> (dtb__12 = mc0)
  | _ -> false
))

# 105 "Vuna/Compiler/Elab/Data.vuna"
let rec v_famAsPiDomain = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__13, dtb__14, dtb__15) -> (if (if ((v_famAsPiDomain mc0) dtb__13) then true else ((v_famAsPiDomain mc0) dtb__14)) then true else ((v_famAsPiDomain mc0) dtb__15))
  | Core_dTerm.C_Term_TCase (dtb__16, dtb__17) -> (if ((v_famAsPiDomain mc0) dtb__16) then true else ((v_famAsPiDomainAlts mc0) dtb__17))
  | Core_dTerm.C_Term_TRecUpd (dtb__18, dtb__19, dtb__20, dtb__21, dtb__22) -> (if ((v_famAsPiDomain mc0) dtb__18) then true else ((v_famAsPiDomain mc0) dtb__22))
  | Core_dTerm.C_Term_TProj (dtb__23, dtb__24, dtb__25, dtb__26, dtb__27) -> ((v_famAsPiDomain mc0) dtb__23)
  | Core_dTerm.C_Term_TRecord (dtb__28, dtb__29) -> ((v_famAsPiDomainArgs mc0) dtb__29)
  | Core_dTerm.C_Term_TMk (dtb__30, dtb__31) -> ((v_famAsPiDomainArgs mc0) dtb__31)
  | Core_dTerm.C_Term_TCon (dtb__32, dtb__33) -> ((v_famAsPiDomainArgs mc0) dtb__33)
  | Core_dTerm.C_Term_TApp (dtb__34, dtb__35, dtb__36, dtb__37) -> (if ((v_famAsPiDomain mc0) dtb__34) then true else ((v_famAsPiDomain mc0) dtb__35))
  | Core_dTerm.C_Term_TLam (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> (if ((v_famAsPiDomainSlot mc0) dtb__40) then true else ((v_famAsPiDomain mc0) dtb__42))
  | Core_dTerm.C_Term_TPi (dtb__43, dtb__44, dtb__45, dtb__46, dtb__47) -> (if (if ((v_famSpineHead mc0) dtb__46) then true else ((v_famAsPiDomain mc0) dtb__46)) then true else ((v_famAsPiDomain mc0) dtb__47))
  | _ -> false
))
# 120 "Vuna/Compiler/Elab/Data.vuna"
and v_famAsPiDomainArgs = (fun (mc0 : string) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (match dtb__48 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 } -> (if ((v_famAsPiDomain mc0) dtb__50) then true else ((v_famAsPiDomainArgs mc0) dtb__49))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 124 "Vuna/Compiler/Elab/Data.vuna"
and v_famAsPiDomainAlts = (fun (mc0 : string) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__52, dtb__53) -> (if ((v_famAsPiDomain mc0) (dtb__52).Core_dTerm.f_CaseAlt_caseAltBody) then true else ((v_famAsPiDomainAlts mc0) dtb__53))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 128 "Vuna/Compiler/Elab/Data.vuna"
and v_famAsPiDomainSlot = (fun (mc0 : string) (mc1 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> (match dtb__54 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__55; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__56; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__57 } -> (if ((v_famAsPiDomainMaybe mc0) dtb__56) then true else ((v_famAsPiDomainMaybe mc0) dtb__57))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 133 "Vuna/Compiler/Elab/Data.vuna"
and v_famAsPiDomainMaybe = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> ((v_famAsPiDomain mc0) dtb__58)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vuna/Compiler/Elab/Data.vuna"
let rec v_countSurfacePis = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__59, dtb__60, dtb__61) -> (match dtb__59 with
  | Frontend_dAst.C_Expr_EVar (dtb__62, dtb__63) -> (if (dtb__62 = "->") then (match dtb__60 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | B_dData_dList.C_List_Nil -> (1 + (v_countSurfacePis dtb__66))
  | _ -> 0
)
  | _ -> 0
)
  | _ -> 0
) else 0)
  | _ -> 0
)
  | Frontend_dAst.C_Expr_EPi (dtb__68, dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> (1 + (v_countSurfacePis dtb__72))
  | _ -> 0
))

# 171 "Vuna/Compiler/Elab/Data.vuna"
let rec v_countTelePis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__74, dtb__75, dtb__76, dtb__77, dtb__78) -> (1 + (v_countTelePis dtb__78))
  | _ -> 0
))

# 175 "Vuna/Compiler/Elab/Data.vuna"
let rec v_ctorFieldSortsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : int) (mc4 : int) (mc5 : Core_dTerm.t_Level) (mc6 : string) (mc7 : string) (mc8 : Base_dSource.t_Span) (mc9 : Frontend_dAst.t_Expr) -> (match mc9 with
  | Frontend_dAst.C_Expr_EApp (dtb__79, dtb__80, dtb__81) -> (match dtb__79 with
  | Frontend_dAst.C_Expr_EVar (dtb__82, dtb__83) -> (if (dtb__82 = "->") then (match dtb__80 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__85 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (match dtb__87 with
  | B_dData_dList.C_List_Nil -> ((((((((((((v_ctorFieldSortsBinder mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) mc8) "_") dtb__84) dtb__86)
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
)
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
)
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
) else (Base_dDiag.C_Check_OkC (mc2)))
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
)
  | Frontend_dAst.C_Expr_EPi (dtb__88, dtb__89, dtb__90, dtb__91, dtb__92, dtb__93) -> ((((((((((((v_ctorFieldSortsBinder mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) mc8) dtb__88) dtb__91) dtb__92)
  | _ -> (Base_dDiag.C_Check_OkC (mc2))
))
# 182 "Vuna/Compiler/Elab/Data.vuna"
and v_ctorFieldSortsBinder = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (pos : int) (arity : int) (famLevel : Core_dTerm.t_Level) (fam : string) (cname : string) (csp : Base_dSource.t_Span) (name : string) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) -> ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType globals) ctx) ec) dom)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__94; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__95; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__96 } -> (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__94) ctx) in (if (pos < arity) then ((((((((((v_ctorFieldSortsGo globals) ctx2) dtb__96) (pos + 1)) arity) famLevel) fam) cname) csp) cod) else (if (if ((Core_dTerm.v_levelLt dtb__95) famLevel) then true else ((Core_dTerm.v_levelEq dtb__95) famLevel)) then (if ((v_famAsPiDomain fam) dtb__94) then (let field = (pos - arity) in (let msg = (String.concat "" ["field #"; (string_of_int field); ": the family occurs as a function argument type (negative position)"]) in ((((Base_dDiagnostics_dTc.v_tcErr2 csp) (Base_dDiagnostics_dTc.C_TcErr_CtorNotStrictlyPositive ((Frontend_dAst.v_ctorDisplayName cname), msg))) (Frontend_dAst.v_ctorDisplayName cname)) msg))) else ((((((((((v_ctorFieldSortsGo globals) ctx2) dtb__96) (pos + 1)) arity) famLevel) fam) cname) csp) cod)) else (let field = (pos - arity) in (let msg = (String.concat "" ["field #"; (string_of_int field); ": its type sorts into Type "; (string_of_int (Core_dTerm.v_levelToInt dtb__95)); ", above the family level Type "; (string_of_int (Core_dTerm.v_levelToInt famLevel))]) in ((((Base_dDiagnostics_dTc.v_tcErr2 csp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName cname), msg))) (Frontend_dAst.v_ctorDisplayName cname)) msg))))))
  | _ -> failwith "DT: impossible branch"
))))

# 151 "Vuna/Compiler/Elab/Data.vuna"
let v_checkCtorFieldSorts = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arity : int) (famLevel : Core_dTerm.t_Level) (fam : string) (cname : string) (csp : Base_dSource.t_Span) (tyPis : int) (tyExpr : Frontend_dAst.t_Expr) -> (let surfacePis = (v_countSurfacePis tyExpr) in (if (surfacePis <> tyPis) then ((((Base_dDiagnostics_dTc.v_tcErr2 csp) (Base_dDiagnostics_dTc.C_TcErr_CtorError ((Frontend_dAst.v_ctorDisplayName cname), "cannot verify the universe level of its field types; write the constructor type as a Pi chain"))) cname) "cannot verify the universe level of its field types; write the constructor type as a Pi chain") else ((((((((((v_ctorFieldSortsGo globals) ctx) ec) 0) arity) famLevel) fam) cname) csp) tyExpr))))

# 28 "Vuna/Compiler/Elab/Data.vuna"
let v_elabCtor = (fun (gl : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (famKind : Core_dTerm.t_Term) (fam : string) (arity : int) (famLevel : Core_dTerm.t_Level) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Ctor) -> (match c with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__97; Frontend_dAst.f_Ctor_ctorType = dtb__98; Frontend_dAst.f_Ctor_ctorArity = dtb__99; Frontend_dAst.f_Ctor_ctorRef = dtb__100 } -> (let tyExpr2 = (if (Elab_dMeta.v_hasFamParams dtb__98) then dtb__98 else (((Elab_dMeta.v_prependFamParams famKind) dtb__98) (Frontend_dAst.v_nodeRefSpan dtb__100))) in ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType gl) Elab_dTypes.v_emptyCtx) ec) tyExpr2)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__101; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__102; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__103 } -> (let tyTerm = (((Elab_dMeta.v_zonkTerm dtb__103) 0) dtb__101) in (match (Core_dTerm.v_resultSpine (Elab_dMeta.v_dropParams tyTerm)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__104; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__105 } -> (if (dtb__104 <> fam) then ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__100)) (Base_dDiagnostics_dTc.C_TcErr_CtorDoesNotReturn ((Frontend_dAst.v_ctorDisplayName dtb__97), fam))) (Frontend_dAst.v_ctorDisplayName dtb__97)) fam) else (if ((B_dData_dList.v_length dtb__105) <> arity) then ((((Base_dDiagnostics_dTc.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__100)) (Base_dDiagnostics_dTc.C_TcErr_CtorWrongIndices ((Frontend_dAst.v_ctorDisplayName dtb__97), fam))) (Frontend_dAst.v_ctorDisplayName dtb__97)) fam) else ((Base_dCommon.v_bind ((((((((((v_checkCtorFieldSorts gl) Elab_dTypes.v_emptyCtx) dtb__103) arity) famLevel) fam) dtb__97) (Frontend_dAst.v_nodeRefSpan dtb__100)) (v_countTelePis tyTerm)) tyExpr2)) (fun (_u : Elab_dTypes.t_Ec) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Elab_dTypes.f_DtCtor_dtCtorName = dtb__97; Elab_dTypes.f_DtCtor_dtCtorFamily = fam; Elab_dTypes.f_DtCtor_dtCtorTelescope = (Elab_dMeta.v_teleOfType tyTerm); Elab_dTypes.f_DtCtor_dtCtorType = tyTerm; Elab_dTypes.f_DtCtor_dtCtorSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__100))) }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__103 }))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Elab/Data.vuna"
let rec v_elabCtorsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : string) (mc3 : int) (mc4 : Core_dTerm.t_Level) (mc5 : Elab_dTypes.t_Ec) (mc6 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> ((Base_dCommon.v_bind (((((((v_elabCtor mc0) mc1) mc2) mc3) mc4) mc5) dtb__106)) (fun (p : (Elab_dTypes.t_DtCtor, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__108; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__109 } -> ((Base_dCommon.v_bind (((((((v_elabCtorsGo mc0) mc1) mc2) mc3) mc4) dtb__109) dtb__107)) (fun (q : (Elab_dTypes.t_DtCtor B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__110; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__111 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__108, dtb__110)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__111 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc5 }))
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Elab/Data.vuna"
let v_elabCtors = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fam : string) (arity : int) (famLevel : Core_dTerm.t_Level) (ec : Elab_dTypes.t_Ec) (ctors : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (let gl = ((B_dData_dList.v_append globals) (B_dContainer_dHashMap.v_toList (Elab_dTypes.v_ecGlobalsTbl ec))) in (let famKind = (match ((Elab_dMeta.v_globalLookup fam) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> dtb__112
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
) in (((((((v_elabCtorsGo gl) famKind) fam) arity) famLevel) ec) ctors))))

# 211 "Vuna/Compiler/Elab/Data.vuna"
let v_dataIsNewtype = (fun (mc0 : Frontend_dAst.t_DataKind) -> (match mc0 with
  | Frontend_dAst.C_DataKind_DataPlain -> false
  | Frontend_dAst.C_DataKind_DataNewtype -> true
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Elab/Data.vuna"
let v_elabDataHead = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (ds : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2) -> (match ds with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__113; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__114 } -> (match dtb__113 with
  | Frontend_dAst.C_Decl_DData (dtb__115, dtb__116, dtb__117, dtb__118, dtb__119, dtb__120, dtb__121, dtb__122, dtb__123, dtb__124) -> (if (Elab_dPrelude.v_redeclareBannedName dtb__115) then (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__124)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__115))) dtb__115) else ((Base_dCommon.v_bind ((((Elab_dTerm.v_checkType globals) Elab_dTypes.v_emptyCtx) ec) dtb__117)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__125; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__126; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__127 } -> (let fullKind = ((Elab_dPrelude.v_prependParams dtb__116) (((Elab_dMeta.v_zonkTerm dtb__127) 0) dtb__125)) in (let tele = (Elab_dMeta.v_splitKind fullKind) in (let arity = (B_dData_dList.v_length tele) in (if (B_dData_dBool.v_not (Elab_dMeta.v_kindWellFormed fullKind)) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__124)) Base_dDiagnostics_dTc.C_TcErr_DataKindArrows) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = { Elab_dMeta.f_DataHead_dataHeadName = dtb__115; Elab_dMeta.f_DataHead_dataHeadKind = fullKind; Elab_dMeta.f_DataHead_dataHeadArity = arity }; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = fullKind }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__127 }))))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Decl_DRecord (dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> (if (Elab_dPrelude.v_redeclareBannedName dtb__128) then (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__134)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__128))) dtb__128) else (let fullKind = ((Elab_dPrelude.v_prependParams dtb__129) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))) in (let arity = (B_dData_dList.v_length dtb__129) in (if (B_dData_dBool.v_not (Elab_dMeta.v_kindWellFormed fullKind)) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__134)) Base_dDiagnostics_dTc.C_TcErr_DataKindArrows) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = { Elab_dMeta.f_DataHead_dataHeadName = dtb__128; Elab_dMeta.f_DataHead_dataHeadKind = fullKind; Elab_dMeta.f_DataHead_dataHeadArity = arity }; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__128; B_dData_dTuple.f_Tuple2_t2_u1 = fullKind }, B_dData_dList.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__135, dtb__136, dtb__137) -> ((Elab_dTypes.v_errAt dtb__114) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DExtern (dtb__138, dtb__139, dtb__140, dtb__141) -> ((Elab_dTypes.v_errAt dtb__114) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DSig (dtb__142, dtb__143, dtb__144, dtb__145) -> ((Elab_dTypes.v_errAt dtb__114) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DFun (dtb__146, dtb__147, dtb__148, dtb__149) -> ((Elab_dTypes.v_errAt dtb__114) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DClass (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154) -> ((Elab_dTypes.v_errAt dtb__114) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DInstance (dtb__155, dtb__156, dtb__157, dtb__158) -> ((Elab_dTypes.v_errAt dtb__114) "DT: internal: expected a data declaration")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Compiler/Elab/Data.vuna"
let rec v_elabDataHeadsRound = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dMeta.t_DataHead B_dData_dList.t_List) (mc4 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__159, dtb__160) -> (let nd_uscrut8 = (((v_elabDataHead mc1) mc2) dtb__159) in (match nd_uscrut8 with
  | Base_dDiag.C_Check_OkC (dtb__161) -> (match dtb__161 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__162; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__163; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__164 } -> (((((v_elabDataHeadsRound dtb__160) ((B_dData_dList.v_append mc1) dtb__163)) dtb__164) (B_dData_dList.C_List__x58__x58_ (dtb__162, mc3))) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__165) -> (((((v_elabDataHeadsRound dtb__160) mc1) mc2) mc3) (B_dData_dList.C_List__x58__x58_ (dtb__159, mc4)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple4_t4_u0 = mc3; B_dData_dTuple.f_Tuple4_t4_u1 = mc1; B_dData_dTuple.f_Tuple4_t4_u2 = mc2; B_dData_dTuple.f_Tuple4_t4_u3 = (B_dData_dList.v_reverse mc4) }
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Elab/Data.vuna"
let v_elabDataHeadsNoProgress = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (match (((v_elabDataHead mc0) mc1) dtb__166) with
  | Base_dDiag.C_Check_ErrC (dtb__168) -> (Base_dDiag.C_Check_ErrC (dtb__168))
  | Base_dDiag.C_Check_OkC (dtb__169) -> (Base_dDiag.v_icInternal "data head registration made no progress")
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "no failed data declarations")
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Compiler/Elab/Data.vuna"
let rec v_elabDataHeadsFuel = (fun (fuel : int) (pending : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (heads : Elab_dMeta.t_DataHead B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icInternal "data head registration fuel exhausted") else (match pending with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse heads); B_dData_dTuple.f_Tuple3_t3_u1 = globals; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | _ -> (match (((((v_elabDataHeadsRound pending) globals) ec) heads) B_dData_dList.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__170; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__171; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__172; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__173 } -> (match dtb__173 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse dtb__170); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__171; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__172 }))
  | _ -> (if ((B_dData_dList.v_length dtb__173) = (B_dData_dList.v_length pending)) then (((v_elabDataHeadsNoProgress globals) ec) dtb__173) else (((((v_elabDataHeadsFuel (fuel - 1)) dtb__173) dtb__171) dtb__172) dtb__170))
)
  | _ -> failwith "DT: impossible branch"
)
)))

# 262 "Vuna/Compiler/Elab/Data.vuna"
let v_elabDataHeads = (fun (pending : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (heads : Elab_dMeta.t_DataHead B_dData_dList.t_List) -> (((((v_elabDataHeadsFuel 64) pending) globals) ec) heads))

# 300 "Vuna/Compiler/Elab/Data.vuna"
let rec v_skipParamPis = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__174, dtb__175, dtb__176, dtb__177, dtb__178) -> (if (mc0 <= 0) then mc1 else ((v_skipParamPis (mc0 - 1)) dtb__178))
  | _ -> mc1
))

# 306 "Vuna/Compiler/Elab/Data.vuna"
let v_recordFieldIndependent = (fun (i : int) (dom : Core_dTerm.t_Term) -> (B_dData_dBool.v_not (Core_dTerm.v_hasNegativeVar (((Core_dTerm.v_shift 0) (0 - i)) dom))))

# 309 "Vuna/Compiler/Elab/Data.vuna"
let rec v_dtFieldsOfRecordGo = (fun (mc0 : Elab_dRecords.t_RecordFieldMeta B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__179, dtb__180) -> (match mc2 with
  | Core_dTerm.C_Term_TPi (dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> (if (B_dData_dBool.v_not ((v_recordFieldIndependent mc1) dtb__184)) then (Base_dDiag.v_icInternal (String.concat "" ["record field `"; (dtb__179).Elab_dRecords.f_RecordFieldMeta_recordFieldName; "` references a previous field"])) else ((Base_dCommon.v_bind (((v_dtFieldsOfRecordGo dtb__180) (mc1 + 1)) dtb__185)) (fun (more : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Elab_dTypes.f_DtFieldMeta_dtFieldName = (dtb__179).Elab_dRecords.f_RecordFieldMeta_recordFieldName; Elab_dTypes.f_DtFieldMeta_dtFieldIndex = mc1; Elab_dTypes.f_DtFieldMeta_dtFieldType = (((Core_dTerm.v_shift 0) (0 - mc1)) dtb__184) }, more)))))))
  | _ -> (Base_dDiag.v_icInternal "record field table is longer than the constructor telescope")
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Elab/Data.vuna"
let v_dtFieldsOfRecord = (fun (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (dname : string) (arity : int) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match ((Elab_dRecords.v_lookupRecord dname) records) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> (let nd_uscrut6 = ctors in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (match dtb__188 with
  | B_dData_dList.C_List_Nil -> (((v_dtFieldsOfRecordGo (dtb__186).Elab_dRecords.f_RecordMeta_recordMetaFields) 0) ((v_skipParamPis arity) (Elab_dTypes.v_dtCtorType dtb__187)))
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Elab/Data.vuna"
let v_sameCtorSet = (fun (expected : string B_dData_dList.t_List) (actual : string B_dData_dList.t_List) -> (if ((B_dData_dList.v_length expected) = (B_dData_dList.v_length actual)) then ((B_dData_dList.v_allMem expected) actual) else false))

# 323 "Vuna/Compiler/Elab/Data.vuna"
let rec v_elabDataBodies = (fun (decls : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (heads : Elab_dMeta.t_DataHead B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (acc : Elab_dTypes.t_DtData B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) -> (match decls with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u1 = globals; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | B_dData_dList.C_List__x58__x58_ (dtb__189, dtb__190) -> (match dtb__189 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 } -> (match dtb__191 with
  | Frontend_dAst.C_Decl_DData (dtb__193, dtb__194, dtb__195, dtb__196, dtb__197, dtb__198, dtb__199, dtb__200, dtb__201, dtb__202) -> (let nd_uscrut23 = ((Elab_dMeta.v_lookupDataHead dtb__193) heads) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (match dtb__203 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__205 } -> (let tele = (Elab_dMeta.v_splitKind dtb__204) in (let famLevel = (match (v_kindResultLevel dtb__204) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> dtb__209
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.v_levelZero
  | _ -> failwith "DT: impossible branch"
) in (if (if dtb__198 then (B_dData_dBool.v_not (v_dataIsNewtype dtb__199)) else false) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__202)) Base_dDiagnostics_dTc.C_TcErr_DerivingViaOnlyNewtype) else ((Base_dCommon.v_bind ((((((v_elabCtors globals) dtb__193) dtb__205) famLevel) ec) dtb__196)) (fun (q : (Elab_dTypes.t_DtCtor B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__206; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 } -> ((Base_dCommon.v_bind ((((v_dtFieldsOfRecord records) dtb__193) (B_dData_dList.v_length tele)) dtb__206)) (fun (fields : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) -> (let viaClasses = (if dtb__198 then dtb__197 else B_dData_dList.C_List_Nil) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dtb__193; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = dtb__206; Elab_dTypes.f_DtData_dtDataKind = dtb__204; Elab_dTypes.f_DtData_dtDataViaClasses = viaClasses; Elab_dTypes.f_DtData_dtDataLinear = dtb__201; Elab_dTypes.f_DtData_dtDataNewtype = (v_dataIsNewtype dtb__199); Elab_dTypes.f_DtData_dtDataFields = fields; Elab_dTypes.f_DtData_dtDataIsRecord = false } in (match (Base_dIntrinsics.v_canonicalCtorsFor dtb__193) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> (if ((v_sameCtorSet dtb__208) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) dtb__206)) then ((((((v_elabDataBodies dtb__190) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__206))) ((Elab_dTypes.v_ecAddData dtb__207) dd)) (B_dData_dList.C_List__x58__x58_ (dd, acc))) records) else (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__202)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__193))) dtb__193))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_elabDataBodies dtb__190) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__206))) ((Elab_dTypes.v_ecAddData dtb__207) dd)) (B_dData_dList.C_List__x58__x58_ (dd, acc))) records)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt (Frontend_dAst.v_nodeRefSpan dtb__202)) ("DT: internal: missing data head for " ^ dtb__193))
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DRecord (dtb__210, dtb__211, dtb__212, dtb__213, dtb__214, dtb__215, dtb__216) -> (let nd_uscrut20 = ((Elab_dMeta.v_lookupDataHead dtb__210) heads) in (match nd_uscrut20 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (let tele = (Elab_dMeta.v_splitKind dtb__218) in (let famLevel = (match (v_kindResultLevel dtb__218) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> dtb__223
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.v_levelZero
  | _ -> failwith "DT: impossible branch"
) in (let ctorExpr = ((((Elab_dRecords.v_recordCtorType dtb__211) dtb__212) (((Elab_dRecords.v_recordRetType dtb__210) dtb__211) (Frontend_dAst.v_nodeRefSpan dtb__216))) (Frontend_dAst.v_nodeRefSpan dtb__216)) in (let ctorAst = { Frontend_dAst.f_Ctor_ctorName = dtb__210; Frontend_dAst.f_Ctor_ctorType = ctorExpr; Frontend_dAst.f_Ctor_ctorArity = (B_dData_dList.v_length dtb__212); Frontend_dAst.f_Ctor_ctorRef = dtb__216 } in ((Base_dCommon.v_bind ((((((v_elabCtors globals) dtb__210) dtb__219) famLevel) ec) (B_dData_dList.C_List__x58__x58_ (ctorAst, B_dData_dList.C_List_Nil)))) (fun (q : (Elab_dTypes.t_DtCtor B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__220; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__221 } -> ((Base_dCommon.v_bind ((((v_dtFieldsOfRecord records) dtb__210) (B_dData_dList.v_length tele)) dtb__220)) (fun (fieldsMeta : Elab_dTypes.t_DtFieldMeta B_dData_dList.t_List) -> (let viaClasses = (if dtb__214 then dtb__213 else B_dData_dList.C_List_Nil) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dtb__210; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = dtb__220; Elab_dTypes.f_DtData_dtDataKind = dtb__218; Elab_dTypes.f_DtData_dtDataViaClasses = viaClasses; Elab_dTypes.f_DtData_dtDataLinear = dtb__215; Elab_dTypes.f_DtData_dtDataNewtype = false; Elab_dTypes.f_DtData_dtDataFields = fieldsMeta; Elab_dTypes.f_DtData_dtDataIsRecord = true } in (match (Base_dIntrinsics.v_canonicalCtorsFor dtb__210) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__222) -> (if ((v_sameCtorSet dtb__222) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) dtb__220)) then ((((((v_elabDataBodies dtb__190) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__220))) ((Elab_dTypes.v_ecAddData dtb__221) dd)) (B_dData_dList.C_List__x58__x58_ (dd, acc))) records) else (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__216)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__210))) dtb__210))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_elabDataBodies dtb__190) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__220))) ((Elab_dTypes.v_ecAddData dtb__221) dd)) (B_dData_dList.C_List__x58__x58_ (dd, acc))) records)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt (Frontend_dAst.v_nodeRefSpan dtb__216)) ("DT: internal: missing data head for " ^ dtb__210))
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DAxiom (dtb__224, dtb__225, dtb__226) -> ((((((v_elabDataBodies dtb__190) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DExtern (dtb__227, dtb__228, dtb__229, dtb__230) -> ((((((v_elabDataBodies dtb__190) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DSig (dtb__231, dtb__232, dtb__233, dtb__234) -> ((((((v_elabDataBodies dtb__190) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DFun (dtb__235, dtb__236, dtb__237, dtb__238) -> ((((((v_elabDataBodies dtb__190) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DClass (dtb__239, dtb__240, dtb__241, dtb__242, dtb__243) -> ((((((v_elabDataBodies dtb__190) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DInstance (dtb__244, dtb__245, dtb__246, dtb__247) -> ((((((v_elabDataBodies dtb__190) heads) globals) ec) acc) records)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 447 "Vuna/Compiler/Elab/Data.vuna"
let v_viaShapeOkWith = (fun (dname : string) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (fams : string B_dData_dList.t_List) (info : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (if ((B_dData_dList.v_memName dname) fams) then (let nd_uscrut4 = ((Elab_dRepresentation.v_lookupUnboxedInfo dname) info) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (match dtb__248 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__249; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__250 } -> (match ((Elab_dRepresentation.v_findDtData dname) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (dtb__250 = (B_dData_dList.v_length (dtb__251).Elab_dTypes.f_DtData_dtDataParams))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))

# 444 "Vuna/Compiler/Elab/Data.vuna"
let v_viaFieldOk = (fun (dname : string) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (fams : string B_dData_dList.t_List) (info : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> ((((v_viaShapeOkWith dname) datas) fams) info))

# 416 "Vuna/Compiler/Elab/Data.vuna"
let rec v_checkViaDataDeclsGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__252, dtb__253) -> (match dtb__252 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__254; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 } -> (match dtb__254 with
  | Frontend_dAst.C_Decl_DData (dtb__256, dtb__257, dtb__258, dtb__259, dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265) -> (if (if (v_dataIsNewtype dtb__262) then (B_dData_dBool.v_not ((B_dData_dList.v_memName dtb__256) mc2)) else false) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__265)) Base_dDiagnostics_dTc.C_TcErr_NewtypeInvalid) else (if (if dtb__261 then (B_dData_dBool.v_not (v_dataIsNewtype dtb__262)) else false) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__265)) Base_dDiagnostics_dTc.C_TcErr_DerivingViaOnlyNewtype) else (if (if dtb__261 then (B_dData_dBool.v_not ((((v_viaFieldOk dtb__256) mc1) mc2) mc3)) else false) then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__265)) Base_dDiagnostics_dTc.C_TcErr_DerivingViaUnboxedRequired) else ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3))))
  | Frontend_dAst.C_Decl_DRecord (dtb__266, dtb__267, dtb__268, dtb__269, dtb__270, dtb__271, dtb__272) -> (if dtb__270 then ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__272)) Base_dDiagnostics_dTc.C_TcErr_DerivingViaOnlyNewtype) else ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__273, dtb__274, dtb__275) -> ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DExtern (dtb__276, dtb__277, dtb__278, dtb__279) -> ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__280, dtb__281, dtb__282, dtb__283) -> ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__284, dtb__285, dtb__286, dtb__287) -> ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DClass (dtb__288, dtb__289, dtb__290, dtb__291, dtb__292) -> ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__293, dtb__294, dtb__295, dtb__296) -> ((((v_checkViaDataDeclsGo dtb__253) mc1) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Compiler/Elab/Data.vuna"
let v_checkViaDataDecls = (fun (decls : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((((v_checkViaDataDeclsGo decls) datas) (Elab_dRepresentation.v_unboxedFamilySet datas)) (Elab_dRepresentation.v_unboxedInfoOf datas)))

# 461 "Vuna/Compiler/Elab/Data.vuna"
let v_elabDatas = (fun (decls : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (records : Elab_dRecords.t_RecordMeta B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> ((Base_dCommon.v_bind ((((v_elabDataHeads decls) globals) ec) B_dData_dList.C_List_Nil)) (fun (p : (Elab_dMeta.t_DataHead B_dData_dList.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__297; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__298; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__299 } -> ((Base_dCommon.v_bind ((((((v_elabDataBodies decls) dtb__297) dtb__298) dtb__299) B_dData_dList.C_List_Nil) records)) (fun (q : (Elab_dTypes.t_DtData B_dData_dList.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__300; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__301; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__302 } -> ((Base_dCommon.v_bind ((v_checkViaDataDecls decls) ((B_dData_dList.v_append (Elab_dTypes.v_ecDatas dtb__299)) dtb__300))) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__300; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__301; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__302 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
