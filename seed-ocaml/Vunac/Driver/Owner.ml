open Vuna_runtime
type t_UnitOwners = { f_UnitOwners_unitOwnerName : string; f_UnitOwners_unitOwnerDeclNames : string Core.t_List; f_UnitOwners_unitOwnerDefs : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_UnitOwners_unitOwnerDatas : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_SplitMeta = { f_SplitMeta_smDefOwners : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_SplitMeta_smDataOwners : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List; f_SplitMeta_smKnownModules : string Core.t_List; f_SplitMeta_smDefOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitMeta_smDataOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap }

# 27 "Vunac/Driver/Owner.vuna"
let v_splitNoSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 31 "Vunac/Driver/Owner.vuna"
let v_entryOwner = "Main"

# 35 "Vunac/Driver/Owner.vuna"
let v_modulePrefixOfName = (fun (name : string) -> (Base_dLoc.v_prefixOfName name))

# 41 "Vunac/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitDeclNames = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Frontend_dAst.C_Decl_DSig (dtb__2, dtb__3, dtb__4, dtb__5) -> (Core.C_List__x58__x58_ (dtb__2, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DFun (dtb__6, dtb__7, dtb__8, dtb__9) -> (Core.C_List__x58__x58_ (dtb__6, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DData (dtb__10, dtb__11, dtb__12, dtb__13, dtb__14, dtb__15, dtb__16, dtb__17, dtb__18, dtb__19) -> (Core.C_List__x58__x58_ (dtb__10, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DRecord (dtb__20, dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> (Core.C_List__x58__x58_ (dtb__20, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DClass (dtb__27, dtb__28, dtb__29, dtb__30, dtb__31) -> (Core.C_List__x58__x58_ (dtb__27, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__32, dtb__33, dtb__34) -> (v_splitDeclNames dtb__1)
  | Frontend_dAst.C_Decl_DInstance (dtb__35, dtb__36, dtb__37, dtb__38) -> (v_splitDeclNames dtb__1)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vunac/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitDataNames = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | Frontend_dAst.C_Decl_DData (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50) -> (Core.C_List__x58__x58_ (dtb__41, (v_splitDataNames dtb__40)))
  | Frontend_dAst.C_Decl_DRecord (dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56, dtb__57) -> (Core.C_List__x58__x58_ (dtb__51, (v_splitDataNames dtb__40)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__58, dtb__59, dtb__60) -> (v_splitDataNames dtb__40)
  | Frontend_dAst.C_Decl_DSig (dtb__61, dtb__62, dtb__63, dtb__64) -> (v_splitDataNames dtb__40)
  | Frontend_dAst.C_Decl_DFun (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_splitDataNames dtb__40)
  | Frontend_dAst.C_Decl_DClass (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> (v_splitDataNames dtb__40)
  | Frontend_dAst.C_Decl_DInstance (dtb__74, dtb__75, dtb__76, dtb__77) -> (v_splitDataNames dtb__40)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vunac/Driver/Owner.vuna"
let v_headClassName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__78, dtb__79) -> (B_dData_dMaybe.C_Maybe_Just (dtb__78))
  | Frontend_dAst.C_Expr_EApp (dtb__80, dtb__81, dtb__82) -> (match dtb__80 with
  | Frontend_dAst.C_Expr_EVar (dtb__83, dtb__84) -> (B_dData_dMaybe.C_Maybe_Just (dtb__83))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 92 "Vunac/Driver/Owner.vuna"
let v_hasFieldRecordTypeExpr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List_Nil -> (Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan)))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))))) mc1), (Frontend_dAst.v_detachedNodeRef v_splitNoSpan)))
))

# 100 "Vunac/Driver/Owner.vuna"
let v_hasFieldOwnerOf = (fun (owner : string) (dname : string) (params : string Core.t_List) (f : Frontend_dAst.t_Field) -> (let fname = (Frontend_dAst.v_fieldName f) in (let fty = (Frontend_dAst.v_fieldType f) in (let label = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_hasFieldLabelName, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (fname, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), Core.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))) in (let head = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_hasFieldClassName, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), (Core.C_List__x58__x58_ (label, (Core.C_List__x58__x58_ (((v_hasFieldRecordTypeExpr dname) params), (Core.C_List__x58__x58_ (fty, Core.C_List_Nil)))))), (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Elab_dInstName.v_instanceSymbol Base_dIntrinsics.v_hasFieldClassName) head); B_dData_dTuple.f_Tuple2_t2_u1 = owner })))))

# 117 "Vunac/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitHasFieldOwners = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) (mc3 : Frontend_dAst.t_Field Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (Core.C_List__x58__x58_ (((((v_hasFieldOwnerOf mc0) mc1) mc2) dtb__85), ((((v_splitHasFieldOwners mc0) mc1) mc2) dtb__86)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vunac/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitDerivedOwners = (fun (mc0 : string) (mc1 : string) (mc2 : string Core.t_List) (mc3 : string Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Elab_dInstName.v_instanceSymbol dtb__87) ((((Elab_dDerive.v_instHead dtb__87) mc1) mc2) (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, ((((v_splitDerivedOwners mc0) mc1) mc2) dtb__88)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vunac/Driver/Owner.vuna"
let v_splitInstanceOwnerOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl) -> (match mc1 with
  | Frontend_dAst.C_Decl_DRecord (dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> ((B_dData_dList.v_append ((((v_splitDerivedOwners mc0) dtb__89) dtb__90) dtb__92)) ((((v_splitHasFieldOwners mc0) dtb__89) dtb__90) dtb__91))
  | Frontend_dAst.C_Decl_DData (dtb__96, dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103, dtb__104, dtb__105) -> ((((v_splitDerivedOwners mc0) dtb__96) dtb__97) dtb__100)
  | Frontend_dAst.C_Decl_DInstance (dtb__106, dtb__107, dtb__108, dtb__109) -> (match (v_headClassName dtb__107) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Elab_dInstName.v_instanceSymbol dtb__110) dtb__107); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> Core.C_List_Nil
))

# 130 "Vunac/Driver/Owner.vuna"
let v_splitClassDefOwnerOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl) -> (match mc1 with
  | Frontend_dAst.C_Decl_DClass (dtb__111, dtb__112, dtb__113, dtb__114, dtb__115) -> ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName m); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 })) dtb__114)
  | _ -> Core.C_List_Nil
))

# 135 "Vunac/Driver/Owner.vuna"
let v_splitClassDataOwnerOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl) -> (match mc1 with
  | Frontend_dAst.C_Decl_DClass (dtb__116, dtb__117, dtb__118, dtb__119, dtb__120) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ("Dict_" ^ dtb__116); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 139 "Vunac/Driver/Owner.vuna"
let rec v_splitInstanceOwnersGo = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__121, dtb__122) -> ((B_dData_dList.v_append ((v_splitInstanceOwnerOf mc0) dtb__121)) ((v_splitInstanceOwnersGo mc0) dtb__122))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 144 "Vunac/Driver/Owner.vuna"
let v_splitOwnerEntriesOf = (fun (owner : string) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = owner })) (v_splitDeclNames decls))) ((B_dData_dList.v_append ((v_splitInstanceOwnersGo owner) decls)) ((B_dData_dList.v_concatMap (v_splitClassDefOwnerOf owner)) decls))))

# 150 "Vunac/Driver/Owner.vuna"
let v_splitDataOwnerEntriesOf = (fun (owner : string) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = owner })) (v_splitDataNames decls))) ((B_dData_dList.v_concatMap (v_splitClassDataOwnerOf owner)) decls)))

# 166 "Vunac/Driver/Owner.vuna"
let v_unitOwnersOfDecls = (fun (name : string) (decls : Frontend_dAst.t_Decl Core.t_List) -> { f_UnitOwners_unitOwnerName = name; f_UnitOwners_unitOwnerDeclNames = (v_splitDeclNames decls); f_UnitOwners_unitOwnerDefs = ((v_splitOwnerEntriesOf name) decls); f_UnitOwners_unitOwnerDatas = ((v_splitDataOwnerEntriesOf name) decls) })

# 177 "Vunac/Driver/Owner.vuna"
let v_unitOwnersOfCached = (fun (name : string) (cp : Driver_dCache.t_CachedProgram) -> (let defNames = ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))))) in (let dataNames = ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp)) in { f_UnitOwners_unitOwnerName = name; f_UnitOwners_unitOwnerDeclNames = Core.C_List_Nil; f_UnitOwners_unitOwnerDefs = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = name })) defNames); f_UnitOwners_unitOwnerDatas = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = name })) dataNames) })))

# 192 "Vunac/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_terminationContext = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | Frontend_dAst.C_Decl_DFun (dtb__125, dtb__126, dtb__127, dtb__128) -> (match (Elab_dTermination_dMeasure.v_projectionOfDef { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__125; B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map (fun (x : Frontend_dAst.t_Pat) -> (Obj.magic x))) dtb__126); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__127 }, Core.C_List_Nil)) }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (Core.C_List__x58__x58_ (dtb__123, (v_terminationContext dtb__124)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_terminationContext dtb__124)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Core.C_List__x58__x58_ (dtb__123, (v_terminationContext dtb__124)))
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vunac/Driver/Owner.vuna"
let v_moduleTerminationContext = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((Base_dCheck.v_bind (Elab_dDerive.v_expandDerivings decls)) (fun (ds : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_terminationContext ds))))))

# 235 "Vunac/Driver/Owner.vuna"
let v_lookupModuleOf = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> ((B_dData_dList.v_lookupPair name) pairs))

# 238 "Vunac/Driver/Owner.vuna"
let v_knownModuleOrErr = (fun (knownModules : string Core.t_List) (what : string) (name : string) -> (let prefix = (v_modulePrefixOfName name) in (if ((B_dData_dList.v_memName prefix) knownModules) then (Base_dDiagnostic.C_Check_OkC (prefix)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["DT split: `"; what; "` "; name; " has module prefix `"; prefix; "` but no such module"])))))

# 247 "Vunac/Driver/Owner.vuna"
let v_splitDataOwnerOf = (fun (meta : t_SplitMeta) (d : Elab_dTypes.t_DtData) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (Elab_dTypes.v_dtDataName d)) (meta).f_SplitMeta_smDataOwnerT) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> (Base_dDiagnostic.C_Check_OkC (dtb__130))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot (Elab_dTypes.v_dtDataName d)) then (((v_knownModuleOrErr (meta).f_SplitMeta_smKnownModules) "data") (Elab_dTypes.v_dtDataName d)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["DT split: cannot determine module for data `"; (Elab_dTypes.v_dtDataName d); "`"])))
  | _ -> failwith "DT: impossible branch"
))

# 260 "Vunac/Driver/Owner.vuna"
let v_isSyntheticInternalName = (fun (name : string) -> (if (name = Base_dIntrinsics.v_mainShowDefName) then true else (Frontend_dReserved.v_isInternalSyntaxName name)))

# 263 "Vunac/Driver/Owner.vuna"
let v_splitDefOwnerOf = (fun (meta : t_SplitMeta) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (meta).f_SplitMeta_smDefOwnerT) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (Base_dDiagnostic.C_Check_OkC (dtb__131))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then (((v_knownModuleOrErr (meta).f_SplitMeta_smKnownModules) "definition") name) else (if (v_isSyntheticInternalName name) then (Base_dDiagnostic.C_Check_OkC (v_entryOwner)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["DT split: cannot determine module for definition `"; name; "`"]))))
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vunac/Driver/Owner.vuna"
let rec v_nameOwnerPairsOfDefs = (fun (mc0 : t_SplitMeta) (mc1 : Elab_dTypes.t_DtDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__132, dtb__133) -> ((Base_dCheck.v_bind ((v_splitDefOwnerOf mc0) (Elab_dTypes.v_dtDefName dtb__132))) (fun (o : string) -> ((Base_dCheck.v_bind ((v_nameOwnerPairsOfDefs mc0) dtb__133)) (fun (ps : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__132); B_dData_dTuple.f_Tuple2_t2_u1 = o }, ps))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vunac/Driver/Owner.vuna"
let rec v_nameOwnerPairsOfDatas = (fun (mc0 : t_SplitMeta) (mc1 : Elab_dTypes.t_DtData Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__134, dtb__135) -> ((Base_dCheck.v_bind ((v_splitDataOwnerOf mc0) dtb__134)) (fun (o : string) -> ((Base_dCheck.v_bind ((v_nameOwnerPairsOfDatas mc0) dtb__135)) (fun (ps : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName dtb__134); B_dData_dTuple.f_Tuple2_t2_u1 = o }, ps))))))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 159 "Vunac/Driver/Owner.vuna"
let v_unitOwnerName = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__136; f_UnitOwners_unitOwnerDeclNames = dtb__137; f_UnitOwners_unitOwnerDefs = dtb__138; f_UnitOwners_unitOwnerDatas = dtb__139 } -> dtb__136
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vunac/Driver/Owner.vuna"
let v_unitOwnerDeclNames = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__140; f_UnitOwners_unitOwnerDeclNames = dtb__141; f_UnitOwners_unitOwnerDefs = dtb__142; f_UnitOwners_unitOwnerDatas = dtb__143 } -> dtb__141
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vunac/Driver/Owner.vuna"
let v_unitOwnerDefs = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__144; f_UnitOwners_unitOwnerDeclNames = dtb__145; f_UnitOwners_unitOwnerDefs = dtb__146; f_UnitOwners_unitOwnerDatas = dtb__147 } -> dtb__146
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vunac/Driver/Owner.vuna"
let v_unitOwnerDatas = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__148; f_UnitOwners_unitOwnerDeclNames = dtb__149; f_UnitOwners_unitOwnerDefs = dtb__150; f_UnitOwners_unitOwnerDatas = dtb__151 } -> dtb__151
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vunac/Driver/Owner.vuna"
let v_splitMetaOf = (fun (units : t_UnitOwners Core.t_List) (entryDecls : Frontend_dAst.t_Decl Core.t_List) -> (let knownModules = ((B_dData_dList.v_map (fun (u : t_UnitOwners) -> (v_unitOwnerName u))) units) in (let defOwners = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (u : t_UnitOwners) -> (v_unitOwnerDefs u))) units)) ((v_splitOwnerEntriesOf v_entryOwner) entryDecls)) in (let dataOwners = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (u : t_UnitOwners) -> (v_unitOwnerDatas u))) units)) ((v_splitDataOwnerEntriesOf v_entryOwner) entryDecls)) in { f_SplitMeta_smDefOwners = defOwners; f_SplitMeta_smDataOwners = dataOwners; f_SplitMeta_smKnownModules = knownModules; f_SplitMeta_smDefOwnerT = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) defOwners); f_SplitMeta_smDataOwnerT = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dataOwners) }))))

# 208 "Vunac/Driver/Owner.vuna"
let v_smDefOwners = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__152; f_SplitMeta_smDataOwners = dtb__153; f_SplitMeta_smKnownModules = dtb__154; f_SplitMeta_smDefOwnerT = dtb__155; f_SplitMeta_smDataOwnerT = dtb__156 } -> dtb__152
  | _ -> failwith "DT: impossible branch"
))

# 209 "Vunac/Driver/Owner.vuna"
let v_smDataOwners = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__157; f_SplitMeta_smDataOwners = dtb__158; f_SplitMeta_smKnownModules = dtb__159; f_SplitMeta_smDefOwnerT = dtb__160; f_SplitMeta_smDataOwnerT = dtb__161 } -> dtb__158
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vunac/Driver/Owner.vuna"
let v_smKnownModules = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__162; f_SplitMeta_smDataOwners = dtb__163; f_SplitMeta_smKnownModules = dtb__164; f_SplitMeta_smDefOwnerT = dtb__165; f_SplitMeta_smDataOwnerT = dtb__166 } -> dtb__164
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vunac/Driver/Owner.vuna"
let v_smDefOwnerT = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__167; f_SplitMeta_smDataOwners = dtb__168; f_SplitMeta_smKnownModules = dtb__169; f_SplitMeta_smDefOwnerT = dtb__170; f_SplitMeta_smDataOwnerT = dtb__171 } -> dtb__170
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vunac/Driver/Owner.vuna"
let v_smDataOwnerT = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__172; f_SplitMeta_smDataOwners = dtb__173; f_SplitMeta_smKnownModules = dtb__174; f_SplitMeta_smDefOwnerT = dtb__175; f_SplitMeta_smDataOwnerT = dtb__176 } -> dtb__176
  | _ -> failwith "DT: impossible branch"
))
