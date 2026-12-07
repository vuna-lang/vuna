open Vuna_runtime
# 43 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveFuelBound = 1073741824

# 47 "Vuna/Compiler/Loader/Resolve.vuna"
let v_builtinArity = (fun (name : string) -> (match (Base_dIntrinsics.v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (if (Base_dIntrinsics.v_intrinsicVisible dtb__0) then (B_dData_dMaybe.C_Maybe_Just ((Base_dIntrinsics.v_intrinsicArity dtb__0))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 56 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isTypeFormName = (fun (name : string) -> ((B_dData_dList.v_memName name) Frontend_dName.v_typeFormNameTypes))

# 61 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isUniverseName = (fun (name : string) -> (name = "Type"))

# 68 "Vuna/Compiler/Loader/Resolve.vuna"
let v_listCtorShortNames = (Vuna_dCore.C_List__x58__x58_ ("Nil", (Vuna_dCore.C_List__x58__x58_ ("Cons", (Vuna_dCore.C_List__x58__x58_ ("::", Vuna_dCore.C_List_Nil))))))

# 71 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isListCtorShortName = (fun (name : string) -> ((B_dData_dList.v_memName name) v_listCtorShortNames))

# 74 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isBuiltinName = (fun (name : string) -> (match (v_builtinArity name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> true
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isDtPreludeName = (fun (name : string) -> ((B_dData_dList.v_memName name) Frontend_dName.v_dtPreludeNames))

# 94 "Vuna/Compiler/Loader/Resolve.vuna"
let v_classImportHint = (fun (mc0 : string) -> (if (mc0 = "Show") then " (class Show is not in scope; add `import Base.Class.Show`)" else (if (mc0 = "Eq") then " (class Eq is not in scope; add `import Base.Class.Eq`)" else (if (mc0 = "Ord") then " (class Ord is not in scope; add `import Base.Class.Ord`)" else (if (mc0 = "show") then " (class method show; add `import Base.Class.Show`)" else (if (mc0 = "eq") then " (class method eq; add `import Base.Class.Eq`)" else (if (mc0 = "neq") then " (class method neq; add `import Base.Class.Eq`)" else (if (mc0 = "lt") then " (class method lt; add `import Base.Class.Ord`)" else (if (mc0 = "le") then " (class method le; add `import Base.Class.Ord`)" else (if (mc0 = "gt") then " (class method gt; add `import Base.Class.Ord`)" else (if (mc0 = "ge") then " (class method ge; add `import Base.Class.Ord`)" else "")))))))))))

# 116 "Vuna/Compiler/Loader/Resolve.vuna"
let v_declValueNames = (fun (d : Frontend_dAst.t_Decl) -> (match d with
  | Frontend_dAst.C_Decl_DFun (dtb__2, dtb__3, dtb__4, dtb__5) -> (Vuna_dCore.C_List__x58__x58_ (dtb__2, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__6, dtb__7, dtb__8, dtb__9) -> (Vuna_dCore.C_List__x58__x58_ (dtb__6, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__10, dtb__11, dtb__12) -> (Vuna_dCore.C_List__x58__x58_ (dtb__10, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__13, dtb__14, dtb__15, dtb__16) -> (Vuna_dCore.C_List__x58__x58_ (dtb__13, Vuna_dCore.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__17, dtb__18, dtb__19, dtb__20) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__31, dtb__32, dtb__33, dtb__34, dtb__35, dtb__36, dtb__37) -> Vuna_dCore.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Loader/Resolve.vuna"
let v_valueNamesOf = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((B_dData_dList.v_concatMap v_declValueNames) decls))

# 139 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorCandsOf = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__43 with
  | Frontend_dAst.C_Decl_DData (dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53, dtb__54) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_ctorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [dtb__45; "."; (Frontend_dAst.v_ctorName c)]) })) dtb__48)) (v_ctorCandsOf dtb__44))
  | Frontend_dAst.C_Decl_DRecord (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59, dtb__60, dtb__61) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__55; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 }, (v_ctorCandsOf dtb__44)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__62, dtb__63, dtb__64) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DExtern (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DSig (dtb__69, dtb__70, dtb__71, dtb__72) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DFun (dtb__73, dtb__74, dtb__75, dtb__76) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DClass (dtb__77, dtb__78, dtb__79, dtb__80, dtb__81) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DInstance (dtb__82, dtb__83, dtb__84, dtb__85) -> (v_ctorCandsOf dtb__44)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Loader/Resolve.vuna"
let v_namespacesOfWithTbl = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) -> (let vals = (v_valueNamesOf decls) in (let cts = (Frontend_dAst.v_ctorsOf decls) in (let tys = (Frontend_dAst.v_typeNamesOf decls) in (let cands = (v_ctorCandsOf decls) in (let openNames = (Loader_dModules.v_openModuleNames imports) in { Loader_dModules.f_Namespaces_nsValues = vals; Loader_dModules.f_Namespaces_nsCtors = cts; Loader_dModules.f_Namespaces_nsTypes = tys; Loader_dModules.f_Namespaces_nsValueSet = (B_dContainer_dHashMap.v_ofNames vals); Loader_dModules.f_Namespaces_nsCtorSet = (B_dContainer_dHashMap.v_ofNames cts); Loader_dModules.f_Namespaces_nsTypeSet = (B_dContainer_dHashMap.v_ofNames tys); Loader_dModules.f_Namespaces_nsCtorCands = cands; Loader_dModules.f_Namespaces_nsModuleTbl = tbl; Loader_dModules.f_Namespaces_nsOpenNames = openNames; Loader_dModules.f_Namespaces_nsOpenIdx = ((Loader_dModules.v_openIndicesOf tbl) openNames); Loader_dModules.f_Namespaces_nsRelease = release; Loader_dModules.f_Namespaces_nsPackage = ""; Loader_dModules.f_Namespaces_nsEntryModule = "" }))))))

# 160 "Vuna/Compiler/Loader/Resolve.vuna"
let v_namespacesOfWith = (fun (release : bool) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) -> ((((v_namespacesOfWithTbl release) (Loader_dModules.v_moduleTblOf modules)) decls) imports))

# 192 "Vuna/Compiler/Loader/Resolve.vuna"
let v_localCtorTargets = (fun (prefix : string) (ns : Loader_dModules.t_Namespaces) (name : string) -> ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_mangle prefix) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) = name))) (ns).Loader_dModules.f_Namespaces_nsCtorCands)))

# 201 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pairExportTarget = (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target)

# 205 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pairIsDataCtor = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_isDataOrRecordCtorTarget modules) (v_pairExportTarget p)))

# 209 "Vuna/Compiler/Loader/Resolve.vuna"
let v_importedCtorTargets = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (openIdx : (string, (string, Loader_dModules.t_ExportEntry Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx openIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) ((B_dData_dList.v_filter (v_pairIsDataCtor modules)) pairs))))))))

# 228 "Vuna/Compiler/Loader/Resolve.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__86, dtb__87) -> true
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorCandidates = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (prefix : string) (ns : Loader_dModules.t_Namespaces) (_uimports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_importedCtorTargets modules) (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (imp : string Vuna_dCore.t_List) -> (let local = (((v_localCtorTargets prefix) ns) name) in (if (if (v_notEmptyList local) then (Vuna_dCore.v_not (v_isListCtorShortName name)) else false) then (Base_dDiagnostic.C_Check_OkC (local)) else (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_nubNames ((B_dData_dList.v_append local) imp)))))))))

# 272 "Vuna/Compiler/Loader/Resolve.vuna"
let v_realModuleName = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((Loader_dModules.v_resolveModuleNameIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> dtb__88
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pathKey = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (String.concat "" [dtb__89; "|"; (Base_dLoc.v_joinDots dtb__90)])
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_memPathKey = (fun (mc0 : string) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__91, dtb__92) -> (if ((v_pathKey dtb__91) = mc0) then true else ((v_memPathKey mc0) dtb__92))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_uniqPathResults = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__93, dtb__94) -> (if ((v_memPathKey (v_pathKey dtb__93)) dtb__94) then (v_uniqPathResults dtb__94) else (Vuna_dCore.C_List__x58__x58_ (dtb__93, (v_uniqPathResults dtb__94))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_commaJoin = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__96 with
  | Vuna_dCore.C_List_Nil -> dtb__95
  | _ -> (String.concat "" [dtb__95; ", "; (v_commaJoin dtb__96)])
)
  | Vuna_dCore.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Loader/Resolve.vuna"
let v_lastSegmentOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 321 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_memberLabel = (fun (mc0 : string) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__99; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__100 } -> (match dtb__100 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__101, dtb__102) -> dtb__101
  | Vuna_dCore.C_List_Nil -> ((v_memberLabel mc0) dtb__98)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Loader/Resolve.vuna"
let v_firstModuleOf = (fun (mc0 : string) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__103 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__105; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__106 } -> dtb__105
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_entryHits = (fun (mc0 : (Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (string) -> Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc3 : string) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__107, dtb__108) -> (match dtb__107 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 } -> (let nd_uscrut11 = dtb__110 in (match nd_uscrut11 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__112 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__111 = mc3) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc1) dtb__109)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match ((mc0 es) mc3) with
  | Vuna_dCore.C_List_Nil -> ((((v_entryHits mc0) mc1) dtb__108) mc3)
  | dtb__113 -> ((Base_dCheck.v_bind ((((v_entryHits mc0) mc1) dtb__108) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__113)) hits)))))
))) else ((((v_entryHits mc0) mc1) dtb__108) mc3))
  | _ -> ((((v_entryHits mc0) mc1) dtb__108) mc3)
)
  | _ -> ((((v_entryHits mc0) mc1) dtb__108) mc3)
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickValueEntries = (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (base : string) -> (match ((Loader_dModules.v_findExportValues es) base) with
  | Vuna_dCore.C_List_Nil -> ((Loader_dModules.v_findExportTypes es) base)
  | dtb__114 -> dtb__114
))

# 355 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickTypeEntries = (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (base : string) -> (match ((Loader_dModules.v_findExportTypes es) base) with
  | Vuna_dCore.C_List_Nil -> ((Loader_dModules.v_findExportValues es) base)
  | dtb__115 -> dtb__115
))

# 401 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__116, dtb__117) -> (if ((Frontend_dAst.v_ctorName dtb__116) = mc0) then true else ((v_anyCtorNamed mc0) dtb__117))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
  | Frontend_dAst.C_Decl_DData (dtb__120, dtb__121, dtb__122, dtb__123, dtb__124, dtb__125, dtb__126, dtb__127, dtb__128, dtb__129) -> (if (((Loader_dModules.v_mangle mc0) dtb__120) = mc1) then (if ((v_anyCtorNamed mc2) dtb__123) then (B_dData_dMaybe.C_Maybe_Just ((((Loader_dModules.v_ctorCanonical mc0) dtb__120) mc2))) else B_dData_dMaybe.C_Maybe_Nothing) else ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119))
  | Frontend_dAst.C_Decl_DRecord (dtb__130, dtb__131, dtb__132, dtb__133, dtb__134, dtb__135, dtb__136) -> (if (if (((Loader_dModules.v_mangle mc0) dtb__130) = mc1) then (dtb__130 = mc2) else false) then (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle mc0) dtb__130))) else ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119))
  | Frontend_dAst.C_Decl_DAxiom (dtb__137, dtb__138, dtb__139) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119)
  | Frontend_dAst.C_Decl_DExtern (dtb__140, dtb__141, dtb__142, dtb__143) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119)
  | Frontend_dAst.C_Decl_DSig (dtb__144, dtb__145, dtb__146, dtb__147) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119)
  | Frontend_dAst.C_Decl_DFun (dtb__148, dtb__149, dtb__150, dtb__151) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119)
  | Frontend_dAst.C_Decl_DClass (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119)
  | Frontend_dAst.C_Decl_DInstance (dtb__157, dtb__158, dtb__159, dtb__160) -> ((((v_ctorTargetInDecls mc0) mc1) mc2) dtb__119)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_findFamilyCtorInModules = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__161, dtb__162) -> (match ((((v_ctorTargetInDecls (Loader_dModules.v_moduleNameOf dtb__161)) mc1) mc2) (Loader_dModules.v_moduleDeclsOf dtb__161)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (B_dData_dMaybe.C_Maybe_Just (dtb__163))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findFamilyCtorInModules dtb__162) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorRelFamily = (fun (prefix : string) (rel : string) -> ((Loader_dModules.v_mangle prefix) (Base_dLoc.v_prefixOfName rel)))

# 418 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorTargetInFamily = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (prefix : string) (ns : Loader_dModules.t_Namespaces) (famTarget : string) (base : string) -> (let nd_uscrut5 = ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) = base) then (((v_ctorRelFamily prefix) (B_dData_dTuple_dOps.v_secondOf p)) = famTarget) else false))) (ns).Loader_dModules.f_Namespaces_nsCtorCands) in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__164, dtb__165) -> (match dtb__164 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__166; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__167 } -> (match dtb__165 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle prefix) dtb__167)))
  | _ -> (((v_findFamilyCtorInModules modules) famTarget) base)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_findFamilyCtorInModules modules) famTarget) base)
)))

# 480 "Vuna/Compiler/Loader/Resolve.vuna"
let v_exportTarget = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 498 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_allEq = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (mc0 = dtb__168) then ((v_allEq mc0) dtb__169) else false)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 493 "Vuna/Compiler/Loader/Resolve.vuna"
let v_allSameTarget = (fun (mc0 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__170, dtb__171) -> ((v_allEq dtb__170) dtb__171)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 484 "Vuna/Compiler/Loader/Resolve.vuna"
let v_uniqueCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (v_allSameTarget ((B_dData_dList.v_map v_exportTarget) (Vuna_dCore.C_List__x58__x58_ (dtb__172, dtb__173)))) then (Base_dDiagnostic.C_Check_OkC ((v_exportTarget dtb__172))) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc1, (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_exportTarget) (Vuna_dCore.C_List__x58__x58_ (dtb__172, dtb__173))))))))))
  | Vuna_dCore.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (mc1))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 504 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorEntryHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : string) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (let nd_uscrut10 = dtb__177 in (match nd_uscrut10 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__179 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__178 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__176)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match ((Loader_dModules.v_findExportCtors es) dtb__178) with
  | Vuna_dCore.C_List_Nil -> (((v_ctorEntryHits mc0) dtb__175) mc2)
  | dtb__180 -> ((Base_dCheck.v_bind (((v_ctorEntryHits mc0) dtb__175) mc2)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__180)) hits)))))
))) else (((v_ctorEntryHits mc0) dtb__175) mc2))
  | _ -> (((v_ctorEntryHits mc0) dtb__175) mc2)
)
  | _ -> (((v_ctorEntryHits mc0) dtb__175) mc2)
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorFamilyEntryOf = (fun (base : string) (parent : string) (x : Loader_dModules.t_ExportEntry) -> (if (if ((x).Loader_dModules.f_ExportEntry_kind = "ctor") then ((x).Loader_dModules.f_ExportEntry_public = base) else false) then ((x).Loader_dModules.f_ExportEntry_parent = parent) else false))

# 524 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorFamilyHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : string) (mc3 : string) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__181, dtb__182) -> (match dtb__181 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 } -> (let nd_uscrut11 = dtb__184 in (match nd_uscrut11 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__185, dtb__186) -> (match dtb__186 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__187, dtb__188) -> (match dtb__188 with
  | Vuna_dCore.C_List_Nil -> (if (if (dtb__185 = mc2) then (dtb__187 = mc3) else false) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__183)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match ((Loader_dModules.v_findExportType es) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (match ((B_dData_dList.v_filter ((v_ctorFamilyEntryOf mc3) (dtb__189).Loader_dModules.f_ExportEntry_target)) es) with
  | Vuna_dCore.C_List__x58__x58_ (dtb__190, dtb__191) -> ((Base_dCheck.v_bind ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = { Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = mc3; Loader_dModules.f_ExportEntry_target = (dtb__190).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (dtb__189).Loader_dModules.f_ExportEntry_target } }, hits))))))
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_moduleDeclsIn mc0) dtb__183)) (fun (ds : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match ((((v_ctorTargetInDecls dtb__183) (dtb__189).Loader_dModules.f_ExportEntry_target) mc3) ds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> ((Base_dCheck.v_bind ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = { Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = mc3; Loader_dModules.f_ExportEntry_target = dtb__192; Loader_dModules.f_ExportEntry_parent = (dtb__189).Loader_dModules.f_ExportEntry_target } }, hits))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
))) else ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3))
  | _ -> ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)
)
  | _ -> ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)
)
  | _ -> ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vuna/Compiler/Loader/Resolve.vuna"
let v_selectorRecordTarget = (fun (prefix : string) (ns : Loader_dModules.t_Namespaces) (head : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) head) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle prefix) head))) else (match ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) head) with
  | Base_dDiagnostic.C_Check_OkC (dtb__193) -> (let nd_uscrut5 = (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) dtb__193)) in (match nd_uscrut5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__195 with
  | Vuna_dCore.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__194))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dDiagnostic.C_Check_ErrC (dtb__196) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 626 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_foldFieldChain = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string Vuna_dCore.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__197, dtb__198) -> (((v_foldFieldChain (Frontend_dAst.C_Expr_EField (mc0, dtb__197, mc2))) dtb__198) mc2)
  | Vuna_dCore.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 605 "Vuna/Compiler/Loader/Resolve.vuna"
let v_dottedFieldSelector = (fun (mc0 : string) (mc1 : Loader_dModules.t_Namespaces) (mc2 : string) (mc3 : string Vuna_dCore.t_List) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__199, dtb__200) -> (match (((v_selectorRecordTarget mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> (B_dData_dMaybe.C_Maybe_Just ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsFieldSel (dtb__201, dtb__199))), mc4))) dtb__200) mc4)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_takeSegs = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__202, dtb__203) -> (if (mc0 <= 0) then Vuna_dCore.C_List_Nil else (Vuna_dCore.C_List__x58__x58_ (dtb__202, ((v_takeSegs (mc0 - 1)) dtb__203))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_longestNamespaceEntryGo = (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (segs : string Vuna_dCore.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Loader_dModules.v_findExportModule es) (Base_dLoc.v_joinDots ((v_takeSegs k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__204).Loader_dModules.f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestNamespaceEntryGo es) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 252 "Vuna/Compiler/Loader/Resolve.vuna"
let v_longestNamespaceEntry = (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) (segs : string Vuna_dCore.t_List) -> (((v_longestNamespaceEntryGo es) segs) (B_dData_dList.v_length segs)))

# 634 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_dropSegs = (fun (mc0 : int) mc1 -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__205, dtb__206) -> (if (mc0 <= 0) then (Vuna_dCore.C_List__x58__x58_ (dtb__205, dtb__206)) else ((v_dropSegs (mc0 - 1)) dtb__206))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_walkNamespacePathsFuel = (fun (fuel : int) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string Vuna_dCore.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "namespace path") else (if (v_notEmptyList segs) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (let nd_uscrut5 = ((v_longestNamespaceEntry es) segs) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> ((((v_walkNamespacePathsFuel (fuel - 1)) tbl) dtb__208) ((v_dropSegs dtb__209) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = segs }))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = segs })))))

# 234 "Vuna/Compiler/Loader/Resolve.vuna"
let v_walkNamespacePaths = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string Vuna_dCore.t_List) -> ((((v_walkNamespacePathsFuel (1 + (B_dData_dList.v_length segs))) tbl) m) segs))

# 293 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_walkNamespaceCandidates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string Vuna_dCore.t_List) (mc2 : string Vuna_dCore.t_List) (mc3 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__210, dtb__211) -> ((Base_dCheck.v_bind (((v_walkNamespacePaths mc0) dtb__210) mc2)) (fun (p : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> ((((v_walkNamespaceCandidates mc0) dtb__211) mc2) (Vuna_dCore.C_List__x58__x58_ (p, mc3)))))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolvePathPrefixesTry = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (segs : string Vuna_dCore.t_List) (n : int) -> (if (n < 1) then (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) else (match ((Loader_dModules.v_qualifierCandidates imports) (Base_dLoc.v_joinDots ((v_takeSegs n) segs))) with
  | Vuna_dCore.C_List_Nil -> ((((v_resolvePathPrefixesTry tbl) imports) segs) (n - 1))
  | dtb__212 -> ((Base_dCheck.v_bind ((((v_walkNamespaceCandidates tbl) ((B_dData_dList.v_map (v_realModuleName tbl)) dtb__212)) ((v_dropSegs n) segs)) Vuna_dCore.C_List_Nil)) (fun (rs : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match (v_uniqPathResults rs) with
  | Vuna_dCore.C_List_Nil -> ((((v_resolvePathPrefixesTry tbl) imports) segs) (n - 1))
  | dtb__213 -> (Base_dDiagnostic.C_Check_OkC (dtb__213))
)))
)))

# 266 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolvePathPrefixes = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (segs : string Vuna_dCore.t_List) -> ((((v_resolvePathPrefixesTry tbl) imports) segs) ((B_dData_dList.v_length segs) - 1)))

# 361 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveQualified = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (label : string) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match ps with
  | Vuna_dCore.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((v_entryHits v_pickValueEntries) tbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match hits with
  | Vuna_dCore.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "value") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
))))

# 638 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_pathEntryHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc2 : string) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__214, dtb__215) -> (match dtb__214 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__216; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__217 } -> (let nd_uscrut10 = dtb__217 in (match nd_uscrut10 with
  | Vuna_dCore.C_List_Nil -> (((v_pathEntryHits mc0) dtb__215) mc2)
  | Vuna_dCore.C_List__x58__x58_ (dtb__218, dtb__219) -> (match dtb__219 with
  | Vuna_dCore.C_List_Nil -> (if (dtb__218 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__216)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match ((v_pickValueEntries es) mc2) with
  | Vuna_dCore.C_List_Nil -> (((v_pathEntryHits mc0) dtb__215) mc2)
  | dtb__220 -> ((Base_dCheck.v_bind (((v_pathEntryHits mc0) dtb__215) mc2)) (fun (hits : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_exportTarget e); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil })) dtb__220)) hits)))))
))) else (((v_pathEntryHits mc0) dtb__215) mc2))
  | _ -> (if (dtb__218 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__216)) (fun (es : Loader_dModules.t_ExportEntry Vuna_dCore.t_List) -> (match ((Loader_dModules.v_findExportValues es) mc2) with
  | Vuna_dCore.C_List_Nil -> (((v_pathEntryHits mc0) dtb__215) mc2)
  | dtb__221 -> ((Base_dCheck.v_bind (((v_pathEntryHits mc0) dtb__215) mc2)) (fun (hits : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_exportTarget e); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 })) dtb__221)) hits)))))
))) else (((v_pathEntryHits mc0) dtb__215) mc2))
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_uniqPathTargets = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__222, dtb__223) -> (if ((v_memPathKey (v_pathKey dtb__222)) dtb__223) then (v_uniqPathTargets dtb__223) else (Vuna_dCore.C_List__x58__x58_ (dtb__222, (v_uniqPathTargets dtb__223))))
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 686 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_allEmptyTails = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__224, dtb__225) -> (match dtb__224 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__226; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__227 } -> (match dtb__227 with
  | Vuna_dCore.C_List_Nil -> (v_allEmptyTails dtb__225)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 693 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isEmptyPaths = (fun mc0 -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__228, dtb__229) -> false
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedTypeTargetOnly = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (label : string) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (v_isEmptyPaths ps) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (name))) name) else ((Base_dCheck.v_bind ((((v_entryHits v_pickTypeEntries) tbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match hits with
  | Vuna_dCore.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))))))

# 427 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeTarget = (fun (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (match (Base_dIntrinsics.v_intrinsicTypeTarget name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (Base_dDiagnostic.C_Check_OkC (dtb__230))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dIntrinsics.v_isIntrinsicTypeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isTypeFormName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (Base_dLoc.v_containsDot name) then ((((v_resolveDottedTypeTargetOnly (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) name) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownType (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))))
  | _ -> failwith "DT: impossible branch"
)))

# 466 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveFamilyQualifiedCtor = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (let famName = (Base_dLoc.v_prefixOfName name) in (let base = (Base_dLoc.v_lastSeg name) in ((Base_dCheck.v_bind (((((v_resolveTypeTarget label) prefix) ns) imports) famName)) (fun (famTarget : string) -> (match (((((v_ctorTargetInFamily modules) prefix) ns) famTarget) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (Base_dDiagnostic.C_Check_OkC (dtb__231))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeHasNoConstructor (famName, base))) famName) base)
  | _ -> failwith "DT: impossible branch"
))))))

# 549 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtorDotted = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes (ns).Loader_dModules.f_Namespaces_nsModuleTbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (v_isEmptyPaths ps) then ((((((v_resolveFamilyQualifiedCtor modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind (((v_ctorEntryHits (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (v_notEmptyList hits) then (((v_uniqueCtorTarget label) ((v_memberLabel name) ps)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hits)) else ((Base_dCheck.v_bind ((((v_ctorFamilyHits (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps)) (v_lastSegmentOf name))) (fun (familyHits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match familyHits with
  | Vuna_dCore.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "constructor") (v_lastSegmentOf name)) familyHits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))))))))

# 669 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveQualifiedPath = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_ulabel : string) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (segs : string Vuna_dCore.t_List) (n : int) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) ((v_takeSegs n) segs))) (fun (ps : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (v_isEmptyPaths ps) then (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)) else ((Base_dCheck.v_bind (((v_pathEntryHits tbl) ps) ((v_memberLabel "") ps))) (fun (hits : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let nd_uscrut8 = (v_uniqPathTargets hits) in (match nd_uscrut8 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__232, dtb__233) -> (match dtb__232 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__234; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__235 } -> (match dtb__235 with
  | Vuna_dCore.C_List_Nil -> (match dtb__233 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar (dtb__234, sp))))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (((v_memberLabel "") ps), (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8))))) ((v_memberLabel "") ps)) (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8)))
)
  | _ -> (match dtb__233 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__234, sp))) dtb__235) sp)))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (((v_memberLabel "") ps), (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8))))) ((v_memberLabel "") ps)) (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8)))
)
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel "") ps), ((v_firstModuleOf "") ps)))) ((v_memberLabel "") ps)) ((v_firstModuleOf "") ps))
  | _ -> failwith "DT: impossible branch"
))))))))

# 753 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_valuePairTargets = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__236, dtb__237) -> (match dtb__236 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__238; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__239 } -> (let isCtor = (if ((dtb__239).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((Loader_dModules.v_isDataOrRecordCtorTarget mc0) (dtb__239).Loader_dModules.f_ExportEntry_target)) in (if isCtor then ((v_valuePairTargets mc0) dtb__237) else (Vuna_dCore.C_List__x58__x58_ ((dtb__239).Loader_dModules.f_ExportEntry_target, ((v_valuePairTargets mc0) dtb__237)))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickValueOrOver = (fun (name : string) (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (let nd_uscrut2 = (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)) in (match nd_uscrut2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__240, dtb__241) -> (match dtb__241 with
  | Vuna_dCore.C_List_Nil -> dtb__240
  | _ -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, nd_uscrut2)))
)
  | Vuna_dCore.C_List_Nil -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, Vuna_dCore.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)))

# 769 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickCtorOrOver = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__242, dtb__243) -> (match dtb__243 with
  | Vuna_dCore.C_List_Nil -> dtb__242
  | _ -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc0, mc1)))
)
  | Vuna_dCore.C_List_Nil -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc0, Vuna_dCore.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 777 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtor = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_macroRefTarget name))) else (if (Base_dLoc.v_containsDot name) then ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind (((((v_ctorCandidates modules) prefix) ns) imports) name)) (fun (cands : string Vuna_dCore.t_List) -> (match cands with
  | Vuna_dCore.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsCtorSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dIntrinsics.v_isIntrinsicName name) then (Base_dDiagnostic.C_Check_OkC (name)) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage ((Base_dLoc.v_suggest name) (ns).Loader_dModules.f_Namespaces_nsCtors))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)))))
)))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) cands)))
))))))

# 802 "Vuna/Compiler/Loader/Resolve.vuna"
let v_checkBinder = (fun (_ulabel : string) (name : string) -> (if (Base_dLoc.v_containsDot name) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidVariableName (name))) name) else (Base_dDiagnostic.C_Check_OkC (name))))

# 806 "Vuna/Compiler/Loader/Resolve.vuna"
let v_checkTopName = (fun (_ulabel : string) (name : string) -> (if (name = "_") then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTopLevelName ("_"))) "_") else (if (Base_dLoc.v_containsDot name) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTopLevelName (name))) name) else (Base_dDiagnostic.C_Check_OkC (name)))))

# 812 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTopName = (fun (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))))))

# 819 "Vuna/Compiler/Loader/Resolve.vuna"
let v_mangleEntryValue = (fun (entryModule : string) (prefix : string) (name : string) -> (if (if (if (entryModule <> "") then (prefix = entryModule) else false) then (name = "main") else false) then name else ((Loader_dModules.v_mangle prefix) name)))

# 823 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTopValueName = (fun (ns : Loader_dModules.t_Namespaces) (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) name))))))

# 999 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_templateChunks = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_InterpPart Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__244, dtb__245) -> (match dtb__244 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__246) -> (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_interpMethodName, (Frontend_dAst.v_exprRef dtb__246))), (Vuna_dCore.C_List__x58__x58_ (dtb__246, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_exprRef dtb__246))), ((v_templateChunks mc0) dtb__245)))
  | Frontend_dAst.C_InterpPart_IPText (dtb__247) -> (if (dtb__247 = "") then ((v_templateChunks mc0) dtb__245) else (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__247, mc0)), ((v_templateChunks mc0) dtb__245))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1006 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_concatLeft = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__248, dtb__249) -> (((v_concatLeft mc0) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc0)), (Vuna_dCore.C_List__x58__x58_ (mc1, (Vuna_dCore.C_List__x58__x58_ (dtb__248, Vuna_dCore.C_List_Nil)))), mc0))) dtb__249)
  | Vuna_dCore.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 993 "Vuna/Compiler/Loader/Resolve.vuna"
let v_lowerTemplate = (fun (sp : Frontend_dAst.t_NodeRef) (parts : Frontend_dAst.t_InterpPart Vuna_dCore.t_List) -> (match ((v_templateChunks sp) parts) with
  | Vuna_dCore.C_List_Nil -> (Frontend_dAst.C_Expr_EStr ("", sp))
  | Vuna_dCore.C_List__x58__x58_ (dtb__250, dtb__251) -> (((v_concatLeft sp) dtb__250) dtb__251)
  | _ -> failwith "DT: impossible branch"
))

# 1014 "Vuna/Compiler/Loader/Resolve.vuna"
let v_checkDebugConstruct = (fun (release : bool) (sp : Frontend_dAst.t_NodeRef) (name : string) (resolved : string) (scope : string Vuna_dCore.t_List) -> (if release then (if (Base_dIntrinsics.v_isDebugOnlyName resolved) then (if ((B_dData_dList.v_memName name) scope) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp)))) else (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dElab.C_TcError_DebugConstructInRelease (resolved))) resolved)) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp))))) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp))))))

# 1047 "Vuna/Compiler/Loader/Resolve.vuna"
let v_modulePackageIn = (fun (ns : Loader_dModules.t_Namespaces) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsModuleTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (Loader_dModules.v_modulePackageOf dtb__252)
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1040 "Vuna/Compiler/Loader/Resolve.vuna"
let v_unitPackage = (fun (ns : Loader_dModules.t_Namespaces) (unitName : string) -> (if (((v_modulePackageIn ns) unitName) = "") then (ns).Loader_dModules.f_Namespaces_nsPackage else (let pkg = ((v_modulePackageIn ns) unitName) in pkg)))

# 1056 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isParserSyntaxName = (fun (name : string) -> (match (Frontend_dReserved.v_classify name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__253) -> (Frontend_dReserved.v_isParserSurface dtb__253)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (name = Frontend_dReserved.v_handleOpBinderName) then true else (name = Frontend_dReserved.v_handleOpIndexBinderName))
  | _ -> failwith "DT: impossible branch"
))

# 1034 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isAllowedInternalName = (fun (ns : Loader_dModules.t_Namespaces) (unitName : string) (name : string) -> (if (Frontend_dName.v_allowsInternalNames ((v_unitPackage ns) unitName)) then true else (v_isParserSyntaxName name)))

# 836 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolvePatAlg = (fun (_ufuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) -> { Frontend_dAstWalk.f_PatAlg_paVar = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((v_checkBinder label) name))) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (name, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (name, Vuna_dCore.C_List_Nil)) }))))); Frontend_dAstWalk.f_PatAlg_paWild = (fun (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild (sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paInt = (fun (n : int) (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (n, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paStr = (fun (str : string) (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (str, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paAs = (fun (name : string) (inner : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) (sp : Frontend_dAst.t_NodeRef) -> (match inner with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__254; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__255 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, dtb__254, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ (name, dtb__255)) }))
  | _ -> failwith "DT: impossible branch"
)); Frontend_dAstWalk.f_PatAlg_paCon = (fun (name : string) (parts : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify name) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (match dtb__256 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) "MkUnit"))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, Vuna_dCore.C_List_Nil, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))))
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__257) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) (Base_dTupleArity.v_tupleCtorName dtb__257)))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))
  | _ -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (if (((v_isAllowedInternalName ns) prefix) name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))))
)
  | _ -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (if (((v_isAllowedInternalName ns) prefix) name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))))
))); Frontend_dAstWalk.f_PatAlg_paRecord = (fun (name : string) (fields : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) fields), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) fields) })) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) fields), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) fields) })))))) })

# 829 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolvePattern = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Frontend_dAstWalk.v_foldPatAlg ((((((v_resolvePatAlg fuel) modules) label) prefix) ns) imports)) pat)))

# 891 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveLocalPats = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc6 : Frontend_dAst.t_Pat Vuna_dCore.t_List) -> (match mc6 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__258, dtb__259) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind (((((((v_resolvePattern (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__258)) (fun (p : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__260; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__261 } -> ((Base_dCheck.v_bind (((((((v_resolveLocalPats (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__259)) (fun (r : (Frontend_dAst.t_Pat Vuna_dCore.t_List, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__262; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__263 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ (dtb__260, dtb__262)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__261) dtb__263) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil })))
  | _ -> failwith "DT: impossible branch"
))

# 956 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_collectRecBinds = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc5 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (match mc5 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__264, dtb__265) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) (dtb__264).Frontend_dAst.f_Binding_bindPat)) (fun (pr : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__266; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__267 } -> ((Base_dCheck.v_bind ((((((v_collectRecBinds mc0) mc1) mc2) mc3) mc4) dtb__265)) (fun (r : (string Vuna_dCore.t_List, Frontend_dAst.t_Binding Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__268; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__269 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__267) dtb__268); B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__266; Frontend_dAst.f_Binding_bindValue = (dtb__264).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (dtb__264).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__264).Frontend_dAst.f_Binding_bindRef }, dtb__269)) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1065 "Vuna/Compiler/Loader/Resolve.vuna"
let v_hiddenRef = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> (let stripped = (((B_dData_dString.v_substring 1) (bi_natFromInt (String.length name))) name) in (match (Base_dIntrinsics.v_findIntrinsic stripped) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__270) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (stripped, sp))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("hidden reference to unknown intrinsic " ^ stripped))
  | _ -> failwith "DT: impossible branch"
)))

# 1076 "Vuna/Compiler/Loader/Resolve.vuna"
let v_normalizeSyntaxNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__271, dtb__272, dtb__273) -> (match dtb__271 with
  | Frontend_dAst.C_Expr_EVar (dtb__274, dtb__275) -> (let nd_uscrut6 = (Frontend_dReserved.v_classify dtb__274) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> (match dtb__276 with
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__277) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Base_dTupleArity.v_tupleCtorName dtb__277), dtb__275)), dtb__272, dtb__273))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__278, dtb__279) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__278) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__280) -> (match dtb__280 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar ("MkUnit", dtb__279))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1164 "Vuna/Compiler/Loader/Resolve.vuna"
let v_doBindNameCandidates = (Vuna_dCore.C_List__x58__x58_ (">>=", (Vuna_dCore.C_List__x58__x58_ ("bind", Vuna_dCore.C_List_Nil))))

# 1248 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtorDecl = (fun (label : string) (prefix : string) (dname : string) (ctor : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) ctor)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ((((Loader_dModules.v_ctorCanonical prefix) dname) ctor))))))

# 1254 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isLowerTypeName = (fun (name : string) -> (match (Vuna_dCore.dtp_unpack name) with
  | Vuna_dCore.C_List_Nil -> false
  | Vuna_dCore.C_List__x58__x58_ (dtb__281, dtb__282) -> (Frontend_dLexer.v_isLowerChar dtb__281)
  | _ -> failwith "DT: impossible branch"
))

# 1260 "Vuna/Compiler/Loader/Resolve.vuna"
let v_startsUpperName = (fun (name : string) -> (match (Vuna_dCore.dtp_unpack name) with
  | Vuna_dCore.C_List_Nil -> false
  | Vuna_dCore.C_List__x58__x58_ (dtb__283, dtb__284) -> (if (dtb__283 >= 65) then (dtb__283 <= 90) else false)
  | _ -> failwith "DT: impossible branch"
))

# 1306 "Vuna/Compiler/Loader/Resolve.vuna"
let v_localCtorResult = (fun (_ulabel : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (name : string) -> (let nd_uscrut4 = (((v_localCtorTargets prefix) ns) name) in (match nd_uscrut4 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__285, dtb__286) -> (match dtb__286 with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__285))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames nd_uscrut4))))))
)
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 1314 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveLowerTypeName = (fun (_umodules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (_uimports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else ((Base_dCheck.v_bind ((((v_localCtorResult label) prefix) ns) name)) (fun (mc : string B_dData_dMaybe.t_Maybe) -> (match mc with
  | B_dData_dMaybe.C_Maybe_Just (dtb__287) -> (Base_dDiagnostic.C_Check_OkC (dtb__287))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingValueFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (vp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match vp with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (cp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match cp with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (tp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match tp with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) tp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) cp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) vp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> failwith "DT: impossible branch"
)))))

# 1370 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedTypeName = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes (ns).Loader_dModules.f_Namespaces_nsModuleTbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (if (v_isEmptyPaths ps) then ((((((v_resolveFamilyQualifiedCtor modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind ((((v_entryHits v_pickTypeEntries) (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match hits with
  | Vuna_dCore.C_List_Nil -> (match ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__288) -> (Base_dDiagnostic.C_Check_OkC (dtb__288))
  | Base_dDiagnostic.C_Check_ErrC (dtb__289) -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))))))

# 1345 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveNonLowerTypeName = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> ((Base_dCheck.v_bind ((((v_localCtorResult label) prefix) ns) name)) (fun (mc : string B_dData_dMaybe.t_Maybe) -> (match mc with
  | B_dData_dMaybe.C_Maybe_Just (dtb__290) -> (Base_dDiagnostic.C_Check_OkC (dtb__290))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((((((v_resolveDottedTypeName modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (match ((((((v_resolveCtor modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__291) -> (Base_dDiagnostic.C_Check_OkC (dtb__291))
  | Base_dDiagnostic.C_Check_ErrC (dtb__292) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (Base_dDiagnostic.C_Check_ErrC (dtb__292)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))
  | _ -> failwith "DT: impossible branch"
))))

# 1295 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeName = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (match (Base_dIntrinsics.v_intrinsicTypeTarget name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__293) -> (Base_dDiagnostic.C_Check_OkC (dtb__293))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dIntrinsics.v_isIntrinsicTypeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isTypeFormName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isLowerTypeName name) then ((((((v_resolveLowerTypeName modules) label) prefix) ns) imports) name) else ((((((v_resolveNonLowerTypeName modules) label) prefix) ns) imports) name))))
  | _ -> failwith "DT: impossible branch"
)))

# 1281 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveRecordDeriving = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (name : string) -> (if (name = Loader_dSelectors.v_selectorDerivingName) then (Base_dDiagnostic.C_Check_OkC (name)) else ((((((v_resolveTypeName modules) label) prefix) ns) imports) name)))

# 1288 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDataDeriving = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (dname : string) (name : string) -> (if (name = Loader_dSelectors.v_selectorDerivingName) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_SelectorNotRecord (dname))) dname) else ((((((v_resolveTypeName modules) label) prefix) ns) imports) name)))

# 1447 "Vuna/Compiler/Loader/Resolve.vuna"
let v_constraintHeadOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__294, dtb__295) -> (B_dData_dMaybe.C_Maybe_Just (dtb__294))
  | Frontend_dAst.C_Expr_EApp (dtb__296, dtb__297, dtb__298) -> (match dtb__296 with
  | Frontend_dAst.C_Expr_EVar (dtb__299, dtb__300) -> (B_dData_dMaybe.C_Maybe_Just (dtb__299))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1459 "Vuna/Compiler/Loader/Resolve.vuna"
let v_normalizeTypeSyntaxNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__301, dtb__302, dtb__303) -> (match dtb__301 with
  | Frontend_dAst.C_Expr_EVar (dtb__304, dtb__305) -> (let nd_uscrut6 = (Frontend_dReserved.v_classify dtb__304) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__306) -> (match dtb__306 with
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__307) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Base_dTupleArity.v_tupleCtorName dtb__307), dtb__305)), dtb__302, dtb__303))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__308, dtb__309) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__308) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__310) -> (match dtb__310 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar ("Unit", dtb__309))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1517 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeTopName = (fun (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))))))

# 1631 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isLowerIdent = (fun (n : string) -> (Frontend_dName.v_isLowerName n))

# 1625 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_exprLowerNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__311, dtb__312, dtb__313) -> ((B_dData_dList.v_append (v_exprLowerNames dtb__311)) ((B_dData_dList.v_concatMap v_exprLowerNames) dtb__312))
  | Frontend_dAst.C_Expr_EVar (dtb__314, dtb__315) -> (if (v_isLowerIdent dtb__314) then (Vuna_dCore.C_List__x58__x58_ (dtb__314, Vuna_dCore.C_List_Nil)) else Vuna_dCore.C_List_Nil)
  | _ -> Vuna_dCore.C_List_Nil
))

# 1634 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_scopeNamesOf = (fun (mc0 : string) (mc1 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__316 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__318; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__319 } -> (if (dtb__318 = mc0) then dtb__319 else ((v_scopeNamesOf mc0) dtb__317))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1657 "Vuna/Compiler/Loader/Resolve.vuna"
let v_tyShape = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EDo (dtb__320, dtb__321) -> "do"
  | Frontend_dAst.C_Expr_EIf (dtb__322, dtb__323, dtb__324, dtb__325) -> "if"
  | Frontend_dAst.C_Expr_ECase (dtb__326, dtb__327, dtb__328) -> "case"
  | Frontend_dAst.C_Expr_ELet (dtb__329, dtb__330, dtb__331, dtb__332) -> "let"
  | Frontend_dAst.C_Expr_ELam (dtb__333, dtb__334, dtb__335) -> "lam"
  | Frontend_dAst.C_Expr_EFloat (dtb__336, dtb__337) -> "float"
  | Frontend_dAst.C_Expr_EStr (dtb__338, dtb__339) -> "str"
  | Frontend_dAst.C_Expr_EInt (dtb__340, dtb__341) -> "int"
  | Frontend_dAst.C_Expr_EApp (dtb__342, dtb__343, dtb__344) -> "app"
  | Frontend_dAst.C_Expr_EVar (dtb__345, dtb__346) -> ("var " ^ dtb__345)
  | _ -> "other"
))

# 1481 "Vuna/Compiler/Loader/Resolve.vuna"
let v_invalidTypeExpr = (fun (ty : Frontend_dAst.t_Expr) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan ty))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTypeExpression ((v_tyShape ty)))) (v_tyShape ty))))

# 1673 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorPairTargets = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__347, dtb__348) -> (match dtb__347 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__349; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__350 } -> (let isCtor = (if ((dtb__350).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((Loader_dModules.v_isDataOrRecordCtorTarget mc0) (dtb__350).Loader_dModules.f_ExportEntry_target)) in (if isCtor then (Vuna_dCore.C_List__x58__x58_ ((dtb__350).Loader_dModules.f_ExportEntry_target, ((v_ctorPairTargets mc0) dtb__348))) else ((v_ctorPairTargets mc0) dtb__348)))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 704 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveGlobal = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (name : string) -> (if ((B_dData_dList.v_memName name) scope) then (Base_dDiagnostic.C_Check_OkC (name)) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) name))) else (match (((v_localCtorTargets prefix) ns) name) with
  | Vuna_dCore.C_List__x58__x58_ (dtb__351, dtb__352) -> ((Base_dCheck.v_bind (((((v_ctorCandidates modules) prefix) ns) imports) name)) (fun (cands : string Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) cands)))))
  | Vuna_dCore.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsCtorSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dLoc.v_containsDot name) then ((((v_resolveQualified (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) name) else (match (Base_dIntrinsics.v_intrinsicTypeTarget name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__353) -> (Base_dDiagnostic.C_Check_OkC (dtb__353))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (v_isBuiltinName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isDtPreludeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingValueFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match pairs with
  | Vuna_dCore.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (tpairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match tpairs with
  | Vuna_dCore.C_List_Nil -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage ((Base_dLoc.v_suggest name) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsValues) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsCtors) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsTypes) scope)))))) ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage (v_classImportHint name))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (name))) name))))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) tpairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))
  | _ -> (match ((v_ctorPairTargets modules) pairs) with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((v_pickValueOrOver name) pairs)))
  | dtb__354 -> (match ((v_valuePairTargets modules) pairs) with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames dtb__354))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)))))))
)
)
)))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))

# 572 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedExpr = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (name : string) (sp : Frontend_dAst.t_NodeRef) -> (let segs = (Base_dLoc.v_splitOnDot name) in (match segs with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.v_icInternal "empty dotted name")
  | Vuna_dCore.C_List__x58__x58_ (dtb__355, dtb__356) -> (if ((B_dData_dList.v_memName dtb__355) scope) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__355, sp))) dtb__356) sp))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveQualifiedPath (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) segs) (B_dData_dList.v_length segs)) sp))) (fun (q : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match q with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (Base_dDiagnostic.C_Check_OkC (dtb__357))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) dtb__355) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) dtb__355), sp))) dtb__356) sp))) else (if (v_isBuiltinName dtb__355) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__355, sp))) dtb__356) sp))) else (if (v_startsUpperName dtb__355) then (match ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__358) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__358, sp))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__359) -> (match (((((v_dottedFieldSelector prefix) ns) dtb__355) dtb__356) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__360) -> (Base_dDiagnostic.C_Check_OkC (dtb__360))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (dtb__355))) dtb__355))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) (((((((v_resolveGlobal modules) label) prefix) ns) imports) scope) dtb__355))) (fun (n : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (n, sp))) dtb__356) sp))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1173 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveDoBindTry = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc6 : string Vuna_dCore.t_List) (mc7 : string Vuna_dCore.t_List) -> (match mc7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__361, dtb__362) -> (match dtb__362 with
  | Vuna_dCore.C_List_Nil -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan mc0)) (((((((v_resolveGlobal mc1) mc2) mc3) mc4) mc5) mc6) dtb__361))
  | _ -> (match (((((((v_resolveGlobal mc1) mc2) mc3) mc4) mc5) mc6) dtb__361) with
  | Base_dDiagnostic.C_Check_OkC (dtb__363) -> (Base_dDiagnostic.C_Check_OkC (dtb__363))
  | Base_dDiagnostic.C_Check_ErrC (dtb__364) -> ((((((((v_resolveDoBindTry mc0) mc1) mc2) mc3) mc4) mc5) mc6) dtb__362)
  | _ -> failwith "DT: impossible branch"
)
)
  | Vuna_dCore.C_List_Nil -> (((Base_dErrorCatalog_dResolve.v_rnAt1 mc0) (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (">>="))) ">>=")
  | _ -> failwith "DT: impossible branch"
))

# 1167 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDoBind = (fun (blockSpan : Base_dLoc.t_Span) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) -> ((((((((v_resolveDoBindTry blockSpan) modules) label) prefix) ns) imports) scope) v_doBindNameCandidates))

# 1423 "Vuna/Compiler/Loader/Resolve.vuna"
let v_typeProjectionBase = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (bound : string Vuna_dCore.t_List) (head : string) -> (match (((((((v_resolveGlobal modules) label) prefix) ns) imports) bound) head) with
  | Base_dDiagnostic.C_Check_OkC (dtb__365) -> dtb__365
  | Base_dDiagnostic.C_Check_ErrC (dtb__366) -> head
  | _ -> failwith "DT: impossible branch"
))

# 1402 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedTypeExpr = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (bound : string Vuna_dCore.t_List) (name : string) (sp : Frontend_dAst.t_NodeRef) -> (match (Base_dLoc.v_splitOnDot name) with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.v_icInternal "empty dotted name")
  | Vuna_dCore.C_List__x58__x58_ (dtb__367, dtb__368) -> (if ((B_dData_dList.v_memName dtb__367) bound) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__367, sp))) dtb__368) sp))) else (if (v_isLowerTypeName dtb__367) then (match (((((v_dottedFieldSelector prefix) ns) dtb__367) dtb__368) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__369) -> (Base_dDiagnostic.C_Check_OkC (dtb__369))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((((((((v_typeProjectionBase modules) label) prefix) ns) imports) bound) dtb__367), sp))) dtb__368) sp)))
  | _ -> failwith "DT: impossible branch"
) else (match ((((((v_resolveTypeName modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__370) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__370, sp))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__371) -> (match (((((v_dottedFieldSelector prefix) ns) dtb__367) dtb__368) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (Base_dDiagnostic.C_Check_OkC (dtb__372))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) (Base_dDiagnostic.C_Check_ErrC (dtb__371)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 1470 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveTypeExprScoped = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (bound : string Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match (v_normalizeTypeSyntaxNames ty) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__373) -> ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtb__373)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveTypeExprScopedRaw fuel) modules) label) prefix) ns) imports) bound) ty)
  | _ -> failwith "DT: impossible branch"
)))
# 1487 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveTypeExprScopedRaw = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (bound : string Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut8 = ty in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EPi (dtb__374, dtb__375, dtb__376, dtb__377, dtb__378, dtb__379) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtb__377)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) (Vuna_dCore.C_List__x58__x58_ (dtb__374, bound))) dtb__378)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__374, dtb__375, dtb__376, dom2, cod2, dtb__379))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__380, dtb__381, dtb__382) -> (match dtb__380 with
  | Frontend_dAst.C_Expr_EVar (dtb__383, dtb__384) -> (if (v_isUniverseName dtb__383) then (Base_dDiagnostic.C_Check_OkC (ty)) else ((((((((((v_resolveTypeApp fuel) modules) label) prefix) ns) imports) bound) dtb__380) dtb__381) dtb__382))
  | _ -> ((((((((((v_resolveTypeApp fuel) modules) label) prefix) ns) imports) bound) dtb__380) dtb__381) dtb__382)
)
  | Frontend_dAst.C_Expr_EVar (dtb__385, dtb__386) -> (if ((B_dData_dList.v_memName dtb__385) bound) then (Base_dDiagnostic.C_Check_OkC (ty)) else (if (Frontend_dReserved.v_isMacroRefName dtb__385) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_macroRefTarget dtb__385), dtb__386)))) else (if (Frontend_dReserved.v_isMacroSyntaxName dtb__385) then (Base_dDiagnostic.v_icInternal ("unexpanded macro invocation " ^ dtb__385)) else (if (Frontend_dReserved.v_isInternalSyntaxName dtb__385) then (if (((v_isAllowedInternalName ns) prefix) dtb__385) then (Base_dDiagnostic.C_Check_OkC (ty)) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__386))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownType (dtb__385))) dtb__385))) else (if (Base_dLoc.v_containsDot dtb__385) then ((((((((v_resolveDottedTypeExpr modules) label) prefix) ns) imports) bound) dtb__385) dtb__386) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__386))) ((((((v_resolveTypeName modules) label) prefix) ns) imports) dtb__385))) (fun (n : string) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (n, dtb__386)))))))))))
  | Frontend_dAst.C_Expr_EStr (dtb__387, dtb__388) -> (Base_dDiagnostic.C_Check_OkC (ty))
  | Frontend_dAst.C_Expr_EInt (dtb__389, dtb__390) -> (Base_dDiagnostic.C_Check_OkC (ty))
  | _ -> (v_invalidTypeExpr ty)
))))
# 1511 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveTypeApp = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (bound : string Vuna_dCore.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr Vuna_dCore.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) fn)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (dtv : Frontend_dAst.t_Expr) -> ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtv))) args)) (fun (args2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, sp)))))))))

# 1438 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveConstraintExprScoped = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (bound : string Vuna_dCore.t_List) (cx : Frontend_dAst.t_Expr) -> (match (v_constraintHeadOf cx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (match ((((((v_resolveTypeName modules) label) prefix) ns) imports) dtb__391) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__392) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan cx))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownClass (dtb__391))) dtb__391))
  | Base_dDiagnostic.C_Check_OkC (dtb__393) -> ((((((((v_resolveTypeExprScoped v_resolveFuelBound) modules) label) prefix) ns) imports) bound) cx)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveTypeExprScoped v_resolveFuelBound) modules) label) prefix) ns) imports) bound) cx)
  | _ -> failwith "DT: impossible branch"
))

# 861 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveBindingSig = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc6 : string Vuna_dCore.t_List) (mc7 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__394).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped mc1) mc2) mc3) mc4) mc5) mc6) cx))) (dtb__394).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = ty2; Frontend_dAst.f_BindingSig_sigRef = (dtb__394).Frontend_dAst.f_BindingSig_sigRef }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 869 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveBindingValue = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc6 : string Vuna_dCore.t_List) (mc7 : Frontend_dAst.t_BindingValue) -> (match mc7 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__395) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (c : Frontend_dAst.t_LocalClause) -> ((((((((v_resolveLocalClause (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) c))) dtb__395)) (fun (cs : Frontend_dAst.t_LocalClause Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cs))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__396) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__396)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))
# 880 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveLocalClause = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (clause : Frontend_dAst.t_LocalClause) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind (((((((v_resolveLocalPats (fuel - 1)) modules) label) prefix) ns) imports) (clause).Frontend_dAst.f_LocalClause_lcPats)) (fun (p : (Frontend_dAst.t_Pat Vuna_dCore.t_List, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__397; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__398 } -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__398) scope)) (clause).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_LocalClause_lcPats = dtb__397; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (clause).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (clause).Frontend_dAst.f_LocalClause_lcHead }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 909 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveLet = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (rec_u : bool) (binds : Frontend_dAst.t_Binding Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (if rec_u then (((((((((v_resolveRecLet (fuel - 1)) modules) label) prefix) ns) imports) scope) binds) body) else (((((((((v_resolveLetSeq (fuel - 1)) modules) label) prefix) ns) imports) scope) binds) body))))
# 918 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveLetSeq = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (binds : Frontend_dAst.t_Binding Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match binds with
  | Vuna_dCore.C_List_Nil -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = b }))))
  | Vuna_dCore.C_List__x58__x58_ (dtb__399, dtb__400) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__399).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__399).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) (dtb__399).Frontend_dAst.f_Binding_bindPat)) (fun (p : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__401; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__402 } -> ((Base_dCheck.v_bind (((((((((v_resolveLetSeq (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__402) scope)) dtb__400) body)) (fun (r : (Frontend_dAst.t_Binding Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__403; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__404 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__401; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__399).Frontend_dAst.f_Binding_bindRef }, dtb__403)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__404 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 944 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveRecLet = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (binds : Frontend_dAst.t_Binding Vuna_dCore.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut9 = ((((((v_collectRecBinds modules) label) prefix) ns) imports) binds) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__405) -> (match dtb__405 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__406; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__407 } -> (let scope2 = ((B_dData_dList.v_append dtb__406) scope) in ((Base_dCheck.v_bind ((((((((v_resolveRecValues (fuel - 1)) modules) label) prefix) ns) imports) scope2) dtb__407)) (fun (values2 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope2) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = values2; B_dData_dTuple.f_Tuple2_t2_u1 = b })))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__408) -> (Base_dDiagnostic.C_Check_ErrC (dtb__408))
  | _ -> failwith "DT: impossible branch"
))))
# 972 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveRecValues = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc6 : string Vuna_dCore.t_List) (mc7 : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (match mc7 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__409, dtb__410) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__409).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__409).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((((((((v_resolveRecValues (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__410)) (fun (tail : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__409).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__409).Frontend_dAst.f_Binding_bindRef }, tail)))))))))))
  | Vuna_dCore.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 1087 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveExpr = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match (v_normalizeSyntaxNames expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__411) -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__411)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveExprRaw fuel) modules) label) prefix) ns) imports) scope) expr)
  | _ -> failwith "DT: impossible branch"
)))
# 1096 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveExprRaw = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match expr with
  | Frontend_dAst.C_Expr_EVar (dtb__412, dtb__413) -> (if (Frontend_dReserved.v_isHoleName dtb__412) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__412, dtb__413)))) else (if (if ((B_dData_dString.v_startsWith "!") dtb__412) then ((String.length dtb__412) > 1) else false) then ((v_hiddenRef dtb__412) dtb__413) else (if (Frontend_dReserved.v_isMacroRefName dtb__412) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_macroRefTarget dtb__412), dtb__413)))) else (if (Frontend_dReserved.v_isMacroSyntaxName dtb__412) then (Base_dDiagnostic.v_icInternal ("unexpanded macro invocation " ^ dtb__412)) else (if (Frontend_dReserved.v_isInternalSyntaxName dtb__412) then (if (((v_isAllowedInternalName ns) prefix) dtb__412) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__412, dtb__413)))) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__413))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (dtb__412))) dtb__412))) else (if (Base_dLoc.v_containsDot dtb__412) then ((((((((v_resolveDottedExpr modules) label) prefix) ns) imports) scope) dtb__412) dtb__413) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__413))) (((((((v_resolveGlobal modules) label) prefix) ns) imports) scope) dtb__412))) (fun (n : string) -> (((((v_checkDebugConstruct (ns).Loader_dModules.f_Namespaces_nsRelease) dtb__413) dtb__412) n) scope)))))))))
  | Frontend_dAst.C_Expr_EInt (dtb__414, dtb__415) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__414, dtb__415))))
  | Frontend_dAst.C_Expr_EStr (dtb__416, dtb__417) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__416, dtb__417))))
  | Frontend_dAst.C_Expr_EFloat (dtb__418, dtb__419) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__418, dtb__419))))
  | Frontend_dAst.C_Expr_EInterp (dtb__420, dtb__421) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapInterpExpr (((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope)) dtb__420)) (fun (ps : Frontend_dAst.t_InterpPart Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_lowerTemplate dtb__421) ps)))))
  | Frontend_dAst.C_Expr_ELam (dtb__422, dtb__423, dtb__424) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__424))) ((Base_dCheck.v_traverse (v_checkBinder label)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__422)))) (fun (_u : string Vuna_dCore.t_List) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ELam (dtb__422, dtb__423, dtb__424)))))
  | Frontend_dAst.C_Expr_EApp (dtb__425, dtb__426, dtb__427) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EApp (dtb__425, dtb__426, dtb__427)))
  | Frontend_dAst.C_Expr_EPi (dtb__428, dtb__429, dtb__430, dtb__431, dtb__432, dtb__433) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EPi (dtb__428, dtb__429, dtb__430, dtb__431, dtb__432, dtb__433)))
  | Frontend_dAst.C_Expr_ELet (dtb__434, dtb__435, dtb__436, dtb__437) -> ((Base_dCheck.v_bind ((((((((((v_resolveLet (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__436) dtb__434) dtb__435)) (fun (r : (Frontend_dAst.t_Binding Vuna_dCore.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__438; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__439 } -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__438, dtb__439, dtb__436, dtb__437))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ECase (dtb__440, dtb__441, dtb__442) -> ((((Frontend_dAstWalk.v_mapScopedExprPat ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) ((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ECase (dtb__440, dtb__441, dtb__442)))
  | Frontend_dAst.C_Expr_EIf (dtb__443, dtb__444, dtb__445, dtb__446) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EIf (dtb__443, dtb__444, dtb__445, dtb__446)))
  | Frontend_dAst.C_Expr_EField (dtb__447, dtb__448, dtb__449) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EField (dtb__447, dtb__448, dtb__449)))
  | Frontend_dAst.C_Expr_ERecord (dtb__450, dtb__451, dtb__452) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__452))) ((((((v_resolveCtor modules) label) prefix) ns) imports) dtb__450))) (fun (name2 : string) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapFieldExprs (((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope)) dtb__451)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (name2, fs, dtb__452))))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__453, dtb__454, dtb__455) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ERecUpdate (dtb__453, dtb__454, dtb__455)))
  | Frontend_dAst.C_Expr_EDo (dtb__456, dtb__457) -> (((((((((v_resolveDo (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__456) (Frontend_dAst.v_nodeRefSpan dtb__457))
  | _ -> failwith "DT: impossible branch"
)))
# 1146 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveDo = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (stmts : Frontend_dAst.t_DoStmt Vuna_dCore.t_List) (blockSpan : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut9 = stmts in (match nd_uscrut9 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__458, dtb__459) -> (match dtb__458 with
  | Frontend_dAst.C_DoStmt_DExpr (dtb__460, dtb__461) -> (match dtb__459 with
  | Vuna_dCore.C_List_Nil -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__460)
  | _ -> ((Base_dCheck.v_bind (((((((v_resolveDoBind blockSpan) modules) label) prefix) ns) imports) scope)) (fun (bindName : string) -> ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) stmts) blockSpan)))
)
  | _ -> ((Base_dCheck.v_bind (((((((v_resolveDoBind blockSpan) modules) label) prefix) ns) imports) scope)) (fun (bindName : string) -> ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) stmts) blockSpan)))
)
  | Vuna_dCore.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At blockSpan) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement)
  | _ -> failwith "DT: impossible branch"
))))
# 1193 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveDoChain = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (bindName : string) (stmts : Frontend_dAst.t_DoStmt Vuna_dCore.t_List) (blockSpan : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut10 = stmts in (match nd_uscrut10 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__462, dtb__463) -> (match dtb__462 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__464, dtb__465, dtb__466) -> (match dtb__464 with
  | Frontend_dAst.C_Pat_PWild (dtb__467) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__465)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) dtb__463) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoIgnore (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), (Vuna_dCore.C_List__x58__x58_ (e2, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "_"; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Vuna_dCore.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466))))))))))
  | Frontend_dAst.C_Pat_PVar (dtb__468, dtb__469) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__465)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) (Vuna_dCore.C_List__x58__x58_ (dtb__468, scope))) bindName) dtb__463) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoBind (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), (Vuna_dCore.C_List__x58__x58_ (e2, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__468; B_dData_dTuple.f_Tuple2_t2_u1 = ((Base_dLoc.v_spanAtName dtb__468) (Frontend_dAst.v_nodeRefSpan dtb__469)) }, Vuna_dCore.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466))))))))))
  | _ -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__464)) (fun (rp : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match rp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__470; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__471 } -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__465)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__471) scope)) bindName) dtb__463) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoBind (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), (Vuna_dCore.C_List__x58__x58_ (e2, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_doPatternBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_doPatternBinderName, (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))), (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__470; Frontend_dAst.f_Alt_altBody = tail; Frontend_dAst.f_Alt_altRef = Frontend_dAst.v_noNodeRef }, Vuna_dCore.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466)))), Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__466))))))))))
  | _ -> failwith "DT: impossible branch"
)))
)
  | Frontend_dAst.C_DoStmt_DLet (dtb__472, dtb__473) -> ((Base_dCheck.v_bind ((((((((v_resolveDoLet (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__472)) (fun (r : (Frontend_dAst.t_Binding Vuna_dCore.t_List, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__474; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__475 } -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__475) scope)) bindName) dtb__463) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__474, tail, false, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__473))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__476, dtb__477) -> (match dtb__463 with
  | Vuna_dCore.C_List_Nil -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__476)
  | _ -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__476)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) dtb__463) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoIgnore (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__477)))), (Vuna_dCore.C_List__x58__x58_ (e2, (Vuna_dCore.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "_"; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, Vuna_dCore.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__477)))), Vuna_dCore.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__477))))))))))
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At blockSpan) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement)
  | _ -> failwith "DT: impossible branch"
))))
# 1222 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveDoLet = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (scope : string Vuna_dCore.t_List) (binds : Frontend_dAst.t_Binding Vuna_dCore.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match binds with
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dCore.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dCore.C_List_Nil }))
  | Vuna_dCore.C_List__x58__x58_ (dtb__478, dtb__479) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__478).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__478).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) (dtb__478).Frontend_dAst.f_Binding_bindPat)) (fun (p : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__480; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__481 } -> ((Base_dCheck.v_bind ((((((((v_resolveDoLet (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__481) scope)) dtb__479)) (fun (r : (Frontend_dAst.t_Binding Vuna_dCore.t_List, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__482; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__483 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dCore.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__480; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__478).Frontend_dAst.f_Binding_bindRef }, dtb__482)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__481) dtb__483) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1432 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveConstraintExpr = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped modules) label) prefix) ns) imports) Vuna_dCore.C_List_Nil) cx))

# 1452 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeExpr = (fun (fuel : int) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (ty : Frontend_dAst.t_Expr) -> ((((((((v_resolveTypeExprScoped fuel) modules) label) prefix) ns) imports) Vuna_dCore.C_List_Nil) ty))

# 1522 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtorSpec = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc5 : string) (mc6 : Frontend_dAst.t_Ctor) -> (match mc6 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__484; Frontend_dAst.f_Ctor_ctorType = dtb__485; Frontend_dAst.f_Ctor_ctorArity = dtb__486; Frontend_dAst.f_Ctor_ctorRef = dtb__487 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__487))) ((((v_resolveCtorDecl mc1) mc2) mc5) dtb__484))) (fun (c2 : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__485)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Ctor_ctorName = c2; Frontend_dAst.f_Ctor_ctorType = ty2; Frontend_dAst.f_Ctor_ctorArity = dtb__486; Frontend_dAst.f_Ctor_ctorRef = dtb__487 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 1567 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveRecordField = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc5 : Frontend_dAst.t_Field) -> (match mc5 with
  | { Frontend_dAst.f_Field_fieldName = dtb__488; Frontend_dAst.f_Field_fieldType = dtb__489; Frontend_dAst.f_Field_fieldRef = dtb__490 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__490))) ((v_checkBinder mc1) dtb__488))) (fun (_u : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__489)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Field_fieldName = dtb__488; Frontend_dAst.f_Field_fieldType = ty2; Frontend_dAst.f_Field_fieldRef = dtb__490 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 1573 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveClassMethod = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc5 : string Vuna_dCore.t_List) (mc6 : Frontend_dAst.t_ClassMethod) -> (match mc6 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__491; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__492; Frontend_dAst.f_ClassMethod_classMethodType = dtb__493; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__494 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__494))) (((v_resolveTopName mc1) mc2) dtb__491))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped mc0) mc1) mc2) mc3) mc4) mc5) cx))) dtb__492)) (fun (ctx2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) mc5) dtb__493)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_ClassMethod_classMethodName = n; Frontend_dAst.f_ClassMethod_classMethodCtx = ctx2; Frontend_dAst.f_ClassMethod_classMethodType = ty2; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__494 }))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1579 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveInstanceMethod = (fun (mc0 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc5 : Frontend_dAst.t_Decl) -> (match mc5 with
  | Frontend_dAst.C_Decl_DFun (dtb__495, dtb__496, dtb__497, dtb__498) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__498))) ((v_checkTopName mc1) dtb__495))) (fun (_u : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4)) dtb__496)) (fun (parts : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) dtb__497)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__495, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__498))))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__499, dtb__500, dtb__501, dtb__502) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__502))) ((v_checkTopName mc1) dtb__499))) (fun (_u : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr mc0) mc1) mc2) mc3) mc4) cx))) dtb__500)) (fun (ctx2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__501)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (dtb__499, ctx2, ty2, dtb__502))))))))))
  | _ -> (Base_dDiagnostic.v_icInternal "unexpected instance body declaration")
))

# 1528 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDecl = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (d : Frontend_dAst.t_Decl) -> (match d with
  | Frontend_dAst.C_Decl_DData (dtb__503, dtb__504, dtb__505, dtb__506, dtb__507, dtb__508, dtb__509, dtb__510, dtb__511, dtb__512) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__512))) (((v_resolveTypeTopName label) prefix) dtb__503))) (fun (dn : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__505)) (fun (kind2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveCtorSpec modules) label) prefix) ns) imports) dtb__503)) dtb__506)) (fun (ctors2 : Frontend_dAst.t_Ctor Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveDataDeriving modules) label) prefix) ns) imports) dtb__503)) dtb__507)) (fun (ds2 : string Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DData (dn, dtb__504, kind2, ctors2, ds2, dtb__508, dtb__509, dtb__510, dtb__511, dtb__512))))))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__513, dtb__514, dtb__515, dtb__516, dtb__517, dtb__518, dtb__519) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__519))) (((v_resolveTypeTopName label) prefix) dtb__513))) (fun (dn : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveRecordField modules) label) prefix) ns) imports)) dtb__515)) (fun (fields2 : Frontend_dAst.t_Field Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveRecordDeriving modules) label) prefix) ns) imports)) dtb__516)) (fun (ds2 : string Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DRecord (dn, dtb__514, fields2, ds2, dtb__517, dtb__518, dtb__519))))))))))
  | Frontend_dAst.C_Decl_DClass (dtb__520, dtb__521, dtb__522, dtb__523, dtb__524) -> (let bound = ((B_dData_dList.v_map Frontend_dAst.v_classParamName) dtb__521) in ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__524))) (((v_resolveTypeTopName label) prefix) dtb__520))) (fun (tn : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped modules) label) prefix) ns) imports) bound) cx))) dtb__522)) (fun (ss : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveClassMethod modules) label) prefix) ns) imports) bound)) dtb__523)) (fun (ms : Frontend_dAst.t_ClassMethod Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DClass (tn, dtb__521, ss, ms, dtb__524)))))))))))
  | Frontend_dAst.C_Decl_DInstance (dtb__525, dtb__526, dtb__527, dtb__528) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr modules) label) prefix) ns) imports) cx))) dtb__525)) (fun (ctx2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__526)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveInstanceMethod modules) label) prefix) ns) imports)) dtb__527)) (fun (ms : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, ms, dtb__528))))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__529, dtb__530, dtb__531, dtb__532) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__532))) ((((v_resolveTopValueName ns) label) prefix) dtb__529))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr modules) label) prefix) ns) imports) cx))) dtb__530)) (fun (ctx2 : Frontend_dAst.t_Expr Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__531)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (n, ctx2, ty2, dtb__532))))))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__533, dtb__534, dtb__535) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__535))) ((((v_resolveTopValueName ns) label) prefix) dtb__533))) (fun (n : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__534)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DAxiom (n, ty2, dtb__535))))))))
  | Frontend_dAst.C_Decl_DExtern (dtb__536, dtb__537, dtb__538, dtb__539) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__539))) ((((v_resolveTopValueName ns) label) prefix) dtb__536))) (fun (n : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__538)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DExtern (n, dtb__537, ty2, dtb__539))))))))
  | Frontend_dAst.C_Decl_DFun (dtb__540, dtb__541, dtb__542, dtb__543) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__543))) ((((v_resolveTopValueName ns) label) prefix) dtb__540))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports)) dtb__541)) (fun (parts : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) modules) label) prefix) ns) imports) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) dtb__542)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (n, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__543))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1638 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDeclWithImplicitScopes = (fun (mc0 : (string, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (mc1 : Loader_dModules.t_Module Vuna_dCore.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import Vuna_dCore.t_List) (mc6 : Frontend_dAst.t_Decl) -> (match mc6 with
  | Frontend_dAst.C_Decl_DFun (dtb__544, dtb__545, dtb__546, dtb__547) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__547))) ((((v_resolveTopValueName mc4) mc2) mc3) dtb__544))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) mc1) mc2) mc3) mc4) mc5)) dtb__545)) (fun (parts : (Frontend_dAst.t_Pat, string Vuna_dCore.t_List) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) mc1) mc2) mc3) mc4) mc5) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) ((v_scopeNamesOf dtb__544) mc0))) dtb__546)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (n, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__547))))))))))
  | _ -> ((((((v_resolveDecl mc1) mc2) mc3) mc4) mc5) mc6)
))

# 1686 "Vuna/Compiler/Loader/Resolve.vuna"
let v_implicitBinderDomainNames = (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (Vuna_dCore.C_List__x58__x58_ ("Type", (Vuna_dCore.C_List__x58__x58_ ("Row", (Vuna_dCore.C_List__x58__x58_ (Base_dIntrinsics.v_effRowFamilyName, Vuna_dCore.C_List_Nil))))))))))

# 1689 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isImplicitBinderDomain = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__548, dtb__549) -> ((B_dData_dList.v_memName dtb__548) v_implicitBinderDomainNames)
  | _ -> false
))

# 1615 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_leadingImplicitNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__550, dtb__551, dtb__552, dtb__553, dtb__554, dtb__555) -> (if dtb__551 then (if (dtb__550 = "_") then (v_leadingImplicitNames dtb__554) else (if (v_isImplicitBinderDomain dtb__553) then (Vuna_dCore.C_List__x58__x58_ (dtb__550, (v_leadingImplicitNames dtb__554))) else (v_leadingImplicitNames dtb__554))) else Vuna_dCore.C_List_Nil)
  | _ -> Vuna_dCore.C_List_Nil
))

# 1603 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_implicitScopeTable = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__556, dtb__557) -> (match dtb__556 with
  | Frontend_dAst.C_Decl_DSig (dtb__558, dtb__559, dtb__560, dtb__561) -> (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append (v_leadingImplicitNames dtb__560)) ((B_dData_dList.v_concatMap v_exprLowerNames) dtb__559))) in (match names with
  | Vuna_dCore.C_List_Nil -> (v_implicitScopeTable dtb__557)
  | _ -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__558; B_dData_dTuple.f_Tuple2_t2_u1 = names }, (v_implicitScopeTable dtb__557)))
))
  | _ -> (v_implicitScopeTable dtb__557)
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1591 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveProgram = (fun (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (let implicitScopes = (v_implicitScopeTable decls) in ((Base_dCheck.v_traverse ((((((v_resolveDeclWithImplicitScopes implicitScopes) modules) label) prefix) ns) imports)) decls)))

# 1647 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveEntry = (fun (release : bool) (modules : Loader_dModules.t_Module Vuna_dCore.t_List) (entryPkg : string) (entryModule : string) (imports : Frontend_dAst.t_Import Vuna_dCore.t_List) (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((((((v_resolveProgram modules) "<entry>") entryModule) { ((((v_namespacesOfWith release) modules) decls) imports) with Loader_dModules.f_Namespaces_nsPackage = entryPkg; Loader_dModules.f_Namespaces_nsEntryModule = entryModule }) imports) decls))
