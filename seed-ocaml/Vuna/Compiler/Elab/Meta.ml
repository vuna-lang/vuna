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
let[@tail_mod_cons] rec v_zipTeleRigs = (fun (mc0 : Core_dTerm.t_Term B_dData_dList.t_List) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__5; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__7) }, ((v_zipTeleRigs dtb__6) dtb__8)))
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
let rec v_lookupSpanPair = (fun (mc0 : int) (mc1 : (int, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> (if (dtb__12 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__13)) else ((v_lookupSpanPair mc0) dtb__11))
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
  | Core_dTerm.C_Term_TRecord (dtb__45, dtb__46) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (v_termMetasAll (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) dtb__46)
  | Core_dTerm.C_Term_TMk (dtb__47, dtb__48) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (v_termMetasAll (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) dtb__48)
  | Core_dTerm.C_Term_TCon (dtb__49, dtb__50) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (v_termMetasAll (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))))) dtb__50)
  | Core_dTerm.C_Term_TApp (dtb__51, dtb__52, dtb__53) -> ((B_dData_dList.v_append (v_termMetasAll dtb__51)) (v_termMetasAll dtb__52))
  | Core_dTerm.C_Term_TLam (dtb__54, dtb__55, dtb__56, dtb__57, dtb__58) -> (let tys = (let nd_uscrut6 = dtb__56 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__60; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__61; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__62 } -> ((B_dData_dList.v_append (v_termMetasAllMaybe dtb__61)) (v_termMetasAllMaybe dtb__62))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_termMetasAll dtb__58)))
  | Core_dTerm.C_Term_TPi (dtb__63, dtb__64, dtb__65, dtb__66, dtb__67) -> ((B_dData_dList.v_append (v_termMetasAll dtb__66)) (v_termMetasAll dtb__67))
  | Core_dTerm.C_Term_TType (dtb__68) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__69) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__70, dtb__71, dtb__72) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__73) -> (B_dData_dList.C_List__x58__x58_ (dtb__73, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 221 "Vuna/Compiler/Elab/Meta.vuna"
and v_termMetasAllMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__74) -> (v_termMetasAll dtb__74)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 164 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_termMetasRuntime = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__75, dtb__76, dtb__77) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__75)) ((B_dData_dList.v_append (v_termMetasRuntime dtb__76)) (v_termMetasRuntime dtb__77)))
  | Core_dTerm.C_Term_TBool (dtb__78) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TFloat (dtb__79) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TStr (dtb__80) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TNat (dtb__81) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TInt (dtb__82) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TCase (dtb__83, dtb__84) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__83)) ((B_dData_dList.v_concatMap (fun (alt : Core_dTerm.t_CaseAlt) -> (v_termMetasRuntime (Core_dTerm.v_caseAltBody alt)))) dtb__84))
  | Core_dTerm.C_Term_TRecUpd (dtb__85, dtb__86, dtb__87, dtb__88, dtb__89) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__85)) (v_termMetasRuntime dtb__89))
  | Core_dTerm.C_Term_TProj (dtb__90, dtb__91, dtb__92, dtb__93, dtb__94) -> (v_termMetasRuntime dtb__90)
  | Core_dTerm.C_Term_TRecord (dtb__95, dtb__96) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__96)
  | Core_dTerm.C_Term_TMk (dtb__97, dtb__98) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__98)
  | Core_dTerm.C_Term_TCon (dtb__99, dtb__100) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__100)
  | Core_dTerm.C_Term_TApp (dtb__101, dtb__102, dtb__103) -> (if (Core_dTerm.v_rigIsErased dtb__103) then (v_termMetasRuntime dtb__101) else ((B_dData_dList.v_append (v_termMetasRuntime dtb__101)) (v_termMetasRuntime dtb__102)))
  | Core_dTerm.C_Term_TLam (dtb__104, dtb__105, dtb__106, dtb__107, dtb__108) -> (v_termMetasRuntime dtb__108)
  | Core_dTerm.C_Term_TPi (dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> ((B_dData_dList.v_append (v_termMetasAll dtb__112)) (v_termMetasAll dtb__113))
  | Core_dTerm.C_Term_TType (dtb__114) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__115) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__116, dtb__117, dtb__118) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__119) -> (B_dData_dList.C_List__x58__x58_ (dtb__119, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Meta.vuna"
let v_relevantMetas = (fun (ec : Elab_dTypes.t_Ec) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (v_termMetasRuntime (B_dData_dTuple_dOps.v_secondOf (Obj.magic d))))) (Elab_dTypes.v_ecDefs ec))) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_concatMap v_termMetasAll) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorType) (Elab_dTypes.v_dtDataCtors d))))) (Elab_dTypes.v_ecDatas ec))))

# 225 "Vuna/Compiler/Elab/Meta.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 228 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_globalLookup = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__120, dtb__121) -> (match dtb__120 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__122; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__123 } -> (if (mc0 = dtb__122) then (B_dData_dMaybe.C_Maybe_Just (dtb__123)) else ((v_globalLookup mc0) dtb__121))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Meta.vuna"
let v_globalsLookup = (fun (name : string) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecGlobalsTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__124) -> (B_dData_dMaybe.C_Maybe_Just (dtb__124))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (ec).Elab_dTypes.f_Ec_ecGlobalsComplete then B_dData_dMaybe.C_Maybe_Nothing else ((v_globalLookup name) globals))
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Meta.vuna"
let v_globalsTableOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) globals) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 251 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memSig = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__125, dtb__126) -> (match dtb__125 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__127; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__128 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) dtb__127) mc1) then true else (((v_memSig _uctx0) dtb__126) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memDefName = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> (match dtb__129 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__131; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__132 } -> (if (dtb__131 = mc0) then true else ((v_memDefName mc0) dtb__130))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectSigsInto = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__133, dtb__134) -> (match dtb__133 with
  | Frontend_dAst.C_Decl_DSig (dtb__135, dtb__136, dtb__137, dtb__138) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__135) dtb__136) dtb__137) (Frontend_dAst.v_nodeRefSpan dtb__138)) dtb__134)
  | Frontend_dAst.C_Decl_DAxiom (dtb__139, dtb__140, dtb__141) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__139) B_dData_dList.C_List_Nil) dtb__140) (Frontend_dAst.v_nodeRefSpan dtb__141)) dtb__134)
  | Frontend_dAst.C_Decl_DExtern (dtb__142, dtb__143, dtb__144, dtb__145) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__142) B_dData_dList.C_List_Nil) dtb__144) (Frontend_dAst.v_nodeRefSpan dtb__145)) dtb__134)
  | Frontend_dAst.C_Decl_DFun (dtb__146, dtb__147, dtb__148, dtb__149) -> (if (Elab_dPrelude.v_redeclareBannedName dtb__146) then (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__149)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__146))) dtb__146) else ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__134))
  | Frontend_dAst.C_Decl_DData (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__134)
  | Frontend_dAst.C_Decl_DRecord (dtb__160, dtb__161, dtb__162, dtb__163, dtb__164, dtb__165, dtb__166) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__134)
  | Frontend_dAst.C_Decl_DClass (dtb__167, dtb__168, dtb__169, dtb__170, dtb__171) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__134)
  | Frontend_dAst.C_Decl_DInstance (dtb__172, dtb__173, dtb__174, dtb__175) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__134)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))
# 300 "Vuna/Compiler/Elab/Meta.vuna"
and v_collectSigOne = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (paramKinds : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (name : string) (ctx : Frontend_dAst.t_Expr B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dSource.t_Span) (rest : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (Elab_dPrelude.v_redeclareBannedName name) then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (name))) name) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) seen) then (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_DuplicateSignature (name))) name) else ((((((v_collectSigsInto banned) preludeBanned) paramKinds) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) true) seen)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = name; B_dData_dTuple.f_Tuple4_t4_u1 = ctx; B_dData_dTuple.f_Tuple4_t4_u2 = (((((((Elab_dSig.v_quantifyTopSigCtxCachedKinds (Elab_dSig.v_modulePrefixOf name)) banned) preludeBanned) paramKinds) ctx) ty) sp); B_dData_dTuple.f_Tuple4_t4_u3 = sp }, acc))) rest))))

# 259 "Vuna/Compiler/Elab/Meta.vuna"
let v_collectSigs = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let defined = (Elab_dSig.v_definedNames decls) in (let banned = (Elab_dSig.v_qualifiedBannedTbl defined) in (let preludeBanned = (Elab_dSig.v_topQuantBanned B_dData_dList.C_List_Nil) in ((((((v_collectSigsInto banned) preludeBanned) (Elab_dSig.v_dataParamKindTbl decls)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) decls)))))

# 317 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectDataDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (match dtb__176 with
  | Frontend_dAst.C_Decl_DData (dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187) -> ((v_collectDataDecls dtb__177) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__187) }, mc1)))
  | Frontend_dAst.C_Decl_DRecord (dtb__188, dtb__189, dtb__190, dtb__191, dtb__192, dtb__193, dtb__194) -> ((v_collectDataDecls dtb__177) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__194) }, mc1)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__195, dtb__196, dtb__197) -> ((v_collectDataDecls dtb__177) mc1)
  | Frontend_dAst.C_Decl_DExtern (dtb__198, dtb__199, dtb__200, dtb__201) -> ((v_collectDataDecls dtb__177) mc1)
  | Frontend_dAst.C_Decl_DSig (dtb__202, dtb__203, dtb__204, dtb__205) -> ((v_collectDataDecls dtb__177) mc1)
  | Frontend_dAst.C_Decl_DFun (dtb__206, dtb__207, dtb__208, dtb__209) -> ((v_collectDataDecls dtb__177) mc1)
  | Frontend_dAst.C_Decl_DClass (dtb__210, dtb__211, dtb__212, dtb__213, dtb__214) -> ((v_collectDataDecls dtb__177) mc1)
  | Frontend_dAst.C_Decl_DInstance (dtb__215, dtb__216, dtb__217, dtb__218) -> ((v_collectDataDecls dtb__177) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_dataNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__219, dtb__220) -> (match dtb__219 with
  | Frontend_dAst.C_Decl_DData (dtb__221, dtb__222, dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230) -> (B_dData_dList.C_List__x58__x58_ (dtb__221, (v_dataNamesOf dtb__220)))
  | Frontend_dAst.C_Decl_DRecord (dtb__231, dtb__232, dtb__233, dtb__234, dtb__235, dtb__236, dtb__237) -> (B_dData_dList.C_List__x58__x58_ (dtb__231, (v_dataNamesOf dtb__220)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__238, dtb__239, dtb__240) -> (v_dataNamesOf dtb__220)
  | Frontend_dAst.C_Decl_DExtern (dtb__241, dtb__242, dtb__243, dtb__244) -> (v_dataNamesOf dtb__220)
  | Frontend_dAst.C_Decl_DSig (dtb__245, dtb__246, dtb__247, dtb__248) -> (v_dataNamesOf dtb__220)
  | Frontend_dAst.C_Decl_DFun (dtb__249, dtb__250, dtb__251, dtb__252) -> (v_dataNamesOf dtb__220)
  | Frontend_dAst.C_Decl_DClass (dtb__253, dtb__254, dtb__255, dtb__256, dtb__257) -> (v_dataNamesOf dtb__220)
  | Frontend_dAst.C_Decl_DInstance (dtb__258, dtb__259, dtb__260, dtb__261) -> (v_dataNamesOf dtb__220)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Elab/Meta.vuna"
let v_nonEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__262, dtb__263) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_kindDomainWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__264, dtb__265, dtb__266, dtb__267, dtb__268) -> (if (v_kindDomainWellFormed dtb__267) then (v_kindDomainWellFormed dtb__268) else false)
  | Core_dTerm.C_Term_TType (dtb__269) -> ((Core_dTerm.v_levelToInt dtb__269) >= 0)
  | _ -> true
))

# 359 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_kindWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__270) -> ((Core_dTerm.v_levelToInt dtb__270) >= 0)
  | Core_dTerm.C_Term_TPi (dtb__271, dtb__272, dtb__273, dtb__274, dtb__275) -> (if (v_kindDomainWellFormed dtb__274) then (v_kindWellFormed dtb__275) else false)
  | _ -> false
))

# 372 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_splitKind = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__276, dtb__277, dtb__278, dtb__279, dtb__280) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__276; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__278 }, (v_splitKind dtb__280)))
  | _ -> B_dData_dList.C_List_Nil
))

# 376 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dtDataLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__281, dtb__282) -> (if ((Elab_dTypes.v_dtDataName dtb__281) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__281)) else ((v_dtDataLookup mc0) dtb__282))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Elab/Meta.vuna"
let v_dtDataLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecDataTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> (B_dData_dMaybe.C_Maybe_Just (dtb__283))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec))
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCtorIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (if ((Elab_dTypes.v_dtCtorName dtb__284) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__284)) else ((v_findCtorIn mc0) dtb__285))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dtCtorLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (match ((v_findCtorIn mc0) (Elab_dTypes.v_dtDataCtors dtb__286)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> (B_dData_dMaybe.C_Maybe_Just (dtb__288))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtCtorLookup mc0) dtb__287)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 402 "Vuna/Compiler/Elab/Meta.vuna"
let v_dtCtorLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ec).Elab_dTypes.f_Ec_ecCtorTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (B_dData_dMaybe.C_Maybe_Just (dtb__289))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Elab_dTypes.v_ecCtorIndexComplete ec) then B_dData_dMaybe.C_Maybe_Nothing else ((v_dtCtorLookup name) (Elab_dTypes.v_ecDatas ec)))
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataFamilyName = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 427 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLevelGlobal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> (v_kindWellFormed dtb__291)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeName = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (if (((v_isTypeLevelGlobal globals) ec) name) then true else ((v_isDataFamilyName ec) name)))

# 440 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataShortNameOf = (fun (name : string) -> (Base_dSource.v_lastSeg name))

# 444 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeNameOfDualCtor = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (if ((Base_dSource.v_prefixOfName name) = "") then B_dData_dMaybe.C_Maybe_Nothing else (let fam = (Base_dSource.v_prefixOfName name) in (if ((v_dataShortNameOf fam) = (Base_dSource.v_lastSeg name)) then (match ((v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (B_dData_dMaybe.C_Maybe_Just (fam))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))))

# 457 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyNameOf = (fun (ec : Elab_dTypes.t_Ec) (target : string) -> (match ((v_dtCtorLookupEc ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__293)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Elab/Meta.vuna"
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

# 464 "Vuna/Compiler/Elab/Meta.vuna"
let v_expectedFamilyOf = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_expectedFamilyOfFuel 64) ec) v))

# 492 "Vuna/Compiler/Elab/Meta.vuna"
let v_overCandidatesText = (fun (targets : string B_dData_dList.t_List) -> ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map Frontend_dAst.v_ctorDisplayName) targets)))

# 496 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dualFamilyOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__327, dtb__328) -> (match ((v_dtCtorLookupEc mc0) dtb__327) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> (if ((v_dataShortNameOf (Elab_dTypes.v_dtCtorFamily dtb__329)) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__329))) else (((v_dualFamilyOf mc0) mc1) dtb__328))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dualFamilyOf mc0) mc1) dtb__328)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyIs = (fun (ec : Elab_dTypes.t_Ec) (target : string) (fam : string) -> (match ((v_ctorFamilyNameOf ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (dtb__330 = fam)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 515 "Vuna/Compiler/Elab/Meta.vuna"
let v_candidatesInFamily = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_ctorFamilyIs mc0) t) dtb__331))) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Elab/Meta.vuna"
let v_defaultOrOver = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__332, dtb__333) -> (match dtb__333 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__332))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
))

# 531 "Vuna/Compiler/Elab/Meta.vuna"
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

# 556 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeHeadLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__337) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__337)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_isTypeLevelGlobal globals) ec) name) then (((v_globalsLookup name) globals) ec) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (((v_typeHeadLookup globals) ec) name))

# 573 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VECtor (dtb__338))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VEDef (dtb__339))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_teleOf = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__340, (B_dData_dList.v_length mc1), B_dData_dList.C_List_Nil)))) in (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__340; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__342 }, ((v_teleOf dtb__344) (B_dData_dList.C_List__x58__x58_ (v, mc1))))))
  | _ -> B_dData_dList.C_List_Nil
))

# 584 "Vuna/Compiler/Elab/Meta.vuna"
let v_teleOfType = (fun (ty : Core_dTerm.t_Term) -> ((v_teleOf ty) B_dData_dList.C_List_Nil))

# 618 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkFuelMax = 1000000

# 624 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVar = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.v_hasNegativeVar t))

# 627 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVarArgs = (fun (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Core_dTerm.v_anyNegativeVarArgs args))

# 630 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVarAlts = (fun (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Core_dTerm.v_anyNegativeVarAlts alts))

# 638 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_prependFamParams = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__345, dtb__346, dtb__347, dtb__348, dtb__349) -> (match dtb__348 with
  | Core_dTerm.C_Term_TType (dtb__350) -> (Frontend_dAst.C_Expr_EPi (dtb__345, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef mc2))), (((v_prependFamParams dtb__349) mc1) mc2), (Frontend_dAst.v_detachedNodeRef mc2)))
  | _ -> mc1
)
  | _ -> mc1
))

# 653 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__351, dtb__352, dtb__353, dtb__354, dtb__355) -> (v_dropParams dtb__355)
  | _ -> mc0
))

# 657 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_ctorGlobals = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__356, dtb__357) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName dtb__356); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtCtorType dtb__356) }, (v_ctorGlobals dtb__357)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_lookupDataHead = (fun (mc0 : string) (mc1 : t_DataHead B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> (if ((dtb__358).f_DataHead_dataHeadName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__358).f_DataHead_dataHeadKind; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__358).f_DataHead_dataHeadArity })) else ((v_lookupDataHead mc0) dtb__359))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Compiler/Elab/Meta.vuna"
let v_dictTypeName = (fun (cname : string) -> ("Dict_" ^ cname))

# 686 "Vuna/Compiler/Elab/Meta.vuna"
let v_dictCtorName = (fun (cname : string) -> ("MkDict_" ^ cname))

# 690 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectClassDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__360, dtb__361) -> (match dtb__360 with
  | Frontend_dAst.C_Decl_DClass (dtb__362, dtb__363, dtb__364, dtb__365, dtb__366) -> ((v_collectClassDecls dtb__361) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__360; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__366) }, mc1)))
  | _ -> ((v_collectClassDecls dtb__361) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectInstDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__367, dtb__368) -> (match dtb__367 with
  | Frontend_dAst.C_Decl_DInstance (dtb__369, dtb__370, dtb__371, dtb__372) -> ((v_collectInstDecls dtb__368) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__367; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__372) }, mc1)))
  | _ -> ((v_collectInstDecls dtb__368) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 705 "Vuna/Compiler/Elab/Meta.vuna"
let v_paramNameOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__373, dtb__374) -> dtb__373
  | B_dData_dList.C_List_Nil -> "_"
  | _ -> failwith "DT: impossible branch"
))

# 713 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgTermsGo = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (("x" ^ (string_of_int mc2)), (mc1 + ((mc3 - 1) - mc2)), { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__375 }, ((((v_methodArgTermsGo dtb__376) mc1) (mc2 + 1)) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 710 "Vuna/Compiler/Elab/Meta.vuna"
let v_methodArgTerms = (fun (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) -> ((((v_methodArgTermsGo rigs) nFields) 0) (B_dData_dList.v_length rigs)))

# 720 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgLams = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__377, dtb__378) -> (Core_dTerm.C_Term_TLam (("x" ^ (string_of_int mc1)), dtb__377, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_methodArgLams dtb__378) (mc1 + 1)) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldVarName = (fun (i : int) -> ("_f" ^ (string_of_int i)))

# 737 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_fieldBinderGoGo = (fun (remaining : int) (n : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_fieldBinderGoGo (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldVarName (n - remaining)); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, acc)))))

# 734 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderGo = (fun (n : int) (i : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_fieldBinderGoGo (n - i)) n) acc))

# 731 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderNames = (fun (n : int) -> (((v_fieldBinderGo n) 0) B_dData_dList.C_List_Nil))

# 746 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findClassByMethod = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__379, dtb__380) -> (if ((B_dData_dList.v_memName mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (dtb__379).Elab_dTypes.f_DtClass_dtClassMethods)) then (B_dData_dMaybe.C_Maybe_Just (dtb__379)) else ((v_findClassByMethod mc0) dtb__380))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 767 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_allTeleArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__381, dtb__382) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__381) with
  | Core_dTerm.C_Term_TVar (dtb__383, dtb__384, dtb__385) -> (if (if (dtb__384 >= 0) then (dtb__384 < mc0) else false) then ((v_allTeleArgs mc0) dtb__382) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 758 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInstHead = (fun (n : int) (head : Core_dTerm.t_Term) -> (if (n <= 0) then false else (let nd_uscrut2 = (Elab_dTypes.v_flattenTaggedApp head) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__386) -> (match dtb__386 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__387; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__388 } -> (if (v_nonEmpty dtb__388) then ((v_allTeleArgs n) dtb__388) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 774 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInst = (fun (mc0 : Elab_dTypes.t_DtInst) -> (match mc0 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__389; Elab_dTypes.f_DtInst_dtInstSym = dtb__390; Elab_dTypes.f_DtInst_dtInstKey = dtb__391; Elab_dTypes.f_DtInst_dtInstTele = dtb__392; Elab_dTypes.f_DtInst_dtInstCtx = dtb__393; Elab_dTypes.f_DtInst_dtInstHead = dtb__394; Elab_dTypes.f_DtInst_dtInstSpan = dtb__395 } -> ((v_isBlanketInstHead (B_dData_dList.v_length dtb__392)) dtb__394)
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vuna/Compiler/Elab/Meta.vuna"
let v_substClassParam = (fun (_upname : string) (arg : Core_dTerm.t_Term) (ty : Core_dTerm.t_Term) -> (((Core_dTerm.v_substVarAt 0) arg) ty))

# 784 "Vuna/Compiler/Elab/Meta.vuna"
let v_litEqName = (fun (tyName : string) -> (if (tyName = Base_dIntrinsics.v_strTypeName) then "bi_eq_str" else "bi_eq_int"))

# 837 "Vuna/Compiler/Elab/Meta.vuna"
let v_isStringImplicitDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__396) -> (match dtb__396 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__397, dtb__398) -> (match dtb__398 with
  | B_dData_dList.C_List_Nil -> (dtb__397 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 843 "Vuna/Compiler/Elab/Meta.vuna"
let v_implicitBinderRig = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isStringImplicitDomain ec) dom) then Core_dTerm.C_Rig_RigOmega else Core_dTerm.C_Rig_Rig0))

# 929 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxItemAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__399, dtb__400) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__399)) else ((v_ctxItemAt (mc0 - 1)) dtb__400))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 855 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderType = (fun (ctx : Elab_dTypes.t_Ctx) (_uec : Elab_dTypes.t_Ec) (lvl : int) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let idx = ((d - lvl) - 1) in (if (lvl < 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (idx < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> (B_dData_dMaybe.C_Maybe_Just ((((Elab_dTypes.v_varTypeValue ctx) idx) (B_dData_dTuple_dOps.v_secondOf dtb__401))))
  | _ -> failwith "DT: impossible branch"
))))))

# 960 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLayerSignatureFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__402) -> true
  | Core_dTerm.C_Value_VPi (dtb__403, dtb__404, dtb__405, dtb__406, dtb__407) -> ((v_isTypeLayerSignatureFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__407) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__403, 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__408, dtb__409, dtb__410) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__411) -> false
  | Core_dTerm.C_Value_VMeta (dtb__412, dtb__413) -> false
  | Core_dTerm.C_Value_VApp (dtb__414, dtb__415) -> false
  | Core_dTerm.C_Value_VCon (dtb__416, dtb__417) -> false
  | Core_dTerm.C_Value_VCase (dtb__418, dtb__419) -> false
  | Core_dTerm.C_Value_VProj (dtb__420, dtb__421, dtb__422, dtb__423, dtb__424) -> false
  | Core_dTerm.C_Value_VInt (dtb__425) -> false
  | Core_dTerm.C_Value_VNat (dtb__426) -> false
  | Core_dTerm.C_Value_VStr (dtb__427) -> false
  | Core_dTerm.C_Value_VBool (dtb__428) -> false
  | Core_dTerm.C_Value_VIf (dtb__429, dtb__430, dtb__431) -> false
  | Core_dTerm.C_Value_VFloat (dtb__432) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 957 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLayerSignature = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeLayerSignatureFuel 128) v))

# 988 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeDomainFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__433) -> true
  | Core_dTerm.C_Value_VPi (dtb__434, dtb__435, dtb__436, dtb__437, dtb__438) -> (if ((v_isTypeDomainFuel (fuel - 1)) dtb__437) then ((v_isTypeDomainFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__438) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__434, 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__439, dtb__440, dtb__441) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__442) -> false
  | Core_dTerm.C_Value_VMeta (dtb__443, dtb__444) -> false
  | Core_dTerm.C_Value_VApp (dtb__445, dtb__446) -> false
  | Core_dTerm.C_Value_VCon (dtb__447, dtb__448) -> false
  | Core_dTerm.C_Value_VCase (dtb__449, dtb__450) -> false
  | Core_dTerm.C_Value_VProj (dtb__451, dtb__452, dtb__453, dtb__454, dtb__455) -> false
  | Core_dTerm.C_Value_VInt (dtb__456) -> false
  | Core_dTerm.C_Value_VNat (dtb__457) -> false
  | Core_dTerm.C_Value_VStr (dtb__458) -> false
  | Core_dTerm.C_Value_VBool (dtb__459) -> false
  | Core_dTerm.C_Value_VIf (dtb__460, dtb__461, dtb__462) -> false
  | Core_dTerm.C_Value_VFloat (dtb__463) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 985 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeDomain = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeDomainFuel 128) v))

# 1010 "Vuna/Compiler/Elab/Meta.vuna"
let v_piBinderRig = (fun (implicit : bool) (dom : Core_dTerm.t_Value) -> ((Core_dTerm.v_rigOfBinder implicit) (v_isTypeDomain dom)))

# 1014 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfQty = (fun (implicit : bool) (isTypeDom : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (if (if implicit then true else isTypeDom) then Core_dTerm.C_Rig_Rig0 else (let nd_uscrut3 = qty in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__464) -> (match dtb__464 with
  | Frontend_dAst.C_Qty_Q1 -> Core_dTerm.C_Rig_Rig1
  | Frontend_dAst.C_Qty_Q0 -> Core_dTerm.C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))))

# 1054 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorTelescopeRigsIn = (fun (g : string) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match ((v_dtCtorLookup g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtCtorTelescope dtb__465))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1060 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dataParamRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__466, dtb__467) -> (if ((Elab_dTypes.v_dtDataName dtb__466) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtDataParams dtb__466)))) else ((v_dataParamRigsIn mc0) dtb__467))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1066 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instSignatureRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__468, dtb__469) -> (if ((Elab_dTypes.v_dtInstSym dtb__468) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (_up : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> Core_dTerm.C_Rig_Rig0)) (Elab_dTypes.v_dtInstTele dtb__468))) ((B_dData_dList.v_map (fun (_uc : Core_dTerm.t_Term) -> Core_dTerm.C_Rig_RigOmega)) (Elab_dTypes.v_dtInstCtx dtb__468))))) else ((v_instSignatureRigsIn mc0) dtb__469))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1074 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_piPrefixRigs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__470, dtb__471, dtb__472, dtb__473, dtb__474) -> (B_dData_dList.C_List__x58__x58_ (dtb__472, (v_piPrefixRigs dtb__474)))
  | _ -> B_dData_dList.C_List_Nil
))

# 1039 "Vuna/Compiler/Elab/Meta.vuna"
let v_headArgRigsOf = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (g : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__475) -> (v_piPrefixRigs dtb__475)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_ctorTelescopeRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__476) -> dtb__476
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataParamRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__477) -> dtb__477
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_instSignatureRigsIn g) insts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> dtb__478
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1030 "Vuna/Compiler/Elab/Meta.vuna"
let v_argRigsOfGlobals = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> { Core_dTerm.f_ArgRigs_argRigsFor = (fun (g : string) -> ((((v_headArgRigsOf globals) insts) datas) g)) })

# 1033 "Vuna/Compiler/Elab/Meta.vuna"
let v_argRigsOfEc = (fun (ec : Elab_dTypes.t_Ec) -> (((v_argRigsOfGlobals (Elab_dTypes.v_ecGlobalsTbl ec)) (Elab_dTypes.v_ecInstList ec)) (Elab_dTypes.v_ecDatas ec)))

# 610 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkTerm = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dObs.v_obsCountAt 2) "vuna.counter.meta.zonk") 1) in (((((Core_dEval.v_substSolvedMetasAtTblFuelWith (v_argRigsOfEc ec)) v_zonkFuelMax) (Elab_dTypes.v_ecSolTbl ec)) depth) t)))

# 1095 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueFor = (fun (isKnownData : (string) -> bool) (name : string) -> (if (Base_dIntrinsics.v_isUnboxedCanonical name) then false else (if (isKnownData name) then false else (B_dData_dBool.v_not (Base_dIntrinsics.v_isTypeConstructorName name)))))

# 1101 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_isTypeHeadOpaqueFor (fun (n : string) -> ((v_isDataFamilyName ec) n))) name))

# 1117 "Vuna/Compiler/Elab/Meta.vuna"
let v_isUniverseValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VType (dtb__479) -> true
  | _ -> false
))

# 1108 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isFamilyKindFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__480, dtb__481, dtb__482, dtb__483, dtb__484) -> (if (B_dData_dBool.v_not (v_isUniverseValue dtb__483)) then true else ((v_isFamilyKindFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__484) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__480, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1105 "Vuna/Compiler/Elab/Meta.vuna"
let v_isFamilyKindValue = (fun (v : Core_dTerm.t_Value) -> ((v_isFamilyKindFuel 64) v))

# 1141 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueHasImplicitPiFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__485, dtb__486, dtb__487, dtb__488, dtb__489) -> (if dtb__486 then true else ((v_valueHasImplicitPiFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__489) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__485, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1138 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueHasImplicitPi = (fun (v : Core_dTerm.t_Value) -> ((v_valueHasImplicitPiFuel 64) v))

# 1192 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeishValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VMeta (dtb__490, dtb__491) -> true
  | Core_dTerm.C_Value_VNeutral (dtb__492) -> true
  | Core_dTerm.C_Value_VPi (dtb__493, dtb__494, dtb__495, dtb__496, dtb__497) -> true
  | Core_dTerm.C_Value_VType (dtb__498) -> true
  | _ -> false
))

# 1199 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__499, dtb__500) -> (if (dtb__499 = mc0) then true else ((v_memLevel mc0) dtb__500))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1150 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueOpaqueGo = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match (forceV v) with
  | Core_dTerm.C_Value_VType (dtb__501) -> false
  | Core_dTerm.C_Value_VMeta (dtb__502, dtb__503) -> metaOpaque
  | Core_dTerm.C_Value_VNeutral (dtb__504) -> (match dtb__504 with
  | Core_dTerm.C_Neutral_NVar (dtb__505, dtb__506, dtb__507) -> (if (dtb__506 < depth) then (outerNVar dtb__506) else (if ((v_memLevel dtb__506) famLevels) then true else false))
  | Core_dTerm.C_Neutral_NGlobal (dtb__508, dtb__509) -> (if (headOpaque dtb__508) then true else ((((((((v_valueOpaqueTypeSpine fuel) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__509))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__510, dtb__511, dtb__512, dtb__513, dtb__514) -> (let fam2 = (if (v_isFamilyKindValue (forceV dtb__513)) then (B_dData_dList.C_List__x58__x58_ (depth, famLevels)) else famLevels) in (if ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__513) then true else ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) (depth + 1)) fam2) ((Core_dEval.v_applyClosure dtb__514) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__510, depth, B_dData_dList.C_List_Nil))))))))
  | Core_dTerm.C_Value_VLam (dtb__515, dtb__516, dtb__517) -> true
  | Core_dTerm.C_Value_VApp (dtb__518, dtb__519) -> true
  | Core_dTerm.C_Value_VCon (dtb__520, dtb__521) -> true
  | Core_dTerm.C_Value_VCase (dtb__522, dtb__523) -> true
  | Core_dTerm.C_Value_VProj (dtb__524, dtb__525, dtb__526, dtb__527, dtb__528) -> true
  | Core_dTerm.C_Value_VInt (dtb__529) -> true
  | Core_dTerm.C_Value_VNat (dtb__530) -> true
  | Core_dTerm.C_Value_VStr (dtb__531) -> true
  | Core_dTerm.C_Value_VBool (dtb__532) -> true
  | Core_dTerm.C_Value_VIf (dtb__533, dtb__534, dtb__535) -> true
  | Core_dTerm.C_Value_VFloat (dtb__536) -> true
  | _ -> failwith "DT: impossible branch"
)))
# 1181 "Vuna/Compiler/Elab/Meta.vuna"
and v_valueOpaqueTypeSpine = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match sp with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__537, dtb__538) -> (if (if (v_isTypeishValue dtb__537) then ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__537) else false) then true else ((((((((v_valueOpaqueTypeSpine (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__538))
  | _ -> failwith "DT: impossible branch"
)))

# 1132 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueOpaqueScoped = (fun (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> ((((((((v_valueOpaqueGo 128) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) v))

# 1205 "Vuna/Compiler/Elab/Meta.vuna"
let v_nvarOpaqueCtx = (fun (ctx : Elab_dTypes.t_Ctx) (lvl : int) -> (let idx = (((Elab_dTypes.v_ctxDepth ctx) - 1) - lvl) in (if (idx < 0) then false else (let nd_uscrut3 = ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__539) -> (match dtb__539 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__540; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__541 } -> (v_isFamilyKindValue (((Elab_dTypes.v_varTypeValue ctx) idx) dtb__541))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1218 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkValueOnly = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 1221 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyIn = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (v_zonkValueOnly ec)) true) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) v))

# 1235 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyDecl = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) ((v_zonkValueOnly ec) v)))

# 1249 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueDeclFieldOf = (fun (isOpaque : (Core_dTerm.t_Value) -> bool) (v : Core_dTerm.t_Value) -> (if (isOpaque v) then true else (v_valueHasImplicitPi v)))

# 1255 "Vuna/Compiler/Elab/Meta.vuna"
let v_needsRuntimeCastFlag = (fun (rig : Core_dTerm.t_Rig) (isOpaque : bool) -> (if (Core_dTerm.v_rigIsErased rig) then false else isOpaque))

# 1260 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueRuntimeBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> ((v_needsRuntimeCastFlag rig) (((v_isOpaqueRuntimeTyIn ec) ctx) dom)))

# 1263 "Vuna/Compiler/Elab/Meta.vuna"
let v_castErased = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_primEraseName)), t, Core_dTerm.C_Rig_Rig1)))

# 1314 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueVar = (fun (depth : int) (idxs : int B_dData_dList.t_List) (name : string) (i : int) -> (if (i < depth) then (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })) else (if ((v_memLevel (i - depth)) idxs) then (v_castErased (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))) else (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))))

# 1272 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_wrapOpaqueUsesFuel = (fun (fuel : int) (depth : int) (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TVar (dtb__542, dtb__543, dtb__544) -> ((((v_wrapOpaqueVar depth) idxs) dtb__542) dtb__543)
  | Core_dTerm.C_Term_TGlobal (dtb__545) -> (Core_dTerm.C_Term_TGlobal (dtb__545))
  | Core_dTerm.C_Term_TMeta (dtb__546) -> (Core_dTerm.C_Term_TMeta (dtb__546))
  | Core_dTerm.C_Term_TType (dtb__547) -> (Core_dTerm.C_Term_TType (dtb__547))
  | Core_dTerm.C_Term_TInt (dtb__548) -> (Core_dTerm.C_Term_TInt (dtb__548))
  | Core_dTerm.C_Term_TNat (dtb__549) -> (Core_dTerm.C_Term_TNat (dtb__549))
  | Core_dTerm.C_Term_TStr (dtb__550) -> (Core_dTerm.C_Term_TStr (dtb__550))
  | Core_dTerm.C_Term_TFloat (dtb__551) -> (Core_dTerm.C_Term_TFloat (dtb__551))
  | Core_dTerm.C_Term_TBool (dtb__552) -> (Core_dTerm.C_Term_TBool (dtb__552))
  | Core_dTerm.C_Term_TPi (dtb__553, dtb__554, dtb__555, dtb__556, dtb__557) -> (Core_dTerm.C_Term_TPi (dtb__553, dtb__554, dtb__555, ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__556), ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__557)))
  | Core_dTerm.C_Term_TLam (dtb__558, dtb__559, dtb__560, dtb__561, dtb__562) -> (let slot2 = (let nd_uscrut9 = dtb__560 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__563) -> (match dtb__563 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__564; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__565; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__566 } -> (let bt2 = (match dtb__565 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__568)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__566 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__567) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__567)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__564; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__558, dtb__559, slot2, dtb__561, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__562))))
  | Core_dTerm.C_Term_TApp (dtb__569, dtb__570, dtb__571) -> (Core_dTerm.C_Term_TApp (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__569), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__570), dtb__571))
  | Core_dTerm.C_Term_TCon (dtb__572, dtb__573) -> (Core_dTerm.C_Term_TCon (dtb__572, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__573)))
  | Core_dTerm.C_Term_TMk (dtb__574, dtb__575) -> (Core_dTerm.C_Term_TMk (dtb__574, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__575)))
  | Core_dTerm.C_Term_TRecord (dtb__576, dtb__577) -> (Core_dTerm.C_Term_TRecord (dtb__576, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__577)))
  | Core_dTerm.C_Term_TProj (dtb__578, dtb__579, dtb__580, dtb__581, dtb__582) -> (Core_dTerm.C_Term_TProj (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__578), dtb__579, dtb__580, dtb__581, dtb__582))
  | Core_dTerm.C_Term_TRecUpd (dtb__583, dtb__584, dtb__585, dtb__586, dtb__587) -> (Core_dTerm.C_Term_TRecUpd (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__583), dtb__584, dtb__585, dtb__586, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + (B_dData_dList.v_length dtb__585))) idxs) dtb__587)))
  | Core_dTerm.C_Term_TCase (dtb__588, dtb__589) -> (Core_dTerm.C_Term_TCase (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__588), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_wrapOpaqueAltFuel (fuel - 1)) depth) idxs) alt))) dtb__589)))
  | Core_dTerm.C_Term_TIf (dtb__590, dtb__591, dtb__592) -> (Core_dTerm.C_Term_TIf (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__590), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__591), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__592)))
  | _ -> failwith "DT: impossible branch"
)))
# 1323 "Vuna/Compiler/Elab/Meta.vuna"
and v_wrapOpaqueAltFuel = (fun (mc0 : int) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__593; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__594; Core_dTerm.f_CaseAlt_caseAltBody = dtb__595 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__593; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__594; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_wrapOpaqueUsesFuel (mc0 - 1)) (mc1 + (B_dData_dList.v_length dtb__594))) mc2) dtb__595) }
  | _ -> failwith "DT: impossible branch"
))

# 1269 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueUses = (fun (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_wrapOpaqueUsesFuel 512) 0) idxs) t))

# 1360 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataLinearName = (fun (ec : Elab_dTypes.t_Ec) (g : string) -> (match ((v_dtDataLookupEc ec) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__596) -> (Elab_dTypes.v_dtDataLinear dtb__596)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1366 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorLinearName = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__597) -> ((v_dataLinearName ec) (Elab_dTypes.v_dtCtorFamily dtb__597))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1331 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__598) -> (match dtb__598 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__599, dtb__600) -> ((v_dataLinearName ec) dtb__599)
  | Core_dTerm.C_Neutral_NVar (dtb__601, dtb__602, dtb__603) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__604, dtb__605) -> ((v_ctorLinearName ec) dtb__604)
  | Core_dTerm.C_Value_VType (dtb__606) -> false
  | Core_dTerm.C_Value_VPi (dtb__607, dtb__608, dtb__609, dtb__610, dtb__611) -> false
  | Core_dTerm.C_Value_VLam (dtb__612, dtb__613, dtb__614) -> false
  | Core_dTerm.C_Value_VMeta (dtb__615, dtb__616) -> false
  | Core_dTerm.C_Value_VApp (dtb__617, dtb__618) -> false
  | Core_dTerm.C_Value_VCase (dtb__619, dtb__620) -> false
  | Core_dTerm.C_Value_VProj (dtb__621, dtb__622, dtb__623, dtb__624, dtb__625) -> false
  | Core_dTerm.C_Value_VInt (dtb__626) -> false
  | Core_dTerm.C_Value_VNat (dtb__627) -> false
  | Core_dTerm.C_Value_VStr (dtb__628) -> false
  | Core_dTerm.C_Value_VBool (dtb__629) -> false
  | Core_dTerm.C_Value_VIf (dtb__630, dtb__631, dtb__632) -> false
  | Core_dTerm.C_Value_VFloat (dtb__633) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1328 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (Elab_dTypes.v_ecHasLinear ec) then (((v_isLinearTypeFuel 64) ec) v) else false))

# 1356 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_anyLinearVals = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__634, dtb__635) -> (if (((v_isLinearTypeFuel mc0) mc1) dtb__634) then true else (((v_anyLinearVals mc0) mc1) dtb__635))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1373 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigForLinearDomain = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (name : string) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then (match rig with
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiag.C_Check_OkC (Core_dTerm.C_Rig_Rig1))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearValueNeedsLinearBinder (name))) name)
) else (Base_dDiag.C_Check_OkC (rig))))

# 1383 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigCaseField = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (rig : Core_dTerm.t_Rig) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else rig))

# 1387 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfLinearValue = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_RigOmega))

# 1394 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxHasLinearItems = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__636, dtb__637) -> (match dtb__636 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__638; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__639 } -> (if ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) mc3) dtb__639)) then true else ((((v_ctxHasLinearItems mc0) mc1) dtb__637) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1391 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctxHasLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasLinearItems ec) ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0))

# 1404 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_outerScan = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__640, dtb__641, dtb__642) -> (if (if ((((v_outerScan mc0) mc1) mc2) dtb__640) then true else ((((v_outerScan mc0) mc1) mc2) dtb__641)) then true else ((((v_outerScan mc0) mc1) mc2) dtb__642))
  | Core_dTerm.C_Term_TCase (dtb__643, dtb__644) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__643) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__644))
  | Core_dTerm.C_Term_TRecUpd (dtb__645, dtb__646, dtb__647, dtb__648, dtb__649) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__645) then true else ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__647))) dtb__649))
  | Core_dTerm.C_Term_TRecord (dtb__650, dtb__651) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__651)
  | Core_dTerm.C_Term_TProj (dtb__652, dtb__653, dtb__654, dtb__655, dtb__656) -> ((((v_outerScan mc0) mc1) mc2) dtb__652)
  | Core_dTerm.C_Term_TMk (dtb__657, dtb__658) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__658)
  | Core_dTerm.C_Term_TCon (dtb__659, dtb__660) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__660)
  | Core_dTerm.C_Term_TApp (dtb__661, dtb__662, dtb__663) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__661) then true else ((((v_outerScan mc0) mc1) mc2) dtb__662))
  | Core_dTerm.C_Term_TLam (dtb__664, dtb__665, dtb__666, dtb__667, dtb__668) -> ((((v_outerScan mc0) mc1) (mc2 + 1)) dtb__668)
  | Core_dTerm.C_Term_TPi (dtb__669, dtb__670, dtb__671, dtb__672, dtb__673) -> false
  | Core_dTerm.C_Term_TVar (dtb__674, dtb__675, dtb__676) -> (if (dtb__675 > mc2) then (let nd_uscrut7 = ((v_ctxItemAt (dtb__675 - mc2)) (mc1).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__677) -> (match dtb__677 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__678; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__679 } -> ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) (dtb__675 - mc2)) dtb__679))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
))
# 1426 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanArgs = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__680, dtb__681) -> (match dtb__680 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__682; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__683 } -> (if ((((v_outerScan mc0) mc1) mc2) dtb__682) then true else ((((v_outerScanArgs mc0) mc1) mc2) dtb__681))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1431 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanAlts = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__684, dtb__685) -> (match dtb__684 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__686; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__687; Core_dTerm.f_CaseAlt_caseAltBody = dtb__688 } -> (if ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__687))) dtb__688) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__685))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1401 "Vuna/Compiler/Elab/Meta.vuna"
let v_termHasOuterLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (t : Core_dTerm.t_Term) -> ((((v_outerScan ec) ctx) 0) t))

# 1436 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataHead = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__689) -> (match dtb__689 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__690, dtb__691) -> (match ((v_dtDataLookup dtb__690) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__692) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 790 "Vuna/Compiler/Elab/Meta.vuna"
let v_isIndexDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if (v_isTypeDomain dom) then true else ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) ((Elab_dTypes.v_forceVal ec) dom))))

# 848 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderIndexDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (lvl : int) -> (match (((v_neutralBinderType ctx) ec) lvl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__693) -> ((v_isIndexDomain ec) dtb__693)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 900 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLikeWithCtx = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__694) -> true
  | Core_dTerm.C_Value_VPi (dtb__695, dtb__696, dtb__697, dtb__698, dtb__699) -> ((((v_isTypeLikeWithCtx (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__699) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("ty", 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VNeutral (dtb__700) -> (match dtb__700 with
  | Core_dTerm.C_Neutral_NVar (dtb__701, dtb__702, dtb__703) -> (match (((v_neutralBinderType ctx) ec) dtb__702) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__704) -> (v_isTypeDomain dtb__704)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__705, dtb__706) -> ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) v)
  | _ -> false
)
  | Core_dTerm.C_Value_VMeta (dtb__707, dtb__708) -> true
  | Core_dTerm.C_Value_VLam (dtb__709, dtb__710, dtb__711) -> false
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

# 875 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isKindWithCtxFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__731) -> true
  | Core_dTerm.C_Value_VPi (dtb__732, dtb__733, dtb__734, dtb__735, dtb__736) -> (if ((((v_isTypeLikeWithCtx fuel) ctx) ec) dtb__735) then ((((v_isKindWithCtxFuel (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__736) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("kind", 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__737, dtb__738, dtb__739) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__740) -> false
  | Core_dTerm.C_Value_VMeta (dtb__741, dtb__742) -> false
  | Core_dTerm.C_Value_VApp (dtb__743, dtb__744) -> false
  | Core_dTerm.C_Value_VCon (dtb__745, dtb__746) -> false
  | Core_dTerm.C_Value_VCase (dtb__747, dtb__748) -> false
  | Core_dTerm.C_Value_VProj (dtb__749, dtb__750, dtb__751, dtb__752, dtb__753) -> false
  | Core_dTerm.C_Value_VInt (dtb__754) -> false
  | Core_dTerm.C_Value_VNat (dtb__755) -> false
  | Core_dTerm.C_Value_VStr (dtb__756) -> false
  | Core_dTerm.C_Value_VBool (dtb__757) -> false
  | Core_dTerm.C_Value_VIf (dtb__758, dtb__759, dtb__760) -> false
  | Core_dTerm.C_Value_VFloat (dtb__761) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 872 "Vuna/Compiler/Elab/Meta.vuna"
let v_isKindWithCtx = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_isKindWithCtxFuel 64) ctx) ec) v))

# 805 "Vuna/Compiler/Elab/Meta.vuna"
let v_isImplicitDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isIndexDomain ec) dom) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__762) -> false
  | Core_dTerm.C_Value_VIf (dtb__763, dtb__764, dtb__765) -> false
  | Core_dTerm.C_Value_VBool (dtb__766) -> false
  | Core_dTerm.C_Value_VStr (dtb__767) -> false
  | Core_dTerm.C_Value_VNat (dtb__768) -> false
  | Core_dTerm.C_Value_VInt (dtb__769) -> false
  | Core_dTerm.C_Value_VProj (dtb__770, dtb__771, dtb__772, dtb__773, dtb__774) -> false
  | Core_dTerm.C_Value_VCase (dtb__775, dtb__776) -> false
  | Core_dTerm.C_Value_VCon (dtb__777, dtb__778) -> false
  | Core_dTerm.C_Value_VApp (dtb__779, dtb__780) -> false
  | Core_dTerm.C_Value_VLam (dtb__781, dtb__782, dtb__783) -> false
  | Core_dTerm.C_Value_VType (dtb__784) -> false
  | Core_dTerm.C_Value_VPi (dtb__785, dtb__786, dtb__787, dtb__788, dtb__789) -> (((v_isKindWithCtx ctx) ec) ((Elab_dTypes.v_forceVal ec) dom))
  | Core_dTerm.C_Value_VNeutral (dtb__790) -> (match dtb__790 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__791, dtb__792) -> (match dtb__792 with
  | B_dData_dList.C_List_Nil -> (dtb__791 = Base_dIntrinsics.v_strTypeName)
  | _ -> (match dtb__790 with
  | Core_dTerm.C_Neutral_NVar (dtb__793, dtb__794, dtb__795) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__794)
  | _ -> false
)
)
  | _ -> (match dtb__790 with
  | Core_dTerm.C_Neutral_NVar (dtb__796, dtb__797, dtb__798) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__797)
  | _ -> false
)
)
  | Core_dTerm.C_Value_VMeta (dtb__799, dtb__800) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 49 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instantiateNullaryCtorFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut4 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VPi (dtb__801, dtb__802, dtb__803, dtb__804, dtb__805) -> (if dtb__802 then (if (((v_isImplicitDomain ctx) ec) dtb__804) then (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__806; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__807 } -> ((Base_dCommon.v_bind ((((v_instantiateNullaryCtorFuel (fuel - 1)) dtb__807) ctx) ((Core_dEval.v_applyClosure dtb__805) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__806)))) (fun (p : (Core_dTerm.t_Value, Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__808; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__809; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__810 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__808; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__806, dtb__809)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__810 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
))))

# 46 "Vuna/Compiler/Elab/Meta.vuna"
let v_instantiateNullaryCtor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> ((((v_instantiateNullaryCtorFuel 64) ec) ctx) v))

# 1446 "Vuna/Compiler/Elab/Meta.vuna"
let v_freshVarValue = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1457 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralHeadName = (fun (mc0 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__811, dtb__812) -> dtb__811
  | Core_dTerm.C_Neutral_NVar (dtb__813, dtb__814, dtb__815) -> dtb__813
  | _ -> failwith "DT: impossible branch"
))

# 1461 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolGlobal = (fun (name : string) -> (Base_dIntrinsics.v_isBoolCanonical name))

# 1453 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolType = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__816) -> (v_isBoolGlobal (v_neutralHeadName dtb__816))
  | _ -> false
))

# 1466 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortVal = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__817) -> true
  | _ -> false
))

# 520 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtor = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__818) -> (if ((v_isSortVal mc0) dtb__818) then (match (((v_dualFamilyOf mc0) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__819) -> (Base_dDiag.C_Check_OkC (dtb__819))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__818)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
) else (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__818)) mc3) mc4))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 1528 "Vuna/Compiler/Elab/Meta.vuna"
let v_mkCtorTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (ctor : Elab_dTypes.t_DtCtor) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dRepresentation.v_findDtData (Elab_dTypes.v_dtCtorFamily ctor)) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__820) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__820) then (Core_dTerm.C_Term_TMk (g, args)) else (Core_dTerm.C_Term_TCon (g, args)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TCon (g, args))
  | _ -> failwith "DT: impossible branch"
))

# 1551 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_shiftCtorArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__821, dtb__822) -> (match dtb__821 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__823; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__824 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Core_dTerm.v_shift 0) mc0) dtb__823); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__824 }, ((v_shiftCtorArgs mc0) dtb__822)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1560 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_etaCtorLa = (fun (mc0 : string) (mc1 : int) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__825, dtb__826) -> (match dtb__825 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__827; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__828 } -> (let binder = (Frontend_dReserved.v_etaBinderName mc1) in (Core_dTerm.C_Term_TLam (binder, dtb__828, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((((v_etaCtorLa mc0) (mc1 + 1)) dtb__826) ((B_dData_dList.v_append mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (binder, (B_dData_dList.v_length dtb__826), { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__828 }, B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TCon (mc0, mc3))
  | _ -> failwith "DT: impossible branch"
))

# 1573 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__829, dtb__830) -> ((v_dropCount (n - 1)) dtb__830)
  | _ -> failwith "DT: impossible branch"
)))

# 1543 "Vuna/Compiler/Elab/Meta.vuna"
let v_etaCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let rest = ((v_dropCount (B_dData_dList.v_length args)) (Elab_dTypes.v_dtCtorTelescope ctor)) in (let k = (B_dData_dList.v_length rest) in ((((v_etaCtorLa (Elab_dTypes.v_dtCtorName ctor)) 0) rest) ((v_shiftCtorArgs k) args)))))

# 1480 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermOf = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__831) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__831)) then (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__831)) else (if ((B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__831)) = 0) then (Core_dTerm.C_Term_TCon (mc1, B_dData_dList.C_List_Nil)) else ((v_etaCtorTerm dtb__831) B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1488 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookupEc ec) name)) name))

# 97 "Vuna/Compiler/Elab/Meta.vuna"
let v_inferCtorRef = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (name : string) (tyTerm : Core_dTerm.t_Term) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__832) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__832)) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__832)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let ctorTy = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm) in (if ((v_hasNoExplicitPi ec) ctorTy) then (let nd_uscrut7 = (((v_instantiateNullaryCtor ec) ctx) ctorTy) in (match nd_uscrut7 with
  | Base_dDiag.C_Check_ErrC (dtb__833) -> (Base_dDiag.C_Check_ErrC (dtb__833))
  | Base_dDiag.C_Check_OkC (dtb__834) -> (match dtb__834 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__835; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__836; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__837 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_nullaryCtorTerm dtb__832) dtb__836); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__835; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__837 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ctorTy; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | _ -> failwith "DT: impossible branch"
))

# 1491 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookup name) datas)) name))

# 1582 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_foldAppTerms = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__838 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__840; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 } -> ((v_foldAppTerms (Core_dTerm.C_Term_TApp (mc0, dtb__840, dtb__841))) dtb__839)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1499 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTermEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__842) -> (match ((v_dtCtorLookupEc mc0) dtb__842) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__843) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__843)) then (v_boolCtorTerm dtb__842) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__843))) then ((((v_mkCtorTerm (Elab_dTypes.v_ecDatas mc0)) dtb__843) dtb__842) mc2) else ((v_etaCtorTerm dtb__843) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__842))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1512 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTerm = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__844) -> (match ((v_dtCtorLookup dtb__844) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__845) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__845)) then (v_boolCtorTerm dtb__844) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__845))) then ((((v_mkCtorTerm mc0) dtb__845) dtb__844) mc2) else ((v_etaCtorTerm dtb__845) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__844))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1598 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__846, dtb__847, dtb__848) -> (match dtb__846 with
  | Frontend_dAst.C_Expr_EVar (dtb__849, dtb__850) -> (if (dtb__849 = "Type") then true else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__851, dtb__852) -> (if (dtb__851 = "Type") then true else false)
  | _ -> false
))

# 1593 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasFamParams = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__853, dtb__854, dtb__855, dtb__856, dtb__857, dtb__858) -> (if (dtb__853 <> "_") then (v_isSortExpr dtb__856) else false)
  | _ -> false
))

# 1604 "Vuna/Compiler/Elab/Meta.vuna"
let v_baseNameOf = (fun (name : string) -> (Base_dSource.v_lastSeg name))

# 1609 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyTable = (fun (ec : Elab_dTypes.t_Ec) -> (Elab_dTypes.v_ecCtorFamily ec))

# 1613 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCatchAllBody = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__859, dtb__860) -> (match dtb__859 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__861; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__862 } -> (match dtb__861 with
  | Frontend_dAst.C_Pat_PCon (dtb__863, dtb__864, dtb__865) -> (v_findCatchAllBody dtb__860)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (dtb__862))
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadName = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__866; f_DataHead_dataHeadKind = dtb__867; f_DataHead_dataHeadArity = dtb__868 } -> dtb__866
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadKind = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__869; f_DataHead_dataHeadKind = dtb__870; f_DataHead_dataHeadArity = dtb__871 } -> dtb__870
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadArity = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__872; f_DataHead_dataHeadKind = dtb__873; f_DataHead_dataHeadArity = dtb__874 } -> dtb__874
  | _ -> failwith "DT: impossible branch"
))
