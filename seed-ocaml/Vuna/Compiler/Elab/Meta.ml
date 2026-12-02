open Vuna_runtime
type t_ValueEntry = C_ValueEntry_VECtor of (Elab_dTypes.t_DtCtor) | C_ValueEntry_VEDef of (Core_dTerm.t_Term)
and t_DataHead = { f_DataHead_dataHeadName : string; f_DataHead_dataHeadKind : Core_dTerm.t_Term; f_DataHead_dataHeadArity : int }

# 32 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_hasNoExplicitPiFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VPi (dtb__0, dtb__1, dtb__2, dtb__3, dtb__4) -> (if dtb__1 then (((v_hasNoExplicitPiFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__4) ((Elab_dTypes.v_forceVal ec) dtb__3))) else false)
  | _ -> true
))))

# 29 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasNoExplicitPi = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_hasNoExplicitPiFuel 128) ec) v))

# 77 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_zipTeleRigs = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__5; B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf dtb__7) }, ((v_zipTeleRigs dtb__6) dtb__8)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Elab/Meta.vuna"
let v_nullaryCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (metas : Core_dTerm.t_Term B_dData_dList.t_List) -> (if ((B_dData_dList.v_length metas) = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor))) then (Core_dTerm.C_Term_TCon ((Elab_dTypes.v_dtCtorName ctor), ((v_zipTeleRigs metas) (Elab_dTypes.v_dtCtorTelescope ctor)))) else (Core_dTerm.C_Term_TGlobal ((Elab_dTypes.v_dtCtorName ctor)))))

# 84 "Vuna/Compiler/Elab/Meta.vuna"
let v_boolCtorValue = (fun (name : string) -> (if (name = Base_dIntrinsics.v_boolTrueCtor) then (B_dData_dMaybe.C_Maybe_Just (true)) else (if (name = Base_dIntrinsics.v_boolFalseCtor) then (B_dData_dMaybe.C_Maybe_Just (false)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 88 "Vuna/Compiler/Elab/Meta.vuna"
let v_boolCtorTerm = (fun (name : string) -> (let nd_uscrut1 = (v_boolCtorValue name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (if dtb__9 then (Core_dTerm.C_Term_TBool (true)) else (Core_dTerm.C_Term_TBool (false)))
  | _ -> failwith "DT: impossible branch"
)))

# 122 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_lookupSpanPair = (fun (mc0 : int) (mc1 : (int, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dPair.f_Pair_first = dtb__12; B_dData_dPair.f_Pair_second = dtb__13 } -> (if (dtb__12 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__13)) else ((v_lookupSpanPair mc0) dtb__11))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_metaSpanOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VApp (dtb__14, dtb__15) -> ((v_metaSpanOf mc0) dtb__14)
  | Core_dTerm.C_Value_VMeta (dtb__16, dtb__17) -> ((v_lookupSpanPair dtb__16) (Elab_dTypes.v_ecMetaSpans mc0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 126 "Vuna/Compiler/Elab/Meta.vuna"
let v_convEc = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (expected : Core_dTerm.t_Value) (actual : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) expected) actual) with
  | Base_dDiag.C_Check_ErrC (dtb__18) -> (match ((v_metaSpanOf ec) actual) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan dtb__19) dtb__18)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_metaSpanOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (Base_dDiag.C_Check_ErrC (((Base_dDiag.v_withFallbackSpan dtb__20) dtb__18)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC (dtb__18))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_OkC (dtb__21) -> (Base_dDiag.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__21))))
  | _ -> failwith "DT: impossible branch"
))

# 142 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_unsolvedFromGo = (fun (remaining : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) -> (if (remaining <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let i = (stop - remaining) in (match ((Core_dTerm.v_metaLookup i) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (((v_unsolvedFromGo (remaining - 1)) stop) sols)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (i))
  | _ -> failwith "DT: impossible branch"
))))

# 139 "Vuna/Compiler/Elab/Meta.vuna"
let v_unsolvedFrom = (fun (i : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) -> (((v_unsolvedFromGo (stop - i)) stop) sols))

# 153 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memMetaId = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (dtb__23 = mc0) then true else ((v_memMetaId mc0) dtb__24))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_termMetasAll = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__25, dtb__26, dtb__27) -> ((B_dData_dList.v_append (v_termMetasAll dtb__25)) ((B_dData_dList.v_append (v_termMetasAll dtb__26)) (v_termMetasAll dtb__27)))
  | Core_dTerm.C_Term_TBool (dtb__28) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TFloat (dtb__29) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TStr (dtb__30) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TNat (dtb__31) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TInt (dtb__32) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TCase (dtb__33, dtb__34) -> ((B_dData_dList.v_append (v_termMetasAll dtb__33)) ((B_dData_dList.v_concatMap (fun (alt : Core_dTerm.t_CaseAlt) -> (v_termMetasAll (Core_dTerm.v_caseAltBody alt)))) dtb__34))
  | Core_dTerm.C_Term_TRecUpd (dtb__35, dtb__36, dtb__37, dtb__38, dtb__39) -> ((B_dData_dList.v_append (v_termMetasAll dtb__35)) (v_termMetasAll dtb__39))
  | Core_dTerm.C_Term_TProj (dtb__40, dtb__41, dtb__42, dtb__43, dtb__44) -> (v_termMetasAll dtb__40)
  | Core_dTerm.C_Term_TRecord (dtb__45, dtb__46) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (v_termMetasAll (B_dData_dPair.v_firstOf (Obj.magic p))))) dtb__46)
  | Core_dTerm.C_Term_TMk (dtb__47, dtb__48) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (v_termMetasAll (B_dData_dPair.v_firstOf (Obj.magic p))))) dtb__48)
  | Core_dTerm.C_Term_TCon (dtb__49, dtb__50) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (v_termMetasAll (B_dData_dPair.v_firstOf (Obj.magic p))))) dtb__50)
  | Core_dTerm.C_Term_TApp (dtb__51, dtb__52, dtb__53) -> ((B_dData_dList.v_append (v_termMetasAll dtb__51)) (v_termMetasAll dtb__52))
  | Core_dTerm.C_Term_TLam (dtb__54, dtb__55, dtb__56, dtb__57, dtb__58) -> (let tys = (let nd_uscrut6 = dtb__56 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match dtb__59 with
  | { B_dData_dPair.f_Pair_first = dtb__60; B_dData_dPair.f_Pair_second = dtb__61 } -> (match dtb__61 with
  | { B_dData_dPair.f_Pair_first = dtb__62; B_dData_dPair.f_Pair_second = dtb__63 } -> ((B_dData_dList.v_append (v_termMetasAllMaybe dtb__62)) (v_termMetasAllMaybe dtb__63))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_termMetasAll dtb__58)))
  | Core_dTerm.C_Term_TPi (dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> ((B_dData_dList.v_append (v_termMetasAll dtb__67)) (v_termMetasAll dtb__68))
  | Core_dTerm.C_Term_TType (dtb__69) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__70) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__71, dtb__72, dtb__73) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__74) -> (B_dData_dList.C_List__x58__x58_ (dtb__74, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 221 "Vuna/Compiler/Elab/Meta.vuna"
and v_termMetasAllMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (v_termMetasAll dtb__75)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_termMetasRuntime = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__76, dtb__77, dtb__78) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__76)) ((B_dData_dList.v_append (v_termMetasRuntime dtb__77)) (v_termMetasRuntime dtb__78)))
  | Core_dTerm.C_Term_TBool (dtb__79) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TFloat (dtb__80) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TStr (dtb__81) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TNat (dtb__82) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TInt (dtb__83) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TCase (dtb__84, dtb__85) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__84)) ((B_dData_dList.v_concatMap (fun (alt : Core_dTerm.t_CaseAlt) -> (v_termMetasRuntime (Core_dTerm.v_caseAltBody alt)))) dtb__85))
  | Core_dTerm.C_Term_TRecUpd (dtb__86, dtb__87, dtb__88, dtb__89, dtb__90) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__86)) (v_termMetasRuntime dtb__90))
  | Core_dTerm.C_Term_TProj (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> (v_termMetasRuntime dtb__91)
  | Core_dTerm.C_Term_TRecord (dtb__96, dtb__97) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (if (Core_dTerm.v_rigIsErased (B_dData_dPair.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dPair.v_firstOf p))))) dtb__97)
  | Core_dTerm.C_Term_TMk (dtb__98, dtb__99) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (if (Core_dTerm.v_rigIsErased (B_dData_dPair.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dPair.v_firstOf p))))) dtb__99)
  | Core_dTerm.C_Term_TCon (dtb__100, dtb__101) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> (if (Core_dTerm.v_rigIsErased (B_dData_dPair.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dPair.v_firstOf p))))) dtb__101)
  | Core_dTerm.C_Term_TApp (dtb__102, dtb__103, dtb__104) -> (if (Core_dTerm.v_rigIsErased dtb__104) then (v_termMetasRuntime dtb__102) else ((B_dData_dList.v_append (v_termMetasRuntime dtb__102)) (v_termMetasRuntime dtb__103)))
  | Core_dTerm.C_Term_TLam (dtb__105, dtb__106, dtb__107, dtb__108, dtb__109) -> (v_termMetasRuntime dtb__109)
  | Core_dTerm.C_Term_TPi (dtb__110, dtb__111, dtb__112, dtb__113, dtb__114) -> ((B_dData_dList.v_append (v_termMetasAll dtb__113)) (v_termMetasAll dtb__114))
  | Core_dTerm.C_Term_TType (dtb__115) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__116) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__117, dtb__118, dtb__119) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__120) -> (B_dData_dList.C_List__x58__x58_ (dtb__120, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Meta.vuna"
let v_relevantMetas = (fun (ec : Elab_dTypes.t_Ec) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair) -> (v_termMetasRuntime (B_dData_dPair.v_secondOf (Obj.magic d))))) (Elab_dTypes.v_ecDefs ec))) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_concatMap v_termMetasAll) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorType) (Elab_dTypes.v_dtDataCtors d))))) (Elab_dTypes.v_ecDatas ec))))

# 225 "Vuna/Compiler/Elab/Meta.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 228 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_globalLookup = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (match dtb__121 with
  | { B_dData_dPair.f_Pair_first = dtb__123; B_dData_dPair.f_Pair_second = dtb__124 } -> (if (mc0 = dtb__123) then (B_dData_dMaybe.C_Maybe_Just (dtb__124)) else ((v_globalLookup mc0) dtb__122))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Meta.vuna"
let v_globalsLookup = (fun (name : string) (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecGlobalsTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> (B_dData_dMaybe.C_Maybe_Just (dtb__125))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (ec).Elab_dTypes.f_Ec_ecGlobalsComplete then B_dData_dMaybe.C_Maybe_Nothing else ((v_globalLookup name) globals))
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Meta.vuna"
let v_globalsTableOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) globals) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 251 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memSig = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> (match dtb__126 with
  | { B_dData_dPair.f_Pair_first = dtb__128; B_dData_dPair.f_Pair_second = dtb__129 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) dtb__128) mc1) then true else (((v_memSig _uctx0) dtb__127) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memDefName = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dPair.f_Pair_first = dtb__132; B_dData_dPair.f_Pair_second = dtb__133 } -> (if (dtb__132 = mc0) then true else ((v_memDefName mc0) dtb__131))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectSigsInto = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (match dtb__134 with
  | Frontend_dAst.C_Decl_DSig (dtb__136, dtb__137, dtb__138, dtb__139) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__136) dtb__137) dtb__138) (Frontend_dAst.v_nodeRefSpan dtb__139)) dtb__135)
  | Frontend_dAst.C_Decl_DAxiom (dtb__140, dtb__141, dtb__142) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__140) B_dData_dList.C_List_Nil) dtb__141) (Frontend_dAst.v_nodeRefSpan dtb__142)) dtb__135)
  | Frontend_dAst.C_Decl_DExtern (dtb__143, dtb__144, dtb__145, dtb__146) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__143) B_dData_dList.C_List_Nil) dtb__145) (Frontend_dAst.v_nodeRefSpan dtb__146)) dtb__135)
  | Frontend_dAst.C_Decl_DFun (dtb__147, dtb__148, dtb__149, dtb__150) -> (if (Elab_dPrelude.v_redeclareBannedName dtb__147) then (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__150)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__147))) dtb__147) else ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__135))
  | Frontend_dAst.C_Decl_DData (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__135)
  | Frontend_dAst.C_Decl_DRecord (dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__135)
  | Frontend_dAst.C_Decl_DClass (dtb__168, dtb__169, dtb__170, dtb__171, dtb__172) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__135)
  | Frontend_dAst.C_Decl_DInstance (dtb__173, dtb__174, dtb__175, dtb__176) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__135)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))
# 300 "Vuna/Compiler/Elab/Meta.vuna"
and v_collectSigOne = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (paramKinds : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dPair.t_Pair B_dData_dList.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : (string, (Frontend_dAst.t_Expr B_dData_dList.t_List, (Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) (name : string) (ctx : Frontend_dAst.t_Expr B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) (rest : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (Elab_dPrelude.v_redeclareBannedName name) then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (name))) name) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) seen) then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_DuplicateSignature (name))) name) else ((((((v_collectSigsInto banned) preludeBanned) paramKinds) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) true) seen)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = name; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ctx; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (((((((Elab_dSig.v_quantifyTopSigCtxCachedKinds (Elab_dSig.v_modulePrefixOf name)) banned) preludeBanned) paramKinds) ctx) ty) sp); B_dData_dPair.f_Pair_second = sp } } }, acc))) rest))))

# 259 "Vuna/Compiler/Elab/Meta.vuna"
let v_collectSigs = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let defined = (Elab_dSig.v_definedNames decls) in (let banned = (Elab_dSig.v_qualifiedBannedTbl defined) in (let preludeBanned = (Elab_dSig.v_topQuantBanned B_dData_dList.C_List_Nil) in ((((((v_collectSigsInto banned) preludeBanned) (Elab_dSig.v_dataParamKindTbl decls)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) decls)))))

# 317 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectDataDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (match dtb__177 with
  | Frontend_dAst.C_Decl_DData (dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188) -> ((v_collectDataDecls dtb__178) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__177; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__188) }, mc1)))
  | Frontend_dAst.C_Decl_DRecord (dtb__189, dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195) -> ((v_collectDataDecls dtb__178) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__177; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__195) }, mc1)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__196, dtb__197, dtb__198) -> ((v_collectDataDecls dtb__178) mc1)
  | Frontend_dAst.C_Decl_DExtern (dtb__199, dtb__200, dtb__201, dtb__202) -> ((v_collectDataDecls dtb__178) mc1)
  | Frontend_dAst.C_Decl_DSig (dtb__203, dtb__204, dtb__205, dtb__206) -> ((v_collectDataDecls dtb__178) mc1)
  | Frontend_dAst.C_Decl_DFun (dtb__207, dtb__208, dtb__209, dtb__210) -> ((v_collectDataDecls dtb__178) mc1)
  | Frontend_dAst.C_Decl_DClass (dtb__211, dtb__212, dtb__213, dtb__214, dtb__215) -> ((v_collectDataDecls dtb__178) mc1)
  | Frontend_dAst.C_Decl_DInstance (dtb__216, dtb__217, dtb__218, dtb__219) -> ((v_collectDataDecls dtb__178) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_dataNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | Frontend_dAst.C_Decl_DData (dtb__222, dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231) -> (B_dData_dList.C_List__x58__x58_ (dtb__222, (v_dataNamesOf dtb__221)))
  | Frontend_dAst.C_Decl_DRecord (dtb__232, dtb__233, dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> (B_dData_dList.C_List__x58__x58_ (dtb__232, (v_dataNamesOf dtb__221)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__239, dtb__240, dtb__241) -> (v_dataNamesOf dtb__221)
  | Frontend_dAst.C_Decl_DExtern (dtb__242, dtb__243, dtb__244, dtb__245) -> (v_dataNamesOf dtb__221)
  | Frontend_dAst.C_Decl_DSig (dtb__246, dtb__247, dtb__248, dtb__249) -> (v_dataNamesOf dtb__221)
  | Frontend_dAst.C_Decl_DFun (dtb__250, dtb__251, dtb__252, dtb__253) -> (v_dataNamesOf dtb__221)
  | Frontend_dAst.C_Decl_DClass (dtb__254, dtb__255, dtb__256, dtb__257, dtb__258) -> (v_dataNamesOf dtb__221)
  | Frontend_dAst.C_Decl_DInstance (dtb__259, dtb__260, dtb__261, dtb__262) -> (v_dataNamesOf dtb__221)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Elab/Meta.vuna"
let v_nonEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_kindDomainWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__265, dtb__266, dtb__267, dtb__268, dtb__269) -> (if (v_kindDomainWellFormed dtb__268) then (v_kindDomainWellFormed dtb__269) else false)
  | Core_dTerm.C_Term_TType (dtb__270) -> ((Core_dTerm.v_levelToInt dtb__270) >= 0)
  | _ -> true
))

# 359 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_kindWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__271) -> ((Core_dTerm.v_levelToInt dtb__271) >= 0)
  | Core_dTerm.C_Term_TPi (dtb__272, dtb__273, dtb__274, dtb__275, dtb__276) -> (if (v_kindDomainWellFormed dtb__275) then (v_kindWellFormed dtb__276) else false)
  | _ -> false
))

# 372 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_splitKind = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__277, dtb__278, dtb__279, dtb__280, dtb__281) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__277; B_dData_dPair.f_Pair_second = dtb__279 }, (v_splitKind dtb__281)))
  | _ -> B_dData_dList.C_List_Nil
))

# 376 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dtDataLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (if ((Elab_dTypes.v_dtDataName dtb__282) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__282)) else ((v_dtDataLookup mc0) dtb__283))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCtorIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (if ((Elab_dTypes.v_dtCtorName dtb__284) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__284)) else ((v_findCtorIn mc0) dtb__285))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dtCtorLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (match ((v_findCtorIn mc0) (Elab_dTypes.v_dtDataCtors dtb__286)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> (B_dData_dMaybe.C_Maybe_Just (dtb__288))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtCtorLookup mc0) dtb__287)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Elab/Meta.vuna"
let v_dtCtorLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ec).Elab_dTypes.f_Ec_ecCtorTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (B_dData_dMaybe.C_Maybe_Just (dtb__289))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Elab_dTypes.v_ecCtorIndexComplete ec) then B_dData_dMaybe.C_Maybe_Nothing else ((v_dtCtorLookup name) (Elab_dTypes.v_ecDatas ec)))
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataFamilyName = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLevelGlobal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (v_kindWellFormed dtb__291)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 425 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeName = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (if (((v_isTypeLevelGlobal globals) ec) name) then true else ((v_isDataFamilyName ec) name)))

# 432 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataShortNameOf = (fun (name : string) -> (Base_dSource.v_lastSeg name))

# 436 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeNameOfDualCtor = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (if ((Base_dSource.v_prefixOfName name) = "") then B_dData_dMaybe.C_Maybe_Nothing else (let fam = (Base_dSource.v_prefixOfName name) in (if ((v_dataShortNameOf fam) = (Base_dSource.v_lastSeg name)) then (match ((v_dtDataLookup fam) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (B_dData_dMaybe.C_Maybe_Just (fam))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))))

# 449 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyNameOf = (fun (ec : Elab_dTypes.t_Ec) (target : string) -> (match ((v_dtCtorLookupEc ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__293)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_expectedFamilyOfFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__294) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__295, dtb__296, dtb__297) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VBool (dtb__298) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VStr (dtb__299) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNat (dtb__300) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VInt (dtb__301) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__302, dtb__303, dtb__304, dtb__305, dtb__306) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__307, dtb__308) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCon (dtb__309, dtb__310) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__311, dtb__312) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__313, dtb__314) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNeutral (dtb__315) -> (match dtb__315 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__316, dtb__317) -> (B_dData_dMaybe.C_Maybe_Just (dtb__316))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VLam (dtb__318, dtb__319, dtb__320) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VType (dtb__321) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VPi (dtb__322, dtb__323, dtb__324, dtb__325, dtb__326) -> (((v_expectedFamilyOfFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__326) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_over", 0, B_dData_dList.C_List_Nil))))))
  | _ -> failwith "DT: impossible branch"
))))

# 456 "Vuna/Compiler/Elab/Meta.vuna"
let v_expectedFamilyOf = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_expectedFamilyOfFuel 64) ec) v))

# 484 "Vuna/Compiler/Elab/Meta.vuna"
let v_overCandidatesText = (fun (targets : string B_dData_dList.t_List) -> ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map Frontend_dAst.v_ctorDisplayName) targets)))

# 488 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dualFamilyOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__327, dtb__328) -> (match ((v_dtCtorLookupEc mc0) dtb__327) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> (if ((v_dataShortNameOf (Elab_dTypes.v_dtCtorFamily dtb__329)) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__329))) else (((v_dualFamilyOf mc0) mc1) dtb__328))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dualFamilyOf mc0) mc1) dtb__328)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyIs = (fun (ec : Elab_dTypes.t_Ec) (target : string) (fam : string) -> (match ((v_ctorFamilyNameOf ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (dtb__330 = fam)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 507 "Vuna/Compiler/Elab/Meta.vuna"
let v_candidatesInFamily = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_ctorFamilyIs mc0) t) dtb__331))) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 539 "Vuna/Compiler/Elab/Meta.vuna"
let v_defaultOrOver = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__332, dtb__333) -> (match dtb__333 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__332))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
))

# 523 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtorGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__334) -> (let nd_uscrut7 = (((v_candidatesInFamily mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__334))) mc4) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (match dtb__336 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__335))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 548 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeHeadLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__337) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__337)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_isTypeLevelGlobal globals) ec) name) then (((v_globalsLookup name) globals) ec) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (((v_typeHeadLookup globals) ec) name))

# 565 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VECtor (dtb__338))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VEDef (dtb__339))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 579 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_teleOf = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__340, (B_dData_dList.v_length mc1), B_dData_dList.C_List_Nil)))) in (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__340; B_dData_dPair.f_Pair_second = dtb__342 }, ((v_teleOf dtb__344) (B_dData_dList.C_List__x58__x58_ (v, mc1))))))
  | _ -> B_dData_dList.C_List_Nil
))

# 576 "Vuna/Compiler/Elab/Meta.vuna"
let v_teleOfType = (fun (ty : Core_dTerm.t_Term) -> ((v_teleOf ty) B_dData_dList.C_List_Nil))

# 587 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_spineOfType = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TGlobal (dtb__345) -> { B_dData_dPair.f_Pair_first = dtb__345; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
  | Core_dTerm.C_Term_TRecord (dtb__346, dtb__347) -> { B_dData_dPair.f_Pair_first = dtb__346; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map B_dData_dPair.v_firstOf) dtb__347) }
  | Core_dTerm.C_Term_TApp (dtb__348, dtb__349, dtb__350) -> (match (v_spineOfType dtb__348) with
  | { B_dData_dPair.f_Pair_first = dtb__351; B_dData_dPair.f_Pair_second = dtb__352 } -> { B_dData_dPair.f_Pair_first = dtb__351; B_dData_dPair.f_Pair_second = ((B_dData_dList.v_append dtb__352) (B_dData_dList.C_List__x58__x58_ (dtb__349, B_dData_dList.C_List_Nil))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> { B_dData_dPair.f_Pair_first = ""; B_dData_dPair.f_Pair_second = B_dData_dList.C_List_Nil }
))

# 595 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_resultSpine = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__353, dtb__354, dtb__355, dtb__356, dtb__357) -> (v_resultSpine dtb__357)
  | _ -> (v_spineOfType mc0)
))

# 620 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkFuelMax = 1000000

# 612 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkTerm = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dObs.v_obsCountAt 2) "vuna.counter.meta.zonk") 1) in ((((Core_dEval.v_substSolvedMetasAtTblFuel v_zonkFuelMax) (Elab_dTypes.v_ecSolTbl ec)) depth) t)))

# 626 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVar = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.v_hasNegativeVar t))

# 629 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVarArgs = (fun (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Core_dTerm.v_anyNegativeVarArgs args))

# 632 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVarAlts = (fun (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Core_dTerm.v_anyNegativeVarAlts alts))

# 640 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_prependFamParams = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__358, dtb__359, dtb__360, dtb__361, dtb__362) -> (match dtb__361 with
  | Core_dTerm.C_Term_TType (dtb__363) -> (Frontend_dAst.C_Expr_EPi (dtb__358, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef mc2))), (((v_prependFamParams dtb__362) mc1) mc2), (Frontend_dAst.v_detachedNodeRef mc2)))
  | _ -> mc1
)
  | _ -> mc1
))

# 655 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__364, dtb__365, dtb__366, dtb__367, dtb__368) -> (v_dropParams dtb__368)
  | _ -> mc0
))

# 659 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_ctorGlobals = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__369, dtb__370) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName dtb__369); B_dData_dPair.f_Pair_second = (Elab_dTypes.v_dtCtorType dtb__369) }, (v_ctorGlobals dtb__370)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 669 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_lookupDataHead = (fun (mc0 : string) (mc1 : t_DataHead B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__371, dtb__372) -> (if ((dtb__371).f_DataHead_dataHeadName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (dtb__371).f_DataHead_dataHeadKind; B_dData_dPair.f_Pair_second = (dtb__371).f_DataHead_dataHeadArity })) else ((v_lookupDataHead mc0) dtb__372))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 685 "Vuna/Compiler/Elab/Meta.vuna"
let v_dictTypeName = (fun (cname : string) -> ("Dict_" ^ cname))

# 688 "Vuna/Compiler/Elab/Meta.vuna"
let v_dictCtorName = (fun (cname : string) -> ("MkDict_" ^ cname))

# 692 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectClassDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__373, dtb__374) -> (match dtb__373 with
  | Frontend_dAst.C_Decl_DClass (dtb__375, dtb__376, dtb__377, dtb__378, dtb__379) -> ((v_collectClassDecls dtb__374) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__373; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__379) }, mc1)))
  | _ -> ((v_collectClassDecls dtb__374) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectInstDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (match dtb__380 with
  | Frontend_dAst.C_Decl_DInstance (dtb__382, dtb__383, dtb__384, dtb__385) -> ((v_collectInstDecls dtb__381) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__380; B_dData_dPair.f_Pair_second = (Frontend_dAst.v_nodeRefSpan dtb__385) }, mc1)))
  | _ -> ((v_collectInstDecls dtb__381) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 707 "Vuna/Compiler/Elab/Meta.vuna"
let v_paramNameOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__386, dtb__387) -> dtb__386
  | B_dData_dList.C_List_Nil -> "_"
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgTermsGo = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TVar (("x" ^ (string_of_int mc2)), (mc1 + ((mc3 - 1) - mc2)), { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dPair.f_Pair_second = dtb__388 }, ((((v_methodArgTermsGo dtb__389) mc1) (mc2 + 1)) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Elab/Meta.vuna"
let v_methodArgTerms = (fun (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) -> ((((v_methodArgTermsGo rigs) nFields) 0) (B_dData_dList.v_length rigs)))

# 722 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgLams = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (Core_dTerm.C_Term_TLam (("x" ^ (string_of_int mc1)), dtb__390, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_methodArgLams dtb__391) (mc1 + 1)) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldVarName = (fun (i : int) -> ("_f" ^ (string_of_int i)))

# 739 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_fieldBinderGoGo = (fun (remaining : int) (n : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_fieldBinderGoGo (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_fieldVarName (n - remaining)); B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_RigOmega }, acc)))))

# 736 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderGo = (fun (n : int) (i : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_fieldBinderGoGo (n - i)) n) acc))

# 733 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderNames = (fun (n : int) -> (((v_fieldBinderGo n) 0) B_dData_dList.C_List_Nil))

# 748 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findClassByMethod = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__392, dtb__393) -> (if ((B_dData_dList.v_memName mc0) ((B_dData_dList.v_map B_dData_dPair.v_firstOf) (dtb__392).Elab_dTypes.f_DtClass_dtClassMethods)) then (B_dData_dMaybe.C_Maybe_Just (dtb__392)) else ((v_findClassByMethod mc0) dtb__393))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_allTeleArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395) -> (match (B_dData_dPair.v_firstOf dtb__394) with
  | Core_dTerm.C_Term_TVar (dtb__396, dtb__397, dtb__398) -> (if (if (dtb__397 >= 0) then (dtb__397 < mc0) else false) then ((v_allTeleArgs mc0) dtb__395) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 760 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInstHead = (fun (n : int) (head : Core_dTerm.t_Term) -> (if (n <= 0) then false else (let nd_uscrut2 = (Elab_dTypes.v_flattenTaggedApp head) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__399) -> (match dtb__399 with
  | { B_dData_dPair.f_Pair_first = dtb__400; B_dData_dPair.f_Pair_second = dtb__401 } -> (if (v_nonEmpty dtb__401) then ((v_allTeleArgs n) dtb__401) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 776 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInst = (fun (mc0 : Elab_dTypes.t_DtInst) -> (match mc0 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__402; Elab_dTypes.f_DtInst_dtInstSym = dtb__403; Elab_dTypes.f_DtInst_dtInstKey = dtb__404; Elab_dTypes.f_DtInst_dtInstTele = dtb__405; Elab_dTypes.f_DtInst_dtInstCtx = dtb__406; Elab_dTypes.f_DtInst_dtInstHead = dtb__407; Elab_dTypes.f_DtInst_dtInstSpan = dtb__408 } -> ((v_isBlanketInstHead (B_dData_dList.v_length dtb__405)) dtb__407)
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vuna/Compiler/Elab/Meta.vuna"
let v_substClassParam = (fun (_upname : string) (arg : Core_dTerm.t_Term) (ty : Core_dTerm.t_Term) -> (((Core_dTerm.v_substVarAt 0) arg) ty))

# 786 "Vuna/Compiler/Elab/Meta.vuna"
let v_litEqName = (fun (tyName : string) -> (if (tyName = Base_dIntrinsics.v_strTypeName) then "bi_eq_str" else "bi_eq_int"))

# 839 "Vuna/Compiler/Elab/Meta.vuna"
let v_isStringImplicitDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__409) -> (match dtb__409 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__410, dtb__411) -> (match dtb__411 with
  | B_dData_dList.C_List_Nil -> (dtb__410 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 845 "Vuna/Compiler/Elab/Meta.vuna"
let v_implicitBinderRig = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isStringImplicitDomain ec) dom) then Core_dTerm.C_Rig_RigOmega else Core_dTerm.C_Rig_Rig0))

# 930 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxItemAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__412, dtb__413) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__412)) else ((v_ctxItemAt (mc0 - 1)) dtb__413))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 857 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderType = (fun (ctx : Elab_dTypes.t_Ctx) (_uec : Elab_dTypes.t_Ec) (lvl : int) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let idx = ((d - lvl) - 1) in (if (lvl < 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (idx < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__414) -> (B_dData_dMaybe.C_Maybe_Just ((((Elab_dTypes.v_varTypeValue ctx) idx) (B_dData_dPair.v_secondOf dtb__414))))
  | _ -> failwith "DT: impossible branch"
))))))

# 956 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfQty = (fun (implicit : bool) (isTypeDom : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (if (if implicit then true else isTypeDom) then Core_dTerm.C_Rig_Rig0 else (let nd_uscrut3 = qty in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__415) -> (match dtb__415 with
  | Frontend_dAst.C_Qty_Q1 -> Core_dTerm.C_Rig_Rig1
  | Frontend_dAst.C_Qty_Q0 -> Core_dTerm.C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))))

# 979 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (if (B_dData_dBool.v_not ((v_isDataFamilyName ec) name)) then (B_dData_dBool.v_not (Base_dIntrinsics.v_isTypeConstructorName name)) else false))

# 995 "Vuna/Compiler/Elab/Meta.vuna"
let v_isUniverseValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VType (dtb__416) -> true
  | _ -> false
))

# 986 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isFamilyKindFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__417, dtb__418, dtb__419, dtb__420, dtb__421) -> (if (B_dData_dBool.v_not (v_isUniverseValue dtb__420)) then true else ((v_isFamilyKindFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__421) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__417, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 983 "Vuna/Compiler/Elab/Meta.vuna"
let v_isFamilyKindValue = (fun (v : Core_dTerm.t_Value) -> ((v_isFamilyKindFuel 64) v))

# 1017 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueHasImplicitPiFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__422, dtb__423, dtb__424, dtb__425, dtb__426) -> (if dtb__423 then true else ((v_valueHasImplicitPiFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__426) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__422, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1014 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueHasImplicitPi = (fun (v : Core_dTerm.t_Value) -> ((v_valueHasImplicitPiFuel 64) v))

# 1068 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeishValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VMeta (dtb__427, dtb__428) -> true
  | Core_dTerm.C_Value_VNeutral (dtb__429) -> true
  | Core_dTerm.C_Value_VPi (dtb__430, dtb__431, dtb__432, dtb__433, dtb__434) -> true
  | Core_dTerm.C_Value_VType (dtb__435) -> true
  | _ -> false
))

# 1075 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__436, dtb__437) -> (if (dtb__436 = mc0) then true else ((v_memLevel mc0) dtb__437))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueOpaqueGo = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match (forceV v) with
  | Core_dTerm.C_Value_VType (dtb__438) -> false
  | Core_dTerm.C_Value_VMeta (dtb__439, dtb__440) -> metaOpaque
  | Core_dTerm.C_Value_VNeutral (dtb__441) -> (match dtb__441 with
  | Core_dTerm.C_Neutral_NVar (dtb__442, dtb__443, dtb__444) -> (if (dtb__443 < depth) then (outerNVar dtb__443) else (if ((v_memLevel dtb__443) famLevels) then true else false))
  | Core_dTerm.C_Neutral_NGlobal (dtb__445, dtb__446) -> (if (headOpaque dtb__445) then true else ((((((((v_valueOpaqueTypeSpine fuel) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__446))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__447, dtb__448, dtb__449, dtb__450, dtb__451) -> (let fam2 = (if (v_isFamilyKindValue (forceV dtb__450)) then (B_dData_dList.C_List__x58__x58_ (depth, famLevels)) else famLevels) in (if ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__450) then true else ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) (depth + 1)) fam2) ((Core_dEval.v_applyClosure dtb__451) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__447, depth, B_dData_dList.C_List_Nil))))))))
  | Core_dTerm.C_Value_VLam (dtb__452, dtb__453, dtb__454) -> true
  | Core_dTerm.C_Value_VApp (dtb__455, dtb__456) -> true
  | Core_dTerm.C_Value_VCon (dtb__457, dtb__458) -> true
  | Core_dTerm.C_Value_VCase (dtb__459, dtb__460) -> true
  | Core_dTerm.C_Value_VProj (dtb__461, dtb__462, dtb__463, dtb__464, dtb__465) -> true
  | Core_dTerm.C_Value_VInt (dtb__466) -> true
  | Core_dTerm.C_Value_VNat (dtb__467) -> true
  | Core_dTerm.C_Value_VStr (dtb__468) -> true
  | Core_dTerm.C_Value_VBool (dtb__469) -> true
  | Core_dTerm.C_Value_VIf (dtb__470, dtb__471, dtb__472) -> true
  | Core_dTerm.C_Value_VFloat (dtb__473) -> true
  | _ -> failwith "DT: impossible branch"
)))
# 1057 "Vuna/Compiler/Elab/Meta.vuna"
and v_valueOpaqueTypeSpine = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match sp with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__474, dtb__475) -> (if (if (v_isTypeishValue dtb__474) then ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__474) else false) then true else ((((((((v_valueOpaqueTypeSpine (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__475))
  | _ -> failwith "DT: impossible branch"
)))

# 1008 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueOpaqueScoped = (fun (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> ((((((((v_valueOpaqueGo 128) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) v))

# 1080 "Vuna/Compiler/Elab/Meta.vuna"
let v_nvarOpaqueCtx = (fun (ctx : Elab_dTypes.t_Ctx) (lvl : int) -> (let idx = (((Elab_dTypes.v_ctxDepth ctx) - 1) - lvl) in (if (idx < 0) then false else (let nd_uscrut3 = ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__476) -> (match dtb__476 with
  | { B_dData_dPair.f_Pair_first = dtb__477; B_dData_dPair.f_Pair_second = dtb__478 } -> (v_isFamilyKindValue (((Elab_dTypes.v_varTypeValue ctx) idx) dtb__478))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1093 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkValueOnly = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 1096 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyIn = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (v_zonkValueOnly ec)) true) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) v))

# 1110 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyDecl = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) ((v_zonkValueOnly ec) v)))

# 1123 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueRuntimeBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> (if (Core_dTerm.v_rigIsErased rig) then false else (((v_isOpaqueRuntimeTyIn ec) ctx) dom)))

# 1127 "Vuna/Compiler/Elab/Meta.vuna"
let v_castErased = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_primEraseName)), t, Core_dTerm.C_Rig_Rig1)))

# 1178 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueVar = (fun (depth : int) (idxs : int B_dData_dList.t_List) (name : string) (i : int) -> (if (i < depth) then (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })) else (if ((v_memLevel (i - depth)) idxs) then (v_castErased (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))) else (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))))

# 1136 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_wrapOpaqueUsesFuel = (fun (fuel : int) (depth : int) (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TVar (dtb__479, dtb__480, dtb__481) -> ((((v_wrapOpaqueVar depth) idxs) dtb__479) dtb__480)
  | Core_dTerm.C_Term_TGlobal (dtb__482) -> (Core_dTerm.C_Term_TGlobal (dtb__482))
  | Core_dTerm.C_Term_TMeta (dtb__483) -> (Core_dTerm.C_Term_TMeta (dtb__483))
  | Core_dTerm.C_Term_TType (dtb__484) -> (Core_dTerm.C_Term_TType (dtb__484))
  | Core_dTerm.C_Term_TInt (dtb__485) -> (Core_dTerm.C_Term_TInt (dtb__485))
  | Core_dTerm.C_Term_TNat (dtb__486) -> (Core_dTerm.C_Term_TNat (dtb__486))
  | Core_dTerm.C_Term_TStr (dtb__487) -> (Core_dTerm.C_Term_TStr (dtb__487))
  | Core_dTerm.C_Term_TFloat (dtb__488) -> (Core_dTerm.C_Term_TFloat (dtb__488))
  | Core_dTerm.C_Term_TBool (dtb__489) -> (Core_dTerm.C_Term_TBool (dtb__489))
  | Core_dTerm.C_Term_TPi (dtb__490, dtb__491, dtb__492, dtb__493, dtb__494) -> (Core_dTerm.C_Term_TPi (dtb__490, dtb__491, dtb__492, ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__493), ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__494)))
  | Core_dTerm.C_Term_TLam (dtb__495, dtb__496, dtb__497, dtb__498, dtb__499) -> (let slot2 = (let nd_uscrut9 = dtb__497 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__500) -> (match dtb__500 with
  | { B_dData_dPair.f_Pair_first = dtb__501; B_dData_dPair.f_Pair_second = dtb__502 } -> (match dtb__502 with
  | { B_dData_dPair.f_Pair_first = dtb__503; B_dData_dPair.f_Pair_second = dtb__504 } -> (let bt2 = (match dtb__503 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__506) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__506)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__504 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__505)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = dtb__501; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = bt2; B_dData_dPair.f_Pair_second = rt2 } }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__495, dtb__496, slot2, dtb__498, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__499))))
  | Core_dTerm.C_Term_TApp (dtb__507, dtb__508, dtb__509) -> (Core_dTerm.C_Term_TApp (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__507), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__508), dtb__509))
  | Core_dTerm.C_Term_TCon (dtb__510, dtb__511) -> (Core_dTerm.C_Term_TCon (dtb__510, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__511)))
  | Core_dTerm.C_Term_TMk (dtb__512, dtb__513) -> (Core_dTerm.C_Term_TMk (dtb__512, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__513)))
  | Core_dTerm.C_Term_TRecord (dtb__514, dtb__515) -> (Core_dTerm.C_Term_TRecord (dtb__514, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dPair.v_firstOf (Obj.magic p))); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf (Obj.magic p)) })) dtb__515)))
  | Core_dTerm.C_Term_TProj (dtb__516, dtb__517, dtb__518, dtb__519, dtb__520) -> (Core_dTerm.C_Term_TProj (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__516), dtb__517, dtb__518, dtb__519, dtb__520))
  | Core_dTerm.C_Term_TRecUpd (dtb__521, dtb__522, dtb__523, dtb__524, dtb__525) -> (Core_dTerm.C_Term_TRecUpd (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__521), dtb__522, dtb__523, dtb__524, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + (B_dData_dList.v_length dtb__523))) idxs) dtb__525)))
  | Core_dTerm.C_Term_TCase (dtb__526, dtb__527) -> (Core_dTerm.C_Term_TCase (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__526), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_wrapOpaqueAltFuel (fuel - 1)) depth) idxs) alt))) dtb__527)))
  | Core_dTerm.C_Term_TIf (dtb__528, dtb__529, dtb__530) -> (Core_dTerm.C_Term_TIf (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__528), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__529), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__530)))
  | _ -> failwith "DT: impossible branch"
)))
# 1187 "Vuna/Compiler/Elab/Meta.vuna"
and v_wrapOpaqueAltFuel = (fun (mc0 : int) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__531; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__532; Core_dTerm.f_CaseAlt_caseAltBody = dtb__533 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__531; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__532; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_wrapOpaqueUsesFuel (mc0 - 1)) (mc1 + (B_dData_dList.v_length dtb__532))) mc2) dtb__533) }
  | _ -> failwith "DT: impossible branch"
))

# 1133 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueUses = (fun (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_wrapOpaqueUsesFuel 512) 0) idxs) t))

# 1224 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataLinearName = (fun (ec : Elab_dTypes.t_Ec) (g : string) -> (match ((v_dtDataLookup g) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__534) -> (Elab_dTypes.v_dtDataLinear dtb__534)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1230 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorLinearName = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> ((v_dataLinearName ec) (Elab_dTypes.v_dtCtorFamily dtb__535))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1195 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__536) -> (match dtb__536 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__537, dtb__538) -> ((v_dataLinearName ec) dtb__537)
  | Core_dTerm.C_Neutral_NVar (dtb__539, dtb__540, dtb__541) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__542, dtb__543) -> ((v_ctorLinearName ec) dtb__542)
  | Core_dTerm.C_Value_VType (dtb__544) -> false
  | Core_dTerm.C_Value_VPi (dtb__545, dtb__546, dtb__547, dtb__548, dtb__549) -> false
  | Core_dTerm.C_Value_VLam (dtb__550, dtb__551, dtb__552) -> false
  | Core_dTerm.C_Value_VMeta (dtb__553, dtb__554) -> false
  | Core_dTerm.C_Value_VApp (dtb__555, dtb__556) -> false
  | Core_dTerm.C_Value_VCase (dtb__557, dtb__558) -> false
  | Core_dTerm.C_Value_VProj (dtb__559, dtb__560, dtb__561, dtb__562, dtb__563) -> false
  | Core_dTerm.C_Value_VInt (dtb__564) -> false
  | Core_dTerm.C_Value_VNat (dtb__565) -> false
  | Core_dTerm.C_Value_VStr (dtb__566) -> false
  | Core_dTerm.C_Value_VBool (dtb__567) -> false
  | Core_dTerm.C_Value_VIf (dtb__568, dtb__569, dtb__570) -> false
  | Core_dTerm.C_Value_VFloat (dtb__571) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1192 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (Elab_dTypes.v_ecHasLinear ec) then (((v_isLinearTypeFuel 64) ec) v) else false))

# 1220 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_anyLinearVals = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__572, dtb__573) -> (if (((v_isLinearTypeFuel mc0) mc1) dtb__572) then true else (((v_anyLinearVals mc0) mc1) dtb__573))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1237 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigForLinearDomain = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (name : string) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then (match rig with
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiag.C_Check_OkC (Core_dTerm.C_Rig_Rig1))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearValueNeedsLinearBinder (name))) name)
) else (Base_dDiag.C_Check_OkC (rig))))

# 1247 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigCaseField = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (rig : Core_dTerm.t_Rig) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else rig))

# 1251 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfLinearValue = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_RigOmega))

# 1258 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxHasLinearItems = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__574, dtb__575) -> (match dtb__574 with
  | { B_dData_dPair.f_Pair_first = dtb__576; B_dData_dPair.f_Pair_second = dtb__577 } -> (if ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) mc3) dtb__577)) then true else ((((v_ctxHasLinearItems mc0) mc1) dtb__575) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1255 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctxHasLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasLinearItems ec) ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0))

# 1268 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_outerScan = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__578, dtb__579, dtb__580) -> (if (if ((((v_outerScan mc0) mc1) mc2) dtb__578) then true else ((((v_outerScan mc0) mc1) mc2) dtb__579)) then true else ((((v_outerScan mc0) mc1) mc2) dtb__580))
  | Core_dTerm.C_Term_TCase (dtb__581, dtb__582) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__581) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__582))
  | Core_dTerm.C_Term_TRecUpd (dtb__583, dtb__584, dtb__585, dtb__586, dtb__587) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__583) then true else ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__585))) dtb__587))
  | Core_dTerm.C_Term_TRecord (dtb__588, dtb__589) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__589)
  | Core_dTerm.C_Term_TProj (dtb__590, dtb__591, dtb__592, dtb__593, dtb__594) -> ((((v_outerScan mc0) mc1) mc2) dtb__590)
  | Core_dTerm.C_Term_TMk (dtb__595, dtb__596) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__596)
  | Core_dTerm.C_Term_TCon (dtb__597, dtb__598) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__598)
  | Core_dTerm.C_Term_TApp (dtb__599, dtb__600, dtb__601) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__599) then true else ((((v_outerScan mc0) mc1) mc2) dtb__600))
  | Core_dTerm.C_Term_TLam (dtb__602, dtb__603, dtb__604, dtb__605, dtb__606) -> ((((v_outerScan mc0) mc1) (mc2 + 1)) dtb__606)
  | Core_dTerm.C_Term_TPi (dtb__607, dtb__608, dtb__609, dtb__610, dtb__611) -> false
  | Core_dTerm.C_Term_TVar (dtb__612, dtb__613, dtb__614) -> (if (dtb__613 > mc2) then (let nd_uscrut7 = ((v_ctxItemAt (dtb__613 - mc2)) (mc1).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__615) -> (match dtb__615 with
  | { B_dData_dPair.f_Pair_first = dtb__616; B_dData_dPair.f_Pair_second = dtb__617 } -> ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) (dtb__613 - mc2)) dtb__617))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
))
# 1290 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanArgs = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__618, dtb__619) -> (match dtb__618 with
  | { B_dData_dPair.f_Pair_first = dtb__620; B_dData_dPair.f_Pair_second = dtb__621 } -> (if ((((v_outerScan mc0) mc1) mc2) dtb__620) then true else ((((v_outerScanArgs mc0) mc1) mc2) dtb__619))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1295 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanAlts = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__622, dtb__623) -> (match dtb__622 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__624; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__625; Core_dTerm.f_CaseAlt_caseAltBody = dtb__626 } -> (if ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__625))) dtb__626) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__623))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1265 "Vuna/Compiler/Elab/Meta.vuna"
let v_termHasOuterLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (t : Core_dTerm.t_Term) -> ((((v_outerScan ec) ctx) 0) t))

# 1303 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLayerValueFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__627) -> true
  | Core_dTerm.C_Value_VPi (dtb__628, dtb__629, dtb__630, dtb__631, dtb__632) -> (if ((v_isTypeLayerValueFuel (fuel - 1)) dtb__631) then ((v_isTypeLayerValueFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__632) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__628, 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__633, dtb__634, dtb__635) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__636) -> false
  | Core_dTerm.C_Value_VMeta (dtb__637, dtb__638) -> false
  | Core_dTerm.C_Value_VApp (dtb__639, dtb__640) -> false
  | Core_dTerm.C_Value_VCon (dtb__641, dtb__642) -> false
  | Core_dTerm.C_Value_VCase (dtb__643, dtb__644) -> false
  | Core_dTerm.C_Value_VProj (dtb__645, dtb__646, dtb__647, dtb__648, dtb__649) -> false
  | Core_dTerm.C_Value_VInt (dtb__650) -> false
  | Core_dTerm.C_Value_VNat (dtb__651) -> false
  | Core_dTerm.C_Value_VStr (dtb__652) -> false
  | Core_dTerm.C_Value_VBool (dtb__653) -> false
  | Core_dTerm.C_Value_VIf (dtb__654, dtb__655, dtb__656) -> false
  | Core_dTerm.C_Value_VFloat (dtb__657) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1300 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLayerValue = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeLayerValueFuel 128) v))

# 949 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeDomain = (fun (v : Core_dTerm.t_Value) -> (v_isTypeLayerValue v))

# 952 "Vuna/Compiler/Elab/Meta.vuna"
let v_piBinderRig = (fun (implicit : bool) (dom : Core_dTerm.t_Value) -> ((Core_dTerm.v_rigOfBinder implicit) (v_isTypeDomain dom)))

# 1325 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataHead = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__658) -> (match dtb__658 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__659, dtb__660) -> (match ((v_dtDataLookup dtb__659) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 792 "Vuna/Compiler/Elab/Meta.vuna"
let v_isIndexDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if (v_isTypeDomain dom) then true else ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) ((Elab_dTypes.v_forceVal ec) dom))))

# 850 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderIndexDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (lvl : int) -> (match (((v_neutralBinderType ctx) ec) lvl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> ((v_isIndexDomain ec) dtb__662)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 901 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLikeWithCtx = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__663) -> true
  | Core_dTerm.C_Value_VPi (dtb__664, dtb__665, dtb__666, dtb__667, dtb__668) -> ((((v_isTypeLikeWithCtx (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__668) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("ty", 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VNeutral (dtb__669) -> (match dtb__669 with
  | Core_dTerm.C_Neutral_NVar (dtb__670, dtb__671, dtb__672) -> (match (((v_neutralBinderType ctx) ec) dtb__671) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__673) -> (v_isTypeDomain dtb__673)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__674, dtb__675) -> ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) v)
  | _ -> false
)
  | Core_dTerm.C_Value_VMeta (dtb__676, dtb__677) -> true
  | Core_dTerm.C_Value_VLam (dtb__678, dtb__679, dtb__680) -> false
  | Core_dTerm.C_Value_VApp (dtb__681, dtb__682) -> false
  | Core_dTerm.C_Value_VCon (dtb__683, dtb__684) -> false
  | Core_dTerm.C_Value_VCase (dtb__685, dtb__686) -> false
  | Core_dTerm.C_Value_VProj (dtb__687, dtb__688, dtb__689, dtb__690, dtb__691) -> false
  | Core_dTerm.C_Value_VInt (dtb__692) -> false
  | Core_dTerm.C_Value_VNat (dtb__693) -> false
  | Core_dTerm.C_Value_VStr (dtb__694) -> false
  | Core_dTerm.C_Value_VBool (dtb__695) -> false
  | Core_dTerm.C_Value_VIf (dtb__696, dtb__697, dtb__698) -> false
  | Core_dTerm.C_Value_VFloat (dtb__699) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 876 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isKindWithCtxFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__700) -> true
  | Core_dTerm.C_Value_VPi (dtb__701, dtb__702, dtb__703, dtb__704, dtb__705) -> (if ((((v_isTypeLikeWithCtx fuel) ctx) ec) dtb__704) then ((((v_isKindWithCtxFuel (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__705) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("kind", 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__706, dtb__707, dtb__708) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__709) -> false
  | Core_dTerm.C_Value_VMeta (dtb__710, dtb__711) -> false
  | Core_dTerm.C_Value_VApp (dtb__712, dtb__713) -> false
  | Core_dTerm.C_Value_VCon (dtb__714, dtb__715) -> false
  | Core_dTerm.C_Value_VCase (dtb__716, dtb__717) -> false
  | Core_dTerm.C_Value_VProj (dtb__718, dtb__719, dtb__720, dtb__721, dtb__722) -> false
  | Core_dTerm.C_Value_VInt (dtb__723) -> false
  | Core_dTerm.C_Value_VNat (dtb__724) -> false
  | Core_dTerm.C_Value_VStr (dtb__725) -> false
  | Core_dTerm.C_Value_VBool (dtb__726) -> false
  | Core_dTerm.C_Value_VIf (dtb__727, dtb__728, dtb__729) -> false
  | Core_dTerm.C_Value_VFloat (dtb__730) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 873 "Vuna/Compiler/Elab/Meta.vuna"
let v_isKindWithCtx = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_isKindWithCtxFuel 64) ctx) ec) v))

# 807 "Vuna/Compiler/Elab/Meta.vuna"
let v_isImplicitDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isIndexDomain ec) dom) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__731) -> false
  | Core_dTerm.C_Value_VIf (dtb__732, dtb__733, dtb__734) -> false
  | Core_dTerm.C_Value_VBool (dtb__735) -> false
  | Core_dTerm.C_Value_VStr (dtb__736) -> false
  | Core_dTerm.C_Value_VNat (dtb__737) -> false
  | Core_dTerm.C_Value_VInt (dtb__738) -> false
  | Core_dTerm.C_Value_VProj (dtb__739, dtb__740, dtb__741, dtb__742, dtb__743) -> false
  | Core_dTerm.C_Value_VCase (dtb__744, dtb__745) -> false
  | Core_dTerm.C_Value_VCon (dtb__746, dtb__747) -> false
  | Core_dTerm.C_Value_VApp (dtb__748, dtb__749) -> false
  | Core_dTerm.C_Value_VLam (dtb__750, dtb__751, dtb__752) -> false
  | Core_dTerm.C_Value_VType (dtb__753) -> false
  | Core_dTerm.C_Value_VPi (dtb__754, dtb__755, dtb__756, dtb__757, dtb__758) -> (((v_isKindWithCtx ctx) ec) ((Elab_dTypes.v_forceVal ec) dom))
  | Core_dTerm.C_Value_VNeutral (dtb__759) -> (match dtb__759 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__760, dtb__761) -> (match dtb__761 with
  | B_dData_dList.C_List_Nil -> (dtb__760 = Base_dIntrinsics.v_strTypeName)
  | _ -> (match dtb__759 with
  | Core_dTerm.C_Neutral_NVar (dtb__762, dtb__763, dtb__764) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__763)
  | _ -> false
)
)
  | _ -> (match dtb__759 with
  | Core_dTerm.C_Neutral_NVar (dtb__765, dtb__766, dtb__767) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__766)
  | _ -> false
)
)
  | Core_dTerm.C_Value_VMeta (dtb__768, dtb__769) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 49 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instantiateNullaryCtorFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = ec } })) else (let nd_uscrut4 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VPi (dtb__770, dtb__771, dtb__772, dtb__773, dtb__774) -> (if dtb__771 then (if (((v_isImplicitDomain ctx) ec) dtb__773) then (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dPair.f_Pair_first = dtb__775; B_dData_dPair.f_Pair_second = dtb__776 } -> ((Base_dCommon.v_bind ((((v_instantiateNullaryCtorFuel (fuel - 1)) dtb__776) ctx) ((Core_dEval.v_applyClosure dtb__774) ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__775)))) (fun (p : (Core_dTerm.t_Value, (Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut15 = p in (match nd_uscrut15 with
  | { B_dData_dPair.f_Pair_first = dtb__777; B_dData_dPair.f_Pair_second = dtb__778 } -> (match dtb__778 with
  | { B_dData_dPair.f_Pair_first = dtb__779; B_dData_dPair.f_Pair_second = dtb__780 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = dtb__777; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dList.C_List__x58__x58_ (dtb__775, dtb__779)); B_dData_dPair.f_Pair_second = dtb__780 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = ec } }))) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = ec } })))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = v; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = B_dData_dList.C_List_Nil; B_dData_dPair.f_Pair_second = ec } }))
))))

# 46 "Vuna/Compiler/Elab/Meta.vuna"
let v_instantiateNullaryCtor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> ((((v_instantiateNullaryCtorFuel 64) ec) ctx) v))

# 1335 "Vuna/Compiler/Elab/Meta.vuna"
let v_freshVarValue = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1346 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralHeadName = (fun (mc0 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__781, dtb__782) -> dtb__781
  | Core_dTerm.C_Neutral_NVar (dtb__783, dtb__784, dtb__785) -> dtb__783
  | _ -> failwith "DT: impossible branch"
))

# 1350 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolGlobal = (fun (name : string) -> (Base_dIntrinsics.v_isBoolCanonical name))

# 1342 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolType = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__786) -> (v_isBoolGlobal (v_neutralHeadName dtb__786))
  | _ -> false
))

# 1355 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortVal = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__787) -> true
  | _ -> false
))

# 512 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtor = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__788) -> (if ((v_isSortVal mc0) dtb__788) then (match (((v_dualFamilyOf mc0) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__789) -> (Base_dDiag.C_Check_OkC (dtb__789))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__788)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
) else (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__788)) mc3) mc4))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 1417 "Vuna/Compiler/Elab/Meta.vuna"
let v_mkCtorTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (ctor : Elab_dTypes.t_DtCtor) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match ((Elab_dRepresentation.v_findDtData (Elab_dTypes.v_dtCtorFamily ctor)) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__790) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__790) then (Core_dTerm.C_Term_TMk (g, args)) else (Core_dTerm.C_Term_TCon (g, args)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TCon (g, args))
  | _ -> failwith "DT: impossible branch"
))

# 1440 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_shiftCtorArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__791, dtb__792) -> (match dtb__791 with
  | { B_dData_dPair.f_Pair_first = dtb__793; B_dData_dPair.f_Pair_second = dtb__794 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (((Core_dTerm.v_shift 0) mc0) dtb__793); B_dData_dPair.f_Pair_second = dtb__794 }, ((v_shiftCtorArgs mc0) dtb__792)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1449 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_etaCtorLa = (fun (mc0 : string) (mc1 : int) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__795, dtb__796) -> (match dtb__795 with
  | { B_dData_dPair.f_Pair_first = dtb__797; B_dData_dPair.f_Pair_second = dtb__798 } -> (let binder = (Frontend_dReserved.v_etaBinderName mc1) in (Core_dTerm.C_Term_TLam (binder, dtb__798, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((((v_etaCtorLa mc0) (mc1 + 1)) dtb__796) ((B_dData_dList.v_append mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TVar (binder, (B_dData_dList.v_length dtb__796), { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dPair.f_Pair_second = dtb__798 }, B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TCon (mc0, mc3))
  | _ -> failwith "DT: impossible branch"
))

# 1462 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__799, dtb__800) -> ((v_dropCount (n - 1)) dtb__800)
  | _ -> failwith "DT: impossible branch"
)))

# 1432 "Vuna/Compiler/Elab/Meta.vuna"
let v_etaCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let rest = ((v_dropCount (B_dData_dList.v_length args)) (Elab_dTypes.v_dtCtorTelescope ctor)) in (let k = (B_dData_dList.v_length rest) in ((((v_etaCtorLa (Elab_dTypes.v_dtCtorName ctor)) 0) rest) ((v_shiftCtorArgs k) args)))))

# 1369 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermOf = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__801) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__801)) then (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__801)) else (if ((B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__801)) = 0) then (Core_dTerm.C_Term_TCon (mc1, B_dData_dList.C_List_Nil)) else ((v_etaCtorTerm dtb__801) B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookupEc ec) name)) name))

# 97 "Vuna/Compiler/Elab/Meta.vuna"
let v_inferCtorRef = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (name : string) (tyTerm : Core_dTerm.t_Term) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__802) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__802)) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__802)); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = Elab_dPrelude.v_boolTyValue; B_dData_dPair.f_Pair_second = ec } })) else (let ctorTy = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm) in (if ((v_hasNoExplicitPi ec) ctorTy) then (let nd_uscrut7 = (((v_instantiateNullaryCtor ec) ctx) ctorTy) in (match nd_uscrut7 with
  | Base_dDiag.C_Check_ErrC (dtb__803) -> (Base_dDiag.C_Check_ErrC (dtb__803))
  | Base_dDiag.C_Check_OkC (dtb__804) -> (match dtb__804 with
  | { B_dData_dPair.f_Pair_first = dtb__805; B_dData_dPair.f_Pair_second = dtb__806 } -> (match dtb__806 with
  | { B_dData_dPair.f_Pair_first = dtb__807; B_dData_dPair.f_Pair_second = dtb__808 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_nullaryCtorTerm dtb__802) dtb__807); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__805; B_dData_dPair.f_Pair_second = dtb__808 } }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_ctorRefTermEc ec) name); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ctorTy; B_dData_dPair.f_Pair_second = ec } })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ((v_ctorRefTermEc ec) name); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm); B_dData_dPair.f_Pair_second = ec } }))
  | _ -> failwith "DT: impossible branch"
))

# 1380 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookup name) datas)) name))

# 1471 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_foldAppTerms = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__809, dtb__810) -> (match dtb__809 with
  | { B_dData_dPair.f_Pair_first = dtb__811; B_dData_dPair.f_Pair_second = dtb__812 } -> ((v_foldAppTerms (Core_dTerm.C_Term_TApp (mc0, dtb__811, dtb__812))) dtb__810)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1388 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTermEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__813) -> (match ((v_dtCtorLookupEc mc0) dtb__813) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__814) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__814)) then (v_boolCtorTerm dtb__813) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__814))) then ((((v_mkCtorTerm (Elab_dTypes.v_ecDatas mc0)) dtb__814) dtb__813) mc2) else ((v_etaCtorTerm dtb__814) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__813))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1401 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTerm = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__815) -> (match ((v_dtCtorLookup dtb__815) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__816) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__816)) then (v_boolCtorTerm dtb__815) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__816))) then ((((v_mkCtorTerm mc0) dtb__816) dtb__815) mc2) else ((v_etaCtorTerm dtb__816) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__815))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1487 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__817, dtb__818, dtb__819) -> (match dtb__817 with
  | Frontend_dAst.C_Expr_EVar (dtb__820, dtb__821) -> (if (dtb__820 = "Type") then true else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__822, dtb__823) -> (if (dtb__822 = "Type") then true else false)
  | _ -> false
))

# 1482 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasFamParams = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__824, dtb__825, dtb__826, dtb__827, dtb__828, dtb__829) -> (if (dtb__824 <> "_") then (v_isSortExpr dtb__827) else false)
  | _ -> false
))

# 1493 "Vuna/Compiler/Elab/Meta.vuna"
let v_baseNameOf = (fun (name : string) -> (Base_dSource.v_lastSeg name))

# 1500 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_explicitPiArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__830, dtb__831, dtb__832, dtb__833, dtb__834) -> (if dtb__831 then (v_explicitPiArity dtb__834) else (1 + (v_explicitPiArity dtb__834)))
  | _ -> 0
))

# 1528 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropPis = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__835, dtb__836, dtb__837, dtb__838, dtb__839) -> (v_dropPis dtb__839)
  | _ -> mc0
))

# 1532 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_anyNonVarArg = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__840, dtb__841) -> (match dtb__840 with
  | Core_dTerm.C_Term_TVar (dtb__842, dtb__843, dtb__844) -> (v_anyNonVarArg dtb__841)
  | _ -> true
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1523 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorResultIndexed = (fun (c : Elab_dTypes.t_DtCtor) -> (match (v_resultSpine (v_dropPis (Elab_dTypes.v_dtCtorType c))) with
  | { B_dData_dPair.f_Pair_first = dtb__845; B_dData_dPair.f_Pair_second = dtb__846 } -> (v_anyNonVarArg dtb__846)
  | _ -> failwith "DT: impossible branch"
))

# 1519 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_anyCtorIndexed = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__847, dtb__848) -> (if (v_ctorResultIndexed dtb__847) then true else (v_anyCtorIndexed dtb__848))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1516 "Vuna/Compiler/Elab/Meta.vuna"
let v_familyIndexed = (fun (d : Elab_dTypes.t_DtData) -> (v_anyCtorIndexed (Elab_dTypes.v_dtDataCtors d)))

# 1507 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyTable = (fun (ec : Elab_dTypes.t_Ec) -> ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtDataName d); B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dBool.v_not (v_familyIndexed d)); B_dData_dPair.f_Pair_second = ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName c); B_dData_dPair.f_Pair_second = (v_explicitPiArity (Elab_dTypes.v_dtCtorType c)) })) (Elab_dTypes.v_dtDataCtors d)) } })) (Elab_dTypes.v_ecDatas ec)))

# 1540 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCatchAllBody = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__849, dtb__850) -> (match dtb__849 with
  | { B_dData_dPair.f_Pair_first = dtb__851; B_dData_dPair.f_Pair_second = dtb__852 } -> (match dtb__851 with
  | Frontend_dAst.C_Pat_PCon (dtb__853, dtb__854, dtb__855) -> (v_findCatchAllBody dtb__850)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (dtb__852))
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadName = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__856; f_DataHead_dataHeadKind = dtb__857; f_DataHead_dataHeadArity = dtb__858 } -> dtb__856
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadKind = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__859; f_DataHead_dataHeadKind = dtb__860; f_DataHead_dataHeadArity = dtb__861 } -> dtb__860
  | _ -> failwith "DT: impossible branch"
))

# 666 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadArity = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__862; f_DataHead_dataHeadKind = dtb__863; f_DataHead_dataHeadArity = dtb__864 } -> dtb__864
  | _ -> failwith "DT: impossible branch"
))
