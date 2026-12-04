open Vuna_runtime
type t_RName = C_RName_RLocal of (string) | C_RName_RGlobal of (string) * (string) | C_RName_RIntrinsic of (string) | C_RName_RMacro of (string) | C_RName_RHole of (string)

# 25 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameKey = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RHole (dtb__0) -> dtb__0
  | C_RName_RMacro (dtb__1) -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsMacro (dtb__1)))
  | C_RName_RIntrinsic (dtb__2) -> dtb__2
  | C_RName_RGlobal (dtb__3, dtb__4) -> (String.concat "" [dtb__3; "."; dtb__4])
  | C_RName_RLocal (dtb__5) -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameIsGlobal = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RGlobal (dtb__6, dtb__7) -> true
  | _ -> false
))

# 38 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameIsIntrinsic = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RIntrinsic (dtb__8) -> true
  | _ -> false
))

# 43 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameIsMacro = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RMacro (dtb__9) -> true
  | _ -> false
))

# 48 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameIsHole = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RHole (dtb__10) -> true
  | _ -> false
))

# 53 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameModule = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RGlobal (dtb__11, dtb__12) -> dtb__11
  | _ -> ""
))

# 58 "Vuna/Compiler/Frontend/Name.vuna"
let v_rnameBase = (fun (mc0 : t_RName) -> (match mc0 with
  | C_RName_RGlobal (dtb__13, dtb__14) -> dtb__14
  | _ -> ""
))

# 72 "Vuna/Compiler/Frontend/Name.vuna"
let v_firstPartyPackages = (B_dData_dList.C_List__x58__x58_ ("vuna-base", (B_dData_dList.C_List__x58__x58_ ("vuna-compiler-base", (B_dData_dList.C_List__x58__x58_ ("vuna-compiler", (B_dData_dList.C_List__x58__x58_ ("vuna-obs", B_dData_dList.C_List_Nil))))))))

# 66 "Vuna/Compiler/Frontend/Name.vuna"
let v_isFirstPartyPackage = (fun (pkg : string) -> ((B_dData_dList.v_memName pkg) v_firstPartyPackages))

# 77 "Vuna/Compiler/Frontend/Name.vuna"
let v_allowsInternalNames = (fun (pkg : string) -> (v_isFirstPartyPackage pkg))

# 85 "Vuna/Compiler/Frontend/Name.vuna"
let v_isMemberConstraintExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__15, dtb__16, dtb__17) -> (match dtb__15 with
  | Frontend_dAst.C_Expr_EVar (dtb__18, dtb__19) -> (if (dtb__18 = Base_dIntrinsics.v_effMemberFamilyName) then (if ((B_dData_dList.v_length dtb__16) = 3) then true else ((B_dData_dList.v_length dtb__16) = 2)) else false)
  | _ -> false
)
  | _ -> false
))

# 104 "Vuna/Compiler/Frontend/Name.vuna"
let v_overrideParts = (fun (nExpr : Frontend_dAst.t_Expr) (rExpr : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (let nPart = (match nExpr with
  | Frontend_dAst.C_Expr_EVar (dtb__23, dtb__24) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__23; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_strTypeName, dtb__24)) }, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
) in (let rPart = (let nd_uscrut3 = rExpr in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (match dtb__20 with
  | Frontend_dAst.C_Expr_EVar (dtb__21, dtb__22) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__21; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_effRowFamilyName, dtb__22)) }, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append nPart) rPart))))

# 93 "Vuna/Compiler/Frontend/Name.vuna"
let v_memberDomainOverridesOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__25, dtb__26, dtb__27) -> (match dtb__25 with
  | Frontend_dAst.C_Expr_EVar (dtb__28, dtb__29) -> (if (v_isMemberConstraintExpr mc0) then (let nd_uscrut6 = dtb__26 in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__31 with
  | B_dData_dList.C_List__x58__x58_ (dtb__32, dtb__33) -> (match dtb__33 with
  | B_dData_dList.C_List__x58__x58_ (dtb__34, dtb__35) -> (match dtb__35 with
  | B_dData_dList.C_List_Nil -> ((v_overrideParts dtb__30) (B_dData_dMaybe.C_Maybe_Just (dtb__34)))
  | _ -> B_dData_dList.C_List_Nil
)
  | B_dData_dList.C_List_Nil -> ((v_overrideParts dtb__30) B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 136 "Vuna/Compiler/Frontend/Name.vuna"
let v_hasIntrinsic = (fun (name : string) -> (match (Base_dIntrinsics.v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Name.vuna"
let rec v_lastDotAt = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (((v_lastDotAt (mc0 + 1)) dtb__38) (if (dtb__37 = 46) then mc0 else mc2))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 143 "Vuna/Compiler/Frontend/Name.vuna"
let v_splitGlobalKey = (fun (name : string) -> (let cs = (B_dData_dList.dtp_unpack name) in (let at = (((v_lastDotAt 0) cs) (0 - 1)) in (if (at < 0) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.dtp_pack ((B_dData_dList.v_take at) cs)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.dtp_pack ((B_dData_dList.v_drop (at + 1)) cs)) }))))))

# 157 "Vuna/Compiler/Frontend/Name.vuna"
let v_typeFormNameTypes = (B_dData_dList.C_List__x58__x58_ ("Type", (B_dData_dList.C_List__x58__x58_ ("->", B_dData_dList.C_List_Nil))))

# 162 "Vuna/Compiler/Frontend/Name.vuna"
let v_dtPreludeNames = ((B_dData_dList.v_append ((B_dData_dList.v_append v_typeFormNameTypes) (B_dData_dList.C_List__x58__x58_ ("_", B_dData_dList.C_List_Nil)))) Base_dIntrinsics.v_preludeIntrinsicNames)

# 166 "Vuna/Compiler/Frontend/Name.vuna"
let v_isPreludeName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_dtPreludeNames))

# 119 "Vuna/Compiler/Frontend/Name.vuna"
let v_classifyName = (fun (name : string) -> (let nd_uscrut1 = (Frontend_dReserved.v_classify name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__39) -> (match dtb__39 with
  | Frontend_dReserved.C_Reserved_RsMacro (dtb__40) -> (C_RName_RMacro (dtb__40))
  | _ -> (if (Frontend_dReserved.v_isHoleName name) then (C_RName_RHole (name)) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (C_RName_RIntrinsic (name)) else (if (if (v_hasIntrinsic name) then true else (v_isPreludeName name)) then (C_RName_RIntrinsic (name)) else (match (v_splitGlobalKey name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (C_RName_RGlobal ((B_dData_dTuple_dOps.v_firstOf dtb__41), (B_dData_dTuple_dOps.v_secondOf dtb__41)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_RName_RLocal (name))
  | _ -> failwith "DT: impossible branch"
))))
)
  | _ -> (if (Frontend_dReserved.v_isHoleName name) then (C_RName_RHole (name)) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (C_RName_RIntrinsic (name)) else (if (if (v_hasIntrinsic name) then true else (v_isPreludeName name)) then (C_RName_RIntrinsic (name)) else (match (v_splitGlobalKey name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (C_RName_RGlobal ((B_dData_dTuple_dOps.v_firstOf dtb__42), (B_dData_dTuple_dOps.v_secondOf dtb__42)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (C_RName_RLocal (name))
  | _ -> failwith "DT: impossible branch"
))))
)))

# 170 "Vuna/Compiler/Frontend/Name.vuna"
let v_isLowerName = (fun (name : string) -> (match (B_dData_dList.dtp_unpack name) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (if (dtb__43 >= 97) then (dtb__43 <= 122) else false)
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Compiler/Frontend/Name.vuna"
let v_isLowerVarName = (fun (name : string) -> (if (v_isLowerName name) then (B_dData_dBool.v_not (Base_dSource.v_containsDot name)) else false))
