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
let rec v_lookupSpanPair = (fun (mc0 : int) (mc1 : (int, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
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
  | Base_dDiagnostic.C_Check_ErrC (dtb__18) -> (match ((v_metaSpanOf ec) actual) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__19) dtb__18)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_metaSpanOf ec) expected) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withFallbackSpan dtb__20) dtb__18)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_ErrC (dtb__18))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_OkC (dtb__21) -> (Base_dDiagnostic.C_Check_OkC (((Elab_dTypes.v_ecPutSols ec) (Core_dTerm.v_solsList dtb__21))))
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
let rec v_collectSigsInto = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__135, dtb__136) -> (match dtb__135 with
  | Frontend_dAst.C_Decl_DSig (dtb__137, dtb__138, dtb__139, dtb__140) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__137) dtb__138) dtb__139) (Frontend_dAst.v_nodeRefSpan dtb__140)) dtb__136)
  | Frontend_dAst.C_Decl_DAxiom (dtb__141, dtb__142, dtb__143) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__141) B_dData_dList.C_List_Nil) dtb__142) (Frontend_dAst.v_nodeRefSpan dtb__143)) dtb__136)
  | Frontend_dAst.C_Decl_DExtern (dtb__144, dtb__145, dtb__146, dtb__147) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__144) B_dData_dList.C_List_Nil) dtb__146) (Frontend_dAst.v_nodeRefSpan dtb__147)) dtb__136)
  | Frontend_dAst.C_Decl_DFun (dtb__148, dtb__149, dtb__150, dtb__151) -> (if (Elab_dPrelude.v_redeclareBannedName dtb__148) then (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__151)) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (dtb__148))) dtb__148) else ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136))
  | Frontend_dAst.C_Decl_DData (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157, dtb__158, dtb__159, dtb__160, dtb__161) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DRecord (dtb__162, dtb__163, dtb__164, dtb__165, dtb__166, dtb__167, dtb__168) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DClass (dtb__169, dtb__170, dtb__171, dtb__172, dtb__173) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DInstance (dtb__174, dtb__175, dtb__176, dtb__177) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))
# 300 "Vuna/Compiler/Elab/Meta.vuna"
and v_collectSigOne = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (preludeBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (paramKinds : (string, Frontend_dAst.t_Expr B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : (string, Frontend_dAst.t_Expr B_dData_dList.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 B_dData_dList.t_List) (name : string) (ctx : Frontend_dAst.t_Expr B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) (rest : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (if (Elab_dPrelude.v_redeclareBannedName name) then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (name))) name) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) seen) then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_DuplicateSignature (name))) name) else ((((((v_collectSigsInto banned) preludeBanned) paramKinds) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) true) seen)) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = name; B_dData_dTuple.f_Tuple4_t4_u1 = ctx; B_dData_dTuple.f_Tuple4_t4_u2 = (((((((Elab_dSig.v_quantifyTopSigCtxCachedKinds (Elab_dSig.v_modulePrefixOf name)) banned) preludeBanned) paramKinds) ctx) ty) sp); B_dData_dTuple.f_Tuple4_t4_u3 = sp }, acc))) rest))))

# 259 "Vuna/Compiler/Elab/Meta.vuna"
let v_collectSigs = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let defined = (Elab_dSig.v_definedNames decls) in (let banned = (Elab_dSig.v_qualifiedBannedTbl defined) in (let preludeBanned = (Elab_dSig.v_topQuantBanned B_dData_dList.C_List_Nil) in ((((((v_collectSigsInto banned) preludeBanned) (Elab_dSig.v_dataParamKindTbl decls)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) B_dData_dList.C_List_Nil) decls)))))

# 317 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectDataDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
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
let v_dataShortNameOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 440 "Vuna/Compiler/Elab/Meta.vuna"
let v_typeNameOfDualCtor = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (if ((Base_dLoc.v_prefixOfName name) = "") then B_dData_dMaybe.C_Maybe_Nothing else (let fam = (Base_dLoc.v_prefixOfName name) in (if ((v_dataShortNameOf fam) = (Base_dLoc.v_lastSeg name)) then (match ((v_dtDataLookupEc ec) fam) with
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
let v_defaultOrOver = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : string) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__333, dtb__334) -> (match dtb__334 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__333))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
))

# 527 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtorGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__335) -> (let nd_uscrut7 = (((v_candidatesInFamily mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__335))) mc4) in (match nd_uscrut7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__336, dtb__337) -> (match dtb__337 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__336))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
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
let rec v_prependFamParams = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dLoc.t_Span) -> (match mc0 with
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

# 687 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_leadingImplicitCount = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__361, dtb__362, dtb__363, dtb__364, dtb__365) -> (if dtb__362 then (1 + (v_leadingImplicitCount dtb__365)) else 0)
  | _ -> 0
))

# 718 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_prependSigDictsGo = (fun (mc0 : (int) -> string) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__366, dtb__367) -> (Core_dTerm.C_Term_TPi ((mc0 mc4), true, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc3) dtb__366), (((((v_prependSigDictsGo mc0) (((Core_dTerm.v_shift 0) 1) mc1)) dtb__367) (mc3 + 1)) (mc4 + 1))))
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 714 "Vuna/Compiler/Elab/Meta.vuna"
let v_prependSigDicts = (fun (nameOf : (int) -> string) (ty : Core_dTerm.t_Term) (doms : Core_dTerm.t_Term B_dData_dList.t_List) (k : int) -> (((((v_prependSigDictsGo nameOf) ty) doms) 0) k))

# 729 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_insertSigDictsRev = (fun (mc0 : (int) -> string) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__368, dtb__369) -> (((((v_insertSigDictsRev mc0) ((((Core_dTerm.v_insertDictBinder (mc0 mc3)) mc4) dtb__368) mc1)) dtb__369) (mc3 - 1)) mc4)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 705 "Vuna/Compiler/Elab/Meta.vuna"
let v_insertSigDictsNamed = (fun (mc0 : (int) -> string) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term B_dData_dList.t_List) (mc3 : int) -> (match mc2 with
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> (if (mc3 <= 0) then ((((v_prependSigDicts mc0) mc1) mc2) 0) else (((((v_insertSigDictsRev mc0) mc1) mc2) ((B_dData_dList.v_length mc2) - 1)) (mc3 - 1)))
))

# 735 "Vuna/Compiler/Elab/Meta.vuna"
let v_sigDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 699 "Vuna/Compiler/Elab/Meta.vuna"
let v_insertSigDicts = (v_insertSigDictsNamed v_sigDictName)

# 740 "Vuna/Compiler/Elab/Meta.vuna"
let v_localSigDictName = (fun (base : int) (k : int) -> ("_dctx" ^ (string_of_int (base + k))))

# 747 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_leadingImplicitCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__370, dtb__371, dtb__372, dtb__373, dtb__374) -> (if dtb__371 then (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) dtb__373) in ((v_leadingImplicitCtxGo (((Elab_dTypes.v_ctxBindValue dtb__370) domVal) mc0)) dtb__374)) else mc0)
  | _ -> mc0
))

# 755 "Vuna/Compiler/Elab/Meta.vuna"
let v_leadingImplicitCtx = (fun (ty0 : Core_dTerm.t_Term) -> ((v_leadingImplicitCtxGo Elab_dTypes.v_emptyCtx) ty0))

# 759 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectClassDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__375, dtb__376) -> (match dtb__375 with
  | Frontend_dAst.C_Decl_DClass (dtb__377, dtb__378, dtb__379, dtb__380, dtb__381) -> ((v_collectClassDecls dtb__376) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__375; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__381) }, mc1)))
  | _ -> ((v_collectClassDecls dtb__376) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 766 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_collectInstDecls = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (match dtb__382 with
  | Frontend_dAst.C_Decl_DInstance (dtb__384, dtb__385, dtb__386, dtb__387) -> ((v_collectInstDecls dtb__383) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__382; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__387) }, mc1)))
  | _ -> ((v_collectInstDecls dtb__383) mc1)
)
  | B_dData_dList.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 774 "Vuna/Compiler/Elab/Meta.vuna"
let v_paramNameOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> dtb__388
  | B_dData_dList.C_List_Nil -> "_"
  | _ -> failwith "DT: impossible branch"
))

# 782 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgTermsGo = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (("x" ^ (string_of_int mc2)), (mc1 + ((mc3 - 1) - mc2)), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__390 }, ((((v_methodArgTermsGo dtb__391) mc1) (mc2 + 1)) mc3)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 779 "Vuna/Compiler/Elab/Meta.vuna"
let v_methodArgTerms = (fun (rigs : Core_dTerm.t_Rig B_dData_dList.t_List) (nFields : int) -> ((((v_methodArgTermsGo rigs) nFields) 0) (B_dData_dList.v_length rigs)))

# 789 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgLams = (fun (mc0 : Core_dTerm.t_Rig B_dData_dList.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__392, dtb__393) -> (Core_dTerm.C_Term_TLam (("x" ^ (string_of_int mc1)), dtb__392, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (((v_methodArgLams dtb__393) (mc1 + 1)) mc2)))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 797 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldVarName = (fun (i : int) -> ("_f" ^ (string_of_int i)))

# 806 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_fieldBinderGoGo = (fun (remaining : int) (n : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_fieldBinderGoGo (remaining - 1)) n) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldVarName (n - remaining)); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, acc)))))

# 803 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderGo = (fun (n : int) (i : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_fieldBinderGoGo (n - i)) n) acc))

# 800 "Vuna/Compiler/Elab/Meta.vuna"
let v_fieldBinderNames = (fun (n : int) -> (((v_fieldBinderGo n) 0) B_dData_dList.C_List_Nil))

# 815 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findClassByMethod = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtClass B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__394, dtb__395) -> (if ((B_dData_dList.v_memName mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (dtb__394).Elab_dTypes.f_DtClass_dtClassMethods)) then (B_dData_dMaybe.C_Maybe_Just (dtb__394)) else ((v_findClassByMethod mc0) dtb__395))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 836 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_allTeleArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__396) with
  | Core_dTerm.C_Term_TVar (dtb__398, dtb__399, dtb__400) -> (if (if (dtb__399 >= 0) then (dtb__399 < mc0) else false) then ((v_allTeleArgs mc0) dtb__397) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 827 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInstHead = (fun (n : int) (head : Core_dTerm.t_Term) -> (if (n <= 0) then false else (let nd_uscrut2 = (Elab_dTypes.v_flattenTaggedApp head) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> (match dtb__401 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__402; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__403 } -> (if (v_nonEmpty dtb__403) then ((v_allTeleArgs n) dtb__403) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 843 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBlanketInst = (fun (mc0 : Elab_dTypes.t_DtInst) -> (match mc0 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__404; Elab_dTypes.f_DtInst_dtInstSym = dtb__405; Elab_dTypes.f_DtInst_dtInstKey = dtb__406; Elab_dTypes.f_DtInst_dtInstTele = dtb__407; Elab_dTypes.f_DtInst_dtInstCtx = dtb__408; Elab_dTypes.f_DtInst_dtInstHead = dtb__409; Elab_dTypes.f_DtInst_dtInstSpan = dtb__410 } -> ((v_isBlanketInstHead (B_dData_dList.v_length dtb__407)) dtb__409)
  | _ -> failwith "DT: impossible branch"
))

# 849 "Vuna/Compiler/Elab/Meta.vuna"
let v_substClassParam = (fun (_upname : string) (arg : Core_dTerm.t_Term) (ty : Core_dTerm.t_Term) -> (((Core_dTerm.v_substVarAt 0) arg) ty))

# 853 "Vuna/Compiler/Elab/Meta.vuna"
let v_litEqName = (fun (tyName : string) -> (if (tyName = Base_dIntrinsics.v_strTypeName) then "bi_eq_str" else "bi_eq_int"))

# 908 "Vuna/Compiler/Elab/Meta.vuna"
let v_isStringImplicitDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__411) -> (match dtb__411 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__412, dtb__413) -> (match dtb__413 with
  | B_dData_dList.C_List_Nil -> (dtb__412 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 914 "Vuna/Compiler/Elab/Meta.vuna"
let v_implicitBinderRig = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isStringImplicitDomain ec) dom) then Core_dTerm.C_Rig_RigOmega else Core_dTerm.C_Rig_Rig0))

# 1000 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxItemAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__414, dtb__415) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__414)) else ((v_ctxItemAt (mc0 - 1)) dtb__415))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 926 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderType = (fun (ctx : Elab_dTypes.t_Ctx) (_uec : Elab_dTypes.t_Ec) (lvl : int) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let idx = ((d - lvl) - 1) in (if (lvl < 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (idx < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__416) -> (B_dData_dMaybe.C_Maybe_Just ((((Elab_dTypes.v_varTypeValue ctx) idx) (B_dData_dTuple_dOps.v_secondOf dtb__416))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1031 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLayerSignatureFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__417) -> true
  | Core_dTerm.C_Value_VPi (dtb__418, dtb__419, dtb__420, dtb__421, dtb__422) -> ((v_isTypeLayerSignatureFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__422) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__418, 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__423, dtb__424, dtb__425) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__426) -> false
  | Core_dTerm.C_Value_VMeta (dtb__427, dtb__428) -> false
  | Core_dTerm.C_Value_VApp (dtb__429, dtb__430) -> false
  | Core_dTerm.C_Value_VCon (dtb__431, dtb__432) -> false
  | Core_dTerm.C_Value_VCase (dtb__433, dtb__434) -> false
  | Core_dTerm.C_Value_VProj (dtb__435, dtb__436, dtb__437, dtb__438, dtb__439) -> false
  | Core_dTerm.C_Value_VInt (dtb__440) -> false
  | Core_dTerm.C_Value_VNat (dtb__441) -> false
  | Core_dTerm.C_Value_VStr (dtb__442) -> false
  | Core_dTerm.C_Value_VBool (dtb__443) -> false
  | Core_dTerm.C_Value_VIf (dtb__444, dtb__445, dtb__446) -> false
  | Core_dTerm.C_Value_VFloat (dtb__447) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1028 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeLayerSignature = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeLayerSignatureFuel 128) v))

# 1059 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeDomainFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__448) -> true
  | Core_dTerm.C_Value_VPi (dtb__449, dtb__450, dtb__451, dtb__452, dtb__453) -> (if ((v_isTypeDomainFuel (fuel - 1)) dtb__452) then ((v_isTypeDomainFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__453) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__449, 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__454, dtb__455, dtb__456) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__457) -> false
  | Core_dTerm.C_Value_VMeta (dtb__458, dtb__459) -> false
  | Core_dTerm.C_Value_VApp (dtb__460, dtb__461) -> false
  | Core_dTerm.C_Value_VCon (dtb__462, dtb__463) -> false
  | Core_dTerm.C_Value_VCase (dtb__464, dtb__465) -> false
  | Core_dTerm.C_Value_VProj (dtb__466, dtb__467, dtb__468, dtb__469, dtb__470) -> false
  | Core_dTerm.C_Value_VInt (dtb__471) -> false
  | Core_dTerm.C_Value_VNat (dtb__472) -> false
  | Core_dTerm.C_Value_VStr (dtb__473) -> false
  | Core_dTerm.C_Value_VBool (dtb__474) -> false
  | Core_dTerm.C_Value_VIf (dtb__475, dtb__476, dtb__477) -> false
  | Core_dTerm.C_Value_VFloat (dtb__478) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1056 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeDomain = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeDomainFuel 128) v))

# 1081 "Vuna/Compiler/Elab/Meta.vuna"
let v_piBinderRig = (fun (implicit : bool) (dom : Core_dTerm.t_Value) -> ((Core_dTerm.v_rigOfBinder implicit) (v_isTypeDomain dom)))

# 1085 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfQty = (fun (implicit : bool) (isTypeDom : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (if (if implicit then true else isTypeDom) then Core_dTerm.C_Rig_Rig0 else (let nd_uscrut3 = qty in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (match dtb__479 with
  | Frontend_dAst.C_Qty_Q1 -> Core_dTerm.C_Rig_Rig1
  | Frontend_dAst.C_Qty_Q0 -> Core_dTerm.C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))))

# 1125 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorTelescopeRigsIn = (fun (g : string) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match ((v_dtCtorLookup g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtCtorTelescope dtb__480))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1131 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dataParamRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__481, dtb__482) -> (if ((Elab_dTypes.v_dtDataName dtb__481) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtDataParams dtb__481)))) else ((v_dataParamRigsIn mc0) dtb__482))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1137 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instSignatureRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtInst B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__483, dtb__484) -> (if ((Elab_dTypes.v_dtInstSym dtb__483) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (_up : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> Core_dTerm.C_Rig_Rig0)) (Elab_dTypes.v_dtInstTele dtb__483))) ((B_dData_dList.v_map (fun (_uc : Core_dTerm.t_Term) -> Core_dTerm.C_Rig_RigOmega)) (Elab_dTypes.v_dtInstCtx dtb__483))))) else ((v_instSignatureRigsIn mc0) dtb__484))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1145 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_piPrefixRigs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__485, dtb__486, dtb__487, dtb__488, dtb__489) -> (B_dData_dList.C_List__x58__x58_ (dtb__487, (v_piPrefixRigs dtb__489)))
  | _ -> B_dData_dList.C_List_Nil
))

# 1110 "Vuna/Compiler/Elab/Meta.vuna"
let v_headArgRigsOf = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (g : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) g) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__490) -> (v_piPrefixRigs dtb__490)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_ctorTelescopeRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__491) -> dtb__491
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataParamRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> dtb__492
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_instSignatureRigsIn g) insts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> dtb__493
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1101 "Vuna/Compiler/Elab/Meta.vuna"
let v_argRigsOfGlobals = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> { Core_dTerm.f_ArgRigs_argRigsFor = (fun (g : string) -> ((((v_headArgRigsOf globals) insts) datas) g)) })

# 1104 "Vuna/Compiler/Elab/Meta.vuna"
let v_argRigsOfEc = (fun (ec : Elab_dTypes.t_Ec) -> (((v_argRigsOfGlobals (Elab_dTypes.v_ecGlobalsTbl ec)) (Elab_dTypes.v_ecInstList ec)) (Elab_dTypes.v_ecDatas ec)))

# 606 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkTerm = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dCompilerObs.v_obsCountAt 2) "vuna.counter.meta.zonk") 1) in (((((Core_dEval.v_substSolvedMetasAtTblFuelWith (v_argRigsOfEc ec)) v_zonkFuelMax) (Elab_dTypes.v_ecSolTbl ec)) depth) t)))

# 1166 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueFor = (fun (isKnownData : (string) -> bool) (name : string) -> (if (Base_dIntrinsics.v_isUnboxedCanonical name) then false else (if (isKnownData name) then false else (B_dData_dBool.v_not (Base_dIntrinsics.v_isTypeConstructorName name)))))

# 1172 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeHeadOpaqueEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_isTypeHeadOpaqueFor (fun (n : string) -> ((v_isDataFamilyName ec) n))) name))

# 1188 "Vuna/Compiler/Elab/Meta.vuna"
let v_isUniverseValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VType (dtb__494) -> true
  | _ -> false
))

# 1179 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isFamilyKindFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__495, dtb__496, dtb__497, dtb__498, dtb__499) -> (if (B_dData_dBool.v_not (v_isUniverseValue dtb__498)) then true else ((v_isFamilyKindFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__499) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__495, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1176 "Vuna/Compiler/Elab/Meta.vuna"
let v_isFamilyKindValue = (fun (v : Core_dTerm.t_Value) -> ((v_isFamilyKindFuel 64) v))

# 1212 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueHasImplicitPiFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__500, dtb__501, dtb__502, dtb__503, dtb__504) -> (if dtb__501 then true else ((v_valueHasImplicitPiFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__504) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__500, 0, B_dData_dList.C_List_Nil)))))))
  | _ -> false
)))

# 1209 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueHasImplicitPi = (fun (v : Core_dTerm.t_Value) -> ((v_valueHasImplicitPiFuel 64) v))

# 1263 "Vuna/Compiler/Elab/Meta.vuna"
let v_isTypeishValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VMeta (dtb__505, dtb__506) -> true
  | Core_dTerm.C_Value_VNeutral (dtb__507) -> true
  | Core_dTerm.C_Value_VPi (dtb__508, dtb__509, dtb__510, dtb__511, dtb__512) -> true
  | Core_dTerm.C_Value_VType (dtb__513) -> true
  | _ -> false
))

# 1270 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__514, dtb__515) -> (if (dtb__514 = mc0) then true else ((v_memLevel mc0) dtb__515))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1221 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_valueOpaqueGo = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match (forceV v) with
  | Core_dTerm.C_Value_VType (dtb__516) -> false
  | Core_dTerm.C_Value_VMeta (dtb__517, dtb__518) -> metaOpaque
  | Core_dTerm.C_Value_VNeutral (dtb__519) -> (match dtb__519 with
  | Core_dTerm.C_Neutral_NVar (dtb__520, dtb__521, dtb__522) -> (if (dtb__521 < depth) then (outerNVar dtb__521) else (if ((v_memLevel dtb__521) famLevels) then true else false))
  | Core_dTerm.C_Neutral_NGlobal (dtb__523, dtb__524) -> (if (headOpaque dtb__523) then true else ((((((((v_valueOpaqueTypeSpine fuel) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__524))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__525, dtb__526, dtb__527, dtb__528, dtb__529) -> (let fam2 = (if (v_isFamilyKindValue (forceV dtb__528)) then (B_dData_dList.C_List__x58__x58_ (depth, famLevels)) else famLevels) in (if ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__528) then true else ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) (depth + 1)) fam2) ((Core_dEval.v_applyClosure dtb__529) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__525, depth, B_dData_dList.C_List_Nil))))))))
  | Core_dTerm.C_Value_VLam (dtb__530, dtb__531, dtb__532) -> true
  | Core_dTerm.C_Value_VApp (dtb__533, dtb__534) -> true
  | Core_dTerm.C_Value_VCon (dtb__535, dtb__536) -> true
  | Core_dTerm.C_Value_VCase (dtb__537, dtb__538) -> true
  | Core_dTerm.C_Value_VProj (dtb__539, dtb__540, dtb__541, dtb__542, dtb__543) -> true
  | Core_dTerm.C_Value_VInt (dtb__544) -> true
  | Core_dTerm.C_Value_VNat (dtb__545) -> true
  | Core_dTerm.C_Value_VStr (dtb__546) -> true
  | Core_dTerm.C_Value_VBool (dtb__547) -> true
  | Core_dTerm.C_Value_VIf (dtb__548, dtb__549, dtb__550) -> true
  | Core_dTerm.C_Value_VFloat (dtb__551) -> true
  | _ -> failwith "DT: impossible branch"
)))
# 1252 "Vuna/Compiler/Elab/Meta.vuna"
and v_valueOpaqueTypeSpine = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (sp : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then true else (match sp with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__552, dtb__553) -> (if (if (v_isTypeishValue dtb__552) then ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__552) else false) then true else ((((((((v_valueOpaqueTypeSpine (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__553))
  | _ -> failwith "DT: impossible branch"
)))

# 1203 "Vuna/Compiler/Elab/Meta.vuna"
let v_valueOpaqueScoped = (fun (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int B_dData_dList.t_List) (v : Core_dTerm.t_Value) -> ((((((((v_valueOpaqueGo 128) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) v))

# 1276 "Vuna/Compiler/Elab/Meta.vuna"
let v_nvarOpaqueCtx = (fun (ctx : Elab_dTypes.t_Ctx) (lvl : int) -> (let idx = (((Elab_dTypes.v_ctxDepth ctx) - 1) - lvl) in (if (idx < 0) then false else (let nd_uscrut3 = ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__554) -> (match dtb__554 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__555; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__556 } -> (v_isFamilyKindValue (((Elab_dTypes.v_varTypeValue ctx) idx) dtb__556))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1289 "Vuna/Compiler/Elab/Meta.vuna"
let v_zonkValueOnly = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 1292 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyIn = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (v_zonkValueOnly ec)) true) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) v))

# 1306 "Vuna/Compiler/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyDecl = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) B_dData_dList.C_List_Nil) ((v_zonkValueOnly ec) v)))

# 1320 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueDeclFieldOf = (fun (isOpaque : (Core_dTerm.t_Value) -> bool) (v : Core_dTerm.t_Value) -> (if (isOpaque v) then true else (v_valueHasImplicitPi v)))

# 1326 "Vuna/Compiler/Elab/Meta.vuna"
let v_needsRuntimeCastFlag = (fun (rig : Core_dTerm.t_Rig) (isOpaque : bool) -> (if (Core_dTerm.v_rigIsErased rig) then false else isOpaque))

# 1331 "Vuna/Compiler/Elab/Meta.vuna"
let v_opaqueRuntimeBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> ((v_needsRuntimeCastFlag rig) (((v_isOpaqueRuntimeTyIn ec) ctx) dom)))

# 1334 "Vuna/Compiler/Elab/Meta.vuna"
let v_castErased = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_primEraseName)), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 1385 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueVar = (fun (depth : int) (idxs : int B_dData_dList.t_List) (name : string) (i : int) -> (if (i < depth) then (Core_dTerm.C_Term_TVar (name, i, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })) else (if ((v_memLevel (i - depth)) idxs) then (v_castErased (Core_dTerm.C_Term_TVar (name, i, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))) else (Core_dTerm.C_Term_TVar (name, i, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })))))

# 1343 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_wrapOpaqueUsesFuel = (fun (fuel : int) (depth : int) (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TVar (dtb__557, dtb__558, dtb__559) -> ((((v_wrapOpaqueVar depth) idxs) dtb__557) dtb__558)
  | Core_dTerm.C_Term_TGlobal (dtb__560) -> (Core_dTerm.C_Term_TGlobal (dtb__560))
  | Core_dTerm.C_Term_TMeta (dtb__561) -> (Core_dTerm.C_Term_TMeta (dtb__561))
  | Core_dTerm.C_Term_TType (dtb__562) -> (Core_dTerm.C_Term_TType (dtb__562))
  | Core_dTerm.C_Term_TInt (dtb__563) -> (Core_dTerm.C_Term_TInt (dtb__563))
  | Core_dTerm.C_Term_TNat (dtb__564) -> (Core_dTerm.C_Term_TNat (dtb__564))
  | Core_dTerm.C_Term_TStr (dtb__565) -> (Core_dTerm.C_Term_TStr (dtb__565))
  | Core_dTerm.C_Term_TFloat (dtb__566) -> (Core_dTerm.C_Term_TFloat (dtb__566))
  | Core_dTerm.C_Term_TBool (dtb__567) -> (Core_dTerm.C_Term_TBool (dtb__567))
  | Core_dTerm.C_Term_TPi (dtb__568, dtb__569, dtb__570, dtb__571, dtb__572) -> (Core_dTerm.C_Term_TPi (dtb__568, dtb__569, dtb__570, ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__571), ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__572)))
  | Core_dTerm.C_Term_TLam (dtb__573, dtb__574, dtb__575, dtb__576, dtb__577) -> (let slot2 = (let nd_uscrut9 = dtb__575 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__578) -> (match dtb__578 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__579; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__580; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__581 } -> (let bt2 = (match dtb__580 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__583) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__583)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__581 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__582)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__579; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__573, dtb__574, slot2, dtb__576, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__577))))
  | Core_dTerm.C_Term_TApp (dtb__584, dtb__585, dtb__586, dtb__587) -> (Core_dTerm.C_Term_TApp (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__584), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__585), dtb__586, dtb__587))
  | Core_dTerm.C_Term_TCon (dtb__588, dtb__589) -> (Core_dTerm.C_Term_TCon (dtb__588, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__589)))
  | Core_dTerm.C_Term_TMk (dtb__590, dtb__591) -> (Core_dTerm.C_Term_TMk (dtb__590, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__591)))
  | Core_dTerm.C_Term_TRecord (dtb__592, dtb__593) -> (Core_dTerm.C_Term_TRecord (dtb__592, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__593)))
  | Core_dTerm.C_Term_TProj (dtb__594, dtb__595, dtb__596, dtb__597, dtb__598) -> (Core_dTerm.C_Term_TProj (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__594), dtb__595, dtb__596, dtb__597, dtb__598))
  | Core_dTerm.C_Term_TRecUpd (dtb__599, dtb__600, dtb__601, dtb__602, dtb__603) -> (Core_dTerm.C_Term_TRecUpd (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__599), dtb__600, dtb__601, dtb__602, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + (B_dData_dList.v_length dtb__601))) idxs) dtb__603)))
  | Core_dTerm.C_Term_TCase (dtb__604, dtb__605) -> (Core_dTerm.C_Term_TCase (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__604), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_wrapOpaqueAltFuel (fuel - 1)) depth) idxs) alt))) dtb__605)))
  | Core_dTerm.C_Term_TIf (dtb__606, dtb__607, dtb__608) -> (Core_dTerm.C_Term_TIf (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__606), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__607), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__608)))
  | _ -> failwith "DT: impossible branch"
)))
# 1394 "Vuna/Compiler/Elab/Meta.vuna"
and v_wrapOpaqueAltFuel = (fun (mc0 : int) (mc1 : int) (mc2 : int B_dData_dList.t_List) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__609; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__610; Core_dTerm.f_CaseAlt_caseAltBody = dtb__611 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__609; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__610; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_wrapOpaqueUsesFuel (mc0 - 1)) (mc1 + (B_dData_dList.v_length dtb__610))) mc2) dtb__611) }
  | _ -> failwith "DT: impossible branch"
))

# 1340 "Vuna/Compiler/Elab/Meta.vuna"
let v_wrapOpaqueUses = (fun (idxs : int B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> ((((v_wrapOpaqueUsesFuel 512) 0) idxs) t))

# 1439 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataLinearName = (fun (ec : Elab_dTypes.t_Ec) (g : string) -> (match ((v_dtDataLookupEc ec) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__612) -> (Elab_dTypes.v_dtDataLinear dtb__612)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1445 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorLinearName = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> ((v_dataLinearName ec) (Elab_dTypes.v_dtCtorFamily dtb__613))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1409 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isLinearTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__614) -> (match dtb__614 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__615, dtb__616) -> (if (dtb__615 = Base_dIntrinsics.v_linFunTypeName) then true else (if ((v_dataLinearName ec) dtb__615) then true else (((v_anyLinearVals (fuel - 1)) ec) dtb__616)))
  | Core_dTerm.C_Neutral_NVar (dtb__617, dtb__618, dtb__619) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__620, dtb__621) -> ((v_ctorLinearName ec) dtb__620)
  | Core_dTerm.C_Value_VType (dtb__622) -> false
  | Core_dTerm.C_Value_VPi (dtb__623, dtb__624, dtb__625, dtb__626, dtb__627) -> false
  | Core_dTerm.C_Value_VLam (dtb__628, dtb__629, dtb__630) -> false
  | Core_dTerm.C_Value_VMeta (dtb__631, dtb__632) -> false
  | Core_dTerm.C_Value_VApp (dtb__633, dtb__634) -> false
  | Core_dTerm.C_Value_VCase (dtb__635, dtb__636) -> false
  | Core_dTerm.C_Value_VProj (dtb__637, dtb__638, dtb__639, dtb__640, dtb__641) -> false
  | Core_dTerm.C_Value_VInt (dtb__642) -> false
  | Core_dTerm.C_Value_VNat (dtb__643) -> false
  | Core_dTerm.C_Value_VStr (dtb__644) -> false
  | Core_dTerm.C_Value_VBool (dtb__645) -> false
  | Core_dTerm.C_Value_VIf (dtb__646, dtb__647, dtb__648) -> false
  | Core_dTerm.C_Value_VFloat (dtb__649) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 1435 "Vuna/Compiler/Elab/Meta.vuna"
and v_anyLinearVals = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__650, dtb__651) -> (if (((v_isLinearTypeFuel mc0) mc1) dtb__650) then true else (((v_anyLinearVals mc0) mc1) dtb__651))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1399 "Vuna/Compiler/Elab/Meta.vuna"
let v_isLinearType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (Elab_dTypes.v_ecHasLinear ec) then (((v_isLinearTypeFuel 64) ec) v) else (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__652) -> (match dtb__652 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__653, dtb__654) -> (dtb__653 = Base_dIntrinsics.v_linFunTypeName)
  | _ -> false
)
  | _ -> false
))))

# 1468 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_firstLinearValue = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__655, dtb__656) -> (if (mc0 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (((v_isLinearTypeFuel (mc0 - 1)) mc1) dtb__655) then (B_dData_dMaybe.C_Maybe_Just (dtb__655)) else (((v_firstLinearValue (mc0 - 1)) mc1) dtb__656)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1453 "Vuna/Compiler/Elab/Meta.vuna"
let v_linearContainmentOf = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__657) -> (match dtb__657 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__658, dtb__659) -> (if (if (dtb__658 = Base_dIntrinsics.v_linFunTypeName) then true else ((v_dataLinearName ec) dtb__658)) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_firstLinearValue 64) ec) dtb__659) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__660) -> (B_dData_dMaybe.C_Maybe_Just (dtb__658))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1479 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_containmentInTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__661, dtb__662, dtb__663, dtb__664, dtb__665) -> (match ((v_linearContainmentOf ec) dtb__664) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__666) -> (B_dData_dMaybe.C_Maybe_Just (dtb__666))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_containmentInTypeFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__665) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__661, 0, B_dData_dList.C_List_Nil))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_linearContainmentOf ec) v)
)))

# 1476 "Vuna/Compiler/Elab/Meta.vuna"
let v_containmentInType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_containmentInTypeFuel 64) ec) v))

# 1493 "Vuna/Compiler/Elab/Meta.vuna"
let v_linFunArgs = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__667) -> (match dtb__667 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__668, dtb__669) -> (if (dtb__668 = Base_dIntrinsics.v_linFunTypeName) then (let nd_uscrut5 = dtb__669 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__670, dtb__671) -> (match dtb__671 with
  | B_dData_dList.C_List__x58__x58_ (dtb__672, dtb__673) -> (match dtb__673 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__670; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__672 }))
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

# 1509 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigForLinearDomain = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (name : string) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> (match ((v_linearContainmentOf ec) dom) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__674) -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearInNonLinearType (dtb__674))) dtb__674)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_isLinearType ec) dom) then (match rig with
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiagnostic.C_Check_OkC (Core_dTerm.C_Rig_Rig1))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearValueNeedsLinearBinder (name))) name)
) else (Base_dDiagnostic.C_Check_OkC (rig)))
  | _ -> failwith "DT: impossible branch"
))

# 1522 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigCaseField = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (rig : Core_dTerm.t_Rig) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else rig))

# 1526 "Vuna/Compiler/Elab/Meta.vuna"
let v_rigOfLinearValue = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_RigOmega))

# 1533 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_ctxHasLinearItems = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : int) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__675, dtb__676) -> (match dtb__675 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__677; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__678 } -> (if ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) mc3) dtb__678)) then true else ((((v_ctxHasLinearItems mc0) mc1) dtb__676) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1530 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctxHasLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasLinearItems ec) ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0))

# 1543 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_outerScan = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__679, dtb__680, dtb__681) -> (if (if ((((v_outerScan mc0) mc1) mc2) dtb__679) then true else ((((v_outerScan mc0) mc1) mc2) dtb__680)) then true else ((((v_outerScan mc0) mc1) mc2) dtb__681))
  | Core_dTerm.C_Term_TCase (dtb__682, dtb__683) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__682) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__683))
  | Core_dTerm.C_Term_TRecUpd (dtb__684, dtb__685, dtb__686, dtb__687, dtb__688) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__684) then true else ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__686))) dtb__688))
  | Core_dTerm.C_Term_TRecord (dtb__689, dtb__690) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__690)
  | Core_dTerm.C_Term_TProj (dtb__691, dtb__692, dtb__693, dtb__694, dtb__695) -> ((((v_outerScan mc0) mc1) mc2) dtb__691)
  | Core_dTerm.C_Term_TMk (dtb__696, dtb__697) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__697)
  | Core_dTerm.C_Term_TCon (dtb__698, dtb__699) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__699)
  | Core_dTerm.C_Term_TApp (dtb__700, dtb__701, dtb__702, dtb__703) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__700) then true else ((((v_outerScan mc0) mc1) mc2) dtb__701))
  | Core_dTerm.C_Term_TLam (dtb__704, dtb__705, dtb__706, dtb__707, dtb__708) -> ((((v_outerScan mc0) mc1) (mc2 + 1)) dtb__708)
  | Core_dTerm.C_Term_TPi (dtb__709, dtb__710, dtb__711, dtb__712, dtb__713) -> false
  | Core_dTerm.C_Term_TVar (dtb__714, dtb__715, dtb__716) -> (if (dtb__715 > mc2) then (let nd_uscrut7 = ((v_ctxItemAt (dtb__715 - mc2)) (mc1).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__717) -> (match dtb__717 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__718; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__719 } -> ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) (dtb__715 - mc2)) dtb__719))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
))
# 1565 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanArgs = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__720, dtb__721) -> (match dtb__720 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__722; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__723 } -> (if ((((v_outerScan mc0) mc1) mc2) dtb__722) then true else ((((v_outerScanArgs mc0) mc1) mc2) dtb__721))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1570 "Vuna/Compiler/Elab/Meta.vuna"
and v_outerScanAlts = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__724, dtb__725) -> (match dtb__724 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__726; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__727; Core_dTerm.f_CaseAlt_caseAltBody = dtb__728 } -> (if ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__727))) dtb__728) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__725))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1540 "Vuna/Compiler/Elab/Meta.vuna"
let v_termHasOuterLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (t : Core_dTerm.t_Term) -> ((((v_outerScan ec) ctx) 0) t))

# 1575 "Vuna/Compiler/Elab/Meta.vuna"
let v_isDataHead = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__729) -> (match dtb__729 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__730, dtb__731) -> (match ((v_dtDataLookup dtb__730) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__732) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 859 "Vuna/Compiler/Elab/Meta.vuna"
let v_isIndexDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if (v_isTypeDomain dom) then true else ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) ((Elab_dTypes.v_forceVal ec) dom))))

# 919 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralBinderIndexDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (lvl : int) -> (match (((v_neutralBinderType ctx) ec) lvl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__733) -> ((v_isIndexDomain ec) dtb__733)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 971 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isTypeLikeWithCtx = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__734) -> true
  | Core_dTerm.C_Value_VPi (dtb__735, dtb__736, dtb__737, dtb__738, dtb__739) -> ((((v_isTypeLikeWithCtx (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__739) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("ty", 0, B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VNeutral (dtb__740) -> (match dtb__740 with
  | Core_dTerm.C_Neutral_NVar (dtb__741, dtb__742, dtb__743) -> (match (((v_neutralBinderType ctx) ec) dtb__742) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__744) -> (v_isTypeDomain dtb__744)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__745, dtb__746) -> ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) v)
  | _ -> false
)
  | Core_dTerm.C_Value_VMeta (dtb__747, dtb__748) -> true
  | Core_dTerm.C_Value_VLam (dtb__749, dtb__750, dtb__751) -> false
  | Core_dTerm.C_Value_VApp (dtb__752, dtb__753) -> false
  | Core_dTerm.C_Value_VCon (dtb__754, dtb__755) -> false
  | Core_dTerm.C_Value_VCase (dtb__756, dtb__757) -> false
  | Core_dTerm.C_Value_VProj (dtb__758, dtb__759, dtb__760, dtb__761, dtb__762) -> false
  | Core_dTerm.C_Value_VInt (dtb__763) -> false
  | Core_dTerm.C_Value_VNat (dtb__764) -> false
  | Core_dTerm.C_Value_VStr (dtb__765) -> false
  | Core_dTerm.C_Value_VBool (dtb__766) -> false
  | Core_dTerm.C_Value_VIf (dtb__767, dtb__768, dtb__769) -> false
  | Core_dTerm.C_Value_VFloat (dtb__770) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 946 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_isKindWithCtxFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__771) -> true
  | Core_dTerm.C_Value_VPi (dtb__772, dtb__773, dtb__774, dtb__775, dtb__776) -> (if ((((v_isTypeLikeWithCtx fuel) ctx) ec) dtb__775) then ((((v_isKindWithCtxFuel (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__776) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("kind", 0, B_dData_dList.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__777, dtb__778, dtb__779) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__780) -> false
  | Core_dTerm.C_Value_VMeta (dtb__781, dtb__782) -> false
  | Core_dTerm.C_Value_VApp (dtb__783, dtb__784) -> false
  | Core_dTerm.C_Value_VCon (dtb__785, dtb__786) -> false
  | Core_dTerm.C_Value_VCase (dtb__787, dtb__788) -> false
  | Core_dTerm.C_Value_VProj (dtb__789, dtb__790, dtb__791, dtb__792, dtb__793) -> false
  | Core_dTerm.C_Value_VInt (dtb__794) -> false
  | Core_dTerm.C_Value_VNat (dtb__795) -> false
  | Core_dTerm.C_Value_VStr (dtb__796) -> false
  | Core_dTerm.C_Value_VBool (dtb__797) -> false
  | Core_dTerm.C_Value_VIf (dtb__798, dtb__799, dtb__800) -> false
  | Core_dTerm.C_Value_VFloat (dtb__801) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 943 "Vuna/Compiler/Elab/Meta.vuna"
let v_isKindWithCtx = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_isKindWithCtxFuel 64) ctx) ec) v))

# 874 "Vuna/Compiler/Elab/Meta.vuna"
let v_isImplicitDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isIndexDomain ec) dom) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__802) -> false
  | Core_dTerm.C_Value_VIf (dtb__803, dtb__804, dtb__805) -> false
  | Core_dTerm.C_Value_VBool (dtb__806) -> false
  | Core_dTerm.C_Value_VStr (dtb__807) -> false
  | Core_dTerm.C_Value_VNat (dtb__808) -> false
  | Core_dTerm.C_Value_VInt (dtb__809) -> false
  | Core_dTerm.C_Value_VProj (dtb__810, dtb__811, dtb__812, dtb__813, dtb__814) -> false
  | Core_dTerm.C_Value_VCase (dtb__815, dtb__816) -> false
  | Core_dTerm.C_Value_VCon (dtb__817, dtb__818) -> false
  | Core_dTerm.C_Value_VApp (dtb__819, dtb__820) -> false
  | Core_dTerm.C_Value_VLam (dtb__821, dtb__822, dtb__823) -> false
  | Core_dTerm.C_Value_VType (dtb__824) -> false
  | Core_dTerm.C_Value_VPi (dtb__825, dtb__826, dtb__827, dtb__828, dtb__829) -> (((v_isKindWithCtx ctx) ec) ((Elab_dTypes.v_forceVal ec) dom))
  | Core_dTerm.C_Value_VNeutral (dtb__830) -> (match dtb__830 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__831, dtb__832) -> (match dtb__832 with
  | B_dData_dList.C_List_Nil -> (dtb__831 = Base_dIntrinsics.v_strTypeName)
  | _ -> (match dtb__830 with
  | Core_dTerm.C_Neutral_NVar (dtb__833, dtb__834, dtb__835) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__834)
  | _ -> false
)
)
  | _ -> (match dtb__830 with
  | Core_dTerm.C_Neutral_NVar (dtb__836, dtb__837, dtb__838) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__837)
  | _ -> false
)
)
  | Core_dTerm.C_Value_VMeta (dtb__839, dtb__840) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 49 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_instantiateNullaryCtorFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut4 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VPi (dtb__841, dtb__842, dtb__843, dtb__844, dtb__845) -> (if dtb__842 then (if (((v_isImplicitDomain ctx) ec) dtb__844) then (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__846; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__847 } -> ((Base_dCheck.v_bind ((((v_instantiateNullaryCtorFuel (fuel - 1)) dtb__847) ctx) ((Core_dEval.v_applyClosure dtb__845) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__846)))) (fun (p : (Core_dTerm.t_Value, Core_dTerm.t_Term B_dData_dList.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__848; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__849; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__850 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__848; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.C_List__x58__x58_ (dtb__846, dtb__849)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__850 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
))))

# 46 "Vuna/Compiler/Elab/Meta.vuna"
let v_instantiateNullaryCtor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> ((((v_instantiateNullaryCtorFuel 64) ec) ctx) v))

# 1585 "Vuna/Compiler/Elab/Meta.vuna"
let v_freshVarValue = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, B_dData_dList.C_List_Nil)))))

# 1596 "Vuna/Compiler/Elab/Meta.vuna"
let v_neutralHeadName = (fun (mc0 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__851, dtb__852) -> dtb__851
  | Core_dTerm.C_Neutral_NVar (dtb__853, dtb__854, dtb__855) -> dtb__853
  | _ -> failwith "DT: impossible branch"
))

# 1600 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolGlobal = (fun (name : string) -> (Base_dIntrinsics.v_isBoolCanonical name))

# 1592 "Vuna/Compiler/Elab/Meta.vuna"
let v_isBoolType = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__856) -> (v_isBoolGlobal (v_neutralHeadName dtb__856))
  | _ -> false
))

# 1605 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortVal = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__857) -> true
  | _ -> false
))

# 516 "Vuna/Compiler/Elab/Meta.vuna"
let v_resolveOverCtor = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__858) -> (if ((v_isSortVal mc0) dtb__858) then (match (((v_dualFamilyOf mc0) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__859) -> (Base_dDiagnostic.C_Check_OkC (dtb__859))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__858)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
) else (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__858)) mc3) mc4))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 1667 "Vuna/Compiler/Elab/Meta.vuna"
let v_mkCtorTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (ctor : Elab_dTypes.t_DtCtor) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ((Elab_dRepresentation.v_findDtData (Elab_dTypes.v_dtCtorFamily ctor)) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__860) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__860) then (Core_dTerm.C_Term_TMk (g, args)) else (Core_dTerm.C_Term_TCon (g, args)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TCon (g, args))
  | _ -> failwith "DT: impossible branch"
))

# 1690 "Vuna/Compiler/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_shiftCtorArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__861, dtb__862) -> (match dtb__861 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__863; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__864 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Core_dTerm.v_shift 0) mc0) dtb__863); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__864 }, ((v_shiftCtorArgs mc0) dtb__862)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1699 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_etaCtorLa = (fun (mc0 : string) (mc1 : int) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__865, dtb__866) -> (match dtb__865 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__867; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__868 } -> (let binder = (Frontend_dReserved.v_etaBinderName mc1) in (Core_dTerm.C_Term_TLam (binder, dtb__868, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((((v_etaCtorLa mc0) (mc1 + 1)) dtb__866) ((B_dData_dList.v_append mc3) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (binder, (B_dData_dList.v_length dtb__866), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__868 }, B_dData_dList.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Core_dTerm.C_Term_TCon (mc0, mc3))
  | _ -> failwith "DT: impossible branch"
))

# 1712 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__869, dtb__870) -> ((v_dropCount (n - 1)) dtb__870)
  | _ -> failwith "DT: impossible branch"
)))

# 1682 "Vuna/Compiler/Elab/Meta.vuna"
let v_etaCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let rest = ((v_dropCount (B_dData_dList.v_length args)) (Elab_dTypes.v_dtCtorTelescope ctor)) in (let k = (B_dData_dList.v_length rest) in ((((v_etaCtorLa (Elab_dTypes.v_dtCtorName ctor)) 0) rest) ((v_shiftCtorArgs k) args)))))

# 1619 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermOf = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__871) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__871)) then (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__871)) else (if ((B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__871)) = 0) then (Core_dTerm.C_Term_TCon (mc1, B_dData_dList.C_List_Nil)) else ((v_etaCtorTerm dtb__871) B_dData_dList.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1627 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTermEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookupEc ec) name)) name))

# 97 "Vuna/Compiler/Elab/Meta.vuna"
let v_inferCtorRef = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (name : string) (tyTerm : Core_dTerm.t_Term) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__872) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__872)) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__872)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dPrelude.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let ctorTy = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm) in (if ((v_hasNoExplicitPi ec) ctorTy) then (let nd_uscrut7 = (((v_instantiateNullaryCtor ec) ctx) ctorTy) in (match nd_uscrut7 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__873) -> (Base_dDiagnostic.C_Check_ErrC (dtb__873))
  | Base_dDiagnostic.C_Check_OkC (dtb__874) -> (match dtb__874 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__875; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__876; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__877 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_nullaryCtorTerm dtb__872) dtb__876); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__875; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__877 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ctorTy; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | _ -> failwith "DT: impossible branch"
))

# 1630 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorRefTerm = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookup name) datas)) name))

# 1721 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_foldAppTerms = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__878, dtb__879) -> (match dtb__878 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__880; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__881 } -> ((v_foldAppTerms (Core_dTerm.C_Term_TApp (mc0, dtb__880, dtb__881, Base_dLoc.v_spanEmpty))) dtb__879)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1638 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTermEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__882) -> (match ((v_dtCtorLookupEc mc0) dtb__882) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__883) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__883)) then (v_boolCtorTerm dtb__882) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__883))) then ((((v_mkCtorTerm (Elab_dTypes.v_ecDatas mc0)) dtb__883) dtb__882) mc2) else ((v_etaCtorTerm dtb__883) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__882))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1651 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorAppTerm = (fun (mc0 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__884) -> (match ((v_dtCtorLookup dtb__884) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__885) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__885)) then (v_boolCtorTerm dtb__884) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__885))) then ((((v_mkCtorTerm mc0) dtb__885) dtb__884) mc2) else ((v_etaCtorTerm dtb__885) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__884))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1737 "Vuna/Compiler/Elab/Meta.vuna"
let v_isSortExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__886, dtb__887, dtb__888) -> (match dtb__886 with
  | Frontend_dAst.C_Expr_EVar (dtb__889, dtb__890) -> (if (dtb__889 = "Type") then true else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__891, dtb__892) -> (if (dtb__891 = "Type") then true else false)
  | _ -> false
))

# 1732 "Vuna/Compiler/Elab/Meta.vuna"
let v_hasFamParams = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__893, dtb__894, dtb__895, dtb__896, dtb__897, dtb__898) -> (if (dtb__893 <> "_") then (v_isSortExpr dtb__896) else false)
  | _ -> false
))

# 1743 "Vuna/Compiler/Elab/Meta.vuna"
let v_baseNameOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 1748 "Vuna/Compiler/Elab/Meta.vuna"
let v_ctorFamilyTable = (fun (ec : Elab_dTypes.t_Ec) -> (Elab_dTypes.v_ecCtorFamily ec))

# 1752 "Vuna/Compiler/Elab/Meta.vuna"
let rec v_findCatchAllBody = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__899, dtb__900) -> (match dtb__899 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__901; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__902 } -> (match dtb__901 with
  | Frontend_dAst.C_Pat_PCon (dtb__903, dtb__904, dtb__905) -> (v_findCatchAllBody dtb__900)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (dtb__902))
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadName = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__906; f_DataHead_dataHeadKind = dtb__907; f_DataHead_dataHeadArity = dtb__908 } -> dtb__906
  | _ -> failwith "DT: impossible branch"
))

# 659 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadKind = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__909; f_DataHead_dataHeadKind = dtb__910; f_DataHead_dataHeadArity = dtb__911 } -> dtb__910
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Elab/Meta.vuna"
let v_dataHeadArity = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__912; f_DataHead_dataHeadKind = dtb__913; f_DataHead_dataHeadArity = dtb__914 } -> dtb__914
  | _ -> failwith "DT: impossible branch"
))
