open Vuna_runtime
type t_SigScan = { f_SigScan_ssLower : string B_dData_dList.t_List; f_SigScan_ssArityList : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_SigScan_ssArgKindList : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_SigScanTbl = { f_SigScanTbl_stLower : string B_dData_dList.t_List; f_SigScanTbl_stArity : (string, int) B_dContainer_dHashMap.t_HashMap; f_SigScanTbl_stArgKind : (string, Frontend_dAst.t_Expr) B_dContainer_dHashMap.t_HashMap }

# 25 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_arityFun = (fun (n : int) (res : Core_dTerm.t_Term) -> (if (n <= 0) then res else (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_Rig0, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), ((v_arityFun (n - 1)) res)))))

# 32 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_maxIntList = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (dtb__0 >= (v_maxIntList dtb__1)) then dtb__0 else (v_maxIntList dtb__1))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 62 "Vuna/Compiler/Elab/Sig.vuna"
let v_maxInt2 = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 43 "Vuna/Compiler/Elab/Sig.vuna"
let v_addMaxAppArity = (fun (mc0 : string) (mc1 : int) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EInterp (dtb__2, dtb__3) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__4, dtb__5) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__6, dtb__7, dtb__8) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__9, dtb__10, dtb__11) -> mc1
  | Frontend_dAst.C_Expr_EField (dtb__12, dtb__13, dtb__14) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__15, dtb__16, dtb__17, dtb__18) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__19, dtb__20, dtb__21) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__22, dtb__23, dtb__24, dtb__25) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__26, dtb__27, dtb__28, dtb__29, dtb__30, dtb__31) -> mc1
  | Frontend_dAst.C_Expr_EApp (dtb__32, dtb__33, dtb__34) -> (match dtb__32 with
  | Frontend_dAst.C_Expr_EVar (dtb__35, dtb__36) -> (if (dtb__35 = mc0) then ((v_maxInt2 mc1) (B_dData_dList.v_length dtb__33)) else mc1)
  | _ -> mc1
)
  | Frontend_dAst.C_Expr_ELam (dtb__37, dtb__38, dtb__39) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__40, dtb__41) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__42, dtb__43) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__44, dtb__45) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__46, dtb__47) -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Elab/Sig.vuna"
let v_exprMaxAppArity = (fun (pname : string) (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr (v_addMaxAppArity pname)) 0) e))

# 28 "Vuna/Compiler/Elab/Sig.vuna"
let v_methodMaxAppArity = (fun (pname : string) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (v_maxIntList ((B_dData_dList.v_map (fun (m : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((v_exprMaxAppArity pname) (B_dData_dTuple_dOps.v_secondOf (Obj.magic m))))) methods)))

# 19 "Vuna/Compiler/Elab/Sig.vuna"
let v_classParamKindOf = (fun (pname : string) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_arityFun ((v_methodMaxAppArity pname) methods)) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))))

# 22 "Vuna/Compiler/Elab/Sig.vuna"
let v_classParamKind = (fun (pname : string) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((v_classParamKindOf pname) methods))

# 37 "Vuna/Compiler/Elab/Sig.vuna"
let v_exprMaxAppArityIn = (fun (pname : string) (exprs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (v_maxIntList ((B_dData_dList.v_map (v_exprMaxAppArity pname)) exprs)))

# 67 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_methodArgRigsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> (B_dData_dList.C_List__x58__x58_ (dtb__50, (v_methodArgRigsOf dtb__52)))
  | _ -> B_dData_dList.C_List_Nil
))

# 83 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_keepOut = (fun (mc0 : (string) -> bool) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__53, dtb__54) -> (if (mc0 dtb__53) then ((v_keepOut mc0) dtb__54) else (B_dData_dList.C_List__x58__x58_ (dtb__53, ((v_keepOut mc0) dtb__54))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_quantify = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__55, dtb__56) -> (Frontend_dAst.C_Expr_EPi (dtb__55, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef mc2))), (((v_quantify dtb__56) mc1) mc2), (Frontend_dAst.v_detachedNodeRef mc2)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_foldExprList = (fun (mc0 : (t_SigScan) -> (Frontend_dAst.t_Expr) -> t_SigScan) (mc1 : t_SigScan) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (((v_foldExprList mc0) (((Frontend_dAstWalk.v_foldExpr mc0) mc1) dtb__57)) dtb__58)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vuna/Compiler/Elab/Sig.vuna"
let v_emptySigScan = { f_SigScan_ssLower = B_dData_dList.C_List_Nil; f_SigScan_ssArityList = B_dData_dList.C_List_Nil; f_SigScan_ssArgKindList = B_dData_dList.C_List_Nil }

# 176 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_maxArityTblOf = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 } -> (let tailTbl = (v_maxArityTblOf dtb__60) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__61) tailTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__61) (if (dtb__62 >= dtb__63) then dtb__62 else dtb__63)) tailTbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__61) dtb__62) tailTbl)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_firstKindTblOf = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__64 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__66; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__67 } -> (let tailTbl = (v_firstKindTblOf dtb__65) in (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__66) tailTbl) then tailTbl else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__66) dtb__67) tailTbl)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 169 "Vuna/Compiler/Elab/Sig.vuna"
let v_sigScanTblOf = (fun (scan : t_SigScan) -> { f_SigScanTbl_stLower = (B_dData_dList.v_reverse (scan).f_SigScan_ssLower); f_SigScanTbl_stArity = (v_maxArityTblOf (scan).f_SigScan_ssArityList); f_SigScanTbl_stArgKind = (v_firstKindTblOf (B_dData_dList.v_reverse (scan).f_SigScan_ssArgKindList)) })

# 192 "Vuna/Compiler/Elab/Sig.vuna"
let v_sigArityOf = (fun (tbl : t_SigScanTbl) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (tbl).f_SigScanTbl_stArity) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> dtb__68
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Elab/Sig.vuna"
let v_sigArgKindOf = (fun (tbl : t_SigScanTbl) (n : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) (tbl).f_SigScanTbl_stArgKind))

# 207 "Vuna/Compiler/Elab/Sig.vuna"
let v_memberDomainOverridesOne = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__69, dtb__70, dtb__71) -> (match dtb__69 with
  | Frontend_dAst.C_Expr_EVar (dtb__72, dtb__73) -> (match dtb__70 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__79 with
  | B_dData_dList.C_List_Nil -> (if (dtb__72 = Base_dIntrinsics.v_effMemberFamilyName) then (let nPart = (match dtb__74 with
  | Frontend_dAst.C_Expr_EVar (dtb__82, dtb__83) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__82; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_strTypeName, dtb__83)) }, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
) in (let rPart = (match dtb__78 with
  | Frontend_dAst.C_Expr_EVar (dtb__80, dtb__81) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__80; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effRowFamilyName, dtb__81)) }, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
) in ((B_dData_dList.v_append nPart) rPart))) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 203 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_memberDomainOverrides = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> ((B_dData_dList.v_append (v_memberDomainOverridesOne dtb__84)) (v_memberDomainOverrides dtb__85))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_memberDomainOf = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (match dtb__86 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__88; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__89 } -> (if (dtb__88 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__89)) else ((v_memberDomainOf dtb__87) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_kindArrowExpr = (fun (k : int) (sp : Base_dSource.t_Span) -> (let r = (Frontend_dAst.v_detachedNodeRef sp) in (if (k <= 0) then (Frontend_dAst.C_Expr_EVar ("Type", r)) else (Frontend_dAst.C_Expr_EPi ("_", false, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", r)), ((v_kindArrowExpr (k - 1)) sp), r)))))

# 107 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_quantifyTopKindsWith = (fun (mc0 : (string) -> Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) (mc1 : string B_dData_dList.t_List) (mc2 : t_SigScanTbl) (mc3 : Frontend_dAst.t_Expr) (mc4 : Base_dSource.t_Span) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (let dom = (match (mc0 dtb__90) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> dtb__92
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_kindArrowExpr ((v_sigArityOf mc2) dtb__90)) mc4)
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Expr_EPi (dtb__90, true, B_dData_dMaybe.C_Maybe_Nothing, dom, (((((v_quantifyTopKindsWith mc0) dtb__91) mc2) mc3) mc4), (Frontend_dAst.v_detachedNodeRef mc4))))
  | B_dData_dList.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_piBoundNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__93, dtb__94, dtb__95, dtb__96, dtb__97, dtb__98) -> (B_dData_dList.C_List__x58__x58_ (dtb__93, (v_piBoundNames dtb__97)))
  | _ -> B_dData_dList.C_List_Nil
))

# 250 "Vuna/Compiler/Elab/Sig.vuna"
let v_addLowerName = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__99, dtb__100) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__101, dtb__102) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__103, dtb__104, dtb__105) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__106, dtb__107, dtb__108) -> mc0
  | Frontend_dAst.C_Expr_EField (dtb__109, dtb__110, dtb__111) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__112, dtb__113, dtb__114, dtb__115) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__116, dtb__117, dtb__118) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__119, dtb__120, dtb__121, dtb__122) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__129, dtb__130, dtb__131) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__132, dtb__133, dtb__134) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__135, dtb__136) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__137, dtb__138) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__139, dtb__140) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__141, dtb__142) -> (if (Frontend_dName.v_isLowerVarName dtb__141) then (B_dData_dList.C_List__x58__x58_ (dtb__141, mc0)) else mc0)
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Elab/Sig.vuna"
let v_exprLowerVars = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_addLowerName) B_dData_dList.C_List_Nil) e))

# 241 "Vuna/Compiler/Elab/Sig.vuna"
let v_lowerVarNames = (fun (e : Frontend_dAst.t_Expr) -> (B_dData_dList.v_nubNames (v_exprLowerVars e)))

# 271 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_dropName = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (if (dtb__143 = mc0) then ((v_dropName mc0) dtb__144) else (B_dData_dList.C_List__x58__x58_ (dtb__143, ((v_dropName mc0) dtb__144))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_dropPiBound = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__145, dtb__146) -> ((v_dropPiBound ((v_dropName dtb__145) mc0)) dtb__146)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Elab/Sig.vuna"
let v_freeNames = (fun (inScope : (string) -> bool) (ty : Frontend_dAst.t_Expr) -> ((v_keepOut inScope) ((v_dropPiBound (v_lowerVarNames ty)) (v_piBoundNames ty))))

# 77 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyClassSig = (fun (inScope : (string) -> bool) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (((v_quantify ((v_freeNames inScope) ty)) ty) sp))

# 294 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_kindDomains = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__147, dtb__148, dtb__149) -> (let nd_uscrut4 = dtb__147 in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EVar (dtb__150, dtb__151) -> (if (dtb__150 = "->") then (let nd_uscrut7 = dtb__148 in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__153 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (B_dData_dList.C_List__x58__x58_ (dtb__152, (v_kindDomains dtb__154)))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))
  | Frontend_dAst.C_Expr_EPi (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161) -> (B_dData_dList.C_List__x58__x58_ (dtb__159, (v_kindDomains dtb__160)))
  | _ -> B_dData_dList.C_List_Nil
))

# 284 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_dataParamKindTbl = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__162 with
  | Frontend_dAst.C_Decl_DData (dtb__164, dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171, dtb__172, dtb__173) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = (v_kindDomains dtb__166) }, (v_dataParamKindTbl dtb__163)))
  | _ -> (v_dataParamKindTbl dtb__163)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_lookupParamKinds = (fun (mc0 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (if (dtb__176 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__177)) else ((v_lookupParamKinds dtb__175) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_zipArgKindsGo = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (match dtb__180 with
  | Frontend_dAst.C_Expr_EVar (dtb__182, dtb__183) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__182; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 }, ((v_zipArgKindsGo dtb__179) dtb__181)))
  | _ -> ((v_zipArgKindsGo dtb__179) dtb__181)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Elab/Sig.vuna"
let v_zipArgKinds = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((v_zipArgKindsGo dtb__184) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Elab/Sig.vuna"
let v_scanSigOne = (fun (mc0 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : t_SigScan) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EApp (dtb__185, dtb__186, dtb__187) -> (match dtb__185 with
  | Frontend_dAst.C_Expr_EVar (dtb__188, dtb__189) -> (let kinds = ((v_zipArgKinds ((v_lookupParamKinds mc0) dtb__188)) dtb__186) in { mc1 with f_SigScan_ssArityList = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__188; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_length dtb__186) }, (mc1).f_SigScan_ssArityList)); f_SigScan_ssArgKindList = ((B_dData_dList.v_append kinds) (mc1).f_SigScan_ssArgKindList) })
  | _ -> mc1
)
  | Frontend_dAst.C_Expr_EInterp (dtb__190, dtb__191) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__192, dtb__193) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__194, dtb__195, dtb__196) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__197, dtb__198, dtb__199) -> mc1
  | Frontend_dAst.C_Expr_EField (dtb__200, dtb__201, dtb__202) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__203, dtb__204, dtb__205, dtb__206) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__207, dtb__208, dtb__209) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__210, dtb__211, dtb__212, dtb__213) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__214, dtb__215, dtb__216, dtb__217, dtb__218, dtb__219) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__220, dtb__221, dtb__222) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__223, dtb__224) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__225, dtb__226) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__227, dtb__228) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__229, dtb__230) -> (if (Frontend_dName.v_isLowerVarName dtb__229) then { mc1 with f_SigScan_ssLower = (B_dData_dList.C_List__x58__x58_ (dtb__229, (mc1).f_SigScan_ssLower)) } else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Elab/Sig.vuna"
let v_scanSigExprs = (fun (paramKinds : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (exprs : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (v_sigScanTblOf (((v_foldExprList (v_scanSigOne paramKinds)) v_emptySigScan) exprs)))

# 96 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyTopKinds = (fun (names : string B_dData_dList.t_List) (sigExpr : Frontend_dAst.t_Expr) (e : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (let scan = ((v_scanSigExprs B_dData_dList.C_List_Nil) (B_dData_dList.C_List__x58__x58_ (sigExpr, B_dData_dList.C_List_Nil))) in (((((v_quantifyTopKindsWith (fun (_u : string) -> B_dData_dMaybe.C_Maybe_Nothing)) names) scan) e) sp)))

# 343 "Vuna/Compiler/Elab/Sig.vuna"
let v_modulePrefixOf = (fun (name : string) -> (match (Base_dSource.v_splitLastDot (Base_dSource.v_splitOnDot name)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__232 } -> (Base_dSource.v_joinDots dtb__231)
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_filterNamesInModule = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__233, dtb__234) -> (if ((v_modulePrefixOf dtb__233) = (v_modulePrefixOf mc0)) then (B_dData_dList.C_List__x58__x58_ (dtb__233, ((v_filterNamesInModule mc0) dtb__234))) else ((v_filterNamesInModule mc0) dtb__234))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Compiler/Elab/Sig.vuna"
let v_qualifiedKey = (fun (prefix : string) (name : string) -> (String.concat "" [prefix; "\t"; name]))

# 357 "Vuna/Compiler/Elab/Sig.vuna"
let v_qualifiedBannedTbl = (fun (defined : string B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_qualifiedKey (v_modulePrefixOf n)) n); B_dData_dTuple.f_Tuple2_t2_u1 = true })) defined)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 403 "Vuna/Compiler/Elab/Sig.vuna"
let v_kindOverrideOf = (fun (memberOverrides : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (scan : t_SigScanTbl) (n : string) -> (match ((v_memberDomainOf memberOverrides) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> (B_dData_dMaybe.C_Maybe_Just (dtb__235))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_sigArgKindOf scan) n)
  | _ -> failwith "DT: impossible branch"
))

# 409 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_keepOutQualified = (fun (mc0 : string) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__236, dtb__237) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__236) mc2) then ((((v_keepOutQualified mc0) mc1) mc2) dtb__237) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) ((v_qualifiedKey mc0) dtb__236)) mc1) then ((((v_keepOutQualified mc0) mc1) mc2) dtb__237) else (B_dData_dList.C_List__x58__x58_ (dtb__236, ((((v_keepOutQualified mc0) mc1) mc2) dtb__237)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyTopSigCached = (fun (prefix : string) (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> ((((v_quantifyTopKinds ((((v_keepOutQualified prefix) banned) preludeBanned) ((v_freeNames (fun (_un : string) -> false)) ty))) ty) ty) sp))

# 378 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyTopSigCtxCached = (fun (prefix : string) (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (ctx : Frontend_dAst.t_Expr B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (let scan = ((v_scanSigExprs B_dData_dList.C_List_Nil) ((B_dData_dList.v_append ctx) (B_dData_dList.C_List__x58__x58_ (ty, B_dData_dList.C_List_Nil)))) in (let lower = (B_dData_dList.v_nubNames (scan).f_SigScanTbl_stLower) in (let names = ((((v_keepOutQualified prefix) banned) preludeBanned) ((v_dropPiBound lower) (v_piBoundNames ty))) in (let overrides = (v_memberDomainOverrides ctx) in (((((v_quantifyTopKindsWith (v_memberDomainOf overrides)) names) scan) ty) sp))))))

# 393 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyTopSigCtxCachedKinds = (fun (prefix : string) (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (paramKinds : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ctx : Frontend_dAst.t_Expr B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> (let scan = ((v_scanSigExprs paramKinds) ((B_dData_dList.v_append ctx) (B_dData_dList.C_List__x58__x58_ (ty, B_dData_dList.C_List_Nil)))) in (let lower = (B_dData_dList.v_nubNames (scan).f_SigScanTbl_stLower) in (let names = ((((v_keepOutQualified prefix) banned) preludeBanned) ((v_dropPiBound lower) (v_piBoundNames ty))) in (let memberOverrides = (v_memberDomainOverrides ctx) in (((((v_quantifyTopKindsWith ((v_kindOverrideOf memberOverrides) scan)) names) scan) ty) sp))))))

# 419 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_keepOutTbl = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__238) mc0) then ((v_keepOutTbl mc0) dtb__239) else (B_dData_dList.C_List__x58__x58_ (dtb__238, ((v_keepOutTbl mc0) dtb__239))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyTopSig = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) -> ((((v_quantifyTopKinds ((v_keepOutTbl banned) ((v_freeNames (fun (_un : string) -> false)) ty))) ty) ty) sp))

# 424 "Vuna/Compiler/Elab/Sig.vuna"
let v_topPreludeNames = ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ("Type", (B_dData_dList.C_List__x58__x58_ ("->", (B_dData_dList.C_List__x58__x58_ ("_", B_dData_dList.C_List_Nil))))))) ((B_dData_dList.v_append Base_dIntrinsics.v_typeIntrinsicNames) Base_dIntrinsics.v_preludeValueNames))

# 325 "Vuna/Compiler/Elab/Sig.vuna"
let v_topQuantBanned = (fun (defined : string B_dData_dList.t_List) -> (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_append defined) v_topPreludeNames)))

# 331 "Vuna/Compiler/Elab/Sig.vuna"
let v_bannedForModule = (fun (sigName : string) (defined : string B_dData_dList.t_List) -> (v_topQuantBanned ((v_filterNamesInModule sigName) defined)))

# 428 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_definedNames = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__240, dtb__241) -> (match dtb__240 with
  | Frontend_dAst.C_Decl_DFun (dtb__242, dtb__243, dtb__244, dtb__245) -> (B_dData_dList.C_List__x58__x58_ (dtb__242, (v_definedNames dtb__241)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__246, dtb__247, dtb__248) -> (B_dData_dList.C_List__x58__x58_ (dtb__246, (v_definedNames dtb__241)))
  | Frontend_dAst.C_Decl_DExtern (dtb__249, dtb__250, dtb__251, dtb__252) -> (B_dData_dList.C_List__x58__x58_ (dtb__249, (v_definedNames dtb__241)))
  | Frontend_dAst.C_Decl_DData (dtb__253, dtb__254, dtb__255, dtb__256, dtb__257, dtb__258, dtb__259, dtb__260, dtb__261, dtb__262) -> (v_definedNames dtb__241)
  | Frontend_dAst.C_Decl_DSig (dtb__263, dtb__264, dtb__265, dtb__266) -> (v_definedNames dtb__241)
  | Frontend_dAst.C_Decl_DRecord (dtb__267, dtb__268, dtb__269, dtb__270, dtb__271, dtb__272, dtb__273) -> (v_definedNames dtb__241)
  | Frontend_dAst.C_Decl_DClass (dtb__274, dtb__275, dtb__276, dtb__277, dtb__278) -> (v_definedNames dtb__241)
  | Frontend_dAst.C_Decl_DInstance (dtb__279, dtb__280, dtb__281, dtb__282) -> (v_definedNames dtb__241)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 454 "Vuna/Compiler/Elab/Sig.vuna"
let v_declDefinedName = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__283, dtb__284, dtb__285, dtb__286, dtb__287) -> (B_dData_dMaybe.C_Maybe_Just (dtb__283))
  | Frontend_dAst.C_Decl_DRecord (dtb__288, dtb__289, dtb__290, dtb__291, dtb__292, dtb__293, dtb__294) -> (B_dData_dMaybe.C_Maybe_Just (dtb__288))
  | Frontend_dAst.C_Decl_DData (dtb__295, dtb__296, dtb__297, dtb__298, dtb__299, dtb__300, dtb__301, dtb__302, dtb__303, dtb__304) -> (B_dData_dMaybe.C_Maybe_Just (dtb__295))
  | Frontend_dAst.C_Decl_DExtern (dtb__305, dtb__306, dtb__307, dtb__308) -> (B_dData_dMaybe.C_Maybe_Just (dtb__305))
  | Frontend_dAst.C_Decl_DAxiom (dtb__309, dtb__310, dtb__311) -> (B_dData_dMaybe.C_Maybe_Just (dtb__309))
  | Frontend_dAst.C_Decl_DFun (dtb__312, dtb__313, dtb__314, dtb__315) -> (B_dData_dMaybe.C_Maybe_Just (dtb__312))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 444 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_definedNamesInFile = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__316 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__318; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__319 } -> (if ((dtb__319).Base_dSource.f_Span_spanFile = mc1) then (match (v_declDefinedName dtb__318) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__320) -> (B_dData_dList.C_List__x58__x58_ (dtb__320, ((v_definedNamesInFile dtb__317) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_definedNamesInFile dtb__317) mc1)
  | _ -> failwith "DT: impossible branch"
) else ((v_definedNamesInFile dtb__317) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Elab/Sig.vuna"
let v_ssLower = (fun (p : t_SigScan) -> (match p with
  | { f_SigScan_ssLower = dtb__321; f_SigScan_ssArityList = dtb__322; f_SigScan_ssArgKindList = dtb__323 } -> dtb__321
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Elab/Sig.vuna"
let v_ssArityList = (fun (p : t_SigScan) -> (match p with
  | { f_SigScan_ssLower = dtb__324; f_SigScan_ssArityList = dtb__325; f_SigScan_ssArgKindList = dtb__326 } -> dtb__325
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Elab/Sig.vuna"
let v_ssArgKindList = (fun (p : t_SigScan) -> (match p with
  | { f_SigScan_ssLower = dtb__327; f_SigScan_ssArityList = dtb__328; f_SigScan_ssArgKindList = dtb__329 } -> dtb__329
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Elab/Sig.vuna"
let v_stLower = (fun (p : t_SigScanTbl) -> (match p with
  | { f_SigScanTbl_stLower = dtb__330; f_SigScanTbl_stArity = dtb__331; f_SigScanTbl_stArgKind = dtb__332 } -> dtb__330
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Sig.vuna"
let v_stArity = (fun (p : t_SigScanTbl) -> (match p with
  | { f_SigScanTbl_stLower = dtb__333; f_SigScanTbl_stArity = dtb__334; f_SigScanTbl_stArgKind = dtb__335 } -> dtb__334
  | _ -> failwith "DT: impossible branch"
))

# 128 "Vuna/Compiler/Elab/Sig.vuna"
let v_stArgKind = (fun (p : t_SigScanTbl) -> (match p with
  | { f_SigScanTbl_stLower = dtb__336; f_SigScanTbl_stArity = dtb__337; f_SigScanTbl_stArgKind = dtb__338 } -> dtb__338
  | _ -> failwith "DT: impossible branch"
))
