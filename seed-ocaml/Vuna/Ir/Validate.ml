open Vuna_runtime
# 60 "Vuna/Ir/Validate.vuna"
let rec v_firstMissingDep = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : string) (mc3 : string Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__0) mc0) then (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__0) mc1) then ((((v_firstMissingDep mc0) mc1) mc2) dtb__1) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__0 }))) else ((((v_firstMissingDep mc0) mc1) mc2) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Ir/Validate.vuna"
let rec v_firstUnorderedDepGo = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (match ((((v_firstMissingDep mc0) mc1) (Vuna_dIr_dModel.v_irDefName dtb__2)) (Vuna_dIr_dModel.v_irDefDeps dtb__2)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__4) -> (B_dData_dMaybe.C_Maybe_Just (dtb__4))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_firstUnorderedDepGo mc0) mc1) dtb__3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Ir/Validate.vuna"
let v_firstUnorderedDep = (fun (nameTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) (visible : (string, bool) B_dContainer_dHashMap.t_HashMap) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_firstUnorderedDepGo nameTbl) visible) defs))

# 38 "Vuna/Ir/Validate.vuna"
let rec v_checkGroupOrderGo = (fun (mc0 : Vuna_dIr_dModel.t_IrGroup Core.t_List) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (let members = (Vuna_dIr_dModel.v_irGroupDefs dtb__5) in (let visible = (((B_dData_dList.v_foldl (fun (acc : (string, bool) B_dContainer_dHashMap.t_HashMap) (d : Vuna_dIr_dModel.t_IrDef) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Vuna_dIr_dModel.v_irDefName d)) true) acc))) mc1) members) in (match (((v_firstUnorderedDep mc2) visible) members) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkGroupOrderGo dtb__6) visible) mc2)
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> (Base_dDiagnostic.v_icInternal (String.concat "" ["IR group order is inconsistent: `"; (B_dData_dTuple_dOps.v_secondOf dtb__7); "` referenced before it is defined (group of `"; (B_dData_dTuple_dOps.v_firstOf dtb__7); "`)"]))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Ir/Validate.vuna"
let v_checkGroupOrder = (fun (groups : Vuna_dIr_dModel.t_IrGroup Core.t_List) (nameTbl : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (((v_checkGroupOrderGo groups) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) nameTbl))

# 87 "Vuna/Ir/Validate.vuna"
let v_irSaturatedArity = (fun (mc0 : Vuna_dIr_dSym.t_IrRtSym) -> (match mc0 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__8) -> (match dtb__8 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrAt -> Vuna_dIr_dRuntimeContract.v_irRtLocArity
  | _ -> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText mc0))
)
  | _ -> (Vuna_dIr_dModel.v_irInlineArity (Vuna_dIr_dSym.v_irRtSymText mc0))
))

# 73 "Vuna/Ir/Validate.vuna"
let rec v_checkSymbolRefs = (fun (mc0 : (Vuna_dIr_dSym.t_IrRtSym, int B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__9) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkSymbolRefs dtb__10)
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (if (if (dtb__11 > 0) then ((v_irSaturatedArity (B_dData_dTuple_dOps.v_firstOf dtb__9)) = dtb__11) else false) then (v_checkSymbolRefs dtb__10) else (Base_dDiagnostic.v_icInternal (String.concat "" ["IR saturated runtime symbol `"; (Vuna_dIr_dSym.v_irRtSymText (B_dData_dTuple_dOps.v_firstOf dtb__9)); "` has the wrong arity ("; (string_of_int dtb__11); ")"])))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Ir/Validate.vuna"
let v_maybeRunMain = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__12) -> (Core.C_List__x58__x58_ (dtb__12, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Ir/Validate.vuna"
let v_targetSymbols = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let seeds = (match (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ((dtb__13).Vuna_dIr_dModel.f_IrEntry_irEntryMain, Core.C_List_Nil))) ((B_dData_dList.v_append (v_maybeRunMain (dtb__13).Vuna_dIr_dModel.f_IrEntry_irEntryRunMain)) (dtb__13).Vuna_dIr_dModel.f_IrEntry_irEntryHandlers))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs)
  | _ -> failwith "DT: impossible branch"
) in (let live = ((Vuna_dIr_dAnalysis.v_reachableDefs seeds) defs) in ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Vuna_dIr_dRuntimeContract.v_irSymbolsOfDef) live)) (Vuna_dIr_dRuntimeContract.v_irSymbolsOfEntry (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry))))))

# 130 "Vuna/Ir/Validate.vuna"
let rec v_firstUnsupported = (fun (mc0 : string) (mc1 : (Vuna_dIr_dSym.t_IrRtSym, int B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__14 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__16; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__17 } -> (if ((Vuna_dIr_dRuntimeContract.v_irRtSupports mc0) dtb__16) then ((v_firstUnsupported mc0) dtb__15) else (B_dData_dMaybe.C_Maybe_Just (dtb__16)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 109 "Vuna/Ir/Validate.vuna"
let v_validateTarget = (fun (target : string) (u : Vuna_dIr_dModel.t_IrUnit) -> (match ((v_firstUnsupported target) (v_targetSymbols u)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (((Base_dErrorCatalog_dCodegen.v_cgErr2 (Base_dErrorCatalog_dCodegen.C_CgError_RuntimeSymbolUnsupported (target, (Vuna_dIr_dSym.v_irRtSymText dtb__18)))) target) (Vuna_dIr_dSym.v_irRtSymText dtb__18))
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Ir/Validate.vuna"
let rec v_irTyArrowArity = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__19, dtb__20) -> (1 + (v_irTyArrowArity dtb__20))
  | _ -> 0
))

# 156 "Vuna/Ir/Validate.vuna"
let v_checkDefArityVsSig = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefTy d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (let arrows = (v_irTyArrowArity dtb__21) in (if (if ((Vuna_dIr_dModel.v_irDefArity d) = 0) then true else (arrows = 0)) then (Base_dDiagnostic.C_Check_OkC (0)) else (if ((Vuna_dIr_dModel.v_irDefArity d) <= arrows) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["definition `"; (Vuna_dIr_dModel.v_irDefName d); "` has "; (string_of_int (Vuna_dIr_dModel.v_irDefArity d)); " runtime parameters but its signature has "; (string_of_int arrows)])))))
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vuna/Ir/Validate.vuna"
let rec v_countKeptFlags = (fun (mc0 : bool Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (if dtb__22 then (1 + (v_countKeptFlags dtb__23)) else (v_countKeptFlags dtb__23))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 242 "Vuna/Ir/Validate.vuna"
let v_checkCtorArity = (fun (shared : Vuna_dIr_dModel.t_IrShared) (family : string) (ctor : string) (nargs : int) -> (let nd_uscrut4 = ((Vuna_dIr_dModel.v_irSharedCtorShapeOf ctor) (shared).Vuna_dIr_dModel.f_IrShared_irSharedCtorShapes) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (match dtb__24 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__25; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__26 } -> (if (dtb__25 = family) then (let n = (v_countKeptFlags dtb__26) in (if (nargs = n) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["constructor `"; ctor; "` has "; (string_of_int nargs); " runtime arguments, expected "; (string_of_int n)])))) else (Base_dDiagnostic.v_icInternal (String.concat "" ["constructor `"; ctor; "` belongs to family `"; dtb__25; "`, not `"; family; "`"])))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["IR references an undeclared constructor: `"; ctor; "`"]))
  | _ -> failwith "DT: impossible branch"
)))

# 268 "Vuna/Ir/Validate.vuna"
let rec v_anyErasedBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__27, dtb__28) -> (if (dtb__27).Vuna_dIr_dModel.f_IrBinder_irBinderErased then true else (v_anyErasedBinder dtb__28))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 289 "Vuna/Ir/Validate.vuna"
let rec v_memBinderId = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__29, dtb__30) -> (if (dtb__29).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((v_memBinderId mc0) dtb__30) else (if ((dtb__29).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then true else ((v_memBinderId mc0) dtb__30)))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderIds = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__31, dtb__32) -> (if (dtb__31).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_checkBinderIds dtb__32) else (if ((dtb__31).Vuna_dIr_dModel.f_IrBinder_irBinderId = 0) then (Base_dDiagnostic.v_icInternal "runtime binder has no stable id") else (if ((v_memBinderId (dtb__31).Vuna_dIr_dModel.f_IrBinder_irBinderId) dtb__32) then (Base_dDiagnostic.v_icInternal "duplicate binder id in the same telescope") else (v_checkBinderIds dtb__32))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Ir/Validate.vuna"
let rec v_tyDeclArityOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__35, dtb__36, dtb__37) -> (if (dtb__35 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__36)) else ((v_tyDeclArityOf dtb__34) mc1))
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__38, dtb__39, dtb__40, dtb__41) -> (if (dtb__38 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__39)) else ((v_tyDeclArityOf dtb__34) mc1))
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__42, dtb__43, dtb__44) -> (if (dtb__42 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__43)) else ((v_tyDeclArityOf dtb__34) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Ir/Validate.vuna"
let rec v_listLength = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> (1 + (v_listLength dtb__46))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Ir/Validate.vuna"
let rec v_checkTyArityIn = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : int B_dData_dMaybe.t_Maybe) (mc2 : Vuna_dIr_dModel.t_IrTy) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__47, dtb__48) -> (match ((v_tyDeclArityOf mc0) dtb__47) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__49) -> (if ((v_listLength dtb__48) = dtb__49) then (((v_checkTyArityListIn mc0) mc1) dtb__48) else (Base_dDiagnostic.v_icInternal (String.concat "" ["binder type annotation has the wrong type argument count for `"; dtb__47; "` (expected "; (string_of_int dtb__49); ", got "; (string_of_int (v_listLength dtb__48)); ")"])))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkTyArityListIn mc0) mc1) dtb__48)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__50, dtb__51) -> ((Base_dCheck.v_bind (((v_checkTyArityIn mc0) mc1) dtb__50)) (fun (_u : int) -> (((v_checkTyArityIn mc0) mc1) dtb__51)))
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__52) -> (((v_checkTyArityIn mc0) mc1) dtb__52)
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__53) -> (((v_checkTyArityIn mc0) mc1) dtb__53)
  | Vuna_dIr_dModel.C_IrTy_IrTyBoxed -> (Base_dDiagnostic.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyOpaque -> (Base_dDiagnostic.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> (Base_dDiagnostic.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> (Base_dDiagnostic.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> (Base_dDiagnostic.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> (Base_dDiagnostic.C_Check_OkC (0))
  | Vuna_dIr_dModel.C_IrTy_IrTyVar (dtb__54) -> (if (dtb__54 < 0) then (Base_dDiagnostic.v_icInternal "negative runtime type parameter slot") else (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Just (dtb__55) -> (if (dtb__54 < dtb__55) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["runtime type parameter slot "; (string_of_int dtb__54); " is out of range (declaration has "; (string_of_int dtb__55); " type parameters)"])))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
# 353 "Vuna/Ir/Validate.vuna"
and v_checkTyArityListIn = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : int B_dData_dMaybe.t_Maybe) (mc2 : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__56, dtb__57) -> ((Base_dCheck.v_bind (((v_checkTyArityIn mc0) mc1) dtb__56)) (fun (_u : int) -> (((v_checkTyArityListIn mc0) mc1) dtb__57)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Ir/Validate.vuna"
let v_checkTyArity = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (ty : Vuna_dIr_dModel.t_IrTy) -> (((v_checkTyArityIn decls) B_dData_dMaybe.C_Maybe_Nothing) ty))

# 175 "Vuna/Ir/Validate.vuna"
let v_checkDefTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> (match ((v_checkTyArity mc0) dtb__58) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__59) -> (Base_dDiagnostic.v_icInternal (String.concat "" ["definition `"; mc1; "` has an invalid runtime signature"]))
  | Base_dDiagnostic.C_Check_OkC (dtb__60) -> (Base_dDiagnostic.C_Check_OkC (dtb__60))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Ir/Validate.vuna"
let v_checkAppTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__61) -> ((Base_dCheck.v_bind ((v_checkTyArity mc0) (B_dData_dTuple_dOps.v_firstOf dtb__61))) (fun (_u : int) -> ((v_checkTyArity mc0) (B_dData_dTuple_dOps.v_secondOf dtb__61))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "IR application has an empty runtime type slot")
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Ir/Validate.vuna"
let v_checkIrTyM = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__62) -> ((v_checkTyArity mc0) dtb__62)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Ir/Validate.vuna"
let v_checkNodeTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__63) -> ((v_checkTyArity mc0) dtb__63)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["IR node `"; mc1; "` has an empty runtime type slot"]))
  | _ -> failwith "DT: impossible branch"
))

# 294 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderTysList = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (dtb__64).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (match (dtb__64).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkBinderTysList mc0) dtb__65)
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (Base_dDiagnostic.v_icInternal "erased binder carries a runtime type annotation")
  | _ -> failwith "DT: impossible branch"
) else (match (dtb__64).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkBinderTysList mc0) dtb__65)
  | B_dData_dMaybe.C_Maybe_Just (dtb__67) -> ((Base_dCheck.v_bind ((v_checkTyArity mc0) dtb__67)) (fun (_u : int) -> ((v_checkBinderTysList mc0) dtb__65)))
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Ir/Validate.vuna"
let v_checkBinderTysOf = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((Base_dCheck.v_bind (v_checkBinderIds bs)) (fun (_u : int) -> ((v_checkBinderTysList decls) bs))))

# 306 "Vuna/Ir/Validate.vuna"
let rec v_checkAltBinderTys = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> ((Base_dCheck.v_bind ((v_checkBinderTysOf mc0) (Vuna_dIr_dModel.v_irAltBindersOf dtb__68))) (fun (_u : int) -> ((v_checkAltBinderTys mc0) dtb__69)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 313 "Vuna/Ir/Validate.vuna"
let v_checkAltBinderTysM = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> ((v_checkBinderTysOf mc0) (Vuna_dIr_dModel.v_irAltBindersOf dtb__70))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 350 "Vuna/Ir/Validate.vuna"
let v_checkTyArityList = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (tys : Vuna_dIr_dModel.t_IrTy Core.t_List) -> (((v_checkTyArityListIn decls) B_dData_dMaybe.C_Maybe_Nothing) tys))

# 236 "Vuna/Ir/Validate.vuna"
let v_checkTyArityListM = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTy Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__71) -> ((v_checkTyArityList mc0) dtb__71)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Ir/Validate.vuna"
let v_checkCtorTys = (fun (shared : Vuna_dIr_dModel.t_IrShared) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (family : string) (ctor : string) (tys : Vuna_dIr_dModel.t_IrTy Core.t_List B_dData_dMaybe.t_Maybe) (nargs : int) -> ((Base_dCheck.v_bind ((v_checkTyArityListM decls) tys)) (fun (_u : int) -> (let typeArityOk = (match ((v_tyDeclArityOf decls) family) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__72) -> (match tys with
  | B_dData_dMaybe.C_Maybe_Just (dtb__73) -> ((v_listLength dtb__73) = dtb__72)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
) in (if typeArityOk then ((((v_checkCtorArity shared) family) ctor) nargs) else (Base_dDiagnostic.v_icInternal (String.concat "" ["constructor application has the wrong runtime type argument count for `"; family; "`"])))))))

# 191 "Vuna/Ir/Validate.vuna"
let rec v_checkNodeBinderTys = (fun (mc0 : Vuna_dIr_dModel.t_IrShared) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__74) -> (((v_checkNodeBinderTys mc0) mc1) dtb__74)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__75, dtb__76, dtb__77) -> ((Base_dCheck.v_bind ((v_checkIrTyM mc1) dtb__75)) (fun (_u : int) -> ((v_checkIrTyM mc1) dtb__76)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> ((Base_dCheck.v_bind ((v_checkAltBinderTysM mc1) dtb__80)) (fun (_u : int) -> ((Base_dCheck.v_bind ((v_checkAltBinderTysM mc1) dtb__81)) (fun (_u : int) -> ((v_checkAltBinderTysM mc1) dtb__82)))))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__83, dtb__84, dtb__85, dtb__86) -> (((v_checkNodeTy mc1) "update") dtb__86)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__87, dtb__88, dtb__89, dtb__90) -> (((v_checkNodeTy mc1) "projection") dtb__90)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__91, dtb__92, dtb__93, dtb__94) -> ((((((v_checkCtorTys mc0) mc1) dtb__91) dtb__92) dtb__93) (v_listLength dtb__94))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__95, dtb__96, dtb__97) -> ((v_checkAppTy mc1) dtb__95)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__98, dtb__99, dtb__100, dtb__101) -> ((Base_dCheck.v_bind (((v_checkNodeTy mc1) "case scrutinee") dtb__98)) (fun (_u : int) -> ((Base_dCheck.v_bind (((v_checkNodeTy mc1) "case") dtb__99)) (fun (_u : int) -> ((v_checkAltBinderTys mc1) dtb__101)))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__102, dtb__103, dtb__104) -> ((v_checkBinderTysOf mc1) dtb__102)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__105, dtb__106, dtb__107) -> (if (v_anyErasedBinder dtb__105) then (Base_dDiagnostic.v_icInternal "IR lambda carries an erased binder placeholder") else ((Base_dCheck.v_bind ((v_checkBinderTysOf mc1) dtb__105)) (fun (_u : int) -> (((v_checkNodeTy mc1) "lambda") dtb__106))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (0))
))

# 182 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderTysWork = (fun (shared : Vuna_dIr_dModel.t_IrShared) (fuel : int) (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (work : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "ir-binder-ty") else (match work with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | Core.C_List__x58__x58_ (dtb__108, dtb__109) -> ((Base_dCheck.v_bind (((v_checkNodeBinderTys shared) decls) dtb__108)) (fun (_u : int) -> ((((v_checkBinderTysWork shared) (fuel - 1)) decls) ((B_dData_dList.v_append (Vuna_dIr_dModel.v_irChildren dtb__108)) dtb__109))))
  | _ -> failwith "DT: impossible branch"
)))

# 140 "Vuna/Ir/Validate.vuna"
let rec v_checkBinderTys = (fun (mc0 : Vuna_dIr_dModel.t_IrShared) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> ((Base_dCheck.v_bind (((v_checkDefTy mc1) (Vuna_dIr_dModel.v_irDefName dtb__110)) (Vuna_dIr_dModel.v_irDefTy dtb__110))) (fun (_u : int) -> ((Base_dCheck.v_bind (v_checkDefArityVsSig dtb__110)) (fun (_u : int) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__110) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_checkBinderTys mc0) mc1) dtb__111)
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> ((Base_dCheck.v_bind ((((v_checkBinderTysWork mc0) ((8 * (Vuna_dIr_dModel.v_irSize dtb__112)) + 64)) mc1) (Core.C_List__x58__x58_ (dtb__112, Core.C_List_Nil)))) (fun (_u : int) -> (((v_checkBinderTys mc0) mc1) dtb__111)))
  | _ -> failwith "DT: impossible branch"
)))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 373 "Vuna/Ir/Validate.vuna"
let rec v_checkDeclCtorSlots = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : string) (mc2 : int) (mc3 : (string, Vuna_dIr_dModel.t_IrTy Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__113, dtb__114) -> (match dtb__113 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__116 } -> ((Base_dCheck.v_bind (((v_checkTyArityListIn mc0) (B_dData_dMaybe.C_Maybe_Just (mc2))) dtb__116)) (fun (_u : int) -> ((((v_checkDeclCtorSlots mc0) mc1) mc2) dtb__114)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 368 "Vuna/Ir/Validate.vuna"
let v_checkDeclSlots = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTyDecl) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrTyDecl_IrUnboxedDecl (dtb__117, dtb__118, dtb__119) -> (((v_checkTyArityIn mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__118))) dtb__119)
  | Vuna_dIr_dModel.C_IrTyDecl_IrRecordDecl (dtb__120, dtb__121, dtb__122, dtb__123) -> (((v_checkTyArityListIn mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__121))) dtb__123)
  | Vuna_dIr_dModel.C_IrTyDecl_IrVariantDecl (dtb__124, dtb__125, dtb__126) -> ((((v_checkDeclCtorSlots mc0) dtb__124) dtb__125) dtb__126)
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vuna/Ir/Validate.vuna"
let rec v_validateTyDeclsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__127, dtb__128) -> ((Base_dCheck.v_bind ((v_checkDeclSlots mc0) dtb__127)) (fun (_u : int) -> ((v_validateTyDeclsGo mc0) dtb__128)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Ir/Validate.vuna"
let v_validateTyDecls = (fun (decls : Vuna_dIr_dModel.t_IrTyDecl Core.t_List) -> ((v_validateTyDeclsGo decls) decls))

# 421 "Vuna/Ir/Validate.vuna"
let v_scopedFuelOf = (fun (body : Vuna_dIr_dModel.t_Ir) -> ((8 * (Vuna_dIr_dModel.v_irSize body)) + 64))

# 464 "Vuna/Ir/Validate.vuna"
let v_maybeAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (Core.C_List__x58__x58_ (dtb__129, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Ir/Validate.vuna"
let[@tail_mod_cons] rec v_altWork = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__130, dtb__131) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Vuna_dIr_dModel.v_irAltBindersOf dtb__130)) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.v_irAltBodyOf dtb__130) }, ((v_altWork mc0) dtb__131)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 437 "Vuna/Ir/Validate.vuna"
let v_scopedChildren = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__132) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__133) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__134) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__135) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__136) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__137) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__138) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__139) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__139 }, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__144 }, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__145) -> ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic a) })) dtb__145)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__146, dtb__147, dtb__148, dtb__149, dtb__150) -> ((B_dData_dList.v_append (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 }, Core.C_List_Nil))) ((B_dData_dList.v_append ((v_altWork mc0) (v_maybeAlts dtb__148))) ((B_dData_dList.v_append ((v_altWork mc0) (v_maybeAlts dtb__149))) ((v_altWork mc0) (v_maybeAlts dtb__150)))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__151, dtb__152, dtb__153, dtb__154) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__153 }, ((v_altWork mc0) dtb__154)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__155, dtb__156, dtb__157) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__155 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__156 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__157 }, Core.C_List_Nil))))))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__158, dtb__159, dtb__160) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__160 }, Core.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__161, dtb__162, dtb__163) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__161) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__163 }, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__164, dtb__165, dtb__166) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__165 }, (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__164) mc0); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__166 }, Core.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__167, dtb__168, dtb__169) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__169 }, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__170, dtb__171) -> ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic a) })) dtb__171)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__172, dtb__173, dtb__174, dtb__175) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 }, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__174)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__176, dtb__177, dtb__178, dtb__179) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__176 }, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__180, dtb__181, dtb__182, dtb__183) -> ((B_dData_dList.v_map (fun (a : Vuna_dIr_dModel.t_Ir) -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic a) })) dtb__183)
  | _ -> failwith "DT: impossible branch"
))

# 477 "Vuna/Ir/Validate.vuna"
let v_sameBinder = Vuna_dIr_dModel.v_sameBinderId

# 473 "Vuna/Ir/Validate.vuna"
let rec v_memBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__184, dtb__185) -> (if ((v_sameBinder mc0) dtb__184) then true else ((v_memBinder mc0) dtb__185))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 424 "Vuna/Ir/Validate.vuna"
let rec v_checkScopedWork = (fun (fuel : int) (work : (Vuna_dIr_dModel.t_IrBinder Core.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "ir-scope") else (let nd_uscrut2 = work in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__186, dtb__187) -> (match dtb__186 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__189 } -> (match dtb__189 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__190) -> (if (dtb__190).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (Base_dDiagnostic.v_icInternal "erased binder reached runtime IR") else (if ((v_memBinder dtb__190) dtb__188) then ((v_checkScopedWork (fuel - 1)) dtb__187) else (Base_dDiagnostic.v_icInternal "IR variable references a binder outside its scope")))
  | _ -> ((v_checkScopedWork (fuel - 1)) ((B_dData_dList.v_append ((v_scopedChildren dtb__188) dtb__189)) dtb__187))
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))))

# 411 "Vuna/Ir/Validate.vuna"
let rec v_checkScopedDefs = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__191, dtb__192) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__191) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_checkScopedDefs dtb__192)
  | B_dData_dMaybe.C_Maybe_Just (dtb__193) -> ((Base_dCheck.v_bind ((v_checkScopedWork ((v_scopedFuelOf dtb__193) + 1)) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 }, Core.C_List_Nil)))) (fun (_u : int) -> (v_checkScopedDefs dtb__192)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Ir/Validate.vuna"
let v_checkScopedUnit = (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (v_checkScopedDefs ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups)))

# 25 "Vuna/Ir/Validate.vuna"
let v_validateUnit = (fun (shared : Vuna_dIr_dModel.t_IrShared) (u : Vuna_dIr_dModel.t_IrUnit) -> (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (let nameTbl = (B_dContainer_dHashMap.v_ofNames ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs)) in ((Base_dCheck.v_bind (Vuna_dIr_dAnalysis.v_checkUniqueDefNames defs)) (fun (_u : int) -> ((Base_dCheck.v_bind ((v_checkGroupOrder (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) nameTbl)) (fun (_u : int) -> ((Base_dCheck.v_bind (v_checkSymbolRefs (Vuna_dIr_dRuntimeContract.v_irSymbolsOfUnit u))) (fun (_u : int) -> ((Base_dCheck.v_bind (v_checkScopedUnit u)) (fun (_u : int) -> ((Base_dCheck.v_bind (v_validateTyDecls (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls)) (fun (_u : int) -> (((v_checkBinderTys shared) (u).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls) defs))))))))))))))

# 92 "Vuna/Ir/Validate.vuna"
let v_validateProgram = (fun (p : Vuna_dIr_dModel.t_IrProgram) -> (let u = (p).Vuna_dIr_dModel.f_IrProgram_irProgUnit in (let shared = (p).Vuna_dIr_dModel.f_IrProgram_irProgShared in (let defs = ((B_dData_dList.v_concatMap Vuna_dIr_dModel.v_irGroupDefs) (u).Vuna_dIr_dModel.f_IrUnit_irUnitGroups) in (match (u).Vuna_dIr_dModel.f_IrUnit_irUnitEntry with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_validateUnit shared) u)
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> (if ((B_dData_dList.v_memName (dtb__194).Vuna_dIr_dModel.f_IrEntry_irEntryMain) ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs)) then ((v_validateUnit shared) u) else (Base_dDiagnostic.v_icInternal (String.concat "" ["IR entry references an undefined main: `"; (dtb__194).Vuna_dIr_dModel.f_IrEntry_irEntryMain; "`"])))
  | _ -> failwith "DT: impossible branch"
)))))

# 407 "Vuna/Ir/Validate.vuna"
let v_validateScopedDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((Base_dCheck.v_bind (Vuna_dIr_dAnalysis.v_checkUniqueDefNames defs)) (fun (_u : int) -> (v_checkScopedDefs defs))))
