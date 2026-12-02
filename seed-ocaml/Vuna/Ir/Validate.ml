open Vuna_runtime
# 59 "Vuna/Ir/Validate.vuna"
let rec v_firstMissingDep = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__0) mc0) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__0) mc1) then ((((v_firstMissingDep mc0) mc1) mc2) dtb__1) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = dtb__0 }))) else ((((v_firstMissingDep mc0) mc1) mc2) dtb__1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 52 "Vuna/Ir/Validate.vuna"
let rec v_firstUnorderedDepGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__2, dtb__3) -> (match ((((v_firstMissingDep mc0) mc1) (Vuna_dIr_dModel.v_irDefName dtb__2)) (Vuna_dIr_dModel.v_irDefDeps dtb__2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (B_dData_dMaybe.C_Maybe_Just (dtb__4))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstUnorderedDepGo mc0) mc1) dtb__3)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 49 "Vuna/Ir/Validate.vuna"
let v_firstUnorderedDep = (fun (nameTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (visible : (string, bool) B_dContainer_dHashMap.t_HashMap) (defs : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (((v_firstUnorderedDepGo nameTbl) visible) defs))

# 37 "Vuna/Ir/Validate.vuna"
let rec v_checkGroupOrderGo = (fun (mc0 : Vuna_dIr_dModel.t_IrGroup B_dData_dList.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (let members = (Vuna_dIr_dModel.v_irGroupDefs dtb__5) in (let visible = (((B_dData_dList.v_foldl (fun (acc : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Vuna_dIr_dModel.t_IrDef) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (Vuna_dIr_dModel.v_irDefName d)) true) acc))) mc1) members) in (match (((v_firstUnorderedDep mc2) visible) members) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkGroupOrderGo dtb__6) visible) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (Base_dDiag.v_icInternal (String.concat "" ["IR group order is inconsistent: `"; (B_dData_dPair.v_secondOf dtb__7); "` referenced before it is defined (group of `"; (B_dData_dPair.v_firstOf dtb__7); "`)"]))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Ir/Validate.vuna"
let v_checkGroupOrder = (fun (groups : Vuna_dIr_dModel.t_IrGroup B_dData_dList.t_List) (nameTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (((v_checkGroupOrderGo groups) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)) nameTbl))

# 72 "Vuna/Ir/Validate.vuna"
let rec v_checkSymbolRefs = (fun (mc0 : (Vuna_dIr_dSym.t_IrRtSym, int B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (match (B_dData_dPair.v_secondOf dtb__8) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkSymbolRefs dtb__9)
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> (if (if (dtb__10 > 0) then ((Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText (B_dData_dPair.v_firstOf dtb__8))) = dtb__10) else false) then (v_checkSymbolRefs dtb__9) else (Base_dDiag.v_icInternal (String.concat "" ["IR saturated runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText (B_dData_dPair.v_firstOf dtb__8)); "` has the wrong arity ("; (string_of_int dtb__10); ")"])))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Ir/Validate.vuna"
let rec v_irTyArrowArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__11, dtb__12) -> (1 + (v_irTyArrowArity dtb__12))
  | _ -> 0
))

# 120 "Vuna/Ir/Validate.vuna"
let v_checkDefArityVsSig = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefExtern d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Vuna_dIr_dModel.v_irDefTy d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__14) -> (let arrows = (v_irTyArrowArity dtb__14) in (if (if ((Vuna_dIr_dModel.v_irDefArity d) = 0) then true else (arrows = 0)) then (Base_dDiag.C_Check_OkC (0)) else (if ((Vuna_dIr_dModel.v_irDefArity d) <= arrows) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["definition `"; (Vuna_dIr_dModel.v_irDefName d); "` has "; (string_of_int (Vuna_dIr_dModel.v_irDefArity d)); " runtime parameters but its signature has "; (string_of_int arrows)])))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Ir/Validate.vuna"
let rec v_countKeptFlags = (fun (mc0 : bool B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (if dtb__15 then (1 + (v_countKeptFlags dtb__16)) else (v_countKeptFlags dtb__16))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Ir/Validate.vuna"
let v_checkCtorArity = (fun (shared : Vuna_dIr_dModel.t_IrShared) (family : string) (ctor : string) (nargs : int) -> (let nd_uscrut4 = ((Vuna_dIr_dModel.v_irSharedCtorShapeOf ctor) (shared).Vuna_dIr_dModel.f_IrShared_irSharedCtorShapes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__17) -> (match dtb__17 with
  | { B_dData_dPair.f_Pair_first = dtb__18; B_dData_dPair.f_Pair_second = dtb__19 } -> (if (dtb__18 = family) then (let n = (v_countKeptFlags dtb__19) in (if (nargs = n) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["constructor `"; ctor; "` has "; (string_of_int nargs); " runtime arguments, expected "; (string_of_int n)])))) else (Base_dDiag.v_icInternal (String.concat "" ["constructor `"; ctor; "` belongs to family `"; dtb__18; "`, not `"; family; "`"])))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["IR references an undeclared constructor: `"; ctor; "`"]))
  | _ -> failwith "DT: impossible branch"
)))

# 239 "Vuna/Ir/Validate.vuna"
let rec v_anyErasedBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if (dtb__20).Vuna_dIr_dModel.f_IrBinder_irBinderErased then true else (v_anyErasedBinder dtb__21))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vuna/Ir/Validate.vuna"
let rec v_memBinderId = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (dtb__22).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((v_memBinderId mc0) dtb__23) else (if ((dtb__22).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then true else ((v_memBinderId mc0) dtb__23)))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderIds = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (dtb__24).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_checkBinderIds dtb__25) else (if ((dtb__24).Vuna_dIr_dModel.f_IrBinder_irBinderId = 0) then (Base_dDiag.v_icInternal "runtime binder has no stable id") else (if ((v_memBinderId (dtb__24).Vuna_dIr_dModel.f_IrBinder_irBinderId) dtb__25) then (Base_dDiag.v_icInternal "duplicate binder id in the same telescope") else (v_checkBinderIds dtb__25))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 352 "Vuna/Ir/Validate.vuna"
let rec v_tyDeclArityOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (match dtb__26 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__28, dtb__29, dtb__30) -> (if (dtb__28 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__29)) else ((v_tyDeclArityOf dtb__27) mc1))
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__31, dtb__32, dtb__33, dtb__34) -> (if (dtb__31 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__32)) else ((v_tyDeclArityOf dtb__27) mc1))
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__35, dtb__36, dtb__37) -> (if (dtb__35 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__36)) else ((v_tyDeclArityOf dtb__27) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Ir/Validate.vuna"
let rec v_listLength = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (1 + (v_listLength dtb__39))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 293 "Vuna/Ir/Validate.vuna"
let rec v_checkTyArityIn = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : int B_dData_dMaybe.t_Maybe) (mc2 : Vuna_dIr_dModel.t_IrTy) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__40, dtb__41) -> (match ((v_tyDeclArityOf mc0) dtb__40) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (if ((v_listLength dtb__41) = dtb__42) then (((v_checkTyArityListIn mc0) mc1) dtb__41) else (Base_dDiag.v_icInternal (String.concat "" ["binder type annotation has the wrong type argument count for `"; dtb__40; "` (expected "; (string_of_int dtb__42); ", got "; (string_of_int (v_listLength dtb__41)); ")"])))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkTyArityListIn mc0) mc1) dtb__41)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__43, dtb__44) -> ((Base_dCommon.v_bind (((v_checkTyArityIn mc0) mc1) dtb__43)) (fun (_u : int) -> (((v_checkTyArityIn mc0) mc1) dtb__44)))
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__45) -> (((v_checkTyArityIn mc0) mc1) dtb__45)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__46) -> (((v_checkTyArityIn mc0) mc1) dtb__46)
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> (Base_dDiag.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> (Base_dDiag.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> (Base_dDiag.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> (Base_dDiag.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> (Base_dDiag.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__47) -> (if (dtb__47 < 0) then (Base_dDiag.v_icInternal "negative runtime type parameter slot") else (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__48) -> (if (dtb__47 < dtb__48) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["runtime type parameter slot "; (string_of_int dtb__47); " is out of range (declaration has "; (string_of_int dtb__48); " type parameters)"])))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 323 "Vuna/Ir/Validate.vuna"
and v_checkTyArityListIn = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : int B_dData_dMaybe.t_Maybe) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__49, dtb__50) -> ((Base_dCommon.v_bind (((v_checkTyArityIn mc0) mc1) dtb__49)) (fun (_u : int) -> (((v_checkTyArityListIn mc0) mc1) dtb__50)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 288 "Vuna/Ir/Validate.vuna"
let v_checkTyArity = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_checkTyArityIn decls) B_dData_dMaybe.C_Maybe_Nothing) ty))

# 142 "Vuna/Ir/Validate.vuna"
let v_checkDefTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__51) -> (match ((v_checkTyArity mc0) dtb__51) with
  | Base_dDiag.C_Check_ErrC (dtb__52) -> (Base_dDiag.v_icInternal (String.concat "" ["definition `"; mc1; "` has an invalid runtime signature"]))
  | Base_dDiag.C_Check_OkC (dtb__53) -> (Base_dDiag.C_Check_OkC (dtb__53))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vuna/Ir/Validate.vuna"
let v_checkAppTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dPair.t_Pair B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__54) -> ((Base_dCommon.v_bind ((v_checkTyArity mc0) (B_dData_dPair.v_firstOf dtb__54))) (fun (_u : int) -> ((v_checkTyArity mc0) (B_dData_dPair.v_secondOf dtb__54))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "IR application has an empty runtime type slot")
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Ir/Validate.vuna"
let v_checkIrTyM = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> ((v_checkTyArity mc0) dtb__55)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Ir/Validate.vuna"
let v_checkNodeTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> ((v_checkTyArity mc0) dtb__56)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["IR node `"; mc1; "` has an empty runtime type slot"]))
  | _ -> failwith "DT: impossible branch"
))

# 265 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderTysList = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__57, dtb__58) -> (if (dtb__57).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (match (dtb__57).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkBinderTysList mc0) dtb__58)
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (Base_dDiag.v_icInternal "erased binder carries a runtime type annotation")
  | _ -> failwith "DT: impossible branch"
) else (match (dtb__57).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkBinderTysList mc0) dtb__58)
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> ((Base_dCommon.v_bind ((v_checkTyArity mc0) dtb__60)) (fun (_u : int) -> ((v_checkBinderTysList mc0) dtb__58)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 243 "Vuna/Ir/Validate.vuna"
let v_checkBinderTysOf = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_checkBinderIds bs)) (fun (_u : int) -> ((v_checkBinderTysList decls) bs))))

# 277 "Vuna/Ir/Validate.vuna"
let rec v_checkAltBinderTys = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> ((Base_dCommon.v_bind ((v_checkBinderTysOf mc0) (Vuna_dIr_dModel.v_irAltBindersOf dtb__61))) (fun (_u : int) -> ((v_checkAltBinderTys mc0) dtb__62)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 284 "Vuna/Ir/Validate.vuna"
let v_checkAltBinderTysM = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> ((v_checkBinderTysOf mc0) (Vuna_dIr_dModel.v_irAltBindersOf dtb__63))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Ir/Validate.vuna"
let v_checkTyArityList = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (tys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) -> (((v_checkTyArityListIn decls) B_dData_dMaybe.C_Maybe_Nothing) tys))

# 207 "Vuna/Ir/Validate.vuna"
let v_checkTyArityListM = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__64) -> ((v_checkTyArityList mc0) dtb__64)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Ir/Validate.vuna"
let v_checkCtorTys = (fun (shared : Vuna_dIr_dModel.t_IrShared) (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (family : string) (ctor : string) (tys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (nargs : int) -> ((Base_dCommon.v_bind ((v_checkTyArityListM decls) tys)) (fun (_u : int) -> (let typeArityOk = (match ((v_tyDeclArityOf decls) family) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__65) -> (match tys with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> ((v_listLength dtb__66) = dtb__65)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if typeArityOk then ((((v_checkCtorArity shared) family) ctor) nargs) else (Base_dDiag.v_icInternal (String.concat "" ["constructor application has the wrong runtime type argument count for `"; family; "`"])))))))

# 158 "Vuna/Ir/Validate.vuna"
let rec v_checkNodeBinderTys = (fun (mc0 : Vuna_dIr_dModel.t_IrShared) (mc1 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__67) -> (((v_checkNodeBinderTys mc0) mc1) dtb__67)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__68, dtb__69, dtb__70) -> ((Base_dCommon.v_bind ((v_checkIrTyM mc1) dtb__68)) (fun (_u : int) -> ((v_checkIrTyM mc1) dtb__69)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> ((Base_dCommon.v_bind ((v_checkAltBinderTysM mc1) dtb__73)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkAltBinderTysM mc1) dtb__74)) (fun (_u : int) -> ((v_checkAltBinderTysM mc1) dtb__75)))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__76, dtb__77, dtb__78, dtb__79) -> (((v_checkNodeTy mc1) "update") dtb__79)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__80, dtb__81, dtb__82, dtb__83) -> (((v_checkNodeTy mc1) "projection") dtb__83)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__84, dtb__85, dtb__86, dtb__87) -> ((((((v_checkCtorTys mc0) mc1) dtb__84) dtb__85) dtb__86) (v_listLength dtb__87))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__88, dtb__89, dtb__90) -> ((v_checkAppTy mc1) dtb__88)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__91, dtb__92, dtb__93, dtb__94) -> ((Base_dCommon.v_bind (((v_checkNodeTy mc1) "case scrutinee") dtb__91)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_checkNodeTy mc1) "case") dtb__92)) (fun (_u : int) -> ((v_checkAltBinderTys mc1) dtb__94)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__95, dtb__96, dtb__97) -> ((v_checkBinderTysOf mc1) dtb__95)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__98, dtb__99, dtb__100) -> (if (v_anyErasedBinder dtb__98) then (Base_dDiag.v_icInternal "IR lambda carries an erased binder placeholder") else ((Base_dCommon.v_bind ((v_checkBinderTysOf mc1) dtb__98)) (fun (_u : int) -> (((v_checkNodeTy mc1) "lambda") dtb__99))))
  | _ -> (Base_dDiag.C_Check_OkC (0))
))

# 149 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderTysWork = (fun (shared : Vuna_dIr_dModel.t_IrShared) (fuel : int) (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (work : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-binder-ty") else (match work with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> ((Base_dCommon.v_bind (((v_checkNodeBinderTys shared) decls) dtb__101)) (fun (_u : int) -> ((((v_checkBinderTysWork shared) (fuel - 1)) decls) ((B_dData_dList.v_append (Vuna_dIr_dModel.v_irChildren dtb__101)) dtb__102))))
  | _ -> failwith "DT: impossible branch"
)))

# 104 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderTys = (fun (mc0 : Vuna_dIr_dModel.t_IrShared) (mc1 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> ((Base_dCommon.v_bind (((v_checkDefTy mc1) (Vuna_dIr_dModel.v_irDefName dtb__103)) (Vuna_dIr_dModel.v_irDefTy dtb__103))) (fun (_u : int) -> ((Base_dCommon.v_bind (v_checkDefArityVsSig dtb__103)) (fun (_u : int) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__103) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkBinderTys mc0) mc1) dtb__104)
  | B_dData_dMaybe.C_Maybe_Just (dtb__105) -> ((Base_dCommon.v_bind ((((v_checkBinderTysWork mc0) ((8 * (Vuna_dIr_dModel.v_irSize dtb__105)) + 64)) mc1) (B_dData_dList.C_List__x58__x58_ (dtb__105, B_dData_dList.C_List_Nil)))) (fun (_u : int) -> (((v_checkBinderTys mc0) mc1) dtb__104)))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vuna/Ir/Validate.vuna"
let rec v_checkDeclCtorSlots = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : string) (mc2 : int) (mc3 : (string, Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__106, dtb__107) -> (match dtb__106 with
  | { B_dData_dPair.f_Pair_first = dtb__108; B_dData_dPair.f_Pair_second = dtb__109 } -> ((Base_dCommon.v_bind (((v_checkTyArityListIn mc0) (B_dData_dMaybe.C_Maybe_Just (mc2))) dtb__109)) (fun (_u : int) -> ((((v_checkDeclCtorSlots mc0) mc1) mc2) dtb__107)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 340 "Vuna/Ir/Validate.vuna"
let v_checkDeclSlots = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrTyDecl) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__110, dtb__111, dtb__112) -> (((v_checkTyArityIn mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__111))) dtb__112)
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__113, dtb__114, dtb__115, dtb__116) -> (((v_checkTyArityListIn mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__114))) dtb__116)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__117, dtb__118, dtb__119) -> ((((v_checkDeclCtorSlots mc0) dtb__117) dtb__118) dtb__119)
  | _ -> failwith "DT: impossible branch"
))

# 335 "Vuna/Ir/Validate.vuna"
let rec v_validateTyDeclsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__120, dtb__121) -> ((Base_dCommon.v_bind ((v_checkDeclSlots mc0) dtb__120)) (fun (_u : int) -> ((v_validateTyDeclsGo mc0) dtb__121)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Ir/Validate.vuna"
let v_validateTyDecls = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) -> ((v_validateTyDeclsGo decls) decls))

# 395 "Vuna/Ir/Validate.vuna"
let v_scopedFuelOf = (fun (body : Vuna_dIr_dModel.t_Ir) -> ((8 * (Vuna_dIr_dModel.v_irSize body)) + 64))

# 439 "Vuna/Ir/Validate.vuna"
let v_maybeAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__122) -> (B_dData_dList.C_List__x58__x58_ (dtb__122, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 443 "Vuna/Ir/Validate.vuna"
let[@tail_mod_cons] rec v_altWork = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__123, dtb__124) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append (Vuna_dIr_dModel.v_irAltBindersOf dtb__123)) mc0); B_dData_dPair.f_Pair_second = (Vuna_dIr_dModel.v_irAltBodyOf dtb__123) }, ((v_altWork mc0) dtb__124)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 411 "Vuna/Ir/Validate.vuna"
let v_scopedChildren = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffBind (dtb__125, dtb__126, dtb__127) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__128) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__129) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__130) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__131) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__132) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__133) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__134) -> B_dData_dList.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__135) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__135 }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__136, dtb__137, dtb__138, dtb__139, dtb__140) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__140 }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__141) -> ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = (Obj.magic a) })) dtb__141)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__142, dtb__143, dtb__144, dtb__145, dtb__146) -> ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__142 }, B_dData_dList.C_List_Nil))) ((B_dData_dList.v_append ((v_altWork mc0) (v_maybeAlts dtb__144))) ((B_dData_dList.v_append ((v_altWork mc0) (v_maybeAlts dtb__145))) ((v_altWork mc0) (v_maybeAlts dtb__146)))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__147, dtb__148, dtb__149, dtb__150) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__149 }, ((v_altWork mc0) dtb__150)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__151, dtb__152, dtb__153) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__151 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__152 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__153 }, B_dData_dList.C_List_Nil))))))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__154, dtb__155, dtb__156) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__155 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__156 }, B_dData_dList.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__157, dtb__158, dtb__159) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append dtb__157) mc0); B_dData_dPair.f_Pair_second = dtb__159 }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__160, dtb__161, dtb__162) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__161 }, (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dList.v_append dtb__160) mc0); B_dData_dPair.f_Pair_second = dtb__162 }, B_dData_dList.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__163, dtb__164, dtb__165) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__165 }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__166, dtb__167) -> ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = (Obj.magic a) })) dtb__167)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__168, dtb__169, dtb__170, dtb__171) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__168 }, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__170)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__172, dtb__173, dtb__174, dtb__175) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = dtb__172 }, B_dData_dList.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__176, dtb__177, dtb__178, dtb__179) -> ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> { B_dData_dPair.f_Pair_first = mc0; B_dData_dPair.f_Pair_second = (Obj.magic a) })) dtb__179)
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Ir/Validate.vuna"
let v_sameBinder = Vuna_dIr_dModel.v_sameBinderId

# 448 "Vuna/Ir/Validate.vuna"
let rec v_memBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (if ((v_sameBinder mc0) dtb__180) then true else ((v_memBinder mc0) dtb__181))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vuna/Ir/Validate.vuna"
let rec v_checkScopedWork = (fun (fuel : int) (work : (Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-scope") else (let nd_uscrut2 = work in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__182 with
  | { B_dData_dPair.f_Pair_first = dtb__184; B_dData_dPair.f_Pair_second = dtb__185 } -> (match dtb__185 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__186) -> (if (dtb__186).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (Base_dDiag.v_icInternal "erased binder reached runtime IR") else (if ((v_memBinder dtb__186) dtb__184) then ((v_checkScopedWork (fuel - 1)) dtb__183) else (Base_dDiag.v_icInternal "IR variable references a binder outside its scope")))
  | _ -> ((v_checkScopedWork (fuel - 1)) ((B_dData_dList.v_append ((v_scopedChildren dtb__184) dtb__185)) dtb__183))
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))))

# 385 "Vuna/Ir/Validate.vuna"
let rec v_checkScopedDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__187) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkScopedDefs dtb__188)
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> ((Base_dCommon.v_bind ((v_checkScopedWork ((v_scopedFuelOf dtb__189) + 1)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = dtb__189 }, B_dData_dList.C_List_Nil)))) (fun (_u : int) -> (v_checkScopedDefs dtb__188)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 374 "Vuna/Ir/Validate.vuna"
let v_checkScopedUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (v_checkScopedDefs ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups)))

# 24 "Vuna/Ir/Validate.vuna"
let v_validateUnit = (fun (shared : Vuna_dIr_dModel.t_IrShared) (u : Vuna_dIr_dModel.t_IrUnit) -> (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let nameTbl = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs)) in ((Base_dCommon.v_bind (Vuna_dIr_dAnalysis.v_checkUniqueDefNames defs)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkGroupOrder (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) nameTbl)) (fun (_u : int) -> ((Base_dCommon.v_bind (v_checkSymbolRefs (Vuna_dIr_dRuntime.v_irSymbolsOfUnit u))) (fun (_u : int) -> ((Base_dCommon.v_bind (v_checkScopedUnit u)) (fun (_u : int) -> ((Base_dCommon.v_bind (v_validateTyDecls (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls)) (fun (_u : int) -> (((v_checkBinderTys shared) (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) defs))))))))))))))

# 85 "Vuna/Ir/Validate.vuna"
let v_validateProgram = (fun (p : Vuna_dIr_dModel.t_IrProgram) -> (let u = (p).Vuna_dIr_dModel.f_IrProgram_irProgUnit in (let shared = (p).Vuna_dIr_dModel.f_IrProgram_irProgShared in (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (match (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_validateUnit shared) u)
  | B_dData_dMaybe.C_Maybe_Just (dtb__190) -> (if ((B_dData_dList.v_memName (dtb__190).Vuna_dIr_dModel.f_IrEntry_irEntryMain) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs)) then ((v_validateUnit shared) u) else (Base_dDiag.v_icInternal (String.concat "" ["IR entry references an undefined main: `"; (dtb__190).Vuna_dIr_dModel.f_IrEntry_irEntryMain; "`"])))
  | _ -> failwith "DT: impossible branch"
)))))

# 379 "Vuna/Ir/Validate.vuna"
let v_validateScopedDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Vuna_dIr_dAnalysis.v_checkUniqueDefNames defs)) (fun (_u : int) -> (v_checkScopedDefs defs))))
