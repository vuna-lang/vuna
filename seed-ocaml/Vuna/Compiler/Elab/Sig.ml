open Vuna_runtime
type t_SigScan = { f_SigScan_ssLower : string Vuna_dCore.t_List; f_SigScan_ssArityList : (string, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List; f_SigScan_ssArgKindList : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List }
and t_SigScanTbl = { f_SigScanTbl_stLower : string Vuna_dCore.t_List; f_SigScanTbl_stArity : (string, int) B_dContainer_dHashMap.t_HashMap; f_SigScanTbl_stArgKind : (string, Frontend_dAst.t_Expr) B_dContainer_dHashMap.t_HashMap }

# 32 "Vuna/Compiler/Elab/Sig.vuna"
let v_methodSigExprs = (fun (m : Frontend_dAst.t_ClassMethod) -> ((B_dData_dList.v_append (m).Frontend_dAst.f_ClassMethod_classMethodCtx) (Vuna_dCore.C_List__x58__x58_ ((m).Frontend_dAst.f_ClassMethod_classMethodType, Vuna_dCore.C_List_Nil))))

# 35 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_arityFun = (fun (n : int) (res : Core_dTerm.t_Term) -> (if (n <= 0) then res else (Core_dTerm.C_Term_TPi ("_", false, Core_dTerm.C_Rig_Rig0, (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero)), ((v_arityFun (n - 1)) res)))))

# 42 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_maxIntList = (fun (mc0 : int Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (dtb__0 >= (v_maxIntList dtb__1)) then dtb__0 else (v_maxIntList dtb__1))
  | Vuna_dCore.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Elab/Sig.vuna"
let v_maxInt2 = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 53 "Vuna/Compiler/Elab/Sig.vuna"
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

# 50 "Vuna/Compiler/Elab/Sig.vuna"
let v_exprMaxAppArity = (fun (pname : string) (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr (v_addMaxAppArity pname)) 0) e))

# 38 "Vuna/Compiler/Elab/Sig.vuna"
let v_methodMaxAppArity = (fun (pname : string) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (v_maxIntList ((B_dData_dList.v_map (fun (m : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> ((v_exprMaxAppArity pname) (B_dData_dTuple_dOps.v_secondOf (Obj.magic m))))) methods)))

# 20 "Vuna/Compiler/Elab/Sig.vuna"
let v_classParamKindOf = (fun (pname : string) (methods : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((v_arityFun ((v_methodMaxAppArity pname) methods)) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))))

# 47 "Vuna/Compiler/Elab/Sig.vuna"
let v_exprMaxAppArityIn = (fun (pname : string) (exprs : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (v_maxIntList ((B_dData_dList.v_map (v_exprMaxAppArity pname)) exprs)))

# 25 "Vuna/Compiler/Elab/Sig.vuna"
let v_classMethodParamKind = (fun (pname : string) (methods : Frontend_dAst.t_ClassMethod Vuna_dCore.t_List) -> ((v_arityFun (v_maxIntList ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> ((v_exprMaxAppArityIn pname) (v_methodSigExprs m)))) methods))) (Core_dTerm.C_Term_TType (Core_dTerm.v_levelZero))))

# 77 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_methodArgRigsOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> (Vuna_dCore.C_List__x58__x58_ (dtb__50, (v_methodArgRigsOf dtb__52)))
  | _ -> Vuna_dCore.C_List_Nil
))

# 84 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_keepOut = (fun (mc0 : (string) -> bool) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__53, dtb__54) -> (if (mc0 dtb__53) then ((v_keepOut mc0) dtb__54) else (Vuna_dCore.C_List__x58__x58_ (dtb__53, ((v_keepOut mc0) dtb__54))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_foldExprList = (fun (mc0 : (t_SigScan) -> (Frontend_dAst.t_Expr) -> t_SigScan) (mc1 : t_SigScan) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__55, dtb__56) -> (((v_foldExprList mc0) (((Frontend_dAstWalk.v_foldExpr mc0) mc1) dtb__55)) dtb__56)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Elab/Sig.vuna"
let v_emptySigScan = { f_SigScan_ssLower = Vuna_dCore.C_List_Nil; f_SigScan_ssArityList = Vuna_dCore.C_List_Nil; f_SigScan_ssArgKindList = Vuna_dCore.C_List_Nil }

# 164 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_maxArityTblOf = (fun (mc0 : (string, int) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__57, dtb__58) -> (match dtb__57 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__59; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__60 } -> (let tailTbl = (v_maxArityTblOf dtb__58) in (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__59) tailTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__59) (if (dtb__60 >= dtb__61) then dtb__60 else dtb__61)) tailTbl)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__59) dtb__60) tailTbl)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_firstKindTblOf = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__62, dtb__63) -> (match dtb__62 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__64; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__65 } -> (let tailTbl = (v_firstKindTblOf dtb__63) in (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__64) tailTbl) then tailTbl else (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__64) dtb__65) tailTbl)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Sig.vuna"
let v_sigScanTblOf = (fun (scan : t_SigScan) -> { f_SigScanTbl_stLower = (B_dData_dList.v_reverse (scan).f_SigScan_ssLower); f_SigScanTbl_stArity = (v_maxArityTblOf (scan).f_SigScan_ssArityList); f_SigScanTbl_stArgKind = (v_firstKindTblOf (B_dData_dList.v_reverse (scan).f_SigScan_ssArgKindList)) })

# 180 "Vuna/Compiler/Elab/Sig.vuna"
let v_sigArityOf = (fun (tbl : t_SigScanTbl) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) (tbl).f_SigScanTbl_stArity) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> dtb__66
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Elab/Sig.vuna"
let v_sigArgKindOf = (fun (tbl : t_SigScanTbl) (n : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) (tbl).f_SigScanTbl_stArgKind))

# 195 "Vuna/Compiler/Elab/Sig.vuna"
let v_memberDomainOverridesOne = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__67, dtb__68, dtb__69) -> (match dtb__67 with
  | Frontend_dAst.C_Expr_EVar (dtb__70, dtb__71) -> (match dtb__68 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__72, dtb__73) -> (match dtb__73 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__70 = Base_dIntrinsics.v_effMemberFamilyName) then (let nPart = (match dtb__72 with
  | Frontend_dAst.C_Expr_EVar (dtb__80, dtb__81) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__80; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_strTypeName, dtb__81)) }, Vuna_dCore.C_List_Nil))
  | _ -> Vuna_dCore.C_List_Nil
) in (let rPart = (match dtb__76 with
  | Frontend_dAst.C_Expr_EVar (dtb__78, dtb__79) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__78; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effRowFamilyName, dtb__79)) }, Vuna_dCore.C_List_Nil))
  | _ -> Vuna_dCore.C_List_Nil
) in ((B_dData_dList.v_append nPart) rPart))) else Vuna_dCore.C_List_Nil)
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
))

# 191 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_memberDomainOverrides = (fun (mc0 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__82, dtb__83) -> ((B_dData_dList.v_append (v_memberDomainOverridesOne dtb__82)) (v_memberDomainOverrides dtb__83))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 212 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_memberDomainOf = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__84, dtb__85) -> (match dtb__84 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__86; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__87 } -> (if (dtb__86 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__87)) else ((v_memberDomainOf dtb__85) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_kindArrowExpr = (fun (k : int) (sp : Base_dLoc.t_Span) -> (let r = (Frontend_dAst.v_detachedNodeRef sp) in (if (k <= 0) then (Frontend_dAst.C_Expr_EVar ("Type", r)) else (Frontend_dAst.C_Expr_EPi ("_", false, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", r)), ((v_kindArrowExpr (k - 1)) sp), r)))))

# 95 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_quantifyTopKindsWith = (fun (mc0 : (string) -> Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) (mc1 : string Vuna_dCore.t_List) (mc2 : t_SigScanTbl) (mc3 : Frontend_dAst.t_Expr) (mc4 : Base_dLoc.t_Span) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__88, dtb__89) -> (let dom = (match (mc0 dtb__88) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> dtb__90
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_kindArrowExpr ((v_sigArityOf mc2) dtb__88)) mc4)
  | _ -> failwith "DT: impossible branch"
) in (Frontend_dAst.C_Expr_EPi (dtb__88, true, B_dData_dMaybe.C_Maybe_Nothing, dom, (((((v_quantifyTopKindsWith mc0) dtb__89) mc2) mc3) mc4), (Frontend_dAst.v_detachedNodeRef mc4))))
  | Vuna_dCore.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_piBoundNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> (Vuna_dCore.C_List__x58__x58_ (dtb__91, (v_piBoundNames dtb__95)))
  | _ -> Vuna_dCore.C_List_Nil
))

# 236 "Vuna/Compiler/Elab/Sig.vuna"
let v_addLowerName = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : Frontend_dAst.t_Expr) -> (match mc1 with
  | Frontend_dAst.C_Expr_EInterp (dtb__97, dtb__98) -> mc0
  | Frontend_dAst.C_Expr_EDo (dtb__99, dtb__100) -> mc0
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__101, dtb__102, dtb__103) -> mc0
  | Frontend_dAst.C_Expr_ERecord (dtb__104, dtb__105, dtb__106) -> mc0
  | Frontend_dAst.C_Expr_EField (dtb__107, dtb__108, dtb__109) -> mc0
  | Frontend_dAst.C_Expr_EIf (dtb__110, dtb__111, dtb__112, dtb__113) -> mc0
  | Frontend_dAst.C_Expr_ECase (dtb__114, dtb__115, dtb__116) -> mc0
  | Frontend_dAst.C_Expr_ELet (dtb__117, dtb__118, dtb__119, dtb__120) -> mc0
  | Frontend_dAst.C_Expr_EPi (dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126) -> mc0
  | Frontend_dAst.C_Expr_EApp (dtb__127, dtb__128, dtb__129) -> mc0
  | Frontend_dAst.C_Expr_ELam (dtb__130, dtb__131, dtb__132) -> mc0
  | Frontend_dAst.C_Expr_EFloat (dtb__133, dtb__134) -> mc0
  | Frontend_dAst.C_Expr_EStr (dtb__135, dtb__136) -> mc0
  | Frontend_dAst.C_Expr_EInt (dtb__137, dtb__138) -> mc0
  | Frontend_dAst.C_Expr_EVar (dtb__139, dtb__140) -> (if (Frontend_dName.v_isLowerVarName dtb__139) then (Vuna_dCore.C_List__x58__x58_ (dtb__139, mc0)) else mc0)
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Elab/Sig.vuna"
let v_exprLowerVars = (fun (e : Frontend_dAst.t_Expr) -> (((Frontend_dAstWalk.v_foldExpr v_addLowerName) Vuna_dCore.C_List_Nil) e))

# 257 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_dropName = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__141, dtb__142) -> (if (dtb__141 = mc0) then ((v_dropName mc0) dtb__142) else (Vuna_dCore.C_List__x58__x58_ (dtb__141, ((v_dropName mc0) dtb__142))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_dropPiBound = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__143, dtb__144) -> ((v_dropPiBound ((v_dropName dtb__143) mc0)) dtb__144)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_kindDomains = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__145, dtb__146, dtb__147) -> (let nd_uscrut4 = dtb__145 in (match nd_uscrut4 with
  | Frontend_dAst.C_Expr_EVar (dtb__148, dtb__149) -> (if (dtb__148 = "->") then (let nd_uscrut7 = dtb__146 in (match nd_uscrut7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__150, dtb__151) -> (match dtb__151 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__152, dtb__153) -> (Vuna_dCore.C_List__x58__x58_ (dtb__150, (v_kindDomains dtb__152)))
  | _ -> Vuna_dCore.C_List_Nil
)
  | _ -> Vuna_dCore.C_List_Nil
)) else Vuna_dCore.C_List_Nil)
  | _ -> Vuna_dCore.C_List_Nil
))
  | Frontend_dAst.C_Expr_EPi (dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159) -> (Vuna_dCore.C_List__x58__x58_ (dtb__157, (v_kindDomains dtb__158)))
  | _ -> Vuna_dCore.C_List_Nil
))

# 264 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_dataParamKindTbl = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__160, dtb__161) -> (match dtb__160 with
  | Frontend_dAst.C_Decl_DData (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168, dtb__169, dtb__170, dtb__171) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__162; B_dData_dTuple.f_Tuple2_t2_u1 = (v_kindDomains dtb__164) }, (v_dataParamKindTbl dtb__161)))
  | _ -> (v_dataParamKindTbl dtb__161)
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_lookupParamKinds = (fun (mc0 : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__172, dtb__173) -> (match dtb__172 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 } -> (if (dtb__174 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__175)) else ((v_lookupParamKinds dtb__173) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_zipArgKindsGo = (fun (mc0 : Frontend_dAst.t_Expr Vuna_dCore.t_List) (mc1 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__176, dtb__177) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__178 with
  | Frontend_dAst.C_Expr_EVar (dtb__180, dtb__181) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__180; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 }, ((v_zipArgKindsGo dtb__177) dtb__179)))
  | _ -> ((v_zipArgKindsGo dtb__177) dtb__179)
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 292 "Vuna/Compiler/Elab/Sig.vuna"
let v_zipArgKinds = (fun (mc0 : Frontend_dAst.t_Expr Vuna_dCore.t_List B_dData_dMaybe.t_Maybe) (mc1 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> ((v_zipArgKindsGo dtb__182) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 130 "Vuna/Compiler/Elab/Sig.vuna"
let v_scanSigOne = (fun (mc0 : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : t_SigScan) (mc2 : Frontend_dAst.t_Expr) -> (match mc2 with
  | Frontend_dAst.C_Expr_EApp (dtb__183, dtb__184, dtb__185) -> (match dtb__183 with
  | Frontend_dAst.C_Expr_EVar (dtb__186, dtb__187) -> (let kinds = ((v_zipArgKinds ((v_lookupParamKinds mc0) dtb__186)) dtb__184) in { mc1 with f_SigScan_ssArityList = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_length dtb__184) }, (mc1).f_SigScan_ssArityList)); f_SigScan_ssArgKindList = ((B_dData_dList.v_append kinds) (mc1).f_SigScan_ssArgKindList) })
  | _ -> mc1
)
  | Frontend_dAst.C_Expr_EInterp (dtb__188, dtb__189) -> mc1
  | Frontend_dAst.C_Expr_EDo (dtb__190, dtb__191) -> mc1
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__192, dtb__193, dtb__194) -> mc1
  | Frontend_dAst.C_Expr_ERecord (dtb__195, dtb__196, dtb__197) -> mc1
  | Frontend_dAst.C_Expr_EField (dtb__198, dtb__199, dtb__200) -> mc1
  | Frontend_dAst.C_Expr_EIf (dtb__201, dtb__202, dtb__203, dtb__204) -> mc1
  | Frontend_dAst.C_Expr_ECase (dtb__205, dtb__206, dtb__207) -> mc1
  | Frontend_dAst.C_Expr_ELet (dtb__208, dtb__209, dtb__210, dtb__211) -> mc1
  | Frontend_dAst.C_Expr_EPi (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216, dtb__217) -> mc1
  | Frontend_dAst.C_Expr_ELam (dtb__218, dtb__219, dtb__220) -> mc1
  | Frontend_dAst.C_Expr_EFloat (dtb__221, dtb__222) -> mc1
  | Frontend_dAst.C_Expr_EStr (dtb__223, dtb__224) -> mc1
  | Frontend_dAst.C_Expr_EInt (dtb__225, dtb__226) -> mc1
  | Frontend_dAst.C_Expr_EVar (dtb__227, dtb__228) -> (if (Frontend_dName.v_isLowerVarName dtb__227) then { mc1 with f_SigScan_ssLower = (Vuna_dCore.C_List__x58__x58_ (dtb__227, (mc1).f_SigScan_ssLower)) } else mc1)
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Elab/Sig.vuna"
let v_scanSigExprs = (fun (paramKinds : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (exprs : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (v_sigScanTblOf (((v_foldExprList (v_scanSigOne paramKinds)) v_emptySigScan) exprs)))

# 306 "Vuna/Compiler/Elab/Sig.vuna"
let v_topQuantBanned = (fun (defined : string Vuna_dCore.t_List) -> (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_append defined) Frontend_dName.v_dtPreludeNames)))

# 324 "Vuna/Compiler/Elab/Sig.vuna"
let v_modulePrefixOf = (fun (name : string) -> (Base_dLoc.v_prefixOfName name))

# 315 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_filterNamesInModule = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__229, dtb__230) -> (if ((v_modulePrefixOf dtb__229) = (v_modulePrefixOf mc0)) then (Vuna_dCore.C_List__x58__x58_ (dtb__229, ((v_filterNamesInModule mc0) dtb__230))) else ((v_filterNamesInModule mc0) dtb__230))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Elab/Sig.vuna"
let v_bannedForModule = (fun (sigName : string) (defined : string Vuna_dCore.t_List) -> (v_topQuantBanned ((v_filterNamesInModule sigName) defined)))

# 342 "Vuna/Compiler/Elab/Sig.vuna"
let v_qualifiedKey = (fun (prefix : string) (name : string) -> (String.concat "" [prefix; "\t"; name]))

# 336 "Vuna/Compiler/Elab/Sig.vuna"
let v_qualifiedBannedTbl = (fun (defined : string Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_qualifiedKey (v_modulePrefixOf n)) n); B_dData_dTuple.f_Tuple2_t2_u1 = true })) defined)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 391 "Vuna/Compiler/Elab/Sig.vuna"
let v_instanceConstraintParts = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__231, dtb__232) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__231; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))
  | Frontend_dAst.C_Expr_EApp (dtb__233, dtb__234, dtb__235) -> (match dtb__233 with
  | Frontend_dAst.C_Expr_EVar (dtb__236, dtb__237) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__236; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 382 "Vuna/Compiler/Elab/Sig.vuna"
let rec v_constraintPartsOf = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__238, dtb__239) -> (match (v_instanceConstraintParts dtb__238) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dElab.v_tcErr0 mc0) Base_dErrorCatalog_dElab.C_TcError_ConstraintNotDict)
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> ((Base_dCheck.v_bind ((v_constraintPartsOf mc0) dtb__239)) (fun (ps : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb__240, ps))))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 400 "Vuna/Compiler/Elab/Sig.vuna"
let v_kindOverrideOf = (fun (memberOverrides : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (scan : t_SigScanTbl) (n : string) -> (match ((v_memberDomainOf memberOverrides) n) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (B_dData_dMaybe.C_Maybe_Just (dtb__241))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_sigArgKindOf scan) n)
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifySigGroup = (fun (bannedLocal : (string) -> bool) (paramKinds : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Frontend_dAst.t_Expr Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (let scan = ((v_scanSigExprs paramKinds) ((B_dData_dList.v_append ctx) (Vuna_dCore.C_List__x58__x58_ (ty, Vuna_dCore.C_List_Nil)))) in (let lower = (B_dData_dList.v_nubNames (scan).f_SigScanTbl_stLower) in (let names = ((v_keepOut bannedLocal) ((v_dropPiBound lower) (v_piBoundNames ty))) in (let memberOverrides = (v_memberDomainOverrides ctx) in (((((v_quantifyTopKindsWith ((v_kindOverrideOf memberOverrides) scan)) names) scan) ty) sp))))))

# 360 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyTopSigCtxCachedKinds = (fun (prefix : string) (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (paramKinds : (string, Frontend_dAst.t_Expr Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (ctx : Frontend_dAst.t_Expr Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (((((v_quantifySigGroup (fun (n : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) preludeBanned) then true else ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) ((v_qualifiedKey prefix) n)) banned)))) paramKinds) ctx) ty) sp))

# 375 "Vuna/Compiler/Elab/Sig.vuna"
let v_quantifyLocalSig = (fun (inScope : (string) -> bool) (ctx : Frontend_dAst.t_Expr Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) -> (((((v_quantifySigGroup (fun (n : string) -> (if (inScope n) then true else ((B_dData_dList.v_memName n) Frontend_dName.v_dtPreludeNames)))) Vuna_dCore.C_List_Nil) ctx) ty) sp))

# 407 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_definedNames = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__242, dtb__243) -> (match dtb__242 with
  | Frontend_dAst.C_Decl_DFun (dtb__244, dtb__245, dtb__246, dtb__247) -> (Vuna_dCore.C_List__x58__x58_ (dtb__244, (v_definedNames dtb__243)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__248, dtb__249, dtb__250) -> (Vuna_dCore.C_List__x58__x58_ (dtb__248, (v_definedNames dtb__243)))
  | Frontend_dAst.C_Decl_DExtern (dtb__251, dtb__252, dtb__253, dtb__254) -> (Vuna_dCore.C_List__x58__x58_ (dtb__251, (v_definedNames dtb__243)))
  | Frontend_dAst.C_Decl_DData (dtb__255, dtb__256, dtb__257, dtb__258, dtb__259, dtb__260, dtb__261, dtb__262, dtb__263, dtb__264) -> (v_definedNames dtb__243)
  | Frontend_dAst.C_Decl_DSig (dtb__265, dtb__266, dtb__267, dtb__268) -> (v_definedNames dtb__243)
  | Frontend_dAst.C_Decl_DRecord (dtb__269, dtb__270, dtb__271, dtb__272, dtb__273, dtb__274, dtb__275) -> (v_definedNames dtb__243)
  | Frontend_dAst.C_Decl_DClass (dtb__276, dtb__277, dtb__278, dtb__279, dtb__280) -> (v_definedNames dtb__243)
  | Frontend_dAst.C_Decl_DInstance (dtb__281, dtb__282, dtb__283, dtb__284) -> (v_definedNames dtb__243)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Elab/Sig.vuna"
let v_declDefinedName = (fun (mc0 : Frontend_dAst.t_Decl) -> (match mc0 with
  | Frontend_dAst.C_Decl_DClass (dtb__285, dtb__286, dtb__287, dtb__288, dtb__289) -> (B_dData_dMaybe.C_Maybe_Just (dtb__285))
  | Frontend_dAst.C_Decl_DRecord (dtb__290, dtb__291, dtb__292, dtb__293, dtb__294, dtb__295, dtb__296) -> (B_dData_dMaybe.C_Maybe_Just (dtb__290))
  | Frontend_dAst.C_Decl_DData (dtb__297, dtb__298, dtb__299, dtb__300, dtb__301, dtb__302, dtb__303, dtb__304, dtb__305, dtb__306) -> (B_dData_dMaybe.C_Maybe_Just (dtb__297))
  | Frontend_dAst.C_Decl_DExtern (dtb__307, dtb__308, dtb__309, dtb__310) -> (B_dData_dMaybe.C_Maybe_Just (dtb__307))
  | Frontend_dAst.C_Decl_DAxiom (dtb__311, dtb__312, dtb__313) -> (B_dData_dMaybe.C_Maybe_Just (dtb__311))
  | Frontend_dAst.C_Decl_DFun (dtb__314, dtb__315, dtb__316, dtb__317) -> (B_dData_dMaybe.C_Maybe_Just (dtb__314))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 423 "Vuna/Compiler/Elab/Sig.vuna"
let[@tail_mod_cons] rec v_definedNamesInFile = (fun (mc0 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__318, dtb__319) -> (match dtb__318 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__320; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__321 } -> (if ((dtb__321).Base_dLoc.f_Span_spanFile = mc1) then (match (v_declDefinedName dtb__320) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__322) -> (Vuna_dCore.C_List__x58__x58_ (dtb__322, ((v_definedNamesInFile dtb__319) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_definedNamesInFile dtb__319) mc1)
  | _ -> failwith "DT: impossible branch"
) else ((v_definedNamesInFile dtb__319) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Elab/Sig.vuna"
let v_ssLower = (fun (p : t_SigScan) -> (match p with
  | { f_SigScan_ssLower = dtb__323; f_SigScan_ssArityList = dtb__324; f_SigScan_ssArgKindList = dtb__325 } -> dtb__323
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Compiler/Elab/Sig.vuna"
let v_ssArityList = (fun (p : t_SigScan) -> (match p with
  | { f_SigScan_ssLower = dtb__326; f_SigScan_ssArityList = dtb__327; f_SigScan_ssArgKindList = dtb__328 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 110 "Vuna/Compiler/Elab/Sig.vuna"
let v_ssArgKindList = (fun (p : t_SigScan) -> (match p with
  | { f_SigScan_ssLower = dtb__329; f_SigScan_ssArityList = dtb__330; f_SigScan_ssArgKindList = dtb__331 } -> dtb__331
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Elab/Sig.vuna"
let v_stLower = (fun (p : t_SigScanTbl) -> (match p with
  | { f_SigScanTbl_stLower = dtb__332; f_SigScanTbl_stArity = dtb__333; f_SigScanTbl_stArgKind = dtb__334 } -> dtb__332
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Elab/Sig.vuna"
let v_stArity = (fun (p : t_SigScanTbl) -> (match p with
  | { f_SigScanTbl_stLower = dtb__335; f_SigScanTbl_stArity = dtb__336; f_SigScanTbl_stArgKind = dtb__337 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Elab/Sig.vuna"
let v_stArgKind = (fun (p : t_SigScanTbl) -> (match p with
  | { f_SigScanTbl_stLower = dtb__338; f_SigScanTbl_stArity = dtb__339; f_SigScanTbl_stArgKind = dtb__340 } -> dtb__340
  | _ -> failwith "DT: impossible branch"
))
