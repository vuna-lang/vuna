open Vuna_runtime
type t_ValueEntry = C_ValueEntry_VECtor of (Elab_dTypes.t_DtCtor) | C_ValueEntry_VEDef of (Core_dTerm.t_Term)
and t_DataHead = { f_DataHead_dataHeadName : string; f_DataHead_dataHeadKind : Core_dTerm.t_Term; f_DataHead_dataHeadArity : int }

# 33 "Vunac/Elab/Meta.vuna"
let rec v_hasNoExplicitPiFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VPi (dtb__0, dtb__1, dtb__2, dtb__3, dtb__4) -> (if dtb__1 then (((v_hasNoExplicitPiFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__4) ((Elab_dTypes.v_forceVal ec) dtb__3))) else false)
  | _ -> true
))))

# 30 "Vunac/Elab/Meta.vuna"
let v_hasNoExplicitPi = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_hasNoExplicitPiFuel 128) ec) v))

# 78 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_zipTeleRigs = (fun (mc0 : Core_dTerm.t_Term Core.t_List) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__5, dtb__6) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__5; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__7) }, ((v_zipTeleRigs dtb__6) dtb__8)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vunac/Elab/Meta.vuna"
let v_nullaryCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (metas : Core_dTerm.t_Term Core.t_List) -> (if ((B_dData_dList.v_length metas) = (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope ctor))) then (Core_dTerm.C_Term_TCon ((Elab_dTypes.v_dtCtorName ctor), ((v_zipTeleRigs metas) (Elab_dTypes.v_dtCtorTelescope ctor)))) else (Core_dTerm.C_Term_TGlobal ((Elab_dTypes.v_dtCtorName ctor)))))

# 85 "Vunac/Elab/Meta.vuna"
let v_boolCtorValue = (fun (name : string) -> (if (name = Base_dIntrinsics.v_boolTrueCtor) then (B_dData_dMaybe.C_Maybe_Just (true)) else (if (name = Base_dIntrinsics.v_boolFalseCtor) then (B_dData_dMaybe.C_Maybe_Just (false)) else B_dData_dMaybe.C_Maybe_Nothing)))

# 89 "Vunac/Elab/Meta.vuna"
let v_boolCtorTerm = (fun (name : string) -> (let nd_uscrut1 = (v_boolCtorValue name) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (name))
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> (if dtb__9 then (Core_dTerm.C_Term_TBool (true)) else (Core_dTerm.C_Term_TBool (false)))
  | _ -> failwith "DT: impossible branch"
)))

# 123 "Vunac/Elab/Meta.vuna"
let rec v_lookupSpanPair = (fun (mc0 : int) (mc1 : (int, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> (if (dtb__12 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__13)) else ((v_lookupSpanPair mc0) dtb__11))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vunac/Elab/Meta.vuna"
let rec v_metaSpanOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VApp (dtb__14, dtb__15) -> ((v_metaSpanOf mc0) dtb__14)
  | Core_dTerm.C_Value_VMeta (dtb__16, dtb__17) -> ((v_lookupSpanPair dtb__16) (Elab_dTypes.v_ecMetaSpans mc0))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 127 "Vunac/Elab/Meta.vuna"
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

# 143 "Vunac/Elab/Meta.vuna"
let rec v_unsolvedFromGo = (fun (remaining : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) -> (if (remaining <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let i = (stop - remaining) in (match ((Core_dTerm.v_metaLookup i) sols) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (((v_unsolvedFromGo (remaining - 1)) stop) sols)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (i))
  | _ -> failwith "DT: impossible branch"
))))

# 140 "Vunac/Elab/Meta.vuna"
let v_unsolvedFrom = (fun (i : int) (stop : int) (sols : (int, Core_dTerm.t_Value) B_dContainer_dHashMap.t_HashMap) -> (((v_unsolvedFromGo (stop - i)) stop) sols))

# 154 "Vunac/Elab/Meta.vuna"
let rec v_memMetaId = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__23, dtb__24) -> (if (dtb__23 = mc0) then true else ((v_memMetaId mc0) dtb__24))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 194 "Vunac/Elab/Meta.vuna"
let rec v_termMetasAll = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__25, dtb__26, dtb__27) -> ((B_dData_dList.v_append (v_termMetasAll dtb__25)) ((B_dData_dList.v_append (v_termMetasAll dtb__26)) (v_termMetasAll dtb__27)))
  | Core_dTerm.C_Term_TBool (dtb__28) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TFloat (dtb__29) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TStr (dtb__30) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TNat (dtb__31) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TInt (dtb__32) -> Core.C_List_Nil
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
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in ((B_dData_dList.v_append tys) (v_termMetasAll dtb__59)))
  | Core_dTerm.C_Term_TPi (dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> ((B_dData_dList.v_append (v_termMetasAll dtb__67)) (v_termMetasAll dtb__68))
  | Core_dTerm.C_Term_TType (dtb__69) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__70) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__71, dtb__72, dtb__73) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__74) -> (Core.C_List__x58__x58_ (dtb__74, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))
# 222 "Vunac/Elab/Meta.vuna"
and v_termMetasAllMaybe = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (v_termMetasAll dtb__75)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vunac/Elab/Meta.vuna"
let rec v_termMetasRuntime = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TIf (dtb__76, dtb__77, dtb__78) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__76)) ((B_dData_dList.v_append (v_termMetasRuntime dtb__77)) (v_termMetasRuntime dtb__78)))
  | Core_dTerm.C_Term_TBool (dtb__79) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TFloat (dtb__80) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TStr (dtb__81) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TNat (dtb__82) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TInt (dtb__83) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TCase (dtb__84, dtb__85) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__84)) ((B_dData_dList.v_concatMap (fun (alt : Core_dTerm.t_CaseAlt) -> (v_termMetasRuntime (Core_dTerm.v_caseAltBody alt)))) dtb__85))
  | Core_dTerm.C_Term_TRecUpd (dtb__86, dtb__87, dtb__88, dtb__89, dtb__90) -> ((B_dData_dList.v_append (v_termMetasRuntime dtb__86)) (v_termMetasRuntime dtb__90))
  | Core_dTerm.C_Term_TProj (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> (v_termMetasRuntime dtb__91)
  | Core_dTerm.C_Term_TRecord (dtb__96, dtb__97) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then Core.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__97)
  | Core_dTerm.C_Term_TMk (dtb__98, dtb__99) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then Core.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__99)
  | Core_dTerm.C_Term_TCon (dtb__100, dtb__101) -> ((B_dData_dList.v_concatMap (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (if (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p)) then Core.C_List_Nil else (v_termMetasRuntime (B_dData_dTuple_dOps.v_firstOf p))))) dtb__101)
  | Core_dTerm.C_Term_TApp (dtb__102, dtb__103, dtb__104, dtb__105) -> (if (Core_dTerm.v_rigIsErased dtb__104) then (v_termMetasRuntime dtb__102) else ((B_dData_dList.v_append (v_termMetasRuntime dtb__102)) (v_termMetasRuntime dtb__103)))
  | Core_dTerm.C_Term_TLam (dtb__106, dtb__107, dtb__108, dtb__109, dtb__110) -> (v_termMetasRuntime dtb__110)
  | Core_dTerm.C_Term_TPi (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> ((B_dData_dList.v_append (v_termMetasAll dtb__114)) (v_termMetasAll dtb__115))
  | Core_dTerm.C_Term_TType (dtb__116) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TGlobal (dtb__117) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TVar (dtb__118, dtb__119, dtb__120) -> Core.C_List_Nil
  | Core_dTerm.C_Term_TMeta (dtb__121) -> (Core.C_List__x58__x58_ (dtb__121, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vunac/Elab/Meta.vuna"
let v_relevantMetas = (fun (ec : Elab_dTypes.t_Ec) -> ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (d : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> (v_termMetasRuntime (B_dData_dTuple_dOps.v_secondOf (Obj.magic d))))) (Elab_dTypes.v_ecDefs ec))) ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> ((B_dData_dList.v_concatMap v_termMetasAll) ((B_dData_dList.v_map Elab_dTypes.v_dtCtorType) (Elab_dTypes.v_dtDataCtors d))))) (Elab_dTypes.v_ecDatas ec))))

# 226 "Vunac/Elab/Meta.vuna"
let v_maxInt = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 229 "Vunac/Elab/Meta.vuna"
let rec v_globalLookup = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__122, dtb__123) -> (match dtb__122 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__124; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__125 } -> (if (mc0 = dtb__124) then (B_dData_dMaybe.C_Maybe_Just (dtb__125)) else ((v_globalLookup mc0) dtb__123))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vunac/Elab/Meta.vuna"
let v_globalsLookup = (fun (name : string) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (Elab_dTypes.v_ecGlobalsTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__126) -> (B_dData_dMaybe.C_Maybe_Just (dtb__126))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (ec).Elab_dTypes.f_Ec_ecGlobalsComplete then B_dData_dMaybe.C_Maybe_Nothing else ((v_globalLookup name) globals))
  | _ -> failwith "DT: impossible branch"
))

# 248 "Vunac/Elab/Meta.vuna"
let v_globalsTableOf = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) globals) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 252 "Vunac/Elab/Meta.vuna"
let rec v_memSig = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__127, dtb__128) -> (match dtb__127 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__129; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__130 } -> (if (((Core.v__x61__x61_ _uctx0) dtb__129) mc1) then true else (((v_memSig _uctx0) dtb__128) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 256 "Vunac/Elab/Meta.vuna"
let rec v_memDefName = (fun (mc0 : string) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__134 } -> (if (dtb__133 = mc0) then true else ((v_memDefName mc0) dtb__132))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vunac/Elab/Meta.vuna"
let rec v_collectSigsInto = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, Frontend_dAst.t_Expr Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc4 : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) (mc5 : Frontend_dAst.t_Decl Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__135, dtb__136) -> (match dtb__135 with
  | Frontend_dAst.C_Decl_DSig (dtb__137, dtb__138, dtb__139, dtb__140) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__137) dtb__138) dtb__139) (Frontend_dAst.v_nodeRefSpan dtb__140)) dtb__136)
  | Frontend_dAst.C_Decl_DAxiom (dtb__141, dtb__142, dtb__143) -> ((((((((((v_collectSigOne mc0) mc1) mc2) mc3) mc4) dtb__141) Core.C_List_Nil) dtb__142) (Frontend_dAst.v_nodeRefSpan dtb__143)) dtb__136)
  | Frontend_dAst.C_Decl_DFun (dtb__144, dtb__145, dtb__146, dtb__147) -> (if (Elab_dBuiltinEnv.v_redeclareBannedName dtb__144) then (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan dtb__147)) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (dtb__144))) dtb__144) else ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136))
  | Frontend_dAst.C_Decl_DData (dtb__148, dtb__149, dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DRecord (dtb__158, dtb__159, dtb__160, dtb__161, dtb__162, dtb__163, dtb__164) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DClass (dtb__165, dtb__166, dtb__167, dtb__168, dtb__169) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | Frontend_dAst.C_Decl_DInstance (dtb__170, dtb__171, dtb__172, dtb__173) -> ((((((v_collectSigsInto mc0) mc1) mc2) mc3) mc4) dtb__136)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc4)))
  | _ -> failwith "DT: impossible branch"
))
# 299 "Vunac/Elab/Meta.vuna"
and v_collectSigOne = (fun (banned : (string, bool) B_dContainer_dHashMap.t_HashMap) (builtinBanned : (string, bool) B_dContainer_dHashMap.t_HashMap) (paramKinds : (string, Frontend_dAst.t_Expr Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (seen : (string, bool) B_dContainer_dHashMap.t_HashMap) (acc : (string, Frontend_dAst.t_Expr Core.t_List, Frontend_dAst.t_Expr, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple4 Core.t_List) (name : string) (ctx : Frontend_dAst.t_Expr Core.t_List) (ty : Frontend_dAst.t_Expr) (sp : Base_dLoc.t_Span) (rest : Frontend_dAst.t_Decl Core.t_List) -> (if (Elab_dBuiltinEnv.v_redeclareBannedName name) then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_CannotRedefineBuiltin (name))) name) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) seen) then (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_DuplicateSignature (name))) name) else ((((((v_collectSigsInto banned) builtinBanned) paramKinds) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) true) seen)) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple4_t4_u0 = name; B_dData_dTuple.f_Tuple4_t4_u1 = ctx; B_dData_dTuple.f_Tuple4_t4_u2 = (((((((Elab_dSig.v_quantifyTopSigCtxCachedKinds (Elab_dSig.v_modulePrefixOf name)) banned) builtinBanned) paramKinds) ctx) ty) sp); B_dData_dTuple.f_Tuple4_t4_u3 = sp }, acc))) rest))))

# 260 "Vunac/Elab/Meta.vuna"
let v_collectSigs = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> (let defined = (Elab_dSig.v_definedNames decls) in (let banned = (Elab_dSig.v_qualifiedBannedTbl defined) in (let builtinBanned = (Elab_dSig.v_topQuantBanned Core.C_List_Nil) in ((((((v_collectSigsInto banned) builtinBanned) (Elab_dSig.v_dataParamKindTbl decls)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) Core.C_List_Nil) decls)))))

# 316 "Vunac/Elab/Meta.vuna"
let rec v_collectDataDecls = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | Frontend_dAst.C_Decl_DData (dtb__176, dtb__177, dtb__178, dtb__179, dtb__180, dtb__181, dtb__182, dtb__183, dtb__184, dtb__185) -> ((v_collectDataDecls dtb__175) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__185) }, mc1)))
  | Frontend_dAst.C_Decl_DRecord (dtb__186, dtb__187, dtb__188, dtb__189, dtb__190, dtb__191, dtb__192) -> ((v_collectDataDecls dtb__175) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__174; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__192) }, mc1)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__193, dtb__194, dtb__195) -> ((v_collectDataDecls dtb__175) mc1)
  | Frontend_dAst.C_Decl_DSig (dtb__196, dtb__197, dtb__198, dtb__199) -> ((v_collectDataDecls dtb__175) mc1)
  | Frontend_dAst.C_Decl_DFun (dtb__200, dtb__201, dtb__202, dtb__203) -> ((v_collectDataDecls dtb__175) mc1)
  | Frontend_dAst.C_Decl_DClass (dtb__204, dtb__205, dtb__206, dtb__207, dtb__208) -> ((v_collectDataDecls dtb__175) mc1)
  | Frontend_dAst.C_Decl_DInstance (dtb__209, dtb__210, dtb__211, dtb__212) -> ((v_collectDataDecls dtb__175) mc1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_dataNamesOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__213, dtb__214) -> (match dtb__213 with
  | Frontend_dAst.C_Decl_DData (dtb__215, dtb__216, dtb__217, dtb__218, dtb__219, dtb__220, dtb__221, dtb__222, dtb__223, dtb__224) -> (Core.C_List__x58__x58_ (dtb__215, (v_dataNamesOf dtb__214)))
  | Frontend_dAst.C_Decl_DRecord (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229, dtb__230, dtb__231) -> (Core.C_List__x58__x58_ (dtb__225, (v_dataNamesOf dtb__214)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__232, dtb__233, dtb__234) -> (v_dataNamesOf dtb__214)
  | Frontend_dAst.C_Decl_DSig (dtb__235, dtb__236, dtb__237, dtb__238) -> (v_dataNamesOf dtb__214)
  | Frontend_dAst.C_Decl_DFun (dtb__239, dtb__240, dtb__241, dtb__242) -> (v_dataNamesOf dtb__214)
  | Frontend_dAst.C_Decl_DClass (dtb__243, dtb__244, dtb__245, dtb__246, dtb__247) -> (v_dataNamesOf dtb__214)
  | Frontend_dAst.C_Decl_DInstance (dtb__248, dtb__249, dtb__250, dtb__251) -> (v_dataNamesOf dtb__214)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 345 "Vunac/Elab/Meta.vuna"
let v_nonEmpty = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__252, dtb__253) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 363 "Vunac/Elab/Meta.vuna"
let rec v_kindDomainWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__254, dtb__255, dtb__256, dtb__257, dtb__258) -> (if (v_kindDomainWellFormed dtb__257) then (v_kindDomainWellFormed dtb__258) else false)
  | Core_dTerm.C_Term_TType (dtb__259) -> ((Core_dTerm.v_levelToInt dtb__259) >= 0)
  | _ -> true
))

# 356 "Vunac/Elab/Meta.vuna"
let rec v_kindWellFormed = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TType (dtb__260) -> ((Core_dTerm.v_levelToInt dtb__260) >= 0)
  | Core_dTerm.C_Term_TPi (dtb__261, dtb__262, dtb__263, dtb__264, dtb__265) -> (if (v_kindDomainWellFormed dtb__264) then (v_kindWellFormed dtb__265) else false)
  | _ -> false
))

# 369 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_splitKind = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__266, dtb__267, dtb__268, dtb__269, dtb__270) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__266; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 }, (v_splitKind dtb__270)))
  | _ -> Core.C_List_Nil
))

# 373 "Vunac/Elab/Meta.vuna"
let rec v_dtDataLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__271, dtb__272) -> (if ((Elab_dTypes.v_dtDataName dtb__271) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__271)) else ((v_dtDataLookup mc0) dtb__272))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vunac/Elab/Meta.vuna"
let v_dtDataLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (Elab_dTypes.v_ecDataTbl ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__273) -> (B_dData_dMaybe.C_Maybe_Just (dtb__273))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtDataLookup name) (Elab_dTypes.v_ecDatas ec))
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vunac/Elab/Meta.vuna"
let rec v_findCtorIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtCtor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__274, dtb__275) -> (if ((Elab_dTypes.v_dtCtorName dtb__274) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__274)) else ((v_findCtorIn mc0) dtb__275))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vunac/Elab/Meta.vuna"
let rec v_dtCtorLookup = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__276, dtb__277) -> (match ((v_findCtorIn mc0) (Elab_dTypes.v_dtDataCtors dtb__276)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (B_dData_dMaybe.C_Maybe_Just (dtb__278))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_dtCtorLookup mc0) dtb__277)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 398 "Vunac/Elab/Meta.vuna"
let v_dtCtorLookupEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (Elab_dTypes.v_ecCtorTbl ec)))

# 413 "Vunac/Elab/Meta.vuna"
let v_isDataFamilyName = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 420 "Vunac/Elab/Meta.vuna"
let v_isTypeLevelGlobal = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (v_kindWellFormed dtb__280)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vunac/Elab/Meta.vuna"
let v_isTypeName = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (if (((v_isTypeLevelGlobal globals) ec) name) then true else ((v_isDataFamilyName ec) name)))

# 433 "Vunac/Elab/Meta.vuna"
let v_dataShortNameOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 437 "Vunac/Elab/Meta.vuna"
let v_typeNameOfDualCtor = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> (if ((Base_dLoc.v_prefixOfName name) = "") then B_dData_dMaybe.C_Maybe_Nothing else (let fam = (Base_dLoc.v_prefixOfName name) in (if ((v_dataShortNameOf fam) = (Base_dLoc.v_lastSeg name)) then (match ((v_dtDataLookupEc ec) fam) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (B_dData_dMaybe.C_Maybe_Just (fam))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing))))

# 450 "Vunac/Elab/Meta.vuna"
let v_ctorFamilyNameOf = (fun (ec : Elab_dTypes.t_Ec) (target : string) -> (match ((v_dtCtorLookupEc ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__282)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 461 "Vunac/Elab/Meta.vuna"
let rec v_expectedFamilyOfFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__283) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VIf (dtb__284, dtb__285, dtb__286) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VBool (dtb__287) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VStr (dtb__288) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNat (dtb__289) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VInt (dtb__290) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VProj (dtb__291, dtb__292, dtb__293, dtb__294, dtb__295) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCase (dtb__296, dtb__297) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VCon (dtb__298, dtb__299) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VApp (dtb__300, dtb__301) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VMeta (dtb__302, dtb__303) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VNeutral (dtb__304) -> (match dtb__304 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__305, dtb__306) -> (B_dData_dMaybe.C_Maybe_Just (dtb__305))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core_dTerm.C_Value_VLam (dtb__307, dtb__308, dtb__309) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VType (dtb__310) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core_dTerm.C_Value_VPi (dtb__311, dtb__312, dtb__313, dtb__314, dtb__315) -> (((v_expectedFamilyOfFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__315) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_over", 0, Core.C_List_Nil))))))
  | _ -> failwith "DT: impossible branch"
))))

# 457 "Vunac/Elab/Meta.vuna"
let v_expectedFamilyOf = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_expectedFamilyOfFuel 64) ec) v))

# 485 "Vunac/Elab/Meta.vuna"
let v_overCandidatesText = (fun (targets : string Core.t_List) -> ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map Frontend_dAst.v_ctorDisplayName) targets)))

# 489 "Vunac/Elab/Meta.vuna"
let rec v_dualFamilyOf = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__316, dtb__317) -> (match ((v_dtCtorLookupEc mc0) dtb__316) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__318) -> (if ((v_dataShortNameOf (Elab_dTypes.v_dtCtorFamily dtb__318)) = mc1) then (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtCtorFamily dtb__318))) else (((v_dualFamilyOf mc0) mc1) dtb__317))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_dualFamilyOf mc0) mc1) dtb__317)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 501 "Vunac/Elab/Meta.vuna"
let v_ctorFamilyIs = (fun (ec : Elab_dTypes.t_Ec) (target : string) (fam : string) -> (match ((v_ctorFamilyNameOf ec) target) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__319) -> (dtb__319 = fam)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vunac/Elab/Meta.vuna"
let v_candidatesInFamily = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : string B_dData_dMaybe.t_Maybe) (mc2 : string Core.t_List) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__320) -> ((B_dData_dList.v_filter (fun (t : string) -> (((v_ctorFamilyIs mc0) t) dtb__320))) mc2)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 540 "Vunac/Elab/Meta.vuna"
let v_defaultOrOver = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : string) (mc3 : string Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__321, dtb__322) -> (match dtb__322 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__321))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc2, (v_overCandidatesText mc3)))) mc2) (v_overCandidatesText mc3))
))

# 524 "Vunac/Elab/Meta.vuna"
let v_resolveOverCtorGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string Core.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__323) -> (let nd_uscrut7 = (((v_candidatesInFamily mc0) (B_dData_dMaybe.C_Maybe_Just (dtb__323))) mc4) in (match nd_uscrut7 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> (match dtb__325 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (dtb__324))
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
)
  | _ -> ((((Base_dErrorCatalog_dElab.v_tcErr2 mc1) (Base_dErrorCatalog_dElab.C_TcError_AmbiguousCtor (mc3, (v_overCandidatesText mc4)))) mc3) (v_overCandidatesText mc4))
))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 549 "Vunac/Elab/Meta.vuna"
let v_typeHeadLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtDataLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.v_dtDataKind dtb__326)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (((v_isTypeLevelGlobal globals) ec) name) then (((v_globalsLookup name) globals) ec) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 556 "Vunac/Elab/Meta.vuna"
let v_typeLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (((v_typeHeadLookup globals) ec) name))

# 566 "Vunac/Elab/Meta.vuna"
let v_valueLookup = (fun (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (ec : Elab_dTypes.t_Ec) (name : string) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VECtor (dtb__327))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_globalsLookup name) globals) ec) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__328) -> (B_dData_dMaybe.C_Maybe_Just ((C_ValueEntry_VEDef (dtb__328))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 580 "Vunac/Elab/Meta.vuna"
let rec v_teleOf = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Value Core.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__329, dtb__330, dtb__331, dtb__332, dtb__333) -> (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__329, (B_dData_dList.v_length mc1), Core.C_List_Nil)))) in (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__329; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__331 }, ((v_teleOf dtb__333) (Core.C_List__x58__x58_ (v, mc1))))))
  | _ -> Core.C_List_Nil
))

# 577 "Vunac/Elab/Meta.vuna"
let v_teleOfType = (fun (ty : Core_dTerm.t_Term) -> ((v_teleOf ty) Core.C_List_Nil))

# 611 "Vunac/Elab/Meta.vuna"
let v_zonkFuelMax = 1000000

# 617 "Vunac/Elab/Meta.vuna"
let v_hasOutOfScopeVar = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.v_hasNegativeVar t))

# 620 "Vunac/Elab/Meta.vuna"
let v_hasOutOfScopeVarArgs = (fun (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Core_dTerm.v_anyNegativeVarArgs args))

# 623 "Vunac/Elab/Meta.vuna"
let v_hasOutOfScopeVarAlts = (fun (alts : Core_dTerm.t_CaseAlt Core.t_List) -> (Core_dTerm.v_anyNegativeVarAlts alts))

# 631 "Vunac/Elab/Meta.vuna"
let rec v_prependFamParams = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Frontend_dAst.t_Expr) (mc2 : Base_dLoc.t_Span) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__334, dtb__335, dtb__336, dtb__337, dtb__338) -> (match dtb__337 with
  | Core_dTerm.C_Term_TType (dtb__339) -> (Frontend_dAst.C_Expr_EPi (dtb__334, true, B_dData_dMaybe.C_Maybe_Nothing, (Frontend_dAst.C_Expr_EVar ("Type", (Frontend_dAst.v_detachedNodeRef mc2))), (((v_prependFamParams dtb__338) mc1) mc2), (Frontend_dAst.v_detachedNodeRef mc2)))
  | _ -> mc1
)
  | _ -> mc1
))

# 646 "Vunac/Elab/Meta.vuna"
let rec v_dropParams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__340, dtb__341, dtb__342, dtb__343, dtb__344) -> (v_dropParams dtb__344)
  | _ -> mc0
))

# 650 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_ctorGlobals = (fun (mc0 : Elab_dTypes.t_DtCtor Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__345, dtb__346) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName dtb__345); B_dData_dTuple.f_Tuple2_t2_u1 = (Elab_dTypes.v_dtCtorType dtb__345) }, (v_ctorGlobals dtb__346)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vunac/Elab/Meta.vuna"
let rec v_lookupDataHead = (fun (mc0 : string) (mc1 : t_DataHead Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__347, dtb__348) -> (if ((dtb__347).f_DataHead_dataHeadName = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__347).f_DataHead_dataHeadKind; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__347).f_DataHead_dataHeadArity })) else ((v_lookupDataHead mc0) dtb__348))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 676 "Vunac/Elab/Meta.vuna"
let v_dictTypeName = (fun (cname : string) -> ("Dict_" ^ cname))

# 679 "Vunac/Elab/Meta.vuna"
let v_dictCtorName = (fun (cname : string) -> ("MkDict_" ^ cname))

# 684 "Vunac/Elab/Meta.vuna"
let rec v_leadingImplicitCount = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__349, dtb__350, dtb__351, dtb__352, dtb__353) -> (if dtb__350 then (1 + (v_leadingImplicitCount dtb__353)) else 0)
  | _ -> 0
))

# 715 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_prependSigDictsGo = (fun (mc0 : (int) -> string) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__354, dtb__355) -> (Core_dTerm.C_Term_TPi ((mc0 mc4), true, Core_dTerm.C_Rig_RigOmega, (((Core_dTerm.v_shift 0) mc3) dtb__354), (((((v_prependSigDictsGo mc0) (((Core_dTerm.v_shift 0) 1) mc1)) dtb__355) (mc3 + 1)) (mc4 + 1))))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vunac/Elab/Meta.vuna"
let v_prependSigDicts = (fun (nameOf : (int) -> string) (ty : Core_dTerm.t_Term) (doms : Core_dTerm.t_Term Core.t_List) (k : int) -> (((((v_prependSigDictsGo nameOf) ty) doms) 0) k))

# 726 "Vunac/Elab/Meta.vuna"
let rec v_insertSigDictsRev = (fun (mc0 : (int) -> string) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term Core.t_List) (mc3 : int) (mc4 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (((((v_insertSigDictsRev mc0) ((((Core_dTerm.v_insertDictBinder (mc0 mc3)) mc4) dtb__356) mc1)) dtb__357) (mc3 - 1)) mc4)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 702 "Vunac/Elab/Meta.vuna"
let v_insertSigDictsNamed = (fun (mc0 : (int) -> string) (mc1 : Core_dTerm.t_Term) (mc2 : Core_dTerm.t_Term Core.t_List) (mc3 : int) -> (match mc2 with
  | Core.C_List_Nil -> mc1
  | _ -> (if (mc3 <= 0) then ((((v_prependSigDicts mc0) mc1) mc2) 0) else (((((v_insertSigDictsRev mc0) mc1) mc2) ((B_dData_dList.v_length mc2) - 1)) (mc3 - 1)))
))

# 732 "Vunac/Elab/Meta.vuna"
let v_sigDictName = (fun (k : int) -> ("_ctx" ^ (string_of_int k)))

# 696 "Vunac/Elab/Meta.vuna"
let v_insertSigDicts = (v_insertSigDictsNamed v_sigDictName)

# 737 "Vunac/Elab/Meta.vuna"
let v_localSigDictName = (fun (base : int) (k : int) -> ("_dctx" ^ (string_of_int (base + k))))

# 744 "Vunac/Elab/Meta.vuna"
let rec v_leadingImplicitCtxGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Core_dTerm.t_Term) -> (match mc1 with
  | Core_dTerm.C_Term_TPi (dtb__358, dtb__359, dtb__360, dtb__361, dtb__362) -> (if dtb__359 then (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) mc0)) dtb__361) in ((v_leadingImplicitCtxGo (((Elab_dTypes.v_ctxBindValue dtb__358) domVal) mc0)) dtb__362)) else mc0)
  | _ -> mc0
))

# 752 "Vunac/Elab/Meta.vuna"
let v_leadingImplicitCtx = (fun (ty0 : Core_dTerm.t_Term) -> ((v_leadingImplicitCtxGo Elab_dTypes.v_emptyCtx) ty0))

# 756 "Vunac/Elab/Meta.vuna"
let rec v_collectClassDecls = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__363, dtb__364) -> (match dtb__363 with
  | Frontend_dAst.C_Decl_DClass (dtb__365, dtb__366, dtb__367, dtb__368, dtb__369) -> ((v_collectClassDecls dtb__364) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__363; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__369) }, mc1)))
  | _ -> ((v_collectClassDecls dtb__364) mc1)
)
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vunac/Elab/Meta.vuna"
let rec v_collectInstDecls = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) (mc1 : (Frontend_dAst.t_Decl, Base_dLoc.t_Span) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__370, dtb__371) -> (match dtb__370 with
  | Frontend_dAst.C_Decl_DInstance (dtb__372, dtb__373, dtb__374, dtb__375) -> ((v_collectInstDecls dtb__371) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__370; B_dData_dTuple.f_Tuple2_t2_u1 = (Frontend_dAst.v_nodeRefSpan dtb__375) }, mc1)))
  | _ -> ((v_collectInstDecls dtb__371) mc1)
)
  | Core.C_List_Nil -> (B_dData_dList.v_reverse mc1)
  | _ -> failwith "DT: impossible branch"
))

# 771 "Vunac/Elab/Meta.vuna"
let v_paramNameOf = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__376, dtb__377) -> dtb__376
  | Core.C_List_Nil -> "_"
  | _ -> failwith "DT: impossible branch"
))

# 779 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgTermsGo = (fun (mc0 : Core_dTerm.t_Rig Core.t_List) (mc1 : int) (mc2 : int) (mc3 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__378, dtb__379) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (("x" ^ (string_of_int mc2)), (mc1 + ((mc3 - 1) - mc2)), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__378 }, ((((v_methodArgTermsGo dtb__379) mc1) (mc2 + 1)) mc3)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vunac/Elab/Meta.vuna"
let v_methodArgTerms = (fun (rigs : Core_dTerm.t_Rig Core.t_List) (nFields : int) -> ((((v_methodArgTermsGo rigs) nFields) 0) (B_dData_dList.v_length rigs)))

# 786 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_methodArgLams = (fun (mc0 : Core_dTerm.t_Rig Core.t_List) (mc1 : int) (mc2 : Core_dTerm.t_Term) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__380, dtb__381) -> (Core_dTerm.C_Term_TLam (("x" ^ (string_of_int mc1)), dtb__380, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, (((v_methodArgLams dtb__381) (mc1 + 1)) mc2)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 794 "Vunac/Elab/Meta.vuna"
let v_fieldVarName = (fun (i : int) -> ("_f" ^ (string_of_int i)))

# 803 "Vunac/Elab/Meta.vuna"
let rec v_fieldBinderGoGo = (fun (remaining : int) (n : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (remaining <= 0) then (B_dData_dList.v_reverse acc) else (((v_fieldBinderGoGo (remaining - 1)) n) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_fieldVarName (n - remaining)); B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_RigOmega }, acc)))))

# 800 "Vunac/Elab/Meta.vuna"
let v_fieldBinderGo = (fun (n : int) (i : int) (acc : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_fieldBinderGoGo (n - i)) n) acc))

# 797 "Vunac/Elab/Meta.vuna"
let v_fieldBinderNames = (fun (n : int) -> (((v_fieldBinderGo n) 0) Core.C_List_Nil))

# 812 "Vunac/Elab/Meta.vuna"
let rec v_findClassByMethod = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtClass Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> (if ((B_dData_dList.v_memName mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (dtb__382).Elab_dTypes.f_DtClass_dtClassMethods)) then (B_dData_dMaybe.C_Maybe_Just (dtb__382)) else ((v_findClassByMethod mc0) dtb__383))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 833 "Vunac/Elab/Meta.vuna"
let rec v_allTeleArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> (match (B_dData_dTuple_dOps.v_firstOf dtb__384) with
  | Core_dTerm.C_Term_TVar (dtb__386, dtb__387, dtb__388) -> (if (if (dtb__387 >= 0) then (dtb__387 < mc0) else false) then ((v_allTeleArgs mc0) dtb__385) else false)
  | _ -> false
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 824 "Vunac/Elab/Meta.vuna"
let v_isBlanketInstHead = (fun (n : int) (head : Core_dTerm.t_Term) -> (if (n <= 0) then false else (let nd_uscrut2 = (Elab_dTypes.v_flattenTaggedApp head) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__389) -> (match dtb__389 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__390; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__391 } -> (if (v_nonEmpty dtb__391) then ((v_allTeleArgs n) dtb__391) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 840 "Vunac/Elab/Meta.vuna"
let v_isBlanketInst = (fun (mc0 : Elab_dTypes.t_DtInst) -> (match mc0 with
  | { Elab_dTypes.f_DtInst_dtInstName = dtb__392; Elab_dTypes.f_DtInst_dtInstSym = dtb__393; Elab_dTypes.f_DtInst_dtInstKey = dtb__394; Elab_dTypes.f_DtInst_dtInstTele = dtb__395; Elab_dTypes.f_DtInst_dtInstCtx = dtb__396; Elab_dTypes.f_DtInst_dtInstHead = dtb__397; Elab_dTypes.f_DtInst_dtInstSpan = dtb__398 } -> ((v_isBlanketInstHead (B_dData_dList.v_length dtb__395)) dtb__397)
  | _ -> failwith "DT: impossible branch"
))

# 846 "Vunac/Elab/Meta.vuna"
let v_substClassParam = (fun (_upname : string) (arg : Core_dTerm.t_Term) (ty : Core_dTerm.t_Term) -> (((Core_dTerm.v_substVarAt 0) arg) ty))

# 850 "Vunac/Elab/Meta.vuna"
let v_litEqName = (fun (tyName : string) -> (if (tyName = Base_dIntrinsics.v_strTypeName) then "bi_eq_str" else "bi_eq_int"))

# 905 "Vunac/Elab/Meta.vuna"
let v_isStringImplicitDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__399) -> (match dtb__399 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__400, dtb__401) -> (match dtb__401 with
  | Core.C_List_Nil -> (dtb__400 = Base_dIntrinsics.v_strTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)))

# 911 "Vunac/Elab/Meta.vuna"
let v_implicitBinderRig = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isStringImplicitDomain ec) dom) then Core_dTerm.C_Rig_RigOmega else Core_dTerm.C_Rig_Rig0))

# 997 "Vunac/Elab/Meta.vuna"
let rec v_ctxItemAt = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__402, dtb__403) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__402)) else ((v_ctxItemAt (mc0 - 1)) dtb__403))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 923 "Vunac/Elab/Meta.vuna"
let v_neutralBinderType = (fun (ctx : Elab_dTypes.t_Ctx) (_uec : Elab_dTypes.t_Ec) (lvl : int) -> (let d = (Elab_dTypes.v_ctxDepth ctx) in (let idx = ((d - lvl) - 1) in (if (lvl < 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (idx < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__404) -> (B_dData_dMaybe.C_Maybe_Just ((((Elab_dTypes.v_varTypeValue ctx) idx) (B_dData_dTuple_dOps.v_secondOf dtb__404))))
  | _ -> failwith "DT: impossible branch"
))))))

# 1028 "Vunac/Elab/Meta.vuna"
let rec v_isTypeLayerSignatureFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__405) -> true
  | Core_dTerm.C_Value_VPi (dtb__406, dtb__407, dtb__408, dtb__409, dtb__410) -> ((v_isTypeLayerSignatureFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__410) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__406, 0, Core.C_List_Nil))))))
  | Core_dTerm.C_Value_VLam (dtb__411, dtb__412, dtb__413) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__414) -> false
  | Core_dTerm.C_Value_VMeta (dtb__415, dtb__416) -> false
  | Core_dTerm.C_Value_VApp (dtb__417, dtb__418) -> false
  | Core_dTerm.C_Value_VCon (dtb__419, dtb__420) -> false
  | Core_dTerm.C_Value_VCase (dtb__421, dtb__422) -> false
  | Core_dTerm.C_Value_VProj (dtb__423, dtb__424, dtb__425, dtb__426, dtb__427) -> false
  | Core_dTerm.C_Value_VInt (dtb__428) -> false
  | Core_dTerm.C_Value_VNat (dtb__429) -> false
  | Core_dTerm.C_Value_VStr (dtb__430) -> false
  | Core_dTerm.C_Value_VBool (dtb__431) -> false
  | Core_dTerm.C_Value_VIf (dtb__432, dtb__433, dtb__434) -> false
  | Core_dTerm.C_Value_VFloat (dtb__435) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1025 "Vunac/Elab/Meta.vuna"
let v_isTypeLayerSignature = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeLayerSignatureFuel 128) v))

# 1056 "Vunac/Elab/Meta.vuna"
let rec v_isTypeDomainFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VType (dtb__436) -> true
  | Core_dTerm.C_Value_VPi (dtb__437, dtb__438, dtb__439, dtb__440, dtb__441) -> (if ((v_isTypeDomainFuel (fuel - 1)) dtb__440) then ((v_isTypeDomainFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__441) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__437, 0, Core.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__442, dtb__443, dtb__444) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__445) -> false
  | Core_dTerm.C_Value_VMeta (dtb__446, dtb__447) -> false
  | Core_dTerm.C_Value_VApp (dtb__448, dtb__449) -> false
  | Core_dTerm.C_Value_VCon (dtb__450, dtb__451) -> false
  | Core_dTerm.C_Value_VCase (dtb__452, dtb__453) -> false
  | Core_dTerm.C_Value_VProj (dtb__454, dtb__455, dtb__456, dtb__457, dtb__458) -> false
  | Core_dTerm.C_Value_VInt (dtb__459) -> false
  | Core_dTerm.C_Value_VNat (dtb__460) -> false
  | Core_dTerm.C_Value_VStr (dtb__461) -> false
  | Core_dTerm.C_Value_VBool (dtb__462) -> false
  | Core_dTerm.C_Value_VIf (dtb__463, dtb__464, dtb__465) -> false
  | Core_dTerm.C_Value_VFloat (dtb__466) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 1053 "Vunac/Elab/Meta.vuna"
let v_isTypeDomain = (fun (v : Core_dTerm.t_Value) -> ((v_isTypeDomainFuel 128) v))

# 1078 "Vunac/Elab/Meta.vuna"
let v_piBinderRig = (fun (implicit : bool) (dom : Core_dTerm.t_Value) -> ((Core_dTerm.v_rigOfBinder implicit) (v_isTypeDomain dom)))

# 1082 "Vunac/Elab/Meta.vuna"
let v_rigOfQty = (fun (implicit : bool) (isTypeDom : bool) (qty : Frontend_dAst.t_Qty B_dData_dMaybe.t_Maybe) -> (if (if implicit then true else isTypeDom) then Core_dTerm.C_Rig_Rig0 else (let nd_uscrut3 = qty in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__467) -> (match dtb__467 with
  | Frontend_dAst.C_Qty_QAtMost1 -> Core_dTerm.C_Rig_RigAtMost1
  | Frontend_dAst.C_Qty_Q1 -> Core_dTerm.C_Rig_Rig1
  | Frontend_dAst.C_Qty_Q0 -> Core_dTerm.C_Rig_Rig0
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core_dTerm.C_Rig_RigOmega
  | _ -> failwith "DT: impossible branch"
))))

# 1123 "Vunac/Elab/Meta.vuna"
let v_ctorTelescopeRigsIn = (fun (g : string) (datas : Elab_dTypes.t_DtData Core.t_List) -> (match ((v_dtCtorLookup g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__468) -> (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtCtorTelescope dtb__468))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1129 "Vunac/Elab/Meta.vuna"
let rec v_dataParamRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtData Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__469, dtb__470) -> (if ((Elab_dTypes.v_dtDataName dtb__469) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) (Elab_dTypes.v_dtDataParams dtb__469)))) else ((v_dataParamRigsIn mc0) dtb__470))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1135 "Vunac/Elab/Meta.vuna"
let rec v_instSignatureRigsIn = (fun (mc0 : string) (mc1 : Elab_dTypes.t_DtInst Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__471, dtb__472) -> (if ((Elab_dTypes.v_dtInstSym dtb__471) = mc0) then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (_up : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2) -> Core_dTerm.C_Rig_Rig0)) (Elab_dTypes.v_dtInstTele dtb__471))) ((B_dData_dList.v_map (fun (_uc : Core_dTerm.t_Term) -> Core_dTerm.C_Rig_RigOmega)) (Elab_dTypes.v_dtInstCtx dtb__471))))) else ((v_instSignatureRigsIn mc0) dtb__472))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1143 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_piPrefixRigs = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__473, dtb__474, dtb__475, dtb__476, dtb__477) -> (Core.C_List__x58__x58_ (dtb__475, (v_piPrefixRigs dtb__477)))
  | _ -> Core.C_List_Nil
))

# 1108 "Vunac/Elab/Meta.vuna"
let v_headArgRigsOf = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst Core.t_List) (datas : Elab_dTypes.t_DtData Core.t_List) (g : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) g) globals) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (v_piPrefixRigs dtb__478)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_ctorTelescopeRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> dtb__479
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_dataParamRigsIn g) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> dtb__480
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_instSignatureRigsIn g) insts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> dtb__481
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1099 "Vunac/Elab/Meta.vuna"
let v_argRigsOfGlobals = (fun (globals : (string, Core_dTerm.t_Term) B_dContainer_dHashMap.t_HashMap) (insts : Elab_dTypes.t_DtInst Core.t_List) (datas : Elab_dTypes.t_DtData Core.t_List) -> { Core_dTerm.f_ArgRigs_argRigsFor = (fun (g : string) -> ((((v_headArgRigsOf globals) insts) datas) g)) })

# 1102 "Vunac/Elab/Meta.vuna"
let v_argRigsOfEc = (fun (ec : Elab_dTypes.t_Ec) -> (((v_argRigsOfGlobals (Elab_dTypes.v_ecGlobalsTbl ec)) (Elab_dTypes.v_ecInstList ec)) (Elab_dTypes.v_ecDatas ec)))

# 603 "Vunac/Elab/Meta.vuna"
let v_zonkTerm = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (t : Core_dTerm.t_Term) -> (let _u = (((Base_dCompilerObs.v_obsCountAt 2) "vuna.counter.meta.zonk") 1) in (((((Core_dEval.v_substSolvedMetasAtTblFuelWith (v_argRigsOfEc ec)) v_zonkFuelMax) (Elab_dTypes.v_ecSolTbl ec)) depth) t)))

# 1164 "Vunac/Elab/Meta.vuna"
let v_isTypeHeadOpaqueFor = (fun (isKnownData : (string) -> bool) (name : string) -> (if (Base_dIntrinsics.v_isUnboxedCanonical name) then false else (if (isKnownData name) then false else (Core.v_not (Base_dIntrinsics.v_isTypeConstructorName name)))))

# 1170 "Vunac/Elab/Meta.vuna"
let v_isTypeHeadOpaqueEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_isTypeHeadOpaqueFor (fun (n : string) -> ((v_isDataFamilyName ec) n))) name))

# 1186 "Vunac/Elab/Meta.vuna"
let v_isUniverseValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VType (dtb__482) -> true
  | _ -> false
))

# 1177 "Vunac/Elab/Meta.vuna"
let rec v_isFamilyKindFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__483, dtb__484, dtb__485, dtb__486, dtb__487) -> (if (Core.v_not (v_isUniverseValue dtb__486)) then true else ((v_isFamilyKindFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__487) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__483, 0, Core.C_List_Nil)))))))
  | _ -> false
)))

# 1174 "Vunac/Elab/Meta.vuna"
let v_isFamilyKindValue = (fun (v : Core_dTerm.t_Value) -> ((v_isFamilyKindFuel 64) v))

# 1210 "Vunac/Elab/Meta.vuna"
let rec v_valueHasImplicitPiFuel = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match v with
  | Core_dTerm.C_Value_VPi (dtb__488, dtb__489, dtb__490, dtb__491, dtb__492) -> (if dtb__489 then true else ((v_valueHasImplicitPiFuel (fuel - 1)) ((Core_dEval.v_applyClosure dtb__492) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__488, 0, Core.C_List_Nil)))))))
  | _ -> false
)))

# 1207 "Vunac/Elab/Meta.vuna"
let v_valueHasImplicitPi = (fun (v : Core_dTerm.t_Value) -> ((v_valueHasImplicitPiFuel 64) v))

# 1261 "Vunac/Elab/Meta.vuna"
let v_isTypeishValue = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VMeta (dtb__493, dtb__494) -> true
  | Core_dTerm.C_Value_VNeutral (dtb__495) -> true
  | Core_dTerm.C_Value_VPi (dtb__496, dtb__497, dtb__498, dtb__499, dtb__500) -> true
  | Core_dTerm.C_Value_VType (dtb__501) -> true
  | _ -> false
))

# 1268 "Vunac/Elab/Meta.vuna"
let rec v_memLevel = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__502, dtb__503) -> (if (dtb__502 = mc0) then true else ((v_memLevel mc0) dtb__503))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1219 "Vunac/Elab/Meta.vuna"
let rec v_valueOpaqueGo = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int Core.t_List) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match (forceV v) with
  | Core_dTerm.C_Value_VType (dtb__504) -> false
  | Core_dTerm.C_Value_VMeta (dtb__505, dtb__506) -> metaOpaque
  | Core_dTerm.C_Value_VNeutral (dtb__507) -> (match dtb__507 with
  | Core_dTerm.C_Neutral_NVar (dtb__508, dtb__509, dtb__510) -> (if (dtb__509 < depth) then (outerNVar dtb__509) else (if ((v_memLevel dtb__509) famLevels) then true else false))
  | Core_dTerm.C_Neutral_NGlobal (dtb__511, dtb__512) -> (if (headOpaque dtb__511) then true else ((((((((v_valueOpaqueTypeSpine fuel) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__512))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__513, dtb__514, dtb__515, dtb__516, dtb__517) -> (let fam2 = (if (v_isFamilyKindValue (forceV dtb__516)) then (Core.C_List__x58__x58_ (depth, famLevels)) else famLevels) in (if ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__516) then true else ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) (depth + 1)) fam2) ((Core_dEval.v_applyClosure dtb__517) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__513, depth, Core.C_List_Nil))))))))
  | Core_dTerm.C_Value_VLam (dtb__518, dtb__519, dtb__520) -> true
  | Core_dTerm.C_Value_VApp (dtb__521, dtb__522) -> true
  | Core_dTerm.C_Value_VCon (dtb__523, dtb__524) -> true
  | Core_dTerm.C_Value_VCase (dtb__525, dtb__526) -> true
  | Core_dTerm.C_Value_VProj (dtb__527, dtb__528, dtb__529, dtb__530, dtb__531) -> true
  | Core_dTerm.C_Value_VInt (dtb__532) -> true
  | Core_dTerm.C_Value_VNat (dtb__533) -> true
  | Core_dTerm.C_Value_VStr (dtb__534) -> true
  | Core_dTerm.C_Value_VBool (dtb__535) -> true
  | Core_dTerm.C_Value_VIf (dtb__536, dtb__537, dtb__538) -> true
  | Core_dTerm.C_Value_VFloat (dtb__539) -> true
  | _ -> failwith "DT: impossible branch"
)))
# 1250 "Vunac/Elab/Meta.vuna"
and v_valueOpaqueTypeSpine = (fun (fuel : int) (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int Core.t_List) (sp : Core_dTerm.t_Value Core.t_List) -> (if (fuel <= 0) then true else (match sp with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__540, dtb__541) -> (if (if (v_isTypeishValue dtb__540) then ((((((((v_valueOpaqueGo (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__540) else false) then true else ((((((((v_valueOpaqueTypeSpine (fuel - 1)) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) dtb__541))
  | _ -> failwith "DT: impossible branch"
)))

# 1201 "Vunac/Elab/Meta.vuna"
let v_valueOpaqueScoped = (fun (forceV : (Core_dTerm.t_Value) -> Core_dTerm.t_Value) (metaOpaque : bool) (outerNVar : (int) -> bool) (headOpaque : (string) -> bool) (depth : int) (famLevels : int Core.t_List) (v : Core_dTerm.t_Value) -> ((((((((v_valueOpaqueGo 128) forceV) metaOpaque) outerNVar) headOpaque) depth) famLevels) v))

# 1274 "Vunac/Elab/Meta.vuna"
let v_nvarOpaqueCtx = (fun (ctx : Elab_dTypes.t_Ctx) (lvl : int) -> (let idx = (((Elab_dTypes.v_ctxDepth ctx) - 1) - lvl) in (if (idx < 0) then false else (let nd_uscrut3 = ((v_ctxItemAt idx) (ctx).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__542) -> (match dtb__542 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__543; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__544 } -> (v_isFamilyKindValue (((Elab_dTypes.v_varTypeValue ctx) idx) dtb__544))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 1287 "Vunac/Elab/Meta.vuna"
let v_zonkValueOnly = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) v))

# 1290 "Vunac/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyIn = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (v_zonkValueOnly ec)) true) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) Core.C_List_Nil) v))

# 1304 "Vunac/Elab/Meta.vuna"
let v_isOpaqueRuntimeTyDecl = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (((((((v_valueOpaqueScoped (fun (x : Core_dTerm.t_Value) -> x)) false) (v_nvarOpaqueCtx ctx)) (v_isTypeHeadOpaqueEc ec)) (Elab_dTypes.v_ctxDepth ctx)) Core.C_List_Nil) ((v_zonkValueOnly ec) v)))

# 1318 "Vunac/Elab/Meta.vuna"
let v_opaqueDeclFieldOf = (fun (isOpaque : (Core_dTerm.t_Value) -> bool) (v : Core_dTerm.t_Value) -> (if (isOpaque v) then true else (v_valueHasImplicitPi v)))

# 1324 "Vunac/Elab/Meta.vuna"
let v_needsRuntimeCastFlag = (fun (rig : Core_dTerm.t_Rig) (isOpaque : bool) -> (if (Core_dTerm.v_rigIsErased rig) then false else isOpaque))

# 1329 "Vunac/Elab/Meta.vuna"
let v_opaqueRuntimeBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> ((v_needsRuntimeCastFlag rig) (((v_isOpaqueRuntimeTyIn ec) ctx) dom)))

# 1332 "Vunac/Elab/Meta.vuna"
let v_castErased = (fun (t : Core_dTerm.t_Term) -> (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (Base_dIntrinsics.v_primEraseName)), t, Core_dTerm.C_Rig_Rig1, Base_dLoc.v_spanEmpty)))

# 1383 "Vunac/Elab/Meta.vuna"
let v_wrapOpaqueVar = (fun (depth : int) (idxs : int Core.t_List) (name : string) (i : int) -> (if (i < depth) then (Core_dTerm.C_Term_TVar (name, i, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })) else (if ((v_memLevel (i - depth)) idxs) then (v_castErased (Core_dTerm.C_Term_TVar (name, i, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))) else (Core_dTerm.C_Term_TVar (name, i, { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })))))

# 1341 "Vunac/Elab/Meta.vuna"
let rec v_wrapOpaqueUsesFuel = (fun (fuel : int) (depth : int) (idxs : int Core.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then t else (match t with
  | Core_dTerm.C_Term_TVar (dtb__545, dtb__546, dtb__547) -> ((((v_wrapOpaqueVar depth) idxs) dtb__545) dtb__546)
  | Core_dTerm.C_Term_TGlobal (dtb__548) -> (Core_dTerm.C_Term_TGlobal (dtb__548))
  | Core_dTerm.C_Term_TMeta (dtb__549) -> (Core_dTerm.C_Term_TMeta (dtb__549))
  | Core_dTerm.C_Term_TType (dtb__550) -> (Core_dTerm.C_Term_TType (dtb__550))
  | Core_dTerm.C_Term_TInt (dtb__551) -> (Core_dTerm.C_Term_TInt (dtb__551))
  | Core_dTerm.C_Term_TNat (dtb__552) -> (Core_dTerm.C_Term_TNat (dtb__552))
  | Core_dTerm.C_Term_TStr (dtb__553) -> (Core_dTerm.C_Term_TStr (dtb__553))
  | Core_dTerm.C_Term_TFloat (dtb__554) -> (Core_dTerm.C_Term_TFloat (dtb__554))
  | Core_dTerm.C_Term_TBool (dtb__555) -> (Core_dTerm.C_Term_TBool (dtb__555))
  | Core_dTerm.C_Term_TPi (dtb__556, dtb__557, dtb__558, dtb__559, dtb__560) -> (Core_dTerm.C_Term_TPi (dtb__556, dtb__557, dtb__558, ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__559), ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__560)))
  | Core_dTerm.C_Term_TLam (dtb__561, dtb__562, dtb__563, dtb__564, dtb__565) -> (let slot2 = (let nd_uscrut9 = dtb__563 in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__566) -> (match dtb__566 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__567; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__568; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__569 } -> (let bt2 = (match dtb__568 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__571) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__571)))
  | _ -> failwith "DT: impossible branch"
) in (let rt2 = (match dtb__569 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__570) -> (B_dData_dMaybe.C_Maybe_Just (((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__570)))
  | _ -> failwith "DT: impossible branch"
) in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__567; B_dData_dTuple.f_Tuple3_t3_u1 = bt2; B_dData_dTuple.f_Tuple3_t3_u2 = rt2 }))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (Core_dTerm.C_Term_TLam (dtb__561, dtb__562, slot2, dtb__564, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + 1)) idxs) dtb__565))))
  | Core_dTerm.C_Term_TApp (dtb__572, dtb__573, dtb__574, dtb__575) -> (Core_dTerm.C_Term_TApp (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__572), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__573), dtb__574, dtb__575))
  | Core_dTerm.C_Term_TCon (dtb__576, dtb__577) -> (Core_dTerm.C_Term_TCon (dtb__576, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__577)))
  | Core_dTerm.C_Term_TMk (dtb__578, dtb__579) -> (Core_dTerm.C_Term_TMk (dtb__578, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__579)))
  | Core_dTerm.C_Term_TRecord (dtb__580, dtb__581) -> (Core_dTerm.C_Term_TRecord (dtb__580, ((B_dData_dList.v_map (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) (B_dData_dTuple_dOps.v_firstOf (Obj.magic p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf (Obj.magic p)) })) dtb__581)))
  | Core_dTerm.C_Term_TProj (dtb__582, dtb__583, dtb__584, dtb__585, dtb__586) -> (Core_dTerm.C_Term_TProj (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__582), dtb__583, dtb__584, dtb__585, dtb__586))
  | Core_dTerm.C_Term_TRecUpd (dtb__587, dtb__588, dtb__589, dtb__590, dtb__591) -> (Core_dTerm.C_Term_TRecUpd (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__587), dtb__588, dtb__589, dtb__590, ((((v_wrapOpaqueUsesFuel (fuel - 1)) (depth + (B_dData_dList.v_length dtb__589))) idxs) dtb__591)))
  | Core_dTerm.C_Term_TCase (dtb__592, dtb__593) -> (Core_dTerm.C_Term_TCase (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__592), ((B_dData_dList.v_map (fun (alt : Core_dTerm.t_CaseAlt) -> ((((v_wrapOpaqueAltFuel (fuel - 1)) depth) idxs) alt))) dtb__593)))
  | Core_dTerm.C_Term_TIf (dtb__594, dtb__595, dtb__596) -> (Core_dTerm.C_Term_TIf (((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__594), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__595), ((((v_wrapOpaqueUsesFuel (fuel - 1)) depth) idxs) dtb__596)))
  | _ -> failwith "DT: impossible branch"
)))
# 1392 "Vunac/Elab/Meta.vuna"
and v_wrapOpaqueAltFuel = (fun (mc0 : int) (mc1 : int) (mc2 : int Core.t_List) (mc3 : Core_dTerm.t_CaseAlt) -> (match mc3 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__597; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__598; Core_dTerm.f_CaseAlt_caseAltBody = dtb__599 } -> { Core_dTerm.f_CaseAlt_caseAltName = dtb__597; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__598; Core_dTerm.f_CaseAlt_caseAltBody = ((((v_wrapOpaqueUsesFuel (mc0 - 1)) (mc1 + (B_dData_dList.v_length dtb__598))) mc2) dtb__599) }
  | _ -> failwith "DT: impossible branch"
))

# 1338 "Vunac/Elab/Meta.vuna"
let v_wrapOpaqueUses = (fun (idxs : int Core.t_List) (t : Core_dTerm.t_Term) -> ((((v_wrapOpaqueUsesFuel 512) 0) idxs) t))

# 1437 "Vunac/Elab/Meta.vuna"
let v_dataLinearName = (fun (ec : Elab_dTypes.t_Ec) (g : string) -> (match ((v_dtDataLookupEc ec) g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__600) -> (Elab_dTypes.v_dtDataLinear dtb__600)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1443 "Vunac/Elab/Meta.vuna"
let v_ctorLinearName = (fun (ec : Elab_dTypes.t_Ec) (c : string) -> (match ((v_dtCtorLookupEc ec) c) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__601) -> ((v_dataLinearName ec) (Elab_dTypes.v_dtCtorFamily dtb__601))
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1407 "Vunac/Elab/Meta.vuna"
let rec v_isLinearTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__602) -> (match dtb__602 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__603, dtb__604) -> (if (dtb__603 = Base_dIntrinsics.v_linFunTypeName) then true else (if ((v_dataLinearName ec) dtb__603) then true else (((v_anyLinearVals (fuel - 1)) ec) dtb__604)))
  | Core_dTerm.C_Neutral_NVar (dtb__605, dtb__606, dtb__607) -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VCon (dtb__608, dtb__609) -> ((v_ctorLinearName ec) dtb__608)
  | Core_dTerm.C_Value_VType (dtb__610) -> false
  | Core_dTerm.C_Value_VPi (dtb__611, dtb__612, dtb__613, dtb__614, dtb__615) -> false
  | Core_dTerm.C_Value_VLam (dtb__616, dtb__617, dtb__618) -> false
  | Core_dTerm.C_Value_VMeta (dtb__619, dtb__620) -> false
  | Core_dTerm.C_Value_VApp (dtb__621, dtb__622) -> false
  | Core_dTerm.C_Value_VCase (dtb__623, dtb__624) -> false
  | Core_dTerm.C_Value_VProj (dtb__625, dtb__626, dtb__627, dtb__628, dtb__629) -> false
  | Core_dTerm.C_Value_VInt (dtb__630) -> false
  | Core_dTerm.C_Value_VNat (dtb__631) -> false
  | Core_dTerm.C_Value_VStr (dtb__632) -> false
  | Core_dTerm.C_Value_VBool (dtb__633) -> false
  | Core_dTerm.C_Value_VIf (dtb__634, dtb__635, dtb__636) -> false
  | Core_dTerm.C_Value_VFloat (dtb__637) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 1433 "Vunac/Elab/Meta.vuna"
and v_anyLinearVals = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__638, dtb__639) -> (if (((v_isLinearTypeFuel mc0) mc1) dtb__638) then true else (((v_anyLinearVals mc0) mc1) dtb__639))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1397 "Vunac/Elab/Meta.vuna"
let v_isLinearType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (Elab_dTypes.v_ecHasLinear ec) then (((v_isLinearTypeFuel 64) ec) v) else (let nd_uscrut2 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut2 with
  | Core_dTerm.C_Value_VNeutral (dtb__640) -> (match dtb__640 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__641, dtb__642) -> (dtb__641 = Base_dIntrinsics.v_linFunTypeName)
  | _ -> false
)
  | _ -> false
))))

# 1466 "Vunac/Elab/Meta.vuna"
let rec v_firstLinearValue = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__643, dtb__644) -> (if (mc0 <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (if (((v_isLinearTypeFuel (mc0 - 1)) mc1) dtb__643) then (B_dData_dMaybe.C_Maybe_Just (dtb__643)) else (((v_firstLinearValue (mc0 - 1)) mc1) dtb__644)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1451 "Vunac/Elab/Meta.vuna"
let v_linearContainmentOf = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__645) -> (match dtb__645 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__646, dtb__647) -> (if (if (dtb__646 = Base_dIntrinsics.v_linFunTypeName) then true else ((v_dataLinearName ec) dtb__646)) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_firstLinearValue 64) ec) dtb__647) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__648) -> (B_dData_dMaybe.C_Maybe_Just (dtb__646))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1477 "Vunac/Elab/Meta.vuna"
let rec v_containmentInTypeFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VPi (dtb__649, dtb__650, dtb__651, dtb__652, dtb__653) -> (match ((v_linearContainmentOf ec) dtb__652) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__654) -> (B_dData_dMaybe.C_Maybe_Just (dtb__654))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_containmentInTypeFuel (fuel - 1)) ec) ((Core_dEval.v_applyClosure dtb__653) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__649, 0, Core.C_List_Nil))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_linearContainmentOf ec) v)
)))

# 1474 "Vunac/Elab/Meta.vuna"
let v_containmentInType = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (((v_containmentInTypeFuel 64) ec) v))

# 1491 "Vunac/Elab/Meta.vuna"
let v_linFunArgs = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__655) -> (match dtb__655 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__656, dtb__657) -> (if (dtb__656 = Base_dIntrinsics.v_linFunTypeName) then (let nd_uscrut5 = dtb__657 in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__658, dtb__659) -> (match dtb__659 with
  | Core.C_List__x58__x58_ (dtb__660, dtb__661) -> (match dtb__661 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__658; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__660 }))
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

# 1507 "Vunac/Elab/Meta.vuna"
let v_rigForLinearDomain = (fun (ec : Elab_dTypes.t_Ec) (sp : Base_dLoc.t_Span) (name : string) (rig : Core_dTerm.t_Rig) (dom : Core_dTerm.t_Value) -> (match ((v_linearContainmentOf ec) dom) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearInNonLinearType (dtb__662))) dtb__662)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((v_isLinearType ec) dom) then (match rig with
  | Core_dTerm.C_Rig_Rig1 -> (Base_dDiagnostic.C_Check_OkC (Core_dTerm.C_Rig_Rig1))
  | _ -> (((Base_dErrorCatalog_dElab.v_tcErr1 sp) (Base_dErrorCatalog_dElab.C_TcError_LinearValueNeedsLinearBinder (name))) name)
) else (Base_dDiagnostic.C_Check_OkC (rig)))
  | _ -> failwith "DT: impossible branch"
))

# 1520 "Vunac/Elab/Meta.vuna"
let v_rigCaseField = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) (rig : Core_dTerm.t_Rig) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else rig))

# 1524 "Vunac/Elab/Meta.vuna"
let v_rigOfLinearValue = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isLinearType ec) dom) then Core_dTerm.C_Rig_Rig1 else Core_dTerm.C_Rig_RigOmega))

# 1531 "Vunac/Elab/Meta.vuna"
let rec v_ctxHasLinearItems = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : int) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__663, dtb__664) -> (match dtb__663 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__665; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__666 } -> (if ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) mc3) dtb__666)) then true else ((((v_ctxHasLinearItems mc0) mc1) dtb__664) (mc3 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1528 "Vunac/Elab/Meta.vuna"
let v_ctxHasLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasLinearItems ec) ctx) (ctx).Elab_dTypes.f_Ctx_ctxItems) 0))

# 1541 "Vunac/Elab/Meta.vuna"
let rec v_outerScan = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_Term) -> (match mc3 with
  | Core_dTerm.C_Term_TIf (dtb__667, dtb__668, dtb__669) -> (if (if ((((v_outerScan mc0) mc1) mc2) dtb__667) then true else ((((v_outerScan mc0) mc1) mc2) dtb__668)) then true else ((((v_outerScan mc0) mc1) mc2) dtb__669))
  | Core_dTerm.C_Term_TCase (dtb__670, dtb__671) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__670) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__671))
  | Core_dTerm.C_Term_TRecUpd (dtb__672, dtb__673, dtb__674, dtb__675, dtb__676) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__672) then true else ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__674))) dtb__676))
  | Core_dTerm.C_Term_TRecord (dtb__677, dtb__678) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__678)
  | Core_dTerm.C_Term_TProj (dtb__679, dtb__680, dtb__681, dtb__682, dtb__683) -> ((((v_outerScan mc0) mc1) mc2) dtb__679)
  | Core_dTerm.C_Term_TMk (dtb__684, dtb__685) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__685)
  | Core_dTerm.C_Term_TCon (dtb__686, dtb__687) -> ((((v_outerScanArgs mc0) mc1) mc2) dtb__687)
  | Core_dTerm.C_Term_TApp (dtb__688, dtb__689, dtb__690, dtb__691) -> (if ((((v_outerScan mc0) mc1) mc2) dtb__688) then true else ((((v_outerScan mc0) mc1) mc2) dtb__689))
  | Core_dTerm.C_Term_TLam (dtb__692, dtb__693, dtb__694, dtb__695, dtb__696) -> ((((v_outerScan mc0) mc1) (mc2 + 1)) dtb__696)
  | Core_dTerm.C_Term_TPi (dtb__697, dtb__698, dtb__699, dtb__700, dtb__701) -> false
  | Core_dTerm.C_Term_TVar (dtb__702, dtb__703, dtb__704) -> (if (dtb__703 > mc2) then (let nd_uscrut7 = ((v_ctxItemAt (dtb__703 - mc2)) (mc1).Elab_dTypes.f_Ctx_ctxItems) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__705) -> (match dtb__705 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__706; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__707 } -> ((v_isLinearType mc0) (((Elab_dTypes.v_varTypeValue mc1) (dtb__703 - mc2)) dtb__707))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else false)
  | _ -> false
))
# 1563 "Vunac/Elab/Meta.vuna"
and v_outerScanArgs = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__708, dtb__709) -> (match dtb__708 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__710; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__711 } -> (if ((((v_outerScan mc0) mc1) mc2) dtb__710) then true else ((((v_outerScanArgs mc0) mc1) mc2) dtb__709))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1568 "Vunac/Elab/Meta.vuna"
and v_outerScanAlts = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : Core_dTerm.t_CaseAlt Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__712, dtb__713) -> (match dtb__712 with
  | { Core_dTerm.f_CaseAlt_caseAltName = dtb__714; Core_dTerm.f_CaseAlt_caseAltBinders = dtb__715; Core_dTerm.f_CaseAlt_caseAltBody = dtb__716 } -> (if ((((v_outerScan mc0) mc1) (mc2 + (B_dData_dList.v_length dtb__715))) dtb__716) then true else ((((v_outerScanAlts mc0) mc1) mc2) dtb__713))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1538 "Vunac/Elab/Meta.vuna"
let v_termHasOuterLinear = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (t : Core_dTerm.t_Term) -> ((((v_outerScan ec) ctx) 0) t))

# 1573 "Vunac/Elab/Meta.vuna"
let v_isDataHead = (fun (mc0 : Elab_dTypes.t_DtData Core.t_List) (mc1 : Core_dTerm.t_Value) -> (match mc1 with
  | Core_dTerm.C_Value_VNeutral (dtb__717) -> (match dtb__717 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__718, dtb__719) -> (match ((v_dtDataLookup dtb__718) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | _ -> false
)
  | _ -> false
))

# 856 "Vunac/Elab/Meta.vuna"
let v_isIndexDomain = (fun (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if (v_isTypeDomain dom) then true else ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) ((Elab_dTypes.v_forceVal ec) dom))))

# 916 "Vunac/Elab/Meta.vuna"
let v_neutralBinderIndexDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (lvl : int) -> (match (((v_neutralBinderType ctx) ec) lvl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__721) -> ((v_isIndexDomain ec) dtb__721)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 968 "Vunac/Elab/Meta.vuna"
let rec v_isTypeLikeWithCtx = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__722) -> true
  | Core_dTerm.C_Value_VPi (dtb__723, dtb__724, dtb__725, dtb__726, dtb__727) -> ((((v_isTypeLikeWithCtx (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__727) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("ty", 0, Core.C_List_Nil))))))
  | Core_dTerm.C_Value_VNeutral (dtb__728) -> (match dtb__728 with
  | Core_dTerm.C_Neutral_NVar (dtb__729, dtb__730, dtb__731) -> (match (((v_neutralBinderType ctx) ec) dtb__730) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__732) -> (v_isTypeDomain dtb__732)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Neutral_NGlobal (dtb__733, dtb__734) -> ((v_isDataHead (Elab_dTypes.v_ecDatas ec)) v)
  | _ -> false
)
  | Core_dTerm.C_Value_VMeta (dtb__735, dtb__736) -> true
  | Core_dTerm.C_Value_VLam (dtb__737, dtb__738, dtb__739) -> false
  | Core_dTerm.C_Value_VApp (dtb__740, dtb__741) -> false
  | Core_dTerm.C_Value_VCon (dtb__742, dtb__743) -> false
  | Core_dTerm.C_Value_VCase (dtb__744, dtb__745) -> false
  | Core_dTerm.C_Value_VProj (dtb__746, dtb__747, dtb__748, dtb__749, dtb__750) -> false
  | Core_dTerm.C_Value_VInt (dtb__751) -> false
  | Core_dTerm.C_Value_VNat (dtb__752) -> false
  | Core_dTerm.C_Value_VStr (dtb__753) -> false
  | Core_dTerm.C_Value_VBool (dtb__754) -> false
  | Core_dTerm.C_Value_VIf (dtb__755, dtb__756, dtb__757) -> false
  | Core_dTerm.C_Value_VFloat (dtb__758) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 943 "Vunac/Elab/Meta.vuna"
let rec v_isKindWithCtxFuel = (fun (fuel : int) (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then false else (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__759) -> true
  | Core_dTerm.C_Value_VPi (dtb__760, dtb__761, dtb__762, dtb__763, dtb__764) -> (if ((((v_isTypeLikeWithCtx fuel) ctx) ec) dtb__763) then ((((v_isKindWithCtxFuel (fuel - 1)) ctx) ec) ((Core_dEval.v_applyClosure dtb__764) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("kind", 0, Core.C_List_Nil)))))) else false)
  | Core_dTerm.C_Value_VLam (dtb__765, dtb__766, dtb__767) -> false
  | Core_dTerm.C_Value_VNeutral (dtb__768) -> false
  | Core_dTerm.C_Value_VMeta (dtb__769, dtb__770) -> false
  | Core_dTerm.C_Value_VApp (dtb__771, dtb__772) -> false
  | Core_dTerm.C_Value_VCon (dtb__773, dtb__774) -> false
  | Core_dTerm.C_Value_VCase (dtb__775, dtb__776) -> false
  | Core_dTerm.C_Value_VProj (dtb__777, dtb__778, dtb__779, dtb__780, dtb__781) -> false
  | Core_dTerm.C_Value_VInt (dtb__782) -> false
  | Core_dTerm.C_Value_VNat (dtb__783) -> false
  | Core_dTerm.C_Value_VStr (dtb__784) -> false
  | Core_dTerm.C_Value_VBool (dtb__785) -> false
  | Core_dTerm.C_Value_VIf (dtb__786, dtb__787, dtb__788) -> false
  | Core_dTerm.C_Value_VFloat (dtb__789) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 940 "Vunac/Elab/Meta.vuna"
let v_isKindWithCtx = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> ((((v_isKindWithCtxFuel 64) ctx) ec) v))

# 871 "Vunac/Elab/Meta.vuna"
let v_isImplicitDomain = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dom : Core_dTerm.t_Value) -> (if ((v_isIndexDomain ec) dom) then true else (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) dom) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VFloat (dtb__790) -> false
  | Core_dTerm.C_Value_VIf (dtb__791, dtb__792, dtb__793) -> false
  | Core_dTerm.C_Value_VBool (dtb__794) -> false
  | Core_dTerm.C_Value_VStr (dtb__795) -> false
  | Core_dTerm.C_Value_VNat (dtb__796) -> false
  | Core_dTerm.C_Value_VInt (dtb__797) -> false
  | Core_dTerm.C_Value_VProj (dtb__798, dtb__799, dtb__800, dtb__801, dtb__802) -> false
  | Core_dTerm.C_Value_VCase (dtb__803, dtb__804) -> false
  | Core_dTerm.C_Value_VCon (dtb__805, dtb__806) -> false
  | Core_dTerm.C_Value_VApp (dtb__807, dtb__808) -> false
  | Core_dTerm.C_Value_VLam (dtb__809, dtb__810, dtb__811) -> false
  | Core_dTerm.C_Value_VType (dtb__812) -> false
  | Core_dTerm.C_Value_VPi (dtb__813, dtb__814, dtb__815, dtb__816, dtb__817) -> (((v_isKindWithCtx ctx) ec) ((Elab_dTypes.v_forceVal ec) dom))
  | Core_dTerm.C_Value_VNeutral (dtb__818) -> (match dtb__818 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__819, dtb__820) -> (match dtb__820 with
  | Core.C_List_Nil -> (dtb__819 = Base_dIntrinsics.v_strTypeName)
  | _ -> (match dtb__818 with
  | Core_dTerm.C_Neutral_NVar (dtb__821, dtb__822, dtb__823) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__822)
  | _ -> false
)
)
  | _ -> (match dtb__818 with
  | Core_dTerm.C_Neutral_NVar (dtb__824, dtb__825, dtb__826) -> (((v_neutralBinderIndexDomain ctx) ec) dtb__825)
  | _ -> false
)
)
  | Core_dTerm.C_Value_VMeta (dtb__827, dtb__828) -> true
  | _ -> failwith "DT: impossible branch"
))))

# 50 "Vunac/Elab/Meta.vuna"
let rec v_instantiateNullaryCtorFuel = (fun (fuel : int) (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let nd_uscrut4 = ((Elab_dTypes.v_forceVal ec) v) in (match nd_uscrut4 with
  | Core_dTerm.C_Value_VPi (dtb__829, dtb__830, dtb__831, dtb__832, dtb__833) -> (if dtb__830 then (if (((v_isImplicitDomain ctx) ec) dtb__832) then (match ((Elab_dTypes.v_newMeta ctx) ec) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__834; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__835 } -> ((Base_dCheck.v_bind ((((v_instantiateNullaryCtorFuel (fuel - 1)) dtb__835) ctx) ((Core_dEval.v_applyClosure dtb__833) ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__834)))) (fun (p : (Core_dTerm.t_Value, Core_dTerm.t_Term Core.t_List, Elab_dTypes.t_Ec) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__836; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__837; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__838 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__836; B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ (dtb__834, dtb__837)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__838 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = v; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
))))

# 47 "Vunac/Elab/Meta.vuna"
let v_instantiateNullaryCtor = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (v : Core_dTerm.t_Value) -> ((((v_instantiateNullaryCtorFuel 64) ec) ctx) v))

# 1583 "Vunac/Elab/Meta.vuna"
let v_freshVarValue = (fun (name : string) (level : int) -> (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (name, level, Core.C_List_Nil)))))

# 1594 "Vunac/Elab/Meta.vuna"
let v_neutralHeadName = (fun (mc0 : Core_dTerm.t_Neutral) -> (match mc0 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__839, dtb__840) -> dtb__839
  | Core_dTerm.C_Neutral_NVar (dtb__841, dtb__842, dtb__843) -> dtb__841
  | _ -> failwith "DT: impossible branch"
))

# 1598 "Vunac/Elab/Meta.vuna"
let v_isBoolGlobal = (fun (name : string) -> (Base_dIntrinsics.v_isBoolCanonical name))

# 1590 "Vunac/Elab/Meta.vuna"
let v_isBoolType = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__844) -> (v_isBoolGlobal (v_neutralHeadName dtb__844))
  | _ -> false
))

# 1603 "Vunac/Elab/Meta.vuna"
let v_isSortVal = (fun (ec : Elab_dTypes.t_Ec) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VType (dtb__845) -> true
  | _ -> false
))

# 513 "Vunac/Elab/Meta.vuna"
let v_resolveOverCtor = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Base_dLoc.t_Span) (mc2 : Core_dTerm.t_Value B_dData_dMaybe.t_Maybe) (mc3 : string) (mc4 : string Core.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__846) -> (if ((v_isSortVal mc0) dtb__846) then (match (((v_dualFamilyOf mc0) mc3) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__847) -> (Base_dDiagnostic.C_Check_OkC (dtb__847))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__846)) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
) else (((((v_resolveOverCtorGo mc0) mc1) ((v_expectedFamilyOf mc0) dtb__846)) mc3) mc4))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_defaultOrOver mc0) mc1) mc3) mc4)
  | _ -> failwith "DT: impossible branch"
))

# 1665 "Vunac/Elab/Meta.vuna"
let v_mkCtorTerm = (fun (datas : Elab_dTypes.t_DtData Core.t_List) (ctor : Elab_dTypes.t_DtCtor) (g : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((Elab_dRepresentation.v_findDtData (Elab_dTypes.v_dtCtorFamily ctor)) datas) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__848) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__848) then (Core_dTerm.C_Term_TMk (g, args)) else (Core_dTerm.C_Term_TCon (g, args)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TCon (g, args))
  | _ -> failwith "DT: impossible branch"
))

# 1688 "Vunac/Elab/Meta.vuna"
let[@tail_mod_cons] rec v_shiftCtorArgs = (fun (mc0 : int) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__849, dtb__850) -> (match dtb__849 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__851; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__852 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((Core_dTerm.v_shift 0) mc0) dtb__851); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__852 }, ((v_shiftCtorArgs mc0) dtb__850)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1697 "Vunac/Elab/Meta.vuna"
let rec v_etaCtorLa = (fun (mc0 : string) (mc1 : int) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__853, dtb__854) -> (match dtb__853 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__855; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__856 } -> (let binder = (Frontend_dReserved.v_etaBinderName mc1) in (Core_dTerm.C_Term_TLam (binder, dtb__856, B_dData_dMaybe.C_Maybe_Nothing, Base_dLoc.v_spanEmpty, ((((v_etaCtorLa mc0) (mc1 + 1)) dtb__854) ((B_dData_dList.v_append mc3) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TVar (binder, (B_dData_dList.v_length dtb__854), { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__856 }, Core.C_List_Nil)))))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Core_dTerm.C_Term_TCon (mc0, mc3))
  | _ -> failwith "DT: impossible branch"
))

# 1710 "Vunac/Elab/Meta.vuna"
let rec v_dropCount = (fun (n : int) xs -> (if (n <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__857, dtb__858) -> ((v_dropCount (n - 1)) dtb__858)
  | _ -> failwith "DT: impossible branch"
)))

# 1680 "Vunac/Elab/Meta.vuna"
let v_etaCtorTerm = (fun (ctor : Elab_dTypes.t_DtCtor) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let rest = ((v_dropCount (B_dData_dList.v_length args)) (Elab_dTypes.v_dtCtorTelescope ctor)) in (let k = (B_dData_dList.v_length rest) in ((((v_etaCtorLa (Elab_dTypes.v_dtCtorName ctor)) 0) rest) ((v_shiftCtorArgs k) args)))))

# 1617 "Vunac/Elab/Meta.vuna"
let v_ctorRefTermOf = (fun (mc0 : Elab_dTypes.t_DtCtor B_dData_dMaybe.t_Maybe) (mc1 : string) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__859) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__859)) then (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__859)) else (if ((B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__859)) = 0) then (Core_dTerm.C_Term_TCon (mc1, Core.C_List_Nil)) else ((v_etaCtorTerm dtb__859) Core.C_List_Nil)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.C_Term_TGlobal (mc1))
  | _ -> failwith "DT: impossible branch"
))

# 1625 "Vunac/Elab/Meta.vuna"
let v_ctorRefTermEc = (fun (ec : Elab_dTypes.t_Ec) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookupEc ec) name)) name))

# 98 "Vunac/Elab/Meta.vuna"
let v_inferCtorRef = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (name : string) (tyTerm : Core_dTerm.t_Term) -> (match ((v_dtCtorLookupEc ec) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__860) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__860)) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (v_boolCtorTerm (Elab_dTypes.v_dtCtorName dtb__860)); B_dData_dTuple.f_Tuple3_t3_u1 = Elab_dBuiltinEnv.v_boolTyValue; B_dData_dTuple.f_Tuple3_t3_u2 = ec })) else (let ctorTy = ((Core_dEval.v_eval Core.C_List_Nil) tyTerm) in (if ((v_hasNoExplicitPi ec) ctorTy) then (let nd_uscrut7 = (((v_instantiateNullaryCtor ec) ctx) ctorTy) in (match nd_uscrut7 with
  | Base_dDiagnostic.C_Check_ErrC (dtb__861) -> (Base_dDiagnostic.C_Check_ErrC (dtb__861))
  | Base_dDiagnostic.C_Check_OkC (dtb__862) -> (match dtb__862 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__863; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__864; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__865 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_nullaryCtorTerm dtb__860) dtb__864); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__863; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__865 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ctorTy; B_dData_dTuple.f_Tuple3_t3_u2 = ec })))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ((v_ctorRefTermEc ec) name); B_dData_dTuple.f_Tuple3_t3_u1 = ((Core_dEval.v_eval Core.C_List_Nil) tyTerm); B_dData_dTuple.f_Tuple3_t3_u2 = ec }))
  | _ -> failwith "DT: impossible branch"
))

# 1628 "Vunac/Elab/Meta.vuna"
let v_ctorRefTerm = (fun (datas : Elab_dTypes.t_DtData Core.t_List) (name : string) -> ((v_ctorRefTermOf ((v_dtCtorLookup name) datas)) name))

# 1719 "Vunac/Elab/Meta.vuna"
let rec v_foldAppTerms = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__866, dtb__867) -> (match dtb__866 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__868; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__869 } -> ((v_foldAppTerms (Core_dTerm.C_Term_TApp (mc0, dtb__868, dtb__869, Base_dLoc.v_spanEmpty))) dtb__867)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 1636 "Vunac/Elab/Meta.vuna"
let v_ctorAppTermEc = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__870) -> (match ((v_dtCtorLookupEc mc0) dtb__870) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__871) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__871)) then (v_boolCtorTerm dtb__870) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__871))) then ((((v_mkCtorTerm (Elab_dTypes.v_ecDatas mc0)) dtb__871) dtb__870) mc2) else ((v_etaCtorTerm dtb__871) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__870))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1649 "Vunac/Elab/Meta.vuna"
let v_ctorAppTerm = (fun (mc0 : Elab_dTypes.t_DtData Core.t_List) (mc1 : Core_dTerm.t_Term) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core_dTerm.C_Term_TGlobal (dtb__872) -> (match ((v_dtCtorLookup dtb__872) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__873) -> (if (Base_dIntrinsics.v_isBoolCanonical (Elab_dTypes.v_dtCtorFamily dtb__873)) then (v_boolCtorTerm dtb__872) else (if ((B_dData_dList.v_length mc2) >= (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope dtb__873))) then ((((v_mkCtorTerm mc0) dtb__873) dtb__872) mc2) else ((v_etaCtorTerm dtb__873) mc2)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_foldAppTerms (Core_dTerm.C_Term_TGlobal (dtb__872))) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_foldAppTerms mc1) mc2)
))

# 1735 "Vunac/Elab/Meta.vuna"
let v_isSortExpr = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__874, dtb__875, dtb__876) -> (match dtb__874 with
  | Frontend_dAst.C_Expr_EVar (dtb__877, dtb__878) -> (if (dtb__877 = "Type") then true else false)
  | _ -> false
)
  | Frontend_dAst.C_Expr_EVar (dtb__879, dtb__880) -> (if (dtb__879 = "Type") then true else false)
  | _ -> false
))

# 1730 "Vunac/Elab/Meta.vuna"
let v_hasFamParams = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__881, dtb__882, dtb__883, dtb__884, dtb__885, dtb__886) -> (if (dtb__881 <> "_") then (v_isSortExpr dtb__884) else false)
  | _ -> false
))

# 1741 "Vunac/Elab/Meta.vuna"
let v_baseNameOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 1746 "Vunac/Elab/Meta.vuna"
let v_ctorFamilyTable = (fun (ec : Elab_dTypes.t_Ec) -> (Elab_dTypes.v_ecCtorFamily ec))

# 1750 "Vunac/Elab/Meta.vuna"
let rec v_findCatchAllBody = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__887, dtb__888) -> (match dtb__887 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__889; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__890 } -> (match dtb__889 with
  | Frontend_dAst.C_Pat_PCon (dtb__891, dtb__892, dtb__893) -> (v_findCatchAllBody dtb__888)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (dtb__890))
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 655 "Vunac/Elab/Meta.vuna"
let v_dataHeadName = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__894; f_DataHead_dataHeadKind = dtb__895; f_DataHead_dataHeadArity = dtb__896 } -> dtb__894
  | _ -> failwith "DT: impossible branch"
))

# 656 "Vunac/Elab/Meta.vuna"
let v_dataHeadKind = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__897; f_DataHead_dataHeadKind = dtb__898; f_DataHead_dataHeadArity = dtb__899 } -> dtb__898
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vunac/Elab/Meta.vuna"
let v_dataHeadArity = (fun (p : t_DataHead) -> (match p with
  | { f_DataHead_dataHeadName = dtb__900; f_DataHead_dataHeadKind = dtb__901; f_DataHead_dataHeadArity = dtb__902 } -> dtb__902
  | _ -> failwith "DT: impossible branch"
))
