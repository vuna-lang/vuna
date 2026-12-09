open Vuna_runtime
type t_QualCtx = { f_QualCtx_qcUnit : string; f_QualCtx_qcDefs : (string, string) B_dContainer_dHashMap.t_HashMap; f_QualCtx_qcDatas : (string, string) B_dContainer_dHashMap.t_HashMap }

# 26 "Vuna/Target/Ocaml/Decl.vuna"
let v_ctorShortName = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 36 "Vuna/Target/Ocaml/Decl.vuna"
let v_isAsciiAlphaNum = (fun (c : int) -> (if (if (if (c >= 65) then (c <= 90) else false) then true else (if (c >= 97) then (c <= 122) else false)) then true else (if (c >= 48) then (c <= 57) else false)))

# 40 "Vuna/Target/Ocaml/Decl.vuna"
let v_sanitizeChar = (fun (mc0 : int) -> (if (mc0 = 46) then (Core.C_List__x58__x58_ (95, (Core.C_List__x58__x58_ (100, Core.C_List_Nil)))) else (if (mc0 = 95) then (Core.C_List__x58__x58_ (95, (Core.C_List__x58__x58_ (117, Core.C_List_Nil)))) else (if (mc0 = 39) then (Core.C_List__x58__x58_ (95, (Core.C_List__x58__x58_ (112, Core.C_List_Nil)))) else (if (mc0 = 35) then (Core.C_List__x58__x58_ (95, (Core.C_List__x58__x58_ (104, Core.C_List_Nil)))) else (if (v_isAsciiAlphaNum mc0) then (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil)) else (Core.dtp_unpack (String.concat "" ["_x"; (string_of_int mc0); "_"]))))))))

# 47 "Vuna/Target/Ocaml/Decl.vuna"
let v_sanitizeName = (fun (name : string) -> (Core.dtp_pack ((B_dData_dList.v_concatMap v_sanitizeChar) (Core.dtp_unpack name))))

# 50 "Vuna/Target/Ocaml/Decl.vuna"
let v_ocamlPad3 = (fun (s : string) -> (if ((String.length s) = 1) then ("00" ^ s) else (if ((String.length s) = 2) then ("0" ^ s) else s)))

# 53 "Vuna/Target/Ocaml/Decl.vuna"
let v_ocamlEscapeChar = (fun (mc0 : int) -> (if (mc0 = 34) then (Core.C_List__x58__x58_ (92, (Core.C_List__x58__x58_ (34, Core.C_List_Nil)))) else (if (mc0 = 92) then (Core.C_List__x58__x58_ (92, (Core.C_List__x58__x58_ (92, Core.C_List_Nil)))) else (if (mc0 = 10) then (Core.C_List__x58__x58_ (92, (Core.C_List__x58__x58_ (110, Core.C_List_Nil)))) else (if (mc0 = 9) then (Core.C_List__x58__x58_ (92, (Core.C_List__x58__x58_ (116, Core.C_List_Nil)))) else (if (mc0 = 13) then (Core.C_List__x58__x58_ (92, (Core.C_List__x58__x58_ (114, Core.C_List_Nil)))) else (if (if (mc0 >= 32) then (mc0 <= 126) else false) then (Core.C_List__x58__x58_ (mc0, Core.C_List_Nil)) else (Core.dtp_unpack ("\\" ^ (v_ocamlPad3 (string_of_int mc0)))))))))))

# 61 "Vuna/Target/Ocaml/Decl.vuna"
let v_ocamlString = (fun (s : string) -> (String.concat "" ["\""; (Core.dtp_pack ((B_dData_dList.v_concatMap v_ocamlEscapeChar) (Core.dtp_unpack s))); "\""]))

# 71 "Vuna/Target/Ocaml/Decl.vuna"
let v_localName = (fun (name : string) -> (B_dData_dTuple_dOps.v_secondOf (Base_dLoc.v_splitLastDot (Base_dLoc.v_splitOnDot name))))

# 74 "Vuna/Target/Ocaml/Decl.vuna"
let v_valueName = (fun (name : string) -> ("v_" ^ (v_sanitizeName (v_localName name))))

# 79 "Vuna/Target/Ocaml/Decl.vuna"
let v_boolText = (fun (mc0 : bool) -> (if mc0 then "true" else "false"))

# 84 "Vuna/Target/Ocaml/Decl.vuna"
let v_typeName = (fun (name : string) -> ("t_" ^ (v_sanitizeName (v_localName name))))

# 88 "Vuna/Target/Ocaml/Decl.vuna"
let v_ctorOcamlName = (fun (family : string) (ctor : string) -> (String.concat "" ["C_"; (v_sanitizeName (v_localName family)); "_"; (v_sanitizeName (v_ctorShortName ctor))]))

# 93 "Vuna/Target/Ocaml/Decl.vuna"
let v_recordFieldLabel = (fun (family : string) (field : string) -> (String.concat "" ["f_"; (v_sanitizeName (v_localName family)); "_"; (v_sanitizeName field)]))

# 115 "Vuna/Target/Ocaml/Decl.vuna"
let v_noQual = { f_QualCtx_qcUnit = ""; f_QualCtx_qcDefs = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil); f_QualCtx_qcDatas = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil) }

# 118 "Vuna/Target/Ocaml/Decl.vuna"
let v_unitTblOf = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 121 "Vuna/Target/Ocaml/Decl.vuna"
let v_unitOfTbl = (fun (tbl : (string, string) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Target/Ocaml/Decl.vuna"
let v_qualOf = (fun (unit : string) (defs : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (datas : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> { f_QualCtx_qcUnit = unit; f_QualCtx_qcDefs = (v_unitTblOf defs); f_QualCtx_qcDatas = (v_unitTblOf datas) })

# 131 "Vuna/Target/Ocaml/Decl.vuna"
let v_qualPrefix = (fun (qc : t_QualCtx) (owner : string) (text : string) -> (if (if (owner = "") then true else (owner = (qc).f_QualCtx_qcUnit)) then { B_dData_dTuple.f_Tuple2_t2_u0 = text; B_dData_dTuple.f_Tuple2_t2_u1 = "" } else { B_dData_dTuple.f_Tuple2_t2_u0 = (String.concat "" [owner; "."; text]); B_dData_dTuple.f_Tuple2_t2_u1 = owner }))

# 136 "Vuna/Target/Ocaml/Decl.vuna"
let v_qualValueText = (fun (qc : t_QualCtx) (name : string) -> (((v_qualPrefix qc) ((v_unitOfTbl (qc).f_QualCtx_qcDefs) name)) (v_valueName name)))

# 139 "Vuna/Target/Ocaml/Decl.vuna"
let v_qualCtorText = (fun (qc : t_QualCtx) (family : string) (ctor : string) -> (((v_qualPrefix qc) ((v_unitOfTbl (qc).f_QualCtx_qcDatas) family)) ((v_ctorOcamlName family) ctor)))

# 143 "Vuna/Target/Ocaml/Decl.vuna"
let v_qualTypeText = (fun (qc : t_QualCtx) (name : string) -> (((v_qualPrefix qc) ((v_unitOfTbl (qc).f_QualCtx_qcDatas) name)) (v_typeName name)))

# 149 "Vuna/Target/Ocaml/Decl.vuna"
let v_ocamlReservedWords = (Core.C_List__x58__x58_ ("and", (Core.C_List__x58__x58_ ("as", (Core.C_List__x58__x58_ ("assert", (Core.C_List__x58__x58_ ("asr", (Core.C_List__x58__x58_ ("begin", (Core.C_List__x58__x58_ ("class", (Core.C_List__x58__x58_ ("constraint", (Core.C_List__x58__x58_ ("do", (Core.C_List__x58__x58_ ("done", (Core.C_List__x58__x58_ ("downto", (Core.C_List__x58__x58_ ("else", (Core.C_List__x58__x58_ ("end", (Core.C_List__x58__x58_ ("exception", (Core.C_List__x58__x58_ ("external", (Core.C_List__x58__x58_ ("false", (Core.C_List__x58__x58_ ("for", (Core.C_List__x58__x58_ ("fun", (Core.C_List__x58__x58_ ("function", (Core.C_List__x58__x58_ ("functor", (Core.C_List__x58__x58_ ("if", (Core.C_List__x58__x58_ ("in", (Core.C_List__x58__x58_ ("include", (Core.C_List__x58__x58_ ("inherit", (Core.C_List__x58__x58_ ("initializer", (Core.C_List__x58__x58_ ("land", (Core.C_List__x58__x58_ ("lazy", (Core.C_List__x58__x58_ ("let", (Core.C_List__x58__x58_ ("lor", (Core.C_List__x58__x58_ ("lsl", (Core.C_List__x58__x58_ ("lsr", (Core.C_List__x58__x58_ ("lxor", (Core.C_List__x58__x58_ ("match", (Core.C_List__x58__x58_ ("method", (Core.C_List__x58__x58_ ("mod", (Core.C_List__x58__x58_ ("module", (Core.C_List__x58__x58_ ("mutable", (Core.C_List__x58__x58_ ("new", (Core.C_List__x58__x58_ ("nonrec", (Core.C_List__x58__x58_ ("object", (Core.C_List__x58__x58_ ("of", (Core.C_List__x58__x58_ ("open", (Core.C_List__x58__x58_ ("or", (Core.C_List__x58__x58_ ("private", (Core.C_List__x58__x58_ ("rec", (Core.C_List__x58__x58_ ("sig", (Core.C_List__x58__x58_ ("struct", (Core.C_List__x58__x58_ ("then", (Core.C_List__x58__x58_ ("to", (Core.C_List__x58__x58_ ("true", (Core.C_List__x58__x58_ ("try", (Core.C_List__x58__x58_ ("type", (Core.C_List__x58__x58_ ("val", (Core.C_List__x58__x58_ ("virtual", (Core.C_List__x58__x58_ ("when", (Core.C_List__x58__x58_ ("while", (Core.C_List__x58__x58_ ("with", Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 210 "Vuna/Target/Ocaml/Decl.vuna"
let v_ocamlBinderName = (fun (name : string) -> (let oc = (v_sanitizeName name) in (if ((B_dData_dList.v_memName oc) v_ocamlReservedWords) then (oc ^ "_") else oc)))

# 223 "Vuna/Target/Ocaml/Decl.vuna"
let v_irBinderText = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) -> (match mc0 with
  | { Vuna_dIr_dModel.f_IrBinder_irBinderId = dtb__1; Vuna_dIr_dModel.f_IrBinder_irBinderName = dtb__2; Vuna_dIr_dModel.f_IrBinder_irBinderErased = dtb__3; Vuna_dIr_dModel.f_IrBinder_irBinderTy = dtb__4 } -> (match dtb__2 with
  | Vuna_dIr_dModel.C_IrBName_IrBWild -> "_"
  | Vuna_dIr_dModel.C_IrBName_IrBNat (dtb__5) -> ("dtnat__" ^ (string_of_int dtb__5))
  | Vuna_dIr_dModel.C_IrBName_IrBArm (dtb__6) -> ("dtb__" ^ (string_of_int dtb__6))
  | Vuna_dIr_dModel.C_IrBName_IrBUser (dtb__7) -> (v_ocamlBinderName dtb__7)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Target/Ocaml/Decl.vuna"
let v_qualFamOf = (fun (qc : t_QualCtx) (fam : string) -> (B_dData_dTuple_dOps.v_firstOf ((v_qualTypeText qc) fam)))

# 236 "Vuna/Target/Ocaml/Decl.vuna"
let rec v_toOTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__8, dtb__9) -> (Vuna_dTarget_dOcaml_dModel.C_OTy_OTData (dtb__8, ((B_dData_dList.v_map v_toOTy) dtb__9)))
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__10, dtb__11) -> (Vuna_dTarget_dOcaml_dModel.C_OTy_OTFun ((v_toOTy dtb__10), (v_toOTy dtb__11)))
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__12) -> (Vuna_dTarget_dOcaml_dModel.C_OTy_OTRef ((v_toOTy dtb__12)))
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__13) -> (Vuna_dTarget_dOcaml_dModel.C_OTy_OTArray ((v_toOTy dtb__13)))
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> Vuna_dTarget_dOcaml_dModel.C_OTy_OTOpaque
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> Vuna_dTarget_dOcaml_dModel.C_OTy_OTOpaque
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> Vuna_dTarget_dOcaml_dModel.C_OTy_OTFloat
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> Vuna_dTarget_dOcaml_dModel.C_OTy_OTBool
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> Vuna_dTarget_dOcaml_dModel.C_OTy_OTStr
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> Vuna_dTarget_dOcaml_dModel.C_OTy_OTInt
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__14) -> (Vuna_dTarget_dOcaml_dModel.C_OTy_OTVar (dtb__14))
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Target/Ocaml/Decl.vuna"
let v_irTyText = (fun (qc : t_QualCtx) (ty : Vuna_dIr_dModel.t_IrTy) -> ((Vuna_dTarget_dOcaml_dRender.v_renderTy (v_qualFamOf qc)) (v_toOTy ty)))

# 265 "Vuna/Target/Ocaml/Decl.vuna"
let v_toOCtor = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__15; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__16 } -> { Vuna_dTarget_dOcaml_dModel.f_OCtor_ocName = ((v_ctorOcamlName mc0) dtb__15); Vuna_dTarget_dOcaml_dModel.f_OCtor_ocFields = ((B_dData_dList.v_map v_toOTy) dtb__16) }
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Target/Ocaml/Decl.vuna"
let[@tail_mod_cons] rec v_recordFieldsOf = (fun (mc0 : string) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__17, dtb__18) -> (match mc2 with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__19, dtb__20) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((v_recordFieldLabel mc0) (B_dData_dTuple_dOps.v_secondOf dtb__17)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_toOTy dtb__19) }, (((v_recordFieldsOf mc0) dtb__18) dtb__20)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Target/Ocaml/Decl.vuna"
let v_toODecl = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_IrTyDecl) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__21, dtb__22, dtb__23) -> (Vuna_dTarget_dOcaml_dModel.C_ODecl_ODAlias (dtb__22, (v_typeName dtb__21), (v_toOTy dtb__23)))
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__24, dtb__25, dtb__26, dtb__27) -> (Vuna_dTarget_dOcaml_dModel.C_ODecl_ODRecord (dtb__25, (v_typeName dtb__24), (((v_recordFieldsOf dtb__24) dtb__26) dtb__27)))
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__28, dtb__29, dtb__30) -> (if (dtb__28 = Vuna_dIr_dModel.v_irEffTypeName) then (Vuna_dTarget_dOcaml_dModel.C_ODecl_ODAlias (dtb__29, (v_typeName dtb__28), Vuna_dTarget_dOcaml_dModel.C_OTy_OTOpaque)) else (if (if mc0 then (dtb__28 = Base_dIntrinsics.v_vecTypeName) else false) then (Vuna_dTarget_dOcaml_dModel.C_ODecl_ODAlias (dtb__29, (v_typeName dtb__28), (Vuna_dTarget_dOcaml_dModel.C_OTy_OTArray ((Vuna_dTarget_dOcaml_dModel.C_OTy_OTVar (0)))))) else (Vuna_dTarget_dOcaml_dModel.C_ODecl_ODVariant (dtb__29, (v_typeName dtb__28), ((B_dData_dList.v_map (v_toOCtor dtb__28)) dtb__30)))))
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vuna/Target/Ocaml/Decl.vuna"
let v_irTypeDeclsText = (fun (vecFlat : bool) (qc : t_QualCtx) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> ((Vuna_dTarget_dOcaml_dRender.v_renderDecls (v_qualFamOf qc)) ((B_dData_dList.v_map (v_toODecl vecFlat)) decls)))

# 283 "Vuna/Target/Ocaml/Decl.vuna"
let rec v_irTyGlobalNames = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__31, dtb__32) -> (Core.C_List__x58__x58_ (dtb__31, ((B_dData_dList.v_concatMap v_irTyGlobalNames) dtb__32)))
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__33, dtb__34) -> ((B_dData_dList.v_append (v_irTyGlobalNames dtb__33)) (v_irTyGlobalNames dtb__34))
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__35) -> (v_irTyGlobalNames dtb__35)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__36) -> (v_irTyGlobalNames dtb__36)
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__37) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Target/Ocaml/Decl.vuna"
let rec v_irTyDepsGo = (fun (mc0 : t_QualCtx) (mc1 : string Core.t_List) (mc2 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__38, dtb__39) -> (let owner = ((v_unitOfTbl (mc0).f_QualCtx_qcDatas) dtb__38) in (if (if (owner = "") then true else (owner = (mc0).f_QualCtx_qcUnit)) then (((v_irTyDepsGo mc0) dtb__39) mc2) else (if ((B_dData_dList.v_memName owner) mc2) then (((v_irTyDepsGo mc0) dtb__39) mc2) else (((v_irTyDepsGo mc0) dtb__39) (Core.C_List__x58__x58_ (owner, mc2))))))
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc2)
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Target/Ocaml/Decl.vuna"
let v_irTyDeclDeps = (fun (qc : t_QualCtx) (tys : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (((v_irTyDepsGo qc) ((B_dData_dList.v_concatMap v_irTyGlobalNames) tys)) Core.C_List_Nil))

# 110 "Vuna/Target/Ocaml/Decl.vuna"
let v_qcUnit = (fun (p : t_QualCtx) -> (match p with
  | { f_QualCtx_qcUnit = dtb__40; f_QualCtx_qcDefs = dtb__41; f_QualCtx_qcDatas = dtb__42 } -> dtb__40
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Target/Ocaml/Decl.vuna"
let v_qcDefs = (fun (p : t_QualCtx) -> (match p with
  | { f_QualCtx_qcUnit = dtb__43; f_QualCtx_qcDefs = dtb__44; f_QualCtx_qcDatas = dtb__45 } -> dtb__44
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Target/Ocaml/Decl.vuna"
let v_qcDatas = (fun (p : t_QualCtx) -> (match p with
  | { f_QualCtx_qcUnit = dtb__46; f_QualCtx_qcDefs = dtb__47; f_QualCtx_qcDatas = dtb__48 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))
