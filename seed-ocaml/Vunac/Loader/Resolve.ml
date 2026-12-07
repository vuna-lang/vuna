open Vuna_runtime
# 44 "Vunac/Loader/Resolve.vuna"
let v_resolveFuelBound = 1073741824

# 48 "Vunac/Loader/Resolve.vuna"
let v_builtinArity = (fun (name : string) -> (match (Base_dIntrinsics.v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (if (Base_dIntrinsics.v_intrinsicVisible dtb__0) then (B_dData_dMaybe.C_Maybe_Just ((Base_dIntrinsics.v_intrinsicArity dtb__0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vunac/Loader/Resolve.vuna"
let v_isTypeFormName = (fun (name : string) -> ((B_dData_dList.v_memName name) Frontend_dName.v_typeFormNameTypes))

# 62 "Vunac/Loader/Resolve.vuna"
let v_isUniverseName = (fun (name : string) -> (name = "Type"))

# 69 "Vunac/Loader/Resolve.vuna"
let v_listCtorShortNames = (Core.C_List__x58__x58_ ("Nil", (Core.C_List__x58__x58_ ("Cons", (Core.C_List__x58__x58_ ("::", Core.C_List_Nil))))))

# 72 "Vunac/Loader/Resolve.vuna"
let v_isListCtorShortName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_listCtorShortNames))

# 75 "Vunac/Loader/Resolve.vuna"
let v_isBuiltinName = (fun (name : string) -> (match (v_builtinArity name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vunac/Loader/Resolve.vuna"
let v_isDtBuiltinName = (fun (name : string) -> ((B_dData_dList.v_memName name) Frontend_dName.v_dtBuiltinNames))

# 95 "Vunac/Loader/Resolve.vuna"
let v_classImportHint = (fun (mc0 : string) -> (if (mc0 = "Show") then " (class Show is not in scope; add `import Base.Class.Show`)" else (if (mc0 = "Eq") then " (class Eq is not in scope; add `import Base.Class.Eq`)" else (if (mc0 = "Ord") then " (class Ord is not in scope; add `import Base.Class.Ord`)" else (if (mc0 = "show") then " (class method show; add `import Base.Class.Show`)" else (if (mc0 = "eq") then " (class method eq; add `import Base.Class.Eq`)" else (if (mc0 = "neq") then " (class method neq; add `import Base.Class.Eq`)" else (if (mc0 = "lt") then " (class method lt; add `import Base.Class.Ord`)" else (if (mc0 = "le") then " (class method le; add `import Base.Class.Ord`)" else (if (mc0 = "gt") then " (class method gt; add `import Base.Class.Ord`)" else (if (mc0 = "ge") then " (class method ge; add `import Base.Class.Ord`)" else "")))))))))))

# 117 "Vunac/Loader/Resolve.vuna"
let v_declValueNames = (fun (d : Frontend_dAst.t_Decl) -> (match d with
  | Frontend_dAst.C_Decl_DFun (dtb__2, dtb__3, dtb__4, dtb__5) -> (Core.C_List__x58__x58_ (dtb__2, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__6, dtb__7, dtb__8, dtb__9) -> (Core.C_List__x58__x58_ (dtb__6, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__10, dtb__11, dtb__12) -> (Core.C_List__x58__x58_ (dtb__10, Core.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__13, dtb__14, dtb__15, dtb__16) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__17, dtb__18, dtb__19, dtb__20, dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__27, dtb__28, dtb__29, dtb__30, dtb__31, dtb__32, dtb__33) -> Core.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vunac/Loader/Resolve.vuna"
let v_valueNamesOf = (fun (decls : Frontend_dAst.t_Decl Core.t_List) -> ((B_dData_dList.v_concatMap v_declValueNames) decls))

# 139 "Vunac/Loader/Resolve.vuna"
let rec v_ctorCandsOf = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__39, dtb__40) -> (match dtb__39 with
  | Frontend_dAst.C_Decl_DData (dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_ctorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [dtb__41; "."; (Frontend_dAst.v_ctorName c)]) })) dtb__44)) (v_ctorCandsOf dtb__40))
  | Frontend_dAst.C_Decl_DRecord (dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56, dtb__57) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__51; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__51 }, (v_ctorCandsOf dtb__40)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__58, dtb__59, dtb__60) -> (v_ctorCandsOf dtb__40)
  | Frontend_dAst.C_Decl_DSig (dtb__61, dtb__62, dtb__63, dtb__64) -> (v_ctorCandsOf dtb__40)
  | Frontend_dAst.C_Decl_DFun (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_ctorCandsOf dtb__40)
  | Frontend_dAst.C_Decl_DClass (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73) -> (v_ctorCandsOf dtb__40)
  | Frontend_dAst.C_Decl_DInstance (dtb__74, dtb__75, dtb__76, dtb__77) -> (v_ctorCandsOf dtb__40)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 165 "Vunac/Loader/Resolve.vuna"
let v_namespacesOfWithTbl = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> (let vals = (v_valueNamesOf decls) in (let cts = (Frontend_dAst.v_ctorsOf decls) in (let tys = (Frontend_dAst.v_typeNamesOf decls) in (let cands = (v_ctorCandsOf decls) in (let openNames = (Loader_dModules.v_openModuleNames imports) in { Loader_dModules.f_Namespaces_nsValues = vals; Loader_dModules.f_Namespaces_nsCtors = cts; Loader_dModules.f_Namespaces_nsTypes = tys; Loader_dModules.f_Namespaces_nsValueSet = (B_dContainer_dHashMap.v_ofNames vals); Loader_dModules.f_Namespaces_nsCtorSet = (B_dContainer_dHashMap.v_ofNames cts); Loader_dModules.f_Namespaces_nsTypeSet = (B_dContainer_dHashMap.v_ofNames tys); Loader_dModules.f_Namespaces_nsCtorCands = cands; Loader_dModules.f_Namespaces_nsModuleTbl = tbl; Loader_dModules.f_Namespaces_nsOpenNames = openNames; Loader_dModules.f_Namespaces_nsOpenIdx = ((Loader_dModules.v_openIndicesOf tbl) openNames); Loader_dModules.f_Namespaces_nsRelease = release; Loader_dModules.f_Namespaces_nsPackage = ""; Loader_dModules.f_Namespaces_nsEntryModule = "" }))))))

# 159 "Vunac/Loader/Resolve.vuna"
let v_namespacesOfWith = (fun (release : bool) (modules : Loader_dModules.t_Module Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) (imports : Frontend_dAst.t_Import Core.t_List) -> ((((v_namespacesOfWithTbl release) (Loader_dModules.v_moduleTblOf modules)) decls) imports))

# 191 "Vunac/Loader/Resolve.vuna"
let v_localCtorTargets = (fun (prefix : string) (ns : Loader_dModules.t_Namespaces) (name : string) -> ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_mangle prefix) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) = name))) (ns).Loader_dModules.f_Namespaces_nsCtorCands)))

# 200 "Vunac/Loader/Resolve.vuna"
let v_pairExportTarget = (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target)

# 204 "Vunac/Loader/Resolve.vuna"
let v_pairIsDataCtor = (fun (modules : Loader_dModules.t_Module Core.t_List) (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_isDataOrRecordCtorTarget modules) (v_pairExportTarget p)))

# 208 "Vunac/Loader/Resolve.vuna"
let v_importedCtorTargets = (fun (modules : Loader_dModules.t_Module Core.t_List) (openIdx : (string, (string, Loader_dModules.t_ExportEntry Core.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) (name : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx openIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) ((B_dData_dList.v_filter (v_pairIsDataCtor modules)) pairs))))))))

# 227 "Vunac/Loader/Resolve.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> true
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vunac/Loader/Resolve.vuna"
let v_ctorCandidates = (fun (modules : Loader_dModules.t_Module Core.t_List) (prefix : string) (ns : Loader_dModules.t_Namespaces) (_uimports : Frontend_dAst.t_Import Core.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_importedCtorTargets modules) (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (imp : string Core.t_List) -> (let local = (((v_localCtorTargets prefix) ns) name) in (if (if (v_notEmptyList local) then (Core.v_not (v_isListCtorShortName name)) else false) then (Base_dDiagnostic.C_Check_OkC (local)) else (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_nubNames ((B_dData_dList.v_append local) imp)))))))))

# 271 "Vunac/Loader/Resolve.vuna"
let v_realModuleName = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((Loader_dModules.v_resolveModuleNameIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> dtb__80
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 304 "Vunac/Loader/Resolve.vuna"
let v_pathKey = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__81; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__82 } -> (String.concat "" [dtb__81; "|"; (Base_dLoc.v_joinDots dtb__82)])
  | _ -> failwith "DT: impossible branch"
))

# 307 "Vunac/Loader/Resolve.vuna"
let rec v_memPathKey = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (if ((v_pathKey dtb__83) = mc0) then true else ((v_memPathKey mc0) dtb__84))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vunac/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_uniqPathResults = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (if ((v_memPathKey (v_pathKey dtb__85)) dtb__86) then (v_uniqPathResults dtb__86) else (Core.C_List__x58__x58_ (dtb__85, (v_uniqPathResults dtb__86))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 311 "Vunac/Loader/Resolve.vuna"
let rec v_commaJoin = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__87, dtb__88) -> (match dtb__88 with
  | Core.C_List_Nil -> dtb__87
  | _ -> (String.concat "" [dtb__87; ", "; (v_commaJoin dtb__88)])
)
  | Core.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 316 "Vunac/Loader/Resolve.vuna"
let v_lastSegmentOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 320 "Vunac/Loader/Resolve.vuna"
let rec v_memberLabel = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> (match dtb__92 with
  | Core.C_List__x58__x58_ (dtb__93, dtb__94) -> dtb__93
  | Core.C_List_Nil -> ((v_memberLabel mc0) dtb__90)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vunac/Loader/Resolve.vuna"
let v_firstModuleOf = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__97; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__98 } -> dtb__97
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vunac/Loader/Resolve.vuna"
let rec v_entryHits = (fun (mc0 : (Loader_dModules.t_ExportEntry Core.t_List) -> (string) -> Loader_dModules.t_ExportEntry Core.t_List) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : string) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__99, dtb__100) -> (match dtb__99 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__102 } -> (let nd_uscrut11 = dtb__102 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__104 with
  | Core.C_List_Nil -> (if (dtb__103 = mc3) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc1) dtb__101)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (match ((mc0 es) mc3) with
  | Core.C_List_Nil -> ((((v_entryHits mc0) mc1) dtb__100) mc3)
  | dtb__105 -> ((Base_dCheck.v_bind ((((v_entryHits mc0) mc1) dtb__100) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__101; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__105)) hits)))))
))) else ((((v_entryHits mc0) mc1) dtb__100) mc3))
  | _ -> ((((v_entryHits mc0) mc1) dtb__100) mc3)
)
  | _ -> ((((v_entryHits mc0) mc1) dtb__100) mc3)
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vunac/Loader/Resolve.vuna"
let v_pickValueEntries = (fun (es : Loader_dModules.t_ExportEntry Core.t_List) (base : string) -> (match ((Loader_dModules.v_findExportValues es) base) with
  | Core.C_List_Nil -> ((Loader_dModules.v_findExportTypes es) base)
  | dtb__106 -> dtb__106
))

# 354 "Vunac/Loader/Resolve.vuna"
let v_pickTypeEntries = (fun (es : Loader_dModules.t_ExportEntry Core.t_List) (base : string) -> (match ((Loader_dModules.v_findExportTypes es) base) with
  | Core.C_List_Nil -> ((Loader_dModules.v_findExportValues es) base)
  | dtb__107 -> dtb__107
))

# 399 "Vunac/Loader/Resolve.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__108, dtb__109) -> (if ((Frontend_dAst.v_ctorName dtb__108) = mc0) then true else ((v_anyCtorNamed mc0) dtb__109))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 378 "Vunac/Loader/Resolve.vuna"
let rec v_ctorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Decl Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | Frontend_dAst.C_Decl_DData (dtb__112, dtb__113, dtb__114, dtb__115, dtb__116, dtb__117, dtb__118, dtb__119, dtb__120, dtb__121) -> (if (((Loader_dModules.v_mangle mc0) dtb__112) = mc1) then (if ((v_anyCtorNamed mc2) dtb__115) then (B_dData_dMaybe.C_Maybe_Just ((((Loader_dModules.v_ctorCanonical mc0) dtb__112) mc2))) else B_dData_dMaybe.C_Maybe_Nothing) else ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111))
  | Frontend_dAst.C_Decl_DRecord (dtb__122, dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128) -> (if (if (((Loader_dModules.v_mangle mc0) dtb__122) = mc1) then (dtb__122 = mc2) else false) then (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle mc0) dtb__122))) else ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111))
  | Frontend_dAst.C_Decl_DAxiom (dtb__129, dtb__130, dtb__131) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111)
  | Frontend_dAst.C_Decl_DSig (dtb__132, dtb__133, dtb__134, dtb__135) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111)
  | Frontend_dAst.C_Decl_DFun (dtb__136, dtb__137, dtb__138, dtb__139) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111)
  | Frontend_dAst.C_Decl_DClass (dtb__140, dtb__141, dtb__142, dtb__143, dtb__144) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111)
  | Frontend_dAst.C_Decl_DInstance (dtb__145, dtb__146, dtb__147, dtb__148) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__111)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vunac/Loader/Resolve.vuna"
let rec v_findFamilyCtorInModules = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (match ((((v_ctorTargetInDecls (Loader_dModules.v_moduleNameOf dtb__149)) mc1) mc2) (Loader_dModules.v_moduleDeclsOf dtb__149)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__151) -> (B_dData_dMaybe.C_Maybe_Just (dtb__151))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findFamilyCtorInModules dtb__150) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 412 "Vunac/Loader/Resolve.vuna"
let v_ctorRelFamily = (fun (prefix : string) (rel : string) -> ((Loader_dModules.v_mangle prefix) (Base_dLoc.v_prefixOfName rel)))

# 416 "Vunac/Loader/Resolve.vuna"
let v_ctorTargetInFamily = (fun (modules : Loader_dModules.t_Module Core.t_List) (prefix : string) (ns : Loader_dModules.t_Namespaces) (famTarget : string) (base : string) -> (let nd_uscrut5 = ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) = base) then (((v_ctorRelFamily prefix) (B_dData_dTuple_dOps.v_secondOf p)) = famTarget) else false))) (ns).Loader_dModules.f_Namespaces_nsCtorCands) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__152 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__154; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__155 } -> (match dtb__153 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle prefix) dtb__155)))
  | _ -> (((v_findFamilyCtorInModules modules) famTarget) base)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_findFamilyCtorInModules modules) famTarget) base)
)))

# 478 "Vunac/Loader/Resolve.vuna"
let v_exportTarget = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 496 "Vunac/Loader/Resolve.vuna"
let rec v_allEq = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (if (mc0 = dtb__156) then ((v_allEq mc0) dtb__157) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vunac/Loader/Resolve.vuna"
let v_allSameTarget = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> ((v_allEq dtb__158) dtb__159)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 482 "Vunac/Loader/Resolve.vuna"
let v_uniqueCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : Loader_dModules.t_ExportEntry Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (v_allSameTarget ((B_dData_dList.v_map v_exportTarget) (Core.C_List__x58__x58_ (dtb__160, dtb__161)))) then (Base_dDiagnostic.C_Check_OkC ((v_exportTarget dtb__160))) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc1, (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_exportTarget) (Core.C_List__x58__x58_ (dtb__160, dtb__161))))))))))
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (mc1))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vunac/Loader/Resolve.vuna"
let rec v_ctorEntryHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__162 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__165 } -> (let nd_uscrut10 = dtb__165 in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__166, dtb__167) -> (match dtb__167 with
  | Core.C_List_Nil -> (if (dtb__166 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__164)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (match ((Loader_dModules.v_findExportCtors es) dtb__166) with
  | Core.C_List_Nil -> (((v_ctorEntryHits mc0) dtb__163) mc2)
  | dtb__168 -> ((Base_dCheck.v_bind (((v_ctorEntryHits mc0) dtb__163) mc2)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__168)) hits)))))
))) else (((v_ctorEntryHits mc0) dtb__163) mc2))
  | _ -> (((v_ctorEntryHits mc0) dtb__163) mc2)
)
  | _ -> (((v_ctorEntryHits mc0) dtb__163) mc2)
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 519 "Vunac/Loader/Resolve.vuna"
let v_ctorFamilyEntryOf = (fun (base : string) (parent : string) (x : Loader_dModules.t_ExportEntry) -> (if (if ((x).Loader_dModules.f_ExportEntry_kind = "ctor") then ((x).Loader_dModules.f_ExportEntry_public = base) else false) then ((x).Loader_dModules.f_ExportEntry_parent = parent) else false))

# 522 "Vunac/Loader/Resolve.vuna"
let rec v_ctorFamilyHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) (mc3 : string) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__169, dtb__170) -> (match dtb__169 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__172 } -> (let nd_uscrut11 = dtb__172 in (match nd_uscrut11 with
  | Core.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__174 with
  | Core.C_List__x58__x58_ (dtb__175, dtb__176) -> (match dtb__176 with
  | Core.C_List_Nil -> (if (if (dtb__173 = mc2) then (dtb__175 = mc3) else false) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__171)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (match ((Loader_dModules.v_findExportType es) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> (match ((B_dData_dList.v_filter ((v_ctorFamilyEntryOf mc3) (dtb__177).Loader_dModules.f_ExportEntry_target)) es) with
  | Core.C_List__x58__x58_ (dtb__178, dtb__179) -> ((Base_dCheck.v_bind ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = { Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = mc3; Loader_dModules.f_ExportEntry_target = (dtb__178).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (dtb__177).Loader_dModules.f_ExportEntry_target } }, hits))))))
  | Core.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_moduleDeclsIn mc0) dtb__171)) (fun (ds : Frontend_dAst.t_Decl Core.t_List) -> (match ((((v_ctorTargetInDecls dtb__171) (dtb__177).Loader_dModules.f_ExportEntry_target) mc3) ds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> ((Base_dCheck.v_bind ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = { Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = mc3; Loader_dModules.f_ExportEntry_target = dtb__180; Loader_dModules.f_ExportEntry_parent = (dtb__177).Loader_dModules.f_ExportEntry_target } }, hits))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
))) else ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3))
  | _ -> ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)
)
  | _ -> ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)
)
  | _ -> ((((v_ctorFamilyHits mc0) dtb__170) mc2) mc3)
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vunac/Loader/Resolve.vuna"
let v_selectorRecordTarget = (fun (prefix : string) (ns : Loader_dModules.t_Namespaces) (head : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) head) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle prefix) head))) else (match ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) head) with
  | Base_dDiagnostic.C_Check_OkC (dtb__181) -> (let nd_uscrut5 = (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) dtb__181)) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__182, dtb__183) -> (match dtb__183 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__182))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dDiagnostic.C_Check_ErrC (dtb__184) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 624 "Vunac/Loader/Resolve.vuna"
let rec v_foldFieldChain = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string Core.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__185, dtb__186) -> (((v_foldFieldChain (Frontend_dAst.C_Expr_EField (mc0, dtb__185, mc2))) dtb__186) mc2)
  | Core.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vunac/Loader/Resolve.vuna"
let v_dottedFieldSelector = (fun (mc0 : string) (mc1 : Loader_dModules.t_Namespaces) (mc2 : string) (mc3 : string Core.t_List) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__187, dtb__188) -> (match (((v_selectorRecordTarget mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (B_dData_dMaybe.C_Maybe_Just ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsFieldSel (dtb__189, dtb__187))), mc4))) dtb__188) mc4)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vunac/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_takeSegs = (fun (mc0 : int) mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__190, dtb__191) -> (if (mc0 <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ (dtb__190, ((v_takeSegs (mc0 - 1)) dtb__191))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 254 "Vunac/Loader/Resolve.vuna"
let rec v_longestNamespaceEntryGo = (fun (es : Loader_dModules.t_ExportEntry Core.t_List) (segs : string Core.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Loader_dModules.v_findExportModule es) (Base_dLoc.v_joinDots ((v_takeSegs k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__192).Loader_dModules.f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestNamespaceEntryGo es) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 251 "Vunac/Loader/Resolve.vuna"
let v_longestNamespaceEntry = (fun (es : Loader_dModules.t_ExportEntry Core.t_List) (segs : string Core.t_List) -> (((v_longestNamespaceEntryGo es) segs) (B_dData_dList.v_length segs)))

# 632 "Vunac/Loader/Resolve.vuna"
let rec v_dropSegs = (fun (mc0 : int) mc1 -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__193, dtb__194) -> (if (mc0 <= 0) then (Core.C_List__x58__x58_ (dtb__193, dtb__194)) else ((v_dropSegs (mc0 - 1)) dtb__194))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vunac/Loader/Resolve.vuna"
let rec v_walkNamespacePathsFuel = (fun (fuel : int) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "namespace path") else (if (v_notEmptyList segs) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (let nd_uscrut5 = ((v_longestNamespaceEntry es) segs) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__195) -> (match dtb__195 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__196; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__197 } -> ((((v_walkNamespacePathsFuel (fuel - 1)) tbl) dtb__196) ((v_dropSegs dtb__197) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = segs }))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = segs })))))

# 233 "Vunac/Loader/Resolve.vuna"
let v_walkNamespacePaths = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string Core.t_List) -> ((((v_walkNamespacePathsFuel (1 + (B_dData_dList.v_length segs))) tbl) m) segs))

# 292 "Vunac/Loader/Resolve.vuna"
let rec v_walkNamespaceCandidates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string Core.t_List) (mc2 : string Core.t_List) (mc3 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__198, dtb__199) -> ((Base_dCheck.v_bind (((v_walkNamespacePaths mc0) dtb__198) mc2)) (fun (p : (string, string Core.t_List) B_dData_dTuple.t_Tuple2) -> ((((v_walkNamespaceCandidates mc0) dtb__199) mc2) (Core.C_List__x58__x58_ (p, mc3)))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vunac/Loader/Resolve.vuna"
let rec v_resolvePathPrefixesTry = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (imports : Frontend_dAst.t_Import Core.t_List) (segs : string Core.t_List) (n : int) -> (if (n < 1) then (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)) else (match ((Loader_dModules.v_qualifierCandidates imports) (Base_dLoc.v_joinDots ((v_takeSegs n) segs))) with
  | Core.C_List_Nil -> ((((v_resolvePathPrefixesTry tbl) imports) segs) (n - 1))
  | dtb__200 -> ((Base_dCheck.v_bind ((((v_walkNamespaceCandidates tbl) ((B_dData_dList.v_map (v_realModuleName tbl)) dtb__200)) ((v_dropSegs n) segs)) Core.C_List_Nil)) (fun (rs : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match (v_uniqPathResults rs) with
  | Core.C_List_Nil -> ((((v_resolvePathPrefixesTry tbl) imports) segs) (n - 1))
  | dtb__201 -> (Base_dDiagnostic.C_Check_OkC (dtb__201))
)))
)))

# 265 "Vunac/Loader/Resolve.vuna"
let v_resolvePathPrefixes = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (imports : Frontend_dAst.t_Import Core.t_List) (segs : string Core.t_List) -> ((((v_resolvePathPrefixesTry tbl) imports) segs) ((B_dData_dList.v_length segs) - 1)))

# 360 "Vunac/Loader/Resolve.vuna"
let v_resolveQualified = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (label : string) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ps with
  | Core.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((v_entryHits v_pickValueEntries) tbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match hits with
  | Core.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "value") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
))))

# 636 "Vunac/Loader/Resolve.vuna"
let rec v_pathEntryHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : string) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__202, dtb__203) -> (match dtb__202 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__204; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__205 } -> (let nd_uscrut10 = dtb__205 in (match nd_uscrut10 with
  | Core.C_List_Nil -> (((v_pathEntryHits mc0) dtb__203) mc2)
  | Core.C_List__x58__x58_ (dtb__206, dtb__207) -> (match dtb__207 with
  | Core.C_List_Nil -> (if (dtb__206 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__204)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (match ((v_pickValueEntries es) mc2) with
  | Core.C_List_Nil -> (((v_pathEntryHits mc0) dtb__203) mc2)
  | dtb__208 -> ((Base_dCheck.v_bind (((v_pathEntryHits mc0) dtb__203) mc2)) (fun (hits : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_exportTarget e); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })) dtb__208)) hits)))))
))) else (((v_pathEntryHits mc0) dtb__203) mc2))
  | _ -> (if (dtb__206 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__204)) (fun (es : Loader_dModules.t_ExportEntry Core.t_List) -> (match ((Loader_dModules.v_findExportValues es) mc2) with
  | Core.C_List_Nil -> (((v_pathEntryHits mc0) dtb__203) mc2)
  | dtb__209 -> ((Base_dCheck.v_bind (((v_pathEntryHits mc0) dtb__203) mc2)) (fun (hits : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_exportTarget e); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__207 })) dtb__209)) hits)))))
))) else (((v_pathEntryHits mc0) dtb__203) mc2))
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 662 "Vunac/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_uniqPathTargets = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__210, dtb__211) -> (if ((v_memPathKey (v_pathKey dtb__210)) dtb__211) then (v_uniqPathTargets dtb__211) else (Core.C_List__x58__x58_ (dtb__210, (v_uniqPathTargets dtb__211))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vunac/Loader/Resolve.vuna"
let rec v_allEmptyTails = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (match dtb__212 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__214; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__215 } -> (match dtb__215 with
  | Core.C_List_Nil -> (v_allEmptyTails dtb__213)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vunac/Loader/Resolve.vuna"
let v_isEmptyPaths = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__216, dtb__217) -> false
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 448 "Vunac/Loader/Resolve.vuna"
let v_resolveDottedTypeTargetOnly = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (label : string) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (v_isEmptyPaths ps) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (name))) name) else ((Base_dCheck.v_bind ((((v_entryHits v_pickTypeEntries) tbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match hits with
  | Core.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))))))

# 425 "Vunac/Loader/Resolve.vuna"
let v_resolveTypeTarget = (fun (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (match (Base_dIntrinsics.v_intrinsicTypeTarget name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__218) -> (Base_dDiagnostic.C_Check_OkC (dtb__218))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dIntrinsics.v_isIntrinsicTypeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isTypeFormName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (Base_dLoc.v_containsDot name) then ((((v_resolveDottedTypeTargetOnly (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) name) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownType (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))))
  | _ -> failwith "DT: impossible branch"
)))

# 464 "Vunac/Loader/Resolve.vuna"
let v_resolveFamilyQualifiedCtor = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (let famName = (Base_dLoc.v_prefixOfName name) in (let base = (Base_dLoc.v_lastSeg name) in ((Base_dCheck.v_bind (((((v_resolveTypeTarget label) prefix) ns) imports) famName)) (fun (famTarget : string) -> (match (((((v_ctorTargetInFamily modules) prefix) ns) famTarget) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__219) -> (Base_dDiagnostic.C_Check_OkC (dtb__219))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeHasNoConstructor (famName, base))) famName) base)
  | _ -> failwith "DT: impossible branch"
))))))

# 547 "Vunac/Loader/Resolve.vuna"
let v_resolveCtorDotted = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes (ns).Loader_dModules.f_Namespaces_nsModuleTbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (v_isEmptyPaths ps) then ((((((v_resolveFamilyQualifiedCtor modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind (((v_ctorEntryHits (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (v_notEmptyList hits) then (((v_uniqueCtorTarget label) ((v_memberLabel name) ps)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hits)) else ((Base_dCheck.v_bind ((((v_ctorFamilyHits (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps)) (v_lastSegmentOf name))) (fun (familyHits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match familyHits with
  | Core.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "constructor") (v_lastSegmentOf name)) familyHits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))))))))

# 667 "Vunac/Loader/Resolve.vuna"
let v_resolveQualifiedPath = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_ulabel : string) (imports : Frontend_dAst.t_Import Core.t_List) (segs : string Core.t_List) (n : int) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) ((v_takeSegs n) segs))) (fun (ps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (v_isEmptyPaths ps) then (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)) else ((Base_dCheck.v_bind (((v_pathEntryHits tbl) ps) ((v_memberLabel "") ps))) (fun (hits : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let nd_uscrut8 = (v_uniqPathTargets hits) in (match nd_uscrut8 with
  | Core.C_List__x58__x58_ (dtb__220, dtb__221) -> (match dtb__220 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__222; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__223 } -> (match dtb__223 with
  | Core.C_List_Nil -> (match dtb__221 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar (dtb__222, sp))))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (((v_memberLabel "") ps), (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8))))) ((v_memberLabel "") ps)) (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8)))
)
  | _ -> (match dtb__221 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__222, sp))) dtb__223) sp)))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (((v_memberLabel "") ps), (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8))))) ((v_memberLabel "") ps)) (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8)))
)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel "") ps), ((v_firstModuleOf "") ps)))) ((v_memberLabel "") ps)) ((v_firstModuleOf "") ps))
  | _ -> failwith "DT: impossible branch"
))))))))

# 751 "Vunac/Loader/Resolve.vuna"
let rec v_valuePairTargets = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__224, dtb__225) -> (match dtb__224 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__226; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__227 } -> (let isCtor = (if ((dtb__227).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((Loader_dModules.v_isDataOrRecordCtorTarget mc0) (dtb__227).Loader_dModules.f_ExportEntry_target)) in (if isCtor then ((v_valuePairTargets mc0) dtb__225) else (Core.C_List__x58__x58_ ((dtb__227).Loader_dModules.f_ExportEntry_target, ((v_valuePairTargets mc0) dtb__225)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 759 "Vunac/Loader/Resolve.vuna"
let v_pickValueOrOver = (fun (name : string) (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let nd_uscrut2 = (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)) in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__228, dtb__229) -> (match dtb__229 with
  | Core.C_List_Nil -> dtb__228
  | _ -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, nd_uscrut2)))
)
  | Core.C_List_Nil -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)))

# 767 "Vunac/Loader/Resolve.vuna"
let v_pickCtorOrOver = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__230, dtb__231) -> (match dtb__231 with
  | Core.C_List_Nil -> dtb__230
  | _ -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc0, mc1)))
)
  | Core.C_List_Nil -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc0, Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 775 "Vunac/Loader/Resolve.vuna"
let v_resolveCtor = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_macroRefTarget name))) else (if (Base_dLoc.v_containsDot name) then ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind (((((v_ctorCandidates modules) prefix) ns) imports) name)) (fun (cands : string Core.t_List) -> (match cands with
  | Core.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsCtorSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dIntrinsics.v_isIntrinsicName name) then (Base_dDiagnostic.C_Check_OkC (name)) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage ((Base_dLoc.v_suggest name) (ns).Loader_dModules.f_Namespaces_nsCtors))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)))))
)))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) cands)))
))))))

# 800 "Vunac/Loader/Resolve.vuna"
let v_checkBinder = (fun (_ulabel : string) (name : string) -> (if (Base_dLoc.v_containsDot name) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidVariableName (name))) name) else (Base_dDiagnostic.C_Check_OkC (name))))

# 804 "Vunac/Loader/Resolve.vuna"
let v_checkTopName = (fun (_ulabel : string) (name : string) -> (if (name = "_") then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTopLevelName ("_"))) "_") else (if (Base_dLoc.v_containsDot name) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTopLevelName (name))) name) else (Base_dDiagnostic.C_Check_OkC (name)))))

# 810 "Vunac/Loader/Resolve.vuna"
let v_resolveTopName = (fun (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))))))

# 817 "Vunac/Loader/Resolve.vuna"
let v_mangleEntryValue = (fun (entryModule : string) (prefix : string) (name : string) -> (if (if (if (entryModule <> "") then (prefix = entryModule) else false) then (name = "main") else false) then name else ((Loader_dModules.v_mangle prefix) name)))

# 821 "Vunac/Loader/Resolve.vuna"
let v_resolveTopValueName = (fun (ns : Loader_dModules.t_Namespaces) (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) name))))))

# 997 "Vunac/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_templateChunks = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_InterpPart Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__232, dtb__233) -> (match dtb__232 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__234) -> (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_interpMethodName, (Frontend_dAst.v_exprRef dtb__234))), (Core.C_List__x58__x58_ (dtb__234, Core.C_List_Nil)), (Frontend_dAst.v_exprRef dtb__234))), ((v_templateChunks mc0) dtb__233)))
  | Frontend_dAst.C_InterpPart_IPText (dtb__235) -> (if (dtb__235 = "") then ((v_templateChunks mc0) dtb__233) else (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__235, mc0)), ((v_templateChunks mc0) dtb__233))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1004 "Vunac/Loader/Resolve.vuna"
let rec v_concatLeft = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__236, dtb__237) -> (((v_concatLeft mc0) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc0)), (Core.C_List__x58__x58_ (mc1, (Core.C_List__x58__x58_ (dtb__236, Core.C_List_Nil)))), mc0))) dtb__237)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 991 "Vunac/Loader/Resolve.vuna"
let v_lowerTemplate = (fun (sp : Frontend_dAst.t_NodeRef) (parts : Frontend_dAst.t_InterpPart Core.t_List) -> (match ((v_templateChunks sp) parts) with
  | Core.C_List_Nil -> (Frontend_dAst.C_Expr_EStr ("", sp))
  | Core.C_List__x58__x58_ (dtb__238, dtb__239) -> (((v_concatLeft sp) dtb__238) dtb__239)
  | _ -> failwith "DT: impossible branch"
))

# 1012 "Vunac/Loader/Resolve.vuna"
let v_checkDebugConstruct = (fun (release : bool) (sp : Frontend_dAst.t_NodeRef) (name : string) (resolved : string) (scope : string Core.t_List) -> (if release then (if (Base_dIntrinsics.v_isDebugOnlyName resolved) then (if ((B_dData_dList.v_memName name) scope) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp)))) else (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dElab.C_TcError_DebugConstructInRelease (resolved))) resolved)) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp))))) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp))))))

# 1045 "Vunac/Loader/Resolve.vuna"
let v_modulePackageIn = (fun (ns : Loader_dModules.t_Namespaces) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsModuleTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (Loader_dModules.v_modulePackageOf dtb__240)
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1038 "Vunac/Loader/Resolve.vuna"
let v_unitPackage = (fun (ns : Loader_dModules.t_Namespaces) (unitName : string) -> (if (((v_modulePackageIn ns) unitName) = "") then (ns).Loader_dModules.f_Namespaces_nsPackage else (let pkg = ((v_modulePackageIn ns) unitName) in pkg)))

# 1054 "Vunac/Loader/Resolve.vuna"
let v_isParserSyntaxName = (fun (name : string) -> (match (Frontend_dReserved.v_classify name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__241) -> (Frontend_dReserved.v_isParserSurface dtb__241)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (name = Frontend_dReserved.v_handleOpBinderName) then true else (name = Frontend_dReserved.v_handleOpIndexBinderName))
  | _ -> failwith "DT: impossible branch"
))

# 1032 "Vunac/Loader/Resolve.vuna"
let v_isAllowedInternalName = (fun (ns : Loader_dModules.t_Namespaces) (unitName : string) (name : string) -> (if (Frontend_dName.v_allowsInternalNames ((v_unitPackage ns) unitName)) then true else (v_isParserSyntaxName name)))

# 834 "Vunac/Loader/Resolve.vuna"
let v_resolvePatAlg = (fun (_ufuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) -> { Frontend_dAstWalk.f_PatAlg_paVar = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((v_checkBinder label) name))) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (name, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (name, Core.C_List_Nil)) }))))); Frontend_dAstWalk.f_PatAlg_paWild = (fun (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild (sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paInt = (fun (n : int) (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (n, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paStr = (fun (str : string) (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (str, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paAs = (fun (name : string) (inner : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) (sp : Frontend_dAst.t_NodeRef) -> (match inner with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__242; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__243 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, dtb__242, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ (name, dtb__243)) }))
  | _ -> failwith "DT: impossible branch"
)); Frontend_dAstWalk.f_PatAlg_paCon = (fun (name : string) (parts : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify name) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__244) -> (match dtb__244 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) "MkUnit"))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, Core.C_List_Nil, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))))
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__245) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) (Base_dTupleArity.v_tupleCtorName dtb__245)))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))
  | _ -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (if (((v_isAllowedInternalName ns) prefix) name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))))
)
  | _ -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (if (((v_isAllowedInternalName ns) prefix) name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))))
))); Frontend_dAstWalk.f_PatAlg_paRecord = (fun (name : string) (fields : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) fields), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) fields) })) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) fields), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) fields) })))))) })

# 827 "Vunac/Loader/Resolve.vuna"
let v_resolvePattern = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Frontend_dAstWalk.v_foldPatAlg ((((((v_resolvePatAlg fuel) modules) label) prefix) ns) imports)) pat)))

# 889 "Vunac/Loader/Resolve.vuna"
let rec v_resolveLocalPats = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Core.t_List) (mc6 : Frontend_dAst.t_Pat Core.t_List) -> (match mc6 with
  | Core.C_List__x58__x58_ (dtb__246, dtb__247) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind (((((((v_resolvePattern (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__246)) (fun (p : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__248; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__249 } -> ((Base_dCheck.v_bind (((((((v_resolveLocalPats (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__247)) (fun (r : (Frontend_dAst.t_Pat Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__250; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__251 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__248, dtb__250)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__249) dtb__251) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | Core.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil })))
  | _ -> failwith "DT: impossible branch"
))

# 954 "Vunac/Loader/Resolve.vuna"
let rec v_collectRecBinds = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Core.t_List) (mc5 : Frontend_dAst.t_Binding Core.t_List) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__252, dtb__253) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) (dtb__252).Frontend_dAst.f_Binding_bindPat)) (fun (pr : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__254; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 } -> ((Base_dCheck.v_bind ((((((v_collectRecBinds mc0) mc1) mc2) mc3) mc4) dtb__253)) (fun (r : (string Core.t_List, Frontend_dAst.t_Binding Core.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__256; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__257 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__255) dtb__256); B_dData_dTuple.f_Tuple2_t2_u1 = (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__254; Frontend_dAst.f_Binding_bindValue = (dtb__252).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (dtb__252).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__252).Frontend_dAst.f_Binding_bindRef }, dtb__257)) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1063 "Vunac/Loader/Resolve.vuna"
let v_hiddenRef = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> (let stripped = (((B_dData_dString.v_substring 1) (bi_natFromInt (String.length name))) name) in (match (Base_dIntrinsics.v_findIntrinsic stripped) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (stripped, sp))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("hidden reference to unknown intrinsic " ^ stripped))
  | _ -> failwith "DT: impossible branch"
)))

# 1074 "Vunac/Loader/Resolve.vuna"
let v_normalizeSyntaxNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__259, dtb__260, dtb__261) -> (match dtb__259 with
  | Frontend_dAst.C_Expr_EVar (dtb__262, dtb__263) -> (let nd_uscrut6 = (Frontend_dReserved.v_classify dtb__262) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> (match dtb__264 with
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__265) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Base_dTupleArity.v_tupleCtorName dtb__265), dtb__263)), dtb__260, dtb__261))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__266, dtb__267) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__266) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (match dtb__268 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar ("MkUnit", dtb__267))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1162 "Vunac/Loader/Resolve.vuna"
let v_doBindNameCandidates = (Core.C_List__x58__x58_ (">>=", (Core.C_List__x58__x58_ ("bind", Core.C_List_Nil))))

# 1246 "Vunac/Loader/Resolve.vuna"
let v_resolveCtorDecl = (fun (label : string) (prefix : string) (dname : string) (ctor : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) ctor)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ((((Loader_dModules.v_ctorCanonical prefix) dname) ctor))))))

# 1250 "Vunac/Loader/Resolve.vuna"
let v_isLowerTypeName = (fun (name : string) -> (match (Core.dtp_unpack name) with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__269, dtb__270) -> (Frontend_dLexer.v_isLowerChar dtb__269)
  | _ -> failwith "DT: impossible branch"
))

# 1256 "Vunac/Loader/Resolve.vuna"
let v_startsUpperName = (fun (name : string) -> (match (Core.dtp_unpack name) with
  | Core.C_List_Nil -> false
  | Core.C_List__x58__x58_ (dtb__271, dtb__272) -> (if (dtb__271 >= 65) then (dtb__271 <= 90) else false)
  | _ -> failwith "DT: impossible branch"
))

# 1302 "Vunac/Loader/Resolve.vuna"
let v_localCtorResult = (fun (_ulabel : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (name : string) -> (let nd_uscrut4 = (((v_localCtorTargets prefix) ns) name) in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__273, dtb__274) -> (match dtb__274 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__273))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames nd_uscrut4))))))
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 1310 "Vunac/Loader/Resolve.vuna"
let v_resolveLowerTypeName = (fun (_umodules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (_uimports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else ((Base_dCheck.v_bind ((((v_localCtorResult label) prefix) ns) name)) (fun (mc : string B_dData_dMaybe.t_Maybe) -> (match mc with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (Base_dDiagnostic.C_Check_OkC (dtb__275))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingValueFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (vp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match vp with
  | Core.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (cp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match cp with
  | Core.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (tp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match tp with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) tp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) cp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) vp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> failwith "DT: impossible branch"
)))))

# 1366 "Vunac/Loader/Resolve.vuna"
let v_resolveDottedTypeName = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes (ns).Loader_dModules.f_Namespaces_nsModuleTbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (v_isEmptyPaths ps) then ((((((v_resolveFamilyQualifiedCtor modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind ((((v_entryHits v_pickTypeEntries) (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match hits with
  | Core.C_List_Nil -> (match ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__276) -> (Base_dDiagnostic.C_Check_OkC (dtb__276))
  | Base_dDiagnostic.C_Check_ErrC (dtb__277) -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))))))

# 1341 "Vunac/Loader/Resolve.vuna"
let v_resolveNonLowerTypeName = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> ((Base_dCheck.v_bind ((((v_localCtorResult label) prefix) ns) name)) (fun (mc : string B_dData_dMaybe.t_Maybe) -> (match mc with
  | B_dData_dMaybe.C_Maybe_Just (dtb__278) -> (Base_dDiagnostic.C_Check_OkC (dtb__278))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((((((v_resolveDottedTypeName modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (match ((((((v_resolveCtor modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__279) -> (Base_dDiagnostic.C_Check_OkC (dtb__279))
  | Base_dDiagnostic.C_Check_ErrC (dtb__280) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (Base_dDiagnostic.C_Check_ErrC (dtb__280)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))
  | _ -> failwith "DT: impossible branch"
))))

# 1291 "Vunac/Loader/Resolve.vuna"
let v_resolveTypeName = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (match (Base_dIntrinsics.v_intrinsicTypeTarget name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__281) -> (Base_dDiagnostic.C_Check_OkC (dtb__281))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dIntrinsics.v_isIntrinsicTypeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isTypeFormName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isLowerTypeName name) then ((((((v_resolveLowerTypeName modules) label) prefix) ns) imports) name) else ((((((v_resolveNonLowerTypeName modules) label) prefix) ns) imports) name))))
  | _ -> failwith "DT: impossible branch"
)))

# 1277 "Vunac/Loader/Resolve.vuna"
let v_resolveRecordDeriving = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (name : string) -> (if (name = Loader_dSelectors.v_selectorDerivingName) then (Base_dDiagnostic.C_Check_OkC (name)) else ((((((v_resolveTypeName modules) label) prefix) ns) imports) name)))

# 1284 "Vunac/Loader/Resolve.vuna"
let v_resolveDataDeriving = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (dname : string) (name : string) -> (if (name = Loader_dSelectors.v_selectorDerivingName) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_SelectorNotRecord (dname))) dname) else ((((((v_resolveTypeName modules) label) prefix) ns) imports) name)))

# 1443 "Vunac/Loader/Resolve.vuna"
let v_constraintHeadOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__282, dtb__283) -> (B_dData_dMaybe.C_Maybe_Just (dtb__282))
  | Frontend_dAst.C_Expr_EApp (dtb__284, dtb__285, dtb__286) -> (match dtb__284 with
  | Frontend_dAst.C_Expr_EVar (dtb__287, dtb__288) -> (B_dData_dMaybe.C_Maybe_Just (dtb__287))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1455 "Vunac/Loader/Resolve.vuna"
let v_normalizeTypeSyntaxNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__289, dtb__290, dtb__291) -> (match dtb__289 with
  | Frontend_dAst.C_Expr_EVar (dtb__292, dtb__293) -> (let nd_uscrut6 = (Frontend_dReserved.v_classify dtb__292) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> (match dtb__294 with
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__295) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Base_dTupleArity.v_tupleCtorName dtb__295), dtb__293)), dtb__290, dtb__291))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__296, dtb__297) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__296) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__298) -> (match dtb__298 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar ("Unit", dtb__297))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1513 "Vunac/Loader/Resolve.vuna"
let v_resolveTypeTopName = (fun (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))))))

# 1623 "Vunac/Loader/Resolve.vuna"
let v_isLowerIdent = (fun (n : string) -> (Frontend_dName.v_isLowerName n))

# 1617 "Vunac/Loader/Resolve.vuna"
let rec v_exprLowerNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__299, dtb__300, dtb__301) -> ((B_dData_dList.v_append (v_exprLowerNames dtb__299)) ((B_dData_dList.v_concatMap v_exprLowerNames) dtb__300))
  | Frontend_dAst.C_Expr_EVar (dtb__302, dtb__303) -> (if (v_isLowerIdent dtb__302) then (Core.C_List__x58__x58_ (dtb__302, Core.C_List_Nil)) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
))

# 1626 "Vunac/Loader/Resolve.vuna"
let rec v_scopeNamesOf = (fun (mc0 : string) (mc1 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__304 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__306; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__307 } -> (if (dtb__306 = mc0) then dtb__307 else ((v_scopeNamesOf mc0) dtb__305))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1649 "Vunac/Loader/Resolve.vuna"
let v_tyShape = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EDo (dtb__308, dtb__309) -> "do"
  | Frontend_dAst.C_Expr_EIf (dtb__310, dtb__311, dtb__312, dtb__313) -> "if"
  | Frontend_dAst.C_Expr_ECase (dtb__314, dtb__315, dtb__316) -> "case"
  | Frontend_dAst.C_Expr_ELet (dtb__317, dtb__318, dtb__319, dtb__320) -> "let"
  | Frontend_dAst.C_Expr_ELam (dtb__321, dtb__322, dtb__323) -> "lam"
  | Frontend_dAst.C_Expr_EFloat (dtb__324, dtb__325) -> "float"
  | Frontend_dAst.C_Expr_EStr (dtb__326, dtb__327) -> "str"
  | Frontend_dAst.C_Expr_EInt (dtb__328, dtb__329) -> "int"
  | Frontend_dAst.C_Expr_EApp (dtb__330, dtb__331, dtb__332) -> "app"
  | Frontend_dAst.C_Expr_EVar (dtb__333, dtb__334) -> ("var " ^ dtb__333)
  | _ -> "other"
))

# 1477 "Vunac/Loader/Resolve.vuna"
let v_invalidTypeExpr = (fun (ty : Frontend_dAst.t_Expr) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan ty))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTypeExpression ((v_tyShape ty)))) (v_tyShape ty))))

# 1665 "Vunac/Loader/Resolve.vuna"
let rec v_ctorPairTargets = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__335, dtb__336) -> (match dtb__335 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__337; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__338 } -> (let isCtor = (if ((dtb__338).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((Loader_dModules.v_isDataOrRecordCtorTarget mc0) (dtb__338).Loader_dModules.f_ExportEntry_target)) in (if isCtor then (Core.C_List__x58__x58_ ((dtb__338).Loader_dModules.f_ExportEntry_target, ((v_ctorPairTargets mc0) dtb__336))) else ((v_ctorPairTargets mc0) dtb__336)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 702 "Vunac/Loader/Resolve.vuna"
let v_resolveGlobal = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (name : string) -> (if ((B_dData_dList.v_memName name) scope) then (Base_dDiagnostic.C_Check_OkC (name)) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) name))) else (match (((v_localCtorTargets prefix) ns) name) with
  | Core.C_List__x58__x58_ (dtb__339, dtb__340) -> ((Base_dCheck.v_bind (((((v_ctorCandidates modules) prefix) ns) imports) name)) (fun (cands : string Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) cands)))))
  | Core.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsCtorSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dLoc.v_containsDot name) then ((((v_resolveQualified (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) name) else (match (Base_dIntrinsics.v_intrinsicTypeTarget name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> (Base_dDiagnostic.C_Check_OkC (dtb__341))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (v_isBuiltinName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isDtBuiltinName name) then (Base_dDiagnostic.C_Check_OkC (name)) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingValueFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match pairs with
  | Core.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (tpairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match tpairs with
  | Core.C_List_Nil -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage ((Base_dLoc.v_suggest name) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsValues) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsCtors) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsTypes) scope)))))) ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage (v_classImportHint name))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (name))) name))))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) tpairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))
  | _ -> (match ((v_ctorPairTargets modules) pairs) with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((v_pickValueOrOver name) pairs)))
  | dtb__342 -> (match ((v_valuePairTargets modules) pairs) with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames dtb__342))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)))))))
)
)
)))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))

# 570 "Vunac/Loader/Resolve.vuna"
let v_resolveDottedExpr = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (name : string) (sp : Frontend_dAst.t_NodeRef) -> (let segs = (Base_dLoc.v_splitOnDot name) in (match segs with
  | Core.C_List_Nil -> (Base_dDiagnostic.v_icInternal "empty dotted name")
  | Core.C_List__x58__x58_ (dtb__343, dtb__344) -> (if ((B_dData_dList.v_memName dtb__343) scope) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__343, sp))) dtb__344) sp))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveQualifiedPath (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) segs) (B_dData_dList.v_length segs)) sp))) (fun (q : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match q with
  | B_dData_dMaybe.C_Maybe_Just (dtb__345) -> (Base_dDiagnostic.C_Check_OkC (dtb__345))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__343) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) dtb__343), sp))) dtb__344) sp))) else (if (v_isBuiltinName dtb__343) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__343, sp))) dtb__344) sp))) else (if (v_startsUpperName dtb__343) then (match ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__346) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__346, sp))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__347) -> (match (((((v_dottedFieldSelector prefix) ns) dtb__343) dtb__344) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__348) -> (Base_dDiagnostic.C_Check_OkC (dtb__348))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (dtb__343))) dtb__343))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) (((((((v_resolveGlobal modules) label) prefix) ns) imports) scope) dtb__343))) (fun (n : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (n, sp))) dtb__344) sp))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1171 "Vunac/Loader/Resolve.vuna"
let rec v_resolveDoBindTry = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Core.t_List) (mc6 : string Core.t_List) (mc7 : string Core.t_List) -> (match mc7 with
  | Core.C_List__x58__x58_ (dtb__349, dtb__350) -> (match dtb__350 with
  | Core.C_List_Nil -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan mc0)) (((((((v_resolveGlobal mc1) mc2) mc3) mc4) mc5) mc6) dtb__349))
  | _ -> (match (((((((v_resolveGlobal mc1) mc2) mc3) mc4) mc5) mc6) dtb__349) with
  | Base_dDiagnostic.C_Check_OkC (dtb__351) -> (Base_dDiagnostic.C_Check_OkC (dtb__351))
  | Base_dDiagnostic.C_Check_ErrC (dtb__352) -> ((((((((v_resolveDoBindTry mc0) mc1) mc2) mc3) mc4) mc5) mc6) dtb__350)
  | _ -> failwith "DT: impossible branch"
)
)
  | Core.C_List_Nil -> (((Base_dErrorCatalog_dResolve.v_rnAt1 mc0) (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (">>="))) ">>=")
  | _ -> failwith "DT: impossible branch"
))

# 1165 "Vunac/Loader/Resolve.vuna"
let v_resolveDoBind = (fun (blockSpan : Base_dLoc.t_Span) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) -> ((((((((v_resolveDoBindTry blockSpan) modules) label) prefix) ns) imports) scope) v_doBindNameCandidates))

# 1419 "Vunac/Loader/Resolve.vuna"
let v_typeProjectionBase = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (bound : string Core.t_List) (head : string) -> (match (((((((v_resolveGlobal modules) label) prefix) ns) imports) bound) head) with
  | Base_dDiagnostic.C_Check_OkC (dtb__353) -> dtb__353
  | Base_dDiagnostic.C_Check_ErrC (dtb__354) -> head
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vunac/Loader/Resolve.vuna"
let v_resolveDottedTypeExpr = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (bound : string Core.t_List) (name : string) (sp : Frontend_dAst.t_NodeRef) -> (match (Base_dLoc.v_splitOnDot name) with
  | Core.C_List_Nil -> (Base_dDiagnostic.v_icInternal "empty dotted name")
  | Core.C_List__x58__x58_ (dtb__355, dtb__356) -> (if ((B_dData_dList.v_memName dtb__355) bound) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__355, sp))) dtb__356) sp))) else (if (v_isLowerTypeName dtb__355) then (match (((((v_dottedFieldSelector prefix) ns) dtb__355) dtb__356) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (Base_dDiagnostic.C_Check_OkC (dtb__357))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((((((((v_typeProjectionBase modules) label) prefix) ns) imports) bound) dtb__355), sp))) dtb__356) sp)))
  | _ -> failwith "DT: impossible branch"
) else (match ((((((v_resolveTypeName modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__358) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__358, sp))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__359) -> (match (((((v_dottedFieldSelector prefix) ns) dtb__355) dtb__356) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (Base_dDiagnostic.C_Check_OkC (dtb__360))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) (Base_dDiagnostic.C_Check_ErrC (dtb__359)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 1466 "Vunac/Loader/Resolve.vuna"
let rec v_resolveTypeExprScoped = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (bound : string Core.t_List) (ty : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match (v_normalizeTypeSyntaxNames ty) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__361) -> ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtb__361)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveTypeExprScopedRaw fuel) modules) label) prefix) ns) imports) bound) ty)
  | _ -> failwith "DT: impossible branch"
)))
# 1483 "Vunac/Loader/Resolve.vuna"
and v_resolveTypeExprScopedRaw = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (bound : string Core.t_List) (ty : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut8 = ty in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EPi (dtb__362, dtb__363, dtb__364, dtb__365, dtb__366, dtb__367) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtb__365)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) (Core.C_List__x58__x58_ (dtb__362, bound))) dtb__366)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__362, dtb__363, dtb__364, dom2, cod2, dtb__367))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__368, dtb__369, dtb__370) -> (match dtb__368 with
  | Frontend_dAst.C_Expr_EVar (dtb__371, dtb__372) -> (if (v_isUniverseName dtb__371) then (Base_dDiagnostic.C_Check_OkC (ty)) else ((((((((((v_resolveTypeApp fuel) modules) label) prefix) ns) imports) bound) dtb__368) dtb__369) dtb__370))
  | _ -> ((((((((((v_resolveTypeApp fuel) modules) label) prefix) ns) imports) bound) dtb__368) dtb__369) dtb__370)
)
  | Frontend_dAst.C_Expr_EVar (dtb__373, dtb__374) -> (if ((B_dData_dList.v_memName dtb__373) bound) then (Base_dDiagnostic.C_Check_OkC (ty)) else (if (Frontend_dReserved.v_isMacroRefName dtb__373) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_macroRefTarget dtb__373), dtb__374)))) else (if (Frontend_dReserved.v_isMacroSyntaxName dtb__373) then (Base_dDiagnostic.v_icInternal ("unexpanded macro invocation " ^ dtb__373)) else (if (Frontend_dReserved.v_isInternalSyntaxName dtb__373) then (if (((v_isAllowedInternalName ns) prefix) dtb__373) then (Base_dDiagnostic.C_Check_OkC (ty)) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__374))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownType (dtb__373))) dtb__373))) else (if (Base_dLoc.v_containsDot dtb__373) then ((((((((v_resolveDottedTypeExpr modules) label) prefix) ns) imports) bound) dtb__373) dtb__374) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__374))) ((((((v_resolveTypeName modules) label) prefix) ns) imports) dtb__373))) (fun (n : string) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (n, dtb__374)))))))))))
  | Frontend_dAst.C_Expr_EStr (dtb__375, dtb__376) -> (Base_dDiagnostic.C_Check_OkC (ty))
  | Frontend_dAst.C_Expr_EInt (dtb__377, dtb__378) -> (Base_dDiagnostic.C_Check_OkC (ty))
  | _ -> (v_invalidTypeExpr ty)
))))
# 1507 "Vunac/Loader/Resolve.vuna"
and v_resolveTypeApp = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (bound : string Core.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Core.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) fn)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (dtv : Frontend_dAst.t_Expr) -> ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtv))) args)) (fun (args2 : Frontend_dAst.t_Expr Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, sp)))))))))

# 1434 "Vunac/Loader/Resolve.vuna"
let v_resolveConstraintExprScoped = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (bound : string Core.t_List) (cx : Frontend_dAst.t_Expr) -> (match (v_constraintHeadOf cx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__379) -> (match ((((((v_resolveTypeName modules) label) prefix) ns) imports) dtb__379) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__380) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan cx))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownClass (dtb__379))) dtb__379))
  | Base_dDiagnostic.C_Check_OkC (dtb__381) -> ((((((((v_resolveTypeExprScoped v_resolveFuelBound) modules) label) prefix) ns) imports) bound) cx)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveTypeExprScoped v_resolveFuelBound) modules) label) prefix) ns) imports) bound) cx)
  | _ -> failwith "DT: impossible branch"
))

# 859 "Vunac/Loader/Resolve.vuna"
let v_resolveBindingSig = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Core.t_List) (mc6 : string Core.t_List) (mc7 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__382) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__382).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped mc1) mc2) mc3) mc4) mc5) mc6) cx))) (dtb__382).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = ty2; Frontend_dAst.f_BindingSig_sigRef = (dtb__382).Frontend_dAst.f_BindingSig_sigRef }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 867 "Vunac/Loader/Resolve.vuna"
let rec v_resolveBindingValue = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Core.t_List) (mc6 : string Core.t_List) (mc7 : Frontend_dAst.t_BindingValue) -> (match mc7 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__383) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (c : Frontend_dAst.t_LocalClause) -> ((((((((v_resolveLocalClause (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) c))) dtb__383)) (fun (cs : Frontend_dAst.t_LocalClause Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cs))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__384) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__384)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))
# 878 "Vunac/Loader/Resolve.vuna"
and v_resolveLocalClause = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (clause : Frontend_dAst.t_LocalClause) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind (((((((v_resolveLocalPats (fuel - 1)) modules) label) prefix) ns) imports) (clause).Frontend_dAst.f_LocalClause_lcPats)) (fun (p : (Frontend_dAst.t_Pat Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__385; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__386 } -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__386) scope)) (clause).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_LocalClause_lcPats = dtb__385; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (clause).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (clause).Frontend_dAst.f_LocalClause_lcHead }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 907 "Vunac/Loader/Resolve.vuna"
and v_resolveLet = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (rec_u : bool) (binds : Frontend_dAst.t_Binding Core.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (if rec_u then (((((((((v_resolveRecLet (fuel - 1)) modules) label) prefix) ns) imports) scope) binds) body) else (((((((((v_resolveLetSeq (fuel - 1)) modules) label) prefix) ns) imports) scope) binds) body))))
# 916 "Vunac/Loader/Resolve.vuna"
and v_resolveLetSeq = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (binds : Frontend_dAst.t_Binding Core.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match binds with
  | Core.C_List_Nil -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = b }))))
  | Core.C_List__x58__x58_ (dtb__387, dtb__388) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__387).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__387).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) (dtb__387).Frontend_dAst.f_Binding_bindPat)) (fun (p : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__389; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__390 } -> ((Base_dCheck.v_bind (((((((((v_resolveLetSeq (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__390) scope)) dtb__388) body)) (fun (r : (Frontend_dAst.t_Binding Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__391; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__392 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__389; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__387).Frontend_dAst.f_Binding_bindRef }, dtb__391)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__392 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 942 "Vunac/Loader/Resolve.vuna"
and v_resolveRecLet = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (binds : Frontend_dAst.t_Binding Core.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut9 = ((((((v_collectRecBinds modules) label) prefix) ns) imports) binds) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__393) -> (match dtb__393 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__394; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__395 } -> (let scope2 = ((B_dData_dList.v_append dtb__394) scope) in ((Base_dCheck.v_bind ((((((((v_resolveRecValues (fuel - 1)) modules) label) prefix) ns) imports) scope2) dtb__395)) (fun (values2 : Frontend_dAst.t_Binding Core.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope2) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = values2; B_dData_dTuple.f_Tuple2_t2_u1 = b })))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__396) -> (Base_dDiagnostic.C_Check_ErrC (dtb__396))
  | _ -> failwith "DT: impossible branch"
))))
# 970 "Vunac/Loader/Resolve.vuna"
and v_resolveRecValues = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Core.t_List) (mc6 : string Core.t_List) (mc7 : Frontend_dAst.t_Binding Core.t_List) -> (match mc7 with
  | Core.C_List__x58__x58_ (dtb__397, dtb__398) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__397).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__397).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((((((((v_resolveRecValues (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__398)) (fun (tail : Frontend_dAst.t_Binding Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__397).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__397).Frontend_dAst.f_Binding_bindRef }, tail)))))))))))
  | Core.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 1085 "Vunac/Loader/Resolve.vuna"
and v_resolveExpr = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match (v_normalizeSyntaxNames expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__399) -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__399)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveExprRaw fuel) modules) label) prefix) ns) imports) scope) expr)
  | _ -> failwith "DT: impossible branch"
)))
# 1094 "Vunac/Loader/Resolve.vuna"
and v_resolveExprRaw = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match expr with
  | Frontend_dAst.C_Expr_EVar (dtb__400, dtb__401) -> (if (Frontend_dReserved.v_isHoleName dtb__400) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__400, dtb__401)))) else (if (if ((B_dData_dString.v_startsWith "!") dtb__400) then ((String.length dtb__400) > 1) else false) then ((v_hiddenRef dtb__400) dtb__401) else (if (Frontend_dReserved.v_isMacroRefName dtb__400) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_macroRefTarget dtb__400), dtb__401)))) else (if (Frontend_dReserved.v_isMacroSyntaxName dtb__400) then (Base_dDiagnostic.v_icInternal ("unexpanded macro invocation " ^ dtb__400)) else (if (Frontend_dReserved.v_isInternalSyntaxName dtb__400) then (if (((v_isAllowedInternalName ns) prefix) dtb__400) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__400, dtb__401)))) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__401))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (dtb__400))) dtb__400))) else (if (Base_dLoc.v_containsDot dtb__400) then ((((((((v_resolveDottedExpr modules) label) prefix) ns) imports) scope) dtb__400) dtb__401) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__401))) (((((((v_resolveGlobal modules) label) prefix) ns) imports) scope) dtb__400))) (fun (n : string) -> (((((v_checkDebugConstruct (ns).Loader_dModules.f_Namespaces_nsRelease) dtb__401) dtb__400) n) scope)))))))))
  | Frontend_dAst.C_Expr_EInt (dtb__402, dtb__403) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__402, dtb__403))))
  | Frontend_dAst.C_Expr_EStr (dtb__404, dtb__405) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__404, dtb__405))))
  | Frontend_dAst.C_Expr_EFloat (dtb__406, dtb__407) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__406, dtb__407))))
  | Frontend_dAst.C_Expr_EInterp (dtb__408, dtb__409) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapInterpExpr (((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope)) dtb__408)) (fun (ps : Frontend_dAst.t_InterpPart Core.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_lowerTemplate dtb__409) ps)))))
  | Frontend_dAst.C_Expr_ELam (dtb__410, dtb__411, dtb__412) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__412))) ((Base_dCheck.v_traverse (v_checkBinder label)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__410)))) (fun (_u : string Core.t_List) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ELam (dtb__410, dtb__411, dtb__412)))))
  | Frontend_dAst.C_Expr_EApp (dtb__413, dtb__414, dtb__415) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EApp (dtb__413, dtb__414, dtb__415)))
  | Frontend_dAst.C_Expr_EPi (dtb__416, dtb__417, dtb__418, dtb__419, dtb__420, dtb__421) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EPi (dtb__416, dtb__417, dtb__418, dtb__419, dtb__420, dtb__421)))
  | Frontend_dAst.C_Expr_ELet (dtb__422, dtb__423, dtb__424, dtb__425) -> ((Base_dCheck.v_bind ((((((((((v_resolveLet (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__424) dtb__422) dtb__423)) (fun (r : (Frontend_dAst.t_Binding Core.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__426; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__427 } -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__426, dtb__427, dtb__424, dtb__425))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ECase (dtb__428, dtb__429, dtb__430) -> ((((Frontend_dAstWalk.v_mapScopedExprPat ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) ((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ECase (dtb__428, dtb__429, dtb__430)))
  | Frontend_dAst.C_Expr_EIf (dtb__431, dtb__432, dtb__433, dtb__434) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EIf (dtb__431, dtb__432, dtb__433, dtb__434)))
  | Frontend_dAst.C_Expr_EField (dtb__435, dtb__436, dtb__437) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EField (dtb__435, dtb__436, dtb__437)))
  | Frontend_dAst.C_Expr_ERecord (dtb__438, dtb__439, dtb__440) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__440))) ((((((v_resolveCtor modules) label) prefix) ns) imports) dtb__438))) (fun (name2 : string) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapFieldExprs (((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope)) dtb__439)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (name2, fs, dtb__440))))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__441, dtb__442, dtb__443) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ERecUpdate (dtb__441, dtb__442, dtb__443)))
  | Frontend_dAst.C_Expr_EDo (dtb__444, dtb__445) -> (((((((((v_resolveDo (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__444) (Frontend_dAst.v_nodeRefSpan dtb__445))
  | _ -> failwith "DT: impossible branch"
)))
# 1144 "Vunac/Loader/Resolve.vuna"
and v_resolveDo = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (stmts : Frontend_dAst.t_DoStmt Core.t_List) (blockSpan : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut9 = stmts in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__446, dtb__447) -> (match dtb__446 with
  | Frontend_dAst.C_DoStmt_DExpr (dtb__448, dtb__449) -> (match dtb__447 with
  | Core.C_List_Nil -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__448)
  | _ -> ((Base_dCheck.v_bind (((((((v_resolveDoBind blockSpan) modules) label) prefix) ns) imports) scope)) (fun (bindName : string) -> ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) stmts) blockSpan)))
)
  | _ -> ((Base_dCheck.v_bind (((((((v_resolveDoBind blockSpan) modules) label) prefix) ns) imports) scope)) (fun (bindName : string) -> ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) stmts) blockSpan)))
)
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At blockSpan) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement)
  | _ -> failwith "DT: impossible branch"
))))
# 1191 "Vunac/Loader/Resolve.vuna"
and v_resolveDoChain = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (bindName : string) (stmts : Frontend_dAst.t_DoStmt Core.t_List) (blockSpan : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut10 = stmts in (match nd_uscrut10 with
  | Core.C_List__x58__x58_ (dtb__450, dtb__451) -> (match dtb__450 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__452, dtb__453, dtb__454) -> (match dtb__452 with
  | Frontend_dAst.C_Pat_PWild (dtb__455) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__453)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) dtb__451) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoIgnore (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), (Core.C_List__x58__x58_ (e2, (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "_"; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Core.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454))))))))))
  | Frontend_dAst.C_Pat_PVar (dtb__456, dtb__457) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__453)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) (Core.C_List__x58__x58_ (dtb__456, scope))) bindName) dtb__451) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoBind (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), (Core.C_List__x58__x58_ (e2, (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__456; B_dData_dTuple.f_Tuple2_t2_u1 = ((Base_dLoc.v_spanAtName dtb__456) (Frontend_dAst.v_nodeRefSpan dtb__457)) }, Core.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454))))))))))
  | _ -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__452)) (fun (rp : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match rp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__458; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__459 } -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__453)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__459) scope)) bindName) dtb__451) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoBind (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), (Core.C_List__x58__x58_ (e2, (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_doPatternBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Core.C_List_Nil)), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_doPatternBinderName, (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))), (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__458; Frontend_dAst.f_Alt_altBody = tail; Frontend_dAst.f_Alt_altRef = Frontend_dAst.v_noNodeRef }, Core.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454)))), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__454))))))))))
  | _ -> failwith "DT: impossible branch"
)))
)
  | Frontend_dAst.C_DoStmt_DLet (dtb__460, dtb__461) -> ((Base_dCheck.v_bind ((((((((v_resolveDoLet (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__460)) (fun (r : (Frontend_dAst.t_Binding Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__463 } -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__463) scope)) bindName) dtb__451) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__462, tail, false, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__461))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__464, dtb__465) -> (match dtb__451 with
  | Core.C_List_Nil -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__464)
  | _ -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__464)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) dtb__451) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoIgnore (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__465)))), (Core.C_List__x58__x58_ (e2, (Core.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "_"; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Core.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__465)))), Core.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__465))))))))))
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At blockSpan) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement)
  | _ -> failwith "DT: impossible branch"
))))
# 1220 "Vunac/Loader/Resolve.vuna"
and v_resolveDoLet = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (scope : string Core.t_List) (binds : Frontend_dAst.t_Binding Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match binds with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }))
  | Core.C_List__x58__x58_ (dtb__466, dtb__467) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__466).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__466).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) (dtb__466).Frontend_dAst.f_Binding_bindPat)) (fun (p : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__468; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__469 } -> ((Base_dCheck.v_bind ((((((((v_resolveDoLet (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__469) scope)) dtb__467)) (fun (r : (Frontend_dAst.t_Binding Core.t_List, string Core.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__470; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__471 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__468; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__466).Frontend_dAst.f_Binding_bindRef }, dtb__470)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__469) dtb__471) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1428 "Vunac/Loader/Resolve.vuna"
let v_resolveConstraintExpr = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped modules) label) prefix) ns) imports) Core.C_List_Nil) cx))

# 1448 "Vunac/Loader/Resolve.vuna"
let v_resolveTypeExpr = (fun (fuel : int) (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (ty : Frontend_dAst.t_Expr) -> ((((((((v_resolveTypeExprScoped fuel) modules) label) prefix) ns) imports) Core.C_List_Nil) ty))

# 1518 "Vunac/Loader/Resolve.vuna"
let v_resolveCtorSpec = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Core.t_List) (mc5 : string) (mc6 : Frontend_dAst.t_Ctor) -> (match mc6 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__472; Frontend_dAst.f_Ctor_ctorType = dtb__473; Frontend_dAst.f_Ctor_ctorArity = dtb__474; Frontend_dAst.f_Ctor_ctorRef = dtb__475 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__475))) ((((v_resolveCtorDecl mc1) mc2) mc5) dtb__472))) (fun (c2 : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__473)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Ctor_ctorName = c2; Frontend_dAst.f_Ctor_ctorType = ty2; Frontend_dAst.f_Ctor_ctorArity = dtb__474; Frontend_dAst.f_Ctor_ctorRef = dtb__475 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 1559 "Vunac/Loader/Resolve.vuna"
let v_resolveRecordField = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Core.t_List) (mc5 : Frontend_dAst.t_Field) -> (match mc5 with
  | { Frontend_dAst.f_Field_fieldName = dtb__476; Frontend_dAst.f_Field_fieldType = dtb__477; Frontend_dAst.f_Field_fieldRef = dtb__478 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__478))) ((v_checkBinder mc1) dtb__476))) (fun (_u : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__477)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Field_fieldName = dtb__476; Frontend_dAst.f_Field_fieldType = ty2; Frontend_dAst.f_Field_fieldRef = dtb__478 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 1565 "Vunac/Loader/Resolve.vuna"
let v_resolveClassMethod = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Core.t_List) (mc5 : string Core.t_List) (mc6 : Frontend_dAst.t_ClassMethod) -> (match mc6 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__479; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__480; Frontend_dAst.f_ClassMethod_classMethodType = dtb__481; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__482 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__482))) (((v_resolveTopName mc1) mc2) dtb__479))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped mc0) mc1) mc2) mc3) mc4) mc5) cx))) dtb__480)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) mc5) dtb__481)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_ClassMethod_classMethodName = n; Frontend_dAst.f_ClassMethod_classMethodCtx = ctx2; Frontend_dAst.f_ClassMethod_classMethodType = ty2; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__482 }))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1571 "Vunac/Loader/Resolve.vuna"
let v_resolveInstanceMethod = (fun (mc0 : Loader_dModules.t_Module Core.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Core.t_List) (mc5 : Frontend_dAst.t_Decl) -> (match mc5 with
  | Frontend_dAst.C_Decl_DFun (dtb__483, dtb__484, dtb__485, dtb__486) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__486))) ((v_checkTopName mc1) dtb__483))) (fun (_u : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4)) dtb__484)) (fun (parts : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) dtb__485)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__483, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__486))))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__487, dtb__488, dtb__489, dtb__490) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__490))) ((v_checkTopName mc1) dtb__487))) (fun (_u : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr mc0) mc1) mc2) mc3) mc4) cx))) dtb__488)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__489)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (dtb__487, ctx2, ty2, dtb__490))))))))))
  | _ -> (Base_dDiagnostic.v_icInternal "unexpected instance body declaration")
))

# 1524 "Vunac/Loader/Resolve.vuna"
let v_resolveDecl = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (d : Frontend_dAst.t_Decl) -> (match d with
  | Frontend_dAst.C_Decl_DData (dtb__491, dtb__492, dtb__493, dtb__494, dtb__495, dtb__496, dtb__497, dtb__498, dtb__499, dtb__500) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__500))) (((v_resolveTypeTopName label) prefix) dtb__491))) (fun (dn : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__493)) (fun (kind2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveCtorSpec modules) label) prefix) ns) imports) dtb__491)) dtb__494)) (fun (ctors2 : Frontend_dAst.t_Ctor Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveDataDeriving modules) label) prefix) ns) imports) dtb__491)) dtb__495)) (fun (ds2 : string Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DData (dn, dtb__492, kind2, ctors2, ds2, dtb__496, dtb__497, dtb__498, dtb__499, dtb__500))))))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__501, dtb__502, dtb__503, dtb__504, dtb__505, dtb__506, dtb__507) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__507))) (((v_resolveTypeTopName label) prefix) dtb__501))) (fun (dn : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveRecordField modules) label) prefix) ns) imports)) dtb__503)) (fun (fields2 : Frontend_dAst.t_Field Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveRecordDeriving modules) label) prefix) ns) imports)) dtb__504)) (fun (ds2 : string Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DRecord (dn, dtb__502, fields2, ds2, dtb__505, dtb__506, dtb__507))))))))))
  | Frontend_dAst.C_Decl_DClass (dtb__508, dtb__509, dtb__510, dtb__511, dtb__512) -> (let bound = ((B_dData_dList.v_map Frontend_dAst.v_classParamName) dtb__509) in ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__512))) (((v_resolveTypeTopName label) prefix) dtb__508))) (fun (tn : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped modules) label) prefix) ns) imports) bound) cx))) dtb__510)) (fun (ss : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveClassMethod modules) label) prefix) ns) imports) bound)) dtb__511)) (fun (ms : Frontend_dAst.t_ClassMethod Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DClass (tn, dtb__509, ss, ms, dtb__512)))))))))))
  | Frontend_dAst.C_Decl_DInstance (dtb__513, dtb__514, dtb__515, dtb__516) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr modules) label) prefix) ns) imports) cx))) dtb__513)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__514)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveInstanceMethod modules) label) prefix) ns) imports)) dtb__515)) (fun (ms : Frontend_dAst.t_Decl Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, ms, dtb__516))))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__517, dtb__518, dtb__519, dtb__520) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__520))) ((((v_resolveTopValueName ns) label) prefix) dtb__517))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr modules) label) prefix) ns) imports) cx))) dtb__518)) (fun (ctx2 : Frontend_dAst.t_Expr Core.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__519)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (n, ctx2, ty2, dtb__520))))))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__521, dtb__522, dtb__523) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__523))) ((((v_resolveTopValueName ns) label) prefix) dtb__521))) (fun (n : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__522)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DAxiom (n, ty2, dtb__523))))))))
  | Frontend_dAst.C_Decl_DFun (dtb__524, dtb__525, dtb__526, dtb__527) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__527))) ((((v_resolveTopValueName ns) label) prefix) dtb__524))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports)) dtb__525)) (fun (parts : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) modules) label) prefix) ns) imports) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) dtb__526)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (n, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__527))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1630 "Vunac/Loader/Resolve.vuna"
let v_resolveDeclWithImplicitScopes = (fun (mc0 : (string, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Loader_dModules.t_Module Core.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Core.t_List) (mc6 : Frontend_dAst.t_Decl) -> (match mc6 with
  | Frontend_dAst.C_Decl_DFun (dtb__528, dtb__529, dtb__530, dtb__531) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__531))) ((((v_resolveTopValueName mc4) mc2) mc3) dtb__528))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) mc1) mc2) mc3) mc4) mc5)) dtb__529)) (fun (parts : (Frontend_dAst.t_Pat, string Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) mc1) mc2) mc3) mc4) mc5) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) ((v_scopeNamesOf dtb__528) mc0))) dtb__530)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (n, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__531))))))))))
  | _ -> ((((((v_resolveDecl mc1) mc2) mc3) mc4) mc5) mc6)
))

# 1678 "Vunac/Loader/Resolve.vuna"
let v_implicitBinderDomainNames = (Core.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (Core.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (Core.C_List__x58__x58_ ("Type", (Core.C_List__x58__x58_ ("Row", (Core.C_List__x58__x58_ (Base_dIntrinsics.v_effRowFamilyName, Core.C_List_Nil))))))))))

# 1681 "Vunac/Loader/Resolve.vuna"
let v_isImplicitBinderDomain = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__532, dtb__533) -> ((B_dData_dList.v_memName dtb__532) v_implicitBinderDomainNames)
  | _ -> false
))

# 1607 "Vunac/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_leadingImplicitNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__534, dtb__535, dtb__536, dtb__537, dtb__538, dtb__539) -> (if dtb__535 then (if (dtb__534 = "_") then (v_leadingImplicitNames dtb__538) else (if (v_isImplicitBinderDomain dtb__537) then (Core.C_List__x58__x58_ (dtb__534, (v_leadingImplicitNames dtb__538))) else (v_leadingImplicitNames dtb__538))) else Core.C_List_Nil)
  | _ -> Core.C_List_Nil
))

# 1595 "Vunac/Loader/Resolve.vuna"
let rec v_implicitScopeTable = (fun (mc0 : Frontend_dAst.t_Decl Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__540, dtb__541) -> (match dtb__540 with
  | Frontend_dAst.C_Decl_DSig (dtb__542, dtb__543, dtb__544, dtb__545) -> (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append (v_leadingImplicitNames dtb__544)) ((B_dData_dList.v_concatMap v_exprLowerNames) dtb__543))) in (match names with
  | Core.C_List_Nil -> (v_implicitScopeTable dtb__541)
  | _ -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__542; B_dData_dTuple.f_Tuple2_t2_u1 = names }, (v_implicitScopeTable dtb__541)))
))
  | _ -> (v_implicitScopeTable dtb__541)
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1583 "Vunac/Loader/Resolve.vuna"
let v_resolveProgram = (fun (modules : Loader_dModules.t_Module Core.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> (let implicitScopes = (v_implicitScopeTable decls) in ((Base_dCheck.v_traverse ((((((v_resolveDeclWithImplicitScopes implicitScopes) modules) label) prefix) ns) imports)) decls)))

# 1639 "Vunac/Loader/Resolve.vuna"
let v_resolveEntry = (fun (release : bool) (modules : Loader_dModules.t_Module Core.t_List) (entryPkg : string) (entryModule : string) (imports : Frontend_dAst.t_Import Core.t_List) (decls : Frontend_dAst.t_Decl Core.t_List) -> ((((((v_resolveProgram modules) "<entry>") entryModule) { ((((v_namespacesOfWith release) modules) decls) imports) with Loader_dModules.f_Namespaces_nsPackage = entryPkg; Loader_dModules.f_Namespaces_nsEntryModule = entryModule }) imports) decls))
