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
  | Core_dTerm.C_Term_TApp (dtb__51, dtb__52, dtb__53, dtb__54) -> ((B_dData_dList.v_append (v_termMetasAll dtb__51)) (v_termMetasAll dtb__52))
  | Core_dTerm.C_Term_TLam (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> (let tys = (let nd_uscrut6 = dtb__57 in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (match dtb__60 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__61; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__62; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__63 } -> ((B_dData_dList.v_append (v_termMetasAllMaybe dtb__62)) (v_termMetasAllMaybe dtb__63))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_termMetasAll dtb__59)))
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
  | Core_dTerm.C_Term_TRecord (dtb__96, dtb__97) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__97)
  | Core_dTerm.C_Term_TMk (dtb__98, dtb__99) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__99)
  | Core_dTerm.C_Term_TCon (dtb__100, dtb__101) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then B_dData_dList.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__101)
  | Core_dTerm.C_Term_TApp (dtb__102, dtb__103, dtb__104, dtb__105) -> (if (Core_dTerm.v_rigIsErased dtb__104) then (v_termMetasRuntime dtb__102) else ((B_dData_dList.v_append (v_termMetasRuntime dtb__102)) (v_termMetasRuntime dtb__103)))
  | Core_dTerm.C_Term_TLam (dtb__106, dtb__107, dtb__108, dtb__109, dtb__110) -> (v_termMetasRuntime dtb__110)
  | Core_dTerm.C_Term_TPi (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> ((B_dData_dList.v_append (v_termMetasAll dtb__114)) (v_termMetasAll dtb__115))
  | Core_dTerm.C_Term_TType (dtb__116) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__117) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__118, dtb__119, dtb__120) -> B_dData_dList.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__121) -> (B_dData_dList.C_List__x58__x58_ (dtb__121, B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Elab/Meta.vuna"
let v_relevantMetas = (fun (ec : Elab_dTypes.t_Ec) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (v_termMetasRuntime (B_dData_dTuple_dOps.v_secondOf (Obj.magic d))))) (Elab_dTypes.v_ecDefs ec))) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_concatMap v_termMetasAll) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorType) (Elab_dTypes.v_dtDataCtors d))))) (Elab_dTypes.v_ecDatas ec))))

# 225 "Vuna/Compiler/Elab/Meta.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 228 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_globalLookup = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__122 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__125 } -> (if (mc0 = dtb__124) then (B_dData_dMaybe.C_Maybe_Just (dtb__125)) else ((v_globalLookup mc0) dtb__123))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Elab/Meta.vuna"
let v_globalsLookup = (fun (name : string) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecGlobalsTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (B_dData_dMaybe.C_Maybe_Just (dtb__126))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (ec).Elab_dTypes.f_Ec_ecGlobalsComplete then B_dData_dMaybe.C_Maybe_Nothing else ((v_globalLookup name) globals))
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Elab/Meta.vuna"
let v_globalsTableOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) globals) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 251 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memSig = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__127, dtb__128) -> (match dtb__127 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 } -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) dtb__129) mc1) then true else (((v_memSig _uctx0) dtb__128) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memDefName = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> (if (dtb__133 = mc0) then true else ((v_memDefName mc0) dtb__132))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectSigsInto = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dSource.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (match dtb__135 with
  | Frontend_dAst.C_Decl_DSig (dtb__137, dtb__138, dtb__139, dtb__140) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__137) dtb__138) dtb__139) (Frontend_dAst.v_nodeRefSpan dtb__140)) dtb__136)
  | Frontend_dAst.C_Decl_DAxiom (dtb__141, dtb__142, dtb__143) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__141) B_dData_dList.C_List_Nil) dtb__142) (Frontend_dAst.v_nodeRefSpan dtb__143)) dtb__136)
  | Frontend_dAst.C_Decl_DExtern (dtb__144, dtb__145, dtb__146, dtb__147) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__144) B_dData_dList.C_List_Nil) dtb__146) (Frontend_dAst.v_nodeRefSpan dtb__147)) dtb__136)
  | Frontend_dAst.C_Decl_DFun (dtb__148, dtb__149, dtb__150, dtb__151) -> (if (Elab_dPrelude.v_redeclareBannedName dtb__148) then (((Base_dDiagnostics_dTc.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__151)) (Base_dDiagnostics_dTc.C_TcErr_CannotRedefineBuiltin (dtb__148))) dtb__148) else ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136))
  | Frontend_dAst.C_Decl_DData (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DRecord (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DClass (dtb__169, dtb__170, dtb__171, dtb__172, dtb__173) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DInstance (dtb__174, dtb__175, dtb__176, dtb__177) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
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
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__178 with
  | Frontend_dAst.C_Decl_DData (dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185, dtb__186, dtb__187, dtb__188, dtb__189) -> ((v_collectDataDecls dtb__179) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__189) }, mc1)))
  | Frontend_dAst.C_Decl_DRecord (dtb__190, dtb__191, dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> ((v_collectDataDecls dtb__179) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__178; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__196) }, mc1)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__197, dtb__198, dtb__199) -> ((v_collectDataDecls dtb__179) mc1)
  | Frontend_dAst.C_Decl_DExtern (dtb__200, dtb__201, dtb__202, dtb__203) -> ((v_collectDataDecls dtb__179) mc1)
  | Frontend_dAst.C_Decl_DSig (dtb__204, dtb__205, dtb__206, dtb__207) -> ((v_collectDataDecls dtb__179) mc1)
  | Frontend_dAst.C_Decl_DFun (dtb__208, dtb__209, dtb__210, dtb__211) -> ((v_collectDataDecls dtb__179) mc1)
  | Frontend_dAst.C_Decl_DClass (dtb__212, dtb__213, dtb__214, dtb__215, dtb__216) -> ((v_collectDataDecls dtb__179) mc1)
  | Frontend_dAst.C_Decl_DInstance (dtb__217, dtb__218, dtb__219, dtb__220) -> ((v_collectDataDecls dtb__179) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_dataNamesOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__221, dtb__222) -> (match dtb__221 with
  | Frontend_dAst.C_Decl_DData (dtb__223, dtb__224, dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231, dtb__232) -> (B_dData_dList.C_List__x58__x58_ (dtb__223, (v_dataNamesOf dtb__222)))
  | Frontend_dAst.C_Decl_DRecord (dtb__233, dtb__234, dtb__235, dtb__236, dtb__237, dtb__238, dtb__239) -> (B_dData_dList.C_List__x58__x58_ (dtb__233, (v_dataNamesOf dtb__222)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__240, dtb__241, dtb__242) -> (v_dataNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DExtern (dtb__243, dtb__244, dtb__245, dtb__246) -> (v_dataNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DSig (dtb__247, dtb__248, dtb__249, dtb__250) -> (v_dataNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DFun (dtb__251, dtb__252, dtb__253, dtb__254) -> (v_dataNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DClass (dtb__255, dtb__256, dtb__257, dtb__258, dtb__259) -> (v_dataNamesOf dtb__222)
  | Frontend_dAst.C_Decl_DInstance (dtb__260, dtb__261, dtb__262, dtb__263) -> (v_dataNamesOf dtb__222)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Elab/Meta.vuna"
let v_nonEmpty = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__264, dtb__265) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 366 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_kindDomainWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__266, dtb__267, dtb__268, dtb__269, dtb__270) -> (if (v_kindDomainWellFormed dtb__269) then (v_kindDomainWellFormed dtb__270) else false)
  | Core_dTerm.C_Term_TType (dtb__271) -> ((Core_dTerm.v_levelToInt dtb__271) >= 0)
  | _ -> true
))

# 359 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_kindWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__272) -> ((Core_dTerm.v_levelToInt dtb__272) >= 0)
  | Core_dTerm.C_Term_TPi (dtb__273, dtb__274, dtb__275, dtb__276, dtb__277) -> (if (v_kindDomainWellFormed dtb__276) then (v_kindWellFormed dtb__277) else false)
  | _ -> false
))

# 372 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_splitKind = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__278, dtb__279, dtb__280, dtb__281, dtb__282) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__278; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__280 }, (v_splitKind dtb__282)))
  | _ -> B_dData_dList.C_List_Nil
))

# 376 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dtDataLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__283, dtb__284) -> (if ((Elab_dTypes.v_dtDataName dtb__283) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__283)) else ((v_dtDataLookup mc0) dtb__284))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 382 "Vuna/Compiler/Elab/Meta.vuna"
let v_dtDataLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecDataTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (B_dData_dMaybe.C_Maybe_Just (dtb__285))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec))
  | _ -> failwith "DT: impossible branch"
))

# 388 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCtorIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__286, dtb__287) -> (if ((Elab_dTypes.v_dtCtorName dtb__286) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__286)) else ((v_findCtorIn mc0) dtb__287))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dtCtorLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__288, dtb__289) -> (match ((v_findCtorIn mc0) (Elab_dTypes.v_dtDataCtors dtb__288)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (B_dData_dMaybe.C_Maybe_Just (dtb__290))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtCtorLookup mc0) dtb__289)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 401 "Vuna/Compiler/Elab/Meta.vuna"
let v_dtCtorLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (Elab_dTypes.v_ecCtorTbl ec)))

# 416 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataFamilyName = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__291) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLevelGlobal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__292) -> (v_kindWellFormed dtb__292)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 429 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeName = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (if (((v_isTypeLevelGlobal globals) ec) name) then true else ((v_isDataFamilyName ec) name)))

# 436 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataShortNameOf = (fun (name : string) -> (Base_dSource.v_lastSeg name))

# 440 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeNameOfDualCtor = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (if ((Base_dSource.v_prefixOfName name) = "") then B_dData_dMaybe.C_Maybe_Nothing else (let fam = (Base_dSource.v_prefixOfName name) in (if ((v_dataShortNameOf fam) = (Base_dSource.v_lastSeg name)) then (match ((v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (B_dData_dMaybe.C_Maybe_Just (fam))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))))

# 453 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyNameOf = (fun (ec : Elab_dTypes.t_Ec) (target : string) -> (match ((v_dtCtorLookupEc ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__294)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 464 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_expectedFamilyOfFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__295) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__296, dtb__297, dtb__298) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VBool (dtb__299) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VStr (dtb__300) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNat (dtb__301) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VInt (dtb__302) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__303, dtb__304, dtb__305, dtb__306, dtb__307) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__308, dtb__309) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCon (dtb__310, dtb__311) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__312, dtb__313) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__314, dtb__315) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNeutral (dtb__316) -> (match dtb__316 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__317, dtb__318) -> (B_dData_dMaybe.C_Maybe_Just (dtb__317))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VLam (dtb__319, dtb__320, dtb__321) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VType (dtb__322) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VPi (dtb__323, dtb__324, dtb__325, dtb__326, dtb__327) -> (((v_expectedFamilyOfFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__327) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_over", 0, B_dData_dList.C_List_Nil))))))
  | _ -> failwith "DT: impossible branch"
))))

# 460 "Vuna/Compiler/Elab/Meta.vuna"
let v_expectedFamilyOf = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_expectedFamilyOfFuel 64) ec) v))

# 488 "Vuna/Compiler/Elab/Meta.vuna"
let v_overCandidatesText = (fun (targets : string B_dData_dList.t_List) -> ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map Frontend_dAst.v_ctorDisplayName) targets)))

# 492 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dualFamilyOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (match ((v_dtCtorLookupEc mc0) dtb__328) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (if ((v_dataShortNameOf (Elab_dTypes.v_dtCtorFamily dtb__330)) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__330))) else (((v_dualFamilyOf mc0) mc1) dtb__329))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dualFamilyOf mc0) mc1) dtb__329)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 504 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyIs = (fun (ec : Elab_dTypes.t_Ec) (target : string) (fam : string) -> (match ((v_ctorFamilyNameOf ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__331) -> (dtb__331 = fam)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Elab/Meta.vuna"
let v_candidatesInFamily = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_ctorFamilyIs mc0) t) dtb__332))) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 543 "Vuna/Compiler/Elab/Meta.vuna"
let v_defaultOrOver = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (match dtb__334 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__333))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
))

# 527 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtorGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> (let nd_uscrut7 = (((v_candidatesInFamily mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) mc4) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> (match dtb__337 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (dtb__336))
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
)
  | _ -> ((((Base_dDiagnostics_dTc.v_tcErr2 mc1) (Base_dDiagnostics_dTc.C_TcErr_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 552 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeHeadLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__338) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__338)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_isTypeLevelGlobal globals) ec) name) then (((v_globalsLookup name) globals) ec) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 559 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (((v_typeHeadLookup globals) ec) name))

# 569 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__339) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VECtor (dtb__339))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__340) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VEDef (dtb__340))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 583 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_teleOf = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__341, dtb__342, dtb__343, dtb__344, dtb__345) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__341, (B_dData_dList.v_length mc1), B_dData_dList.C_List_Nil)))) in (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__341; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__343 }, ((v_teleOf dtb__345) (B_dData_dList.C_List__x58__x58_ (v, mc1))))))
  | _ -> B_dData_dList.C_List_Nil
))

# 580 "Vuna/Compiler/Elab/Meta.vuna"
let v_teleOfType = (fun (ty : Core_dTerm.t_Term) -> ((v_teleOf ty) B_dData_dList.C_List_Nil))

# 614 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkFuelMax = 1000000

# 620 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVar = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.v_hasNegativeVar t))

# 623 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVarArgs = (fun (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Core_dTerm.v_anyNegativeVarArgs args))

# 626 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasOutOfScopeVarAlts = (fun (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (Core_dTerm.v_anyNegativeVarAlts alts))

# 634 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_prependFamParams = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dSource.t_Span) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__346, dtb__347, dtb__348, dtb__349, dtb__350) -> (match dtb__349 with
  | Core_dTerm.C_Term_TType (dtb__351) -> (Frontend_dAst.C_Expr_EPi (dtb__346, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef mc2))), (((v_prependFamParams dtb__350) mc1) mc2), (Frontend_dAst.v_detachedNodeRef mc2)))
  | _ -> mc1
)
  | _ -> mc1
))

# 649 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__352, dtb__353, dtb__354, dtb__355, dtb__356) -> (v_dropParams dtb__356)
  | _ -> mc0
))

# 653 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_ctorGlobals = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__357, dtb__358) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName dtb__357); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtCtorType dtb__357) }, (v_ctorGlobals dtb__358)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_lookupDataHead = (fun (mc0 : string) (mc1 : t_DataHead B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__359, dtb__360) -> (if ((dtb__359).f_DataHead_dataHeadName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__359).f_DataHead_dataHeadKind; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__359).f_DataHead_dataHeadArity })) else ((v_lookupDataHead mc0) dtb__360))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 679 "Vuna/Compiler/Elab/Meta.vuna"
let v_dictTypeName = (fun (cname : string) -> ("Dict_" ^ cname))

# 682 "Vuna/Compiler/Elab/Meta.vuna"
let v_dictCtorName = (fun (cname : string) -> ("MkDict_" ^ cname))

# 686 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectClassDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__361, dtb__362) -> (match dtb__361 with
  | Frontend_dAst.C_Decl_DClass (dtb__363, dtb__364, dtb__365, dtb__366, dtb__367) -> ((v_collectClassDecls dtb__362) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__361; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__367) }, mc1)))
  | _ -> ((v_collectClassDecls dtb__362) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 693 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectInstDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dSource.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> (match dtb__368 with
  | Frontend_dAst.C_Decl_DInstance (dtb__370, dtb__371, dtb__372, dtb__373) -> ((v_collectInstDecls dtb__369) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__368; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__373) }, mc1)))
  | _ -> ((v_collectInstDecls dtb__369) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Elab/Meta.vuna"
let v_paramNameOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> dtb__374
  | B_dData_dList.C_List_Nil -> "_"
  | _ -> failwith "DT: impossible branch"
))

# 709 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgTermsGo = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (("x" ^ (string_of_int mc2)), (mc1 + ((mc3 - 1) - mc2)), { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__376 }, ((((v_methodArgTermsGo dtb__377) mc1) (mc2 + 1)) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vuna/Compiler/Elab/Meta.vuna"
let v_methodArgTerms = (fun (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) -> ((((v_methodArgTermsGo rigs) nFields) 0) (B_dData_dList.v_length rigs)))

# 716 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgLams = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__379) -> (Core_dTerm.C_Term_TLam (("x" ^ (string_of_int mc1)), dtb__378, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, (((v_methodArgLams dtb__379) (mc1 + 1)) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 724 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldVarName = (fun (i : int) -> ("_f" ^ (string_of_int i)))

# 733 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_fieldBinderGoGo = (fun (remaining : int) (n : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_fieldBinderGoGo (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldVarName (n - remaining)); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, acc)))))

# 730 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderGo = (fun (n : int) (i : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_fieldBinderGoGo (n - i)) n) acc))

# 727 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderNames = (fun (n : int) -> (((v_fieldBinderGo n) 0) B_dData_dList.C_List_Nil))

# 742 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findClassByMethod = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (if ((B_dData_dList.v_memName mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (dtb__380).Elab_dTypes.f_DtClass_dtClassMethods)) then (B_dData_dMaybe.C_Maybe_Just (dtb__380)) else ((v_findClassByMethod mc0) dtb__381))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_allTeleArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__382) with
  | Core_dTerm.C_Term_TVar (dtb__384, dtb__385, dtb__386) -> (if (if (dtb__385 >= 0) then (dtb__385 < mc0) else false) then ((v_allTeleArgs mc0) dtb__383) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 754 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInstHead = (fun (n : int) (head : Core_dTerm.t_Term) -> (if (n <= 0) then false else (let nd_uscrut2 = (Elab_dTypes.v_flattenTaggedApp head) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__387) -> (match dtb__387 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__388; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__389 } -> (if (v_nonEmpty dtb__389) then ((v_allTeleArgs n) dtb__389) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 770 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInst = (fun (mc0 : Elab_dTypes.t_DtInst) -> (match mc0 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__390; Elab_dTypes.f_DtInst_dtInstSym = dtb__391; Elab_dTypes.f_DtInst_dtInstKey = dtb__392; Elab_dTypes.f_DtInst_dtInstTele = dtb__393; Elab_dTypes.f_DtInst_dtInstCtx = dtb__394; Elab_dTypes.f_DtInst_dtInstHead = dtb__395; Elab_dTypes.f_DtInst_dtInstSpan = dtb__396 } -> ((v_isBlanketInstHead (B_dData_dList.v_length dtb__393)) dtb__395)
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Elab/Meta.vuna"
let v_substClassParam = (fun (_upname : string) (arg : Core_dTerm.t_Term) (ty : Core_dTerm.t_Term) -> (((Core_dTerm.v_substVarAt 0) arg) ty))

# 780 "Vuna/Compiler/Elab/Meta.vuna"
let v_litEqName = (fun (tyName : string) -> (if (tyName = Base_dIntrinsics.v_strTypeName) then "bi_eq_str" else "bi_eq_int"))

# 833 "Vuna/Compiler/Elab/Meta.vuna"
let v_isStringImplicitDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__397) -> (match dtb__397 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__398, dtb__399) -> (match dtb__399 with
  | B_dData_dList.C_List_Nil -> (dtb__398 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 839 "Vuna/Compiler/Elab/Meta.vuna"
let v_implicitBinderRig = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isStringImplicitDomain ec) dom) then Core_dTerm.C_Rig_RigOmega else Core_dTerm.C_Rig_Rig0))

# 925 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxItemAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__400, dtb__401) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__400)) else ((v_ctxItemAt (mc0 - 1)) dtb__401))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 851 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderType = (fun (ctx : Elab_dTypes.t_Ctx) (_uec : Elab_dTypes.t_Ec) (lvl : int) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let idx = ((d - lvl) - 1) in (if (lvl < 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (idx < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__402) -> (B_dData_dMaybe.C_Maybe_Just ((((Elab_dTypes.v_varTypeValue ctx) idx) (B_dData_dTuple_dOps.v_secondOf dtb__402))))
  | _ -> failwith "DT: impossible branch"
))))))

# 956 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLayerSignatureFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__403) -> true
  | Core_dTerm.C_Value_VPi (dtb__404, dtb__405, dtb__406, dtb__407, dtb__408) -> ((v_isTypeLayerSignatureFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__408) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__404, 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__409, dtb__410, dtb__411) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__412) -> false
  | Core_dTerm.C_Value_VMeta (dtb__413, dtb__414) -> false
  | Core_dTerm.C_Value_VApp (dtb__415, dtb__416) -> false
  | Core_dTerm.C_Value_VCon (dtb__417, dtb__418) -> false
  | Core_dTerm.C_Value_VCase (dtb__419, dtb__420) -> false
  | Core_dTerm.C_Value_VProj (dtb__421, dtb__422, dtb__423, dtb__424, dtb__425) -> false
  | Core_dTerm.C_Value_VInt (dtb__426) -> false
  | Core_dTerm.C_Value_VNat (dtb__427) -> false
  | Core_dTerm.C_Value_VStr (dtb__428) -> false
  | Core_dTerm.C_Value_VBool (dtb__429) -> false
  | Core_dTerm.C_Value_VIf (dtb__430, dtb__431, dtb__432) -> false
  | Core_dTerm.C_Value_VFloat (dtb__433) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 953 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLayerSignature = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeLayerSignatureFuel 128) v))

# 984 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeDomainFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__434) -> true
  | Core_dTerm.C_Value_VPi (dtb__435, dtb__436, dtb__437, dtb__438, dtb__439) -> (if ((v_isTypeDomainFuel (fuel - 1)) dtb__438) then ((v_isTypeDomainFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__439) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__435, 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__440, dtb__441, dtb__442) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__443) -> false
  | Core_dTerm.C_Value_VMeta (dtb__444, dtb__445) -> false
  | Core_dTerm.C_Value_VApp (dtb__446, dtb__447) -> false
  | Core_dTerm.C_Value_VCon (dtb__448, dtb__449) -> false
  | Core_dTerm.C_Value_VCase (dtb__450, dtb__451) -> false
  | Core_dTerm.C_Value_VProj (dtb__452, dtb__453, dtb__454, dtb__455, dtb__456) -> false
  | Core_dTerm.C_Value_VInt (dtb__457) -> false
  | Core_dTerm.C_Value_VNat (dtb__458) -> false
  | Core_dTerm.C_Value_VStr (dtb__459) -> false
  | Core_dTerm.C_Value_VBool (dtb__460) -> false
  | Core_dTerm.C_Value_VIf (dtb__461, dtb__462, dtb__463) -> false
  | Core_dTerm.C_Value_VFloat (dtb__464) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 981 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeDomain = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeDomainFuel 128) v))

# 1006 "Vuna/Compiler/Elab/Meta.vuna"
let v_piBinderRig = (fun (implicit : bool) (dom : Core_dTerm.t_Value) -> ((Core_dTerm.v_rigOfBinder implicit) (v_isTypeDomain dom)))

# 1010 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfQty = (fun (implicit : bool) (isTypeDom : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (if (if implicit then true else isTypeDom) then Core_dTerm.C_Rig_Rig0 else (let nd_uscrut3 = qty in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__465) -> (match dtb__465 with
  | Frontend_dAst.C_Qty_Q1 -> Core_dTerm.C_Rig_Rig1
  | Frontend_dAst.C_Qty_Q0 -> Core_dTerm.C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))))

# 1050 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorTelescopeRigsIn = (fun (g : string) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match ((v_dtCtorLookup g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__466) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtCtorTelescope dtb__466))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1056 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dataParamRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__467, dtb__468) -> (if ((Elab_dTypes.v_dtDataName dtb__467) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtDataParams dtb__467)))) else ((v_dataParamRigsIn mc0) dtb__468))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1062 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instSignatureRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__469, dtb__470) -> (if ((Elab_dTypes.v_dtInstSym dtb__469) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (_up : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> Core_dTerm.C_Rig_Rig0)) (Elab_dTypes.v_dtInstTele dtb__469))) ((B_dData_dList.v_map (fun (_uc : Core_dTerm.t_Term) -> Core_dTerm.C_Rig_RigOmega)) (Elab_dTypes.v_dtInstCtx dtb__469))))) else ((v_instSignatureRigsIn mc0) dtb__470))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1070 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_piPrefixRigs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__471, dtb__472, dtb__473, dtb__474, dtb__475) -> (B_dData_dList.C_List__x58__x58_ (dtb__473, (v_piPrefixRigs dtb__475)))
  | _ -> B_dData_dList.C_List_Nil
))

# 1035 "Vuna/Compiler/Elab/Meta.vuna"
let v_headArgRigsOf = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (g : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__476) -> (v_piPrefixRigs dtb__476)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_ctorTelescopeRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__477) -> dtb__477
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataParamRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> dtb__478
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_instSignatureRigsIn g) insts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> dtb__479
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Elab/Meta.vuna"
let v_argRigsOfGlobals = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> { Core_dTerm.f_ArgRigs_argRigsFor = (fun (g : string) -> ((((v_headArgRigsOf globals) insts) datas) g)) })

# 1029 "Vuna/Compiler/Elab/Meta.vuna"
let v_argRigsOfEc = (fun (ec : Elab_dTypes.t_Ec) -> (((v_argRigsOfGlobals (Elab_dTypes.v_ecGlobalsTbl ec)) (Elab_dTypes.v_ecInstList ec)) (Elab_dTypes.v_ecDatas ec)))

# 606 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkTerm = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dObs.v_obsCountAt 2) "vuna.counter.meta.zonk") 1) in (((((Core_dEval.v_substSolvedMetasAtTblFuelWith (v_argRigsOfEc ec)) v_zonkFuelMax) (Elab_dTypes.v_ecSolTbl ec)) depth) t)))

# 1091 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueFor = (fun (isKnownData : (string) -> bool) (name : string) -> (if (Base_dIntrinsics.v_isUnboxedCanonical name) then false else (if (isKnownData name) then false else (B_dData_dBool.v_not (Base_dIntrinsics.v_isTypeConstructorName name)))))

# 1097 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_isTypeHeadOpaqueFor (fun (n : string) -> ((v_isDataFamilyName ec) n))) name))

# 1113 "Vuna/Compiler/Elab/Meta.vuna"
let v_isUniverseValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VType (dtb__480) -> true
  | _ -> false
))

# 1104 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isFamilyKindFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__481, dtb__482, dtb__483, dtb__484, dtb__485) -> (if (B_dData_dBool.v_not (v_isUniverseValue dtb__484)) then true else ((v_isFamilyKindFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__485) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__481, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1101 "Vuna/Compiler/Elab/Meta.vuna"
let v_isFamilyKindValue = (fun (v : Core_dTerm.t_Value) -> ((v_isFamilyKindFuel 64) v))

# 1137 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueHasImplicitPiFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__486, dtb__487, dtb__488, dtb__489, dtb__490) -> (if dtb__487 then true else ((v_valueHasImplicitPiFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__490) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__486, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1134 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueHasImplicitPi = (fun (v : Core_dTerm.t_Value) -> ((v_valueHasImplicitPiFuel 64) v))

# 1188 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeishValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VMeta (dtb__491, dtb__492) -> true
  | Core_dTerm.C_Value_VNeutral (dtb__493) -> true
  | Core_dTerm.C_Value_VPi (dtb__494, dtb__495, dtb__496, dtb__497, dtb__498) -> true
  | Core_dTerm.C_Value_VType (dtb__499) -> true
  | _ -> false
))

# 1195 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__500, dtb__501) -> (if (dtb__500 = mc0) then true else ((v_memLevel mc0) dtb__501))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1146 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueOpaqueGo = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match (forceV v) with
  | Core_dTerm.C_Value_VType (dtb__502) -> false
  | Core_dTerm.C_Value_VMeta (dtb__503, dtb__504) -> metaOpaque
  | Core_dTerm.C_Value_VNeutral (dtb__505) -> (match dtb__505 with
  | Core_dTerm.C_Neutral_NVar (dtb__506, dtb__507, dtb__508) -> (if (dtb__507 < depth) then (outerNVar dtb__507) else (if ((v_memLevel dtb__507) famLevels) then true else false))
  | Core_dTerm.C_Neutral_NGlobal (dtb__509, dtb__510) -> (if (headOpaque dtb__509) then true else ((((((((v_valueOpaqueTypeSpine fuel) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__510))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__511, dtb__512, dtb__513, dtb__514, dtb__515) -> (let fam2 = (if (v_isFamilyKindValue (forceV dtb__514)) then (B_dData_dList.C_List__x58__x58_ (depth, famLevels)) else famLevels) in (if ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__514) then true else ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) (depth + 1)) fam2) ((Core_dEval.v_applyClosure dtb__515) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__511, depth, B_dData_dList.C_List_Nil))))))))
  | Core_dTerm.C_Value_VLam (dtb__516, dtb__517, dtb__518) -> true
  | Core_dTerm.C_Value_VApp (dtb__519, dtb__520) -> true
  | Core_dTerm.C_Value_VCon (dtb__521, dtb__522) -> true
  | Core_dTerm.C_Value_VCase (dtb__523, dtb__524) -> true
  | Core_dTerm.C_Value_VProj (dtb__525, dtb__526, dtb__527, dtb__528, dtb__529) -> true
  | Core_dTerm.C_Value_VInt (dtb__530) -> true
  | Core_dTerm.C_Value_VNat (dtb__531) -> true
  | Core_dTerm.C_Value_VStr (dtb__532) -> true
  | Core_dTerm.C_Value_VBool (dtb__533) -> true
  | Core_dTerm.C_Value_VIf (dtb__534, dtb__535, dtb__536) -> true
  | Core_dTerm.C_Value_VFloat (dtb__537) -> true
  | _ -> failwith "DT: impossible branch"
)))
# 1177 "Vuna/Compiler/Elab/Meta.vuna"
and v_valueOpaqueTypeSpine = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match sp with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__538, dtb__539) -> (if (if (v_isTypeishValue dtb__538) then ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__538) else false) then true else ((((((((v_valueOpaqueTypeSpine (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__539))
  | _ -> failwith "DT: impossible branch"
)))

# 1128 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueOpaqueScoped = (fun (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> ((((((((v_valueOpaqueGo 128) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) v))

# 1201 "Vuna/Compiler/Elab/Meta.vuna"
let v_nvarOpaqueCtx = (fun (ctx : Elab_dTypes.t_Ctx) (lvl : int) -> (let idx = (((Elab_dTypes.v_ctxDepth ctx) - 1) - lvl) in (if (idx < 0) then false else (let nd_uscrut3 = ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__540) -> (match dtb__540 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__541; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__542 } -> (v_isFamilyKindValue (((Elab_dTypes.v_varTypeValue ctx) idx) dtb__542))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1214 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkValueOnly = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 1217 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyIn = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (v_zonkValueOnly ec)) true) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) v))

# 1231 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyDecl = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) ((v_zonkValueOnly ec) v)))

# 1245 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueDeclFieldOf = (fun (isOpaque : (Core_dTerm.t_Value) -> bool) (v : Core_dTerm.t_Value) -> (if (isOpaque v) then true else (v_valueHasImplicitPi v)))

# 1251 "Vuna/Compiler/Elab/Meta.vuna"
let v_needsRuntimeCastFlag = (fun (rig : Core_dTerm.t_Rig) (isOpaque : bool) -> (if (Core_dTerm.v_rigIsErased rig) then false else isOpaque))

# 1256 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueRuntimeBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> ((v_needsRuntimeCastFlag rig) (((v_isOpaqueRuntimeTyIn ec) ctx) dom)))

# 1259 "Vuna/Compiler/Elab/Meta.vuna"
let v_castErased = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_primEraseName)), t, Core_dTerm.C_Rig_Rig1, Base_dSource.v_spanEmpty)))

# 1310 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueVar = (fun (depth : int) (idxs : int B_dData_dList.t_List) (name : string) (i : int) -> (if (i < depth) then (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })) else (if ((v_memLevel (i - depth)) idxs) then (v_castErased (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 }))) else (Core_dTerm.C_Term_TVar (name, i, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })))))

# 1268 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_wrapOpaqueUsesFuel = (fun (fuel : int) (depth : int) (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TVar (dtb__543, dtb__544, dtb__545) -> ((((v_wrapOpaqueVar depth) idxs) dtb__543) dtb__544)
  | Core_dTerm.C_Term_TGlobal (dtb__546) -> (Core_dTerm.C_Term_TGlobal (dtb__546))
  | Core_dTerm.C_Term_TMeta (dtb__547) -> (Core_dTerm.C_Term_TMeta (dtb__547))
  | Core_dTerm.C_Term_TType (dtb__548) -> (Core_dTerm.C_Term_TType (dtb__548))
  | Core_dTerm.C_Term_TInt (dtb__549) -> (Core_dTerm.C_Term_TInt (dtb__549))
  | Core_dTerm.C_Term_TNat (dtb__550) -> (Core_dTerm.C_Term_TNat (dtb__550))
  | Core_dTerm.C_Term_TStr (dtb__551) -> (Core_dTerm.C_Term_TStr (dtb__551))
  | Core_dTerm.C_Term_TFloat (dtb__552) -> (Core_dTerm.C_Term_TFloat (dtb__552))
  | Core_dTerm.C_Term_TBool (dtb__553) -> (Core_dTerm.C_Term_TBool (dtb__553))
  | Core_dTerm.C_Term_TPi (dtb__554, dtb__555, dtb__556, dtb__557, dtb__558) -> (Core_dTerm.C_Term_TPi (dtb__554, dtb__555, dtb__556, ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__557), ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__558)))
  | Core_dTerm.C_Term_TLam (dtb__559, dtb__560, dtb__561, dtb__562, dtb__563) -> (let slot2 = (let nd_uscrut9 = dtb__561 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__564) -> (match dtb__564 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__565; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__566; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__567 } -> (let bt2 = (match dtb__566 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__569) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__569)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__567 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__568)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__565; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__559, dtb__560, slot2, dtb__562, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__563))))
  | Core_dTerm.C_Term_TApp (dtb__570, dtb__571, dtb__572, dtb__573) -> (Core_dTerm.C_Term_TApp (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__570), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__571), dtb__572, dtb__573))
  | Core_dTerm.C_Term_TCon (dtb__574, dtb__575) -> (Core_dTerm.C_Term_TCon (dtb__574, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__575)))
  | Core_dTerm.C_Term_TMk (dtb__576, dtb__577) -> (Core_dTerm.C_Term_TMk (dtb__576, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__577)))
  | Core_dTerm.C_Term_TRecord (dtb__578, dtb__579) -> (Core_dTerm.C_Term_TRecord (dtb__578, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__579)))
  | Core_dTerm.C_Term_TProj (dtb__580, dtb__581, dtb__582, dtb__583, dtb__584) -> (Core_dTerm.C_Term_TProj (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__580), dtb__581, dtb__582, dtb__583, dtb__584))
  | Core_dTerm.C_Term_TRecUpd (dtb__585, dtb__586, dtb__587, dtb__588, dtb__589) -> (Core_dTerm.C_Term_TRecUpd (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__585), dtb__586, dtb__587, dtb__588, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + (B_dData_dList.v_length dtb__587))) idxs) dtb__589)))
  | Core_dTerm.C_Term_TCase (dtb__590, dtb__591) -> (Core_dTerm.C_Term_TCase (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__590), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_wrapOpaqueAltFuel (fuel - 1)) depth) idxs) alt))) dtb__591)))
  | Core_dTerm.C_Term_TIf (dtb__592, dtb__593, dtb__594) -> (Core_dTerm.C_Term_TIf (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__592), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__593), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__594)))
  | _ -> failwith "DT: impossible branch"
)))
# 1319 "Vuna/Compiler/Elab/Meta.vuna"
and v_wrapOpaqueAltFuel = (fun (mc0 : int) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__595; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__596; Core_dTerm.f_CaseAlt_caseAltBody = dtb__597 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__595; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__596; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_wrapOpaqueUsesFuel (mc0 - 1)) (mc1 + (B_dData_dList.v_length dtb__596))) mc2) dtb__597) }
  | _ -> failwith "DT: impossible branch"
))

# 1265 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueUses = (fun (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_wrapOpaqueUsesFuel 512) 0) idxs) t))

# 1363 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataLinearName = (fun (ec : Elab_dTypes.t_Ec) (g : string) -> (match ((v_dtDataLookupEc ec) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__598) -> (Elab_dTypes.v_dtDataLinear dtb__598)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1369 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorLinearName = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__599) -> ((v_dataLinearName ec) (Elab_dTypes.v_dtCtorFamily dtb__599))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1334 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__600) -> (match dtb__600 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__601, dtb__602) -> (if ((v_dataLinearName ec) dtb__601) then true else (dtb__601 = Base_dIntrinsics.v_linFunTypeName))
  | Core_dTerm.C_Neutral_NVar (dtb__603, dtb__604, dtb__605) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__606, dtb__607) -> ((v_ctorLinearName ec) dtb__606)
  | Core_dTerm.C_Value_VType (dtb__608) -> false
  | Core_dTerm.C_Value_VPi (dtb__609, dtb__610, dtb__611, dtb__612, dtb__613) -> false
  | Core_dTerm.C_Value_VLam (dtb__614, dtb__615, dtb__616) -> false
  | Core_dTerm.C_Value_VMeta (dtb__617, dtb__618) -> false
  | Core_dTerm.C_Value_VApp (dtb__619, dtb__620) -> false
  | Core_dTerm.C_Value_VCase (dtb__621, dtb__622) -> false
  | Core_dTerm.C_Value_VProj (dtb__623, dtb__624, dtb__625, dtb__626, dtb__627) -> false
  | Core_dTerm.C_Value_VInt (dtb__628) -> false
  | Core_dTerm.C_Value_VNat (dtb__629) -> false
  | Core_dTerm.C_Value_VStr (dtb__630) -> false
  | Core_dTerm.C_Value_VBool (dtb__631) -> false
  | Core_dTerm.C_Value_VIf (dtb__632, dtb__633, dtb__634) -> false
  | Core_dTerm.C_Value_VFloat (dtb__635) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1324 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (Elab_dTypes.v_ecHasLinear ec) then (((v_isLinearTypeFuel 64) ec) v) else (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__636) -> (match dtb__636 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__637, dtb__638) -> (dtb__637 = Base_dIntrinsics.v_linFunTypeName)
  | _ -> false
)
  | _ -> false
))))

# 1359 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_anyLinearVals = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__639, dtb__640) -> (if (((v_isLinearTypeFuel mc0) mc1) dtb__639) then true else (((v_anyLinearVals mc0) mc1) dtb__640))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vuna/Compiler/Elab/Meta.vuna"
let v_linFunArgs = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__641) -> (match dtb__641 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__642, dtb__643) -> (if (dtb__642 = Base_dIntrinsics.v_linFunTypeName) then (let nd_uscrut5 = dtb__643 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__644, dtb__645) -> (match dtb__645 with
  | B_dData_dList.C_List__x58__x58_ (dtb__646, dtb__647) -> (match dtb__647 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__644; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__646 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1393 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigForLinearDomain = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dSource.t_Span) (name : string) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then (match rig with
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiag.C_Check_OkC (Core_dTerm.C_Rig_Rig1))
  | _ -> (((Base_dDiagnostics_dTc.v_tcErr1 sp) (Base_dDiagnostics_dTc.C_TcErr_LinearValueNeedsLinearBinder (name))) name)
) else (Base_dDiag.C_Check_OkC (rig))))

# 1403 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigCaseField = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (rig : Core_dTerm.t_Rig) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else rig))

# 1407 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfLinearValue = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_RigOmega))

# 1414 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxHasLinearItems = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__648, dtb__649) -> (match dtb__648 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__650; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__651 } -> (if ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) mc3) dtb__651)) then true else ((((v_ctxHasLinearItems mc0) mc1) dtb__649) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1411 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctxHasLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasLinearItems ec) ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0))

# 1424 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_outerScan = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__652, dtb__653, dtb__654) -> (if (if ((((v_outerScan mc0) mc1) mc2) dtb__652) then true else ((((v_outerScan mc0) mc1) mc2) dtb__653)) then true else ((((v_outerScan mc0) mc1) mc2) dtb__654))
  | Core_dTerm.C_Term_TCase (dtb__655, dtb__656) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__655) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__656))
  | Core_dTerm.C_Term_TRecUpd (dtb__657, dtb__658, dtb__659, dtb__660, dtb__661) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__657) then true else ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__659))) dtb__661))
  | Core_dTerm.C_Term_TRecord (dtb__662, dtb__663) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__663)
  | Core_dTerm.C_Term_TProj (dtb__664, dtb__665, dtb__666, dtb__667, dtb__668) -> ((((v_outerScan mc0) mc1) mc2) dtb__664)
  | Core_dTerm.C_Term_TMk (dtb__669, dtb__670) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__670)
  | Core_dTerm.C_Term_TCon (dtb__671, dtb__672) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__672)
  | Core_dTerm.C_Term_TApp (dtb__673, dtb__674, dtb__675, dtb__676) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__673) then true else ((((v_outerScan mc0) mc1) mc2) dtb__674))
  | Core_dTerm.C_Term_TLam (dtb__677, dtb__678, dtb__679, dtb__680, dtb__681) -> ((((v_outerScan mc0) mc1) (mc2 + 1)) dtb__681)
  | Core_dTerm.C_Term_TPi (dtb__682, dtb__683, dtb__684, dtb__685, dtb__686) -> false
  | Core_dTerm.C_Term_TVar (dtb__687, dtb__688, dtb__689) -> (if (dtb__688 > mc2) then (let nd_uscrut7 = ((v_ctxItemAt (dtb__688 - mc2)) (mc1).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__690) -> (match dtb__690 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__691; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__692 } -> ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) (dtb__688 - mc2)) dtb__692))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
))
# 1446 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanArgs = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__693, dtb__694) -> (match dtb__693 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__695; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__696 } -> (if ((((v_outerScan mc0) mc1) mc2) dtb__695) then true else ((((v_outerScanArgs mc0) mc1) mc2) dtb__694))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1451 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanAlts = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__697, dtb__698) -> (match dtb__697 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__699; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__700; Core_dTerm.f_CaseAlt_caseAltBody = dtb__701 } -> (if ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__700))) dtb__701) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__698))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1421 "Vuna/Compiler/Elab/Meta.vuna"
let v_termHasOuterLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (t : Core_dTerm.t_Term) -> ((((v_outerScan ec) ctx) 0) t))

# 1456 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataHead = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__702) -> (match dtb__702 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__703, dtb__704) -> (match ((v_dtDataLookup dtb__703) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 786 "Vuna/Compiler/Elab/Meta.vuna"
let v_isIndexDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if (v_isTypeDomain dom) then true else ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) ((Elab_dTypes.v_forceVal ec) dom))))

# 844 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderIndexDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (lvl : int) -> (match (((v_neutralBinderType ctx) ec) lvl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__706) -> ((v_isIndexDomain ec) dtb__706)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 896 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLikeWithCtx = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__707) -> true
  | Core_dTerm.C_Value_VPi (dtb__708, dtb__709, dtb__710, dtb__711, dtb__712) -> ((((v_isTypeLikeWithCtx (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__712) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("ty", 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VNeutral (dtb__713) -> (match dtb__713 with
  | Core_dTerm.C_Neutral_NVar (dtb__714, dtb__715, dtb__716) -> (match (((v_neutralBinderType ctx) ec) dtb__715) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__717) -> (v_isTypeDomain dtb__717)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__718, dtb__719) -> ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) v)
  | _ -> false
)
  | Core_dTerm.C_Value_VMeta (dtb__720, dtb__721) -> true
  | Core_dTerm.C_Value_VLam (dtb__722, dtb__723, dtb__724) -> false
  | Core_dTerm.C_Value_VApp (dtb__725, dtb__726) -> false
  | Core_dTerm.C_Value_VCon (dtb__727, dtb__728) -> false
  | Core_dTerm.C_Value_VCase (dtb__729, dtb__730) -> false
  | Core_dTerm.C_Value_VProj (dtb__731, dtb__732, dtb__733, dtb__734, dtb__735) -> false
  | Core_dTerm.C_Value_VInt (dtb__736) -> false
  | Core_dTerm.C_Value_VNat (dtb__737) -> false
  | Core_dTerm.C_Value_VStr (dtb__738) -> false
  | Core_dTerm.C_Value_VBool (dtb__739) -> false
  | Core_dTerm.C_Value_VIf (dtb__740, dtb__741, dtb__742) -> false
  | Core_dTerm.C_Value_VFloat (dtb__743) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 871 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isKindWithCtxFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__744) -> true
  | Core_dTerm.C_Value_VPi (dtb__745, dtb__746, dtb__747, dtb__748, dtb__749) -> (if ((((v_isTypeLikeWithCtx fuel) ctx) ec) dtb__748) then ((((v_isKindWithCtxFuel (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__749) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("kind", 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__750, dtb__751, dtb__752) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__753) -> false
  | Core_dTerm.C_Value_VMeta (dtb__754, dtb__755) -> false
  | Core_dTerm.C_Value_VApp (dtb__756, dtb__757) -> false
  | Core_dTerm.C_Value_VCon (dtb__758, dtb__759) -> false
  | Core_dTerm.C_Value_VCase (dtb__760, dtb__761) -> false
  | Core_dTerm.C_Value_VProj (dtb__762, dtb__763, dtb__764, dtb__765, dtb__766) -> false
  | Core_dTerm.C_Value_VInt (dtb__767) -> false
  | Core_dTerm.C_Value_VNat (dtb__768) -> false
  | Core_dTerm.C_Value_VStr (dtb__769) -> false
  | Core_dTerm.C_Value_VBool (dtb__770) -> false
  | Core_dTerm.C_Value_VIf (dtb__771, dtb__772, dtb__773) -> false
  | Core_dTerm.C_Value_VFloat (dtb__774) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 868 "Vuna/Compiler/Elab/Meta.vuna"
let v_isKindWithCtx = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_isKindWithCtxFuel 64) ctx) ec) v))

# 801 "Vuna/Compiler/Elab/Meta.vuna"
let v_isImplicitDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isIndexDomain ec) dom) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__775) -> false
  | Core_dTerm.C_Value_VIf (dtb__776, dtb__777, dtb__778) -> false
  | Core_dTerm.C_Value_VBool (dtb__779) -> false
  | Core_dTerm.C_Value_VStr (dtb__780) -> false
  | Core_dTerm.C_Value_VNat (dtb__781) -> false
  | Core_dTerm.C_Value_VInt (dtb__782) -> false
  | Core_dTerm.C_Value_VProj (dtb__783, dtb__784, dtb__785, dtb__786, dtb__787) -> false
  | Core_dTerm.C_Value_VCase (dtb__788, dtb__789) -> false
  | Core_dTerm.C_Value_VCon (dtb__790, dtb__791) -> false
  | Core_dTerm.C_Value_VApp (dtb__792, dtb__793) -> false
  | Core_dTerm.C_Value_VLam (dtb__794, dtb__795, dtb__796) -> false
  | Core_dTerm.C_Value_VType (dtb__797) -> false
  | Core_dTerm.C_Value_VPi (dtb__798, dtb__799, dtb__800, dtb__801, dtb__802) -> (((v_isKindWithCtx ctx) ec) ((Elab_dTypes.v_forceVal ec) dom))
  | Core_dTerm.C_Value_VNeutral (dtb__803) -> (match dtb__803 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__804, dtb__805) -> (match dtb__805 with
  | B_dData_dList.C_List_Nil -> (dtb__804 = Base_dIntrinsics.v_strTypeName)
  | _ -> (match dtb__803 with
  | Core_dTerm.C_Neutral_NVar (dtb__806, dtb__807, dtb__808) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__807)
  | _ -> false
)
)
  | _ -> (match dtb__803 with
  | Core_dTerm.C_Neutral_NVar (dtb__809, dtb__810, dtb__811) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__810)
  | _ -> false
)
)
  | Core_dTerm.C_Value_VMeta (dtb__812, dtb__813) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 49 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instantiateNullaryCtorFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut4 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VPi (dtb__814, dtb__815, dtb__816, dtb__817, dtb__818) -> (if dtb__815 then (if (((v_isImplicitDomain ctx) ec) dtb__817) then (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__819; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__820 } -> ((Base_dCommon.v_bind ((((v_instantiateNullaryCtorFuel (fuel - 1)) dtb__820) ctx) ((Core_dEval.v_applyClosure dtb__818) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__819)))) (fun (p : (Core_dTerm.t_Value, Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__821; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__822; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__823 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__821; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__819, dtb__822)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__823 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
))))

# 46 "Vuna/Compiler/Elab/Meta.vuna"
let v_instantiateNullaryCtor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> ((((v_instantiateNullaryCtorFuel 64) ec) ctx) v))

# 1466 "Vuna/Compiler/Elab/Meta.vuna"
let v_freshVarValue = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1477 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralHeadName = (fun (mc0 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__824, dtb__825) -> dtb__824
  | Core_dTerm.C_Neutral_NVar (dtb__826, dtb__827, dtb__828) -> dtb__826
  | _ -> failwith "DT: impossible branch"
))

# 1481 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolGlobal = (fun (name : string) -> (Base_dIntrinsics.v_isBoolCanonical name))

# 1473 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolType = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__829) -> (v_isBoolGlobal (v_neutralHeadName dtb__829))
  | _ -> false
))

# 1486 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortVal = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__830) -> true
  | _ -> false
))

# 516 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtor = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dSource.t_Span) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__831) -> (if ((v_isSortVal mc0) dtb__831) then (match (((v_dualFamilyOf mc0) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__832) -> (Base_dDiag.C_Check_OkC (dtb__832))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__831)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
) else (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__831)) mc3) mc4))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 1548 "Vuna/Compiler/Elab/Meta.vuna"
let v_mkCtorTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (ctor : Elab_dTypes.t_DtCtor) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dRepresentation.v_findDtData (Elab_dTypes.v_dtCtorFamily ctor)) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__833) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__833) then (Core_dTerm.C_Term_TMk (g, args)) else (Core_dTerm.C_Term_TCon (g, args)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TCon (g, args))
  | _ -> failwith "DT: impossible branch"
))

# 1571 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_shiftCtorArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__834, dtb__835) -> (match dtb__834 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__836; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__837 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Core_dTerm.v_shift 0) mc0) dtb__836); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__837 }, ((v_shiftCtorArgs mc0) dtb__835)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1580 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_etaCtorLa = (fun (mc0 : string) (mc1 : int) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__838, dtb__839) -> (match dtb__838 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__840; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 } -> (let binder = (Frontend_dReserved.v_etaBinderName mc1) in (Core_dTerm.C_Term_TLam (binder, dtb__841, B_dData_dMaybe.C_Maybe_Nothing, Base_dSource.v_spanEmpty, ((((v_etaCtorLa mc0) (mc1 + 1)) dtb__839) ((B_dData_dList.v_append mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (binder, (B_dData_dList.v_length dtb__839), { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 }, B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TCon (mc0, mc3))
  | _ -> failwith "DT: impossible branch"
))

# 1593 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__842, dtb__843) -> ((v_dropCount (n - 1)) dtb__843)
  | _ -> failwith "DT: impossible branch"
)))

# 1563 "Vuna/Compiler/Elab/Meta.vuna"
let v_etaCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let rest = ((v_dropCount (B_dData_dList.v_length args)) (Elab_dTypes.v_dtCtorTelescope ctor)) in (let k = (B_dData_dList.v_length rest) in ((((v_etaCtorLa (Elab_dTypes.v_dtCtorName ctor)) 0) rest) ((v_shiftCtorArgs k) args)))))

# 1500 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermOf = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__844) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__844)) then (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__844)) else (if ((B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__844)) = 0) then (Core_dTerm.C_Term_TCon (mc1, B_dData_dList.C_List_Nil)) else ((v_etaCtorTerm dtb__844) B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1508 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookupEc ec) name)) name))

# 97 "Vuna/Compiler/Elab/Meta.vuna"
let v_inferCtorRef = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (name : string) (tyTerm : Core_dTerm.t_Term) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__845) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__845)) then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__845)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let ctorTy = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm) in (if ((v_hasNoExplicitPi ec) ctorTy) then (let nd_uscrut7 = (((v_instantiateNullaryCtor ec) ctx) ctorTy) in (match nd_uscrut7 with
  | Base_dDiag.C_Check_ErrC (dtb__846) -> (Base_dDiag.C_Check_ErrC (dtb__846))
  | Base_dDiag.C_Check_OkC (dtb__847) -> (match dtb__847 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__848; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__849; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__850 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_nullaryCtorTerm dtb__845) dtb__849); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__848; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__850 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ctorTy; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | _ -> failwith "DT: impossible branch"
))

# 1511 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookup name) datas)) name))

# 1602 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_foldAppTerms = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__851, dtb__852) -> (match dtb__851 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__853; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__854 } -> ((v_foldAppTerms (Core_dTerm.C_Term_TApp (mc0, dtb__853, dtb__854, Base_dSource.v_spanEmpty))) dtb__852)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1519 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTermEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__855) -> (match ((v_dtCtorLookupEc mc0) dtb__855) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__856) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__856)) then (v_boolCtorTerm dtb__855) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__856))) then ((((v_mkCtorTerm (Elab_dTypes.v_ecDatas mc0)) dtb__856) dtb__855) mc2) else ((v_etaCtorTerm dtb__856) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__855))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1532 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTerm = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__857) -> (match ((v_dtCtorLookup dtb__857) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__858) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__858)) then (v_boolCtorTerm dtb__857) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__858))) then ((((v_mkCtorTerm mc0) dtb__858) dtb__857) mc2) else ((v_etaCtorTerm dtb__858) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__857))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1618 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__859, dtb__860, dtb__861) -> (match dtb__859 with
  | Frontend_dAst.C_Expr_EVar (dtb__862, dtb__863) -> (if (dtb__862 = "Type") then true else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__864, dtb__865) -> (if (dtb__864 = "Type") then true else false)
  | _ -> false
))

# 1613 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasFamParams = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__866, dtb__867, dtb__868, dtb__869, dtb__870, dtb__871) -> (if (dtb__866 <> "_") then (v_isSortExpr dtb__869) else false)
  | _ -> false
))

# 1624 "Vuna/Compiler/Elab/Meta.vuna"
let v_baseNameOf = (fun (name : string) -> (Base_dSource.v_lastSeg name))

# 1629 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyTable = (fun (ec : Elab_dTypes.t_Ec) -> (Elab_dTypes.v_ecCtorFamily ec))

# 1633 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCatchAllBody = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__872, dtb__873) -> (match dtb__872 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__874; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__875 } -> (match dtb__874 with
  | Frontend_dAst.C_Pat_PCon (dtb__876, dtb__877, dtb__878) -> (v_findCatchAllBody dtb__873)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (dtb__875))
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadName = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__879; f_DataHead_dataHeadKind = dtb__880; f_DataHead_dataHeadArity = dtb__881 } -> dtb__879
  | _ -> failwith "DT: impossible branch"
))

# 659 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadKind = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__882; f_DataHead_dataHeadKind = dtb__883; f_DataHead_dataHeadArity = dtb__884 } -> dtb__883
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadArity = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__885; f_DataHead_dataHeadKind = dtb__886; f_DataHead_dataHeadArity = dtb__887 } -> dtb__887
  | _ -> failwith "DT: impossible branch"
))
