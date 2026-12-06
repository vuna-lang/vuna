open Vuna_runtime
type t_QtyTag = C_QtyTag_QtyTagZero | C_QtyTag_QtyTagOne
and t_DataKindTag = C_DataKindTag_DataKindTagPlain | C_DataKindTag_DataKindTagNewtype
and t_DataStyleTag = C_DataStyleTag_DataStyleTagFull | C_DataStyleTag_DataStyleTagCompact
and t_InterpPartTag = C_InterpPartTag_InterpPartTagText | C_InterpPartTag_InterpPartTagHole
and t_PatTag = C_PatTag_PatTagVar | C_PatTag_PatTagAs | C_PatTag_PatTagWild | C_PatTag_PatTagCon | C_PatTag_PatTagInt | C_PatTag_PatTagStr | C_PatTag_PatTagRecord
and t_DoStmtTag = C_DoStmtTag_DoStmtTagBind | C_DoStmtTag_DoStmtTagExpr | C_DoStmtTag_DoStmtTagLet
and t_BindingValueTag = C_BindingValueTag_BindingValueTagVal | C_BindingValueTag_BindingValueTagClauses
and t_BindSigTag = C_BindSigTag_BindSigTagNone | C_BindSigTag_BindSigTagSome
and t_ExprTag = C_ExprTag_ExprTagVar | C_ExprTag_ExprTagInt | C_ExprTag_ExprTagStr | C_ExprTag_ExprTagLam | C_ExprTag_ExprTagApp | C_ExprTag_ExprTagPi | C_ExprTag_ExprTagLet | C_ExprTag_ExprTagCase | C_ExprTag_ExprTagIf | C_ExprTag_ExprTagField | C_ExprTag_ExprTagRecord | C_ExprTag_ExprTagRecUpdate | C_ExprTag_ExprTagDo | C_ExprTag_ExprTagInterp | C_ExprTag_ExprTagFloat
and t_DeclTag = C_DeclTag_DeclTagData | C_DeclTag_DeclTagAxiom | C_DeclTag_DeclTagExtern | C_DeclTag_DeclTagSig | C_DeclTag_DeclTagFun | C_DeclTag_DeclTagRecord | C_DeclTag_DeclTagClass | C_DeclTag_DeclTagInstance
and t_ExportItemTag = C_ExportItemTag_ExportItemTagBare | C_ExportItemTag_ExportItemTagTypeAll | C_ExportItemTag_ExportItemTagTypeSome | C_ExportItemTag_ExportItemTagModule | C_ExportItemTag_ExportItemTagNamespace
and t_ExportMembersTag = C_ExportMembersTag_ExportMembersTagNone | C_ExportMembersTag_ExportMembersTagAll | C_ExportMembersTag_ExportMembersTagOnly
and t_ExportSpecTag = C_ExportSpecTag_ExportSpecTagValue | C_ExportSpecTag_ExportSpecTagType
and t_OpacityTag = C_OpacityTag_OpacityTagOpaque | C_OpacityTag_OpacityTagTransparent | C_OpacityTag_OpacityTagAbstract

# 80 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_QtyTag_QtyTagZero -> (match sy with
  | C_QtyTag_QtyTagZero -> true
  | _ -> false
)
  | C_QtyTag_QtyTagOne -> (match sy with
  | C_QtyTag_QtyTagOne -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag) sx) sy) then false else true))))

# 80 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_QtyTag_QtyTagZero, (B_dData_dList.C_List__x58__x58_ (C_QtyTag_QtyTagOne, B_dData_dList.C_List_Nil))))))

# 88 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_DataKindTag_DataKindTagPlain -> (match sy with
  | C_DataKindTag_DataKindTagPlain -> true
  | _ -> false
)
  | C_DataKindTag_DataKindTagNewtype -> (match sy with
  | C_DataKindTag_DataKindTagNewtype -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag) sx) sy) then false else true))))

# 88 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_DataKindTag_DataKindTagPlain, (B_dData_dList.C_List__x58__x58_ (C_DataKindTag_DataKindTagNewtype, B_dData_dList.C_List_Nil))))))

# 96 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_DataStyleTag_DataStyleTagFull -> (match sy with
  | C_DataStyleTag_DataStyleTagFull -> true
  | _ -> false
)
  | C_DataStyleTag_DataStyleTagCompact -> (match sy with
  | C_DataStyleTag_DataStyleTagCompact -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag) sx) sy) then false else true))))

# 96 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_DataStyleTag_DataStyleTagFull, (B_dData_dList.C_List__x58__x58_ (C_DataStyleTag_DataStyleTagCompact, B_dData_dList.C_List_Nil))))))

# 104 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_InterpPartTag_InterpPartTagText -> (match sy with
  | C_InterpPartTag_InterpPartTagText -> true
  | _ -> false
)
  | C_InterpPartTag_InterpPartTagHole -> (match sy with
  | C_InterpPartTag_InterpPartTagHole -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag) sx) sy) then false else true))))

# 104 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_InterpPartTag_InterpPartTagText, (B_dData_dList.C_List__x58__x58_ (C_InterpPartTag_InterpPartTagHole, B_dData_dList.C_List_Nil))))))

# 112 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_PatTag_PatTagVar -> (match sy with
  | C_PatTag_PatTagVar -> true
  | _ -> false
)
  | C_PatTag_PatTagAs -> (match sy with
  | C_PatTag_PatTagAs -> true
  | _ -> false
)
  | C_PatTag_PatTagWild -> (match sy with
  | C_PatTag_PatTagWild -> true
  | _ -> false
)
  | C_PatTag_PatTagCon -> (match sy with
  | C_PatTag_PatTagCon -> true
  | _ -> false
)
  | C_PatTag_PatTagInt -> (match sy with
  | C_PatTag_PatTagInt -> true
  | _ -> false
)
  | C_PatTag_PatTagStr -> (match sy with
  | C_PatTag_PatTagStr -> true
  | _ -> false
)
  | C_PatTag_PatTagRecord -> (match sy with
  | C_PatTag_PatTagRecord -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) sx) sy) then false else true))))

# 112 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagVar, (B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagAs, (B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagWild, (B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagCon, (B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagInt, (B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagStr, (B_dData_dList.C_List__x58__x58_ (C_PatTag_PatTagRecord, B_dData_dList.C_List_Nil))))))))))))))))

# 125 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_DoStmtTag_DoStmtTagBind -> (match sy with
  | C_DoStmtTag_DoStmtTagBind -> true
  | _ -> false
)
  | C_DoStmtTag_DoStmtTagExpr -> (match sy with
  | C_DoStmtTag_DoStmtTagExpr -> true
  | _ -> false
)
  | C_DoStmtTag_DoStmtTagLet -> (match sy with
  | C_DoStmtTag_DoStmtTagLet -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag) sx) sy) then false else true))))

# 125 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_DoStmtTag_DoStmtTagBind, (B_dData_dList.C_List__x58__x58_ (C_DoStmtTag_DoStmtTagExpr, (B_dData_dList.C_List__x58__x58_ (C_DoStmtTag_DoStmtTagLet, B_dData_dList.C_List_Nil))))))))

# 134 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_BindingValueTag_BindingValueTagVal -> (match sy with
  | C_BindingValueTag_BindingValueTagVal -> true
  | _ -> false
)
  | C_BindingValueTag_BindingValueTagClauses -> (match sy with
  | C_BindingValueTag_BindingValueTagClauses -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag) sx) sy) then false else true))))

# 134 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_BindingValueTag_BindingValueTagVal, (B_dData_dList.C_List__x58__x58_ (C_BindingValueTag_BindingValueTagClauses, B_dData_dList.C_List_Nil))))))

# 142 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_BindSigTag_BindSigTagNone -> (match sy with
  | C_BindSigTag_BindSigTagNone -> true
  | _ -> false
)
  | C_BindSigTag_BindSigTagSome -> (match sy with
  | C_BindSigTag_BindSigTagSome -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag) sx) sy) then false else true))))

# 142 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_BindSigTag_BindSigTagNone, (B_dData_dList.C_List__x58__x58_ (C_BindSigTag_BindSigTagSome, B_dData_dList.C_List_Nil))))))

# 150 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_ExprTag_ExprTagVar -> (match sy with
  | C_ExprTag_ExprTagVar -> true
  | _ -> false
)
  | C_ExprTag_ExprTagInt -> (match sy with
  | C_ExprTag_ExprTagInt -> true
  | _ -> false
)
  | C_ExprTag_ExprTagStr -> (match sy with
  | C_ExprTag_ExprTagStr -> true
  | _ -> false
)
  | C_ExprTag_ExprTagLam -> (match sy with
  | C_ExprTag_ExprTagLam -> true
  | _ -> false
)
  | C_ExprTag_ExprTagApp -> (match sy with
  | C_ExprTag_ExprTagApp -> true
  | _ -> false
)
  | C_ExprTag_ExprTagPi -> (match sy with
  | C_ExprTag_ExprTagPi -> true
  | _ -> false
)
  | C_ExprTag_ExprTagLet -> (match sy with
  | C_ExprTag_ExprTagLet -> true
  | _ -> false
)
  | C_ExprTag_ExprTagCase -> (match sy with
  | C_ExprTag_ExprTagCase -> true
  | _ -> false
)
  | C_ExprTag_ExprTagIf -> (match sy with
  | C_ExprTag_ExprTagIf -> true
  | _ -> false
)
  | C_ExprTag_ExprTagField -> (match sy with
  | C_ExprTag_ExprTagField -> true
  | _ -> false
)
  | C_ExprTag_ExprTagRecord -> (match sy with
  | C_ExprTag_ExprTagRecord -> true
  | _ -> false
)
  | C_ExprTag_ExprTagRecUpdate -> (match sy with
  | C_ExprTag_ExprTagRecUpdate -> true
  | _ -> false
)
  | C_ExprTag_ExprTagDo -> (match sy with
  | C_ExprTag_ExprTagDo -> true
  | _ -> false
)
  | C_ExprTag_ExprTagInterp -> (match sy with
  | C_ExprTag_ExprTagInterp -> true
  | _ -> false
)
  | C_ExprTag_ExprTagFloat -> (match sy with
  | C_ExprTag_ExprTagFloat -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) sx) sy) then false else true))))

# 150 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagVar, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagInt, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagStr, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagLam, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagApp, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagPi, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagLet, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagCase, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagIf, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagField, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagRecord, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagRecUpdate, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagDo, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagInterp, (B_dData_dList.C_List__x58__x58_ (C_ExprTag_ExprTagFloat, B_dData_dList.C_List_Nil))))))))))))))))))))))))))))))))

# 171 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_DeclTag_DeclTagData -> (match sy with
  | C_DeclTag_DeclTagData -> true
  | _ -> false
)
  | C_DeclTag_DeclTagAxiom -> (match sy with
  | C_DeclTag_DeclTagAxiom -> true
  | _ -> false
)
  | C_DeclTag_DeclTagExtern -> (match sy with
  | C_DeclTag_DeclTagExtern -> true
  | _ -> false
)
  | C_DeclTag_DeclTagSig -> (match sy with
  | C_DeclTag_DeclTagSig -> true
  | _ -> false
)
  | C_DeclTag_DeclTagFun -> (match sy with
  | C_DeclTag_DeclTagFun -> true
  | _ -> false
)
  | C_DeclTag_DeclTagRecord -> (match sy with
  | C_DeclTag_DeclTagRecord -> true
  | _ -> false
)
  | C_DeclTag_DeclTagClass -> (match sy with
  | C_DeclTag_DeclTagClass -> true
  | _ -> false
)
  | C_DeclTag_DeclTagInstance -> (match sy with
  | C_DeclTag_DeclTagInstance -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) sx) sy) then false else true))))

# 171 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagData, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagAxiom, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagExtern, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagSig, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagFun, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagRecord, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagClass, (B_dData_dList.C_List__x58__x58_ (C_DeclTag_DeclTagInstance, B_dData_dList.C_List_Nil))))))))))))))))))

# 185 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_ExportItemTag_ExportItemTagBare -> (match sy with
  | C_ExportItemTag_ExportItemTagBare -> true
  | _ -> false
)
  | C_ExportItemTag_ExportItemTagTypeAll -> (match sy with
  | C_ExportItemTag_ExportItemTagTypeAll -> true
  | _ -> false
)
  | C_ExportItemTag_ExportItemTagTypeSome -> (match sy with
  | C_ExportItemTag_ExportItemTagTypeSome -> true
  | _ -> false
)
  | C_ExportItemTag_ExportItemTagModule -> (match sy with
  | C_ExportItemTag_ExportItemTagModule -> true
  | _ -> false
)
  | C_ExportItemTag_ExportItemTagNamespace -> (match sy with
  | C_ExportItemTag_ExportItemTagNamespace -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag) sx) sy) then false else true))))

# 185 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_ExportItemTag_ExportItemTagBare, (B_dData_dList.C_List__x58__x58_ (C_ExportItemTag_ExportItemTagTypeAll, (B_dData_dList.C_List__x58__x58_ (C_ExportItemTag_ExportItemTagTypeSome, (B_dData_dList.C_List__x58__x58_ (C_ExportItemTag_ExportItemTagModule, (B_dData_dList.C_List__x58__x58_ (C_ExportItemTag_ExportItemTagNamespace, B_dData_dList.C_List_Nil))))))))))))

# 196 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_ExportMembersTag_ExportMembersTagNone -> (match sy with
  | C_ExportMembersTag_ExportMembersTagNone -> true
  | _ -> false
)
  | C_ExportMembersTag_ExportMembersTagAll -> (match sy with
  | C_ExportMembersTag_ExportMembersTagAll -> true
  | _ -> false
)
  | C_ExportMembersTag_ExportMembersTagOnly -> (match sy with
  | C_ExportMembersTag_ExportMembersTagOnly -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag) sx) sy) then false else true))))

# 196 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_ExportMembersTag_ExportMembersTagNone, (B_dData_dList.C_List__x58__x58_ (C_ExportMembersTag_ExportMembersTagAll, (B_dData_dList.C_List__x58__x58_ (C_ExportMembersTag_ExportMembersTagOnly, B_dData_dList.C_List_Nil))))))))

# 205 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportSpecTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_ExportSpecTag_ExportSpecTagValue -> (match sy with
  | C_ExportSpecTag_ExportSpecTagValue -> true
  | _ -> false
)
  | C_ExportSpecTag_ExportSpecTagType -> (match sy with
  | C_ExportSpecTag_ExportSpecTagType -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportSpecTag) sx) sy) then false else true))))

# 205 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportSpecTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_ExportSpecTag_ExportSpecTagValue, (B_dData_dList.C_List__x58__x58_ (C_ExportSpecTag_ExportSpecTagType, B_dData_dList.C_List_Nil))))))

# 213 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag = (B_dClass_dEq.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_OpacityTag_OpacityTagOpaque -> (match sy with
  | C_OpacityTag_OpacityTagOpaque -> true
  | _ -> false
)
  | C_OpacityTag_OpacityTagTransparent -> (match sy with
  | C_OpacityTag_OpacityTagTransparent -> true
  | _ -> false
)
  | C_OpacityTag_OpacityTagAbstract -> (match sy with
  | C_OpacityTag_OpacityTagAbstract -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((B_dClass_dEq.v__x61__x61_ v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag) sx) sy) then false else true))))

# 213 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((B_dData_dList.C_List__x58__x58_ (C_OpacityTag_OpacityTagOpaque, (B_dData_dList.C_List__x58__x58_ (C_OpacityTag_OpacityTagTransparent, (B_dData_dList.C_List__x58__x58_ (C_OpacityTag_OpacityTagAbstract, B_dData_dList.C_List_Nil))))))))

# 51 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_noSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 68 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_tagIndexGo = (fun _uctx0 mc0 mc1 (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) dtb__0) mc1) then mc2 else ((((v_tagIndexGo _uctx0) dtb__1) mc1) (mc2 + 1)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_tagIndexOf = (fun _uctx0 xs t -> ((((v_tagIndexGo _uctx0) xs) t) 0))

# 73 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_tagOfIndex = (fun mc0 (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (if (mc1 = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__2)) else ((v_tagOfIndex dtb__3) (mc1 - 1)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encTagAt = (fun _uctx0 xs t (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encTag (((v_tagIndexOf _uctx0) xs) t)) acc))

# 86 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_qtyTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag)

# 94 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_dataKindTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag)

# 102 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_dataStyleTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag)

# 110 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_interpPartTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag)

# 123 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_patTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag)

# 132 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_doStmtTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag)

# 140 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_bindingValueTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag)

# 148 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_bindSigTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag)

# 169 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_exprTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag)

# 183 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_declTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag)

# 194 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_exportItemTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag)

# 203 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_exportMembersTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag)

# 211 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_exportSpecTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportSpecTag)

# 220 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_opacityTags = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag)

# 227 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encQty = (fun (mc0 : Frontend_dAst.t_Qty) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Qty_Q1 -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag) v_qtyTags) C_QtyTag_QtyTagOne) mc1)
  | Frontend_dAst.C_Qty_Q0 -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_QtyTag) v_qtyTags) C_QtyTag_QtyTagZero) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 232 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encDataKind = (fun (mc0 : Frontend_dAst.t_DataKind) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_DataKind_DataNewtype -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag) v_dataKindTags) C_DataKindTag_DataKindTagNewtype) mc1)
  | Frontend_dAst.C_DataKind_DataPlain -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataKindTag) v_dataKindTags) C_DataKindTag_DataKindTagPlain) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encDataStyle = (fun (mc0 : Frontend_dAst.t_DataStyle) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_DataStyle_DataCompact -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag) v_dataStyleTags) C_DataStyleTag_DataStyleTagCompact) mc1)
  | Frontend_dAst.C_DataStyle_DataFull -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DataStyleTag) v_dataStyleTags) C_DataStyleTag_DataStyleTagFull) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encMaybeQty = (fun (mc0 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (B_dData_dList.C_List__x58__x58_ ("1", ((v_encQty dtb__4) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", mc1))
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encStrListGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> ((Base_dEncoding.v_encStr dtb__5) ((v_encStrListGo dtb__6) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 257 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encStrList = (fun (xs : string B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encStrListGo xs) acc))))

# 275 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encPatList = (fun (xs : Frontend_dAst.t_Pat B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encPatListGo xs) acc))))
# 279 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPatListGo = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> ((v_encPat dtb__7) ((v_encPatListGo dtb__8) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 353 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrPatList = (fun (xs : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encStrPatListGo xs) acc))))
# 357 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrPatListGo = (fun (mc0 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__9, dtb__10) -> (match dtb__9 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__11; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__12 } -> ((Base_dEncoding.v_encStr dtb__11) ((v_encPat dtb__12) ((v_encStrPatListGo dtb__10) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 412 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPat = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Pat_PRecord (dtb__13, dtb__14, dtb__15) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagRecord) ((Base_dEncoding.v_encStr dtb__13) ((v_encStrPatList dtb__14) mc1)))
  | Frontend_dAst.C_Pat_PStr (dtb__16, dtb__17) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagStr) ((Base_dEncoding.v_encStr dtb__16) mc1))
  | Frontend_dAst.C_Pat_PInt (dtb__18, dtb__19) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagInt) ((Base_dEncoding.v_encInt dtb__18) mc1))
  | Frontend_dAst.C_Pat_PCon (dtb__20, dtb__21, dtb__22) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagCon) ((Base_dEncoding.v_encStr dtb__20) ((v_encPatList dtb__21) mc1)))
  | Frontend_dAst.C_Pat_PWild (dtb__23) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagWild) mc1)
  | Frontend_dAst.C_Pat_PAs (dtb__24, dtb__25, dtb__26) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagAs) ((Base_dEncoding.v_encStr dtb__24) ((v_encPat dtb__25) mc1)))
  | Frontend_dAst.C_Pat_PVar (dtb__27, dtb__28) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_PatTag) v_patTags) C_PatTag_PatTagVar) ((Base_dEncoding.v_encStr dtb__27) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encExprList = (fun (xs : Frontend_dAst.t_Expr B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encExprListGo xs) acc))))
# 270 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encExprListGo = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> ((v_encExpr dtb__29) ((v_encExprListGo dtb__30) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 284 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPatExprList = (fun (xs : Frontend_dAst.t_Binding B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encPatExprListGo xs) acc))))
# 288 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPatExprListGo = (fun (mc0 : Frontend_dAst.t_Binding B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((v_encPat (dtb__31).Frontend_dAst.f_Binding_bindPat) ((v_encBindingSig dtb__31) ((v_encBindingValue (dtb__31).Frontend_dAst.f_Binding_bindValue) ((v_encPatExprListGo dtb__32) mc1))))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 294 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encBindingSig = (fun (b : Frontend_dAst.t_Binding) (acc : string B_dData_dList.t_List) -> (match (b).Frontend_dAst.f_Binding_bindSig with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag) v_bindSigTags) C_BindSigTag_BindSigTagNone) acc)
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindSigTag) v_bindSigTags) C_BindSigTag_BindSigTagSome) ((v_encExprList (dtb__33).Frontend_dAst.f_BindingSig_sigCtx) ((v_encExpr (dtb__33).Frontend_dAst.f_BindingSig_sigType) acc)))
  | _ -> failwith "DT: impossible branch"
))
# 302 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encBindingValue = (fun (mc0 : Frontend_dAst.t_BindingValue) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__34) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag) v_bindingValueTags) C_BindingValueTag_BindingValueTagClauses) ((v_encClauses dtb__34) mc1))
  | Frontend_dAst.C_BindingValue_BVal (dtb__35) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_BindingValueTag) v_bindingValueTags) C_BindingValueTag_BindingValueTagVal) ((v_encExpr dtb__35) mc1))
  | _ -> failwith "DT: impossible branch"
))
# 308 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encAltList = (fun (xs : Frontend_dAst.t_Alt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encAltListGo xs) acc))))
# 311 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encAltListGo = (fun (mc0 : Frontend_dAst.t_Alt B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__36, dtb__37) -> ((v_encPat (dtb__36).Frontend_dAst.f_Alt_altPat) ((v_encExpr (dtb__36).Frontend_dAst.f_Alt_altBody) ((v_encAltListGo dtb__37) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 316 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encClauses = (fun (xs : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encClausesGo xs) acc))))
# 320 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encClausesGo = (fun (mc0 : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> ((v_encPatList (dtb__38).Frontend_dAst.f_LocalClause_lcPats) ((v_encExpr (dtb__38).Frontend_dAst.f_LocalClause_lcBody) ((v_encClausesGo dtb__39) mc1)))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 326 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStmtList = (fun (xs : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encStmtListGo xs) acc))))
# 330 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStmtListGo = (fun (mc0 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> ((v_encDoStmt dtb__40) ((v_encStmtListGo dtb__41) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 335 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPartList = (fun (xs : Frontend_dAst.t_InterpPart B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encPartListGo xs) acc))))
# 339 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encPartListGo = (fun (mc0 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> ((v_encInterpPart dtb__42) ((v_encPartListGo dtb__43) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 344 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrExprList = (fun (xs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encStrExprListGo xs) acc))))
# 348 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encStrExprListGo = (fun (mc0 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (match dtb__44 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__47 } -> ((Base_dEncoding.v_encStr dtb__46) ((v_encExpr dtb__47) ((v_encStrExprListGo dtb__45) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 407 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encInterpPart = (fun (mc0 : Frontend_dAst.t_InterpPart) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__48) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag) v_interpPartTags) C_InterpPartTag_InterpPartTagHole) ((v_encExpr dtb__48) mc1))
  | Frontend_dAst.C_InterpPart_IPText (dtb__49) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_InterpPartTag) v_interpPartTags) C_InterpPartTag_InterpPartTagText) ((Base_dEncoding.v_encStr dtb__49) mc1))
  | _ -> failwith "DT: impossible branch"
))
# 423 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encDoStmt = (fun (mc0 : Frontend_dAst.t_DoStmt) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_DoStmt_DLet (dtb__50, dtb__51) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag) v_doStmtTags) C_DoStmtTag_DoStmtTagLet) ((v_encPatExprList dtb__50) mc1))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__52, dtb__53) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag) v_doStmtTags) C_DoStmtTag_DoStmtTagExpr) ((v_encExpr dtb__52) mc1))
  | Frontend_dAst.C_DoStmt_DBind (dtb__54, dtb__55, dtb__56) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DoStmtTag) v_doStmtTags) C_DoStmtTag_DoStmtTagBind) ((v_encPat dtb__54) ((v_encExpr dtb__55) mc1)))
  | _ -> failwith "DT: impossible branch"
))
# 429 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encExpr = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Expr_EFloat (dtb__57, dtb__58) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagFloat) ((Base_dEncoding.v_encStr dtb__57) mc1))
  | Frontend_dAst.C_Expr_EInterp (dtb__59, dtb__60) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagInterp) ((v_encPartList dtb__59) mc1))
  | Frontend_dAst.C_Expr_EDo (dtb__61, dtb__62) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagDo) ((v_encStmtList dtb__61) mc1))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__63, dtb__64, dtb__65) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagRecUpdate) ((v_encExpr dtb__63) ((v_encStrExprList dtb__64) mc1)))
  | Frontend_dAst.C_Expr_ERecord (dtb__66, dtb__67, dtb__68) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagRecord) ((Base_dEncoding.v_encStr dtb__66) ((v_encStrExprList dtb__67) mc1)))
  | Frontend_dAst.C_Expr_EField (dtb__69, dtb__70, dtb__71) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagField) ((v_encExpr dtb__69) ((Base_dEncoding.v_encStr dtb__70) mc1)))
  | Frontend_dAst.C_Expr_EIf (dtb__72, dtb__73, dtb__74, dtb__75) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagIf) ((v_encExpr dtb__72) ((v_encExpr dtb__73) ((v_encExpr dtb__74) mc1))))
  | Frontend_dAst.C_Expr_ECase (dtb__76, dtb__77, dtb__78) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagCase) ((v_encExpr dtb__76) ((v_encAltList dtb__77) mc1)))
  | Frontend_dAst.C_Expr_ELet (dtb__79, dtb__80, dtb__81, dtb__82) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagLet) ((v_encPatExprList dtb__79) ((v_encExpr dtb__80) ((Base_dEncoding.v_encBool dtb__81) mc1))))
  | Frontend_dAst.C_Expr_EPi (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87, dtb__88) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagPi) ((Base_dEncoding.v_encStr dtb__83) ((Base_dEncoding.v_encBool dtb__84) ((v_encMaybeQty dtb__85) ((v_encExpr dtb__86) ((v_encExpr dtb__87) mc1))))))
  | Frontend_dAst.C_Expr_EApp (dtb__89, dtb__90, dtb__91) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagApp) ((v_encExpr dtb__89) ((v_encExprList dtb__90) mc1)))
  | Frontend_dAst.C_Expr_ELam (dtb__92, dtb__93, dtb__94) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagLam) ((v_encStrList ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__92)) ((v_encExpr dtb__93) mc1)))
  | Frontend_dAst.C_Expr_EStr (dtb__95, dtb__96) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagStr) ((Base_dEncoding.v_encStr dtb__95) mc1))
  | Frontend_dAst.C_Expr_EInt (dtb__97, dtb__98) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagInt) ((Base_dEncoding.v_encInt dtb__97) mc1))
  | Frontend_dAst.C_Expr_EVar (dtb__99, dtb__100) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExprTag) v_exprTags) C_ExprTag_ExprTagVar) ((Base_dEncoding.v_encStr dtb__99) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encMaybeExpr = (fun (mc0 : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__101) -> (B_dData_dList.C_List__x58__x58_ ("1", ((v_encExpr dtb__101) mc1)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dList.C_List__x58__x58_ ("0", mc1))
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encCtor = (fun (mc0 : Frontend_dAst.t_Ctor) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__102; Frontend_dAst.f_Ctor_ctorType = dtb__103; Frontend_dAst.f_Ctor_ctorArity = dtb__104; Frontend_dAst.f_Ctor_ctorRef = dtb__105 } -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__102) ((v_encExpr dtb__103) ((Base_dEncoding.v_encInt dtb__104) mc1))))
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encCtorListGo = (fun (mc0 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> ((v_encCtor dtb__106) ((v_encCtorListGo dtb__107) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encCtorList = (fun (xs : Frontend_dAst.t_Ctor B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encCtorListGo xs) acc))))

# 462 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encField = (fun (mc0 : Frontend_dAst.t_Field) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_Field_fieldName = dtb__108; Frontend_dAst.f_Field_fieldType = dtb__109; Frontend_dAst.f_Field_fieldRef = dtb__110 } -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__108) ((v_encExpr dtb__109) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 375 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encFieldListGo = (fun (mc0 : Frontend_dAst.t_Field B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> ((v_encField dtb__111) ((v_encFieldListGo dtb__112) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encFieldList = (fun (xs : Frontend_dAst.t_Field B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encFieldListGo xs) acc))))

# 466 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassParam = (fun (mc0 : Frontend_dAst.t_ClassParam) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_ClassParam_classParamName = dtb__113; Frontend_dAst.f_ClassParam_classParamKind = dtb__114 } -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__113) ((v_encMaybeExpr dtb__114) mc1)))
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encClassParamListGo = (fun (mc0 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> ((v_encClassParam dtb__115) ((v_encClassParamListGo dtb__116) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassParamList = (fun (xs : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encClassParamListGo xs) acc))))

# 470 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassMethod = (fun (mc0 : Frontend_dAst.t_ClassMethod) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__117; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__118; Frontend_dAst.f_ClassMethod_classMethodType = dtb__119; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__120 } -> ((Base_dEncoding.v_encTag 0) ((Base_dEncoding.v_encStr dtb__117) ((v_encExprList dtb__118) ((v_encExpr dtb__119) mc1))))
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encClassMethodListGo = (fun (mc0 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> ((v_encClassMethod dtb__121) ((v_encClassMethodListGo dtb__122) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encClassMethodList = (fun (xs : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encClassMethodListGo xs) acc))))

# 398 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_encDecls = (fun (xs : Frontend_dAst.t_Decl B_dData_dList.t_List) (acc : string B_dData_dList.t_List) -> (B_dData_dList.C_List__x58__x58_ ((String.concat "" ["["; (string_of_int (Base_dEncoding.v_lenOf xs)); ":"]), ((v_encDeclsGo xs) acc))))
# 402 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encDeclsGo = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> ((v_encDecl dtb__123) ((v_encDeclsGo dtb__124) mc1))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))
# 475 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_encDecl = (fun (mc0 : Frontend_dAst.t_Decl) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Decl_DInstance (dtb__125, dtb__126, dtb__127, dtb__128) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagInstance) ((v_encExprList dtb__125) ((v_encExpr dtb__126) ((v_encDecls dtb__127) mc1))))
  | Frontend_dAst.C_Decl_DClass (dtb__129, dtb__130, dtb__131, dtb__132, dtb__133) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagClass) ((Base_dEncoding.v_encStr dtb__129) ((v_encClassParamList dtb__130) ((v_encExprList dtb__131) ((v_encClassMethodList dtb__132) mc1)))))
  | Frontend_dAst.C_Decl_DRecord (dtb__134, dtb__135, dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagRecord) ((Base_dEncoding.v_encStr dtb__134) ((v_encStrList dtb__135) ((v_encFieldList dtb__136) ((v_encStrList dtb__137) ((Base_dEncoding.v_encBool dtb__138) ((Base_dEncoding.v_encBool dtb__139) mc1)))))))
  | Frontend_dAst.C_Decl_DFun (dtb__141, dtb__142, dtb__143, dtb__144) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagFun) ((Base_dEncoding.v_encStr dtb__141) ((v_encPatList dtb__142) ((v_encExpr dtb__143) mc1))))
  | Frontend_dAst.C_Decl_DSig (dtb__145, dtb__146, dtb__147, dtb__148) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagSig) ((Base_dEncoding.v_encStr dtb__145) ((v_encExprList dtb__146) ((v_encExpr dtb__147) mc1))))
  | Frontend_dAst.C_Decl_DExtern (dtb__149, dtb__150, dtb__151, dtb__152) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagExtern) ((Base_dEncoding.v_encStr dtb__149) ((Base_dEncoding.v_encStr dtb__150) ((v_encExpr dtb__151) mc1))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__153, dtb__154, dtb__155) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagAxiom) ((Base_dEncoding.v_encStr dtb__153) ((v_encExpr dtb__154) mc1)))
  | Frontend_dAst.C_Decl_DData (dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164, dtb__165) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_DeclTag) v_declTags) C_DeclTag_DeclTagData) ((Base_dEncoding.v_encStr dtb__156) ((v_encStrList dtb__157) ((v_encExpr dtb__158) ((v_encCtorList dtb__159) ((v_encStrList dtb__160) ((Base_dEncoding.v_encBool dtb__161) ((v_encDataKind dtb__162) ((v_encDataStyle dtb__163) ((Base_dEncoding.v_encBool dtb__164) mc1))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 505 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decQty = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_qtyTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (match dtb__166 with
  | C_QtyTag_QtyTagOne -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Qty_Q1; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_QtyTag_QtyTagZero -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Qty_Q0; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 519 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDataKind = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_dataKindTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (match dtb__167 with
  | C_DataKindTag_DataKindTagNewtype -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataKind_DataNewtype; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_DataKindTag_DataKindTagPlain -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataKind_DataPlain; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 533 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDataStyle = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_dataStyleTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (match dtb__168 with
  | C_DataStyleTag_DataStyleTagCompact -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataStyle_DataCompact; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_DataStyleTag_DataStyleTagFull -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_DataStyle_DataFull; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 825 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decListDigitsGo = (fun (fuel : int) (acc : int) (s : string) (i : int) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (i >= (String.length s)) then B_dData_dMaybe.C_Maybe_Nothing else (let b = (let b = s in let k = i in if k < 0 || k >= String.length b then -1 else Char.code (String.unsafe_get b k)) in (if (b = 58) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = acc; B_dData_dTuple.f_Tuple2_t2_u1 = { Base_dEncoding.f_Cur_curS = s; Base_dEncoding.f_Cur_curI = (i + 1) } })) else (if (if (b >= 48) then (b <= 57) else false) then ((((v_decListDigitsGo (fuel - 1)) ((acc * 10) + (b - 48))) s) (i + 1)) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 821 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decListDigits = (fun (fuel : int) (acc : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((((v_decListDigitsGo fuel) acc) (c).Base_dEncoding.f_Cur_curS) (c).Base_dEncoding.f_Cur_curI)))

# 808 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decListHead = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Base_dEncoding.v_curChar c) = 91) then (((v_decListDigits (fuel - 1)) 0) (Base_dEncoding.v_curSkip c)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 561 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decPat = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_patTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> (match dtb__169 with
  | C_PatTag_PatTagRecord -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decStrPat) (fuel - 1)) b2)) (fun (v2 : (string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_PatTag_PatTagStr -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_PatTag_PatTagInt -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b1)) (fun (v1 : int) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_PatTag_PatTagCon -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decPatList (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Pat B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_PatTag_PatTagWild -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild ((Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_PatTag_PatTagAs -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decPat (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Pat) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_PatTag_PatTagVar -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))
# 794 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decStrPat = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__170) -> (match dtb__170 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (let nd_uscrut9 = ((v_decPat (fuel - 1)) dtb__172) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__173) -> (match dtb__173 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__174 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__175 }))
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
# 864 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decPatList = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decListHead fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (match dtb__176 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__177; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__178 } -> ((((v_decPatListItems (fuel - 1)) dtb__177) dtb__178) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 874 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decPatListItems = (fun (fuel : int) (n : int) (bytes : Base_dEncoding.t_Cur) (acc : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = bytes })) else (let nd_uscrut4 = ((v_decPat (fuel - 1)) bytes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (match dtb__179 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__180; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__181 } -> ((((v_decPatListItems (fuel - 1)) (n - 1)) dtb__181) (B_dData_dList.C_List__x58__x58_ (dtb__180, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 547 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decInterpPart = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_interpPartTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__182) -> (match dtb__182 with
  | C_InterpPartTag_InterpPartTagHole -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_InterpPart_IPHole (v1)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_InterpPartTag_InterpPartTagText -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_InterpPart_IPText (v1)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))
# 580 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decDoStmt = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_doStmtTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (match dtb__183 with
  | C_DoStmtTag_DoStmtTagLet -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decBinding) (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Binding B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DLet (v1, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_DoStmtTag_DoStmtTagExpr -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DExpr (v1, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_DoStmtTag_DoStmtTagBind -> ((Base_dEncoding.v_thenPair ((v_decPat (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Pat) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_DoStmt_DBind (v1, v2, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))
# 595 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decExpr = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_exprTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (match dtb__184 with
  | C_ExprTag_ExprTagFloat -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EFloat (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExprTag_ExprTagInterp -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decInterpPart) (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInterp (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExprTag_ExprTagDo -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decDoStmt) (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EDo (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExprTag_ExprTagRecUpdate -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decStrExpr) (fuel - 1)) b2)) (fun (v2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecUpdate (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExprTag_ExprTagRecord -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decStrExpr) (fuel - 1)) b2)) (fun (v2 : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ERecord (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExprTag_ExprTagField -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b2)) (fun (v2 : string) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EField (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExprTag_ExprTagIf -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Expr) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EIf (v1, v2, v3, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))
  | C_ExprTag_ExprTagCase -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decAlt) (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Alt B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ECase (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExprTag_ExprTagLet -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decBinding) (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Binding B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b3)) (fun (v3 : bool) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELet (v1, v2, v3, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))
  | C_ExprTag_ExprTagPi -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b2)) (fun (v2 : bool) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe v_decQty) (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b4)) (fun (v4 : Frontend_dAst.t_Expr) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b5)) (fun (v5 : Frontend_dAst.t_Expr) (b6 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EPi (v1, v2, v3, v4, v5, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b6 }))))))))))))
  | C_ExprTag_ExprTagApp -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExprList (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EApp (v1, v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExprTag_ExprTagLam -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b1)) (fun (v1 : string B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_ELam (((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = v_noSpan })) v1), v2, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExprTag_ExprTagStr -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EStr (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExprTag_ExprTagInt -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b1)) (fun (v1 : int) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EInt (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExprTag_ExprTagVar -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Expr_EVar (v1, (Frontend_dAst.v_detachedNodeRef v_noSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))
# 724 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decBinding = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decPat (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__185) -> (match dtb__185 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__186; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__187 } -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) dtb__187)) (fun (tag : int) (b2 : Base_dEncoding.t_Cur) -> (let nd_uscrut11 = ((v_tagOfIndex v_bindSigTags) tag) in (match nd_uscrut11 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__188) -> (match dtb__188 with
  | C_BindSigTag_BindSigTagSome -> ((Base_dEncoding.v_thenPair ((v_decExprList (fuel - 1)) b2)) (fun (ctx : Frontend_dAst.t_Expr B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b3)) (fun (ty : Frontend_dAst.t_Expr) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decBindingValue (fuel - 1)) b4)) (fun (v : Frontend_dAst.t_BindingValue) (b5 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = dtb__186; Frontend_dAst.f_Binding_bindValue = v; Frontend_dAst.f_Binding_bindSig = (B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigCtx = ctx; Frontend_dAst.f_BindingSig_sigType = ty; Frontend_dAst.f_BindingSig_sigRef = Frontend_dAst.v_noNodeRef })); Frontend_dAst.f_Binding_bindRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b5 }))))))))
  | C_BindSigTag_BindSigTagNone -> ((Base_dEncoding.v_thenPair ((v_decBindingValue (fuel - 1)) b2)) (fun (v : Frontend_dAst.t_BindingValue) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Binding_bindPat = dtb__186; Frontend_dAst.f_Binding_bindValue = v; Frontend_dAst.f_Binding_bindSig = B_dData_dMaybe.C_Maybe_Nothing; Frontend_dAst.f_Binding_bindRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 741 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decBindingValue = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_bindingValueTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (match dtb__189 with
  | C_BindingValueTag_BindingValueTagClauses -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decClause) (fuel - 1)) b1)) (fun (clauses : Frontend_dAst.t_LocalClause B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_BindingValue_BClauses (clauses)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_BindingValueTag_BindingValueTagVal -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b1)) (fun (e : Frontend_dAst.t_Expr) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_BindingValue_BVal (e)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))
# 755 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decAlt = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decPat (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (match dtb__190 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__191; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__192 } -> (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__192) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__193) -> (match dtb__193 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__194; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Alt_altPat = dtb__191; Frontend_dAst.f_Alt_altBody = dtb__194; Frontend_dAst.f_Alt_altRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__195 }))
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
# 768 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decClause = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decPatList (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> (match dtb__196 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__197; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__198 } -> (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__198) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> (match dtb__199 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_LocalClause_lcPats = dtb__197; Frontend_dAst.f_LocalClause_lcBody = dtb__200; Frontend_dAst.f_LocalClause_lcRef = Frontend_dAst.v_noNodeRef; Frontend_dAst.f_LocalClause_lcHead = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 }))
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
# 781 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decStrExpr = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decStr (fuel - 1)) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> (match dtb__202 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__203; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__204 } -> (let nd_uscrut9 = ((v_decExpr (fuel - 1)) dtb__204) in (match nd_uscrut9 with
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
# 842 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decExprList = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decListHead fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> (match dtb__208 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 } -> ((((v_decExprListItems (fuel - 1)) dtb__209) dtb__210) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 852 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decExprListItems = (fun (fuel : int) (n : int) (bytes : Base_dEncoding.t_Cur) (acc : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = bytes })) else (let nd_uscrut4 = ((v_decExpr (fuel - 1)) bytes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__212; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__213 } -> ((((v_decExprListItems (fuel - 1)) (n - 1)) dtb__213) (B_dData_dList.C_List__x58__x58_ (dtb__212, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 622 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decCtor = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__214) -> (match dtb__214 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__215; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__216 } -> (if (dtb__215 = 0) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__216) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__217) -> (match dtb__217 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__218; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__219) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__220) -> (match dtb__220 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__221; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__222 } -> (let nd_uscrut23 = ((Base_dEncoding.v_decInt (fuel - 1)) dtb__222) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__223) -> (match dtb__223 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__224; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__225 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Ctor_ctorName = dtb__218; Frontend_dAst.f_Ctor_ctorType = dtb__221; Frontend_dAst.f_Ctor_ctorArity = dtb__224; Frontend_dAst.f_Ctor_ctorRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__225 }))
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

# 644 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decField = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__226) -> (match dtb__226 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__227; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__228 } -> (if (dtb__227 = 0) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__228) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__229) -> (match dtb__229 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__230; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__231 } -> (let nd_uscrut16 = ((v_decExpr (fuel - 1)) dtb__231) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__232) -> (match dtb__232 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Field_fieldName = dtb__230; Frontend_dAst.f_Field_fieldType = dtb__233; Frontend_dAst.f_Field_fieldRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 }))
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

# 663 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassParam = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__235) -> (match dtb__235 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__236; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__237 } -> (if (dtb__236 = 0) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__237) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__238) -> (match dtb__238 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__239; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__240 } -> (let nd_uscrut16 = (((Base_dEncoding.v_decMaybe v_decExpr) (fuel - 1)) dtb__240) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (match dtb__241 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__242; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__243 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassParam_classParamName = dtb__239; Frontend_dAst.f_ClassParam_classParamKind = dtb__242 }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__243 }))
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

# 682 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassMethod = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((Base_dEncoding.v_decTag fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__245; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__246 } -> (if (dtb__245 = 0) then (let nd_uscrut9 = ((Base_dEncoding.v_decStr (fuel - 1)) dtb__246) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__247) -> (match dtb__247 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__248; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__249 } -> (let nd_uscrut16 = ((v_decExprList (fuel - 1)) dtb__249) in (match nd_uscrut16 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__250) -> (match dtb__250 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__251; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__252 } -> (let nd_uscrut23 = ((v_decExpr (fuel - 1)) dtb__252) in (match nd_uscrut23 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (match dtb__253 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__254; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ClassMethod_classMethodName = dtb__248; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__251; Frontend_dAst.f_ClassMethod_classMethodType = dtb__254; Frontend_dAst.f_ClassMethod_classMethodRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 }))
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

# 704 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let rec v_decDecl = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) bytes)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_declTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (match dtb__256 with
  | C_DeclTag_DeclTagInstance -> ((Base_dEncoding.v_thenPair ((v_decExprList (fuel - 1)) b1)) (fun (v1 : Frontend_dAst.t_Expr B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decDecls (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Decl B_dData_dList.t_List) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DInstance (v1, v2, v3, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))
  | C_DeclTag_DeclTagClass -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decClassParam) (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_ClassParam B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExprList (fuel - 1)) b3)) (fun (vsup : Frontend_dAst.t_Expr B_dData_dList.t_List) (bsup : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decClassMethod) (fuel - 1)) bsup)) (fun (v3 : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DClass (v1, v2, vsup, v3, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))))
  | C_DeclTag_DeclTagRecord -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b2)) (fun (v2 : string B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decField) (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Field B_dData_dList.t_List) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b4)) (fun (v4 : string B_dData_dList.t_List) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b5)) (fun (v5 : bool) (b6 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b6)) (fun (v6 : bool) (b7 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DRecord (v1, v2, v3, v4, v5, v6, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b7 }))))))))))))))
  | C_DeclTag_DeclTagFun -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decPatList (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Pat B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Expr) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DFun (v1, v2, v3, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))
  | C_DeclTag_DeclTagSig -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExprList (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Expr) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DSig (v1, v2, v3, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))
  | C_DeclTag_DeclTagExtern -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b2)) (fun (v2 : string) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Expr) (b4 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DExtern (v1, v2, v3, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b4 }))))))))
  | C_DeclTag_DeclTagAxiom -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (v2 : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DAxiom (v1, v2, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_DeclTag_DeclTagData -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (v1 : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b2)) (fun (v2 : string B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b3)) (fun (v3 : Frontend_dAst.t_Expr) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decCtor) (fuel - 1)) b4)) (fun (v4 : Frontend_dAst.t_Ctor B_dData_dList.t_List) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b5)) (fun (v5 : string B_dData_dList.t_List) (b6 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b6)) (fun (v6 : bool) (b7 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decDataKind (fuel - 1)) b7)) (fun (v7 : Frontend_dAst.t_DataKind) (b8 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decDataStyle (fuel - 1)) b8)) (fun (v8 : Frontend_dAst.t_DataStyle) (b9 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b9)) (fun (v9 : bool) (b10 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Decl_DData (v1, v2, v3, v4, v5, v6, v7, v8, v9, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b10 }))))))))))))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))
# 886 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decDecls = (fun (fuel : int) (bytes : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut2 = ((v_decListHead fuel) bytes) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (match dtb__257 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__258; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__259 } -> ((((v_decDeclsItems (fuel - 1)) dtb__258) dtb__259) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))
# 896 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
and v_decDeclsItems = (fun (fuel : int) (n : int) (bytes : Base_dEncoding.t_Cur) (acc : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (n <= 0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple2_t2_u1 = bytes })) else (let nd_uscrut4 = ((v_decDecl (fuel - 1)) bytes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (match dtb__260 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__261; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__262 } -> ((((v_decDeclsItems (fuel - 1)) (n - 1)) dtb__262) (B_dData_dList.C_List__x58__x58_ (dtb__261, acc)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))))

# 908 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decPatComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decPat (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__263) -> (match dtb__263 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__264; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__265 } -> (if (Base_dEncoding.v_curAtEnd dtb__265) then (B_dData_dMaybe.C_Maybe_Just (dtb__264)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 915 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExprComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decExpr (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__266) -> (match dtb__266 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 } -> (if (Base_dEncoding.v_curAtEnd dtb__268) then (B_dData_dMaybe.C_Maybe_Just (dtb__267)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 922 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDeclComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decDecl (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (match dtb__269 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__270; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__271 } -> (if (Base_dEncoding.v_curAtEnd dtb__271) then (B_dData_dMaybe.C_Maybe_Just (dtb__270)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 929 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decQtyComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decQty (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__272) -> (match dtb__272 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__273; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__274 } -> (if (Base_dEncoding.v_curAtEnd dtb__274) then (B_dData_dMaybe.C_Maybe_Just (dtb__273)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 936 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decInterpPartComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decInterpPart (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (match dtb__275 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__276; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__277 } -> (if (Base_dEncoding.v_curAtEnd dtb__277) then (B_dData_dMaybe.C_Maybe_Just (dtb__276)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 943 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDoStmtComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decDoStmt (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (match dtb__278 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__280 } -> (if (Base_dEncoding.v_curAtEnd dtb__280) then (B_dData_dMaybe.C_Maybe_Just (dtb__279)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 950 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decCtorComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decCtor (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (match dtb__281 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__282; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__283 } -> (if (Base_dEncoding.v_curAtEnd dtb__283) then (B_dData_dMaybe.C_Maybe_Just (dtb__282)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 957 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decFieldComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decField (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> (match dtb__284 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__285; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__286 } -> (if (Base_dEncoding.v_curAtEnd dtb__286) then (B_dData_dMaybe.C_Maybe_Just (dtb__285)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 964 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassParamComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decClassParam (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> (match dtb__287 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__288; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__289 } -> (if (Base_dEncoding.v_curAtEnd dtb__289) then (B_dData_dMaybe.C_Maybe_Just (dtb__288)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 971 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decClassMethodComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decClassMethod (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (match dtb__290 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__291; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__292 } -> (if (Base_dEncoding.v_curAtEnd dtb__292) then (B_dData_dMaybe.C_Maybe_Just (dtb__291)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 978 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decDeclsComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decDecls (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (match dtb__293 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__294; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__295 } -> (if (Base_dEncoding.v_curAtEnd dtb__295) then (B_dData_dMaybe.C_Maybe_Just (dtb__294)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 992 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encExportItem = (fun (mc0 : Frontend_dAst.t_ExportItem) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_ExportItem_XNamespace (dtb__296, dtb__297, dtb__298) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag) v_exportItemTags) C_ExportItemTag_ExportItemTagNamespace) ((Base_dEncoding.v_encStr dtb__296) (((Base_dEncoding.v_encMaybe Base_dEncoding.v_encStr) dtb__297) mc1)))
  | Frontend_dAst.C_ExportItem_XModule (dtb__299, dtb__300) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag) v_exportItemTags) C_ExportItemTag_ExportItemTagModule) ((Base_dEncoding.v_encStr dtb__299) mc1))
  | Frontend_dAst.C_ExportItem_XTypeSome (dtb__301, dtb__302, dtb__303) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag) v_exportItemTags) C_ExportItemTag_ExportItemTagTypeSome) ((Base_dEncoding.v_encStr dtb__301) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) dtb__302) mc1)))
  | Frontend_dAst.C_ExportItem_XTypeAll (dtb__304, dtb__305) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag) v_exportItemTags) C_ExportItemTag_ExportItemTagTypeAll) ((Base_dEncoding.v_encStr dtb__304) mc1))
  | Frontend_dAst.C_ExportItem_XBare (dtb__306, dtb__307) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportItemTag) v_exportItemTags) C_ExportItemTag_ExportItemTagBare) ((Base_dEncoding.v_encStr dtb__306) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1001 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encExportMembers = (fun (mc0 : Frontend_dAst.t_ExportMembers) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_ExportMembers_EMOnly (dtb__308) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag) v_exportMembersTags) C_ExportMembersTag_ExportMembersTagOnly) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) dtb__308) mc1))
  | Frontend_dAst.C_ExportMembers_EMAll -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag) v_exportMembersTags) C_ExportMembersTag_ExportMembersTagAll) mc1)
  | Frontend_dAst.C_ExportMembers_EMNone -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportMembersTag) v_exportMembersTags) C_ExportMembersTag_ExportMembersTagNone) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1007 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encExportSpec = (fun (mc0 : Frontend_dAst.t_ExportSpec) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_ExportSpec_ESType (dtb__309, dtb__310, dtb__311) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportSpecTag) v_exportSpecTags) C_ExportSpecTag_ExportSpecTagType) ((Base_dEncoding.v_encStr dtb__309) ((v_encExportMembers dtb__310) mc1)))
  | Frontend_dAst.C_ExportSpec_ESValue (dtb__312, dtb__313) -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_ExportSpecTag) v_exportSpecTags) C_ExportSpecTag_ExportSpecTagValue) ((Base_dEncoding.v_encStr dtb__312) mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1012 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encOpacity = (fun (mc0 : Frontend_dAst.t_Opacity) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | Frontend_dAst.C_Opacity_OpacityAbstract -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag) v_opacityTags) C_OpacityTag_OpacityTagAbstract) mc1)
  | Frontend_dAst.C_Opacity_OpacityTransparent -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag) v_opacityTags) C_OpacityTag_OpacityTagTransparent) mc1)
  | Frontend_dAst.C_Opacity_OpacityOpaque -> ((((v_encTagAt v_Eq_u3a1097edcb32d251_uVuna_x36_46_x36_Compiler_x36_46_x36_Frontend_x36_46_x36_Canonical_x36_46_x36_Ast_x36_46_x36_OpacityTag) v_opacityTags) C_OpacityTag_OpacityTagOpaque) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 1017 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encOpacitySpec = (fun (o : Frontend_dAst.t_OpacitySpec) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (o).Frontend_dAst.f_OpacitySpec_opacityName) ((v_encOpacity (o).Frontend_dAst.f_OpacitySpec_opacityKind) acc)))

# 1021 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encModDecl = (fun (m : Frontend_dAst.t_ModDecl) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (m).Frontend_dAst.f_ModDecl_modDeclName) ((Base_dEncoding.v_encBool (m).Frontend_dAst.f_ModDecl_modDeclHasExportList) (((Base_dEncoding.v_encList v_encExportItem) (m).Frontend_dAst.f_ModDecl_modDeclExportItems) (((Base_dEncoding.v_encList v_encExportSpec) (m).Frontend_dAst.f_ModDecl_modDeclExports) (((Base_dEncoding.v_encList v_encExportItem) (m).Frontend_dAst.f_ModDecl_modDeclReexports) (((Base_dEncoding.v_encList v_encOpacitySpec) (m).Frontend_dAst.f_ModDecl_modDeclOpacity) acc)))))))

# 1039 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encImport = (fun (i : Frontend_dAst.t_Import) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (i).Frontend_dAst.f_Import_importName) ((Base_dEncoding.v_encBool (i).Frontend_dAst.f_Import_importIsQualified) (((Base_dEncoding.v_encMaybe Base_dEncoding.v_encStr) (i).Frontend_dAst.f_Import_importAlias) acc))))

# 1044 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encFixity = (fun (f : Frontend_dAst.t_FixityDecl) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (f).Frontend_dAst.f_FixityDecl_fixityOp) ((Base_dEncoding.v_encInt (f).Frontend_dAst.f_FixityDecl_fixityLevel) ((Base_dEncoding.v_encInt (f).Frontend_dAst.f_FixityDecl_fixityAssoc) acc))))

# 1048 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encMacroDecl = (fun (m : Frontend_dAst.t_MacroDecl) (acc : string B_dData_dList.t_List) -> ((Base_dEncoding.v_encStr (m).Frontend_dAst.f_MacroDecl_macroName) (((Base_dEncoding.v_encList Base_dEncoding.v_encStr) (m).Frontend_dAst.f_MacroDecl_macroParams) ((v_encExpr (m).Frontend_dAst.f_MacroDecl_macroBody) acc))))

# 1028 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_encSourceFile = (fun (f : Frontend_dAst.t_SourceFile) (acc : string B_dData_dList.t_List) -> (((Base_dEncoding.v_encMaybe v_encModDecl) (f).Frontend_dAst.f_SourceFile_sourceFileModDecl) (((Base_dEncoding.v_encList v_encImport) (f).Frontend_dAst.f_SourceFile_sourceFileImports) (((Base_dEncoding.v_encList v_encFixity) (f).Frontend_dAst.f_SourceFile_sourceFileFixities) (((Base_dEncoding.v_encList v_encMacroDecl) (f).Frontend_dAst.f_SourceFile_sourceFileMacros) (((Base_dEncoding.v_encList v_encDecl) (f).Frontend_dAst.f_SourceFile_sourceFileDecls) (((Base_dEncoding.v_encList v_encExportSpec) (f).Frontend_dAst.f_SourceFile_sourceFileExports) (((Base_dEncoding.v_encList v_encExportItem) (f).Frontend_dAst.f_SourceFile_sourceFileReexports) (((Base_dEncoding.v_encList v_encOpacitySpec) (f).Frontend_dAst.f_SourceFile_sourceFileOpacity) acc)))))))))

# 1052 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExportItem = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_exportItemTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__314) -> (match dtb__314 with
  | C_ExportItemTag_ExportItemTagNamespace -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe Base_dEncoding.v_decStr) (fuel - 1)) b2)) (fun (alias : string B_dData_dMaybe.t_Maybe) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XNamespace (n, alias, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExportItemTag_ExportItemTagModule -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XModule (n, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExportItemTag_ExportItemTagTypeSome -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b2)) (fun (ms : string B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XTypeSome (n, ms, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExportItemTag_ExportItemTagTypeAll -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XTypeAll (n, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExportItemTag_ExportItemTagBare -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportItem_XBare (n, Frontend_dAst.v_noNodeRef)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 1068 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExportMembers = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_exportMembersTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__315) -> (match dtb__315 with
  | C_ExportMembersTag_ExportMembersTagOnly -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b1)) (fun (ms : string B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportMembers_EMOnly (ms)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | C_ExportMembersTag_ExportMembersTagAll -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMAll; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_ExportMembersTag_ExportMembersTagNone -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_ExportMembers_EMNone; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 1082 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decExportSpec = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_exportSpecTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__316) -> (match dtb__316 with
  | C_ExportSpecTag_ExportSpecTagType -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExportMembers (fuel - 1)) b2)) (fun (ms : Frontend_dAst.t_ExportMembers) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportSpec_ESType (n, ms, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = b3 }))))))
  | C_ExportSpecTag_ExportSpecTagValue -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) b1)) (fun (n : string) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_ExportSpec_ESValue (n, v_noSpan)); B_dData_dTuple.f_Tuple2_t2_u1 = b2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 1095 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decOpacity = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decTag fuel) c)) (fun (tag : int) (b1 : Base_dEncoding.t_Cur) -> (let nd_uscrut4 = ((v_tagOfIndex v_opacityTags) tag) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__317) -> (match dtb__317 with
  | C_OpacityTag_OpacityTagAbstract -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Opacity_OpacityAbstract; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_OpacityTag_OpacityTagTransparent -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Opacity_OpacityTransparent; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | C_OpacityTag_OpacityTagOpaque -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dAst.C_Opacity_OpacityOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = b1 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))))

# 1109 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decOpacitySpec = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decOpacity (fuel - 1)) b1)) (fun (kind : Frontend_dAst.t_Opacity) (b2 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_OpacitySpec_opacityName = name; Frontend_dAst.f_OpacitySpec_opacityKind = kind; Frontend_dAst.f_OpacitySpec_opacitySpan = v_noSpan }; B_dData_dTuple.f_Tuple2_t2_u1 = b2 })))))))

# 1116 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decModDecl = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b1)) (fun (hasList : bool) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decExportItem) (fuel - 1)) b2)) (fun (items : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decExportSpec) (fuel - 1)) b3)) (fun (exports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decExportItem) (fuel - 1)) b4)) (fun (reexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decOpacitySpec) (fuel - 1)) b5)) (fun (opacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) (b6 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_ModDecl_modDeclName = name; Frontend_dAst.f_ModDecl_modDeclHasExportList = hasList; Frontend_dAst.f_ModDecl_modDeclExportItems = items; Frontend_dAst.f_ModDecl_modDeclExports = exports; Frontend_dAst.f_ModDecl_modDeclReexports = reexports; Frontend_dAst.f_ModDecl_modDeclOpacity = opacity; Frontend_dAst.f_ModDecl_modDeclRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b6 })))))))))))))))

# 1123 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decImport = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decBool (fuel - 1)) b1)) (fun (qual : bool) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe Base_dEncoding.v_decStr) (fuel - 1)) b2)) (fun (alias : string B_dData_dMaybe.t_Maybe) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_Import_importName = name; Frontend_dAst.f_Import_importIsQualified = qual; Frontend_dAst.f_Import_importAlias = alias; Frontend_dAst.f_Import_importRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 1130 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decFixity = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (op : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b1)) (fun (level : int) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decInt (fuel - 1)) b2)) (fun (assoc : int) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_FixityDecl_fixityOp = op; Frontend_dAst.f_FixityDecl_fixityLevel = level; Frontend_dAst.f_FixityDecl_fixityAssoc = assoc; Frontend_dAst.f_FixityDecl_fixityRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 1137 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decMacroDecl = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((Base_dEncoding.v_decStr (fuel - 1)) c)) (fun (name : string) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList Base_dEncoding.v_decStr) (fuel - 1)) b1)) (fun (params : string B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair ((v_decExpr (fuel - 1)) b2)) (fun (body : Frontend_dAst.t_Expr) (b3 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_MacroDecl_macroName = name; Frontend_dAst.f_MacroDecl_macroParams = params; Frontend_dAst.f_MacroDecl_macroBody = body; Frontend_dAst.f_MacroDecl_macroRef = Frontend_dAst.v_noNodeRef }; B_dData_dTuple.f_Tuple2_t2_u1 = b3 })))))))))

# 1150 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decSourceFileGo = (fun (fuel : int) (c : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decMaybe v_decModDecl) (fuel - 1)) c)) (fun (modDecl : Frontend_dAst.t_ModDecl B_dData_dMaybe.t_Maybe) (b1 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decImport) (fuel - 1)) b1)) (fun (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (b2 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decFixity) (fuel - 1)) b2)) (fun (fixities : Frontend_dAst.t_FixityDecl B_dData_dList.t_List) (b3 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decMacroDecl) (fuel - 1)) b3)) (fun (macros : Frontend_dAst.t_MacroDecl B_dData_dList.t_List) (b3b : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decDecl) (fuel - 1)) b3b)) (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (b4 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decExportSpec) (fuel - 1)) b4)) (fun (exports : Frontend_dAst.t_ExportSpec B_dData_dList.t_List) (b5 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decExportItem) (fuel - 1)) b5)) (fun (reexports : Frontend_dAst.t_ExportItem B_dData_dList.t_List) (b6 : Base_dEncoding.t_Cur) -> ((Base_dEncoding.v_thenPair (((Base_dEncoding.v_decList v_decOpacitySpec) (fuel - 1)) b6)) (fun (opacity : Frontend_dAst.t_OpacitySpec B_dData_dList.t_List) (b7 : Base_dEncoding.t_Cur) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = { Frontend_dAst.f_SourceFile_sourceFileModDecl = modDecl; Frontend_dAst.f_SourceFile_sourceFileImports = imports; Frontend_dAst.f_SourceFile_sourceFileFixities = fixities; Frontend_dAst.f_SourceFile_sourceFileMacros = macros; Frontend_dAst.f_SourceFile_sourceFileDecls = decls; Frontend_dAst.f_SourceFile_sourceFileExports = exports; Frontend_dAst.f_SourceFile_sourceFileReexports = reexports; Frontend_dAst.f_SourceFile_sourceFileOpacity = opacity }; B_dData_dTuple.f_Tuple2_t2_u1 = b7 })))))))))))))))))))

# 1144 "Vuna/Compiler/Frontend/Canonical/Ast.vuna"
let v_decSourceFileComplete = (fun (s : string) -> (let nd_uscrut1 = ((v_decSourceFileGo (String.length s)) (Base_dEncoding.v_curOf s)) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> (match dtb__318 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__319; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__320 } -> (if (Base_dEncoding.v_curAtEnd dtb__320) then (B_dData_dMaybe.C_Maybe_Just (dtb__319)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
