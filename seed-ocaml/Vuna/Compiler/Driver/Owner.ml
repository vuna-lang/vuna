open Vuna_runtime
type t_UnitOwners = { f_UnitOwners_unitOwnerName : string; f_UnitOwners_unitOwnerDeclNames : string B_dData_dList.t_List; f_UnitOwners_unitOwnerDefs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_UnitOwners_unitOwnerDatas : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List }
and t_SplitMeta = { f_SplitMeta_smDefOwners : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_SplitMeta_smDataOwners : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List; f_SplitMeta_smKnownModules : string B_dData_dList.t_List; f_SplitMeta_smDefOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitMeta_smDataOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap }

# 26 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitNoSpan = { Base_dLoc.f_Span_spanFile = ""; Base_dLoc.f_Span_spanStartLine = 0; Base_dLoc.f_Span_spanStartCol = 0; Base_dLoc.f_Span_spanEndLine = 0; Base_dLoc.f_Span_spanEndCol = 0; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }

# 30 "Vuna/Compiler/Driver/Owner.vuna"
let v_entryOwner = "Main"

# 34 "Vuna/Compiler/Driver/Owner.vuna"
let v_modulePrefixOfName = (fun (name : string) -> (Base_dLoc.v_prefixOfName name))

# 40 "Vuna/Compiler/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitDeclNames = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Frontend_dAst.C_Decl_DSig (dtb__2, dtb__3, dtb__4, dtb__5) -> (B_dData_dList.C_List__x58__x58_ (dtb__2, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DExtern (dtb__6, dtb__7, dtb__8, dtb__9) -> (B_dData_dList.C_List__x58__x58_ (dtb__6, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DFun (dtb__10, dtb__11, dtb__12, dtb__13) -> (B_dData_dList.C_List__x58__x58_ (dtb__10, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DData (dtb__14, dtb__15, dtb__16, dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23) -> (B_dData_dList.C_List__x58__x58_ (dtb__14, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DRecord (dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> (B_dData_dList.C_List__x58__x58_ (dtb__24, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DClass (dtb__31, dtb__32, dtb__33, dtb__34, dtb__35) -> (B_dData_dList.C_List__x58__x58_ (dtb__31, (v_splitDeclNames dtb__1)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__36, dtb__37, dtb__38) -> (v_splitDeclNames dtb__1)
  | Frontend_dAst.C_Decl_DInstance (dtb__39, dtb__40, dtb__41, dtb__42) -> (v_splitDeclNames dtb__1)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitDataNames = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__43 with
  | Frontend_dAst.C_Decl_DData (dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53, dtb__54) -> (B_dData_dList.C_List__x58__x58_ (dtb__45, (v_splitDataNames dtb__44)))
  | Frontend_dAst.C_Decl_DRecord (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59, dtb__60, dtb__61) -> (B_dData_dList.C_List__x58__x58_ (dtb__55, (v_splitDataNames dtb__44)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__62, dtb__63, dtb__64) -> (v_splitDataNames dtb__44)
  | Frontend_dAst.C_Decl_DExtern (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_splitDataNames dtb__44)
  | Frontend_dAst.C_Decl_DSig (dtb__69, dtb__70, dtb__71, dtb__72) -> (v_splitDataNames dtb__44)
  | Frontend_dAst.C_Decl_DFun (dtb__73, dtb__74, dtb__75, dtb__76) -> (v_splitDataNames dtb__44)
  | Frontend_dAst.C_Decl_DClass (dtb__77, dtb__78, dtb__79, dtb__80, dtb__81) -> (v_splitDataNames dtb__44)
  | Frontend_dAst.C_Decl_DInstance (dtb__82, dtb__83, dtb__84, dtb__85) -> (v_splitDataNames dtb__44)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Driver/Owner.vuna"
let v_headClassName = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__86, dtb__87) -> (B_dData_dMaybe.C_Maybe_Just (dtb__86))
  | Frontend_dAst.C_Expr_EApp (dtb__88, dtb__89, dtb__90) -> (match dtb__88 with
  | Frontend_dAst.C_Expr_EVar (dtb__91, dtb__92) -> (B_dData_dMaybe.C_Maybe_Just (dtb__91))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 93 "Vuna/Compiler/Driver/Owner.vuna"
let v_hasFieldRecordTypeExpr = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan)))
  | _ -> (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (mc0, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), ((B_dData_dList.v_map (fun (p : string) -> (Frontend_dAst.C_Expr_EVar (p, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))))) mc1), (Frontend_dAst.v_detachedNodeRef v_splitNoSpan)))
))

# 101 "Vuna/Compiler/Driver/Owner.vuna"
let v_hasFieldOwnerOf = (fun (owner : string) (dname : string) (params : string B_dData_dList.t_List) (f : Frontend_dAst.t_Field) -> (let fname = (Frontend_dAst.v_fieldName f) in (let fty = (Frontend_dAst.v_fieldType f) in (let label = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_hasFieldLabelName, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (fname, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))) in (let head = (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_hasFieldClassName, (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))), (B_dData_dList.C_List__x58__x58_ (label, (B_dData_dList.C_List__x58__x58_ (((v_hasFieldRecordTypeExpr dname) params), (B_dData_dList.C_List__x58__x58_ (fty, B_dData_dList.C_List_Nil)))))), (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Elab_dInstName.v_instanceSymbol Base_dIntrinsics.v_hasFieldClassName) head); B_dData_dTuple.f_Tuple2_t2_u1 = owner })))))

# 118 "Vuna/Compiler/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitHasFieldOwners = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : Frontend_dAst.t_Field B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (B_dData_dList.C_List__x58__x58_ (((((v_hasFieldOwnerOf mc0) mc1) mc2) dtb__93), ((((v_splitHasFieldOwners mc0) mc1) mc2) dtb__94)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Compiler/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_splitDerivedOwners = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Elab_dInstName.v_instanceSymbol dtb__95) ((((Elab_dDerive.v_instHead dtb__95) mc1) mc2) (Frontend_dAst.v_detachedNodeRef v_splitNoSpan))); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, ((((v_splitDerivedOwners mc0) mc1) mc2) dtb__96)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitInstanceOwnerOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl) -> (match mc1 with
  | Frontend_dAst.C_Decl_DRecord (dtb__97, dtb__98, dtb__99, dtb__100, dtb__101, dtb__102, dtb__103) -> ((B_dData_dList.v_append ((((v_splitDerivedOwners mc0) dtb__97) dtb__98) dtb__100)) ((((v_splitHasFieldOwners mc0) dtb__97) dtb__98) dtb__99))
  | Frontend_dAst.C_Decl_DData (dtb__104, dtb__105, dtb__106, dtb__107, dtb__108, dtb__109, dtb__110, dtb__111, dtb__112, dtb__113) -> ((((v_splitDerivedOwners mc0) dtb__104) dtb__105) dtb__108)
  | Frontend_dAst.C_Decl_DInstance (dtb__114, dtb__115, dtb__116, dtb__117) -> (match (v_headClassName dtb__115) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((Elab_dInstName.v_instanceSymbol dtb__118) dtb__115); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, B_dData_dList.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dList.C_List_Nil
))

# 131 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitClassDefOwnerOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl) -> (match mc1 with
  | Frontend_dAst.C_Decl_DClass (dtb__119, dtb__120, dtb__121, dtb__122, dtb__123) -> ((B_dData_dList.v_map (fun (m : Frontend_dAst.t_ClassMethod) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_classMethodName m); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 })) dtb__122)
  | _ -> B_dData_dList.C_List_Nil
))

# 136 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitClassDataOwnerOf = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl) -> (match mc1 with
  | Frontend_dAst.C_Decl_DClass (dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ("Dict_" ^ dtb__124); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }, B_dData_dList.C_List_Nil))
  | _ -> B_dData_dList.C_List_Nil
))

# 140 "Vuna/Compiler/Driver/Owner.vuna"
let rec v_splitInstanceOwnersGo = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__129, dtb__130) -> ((B_dData_dList.v_append ((v_splitInstanceOwnerOf mc0) dtb__129)) ((v_splitInstanceOwnersGo mc0) dtb__130))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitOwnerEntriesOf = (fun (owner : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = owner })) (v_splitDeclNames decls))) ((B_dData_dList.v_append ((v_splitInstanceOwnersGo owner) decls)) ((B_dData_dList.v_concatMap (v_splitClassDefOwnerOf owner)) decls))))

# 151 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitDataOwnerEntriesOf = (fun (owner : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = owner })) (v_splitDataNames decls))) ((B_dData_dList.v_concatMap (v_splitClassDataOwnerOf owner)) decls)))

# 167 "Vuna/Compiler/Driver/Owner.vuna"
let v_unitOwnersOfDecls = (fun (name : string) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> { f_UnitOwners_unitOwnerName = name; f_UnitOwners_unitOwnerDeclNames = (v_splitDeclNames decls); f_UnitOwners_unitOwnerDefs = ((v_splitOwnerEntriesOf name) decls); f_UnitOwners_unitOwnerDatas = ((v_splitDataOwnerEntriesOf name) decls) })

# 178 "Vuna/Compiler/Driver/Owner.vuna"
let v_unitOwnersOfCached = (fun (name : string) (cp : Driver_dCache.t_CachedProgram) -> (let defNames = ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) (Driver_dCache.v_cachedDefs cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtInstSym) (Driver_dCache.v_cachedInsts cp))) ((B_dData_dList.v_append ((B_dData_dList.v_map Elab_dTypes.v_dtClassName) (Driver_dCache.v_cachedClasses cp))) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) (Driver_dCache.v_cachedGlobals cp))))) in (let dataNames = ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) (Driver_dCache.v_cachedDatas cp)) in { f_UnitOwners_unitOwnerName = name; f_UnitOwners_unitOwnerDeclNames = B_dData_dList.C_List_Nil; f_UnitOwners_unitOwnerDefs = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = name })) defNames); f_UnitOwners_unitOwnerDatas = ((B_dData_dList.v_map (fun (n : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Obj.magic n); B_dData_dTuple.f_Tuple2_t2_u1 = name })) dataNames) })))

# 193 "Vuna/Compiler/Driver/Owner.vuna"
let[@tail_mod_cons] rec v_terminationContext = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__131, dtb__132) -> (match dtb__131 with
  | Frontend_dAst.C_Decl_DFun (dtb__133, dtb__134, dtb__135, dtb__136) -> (match (Elab_dTermination_dMeasure.v_projectionOfDef { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__133; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_map (fun (x : Frontend_dAst.t_Pat) -> (Obj.magic x))) dtb__134); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__135 }, B_dData_dList.C_List_Nil)) }) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> (B_dData_dList.C_List__x58__x58_ (dtb__131, (v_terminationContext dtb__132)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_terminationContext dtb__132)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (dtb__131, (v_terminationContext dtb__132)))
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Driver/Owner.vuna"
let v_moduleTerminationContext = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((Base_dCommon.v_bind (Elab_dDerive.v_expandDerivings decls)) (fun (ds : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((v_terminationContext ds))))))

# 236 "Vuna/Compiler/Driver/Owner.vuna"
let v_lookupModuleOf = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> ((B_dData_dList.v_lookupPair name) pairs))

# 239 "Vuna/Compiler/Driver/Owner.vuna"
let v_knownModuleOrErr = (fun (knownModules : string B_dData_dList.t_List) (what : string) (name : string) -> (let prefix = (v_modulePrefixOfName name) in (if ((B_dData_dList.v_memName prefix) knownModules) then (Base_dDiagnostic.C_Check_OkC (prefix)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["DT split: `"; what; "` "; name; " has module prefix `"; prefix; "` but no such module"])))))

# 248 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitDataOwnerOf = (fun (meta : t_SplitMeta) (d : Elab_dTypes.t_DtData) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDataName d)) (meta).f_SplitMeta_smDataOwnerT) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (Base_dDiagnostic.C_Check_OkC (dtb__138))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot (Elab_dTypes.v_dtDataName d)) then (((v_knownModuleOrErr (meta).f_SplitMeta_smKnownModules) "data") (Elab_dTypes.v_dtDataName d)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["DT split: cannot determine module for data `"; (Elab_dTypes.v_dtDataName d); "`"])))
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Driver/Owner.vuna"
let v_isSyntheticInternalName = (fun (name : string) -> (if (name = Base_dIntrinsics.v_mainShowDefName) then true else (Frontend_dReserved.v_isInternalSyntaxName name)))

# 264 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitDefOwnerOf = (fun (meta : t_SplitMeta) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (meta).f_SplitMeta_smDefOwnerT) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__139) -> (Base_dDiagnostic.C_Check_OkC (dtb__139))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then (((v_knownModuleOrErr (meta).f_SplitMeta_smKnownModules) "definition") name) else (if (v_isSyntheticInternalName name) then (Base_dDiagnostic.C_Check_OkC (v_entryOwner)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["DT split: cannot determine module for definition `"; name; "`"]))))
  | _ -> failwith "DT: impossible branch"
))

# 276 "Vuna/Compiler/Driver/Owner.vuna"
let rec v_nameOwnerPairsOfDefs = (fun (mc0 : t_SplitMeta) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__140, dtb__141) -> ((Base_dCommon.v_bind ((v_splitDefOwnerOf mc0) (Elab_dTypes.v_dtDefName dtb__140))) (fun (o : string) -> ((Base_dCommon.v_bind ((v_nameOwnerPairsOfDefs mc0) dtb__141)) (fun (ps : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__140); B_dData_dTuple.f_Tuple2_t2_u1 = o }, ps))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Driver/Owner.vuna"
let rec v_nameOwnerPairsOfDatas = (fun (mc0 : t_SplitMeta) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__142, dtb__143) -> ((Base_dCommon.v_bind ((v_splitDataOwnerOf mc0) dtb__142)) (fun (o : string) -> ((Base_dCommon.v_bind ((v_nameOwnerPairsOfDatas mc0) dtb__143)) (fun (ps : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDataName dtb__142); B_dData_dTuple.f_Tuple2_t2_u1 = o }, ps))))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Driver/Owner.vuna"
let v_unitOwnerName = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__144; f_UnitOwners_unitOwnerDeclNames = dtb__145; f_UnitOwners_unitOwnerDefs = dtb__146; f_UnitOwners_unitOwnerDatas = dtb__147 } -> dtb__144
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Driver/Owner.vuna"
let v_unitOwnerDeclNames = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__148; f_UnitOwners_unitOwnerDeclNames = dtb__149; f_UnitOwners_unitOwnerDefs = dtb__150; f_UnitOwners_unitOwnerDatas = dtb__151 } -> dtb__149
  | _ -> failwith "DT: impossible branch"
))

# 162 "Vuna/Compiler/Driver/Owner.vuna"
let v_unitOwnerDefs = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__152; f_UnitOwners_unitOwnerDeclNames = dtb__153; f_UnitOwners_unitOwnerDefs = dtb__154; f_UnitOwners_unitOwnerDatas = dtb__155 } -> dtb__154
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Driver/Owner.vuna"
let v_unitOwnerDatas = (fun (p : t_UnitOwners) -> (match p with
  | { f_UnitOwners_unitOwnerName = dtb__156; f_UnitOwners_unitOwnerDeclNames = dtb__157; f_UnitOwners_unitOwnerDefs = dtb__158; f_UnitOwners_unitOwnerDatas = dtb__159 } -> dtb__159
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Driver/Owner.vuna"
let v_splitMetaOf = (fun (units : t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let knownModules = ((B_dData_dList.v_map (fun (u : t_UnitOwners) -> (v_unitOwnerName u))) units) in (let defOwners = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (u : t_UnitOwners) -> (v_unitOwnerDefs u))) units)) ((v_splitOwnerEntriesOf v_entryOwner) entryDecls)) in (let dataOwners = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap (fun (u : t_UnitOwners) -> (v_unitOwnerDatas u))) units)) ((v_splitDataOwnerEntriesOf v_entryOwner) entryDecls)) in { f_SplitMeta_smDefOwners = defOwners; f_SplitMeta_smDataOwners = dataOwners; f_SplitMeta_smKnownModules = knownModules; f_SplitMeta_smDefOwnerT = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) defOwners); f_SplitMeta_smDataOwnerT = (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dataOwners) }))))

# 209 "Vuna/Compiler/Driver/Owner.vuna"
let v_smDefOwners = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__160; f_SplitMeta_smDataOwners = dtb__161; f_SplitMeta_smKnownModules = dtb__162; f_SplitMeta_smDefOwnerT = dtb__163; f_SplitMeta_smDataOwnerT = dtb__164 } -> dtb__160
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Driver/Owner.vuna"
let v_smDataOwners = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__165; f_SplitMeta_smDataOwners = dtb__166; f_SplitMeta_smKnownModules = dtb__167; f_SplitMeta_smDefOwnerT = dtb__168; f_SplitMeta_smDataOwnerT = dtb__169 } -> dtb__166
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Driver/Owner.vuna"
let v_smKnownModules = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__170; f_SplitMeta_smDataOwners = dtb__171; f_SplitMeta_smKnownModules = dtb__172; f_SplitMeta_smDefOwnerT = dtb__173; f_SplitMeta_smDataOwnerT = dtb__174 } -> dtb__172
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Driver/Owner.vuna"
let v_smDefOwnerT = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__175; f_SplitMeta_smDataOwners = dtb__176; f_SplitMeta_smKnownModules = dtb__177; f_SplitMeta_smDefOwnerT = dtb__178; f_SplitMeta_smDataOwnerT = dtb__179 } -> dtb__178
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Driver/Owner.vuna"
let v_smDataOwnerT = (fun (p : t_SplitMeta) -> (match p with
  | { f_SplitMeta_smDefOwners = dtb__180; f_SplitMeta_smDataOwners = dtb__181; f_SplitMeta_smKnownModules = dtb__182; f_SplitMeta_smDefOwnerT = dtb__183; f_SplitMeta_smDataOwnerT = dtb__184 } -> dtb__184
  | _ -> failwith "DT: impossible branch"
))
