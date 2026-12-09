open Vuna_runtime
# 31 "Vunac/Elab/Data.vuna"
let rec v_checkFieldLinearity = (fun (famLin : bool) (fam : string) (sp : Base_dLoc.t_Span) (ec : Elab_dTypes.t_Ec) (remaining : int) (ty : Core_dTerm.t_Term) -> (if (remaining > 0) then (match ty with
  | Core_dTerm.C_Term_TPi (dtb__0, dtb__1, dtb__2, dtb__3, dtb__4) -> ((((((v_checkFieldLinearity famLin) fam) sp) ec) (remaining - 1)) dtb__4)
  | _ -> (Base_dDiagnostic.C_Check_OkC (0))
) else (match ty with
  | Core_dTerm.C_Term_TPi (dtb__5, dtb__6, dtb__7, dtb__8, dtb__9) -> (match dtb__7 with
  | Core_dTerm.C_Rig_Rig1 -> (if famLin then ((((((v_checkFieldLinearity famLin) fam) sp) ec) 0) dtb__9) else ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearFieldNeedsLinearFamily (dtb__5, fam))) dtb__5) fam))
  | Core_dTerm.C_Rig_RigAtMost1 -> (if famLin then ((((((v_checkFieldLinearity famLin) fam) sp) ec) 0) dtb__9) else ((((Base_dErrorCatalog_dElab.v_tcErr2 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearFieldNeedsLinearFamily (dtb__5, fam))) dtb__5) fam))
  | Core_dTerm.C_Rig_Rig0 -> ((((((v_checkFieldLinearity famLin) fam) sp) ec) 0) dtb__9)
  | Core_dTerm.C_Rig_RigOmega -> ((((((v_checkFieldLinearity famLin) fam) sp) ec) 0) dtb__9)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (0))
)))

# 97 "Vunac/Elab/Data.vuna"
let rec v_kindResultLevel = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__10) -> (B_dData_dMaybe.C_Maybe_Just (dtb__10))
  | Core_dTerm.C_Term_TPi (dtb__11, dtb__12, dtb__13, dtb__14, dtb__15) -> (v_kindResultLevel dtb__15)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 157 "Vunac/Elab/Data.vuna"
let rec v_famSpineHead = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TRecord (dtb__16, dtb__17) -> (dtb__16 = mc0)
  | Core_dTerm.C_Term_TApp (dtb__18, dtb__19, dtb__20, dtb__21) -> ((v_famSpineHead mc0) dtb__18)
  | Core_dTerm.C_Term_TGlobal (dtb__22) -> (dtb__22 = mc0)
  | _ -> false
))

# 124 "Vunac/Elab/Data.vuna"
let rec v_famAsPiDomain = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TIf (dtb__23, dtb__24, dtb__25) -> (if (if ((v_famAsPiDomain mc0) dtb__23) then true else ((v_famAsPiDomain mc0) dtb__24)) then true else ((v_famAsPiDomain mc0) dtb__25))
  | Core_dTerm.C_Term_TCase (dtb__26, dtb__27) -> (if ((v_famAsPiDomain mc0) dtb__26) then true else ((v_famAsPiDomainAlts mc0) dtb__27))
  | Core_dTerm.C_Term_TRecUpd (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32) -> (if ((v_famAsPiDomain mc0) dtb__28) then true else ((v_famAsPiDomain mc0) dtb__32))
  | Core_dTerm.C_Term_TProj (dtb__33, dtb__34, dtb__35, dtb__36, dtb__37) -> ((v_famAsPiDomain mc0) dtb__33)
  | Core_dTerm.C_Term_TRecord (dtb__38, dtb__39) -> ((v_famAsPiDomainArgs mc0) dtb__39)
  | Core_dTerm.C_Term_TMk (dtb__40, dtb__41) -> ((v_famAsPiDomainArgs mc0) dtb__41)
  | Core_dTerm.C_Term_TCon (dtb__42, dtb__43) -> ((v_famAsPiDomainArgs mc0) dtb__43)
  | Core_dTerm.C_Term_TApp (dtb__44, dtb__45, dtb__46, dtb__47) -> (if ((v_famAsPiDomain mc0) dtb__44) then true else ((v_famAsPiDomain mc0) dtb__45))
  | Core_dTerm.C_Term_TLam (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> (if ((v_famAsPiDomainSlot mc0) dtb__50) then true else ((v_famAsPiDomain mc0) dtb__52))
  | Core_dTerm.C_Term_TPi (dtb__53, dtb__54, dtb__55, dtb__56, dtb__57) -> (if (if ((v_famSpineHead mc0) dtb__56) then true else ((v_famAsPiDomain mc0) dtb__56)) then true else ((v_famAsPiDomain mc0) dtb__57))
  | _ -> false
))
# 139 "Vunac/Elab/Data.vuna"
and v_famAsPiDomainArgs = (fun (mc0 : string) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__58, dtb__59) -> (match dtb__58 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (if ((v_famAsPiDomain mc0) dtb__60) then true else ((v_famAsPiDomainArgs mc0) dtb__59))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 143 "Vunac/Elab/Data.vuna"
and v_famAsPiDomainAlts = (fun (mc0 : string) (mc1 : Core_dTerm.t_CaseAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (if ((v_famAsPiDomain mc0) (dtb__62).Core_dTerm.f_CaseAlt_caseAltBody) then true else ((v_famAsPiDomainAlts mc0) dtb__63))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 147 "Vunac/Elab/Data.vuna"
and v_famAsPiDomainSlot = (fun (mc0 : string) (mc1 : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> (match dtb__64 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__65; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__66; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__67 } -> (if ((v_famAsPiDomainMaybe mc0) dtb__66) then true else ((v_famAsPiDomainMaybe mc0) dtb__67))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
# 152 "Vunac/Elab/Data.vuna"
and v_famAsPiDomainMaybe = (fun (mc0 : string) (mc1 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> ((v_famAsPiDomain mc0) dtb__68)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vunac/Elab/Data.vuna"
let rec v_countSurfacePis = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__69, dtb__70, dtb__71) -> (match dtb__69 with
  | Frontend_dAst.C_Expr_EVar (dtb__72, dtb__73) -> (if (dtb__72 = "->") then (match dtb__70 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | Core.C_List_Nil -> (1 + (v_countSurfacePis dtb__76))
  | _ -> 0
)
  | _ -> 0
)
  | _ -> 0
) else 0)
  | _ -> 0
)
  | Frontend_dAst.C_Expr_EPi (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82, dtb__83) -> (1 + (v_countSurfacePis dtb__82))
  | _ -> 0
))

# 190 "Vunac/Elab/Data.vuna"
let rec v_countTelePis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> (1 + (v_countTelePis dtb__88))
  | _ -> 0
))

# 194 "Vunac/Elab/Data.vuna"
let rec v_ctorFieldSortsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Elab_dTypes.t_Ctx) (mc2 : Elab_dTypes.t_Ec) (mc3 : int) (mc4 : int) (mc5 : Core_dTerm.t_Level) (mc6 : string) (mc7 : string) (mc8 : Base_dLoc.t_Span) (mc9 : Frontend_dAst.t_Expr) -> (match mc9 with
  | Frontend_dAst.C_Expr_EApp (dtb__89, dtb__90, dtb__91) -> (match dtb__89 with
  | Frontend_dAst.C_Expr_EVar (dtb__92, dtb__93) -> (if (dtb__92 = "->") then (match dtb__90 with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (match dtb__95 with
  | Core.C_List__x58__x58_ (dtb__96, dtb__97) -> (match dtb__97 with
  | Core.C_List_Nil -> ((((((((((((v_ctorFieldSortsBinder mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) mc8) "_") dtb__94) dtb__96)
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
) else (Base_dDiagnostic.C_Check_OkC (mc2)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
)
  | Frontend_dAst.C_Expr_EPi (dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103) -> ((((((((((((v_ctorFieldSortsBinder mc0) mc1) mc2) mc3) mc4) mc5) mc6) mc7) mc8) dtb__98) dtb__101) dtb__102)
  | _ -> (Base_dDiagnostic.C_Check_OkC (mc2))
))
# 201 "Vunac/Elab/Data.vuna"
and v_ctorFieldSortsBinder = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (pos : int) (arity : int) (famLevel : Core_dTerm.t_Level) (fam : string) (cname : string) (csp : Base_dLoc.t_Span) (name : string) (dom : Frontend_dAst.t_Expr) (cod : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType globals) ctx) ec) dom)) (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__104; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__105; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__106 } -> (let ctx2 = (((Elab_dTypes.v_ctxBind name) dtb__104) ctx) in (if (pos < arity) then ((((((((((v_ctorFieldSortsGo globals) ctx2) dtb__106) (pos + 1)) arity) famLevel) fam) cname) csp) cod) else (if (if ((Core_dTerm.v_levelLt dtb__105) famLevel) then true else ((Core_dTerm.v_levelEq dtb__105) famLevel)) then (if ((v_famAsPiDomain fam) dtb__104) then (let field = (pos - arity) in (let msg = (String.concat "" ["field #"; (string_of_int field); ": the family occurs as a function argument type (negative position)"]) in ((((Base_dErrorCatalog_dElab.v_tcErr2 csp) (Base_dErrorCatalog_dElab.C_TcError_CtorNotStrictlyPositive ((Frontend_dAst.v_ctorDisplayName cname), msg))) (Frontend_dAst.v_ctorDisplayName cname)) msg))) else ((((((((((v_ctorFieldSortsGo globals) ctx2) dtb__106) (pos + 1)) arity) famLevel) fam) cname) csp) cod)) else (let field = (pos - arity) in (let msg = (String.concat "" ["field #"; (string_of_int field); ": its type sorts into Type "; (string_of_int (Core_dTerm.v_levelToInt dtb__105)); ", above the family level Type "; (string_of_int (Core_dTerm.v_levelToInt famLevel))]) in ((((Base_dErrorCatalog_dElab.v_tcErr2 csp) (Base_dErrorCatalog_dElab.C_TcError_CtorError ((Frontend_dAst.v_ctorDisplayName cname), msg))) (Frontend_dAst.v_ctorDisplayName cname)) msg))))))
  | _ -> failwith "DT: impossible branch"
))))

# 170 "Vunac/Elab/Data.vuna"
let v_checkCtorFieldSorts = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (arity : int) (famLevel : Core_dTerm.t_Level) (fam : string) (cname : string) (csp : Base_dLoc.t_Span) (tyPis : int) (tyExpr : Frontend_dAst.t_Expr) -> (let surfacePis = (v_countSurfacePis tyExpr) in (if (surfacePis <> tyPis) then ((((Base_dErrorCatalog_dElab.v_tcErr2 csp) (Base_dErrorCatalog_dElab.C_TcError_CtorError ((Frontend_dAst.v_ctorDisplayName cname), "cannot verify the universe level of its field types; write the constructor type as a Pi chain"))) cname) "cannot verify the universe level of its field types; write the constructor type as a Pi chain") else ((((((((((v_ctorFieldSortsGo globals) ctx) ec) 0) arity) famLevel) fam) cname) csp) tyExpr))))

# 47 "Vunac/Elab/Data.vuna"
let v_elabCtor = (fun (gl : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (famKind : Core_dTerm.t_Term) (fam : string) (arity : int) (famLin : bool) (famLevel : Core_dTerm.t_Level) (ec : Elab_dTypes.t_Ec) (c : Frontend_dAst.t_Ctor) -> (match c with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__107; Frontend_dAst.f_Ctor_ctorType = dtb__108; Frontend_dAst.f_Ctor_ctorArity = dtb__109; Frontend_dAst.f_Ctor_ctorRef = dtb__110 } -> (let tyExpr2 = (if (Elab_dMeta.v_hasFamParams dtb__108) then dtb__108 else (((Elab_dMeta.v_prependFamParams famKind) dtb__108) (Frontend_dAst.v_nodeRefSpan dtb__110))) in ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType gl) Elab_dTypes.v_emptyCtx) ec) tyExpr2)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__111; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__112; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__113 } -> (let tyTerm = (((Elab_dMeta.v_zonkTerm dtb__113) 0) dtb__111) in (match (Core_dTerm.v_resultSpine (Elab_dMeta.v_dropParams tyTerm)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__114; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__115 } -> (if (dtb__114 <> fam) then ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__110)) (Base_dErrorCatalog_dElab.C_TcError_CtorDoesNotReturn ((Frontend_dAst.v_ctorDisplayName dtb__107), fam))) (Frontend_dAst.v_ctorDisplayName dtb__107)) fam) else (if ((B_dData_dList.v_length dtb__115) <> arity) then ((((Base_dErrorCatalog_dElab.v_tcErr2 (Frontend_dAst.v_nodeRefSpan dtb__110)) (Base_dErrorCatalog_dElab.C_TcError_CtorWrongIndices ((Frontend_dAst.v_ctorDisplayName dtb__107), fam))) (Frontend_dAst.v_ctorDisplayName dtb__107)) fam) else ((Base_dCheck.v_bind ((((((((((v_checkCtorFieldSorts gl) Elab_dTypes.v_emptyCtx) dtb__113) arity) famLevel) fam) dtb__107) (Frontend_dAst.v_nodeRefSpan dtb__110)) (v_countTelePis tyTerm)) tyExpr2)) (fun (_u : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_bind ((((((v_checkFieldLinearity famLin) fam) (Frontend_dAst.v_nodeRefSpan dtb__110)) dtb__113) arity) tyTerm)) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Elab_dTypes.f_DtCtor_dtCtorName = dtb__107; Elab_dTypes.f_DtCtor_dtCtorFamily = fam; Elab_dTypes.f_DtCtor_dtCtorTelescope = (Elab_dMeta.v_teleOfType tyTerm); Elab_dTypes.f_DtCtor_dtCtorType = tyTerm; Elab_dTypes.f_DtCtor_dtCtorSpan = (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__110))) }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__113 }))))))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vunac/Elab/Data.vuna"
let rec v_elabCtorsGo = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : string) (mc3 : int) (mc4 : bool) (mc5 : Core_dTerm.t_Level) (mc6 : Elab_dTypes.t_Ec) (mc7 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc7 with
  | Core.C_List__x58__x58_ (dtb__116, dtb__117) -> ((Base_dCheck.v_bind ((((((((v_elabCtor mc0) mc1) mc2) mc3) mc4) mc5) mc6) dtb__116)) (fun (p : (Elab_dTypes.t_DtCtor, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__118; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__119 } -> ((Base_dCheck.v_bind ((((((((v_elabCtorsGo mc0) mc1) mc2) mc3) mc4) mc5) dtb__119) dtb__117)) (fun (q : (Elab_dTypes.t_DtCtor Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__120; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__118, dtb__120)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__121 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc6 }))
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Elab/Data.vuna"
let v_elabCtors = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (fam : string) (arity : int) (famLin : bool) (famLevel : Core_dTerm.t_Level) (ec : Elab_dTypes.t_Ec) (ctors : Frontend_dAst.t_Ctor Core.t_List) -> (let gl = ((B_dData_dList.v_append globals) (B_dContainer_dHashMap.v_toList (Elab_dTypes.v_ecGlobalsTbl ec))) in (let famKind = (match ((Elab_dMeta.v_globalLookup fam) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> dtb__122
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))
  | _ -> failwith "DT: impossible branch"
) in ((((((((v_elabCtorsGo gl) famKind) fam) arity) famLin) famLevel) ec) ctors))))

# 230 "Vunac/Elab/Data.vuna"
let v_dataIsNewtype = (fun (mc0 : Frontend_dAst.t_DataKind) -> (match mc0 with
  | Frontend_dAst.C_DataKind_DataPlain -> false
  | Frontend_dAst.C_DataKind_DataNewtype -> true
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vunac/Elab/Data.vuna"
let v_elabDataHead = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (ds : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2) -> (match ds with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__123; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__124 } -> (match dtb__123 with
  | Frontend_dAst.C_Decl_DData (dtb__125, dtb__126, dtb__127, dtb__128, dtb__129, dtb__130, dtb__131, dtb__132, dtb__133, dtb__134) -> (if (Elab_dBuiltinEnv.v_redeclareBannedName dtb__125) then (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__134)) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (dtb__125))) dtb__125) else ((Base_dCheck.v_bind ((((Elab_dTerm.v_checkType globals) Elab_dTypes.v_emptyCtx) ec) dtb__127)) (fun (pk : (Core_dTerm.t_Term, Core_dTerm.t_Level, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match pk with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__135; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__136; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__137 } -> (let fullKind = ((Elab_dBuiltinEnv.v_prependParams dtb__126) (((Elab_dMeta.v_zonkTerm dtb__137) 0) dtb__135)) in (let tele = (Elab_dMeta.v_splitKind fullKind) in (let arity = (B_dData_dList.v_length tele) in (if (Core.v_not (Elab_dMeta.v_kindWellFormed fullKind)) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__134)) Base_dErrorCatalog_dElab.C_TcError_DataKindArrows) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = { Elab_dMeta.f_DataHead_dataHeadName = dtb__125; Elab_dMeta.f_DataHead_dataHeadKind = fullKind; Elab_dMeta.f_DataHead_dataHeadArity = arity }; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = fullKind }, Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__137 }))))))
  | _ -> failwith "DT: impossible branch"
))))
  | Frontend_dAst.C_Decl_DRecord (dtb__138, dtb__139, dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> (if (Elab_dBuiltinEnv.v_redeclareBannedName dtb__138) then (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__144)) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (dtb__138))) dtb__138) else (let fullKind = ((Elab_dBuiltinEnv.v_prependParams dtb__139) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))) in (let arity = (B_dData_dList.v_length dtb__139) in (if (Core.v_not (Elab_dMeta.v_kindWellFormed fullKind)) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__144)) Base_dErrorCatalog_dElab.C_TcError_DataKindArrows) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = { Elab_dMeta.f_DataHead_dataHeadName = dtb__138; Elab_dMeta.f_DataHead_dataHeadKind = fullKind; Elab_dMeta.f_DataHead_dataHeadArity = arity }; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__138; B_dData_dTuple.f_Tuple2_t2_u1 = fullKind }, Core.C_List_Nil)); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__145, dtb__146, dtb__147) -> ((Elab_dTypes.v_errAt dtb__124) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DSig (dtb__148, dtb__149, dtb__150, dtb__151) -> ((Elab_dTypes.v_errAt dtb__124) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DFun (dtb__152, dtb__153, dtb__154, dtb__155) -> ((Elab_dTypes.v_errAt dtb__124) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DClass (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> ((Elab_dTypes.v_errAt dtb__124) "DT: internal: expected a data declaration")
  | Frontend_dAst.C_Decl_DInstance (dtb__161, dtb__162, dtb__163, dtb__164) -> ((Elab_dTypes.v_errAt dtb__124) "DT: internal: expected a data declaration")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vunac/Elab/Data.vuna"
let rec v_elabDataHeadsRound = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Elab_dTypes.t_Ec) (mc3 : Elab_dMeta.t_DataHead Core.t_List) (mc4 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__165, dtb__166) -> (let nd_uscrut8 = (((v_elabDataHead mc1) mc2) dtb__165) in (match nd_uscrut8 with
  | Base_dDiagnostic.C_Check_OkC (dtb__167) -> (match dtb__167 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__168; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__169; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__170 } -> (((((v_elabDataHeadsRound dtb__166) ((B_dData_dList.v_append mc1) dtb__169)) dtb__170) (Core.C_List__x58__x58_ (dtb__168, mc3))) mc4)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__171) -> (((((v_elabDataHeadsRound dtb__166) mc1) mc2) mc3) (Core.C_List__x58__x58_ (dtb__165, mc4)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple4_t4_u0 = mc3; B_dData_dTuple.f_Tuple4_t4_u1 = mc1; B_dData_dTuple.f_Tuple4_t4_u2 = mc2; B_dData_dTuple.f_Tuple4_t4_u3 = (B_dData_dList.v_reverse mc4) }
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vunac/Elab/Data.vuna"
let v_elabDataHeadsNoProgress = (fun (mc0 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Elab_dTypes.t_Ec) (mc2 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__172, dtb__173) -> (match (((v_elabDataHead mc0) mc1) dtb__172) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__174) -> (Base_dDiagnostic.C_Check_ErrC (dtb__174))
  | Base_dDiagnostic.C_Check_OkC (dtb__175) -> (Base_dDiagnostic.v_icInternal "data head registration made no progress")
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.v_icInternal "no failed data declarations")
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vunac/Elab/Data.vuna"
let rec v_elabDataHeadsFuel = (fun (fuel : int) (pending : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (heads : Elab_dMeta.t_DataHead Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icInternal "data head registration fuel exhausted") else (match pending with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse heads); B_dData_dTuple.f_Tuple3_t3_u1 = globals; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | _ -> (match (((((v_elabDataHeadsRound pending) globals) ec) heads) Core.C_List_Nil) with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__176; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__177; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__178; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__179 } -> (match dtb__179 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse dtb__176); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__178 }))
  | _ -> (if ((B_dData_dList.v_length dtb__179) = (B_dData_dList.v_length pending)) then (((v_elabDataHeadsNoProgress globals) ec) dtb__179) else (((((v_elabDataHeadsFuel (fuel - 1)) dtb__179) dtb__177) dtb__178) dtb__176))
)
  | _ -> failwith "DT: impossible branch"
)
)))

# 280 "Vunac/Elab/Data.vuna"
let v_elabDataHeads = (fun (pending : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (heads : Elab_dMeta.t_DataHead Core.t_List) -> (((((v_elabDataHeadsFuel 64) pending) globals) ec) heads))

# 318 "Vunac/Elab/Data.vuna"
let rec v_skipParamPis = (fun (mc0 : int) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184) -> (if (mc0 <= 0) then mc1 else ((v_skipParamPis (mc0 - 1)) dtb__184))
  | _ -> mc1
))

# 324 "Vunac/Elab/Data.vuna"
let v_recordFieldIndependent = (fun (i : int) (dom : Core_dTerm.t_Term) -> (Core.v_not (Core_dTerm.v_hasNegativeVar (((Core_dTerm.v_shift 0) (0 - i)) dom))))

# 327 "Vunac/Elab/Data.vuna"
let rec v_dtFieldsOfRecordGo = (fun (mc0 : Elab_dRecords.t_RecordFieldMeta Core.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__185, dtb__186) -> (match mc2 with
  | Core_dTerm.C_Term_TPi (dtb__187, dtb__188, dtb__189, dtb__190, dtb__191) -> (if (Core.v_not ((v_recordFieldIndependent mc1) dtb__190)) then (Base_dDiagnostic.v_icInternal (String.concat "" ["record field `"; (dtb__185).Elab_dRecords.f_RecordFieldMeta_recordFieldName; "` references a previous field"])) else ((Base_dCheck.v_bind (((v_dtFieldsOfRecordGo dtb__186) (mc1 + 1)) dtb__191)) (fun (more : Elab_dTypes.t_DtFieldMeta Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Elab_dTypes.f_DtFieldMeta_dtFieldName = (dtb__185).Elab_dRecords.f_RecordFieldMeta_recordFieldName; Elab_dTypes.f_DtFieldMeta_dtFieldIndex = mc1; Elab_dTypes.f_DtFieldMeta_dtFieldType = (((Core_dTerm.v_shift 0) (0 - mc1)) dtb__190) }, more)))))))
  | _ -> (Base_dDiagnostic.v_icInternal "record field table is longer than the constructor telescope")
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vunac/Elab/Data.vuna"
let v_dtFieldsOfRecord = (fun (records : Elab_dRecords.t_RecordMeta Core.t_List) (dname : string) (arity : int) (ctors : Elab_dTypes.t_DtCtor Core.t_List) -> (match ((Elab_dRecords.v_lookupRecord dname) records) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> (let nd_uscrut6 = ctors in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (match dtb__194 with
  | Core.C_List_Nil -> (((v_dtFieldsOfRecordGo (dtb__192).Elab_dRecords.f_RecordMeta_recordMetaFields) 0) ((v_skipParamPis arity) (Elab_dTypes.v_dtCtorType dtb__193)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
))
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vunac/Elab/Data.vuna"
let v_sameCtorSet = (fun (expected : string Core.t_List) (actual : string Core.t_List) -> (if ((B_dData_dList.v_length expected) = (B_dData_dList.v_length actual)) then ((B_dData_dList.v_allMem expected) actual) else false))

# 341 "Vunac/Elab/Data.vuna"
let rec v_elabDataBodies = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (heads : Elab_dMeta.t_DataHead Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (acc : Elab_dTypes.t_DtData Core.t_List) (records : Elab_dRecords.t_RecordMeta Core.t_List) -> (match decls with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u1 = globals; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | Core.C_List__x58__x58_ (dtb__195, dtb__196) -> (match dtb__195 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__197; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__198 } -> (match dtb__197 with
  | Frontend_dAst.C_Decl_DData (dtb__199, dtb__200, dtb__201, dtb__202, dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208) -> (let nd_uscrut23 = ((Elab_dMeta.v_lookupDataHead dtb__199) heads) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (match dtb__209 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__210; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__211 } -> (let tele = (Elab_dMeta.v_splitKind dtb__210) in (let famLevel = (match (v_kindResultLevel dtb__210) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> dtb__215
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.v_levelZero
  | _ -> failwith "DT: impossible branch"
) in (if (if dtb__204 then (Core.v_not (v_dataIsNewtype dtb__205)) else false) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__208)) Base_dErrorCatalog_dElab.C_TcError_DerivingViaOnlyNewtype) else ((Base_dCheck.v_bind (((((((v_elabCtors globals) dtb__199) dtb__211) dtb__207) famLevel) ec) dtb__202)) (fun (q : (Elab_dTypes.t_DtCtor Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__213 } -> ((Base_dCheck.v_bind ((((v_dtFieldsOfRecord records) dtb__199) (B_dData_dList.v_length tele)) dtb__212)) (fun (fields : Elab_dTypes.t_DtFieldMeta Core.t_List) -> (let viaClasses = (if dtb__204 then dtb__203 else Core.C_List_Nil) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dtb__199; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = dtb__212; Elab_dTypes.f_DtData_dtDataKind = dtb__210; Elab_dTypes.f_DtData_dtDataViaClasses = viaClasses; Elab_dTypes.f_DtData_dtDataLinear = dtb__207; Elab_dTypes.f_DtData_dtDataNewtype = (v_dataIsNewtype dtb__205); Elab_dTypes.f_DtData_dtDataFields = fields; Elab_dTypes.f_DtData_dtDataIsRecord = false } in (match (Base_dIntrinsics.v_canonicalCtorsFor dtb__199) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (if ((v_sameCtorSet dtb__214) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) dtb__212)) then ((((((v_elabDataBodies dtb__196) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__212))) ((Elab_dTypes.v_ecAddData dtb__213) dd)) (Core.C_List__x58__x58_ (dd, acc))) records) else (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__208)) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (dtb__199))) dtb__199))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_elabDataBodies dtb__196) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__212))) ((Elab_dTypes.v_ecAddData dtb__213) dd)) (Core.C_List__x58__x58_ (dd, acc))) records)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt (Frontend_dAst.v_nodeRefSpan dtb__208)) ("DT: internal: missing data head for " ^ dtb__199))
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DRecord (dtb__216, dtb__217, dtb__218, dtb__219, dtb__220, dtb__221, dtb__222) -> (let nd_uscrut20 = ((Elab_dMeta.v_lookupDataHead dtb__216) heads) in (match nd_uscrut20 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__224; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__225 } -> (let tele = (Elab_dMeta.v_splitKind dtb__224) in (let famLevel = (match (v_kindResultLevel dtb__224) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> dtb__229
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.v_levelZero
  | _ -> failwith "DT: impossible branch"
) in (let ctorExpr = ((((Elab_dRecords.v_recordCtorType dtb__217) dtb__218) (((Elab_dRecords.v_recordRetType dtb__216) dtb__217) (Frontend_dAst.v_nodeRefSpan dtb__222))) (Frontend_dAst.v_nodeRefSpan dtb__222)) in (let ctorAst = { Frontend_dAst.f_Ctor_ctorName = dtb__216; Frontend_dAst.f_Ctor_ctorType = ctorExpr; Frontend_dAst.f_Ctor_ctorArity = (B_dData_dList.v_length dtb__218); Frontend_dAst.f_Ctor_ctorRef = dtb__222 } in ((Base_dCheck.v_bind (((((((v_elabCtors globals) dtb__216) dtb__225) dtb__221) famLevel) ec) (Core.C_List__x58__x58_ (ctorAst, Core.C_List_Nil)))) (fun (q : (Elab_dTypes.t_DtCtor Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__226; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__227 } -> ((Base_dCheck.v_bind ((((v_dtFieldsOfRecord records) dtb__216) (B_dData_dList.v_length tele)) dtb__226)) (fun (fieldsMeta : Elab_dTypes.t_DtFieldMeta Core.t_List) -> (let viaClasses = (if dtb__220 then dtb__219 else Core.C_List_Nil) in (let dd = { Elab_dTypes.f_DtData_dtDataName = dtb__216; Elab_dTypes.f_DtData_dtDataParams = tele; Elab_dTypes.f_DtData_dtDataCtors = dtb__226; Elab_dTypes.f_DtData_dtDataKind = dtb__224; Elab_dTypes.f_DtData_dtDataViaClasses = viaClasses; Elab_dTypes.f_DtData_dtDataLinear = dtb__221; Elab_dTypes.f_DtData_dtDataNewtype = false; Elab_dTypes.f_DtData_dtDataFields = fieldsMeta; Elab_dTypes.f_DtData_dtDataIsRecord = true } in (match (Base_dIntrinsics.v_canonicalCtorsFor dtb__216) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (if ((v_sameCtorSet dtb__228) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorName) dtb__226)) then ((((((v_elabDataBodies dtb__196) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__226))) ((Elab_dTypes.v_ecAddData dtb__227) dd)) (Core.C_List__x58__x58_ (dd, acc))) records) else (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__222)) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (dtb__216))) dtb__216))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_elabDataBodies dtb__196) heads) ((B_dData_dList.v_append globals) (Elab_dMeta.v_ctorGlobals dtb__226))) ((Elab_dTypes.v_ecAddData dtb__227) dd)) (Core.C_List__x58__x58_ (dd, acc))) records)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Elab_dTypes.v_errAt (Frontend_dAst.v_nodeRefSpan dtb__222)) ("DT: internal: missing data head for " ^ dtb__216))
  | _ -> failwith "DT: impossible branch"
))
  | Frontend_dAst.C_Decl_DAxiom (dtb__230, dtb__231, dtb__232) -> ((((((v_elabDataBodies dtb__196) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DSig (dtb__233, dtb__234, dtb__235, dtb__236) -> ((((((v_elabDataBodies dtb__196) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DFun (dtb__237, dtb__238, dtb__239, dtb__240) -> ((((((v_elabDataBodies dtb__196) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DClass (dtb__241, dtb__242, dtb__243, dtb__244, dtb__245) -> ((((((v_elabDataBodies dtb__196) heads) globals) ec) acc) records)
  | Frontend_dAst.C_Decl_DInstance (dtb__246, dtb__247, dtb__248, dtb__249) -> ((((((v_elabDataBodies dtb__196) heads) globals) ec) acc) records)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vunac/Elab/Data.vuna"
let v_viaShapeOkWith = (fun (dname : string) (datas : Elab_dTypes.t_DtData Core.t_List) (fams : string Core.t_List) (info : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (if ((B_dData_dList.v_memName dname) fams) then (let nd_uscrut4 = ((Elab_dRepresentation.v_lookupUnboxedInfo dname) info) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__251; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__252 } -> (match ((Elab_dRepresentation.v_findDtData dname) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (dtb__252 = (B_dData_dList.v_length (dtb__253).Elab_dTypes.f_DtData_dtDataParams))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false))

# 460 "Vunac/Elab/Data.vuna"
let v_viaFieldOk = (fun (dname : string) (datas : Elab_dTypes.t_DtData Core.t_List) (fams : string Core.t_List) (info : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> ((((v_viaShapeOkWith dname) datas) fams) info))

# 433 "Vunac/Elab/Data.vuna"
let rec v_checkViaDataDeclsGo = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Elab_dTypes.t_DtData Core.t_List) (mc2 : string Core.t_List) (mc3 : (string, Elab_dTypes.t_DtCtor, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__254, dtb__255) -> (match dtb__254 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__256; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__257 } -> (match dtb__256 with
  | Frontend_dAst.C_Decl_DData (dtb__258, dtb__259, dtb__260, dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266, dtb__267) -> (if (if (v_dataIsNewtype dtb__264) then (Core.v_not ((B_dData_dList.v_memName dtb__258) mc2)) else false) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__267)) Base_dErrorCatalog_dElab.C_TcError_NewtypeInvalid) else (if (if dtb__263 then (Core.v_not (v_dataIsNewtype dtb__264)) else false) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__267)) Base_dErrorCatalog_dElab.C_TcError_DerivingViaOnlyNewtype) else (if (if dtb__263 then (Core.v_not ((((v_viaFieldOk dtb__258) mc1) mc2) mc3)) else false) then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__267)) Base_dErrorCatalog_dElab.C_TcError_DerivingViaUnboxedRequired) else ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3))))
  | Frontend_dAst.C_Decl_DRecord (dtb__268, dtb__269, dtb__270, dtb__271, dtb__272, dtb__273, dtb__274) -> (if dtb__272 then ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_nodeRefSpan dtb__274)) Base_dErrorCatalog_dElab.C_TcError_DerivingViaOnlyNewtype) else ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3))
  | Frontend_dAst.C_Decl_DAxiom (dtb__275, dtb__276, dtb__277) -> ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DSig (dtb__278, dtb__279, dtb__280, dtb__281) -> ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DFun (dtb__282, dtb__283, dtb__284, dtb__285) -> ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DClass (dtb__286, dtb__287, dtb__288, dtb__289, dtb__290) -> ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3)
  | Frontend_dAst.C_Decl_DInstance (dtb__291, dtb__292, dtb__293, dtb__294) -> ((((v_checkViaDataDeclsGo dtb__255) mc1) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 429 "Vunac/Elab/Data.vuna"
let v_checkViaDataDecls = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (datas : Elab_dTypes.t_DtData Core.t_List) -> ((((v_checkViaDataDeclsGo decls) datas) (Elab_dRepresentation.v_unboxedFamilySet datas)) (Elab_dRepresentation.v_unboxedInfoOf datas)))

# 477 "Vunac/Elab/Data.vuna"
let v_elabDatas = (fun (decls : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) (records : Elab_dRecords.t_RecordMeta Core.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) -> ((Base_dCheck.v_bind ((((v_elabDataHeads decls) globals) ec) Core.C_List_Nil)) (fun (p : (Elab_dMeta.t_DataHead Core.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__295; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__296; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__297 } -> ((Base_dCheck.v_bind ((((((v_elabDataBodies decls) dtb__295) dtb__296) dtb__297) Core.C_List_Nil) records)) (fun (q : (Elab_dTypes.t_DtData Core.t_List, (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__298; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__299; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__300 } -> ((Base_dCheck.v_bind ((v_checkViaDataDecls decls) ((B_dData_dList.v_append (Elab_dTypes.v_ecDatas dtb__297)) dtb__298))) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__298; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__299; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__300 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
