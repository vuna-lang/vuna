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
let v_listCtorShortNames = (B_dData_dList.C_List__x58__x58_ ("Nil", (B_dData_dList.C_List__x58__x58_ ("Cons", (B_dData_dList.C_List__x58__x58_ ("::", B_dData_dList.C_List_Nil))))))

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
  | Frontend_dAst.C_Decl_DFun (dtb__2, dtb__3, dtb__4, dtb__5) -> (B_dData_dList.C_List__x58__x58_ (dtb__2, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DSig (dtb__6, dtb__7, dtb__8, dtb__9) -> (B_dData_dList.C_List__x58__x58_ (dtb__6, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DAxiom (dtb__10, dtb__11, dtb__12) -> (B_dData_dList.C_List__x58__x58_ (dtb__10, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DExtern (dtb__13, dtb__14, dtb__15, dtb__16) -> (B_dData_dList.C_List__x58__x58_ (dtb__13, B_dData_dList.C_List_Nil))
  | Frontend_dAst.C_Decl_DInstance (dtb__17, dtb__18, dtb__19, dtb__20) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DData (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29, dtb__30) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DRecord (dtb__31, dtb__32, dtb__33, dtb__34, dtb__35, dtb__36, dtb__37) -> B_dData_dList.C_List_Nil
  | Frontend_dAst.C_Decl_DClass (dtb__38, dtb__39, dtb__40, dtb__41, dtb__42) -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 131 "Vuna/Compiler/Loader/Resolve.vuna"
let v_valueNamesOf = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((B_dData_dList.v_concatMap v_declValueNames) decls))

# 139 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorCandsOf = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__43 with
  | Frontend_dAst.C_Decl_DData (dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51, dtb__52, dtb__53, dtb__54) -> ((B_dData_dList.v_append ((B_dData_dList.v_map (fun (c : Frontend_dAst.t_Ctor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_ctorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (String.concat "" [dtb__45; "."; (Frontend_dAst.v_ctorName c)]) })) dtb__48)) (v_ctorCandsOf dtb__44))
  | Frontend_dAst.C_Decl_DRecord (dtb__55, dtb__56, dtb__57, dtb__58, dtb__59, dtb__60, dtb__61) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__55; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__55 }, (v_ctorCandsOf dtb__44)))
  | Frontend_dAst.C_Decl_DAxiom (dtb__62, dtb__63, dtb__64) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DExtern (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DSig (dtb__69, dtb__70, dtb__71, dtb__72) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DFun (dtb__73, dtb__74, dtb__75, dtb__76) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DClass (dtb__77, dtb__78, dtb__79, dtb__80, dtb__81) -> (v_ctorCandsOf dtb__44)
  | Frontend_dAst.C_Decl_DInstance (dtb__82, dtb__83, dtb__84, dtb__85) -> (v_ctorCandsOf dtb__44)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 166 "Vuna/Compiler/Loader/Resolve.vuna"
let v_namespacesOfWithTbl = (fun (release : bool) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> (let vals = (v_valueNamesOf decls) in (let cts = (Frontend_dAst.v_ctorsOf decls) in (let tys = (Frontend_dAst.v_typeNamesOf decls) in (let cands = (v_ctorCandsOf decls) in (let openNames = (Loader_dModules.v_openModuleNames imports) in { Loader_dModules.f_Namespaces_nsValues = vals; Loader_dModules.f_Namespaces_nsCtors = cts; Loader_dModules.f_Namespaces_nsTypes = tys; Loader_dModules.f_Namespaces_nsValueSet = (B_dContainer_dHashMap.v_ofNames vals); Loader_dModules.f_Namespaces_nsCtorSet = (B_dContainer_dHashMap.v_ofNames cts); Loader_dModules.f_Namespaces_nsTypeSet = (B_dContainer_dHashMap.v_ofNames tys); Loader_dModules.f_Namespaces_nsCtorCands = cands; Loader_dModules.f_Namespaces_nsModuleTbl = tbl; Loader_dModules.f_Namespaces_nsOpenNames = openNames; Loader_dModules.f_Namespaces_nsOpenIdx = ((Loader_dModules.v_openIndicesOf tbl) openNames); Loader_dModules.f_Namespaces_nsRelease = release; Loader_dModules.f_Namespaces_nsPackage = ""; Loader_dModules.f_Namespaces_nsEntryModule = "" }))))))

# 160 "Vuna/Compiler/Loader/Resolve.vuna"
let v_namespacesOfWith = (fun (release : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> ((((v_namespacesOfWithTbl release) (Loader_dModules.v_moduleTblOf modules)) decls) imports))

# 192 "Vuna/Compiler/Loader/Resolve.vuna"
let v_localCtorTargets = (fun (prefix : string) (ns : Loader_dModules.t_Namespaces) (name : string) -> ((B_dData_dList.v_map (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_mangle prefix) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))))) ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_firstOf (Obj.magic p)) = name))) (ns).Loader_dModules.f_Namespaces_nsCtorCands)))

# 201 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pairExportTarget = (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> ((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target)

# 205 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pairIsDataCtor = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> ((Loader_dModules.v_isDataOrRecordCtorTarget modules) (v_pairExportTarget p)))

# 209 "Vuna/Compiler/Loader/Resolve.vuna"
let v_importedCtorTargets = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (openIdx : (string, (string, Loader_dModules.t_ExportEntry B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx openIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) ((B_dData_dList.v_filter (v_pairIsDataCtor modules)) pairs))))))))

# 228 "Vuna/Compiler/Loader/Resolve.vuna"
let v_notEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> true
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorCandidates = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (ns : Loader_dModules.t_Namespaces) (_uimports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_importedCtorTargets modules) (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (imp : string B_dData_dList.t_List) -> (let local = (((v_localCtorTargets prefix) ns) name) in (if (if (v_notEmptyList local) then (B_dData_dBool.v_not (v_isListCtorShortName name)) else false) then (Base_dDiagnostic.C_Check_OkC (local)) else (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_nubNames ((B_dData_dList.v_append local) imp)))))))))

# 272 "Vuna/Compiler/Loader/Resolve.vuna"
let v_realModuleName = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((Loader_dModules.v_resolveModuleNameIn tbl) name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> dtb__88
  | B_dData_dMaybe.C_Maybe_Nothing -> name
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pathKey = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__90 } -> (String.concat "" [dtb__89; "|"; (Base_dLoc.v_joinDots dtb__90)])
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_memPathKey = (fun (mc0 : string) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (if ((v_pathKey dtb__91) = mc0) then true else ((v_memPathKey mc0) dtb__92))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_uniqPathResults = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (if ((v_memPathKey (v_pathKey dtb__93)) dtb__94) then (v_uniqPathResults dtb__94) else (B_dData_dList.C_List__x58__x58_ (dtb__93, (v_uniqPathResults dtb__94))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_commaJoin = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__96 with
  | B_dData_dList.C_List_Nil -> dtb__95
  | _ -> (String.concat "" [dtb__95; ", "; (v_commaJoin dtb__96)])
)
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Compiler/Loader/Resolve.vuna"
let v_lastSegmentOf = (fun (name : string) -> (Base_dLoc.v_lastSeg name))

# 321 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_memberLabel = (fun (mc0 : string) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__99; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__100 } -> (match dtb__100 with
  | B_dData_dList.C_List__x58__x58_ (dtb__101, dtb__102) -> dtb__101
  | B_dData_dList.C_List_Nil -> ((v_memberLabel mc0) dtb__98)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Loader/Resolve.vuna"
let v_firstModuleOf = (fun (mc0 : string) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__103 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__105; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__106 } -> dtb__105
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_entryHits = (fun (mc0 : (Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (string) -> Loader_dModules.t_ExportEntry B_dData_dList.t_List) (mc1 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc2 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : string) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (match dtb__107 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__110 } -> (let nd_uscrut11 = dtb__110 in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__112 with
  | B_dData_dList.C_List_Nil -> (if (dtb__111 = mc3) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc1) dtb__109)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((mc0 es) mc3) with
  | B_dData_dList.C_List_Nil -> ((((v_entryHits mc0) mc1) dtb__108) mc3)
  | dtb__113 -> ((Base_dCheck.v_bind ((((v_entryHits mc0) mc1) dtb__108) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__109; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__113)) hits)))))
))) else ((((v_entryHits mc0) mc1) dtb__108) mc3))
  | _ -> ((((v_entryHits mc0) mc1) dtb__108) mc3)
)
  | _ -> ((((v_entryHits mc0) mc1) dtb__108) mc3)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 349 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickValueEntries = (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (base : string) -> (match ((Loader_dModules.v_findExportValues es) base) with
  | B_dData_dList.C_List_Nil -> ((Loader_dModules.v_findExportTypes es) base)
  | dtb__114 -> dtb__114
))

# 355 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickTypeEntries = (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (base : string) -> (match ((Loader_dModules.v_findExportTypes es) base) with
  | B_dData_dList.C_List_Nil -> ((Loader_dModules.v_findExportValues es) base)
  | dtb__115 -> dtb__115
))

# 401 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_anyCtorNamed = (fun (mc0 : string) (mc1 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__116, dtb__117) -> (if ((Frontend_dAst.v_ctorName dtb__116) = mc0) then true else ((v_anyCtorNamed mc0) dtb__117))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 379 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorTargetInDecls = (fun (mc0 : string) (mc1 : string) (mc2 : string) (mc3 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match dtb__118 with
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
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 406 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_findFamilyCtorInModules = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (match ((((v_ctorTargetInDecls (Loader_dModules.v_moduleNameOf dtb__161)) mc1) mc2) (Loader_dModules.v_moduleDeclsOf dtb__161)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__163) -> (B_dData_dMaybe.C_Maybe_Just (dtb__163))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findFamilyCtorInModules dtb__162) mc1) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorRelFamily = (fun (prefix : string) (rel : string) -> ((Loader_dModules.v_mangle prefix) (Base_dLoc.v_prefixOfName rel)))

# 418 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorTargetInFamily = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (prefix : string) (ns : Loader_dModules.t_Namespaces) (famTarget : string) (base : string) -> (let nd_uscrut5 = ((B_dData_dList.v_filter (fun (p : (string, string) B_dData_dTuple.t_Tuple2) -> (if ((B_dData_dTuple_dOps.v_firstOf p) = base) then (((v_ctorRelFamily prefix) (B_dData_dTuple_dOps.v_secondOf p)) = famTarget) else false))) (ns).Loader_dModules.f_Namespaces_nsCtorCands) in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (match dtb__164 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__166; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__167 } -> (match dtb__165 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle prefix) dtb__167)))
  | _ -> (((v_findFamilyCtorInModules modules) famTarget) base)
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((v_findFamilyCtorInModules modules) famTarget) base)
)))

# 476 "Vuna/Compiler/Loader/Resolve.vuna"
let v_exportTarget = (fun (e : Loader_dModules.t_ExportEntry) -> (e).Loader_dModules.f_ExportEntry_target)

# 494 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_allEq = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (mc0 = dtb__168) then ((v_allEq mc0) dtb__169) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 489 "Vuna/Compiler/Loader/Resolve.vuna"
let v_allSameTarget = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> ((v_allEq dtb__170) dtb__171)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vuna/Compiler/Loader/Resolve.vuna"
let v_uniqueCtorTarget = (fun (mc0 : string) (mc1 : string) (mc2 : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173) -> (if (v_allSameTarget ((B_dData_dList.v_map v_exportTarget) (B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173)))) then (Base_dDiagnostic.C_Check_OkC ((v_exportTarget dtb__172))) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc1, (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_exportTarget) (B_dData_dList.C_List__x58__x58_ (dtb__172, dtb__173))))))))))
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (mc1))) mc1)
  | _ -> failwith "DT: impossible branch"
))

# 500 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorEntryHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__174, dtb__175) -> (match dtb__174 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__177 } -> (let nd_uscrut10 = dtb__177 in (match nd_uscrut10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (match dtb__179 with
  | B_dData_dList.C_List_Nil -> (if (dtb__178 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__176)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportCtors es) dtb__178) with
  | B_dData_dList.C_List_Nil -> (((v_ctorEntryHits mc0) dtb__175) mc2)
  | dtb__180 -> ((Base_dCheck.v_bind (((v_ctorEntryHits mc0) dtb__175) mc2)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__176; B_dData_dTuple.f_Tuple2_t2_u1 = (Obj.magic e) })) dtb__180)) hits)))))
))) else (((v_ctorEntryHits mc0) dtb__175) mc2))
  | _ -> (((v_ctorEntryHits mc0) dtb__175) mc2)
)
  | _ -> (((v_ctorEntryHits mc0) dtb__175) mc2)
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 517 "Vuna/Compiler/Loader/Resolve.vuna"
let v_ctorFamilyEntryOf = (fun (base : string) (parent : string) (x : Loader_dModules.t_ExportEntry) -> (if (if ((x).Loader_dModules.f_ExportEntry_kind = "ctor") then ((x).Loader_dModules.f_ExportEntry_public = base) else false) then ((x).Loader_dModules.f_ExportEntry_parent = parent) else false))

# 520 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorFamilyHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string) (mc3 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__181, dtb__182) -> (match dtb__181 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__184 } -> (let nd_uscrut11 = dtb__184 in (match nd_uscrut11 with
  | B_dData_dList.C_List__x58__x58_ (dtb__185, dtb__186) -> (match dtb__186 with
  | B_dData_dList.C_List__x58__x58_ (dtb__187, dtb__188) -> (match dtb__188 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__185 = mc2) then (dtb__187 = mc3) else false) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__183)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportType es) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (match ((B_dData_dList.v_filter ((v_ctorFamilyEntryOf mc3) (dtb__189).Loader_dModules.f_ExportEntry_target)) es) with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> ((Base_dCheck.v_bind ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = { Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = mc3; Loader_dModules.f_ExportEntry_target = (dtb__190).Loader_dModules.f_ExportEntry_target; Loader_dModules.f_ExportEntry_parent = (dtb__189).Loader_dModules.f_ExportEntry_target } }, hits))))))
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_moduleDeclsIn mc0) dtb__183)) (fun (ds : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match ((((v_ctorTargetInDecls dtb__183) (dtb__189).Loader_dModules.f_ExportEntry_target) mc3) ds) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__192) -> ((Base_dCheck.v_bind ((((v_ctorFamilyHits mc0) dtb__182) mc2) mc3)) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__183; B_dData_dTuple.f_Tuple2_t2_u1 = { Loader_dModules.f_ExportEntry_kind = "ctor"; Loader_dModules.f_ExportEntry_public = mc3; Loader_dModules.f_ExportEntry_target = dtb__192; Loader_dModules.f_ExportEntry_parent = (dtb__189).Loader_dModules.f_ExportEntry_target } }, hits))))))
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
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 610 "Vuna/Compiler/Loader/Resolve.vuna"
let v_selectorRecordTarget = (fun (prefix : string) (ns : Loader_dModules.t_Namespaces) (head : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) head) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (B_dData_dMaybe.C_Maybe_Just (((Loader_dModules.v_mangle prefix) head))) else (match ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) head) with
  | Base_dDiagnostic.C_Check_OkC (dtb__193) -> (let nd_uscrut5 = (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) dtb__193)) in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (match dtb__195 with
  | B_dData_dList.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (dtb__194))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Base_dDiagnostic.C_Check_ErrC (dtb__196) -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 622 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_foldFieldChain = (fun (mc0 : Frontend_dAst.t_Expr) (mc1 : string B_dData_dList.t_List) (mc2 : Frontend_dAst.t_NodeRef) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__197, dtb__198) -> (((v_foldFieldChain (Frontend_dAst.C_Expr_EField (mc0, dtb__197, mc2))) dtb__198) mc2)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Loader/Resolve.vuna"
let v_dottedFieldSelector = (fun (mc0 : string) (mc1 : Loader_dModules.t_Namespaces) (mc2 : string) (mc3 : string B_dData_dList.t_List) (mc4 : Frontend_dAst.t_NodeRef) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__199, dtb__200) -> (match (((v_selectorRecordTarget mc0) mc1) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__201) -> (B_dData_dMaybe.C_Maybe_Just ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsFieldSel (dtb__201, dtb__199))), mc4))) dtb__200) mc4)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 626 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_takeSegs = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (if (mc0 <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ (dtb__202, ((v_takeSegs (mc0 - 1)) dtb__203))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 255 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_longestNamespaceEntryGo = (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (k : int) -> (if (k <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Loader_dModules.v_findExportModule es) (Base_dLoc.v_joinDots ((v_takeSegs k) segs))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__204) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__204).Loader_dModules.f_ExportEntry_target; B_dData_dTuple.f_Tuple2_t2_u1 = k }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_longestNamespaceEntryGo es) segs) (k - 1))
  | _ -> failwith "DT: impossible branch"
)))

# 252 "Vuna/Compiler/Loader/Resolve.vuna"
let v_longestNamespaceEntry = (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) (segs : string B_dData_dList.t_List) -> (((v_longestNamespaceEntryGo es) segs) (B_dData_dList.v_length segs)))

# 630 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_dropSegs = (fun (mc0 : int) mc1 -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (if (mc0 <= 0) then (B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206)) else ((v_dropSegs (mc0 - 1)) dtb__206))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_walkNamespacePathsFuel = (fun (fuel : int) (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "namespace path") else (if (v_notEmptyList segs) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn tbl) m)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (let nd_uscrut5 = ((v_longestNamespaceEntry es) segs) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__207) -> (match dtb__207 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> ((((v_walkNamespacePathsFuel (fuel - 1)) tbl) dtb__208) ((v_dropSegs dtb__209) segs))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = segs }))
  | _ -> failwith "DT: impossible branch"
)))) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = segs })))))

# 234 "Vuna/Compiler/Loader/Resolve.vuna"
let v_walkNamespacePaths = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (m : string) (segs : string B_dData_dList.t_List) -> ((((v_walkNamespacePathsFuel (1 + (B_dData_dList.v_length segs))) tbl) m) segs))

# 293 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_walkNamespaceCandidates = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) (mc3 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__210, dtb__211) -> ((Base_dCheck.v_bind (((v_walkNamespacePaths mc0) dtb__210) mc2)) (fun (p : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> ((((v_walkNamespaceCandidates mc0) dtb__211) mc2) (B_dData_dList.C_List__x58__x58_ (p, mc3)))))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 278 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolvePathPrefixesTry = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) -> (if (n < 1) then (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)) else (match ((Loader_dModules.v_qualifierCandidates imports) (Base_dLoc.v_joinDots ((v_takeSegs n) segs))) with
  | B_dData_dList.C_List_Nil -> ((((v_resolvePathPrefixesTry tbl) imports) segs) (n - 1))
  | dtb__212 -> ((Base_dCheck.v_bind ((((v_walkNamespaceCandidates tbl) ((B_dData_dList.v_map (v_realModuleName tbl)) dtb__212)) ((v_dropSegs n) segs)) B_dData_dList.C_List_Nil)) (fun (rs : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match (v_uniqPathResults rs) with
  | B_dData_dList.C_List_Nil -> ((((v_resolvePathPrefixesTry tbl) imports) segs) (n - 1))
  | dtb__213 -> (Base_dDiagnostic.C_Check_OkC (dtb__213))
)))
)))

# 266 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolvePathPrefixes = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (segs : string B_dData_dList.t_List) -> ((((v_resolvePathPrefixesTry tbl) imports) segs) ((B_dData_dList.v_length segs) - 1)))

# 361 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveQualified = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (label : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match ps with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((v_entryHits v_pickValueEntries) tbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match hits with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "value") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
))))

# 634 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_pathEntryHits = (fun (mc0 : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : string) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__214, dtb__215) -> (match dtb__214 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__216; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__217 } -> (let nd_uscrut10 = dtb__217 in (match nd_uscrut10 with
  | B_dData_dList.C_List_Nil -> (((v_pathEntryHits mc0) dtb__215) mc2)
  | B_dData_dList.C_List__x58__x58_ (dtb__218, dtb__219) -> (match dtb__219 with
  | B_dData_dList.C_List_Nil -> (if (dtb__218 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__216)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((v_pickValueEntries es) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_pathEntryHits mc0) dtb__215) mc2)
  | dtb__220 -> ((Base_dCheck.v_bind (((v_pathEntryHits mc0) dtb__215) mc2)) (fun (hits : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_exportTarget e); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })) dtb__220)) hits)))))
))) else (((v_pathEntryHits mc0) dtb__215) mc2))
  | _ -> (if (dtb__218 = mc2) then ((Base_dCheck.v_bind ((Loader_dModules.v_exportsOfIn mc0) dtb__216)) (fun (es : Loader_dModules.t_ExportEntry B_dData_dList.t_List) -> (match ((Loader_dModules.v_findExportValues es) mc2) with
  | B_dData_dList.C_List_Nil -> (((v_pathEntryHits mc0) dtb__215) mc2)
  | dtb__221 -> ((Base_dCheck.v_bind (((v_pathEntryHits mc0) dtb__215) mc2)) (fun (hits : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (e : Loader_dModules.t_ExportEntry) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (v_exportTarget e); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__219 })) dtb__221)) hits)))))
))) else (((v_pathEntryHits mc0) dtb__215) mc2))
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_uniqPathTargets = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (if ((v_memPathKey (v_pathKey dtb__222)) dtb__223) then (v_uniqPathTargets dtb__223) else (B_dData_dList.C_List__x58__x58_ (dtb__222, (v_uniqPathTargets dtb__223))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 682 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_allEmptyTails = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (match dtb__224 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__226; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__227 } -> (match dtb__227 with
  | B_dData_dList.C_List_Nil -> (v_allEmptyTails dtb__225)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 689 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isEmptyPaths = (fun mc0 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__228, dtb__229) -> false
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedTypeTargetOnly = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (label : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (v_isEmptyPaths ps) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (name))) name) else ((Base_dCheck.v_bind ((((v_entryHits v_pickTypeEntries) tbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match hits with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))))))

# 427 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeTarget = (fun (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dIntrinsics.v_isIntrinsicTypeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isTypeFormName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (Base_dLoc.v_containsDot name) then ((((v_resolveDottedTypeTargetOnly (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) name) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownType (name))) name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))))))

# 462 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveFamilyQualifiedCtor = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (let famName = (Base_dLoc.v_prefixOfName name) in (let base = (Base_dLoc.v_lastSeg name) in ((Base_dCheck.v_bind (((((v_resolveTypeTarget label) prefix) ns) imports) famName)) (fun (famTarget : string) -> (match (((((v_ctorTargetInFamily modules) prefix) ns) famTarget) base) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__230) -> (Base_dDiagnostic.C_Check_OkC (dtb__230))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeHasNoConstructor (famName, base))) famName) base)
  | _ -> failwith "DT: impossible branch"
))))))

# 545 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtorDotted = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes (ns).Loader_dModules.f_Namespaces_nsModuleTbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (v_isEmptyPaths ps) then ((((((v_resolveFamilyQualifiedCtor modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind (((v_ctorEntryHits (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (v_notEmptyList hits) then (((v_uniqueCtorTarget label) ((v_memberLabel name) ps)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) hits)) else ((Base_dCheck.v_bind ((((v_ctorFamilyHits (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps)) (v_lastSegmentOf name))) (fun (familyHits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match familyHits with
  | B_dData_dList.C_List_Nil -> (Obj.magic (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "constructor") (v_lastSegmentOf name)) familyHits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))))))))

# 665 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveQualifiedPath = (fun (tbl : (string, Loader_dModules.t_Module) B_dContainer_dHashMap.t_HashMap) (_ulabel : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (segs : string B_dData_dList.t_List) (n : int) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes tbl) imports) ((v_takeSegs n) segs))) (fun (ps : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (v_isEmptyPaths ps) then (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing)) else ((Base_dCheck.v_bind (((v_pathEntryHits tbl) ps) ((v_memberLabel "") ps))) (fun (hits : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut8 = (v_uniqPathTargets hits) in (match nd_uscrut8 with
  | B_dData_dList.C_List__x58__x58_ (dtb__231, dtb__232) -> (match dtb__231 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__233; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__234 } -> (match dtb__234 with
  | B_dData_dList.C_List_Nil -> (match dtb__232 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar (dtb__233, sp))))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (((v_memberLabel "") ps), (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8))))) ((v_memberLabel "") ps)) (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8)))
)
  | _ -> (match dtb__232 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__233, sp))) dtb__234) sp)))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousModule (((v_memberLabel "") ps), (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8))))) ((v_memberLabel "") ps)) (v_commaJoin ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) nd_uscrut8)))
)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_ValueNotExported (((v_memberLabel "") ps), ((v_firstModuleOf "") ps)))) ((v_memberLabel "") ps)) ((v_firstModuleOf "") ps))
  | _ -> failwith "DT: impossible branch"
))))))))

# 745 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_valuePairTargets = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__235, dtb__236) -> (match dtb__235 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__237; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__238 } -> (let isCtor = (if ((dtb__238).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((Loader_dModules.v_isDataOrRecordCtorTarget mc0) (dtb__238).Loader_dModules.f_ExportEntry_target)) in (if isCtor then ((v_valuePairTargets mc0) dtb__236) else (B_dData_dList.C_List__x58__x58_ ((dtb__238).Loader_dModules.f_ExportEntry_target, ((v_valuePairTargets mc0) dtb__236)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickValueOrOver = (fun (name : string) (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut2 = (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)) in (match nd_uscrut2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (match dtb__240 with
  | B_dData_dList.C_List_Nil -> dtb__239
  | _ -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, nd_uscrut2)))
)
  | B_dData_dList.C_List_Nil -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
)))

# 761 "Vuna/Compiler/Loader/Resolve.vuna"
let v_pickCtorOrOver = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (match dtb__242 with
  | B_dData_dList.C_List_Nil -> dtb__241
  | _ -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc0, mc1)))
)
  | B_dData_dList.C_List_Nil -> (Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverCtor (mc0, B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtor = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_macroRefTarget name))) else (if (Base_dLoc.v_containsDot name) then ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind (((((v_ctorCandidates modules) prefix) ns) imports) name)) (fun (cands : string B_dData_dList.t_List) -> (match cands with
  | B_dData_dList.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsCtorSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dIntrinsics.v_isIntrinsicName name) then (Base_dDiagnostic.C_Check_OkC (name)) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage ((Base_dLoc.v_suggest name) (ns).Loader_dModules.f_Namespaces_nsCtors))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name)))
  | _ -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)))))
)))))
  | _ -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) cands)))
))))))

# 794 "Vuna/Compiler/Loader/Resolve.vuna"
let v_checkBinder = (fun (_ulabel : string) (name : string) -> (if (Base_dLoc.v_containsDot name) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidVariableName (name))) name) else (Base_dDiagnostic.C_Check_OkC (name))))

# 798 "Vuna/Compiler/Loader/Resolve.vuna"
let v_checkTopName = (fun (_ulabel : string) (name : string) -> (if (name = "_") then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTopLevelName ("_"))) "_") else (if (Base_dLoc.v_containsDot name) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTopLevelName (name))) name) else (Base_dDiagnostic.C_Check_OkC (name)))))

# 804 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTopName = (fun (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))))))

# 811 "Vuna/Compiler/Loader/Resolve.vuna"
let v_mangleEntryValue = (fun (entryModule : string) (prefix : string) (name : string) -> (if (if (if (entryModule <> "") then (prefix = entryModule) else false) then (name = "main") else false) then name else ((Loader_dModules.v_mangle prefix) name)))

# 815 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTopValueName = (fun (ns : Loader_dModules.t_Namespaces) (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) name))))))

# 991 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_templateChunks = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__243, dtb__244) -> (match dtb__243 with
  | Frontend_dAst.C_InterpPart_IPHole (dtb__245) -> (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar (Base_dIntrinsics.v_interpMethodName, (Frontend_dAst.v_exprRef dtb__245))), (B_dData_dList.C_List__x58__x58_ (dtb__245, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_exprRef dtb__245))), ((v_templateChunks mc0) dtb__244)))
  | Frontend_dAst.C_InterpPart_IPText (dtb__246) -> (if (dtb__246 = "") then ((v_templateChunks mc0) dtb__244) else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_EStr (dtb__246, mc0)), ((v_templateChunks mc0) dtb__244))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 998 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_concatLeft = (fun (mc0 : Frontend_dAst.t_NodeRef) (mc1 : Frontend_dAst.t_Expr) (mc2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__247, dtb__248) -> (((v_concatLeft mc0) (Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ("++", mc0)), (B_dData_dList.C_List__x58__x58_ (mc1, (B_dData_dList.C_List__x58__x58_ (dtb__247, B_dData_dList.C_List_Nil)))), mc0))) dtb__248)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 985 "Vuna/Compiler/Loader/Resolve.vuna"
let v_lowerTemplate = (fun (sp : Frontend_dAst.t_NodeRef) (parts : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (match ((v_templateChunks sp) parts) with
  | B_dData_dList.C_List_Nil -> (Frontend_dAst.C_Expr_EStr ("", sp))
  | B_dData_dList.C_List__x58__x58_ (dtb__249, dtb__250) -> (((v_concatLeft sp) dtb__249) dtb__250)
  | _ -> failwith "DT: impossible branch"
))

# 1006 "Vuna/Compiler/Loader/Resolve.vuna"
let v_checkDebugConstruct = (fun (release : bool) (sp : Frontend_dAst.t_NodeRef) (name : string) (resolved : string) (scope : string B_dData_dList.t_List) -> (if release then (if (Base_dIntrinsics.v_isDebugOnlyName resolved) then (if ((B_dData_dList.v_memName name) scope) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp)))) else (((Base_dErrorCatalog_dElab.v_tcErr1 (Frontend_dAst.v_nodeRefSpan sp)) (Base_dErrorCatalog_dElab.C_TcError_DebugConstructInRelease (resolved))) resolved)) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp))))) else (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (resolved, sp))))))

# 1039 "Vuna/Compiler/Loader/Resolve.vuna"
let v_modulePackageIn = (fun (ns : Loader_dModules.t_Namespaces) (name : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsModuleTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__251) -> (Loader_dModules.v_modulePackageOf dtb__251)
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1032 "Vuna/Compiler/Loader/Resolve.vuna"
let v_unitPackage = (fun (ns : Loader_dModules.t_Namespaces) (unitName : string) -> (if (((v_modulePackageIn ns) unitName) = "") then (ns).Loader_dModules.f_Namespaces_nsPackage else (let pkg = ((v_modulePackageIn ns) unitName) in pkg)))

# 1048 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isParserSyntaxName = (fun (name : string) -> (match (Frontend_dReserved.v_classify name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (Frontend_dReserved.v_isParserSurface dtb__252)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (name = Frontend_dReserved.v_handleOpBinderName) then true else (name = Frontend_dReserved.v_handleOpIndexBinderName))
  | _ -> failwith "DT: impossible branch"
))

# 1026 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isAllowedInternalName = (fun (ns : Loader_dModules.t_Namespaces) (unitName : string) (name : string) -> (if (Frontend_dName.v_allowsInternalNames ((v_unitPackage ns) unitName)) then true else (v_isParserSyntaxName name)))

# 828 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolvePatAlg = (fun (_ufuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) -> { Frontend_dAstWalk.f_PatAlg_paVar = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((v_checkBinder label) name))) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PVar (name, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (name, B_dData_dList.C_List_Nil)) }))))); Frontend_dAstWalk.f_PatAlg_paWild = (fun (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PWild (sp)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paInt = (fun (n : int) (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PInt (n, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paStr = (fun (str : string) (sp : Frontend_dAst.t_NodeRef) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PStr (str, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))); Frontend_dAstWalk.f_PatAlg_paAs = (fun (name : string) (inner : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) (sp : Frontend_dAst.t_NodeRef) -> (match inner with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__253; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__254 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PAs (name, dtb__253, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ (name, dtb__254)) }))
  | _ -> failwith "DT: impossible branch"
)); Frontend_dAstWalk.f_PatAlg_paCon = (fun (name : string) (parts : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (let nd_uscrut9 = (Frontend_dReserved.v_classify name) in (match nd_uscrut9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> (match dtb__255 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) "MkUnit"))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, B_dData_dList.C_List_Nil, sp)); B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))))
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__256) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) (Base_dTupleArity.v_tupleCtorName dtb__256)))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))
  | _ -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (if (((v_isAllowedInternalName ns) prefix) name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))))
)
  | _ -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else (if (Frontend_dReserved.v_isInternalSyntaxName name) then (if (((v_isAllowedInternalName ns) prefix) name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) })) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownConstructor (name))) name))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PCon (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts) }))))))
))); Frontend_dAstWalk.f_PatAlg_paRecord = (fun (name : string) (fields : ((string, Frontend_dAst.t_Pat) B_dData_dTuple.t_Tuple2, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> (if (Frontend_dReserved.v_isMacroRefName name) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord ((Frontend_dReserved.v_macroRefTarget name), ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) fields), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) fields) })) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveCtor modules) label) prefix) ns) imports) name))) (fun (name2 : string) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.C_Pat_PRecord (name2, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) fields), sp)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) fields) })))))) })

# 821 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolvePattern = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (pat : Frontend_dAst.t_Pat) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Frontend_dAstWalk.v_foldPatAlg ((((((v_resolvePatAlg fuel) modules) label) prefix) ns) imports)) pat)))

# 883 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveLocalPats = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__257, dtb__258) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind (((((((v_resolvePattern (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__257)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__259; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__260 } -> ((Base_dCheck.v_bind (((((((v_resolveLocalPats (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) dtb__258)) (fun (r : (Frontend_dAst.t_Pat B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__261; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__262 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__261)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__260) dtb__262) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil })))
  | _ -> failwith "DT: impossible branch"
))

# 948 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_collectRecBinds = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) (dtb__263).Frontend_dAst.f_Binding_bindPat)) (fun (pr : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match pr with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__265; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__266 } -> ((Base_dCheck.v_bind ((((((v_collectRecBinds mc0) mc1) mc2) mc3) mc4) dtb__264)) (fun (r : (string B_dData_dList.t_List, Frontend_dAst.t_Binding B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__267; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__268 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append dtb__266) dtb__267); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__265; Frontend_dAst.f_Binding_bindValue = (dtb__263).Frontend_dAst.f_Binding_bindValue; Frontend_dAst.f_Binding_bindSig = (dtb__263).Frontend_dAst.f_Binding_bindSig; Frontend_dAst.f_Binding_bindRef = (dtb__263).Frontend_dAst.f_Binding_bindRef }, dtb__268)) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 1057 "Vuna/Compiler/Loader/Resolve.vuna"
let v_hiddenRef = (fun (name : string) (sp : Frontend_dAst.t_NodeRef) -> (let stripped = (((B_dData_dString.v_substring 1) (bi_natFromInt (String.length name))) name) in (match (Base_dIntrinsics.v_findIntrinsic stripped) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__269) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (stripped, sp))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal ("hidden reference to unknown intrinsic " ^ stripped))
  | _ -> failwith "DT: impossible branch"
)))

# 1068 "Vuna/Compiler/Loader/Resolve.vuna"
let v_normalizeSyntaxNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__270, dtb__271, dtb__272) -> (match dtb__270 with
  | Frontend_dAst.C_Expr_EVar (dtb__273, dtb__274) -> (let nd_uscrut6 = (Frontend_dReserved.v_classify dtb__273) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__275) -> (match dtb__275 with
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__276) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Base_dTupleArity.v_tupleCtorName dtb__276), dtb__274)), dtb__271, dtb__272))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__277, dtb__278) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__277) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> (match dtb__279 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar ("MkUnit", dtb__278))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1156 "Vuna/Compiler/Loader/Resolve.vuna"
let v_doBindNameCandidates = (B_dData_dList.C_List__x58__x58_ (">>=", (B_dData_dList.C_List__x58__x58_ ("bind", B_dData_dList.C_List_Nil))))

# 1240 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtorDecl = (fun (label : string) (prefix : string) (dname : string) (ctor : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) ctor)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC ((((Loader_dModules.v_ctorCanonical prefix) dname) ctor))))))

# 1246 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isLowerTypeName = (fun (name : string) -> (match (B_dData_dList.dtp_unpack name) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (Frontend_dLexer.v_isLowerChar dtb__280)
  | _ -> failwith "DT: impossible branch"
))

# 1252 "Vuna/Compiler/Loader/Resolve.vuna"
let v_startsUpperName = (fun (name : string) -> (match (B_dData_dList.dtp_unpack name) with
  | B_dData_dList.C_List_Nil -> false
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (if (dtb__282 >= 65) then (dtb__282 <= 90) else false)
  | _ -> failwith "DT: impossible branch"
))

# 1302 "Vuna/Compiler/Loader/Resolve.vuna"
let v_localCtorResult = (fun (_ulabel : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (name : string) -> (let nd_uscrut4 = (((v_localCtorTargets prefix) ns) name) in (match nd_uscrut4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dList.C_List__x58__x58_ (dtb__284, dtb__285) -> (match dtb__285 with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__284))))
  | _ -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_AmbiguousConstructor (name, ("Data." ^ name)))) name) ("Data." ^ name))
)
  | _ -> failwith "DT: impossible branch"
)))

# 1310 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveLowerTypeName = (fun (_umodules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (_uimports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else ((Base_dCheck.v_bind ((((v_localCtorResult label) prefix) ns) name)) (fun (mc : string B_dData_dMaybe.t_Maybe) -> (match mc with
  | B_dData_dMaybe.C_Maybe_Just (dtb__286) -> (Base_dDiagnostic.C_Check_OkC (dtb__286))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingValueFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (vp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match vp with
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingCtorFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (cp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match cp with
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (tp : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match tp with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (name))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) tp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) cp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) vp)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))
  | _ -> failwith "DT: impossible branch"
)))))

# 1366 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedTypeName = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind (((v_resolvePathPrefixes (ns).Loader_dModules.f_Namespaces_nsModuleTbl) imports) (Base_dLoc.v_splitOnDot name))) (fun (ps : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (v_isEmptyPaths ps) then ((((((v_resolveFamilyQualifiedCtor modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind ((((v_entryHits v_pickTypeEntries) (ns).Loader_dModules.f_Namespaces_nsModuleTbl) ps) ((v_memberLabel name) ps))) (fun (hits : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match hits with
  | B_dData_dList.C_List_Nil -> (match ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__287) -> (Base_dDiagnostic.C_Check_OkC (dtb__287))
  | Base_dDiagnostic.C_Check_ErrC (dtb__288) -> (((Base_dErrorCatalog_dResolve.v_rnNoLoc2 (Base_dErrorCatalog_dResolve.C_RnError_TypeNotExported (((v_memberLabel name) ps), ((v_firstModuleOf name) ps)))) ((v_memberLabel name) ps)) ((v_firstModuleOf name) ps))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") ((v_memberLabel name) ps)) hits)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
)))))))

# 1341 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveNonLowerTypeName = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> ((Base_dCheck.v_bind ((((v_localCtorResult label) prefix) ns) name)) (fun (mc : string B_dData_dMaybe.t_Maybe) -> (match mc with
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (Base_dDiagnostic.C_Check_OkC (dtb__289))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Base_dLoc.v_containsDot name) then ((((((v_resolveDottedTypeName modules) label) prefix) ns) imports) name) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (match ((((((v_resolveCtor modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__290) -> (Base_dDiagnostic.C_Check_OkC (dtb__290))
  | Base_dDiagnostic.C_Check_ErrC (dtb__291) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (Base_dDiagnostic.C_Check_ErrC (dtb__291)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "type") name) pairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))
  | _ -> failwith "DT: impossible branch"
))))

# 1287 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeName = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dIntrinsics.v_isIntrinsicTypeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isTypeFormName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isLowerTypeName name) then ((((((v_resolveLowerTypeName modules) label) prefix) ns) imports) name) else ((((((v_resolveNonLowerTypeName modules) label) prefix) ns) imports) name))))))

# 1273 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveRecordDeriving = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (name : string) -> (if (name = Loader_dSelectors.v_selectorDerivingName) then (Base_dDiagnostic.C_Check_OkC (name)) else ((((((v_resolveTypeName modules) label) prefix) ns) imports) name)))

# 1280 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDataDeriving = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (dname : string) (name : string) -> (if (name = Loader_dSelectors.v_selectorDerivingName) then ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_SelectorNotRecord (dname))) dname) else ((((((v_resolveTypeName modules) label) prefix) ns) imports) name)))

# 1443 "Vuna/Compiler/Loader/Resolve.vuna"
let v_constraintHeadOf = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__292, dtb__293) -> (B_dData_dMaybe.C_Maybe_Just (dtb__292))
  | Frontend_dAst.C_Expr_EApp (dtb__294, dtb__295, dtb__296) -> (match dtb__294 with
  | Frontend_dAst.C_Expr_EVar (dtb__297, dtb__298) -> (B_dData_dMaybe.C_Maybe_Just (dtb__297))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1455 "Vuna/Compiler/Loader/Resolve.vuna"
let v_normalizeTypeSyntaxNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__299, dtb__300, dtb__301) -> (match dtb__299 with
  | Frontend_dAst.C_Expr_EVar (dtb__302, dtb__303) -> (let nd_uscrut6 = (Frontend_dReserved.v_classify dtb__302) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__304) -> (match dtb__304 with
  | Frontend_dReserved.C_Reserved_RsTuple (dtb__305) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Base_dTupleArity.v_tupleCtorName dtb__305), dtb__303)), dtb__300, dtb__301))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Frontend_dAst.C_Expr_EVar (dtb__306, dtb__307) -> (let nd_uscrut3 = (Frontend_dReserved.v_classify dtb__306) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__308) -> (match dtb__308 with
  | Frontend_dReserved.C_Reserved_RsTupleUnit -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.C_Expr_EVar ("Unit", dtb__307))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1513 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeTopName = (fun (label : string) (prefix : string) (name : string) -> ((Base_dCheck.v_bind ((v_checkTopName label) name)) (fun (_u : string) -> (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))))))

# 1627 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isLowerIdent = (fun (n : string) -> (Frontend_dName.v_isLowerName n))

# 1621 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_exprLowerNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EApp (dtb__309, dtb__310, dtb__311) -> ((B_dData_dList.v_append (v_exprLowerNames dtb__309)) ((B_dData_dList.v_concatMap v_exprLowerNames) dtb__310))
  | Frontend_dAst.C_Expr_EVar (dtb__312, dtb__313) -> (if (v_isLowerIdent dtb__312) then (B_dData_dList.C_List__x58__x58_ (dtb__312, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 1630 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_scopeNamesOf = (fun (mc0 : string) (mc1 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__314, dtb__315) -> (match dtb__314 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__316; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__317 } -> (if (dtb__316 = mc0) then dtb__317 else ((v_scopeNamesOf mc0) dtb__315))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1653 "Vuna/Compiler/Loader/Resolve.vuna"
let v_tyShape = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EDo (dtb__318, dtb__319) -> "do"
  | Frontend_dAst.C_Expr_EIf (dtb__320, dtb__321, dtb__322, dtb__323) -> "if"
  | Frontend_dAst.C_Expr_ECase (dtb__324, dtb__325, dtb__326) -> "case"
  | Frontend_dAst.C_Expr_ELet (dtb__327, dtb__328, dtb__329, dtb__330) -> "let"
  | Frontend_dAst.C_Expr_ELam (dtb__331, dtb__332, dtb__333) -> "lam"
  | Frontend_dAst.C_Expr_EFloat (dtb__334, dtb__335) -> "float"
  | Frontend_dAst.C_Expr_EStr (dtb__336, dtb__337) -> "str"
  | Frontend_dAst.C_Expr_EInt (dtb__338, dtb__339) -> "int"
  | Frontend_dAst.C_Expr_EApp (dtb__340, dtb__341, dtb__342) -> "app"
  | Frontend_dAst.C_Expr_EVar (dtb__343, dtb__344) -> ("var " ^ dtb__343)
  | _ -> "other"
))

# 1477 "Vuna/Compiler/Loader/Resolve.vuna"
let v_invalidTypeExpr = (fun (ty : Frontend_dAst.t_Expr) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan ty))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_InvalidTypeExpression ((v_tyShape ty)))) (v_tyShape ty))))

# 1669 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_ctorPairTargets = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__345, dtb__346) -> (match dtb__345 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__347; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 } -> (let isCtor = (if ((dtb__348).Loader_dModules.f_ExportEntry_kind = "ctor") then true else ((Loader_dModules.v_isDataOrRecordCtorTarget mc0) (dtb__348).Loader_dModules.f_ExportEntry_target)) in (if isCtor then (B_dData_dList.C_List__x58__x58_ ((dtb__348).Loader_dModules.f_ExportEntry_target, ((v_ctorPairTargets mc0) dtb__346))) else ((v_ctorPairTargets mc0) dtb__346)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 700 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveGlobal = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (name : string) -> (if ((B_dData_dList.v_memName name) scope) then (Base_dDiagnostic.C_Check_OkC (name)) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) name))) else (match (((v_localCtorTargets prefix) ns) name) with
  | B_dData_dList.C_List__x58__x58_ (dtb__349, dtb__350) -> ((Base_dCheck.v_bind (((((v_ctorCandidates modules) prefix) ns) imports) name)) (fun (cands : string B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) cands)))))
  | B_dData_dList.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsCtorSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else (if (Base_dLoc.v_containsDot name) then ((((v_resolveQualified (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) name) else (if (v_isBuiltinName name) then (Base_dDiagnostic.C_Check_OkC (name)) else (if (v_isDtPreludeName name) then (Base_dDiagnostic.C_Check_OkC (name)) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingValueFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (pairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match pairs with
  | B_dData_dList.C_List_Nil -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (ns).Loader_dModules.f_Namespaces_nsTypeSet) then (Base_dDiagnostic.C_Check_OkC (((Loader_dModules.v_mangle prefix) name))) else ((Base_dCheck.v_bind ((Loader_dModules.v_modulesExportingTypeFromIdx (ns).Loader_dModules.f_Namespaces_nsOpenIdx) name)) (fun (tpairs : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match tpairs with
  | B_dData_dList.C_List_Nil -> (Obj.magic ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage ((Base_dLoc.v_suggest name) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsValues) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsCtors) ((B_dData_dList.v_append (ns).Loader_dModules.f_Namespaces_nsTypes) scope)))))) ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_appendMessage (v_classImportHint name))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (name))) name))))
  | _ -> ((Base_dCheck.v_bind ((((Loader_dModules.v_unifyEntryPairs label) "name") name) tpairs)) (fun (p : (string, Loader_dModules.t_ExportEntry) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dTuple_dOps.v_secondOf p)).Loader_dModules.f_ExportEntry_target))))
))))
  | _ -> (match ((v_ctorPairTargets modules) pairs) with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((v_pickValueOrOver name) pairs)))
  | dtb__351 -> (match ((v_valuePairTargets modules) pairs) with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (((v_pickCtorOrOver name) (B_dData_dList.v_nubNames dtb__351))))
  | _ -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsOverValue (name, (B_dData_dList.v_nubNames ((B_dData_dList.v_map v_pairExportTarget) pairs)))))))
)
)
)))))))
  | _ -> failwith "DT: impossible branch"
))))

# 568 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedExpr = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (name : string) (sp : Frontend_dAst.t_NodeRef) -> (let segs = (Base_dLoc.v_splitOnDot name) in (match segs with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.v_icInternal "empty dotted name")
  | B_dData_dList.C_List__x58__x58_ (dtb__352, dtb__353) -> (if ((B_dData_dList.v_memName dtb__352) scope) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__352, sp))) dtb__353) sp))) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((((((v_resolveQualifiedPath (ns).Loader_dModules.f_Namespaces_nsModuleTbl) label) imports) segs) (B_dData_dList.v_length segs)) sp))) (fun (q : Frontend_dAst.t_Expr B_dData_dMaybe.t_Maybe) -> (match q with
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (Base_dDiagnostic.C_Check_OkC (dtb__354))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__352) (ns).Loader_dModules.f_Namespaces_nsValueSet) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((((v_mangleEntryValue (ns).Loader_dModules.f_Namespaces_nsEntryModule) prefix) dtb__352), sp))) dtb__353) sp))) else (if (v_isBuiltinName dtb__352) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__352, sp))) dtb__353) sp))) else (if (v_startsUpperName dtb__352) then (match ((((((v_resolveCtorDotted modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__355) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__355, sp))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__356) -> (match (((((v_dottedFieldSelector prefix) ns) dtb__352) dtb__353) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (Base_dDiagnostic.C_Check_OkC (dtb__357))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_ModuleNotImported (dtb__352))) dtb__352))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) (((((((v_resolveGlobal modules) label) prefix) ns) imports) scope) dtb__352))) (fun (n : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (n, sp))) dtb__353) sp))))))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)))

# 1165 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveDoBindTry = (fun (mc0 : Base_dLoc.t_Span) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc6 : string B_dData_dList.t_List) (mc7 : string B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__358, dtb__359) -> (match dtb__359 with
  | B_dData_dList.C_List_Nil -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan mc0)) (((((((v_resolveGlobal mc1) mc2) mc3) mc4) mc5) mc6) dtb__358))
  | _ -> (match (((((((v_resolveGlobal mc1) mc2) mc3) mc4) mc5) mc6) dtb__358) with
  | Base_dDiagnostic.C_Check_OkC (dtb__360) -> (Base_dDiagnostic.C_Check_OkC (dtb__360))
  | Base_dDiagnostic.C_Check_ErrC (dtb__361) -> ((((((((v_resolveDoBindTry mc0) mc1) mc2) mc3) mc4) mc5) mc6) dtb__359)
  | _ -> failwith "DT: impossible branch"
)
)
  | B_dData_dList.C_List_Nil -> (((Base_dErrorCatalog_dResolve.v_rnAt1 mc0) (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (">>="))) ">>=")
  | _ -> failwith "DT: impossible branch"
))

# 1159 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDoBind = (fun (blockSpan : Base_dLoc.t_Span) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) -> ((((((((v_resolveDoBindTry blockSpan) modules) label) prefix) ns) imports) scope) v_doBindNameCandidates))

# 1419 "Vuna/Compiler/Loader/Resolve.vuna"
let v_typeProjectionBase = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (bound : string B_dData_dList.t_List) (head : string) -> (match (((((((v_resolveGlobal modules) label) prefix) ns) imports) bound) head) with
  | Base_dDiagnostic.C_Check_OkC (dtb__362) -> dtb__362
  | Base_dDiagnostic.C_Check_ErrC (dtb__363) -> head
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDottedTypeExpr = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (bound : string B_dData_dList.t_List) (name : string) (sp : Frontend_dAst.t_NodeRef) -> (match (Base_dLoc.v_splitOnDot name) with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.v_icInternal "empty dotted name")
  | B_dData_dList.C_List__x58__x58_ (dtb__364, dtb__365) -> (if ((B_dData_dList.v_memName dtb__364) bound) then (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar (dtb__364, sp))) dtb__365) sp))) else (if (v_isLowerTypeName dtb__364) then (match (((((v_dottedFieldSelector prefix) ns) dtb__364) dtb__365) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__366) -> (Base_dDiagnostic.C_Check_OkC (dtb__366))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((((v_foldFieldChain (Frontend_dAst.C_Expr_EVar ((((((((v_typeProjectionBase modules) label) prefix) ns) imports) bound) dtb__364), sp))) dtb__365) sp)))
  | _ -> failwith "DT: impossible branch"
) else (match ((((((v_resolveTypeName modules) label) prefix) ns) imports) name) with
  | Base_dDiagnostic.C_Check_OkC (dtb__367) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__367, sp))))
  | Base_dDiagnostic.C_Check_ErrC (dtb__368) -> (match (((((v_dottedFieldSelector prefix) ns) dtb__364) dtb__365) sp) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__369) -> (Base_dDiagnostic.C_Check_OkC (dtb__369))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan sp))) (Base_dDiagnostic.C_Check_ErrC (dtb__368)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))

# 1466 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveTypeExprScoped = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (bound : string B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match (v_normalizeTypeSyntaxNames ty) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__370) -> ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtb__370)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveTypeExprScopedRaw fuel) modules) label) prefix) ns) imports) bound) ty)
  | _ -> failwith "DT: impossible branch"
)))
# 1483 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveTypeExprScopedRaw = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (bound : string B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut8 = ty in (match nd_uscrut8 with
  | Frontend_dAst.C_Expr_EPi (dtb__371, dtb__372, dtb__373, dtb__374, dtb__375, dtb__376) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtb__374)) (fun (dom2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) (B_dData_dList.C_List__x58__x58_ (dtb__371, bound))) dtb__375)) (fun (cod2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EPi (dtb__371, dtb__372, dtb__373, dom2, cod2, dtb__376))))))))
  | Frontend_dAst.C_Expr_EApp (dtb__377, dtb__378, dtb__379) -> (match dtb__377 with
  | Frontend_dAst.C_Expr_EVar (dtb__380, dtb__381) -> (if (v_isUniverseName dtb__380) then (Base_dDiagnostic.C_Check_OkC (ty)) else ((((((((((v_resolveTypeApp fuel) modules) label) prefix) ns) imports) bound) dtb__377) dtb__378) dtb__379))
  | _ -> ((((((((((v_resolveTypeApp fuel) modules) label) prefix) ns) imports) bound) dtb__377) dtb__378) dtb__379)
)
  | Frontend_dAst.C_Expr_EVar (dtb__382, dtb__383) -> (if ((B_dData_dList.v_memName dtb__382) bound) then (Base_dDiagnostic.C_Check_OkC (ty)) else (if (Frontend_dReserved.v_isMacroRefName dtb__382) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_macroRefTarget dtb__382), dtb__383)))) else (if (Frontend_dReserved.v_isMacroSyntaxName dtb__382) then (Base_dDiagnostic.v_icInternal ("unexpanded macro invocation " ^ dtb__382)) else (if (Frontend_dReserved.v_isInternalSyntaxName dtb__382) then (if (((v_isAllowedInternalName ns) prefix) dtb__382) then (Base_dDiagnostic.C_Check_OkC (ty)) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__383))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownType (dtb__382))) dtb__382))) else (if (Base_dLoc.v_containsDot dtb__382) then ((((((((v_resolveDottedTypeExpr modules) label) prefix) ns) imports) bound) dtb__382) dtb__383) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__383))) ((((((v_resolveTypeName modules) label) prefix) ns) imports) dtb__382))) (fun (n : string) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (n, dtb__383)))))))))))
  | Frontend_dAst.C_Expr_EStr (dtb__384, dtb__385) -> (Base_dDiagnostic.C_Check_OkC (ty))
  | Frontend_dAst.C_Expr_EInt (dtb__386, dtb__387) -> (Base_dDiagnostic.C_Check_OkC (ty))
  | _ -> (v_invalidTypeExpr ty)
))))
# 1507 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveTypeApp = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (bound : string B_dData_dList.t_List) (fn : Frontend_dAst.t_Expr) (args : Frontend_dAst.t_Expr B_dData_dList.t_List) (sp : Frontend_dAst.t_NodeRef) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) fn)) (fun (fn2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (dtv : Frontend_dAst.t_Expr) -> ((((((((v_resolveTypeExprScoped (fuel - 1)) modules) label) prefix) ns) imports) bound) dtv))) args)) (fun (args2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp (fn2, args2, sp)))))))))

# 1434 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveConstraintExprScoped = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (bound : string B_dData_dList.t_List) (cx : Frontend_dAst.t_Expr) -> (match (v_constraintHeadOf cx) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (match ((((((v_resolveTypeName modules) label) prefix) ns) imports) dtb__388) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__389) -> ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_exprSpan cx))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownClass (dtb__388))) dtb__388))
  | Base_dDiagnostic.C_Check_OkC (dtb__390) -> ((((((((v_resolveTypeExprScoped v_resolveFuelBound) modules) label) prefix) ns) imports) bound) cx)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveTypeExprScoped v_resolveFuelBound) modules) label) prefix) ns) imports) bound) cx)
  | _ -> failwith "DT: impossible branch"
))

# 853 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveBindingSig = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc6 : string B_dData_dList.t_List) (mc7 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> (match mc7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__391).Frontend_dAst.f_BindingSig_sigType)) (fun (ty2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped mc1) mc2) mc3) mc4) mc5) mc6) cx))) (dtb__391).Frontend_dAst.f_BindingSig_sigCtx)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Frontend_dAst.f_BindingSig_sigCtx = ctx2; Frontend_dAst.f_BindingSig_sigType = ty2; Frontend_dAst.f_BindingSig_sigRef = (dtb__391).Frontend_dAst.f_BindingSig_sigRef }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
))

# 861 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_resolveBindingValue = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc6 : string B_dData_dList.t_List) (mc7 : Frontend_dAst.t_BindingValue) -> (match mc7 with
  | Frontend_dAst.C_BindingValue_BClauses (dtb__392) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (c : Frontend_dAst.t_LocalClause) -> ((((((((v_resolveLocalClause (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) c))) dtb__392)) (fun (cs : Frontend_dAst.t_LocalClause B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BClauses (cs))))))
  | Frontend_dAst.C_BindingValue_BVal (dtb__393) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__393)) (fun (e2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_BindingValue_BVal (e2))))))
  | _ -> failwith "DT: impossible branch"
))
# 872 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveLocalClause = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (clause : Frontend_dAst.t_LocalClause) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind (((((((v_resolveLocalPats (fuel - 1)) modules) label) prefix) ns) imports) (clause).Frontend_dAst.f_LocalClause_lcPats)) (fun (p : (Frontend_dAst.t_Pat B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__394; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__395 } -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__395) scope)) (clause).Frontend_dAst.f_LocalClause_lcBody)) (fun (body2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_LocalClause_lcPats = dtb__394; Frontend_dAst.f_LocalClause_lcBody = body2; Frontend_dAst.f_LocalClause_lcRef = (clause).Frontend_dAst.f_LocalClause_lcRef; Frontend_dAst.f_LocalClause_lcHead = (clause).Frontend_dAst.f_LocalClause_lcHead }))))
  | _ -> failwith "DT: impossible branch"
)))))
# 901 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveLet = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (rec_u : bool) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (if rec_u then (((((((((v_resolveRecLet (fuel - 1)) modules) label) prefix) ns) imports) scope) binds) body) else (((((((((v_resolveLetSeq (fuel - 1)) modules) label) prefix) ns) imports) scope) binds) body))))
# 910 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveLetSeq = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match binds with
  | B_dData_dList.C_List_Nil -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = b }))))
  | B_dData_dList.C_List__x58__x58_ (dtb__396, dtb__397) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__396).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__396).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) (dtb__396).Frontend_dAst.f_Binding_bindPat)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__398; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__399 } -> ((Base_dCheck.v_bind (((((((((v_resolveLetSeq (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__399) scope)) dtb__397) body)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__400; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__398; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__396).Frontend_dAst.f_Binding_bindRef }, dtb__400)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))
# 936 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveRecLet = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) (body : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut9 = ((((((v_collectRecBinds modules) label) prefix) ns) imports) binds) in (match nd_uscrut9 with
  | Base_dDiagnostic.C_Check_OkC (dtb__402) -> (match dtb__402 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__403; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__404 } -> (let scope2 = ((B_dData_dList.v_append dtb__403) scope) in ((Base_dCheck.v_bind ((((((((v_resolveRecValues (fuel - 1)) modules) label) prefix) ns) imports) scope2) dtb__404)) (fun (values2 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope2) body)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = values2; B_dData_dTuple.f_Tuple2_t2_u1 = b })))))))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb__405) -> (Base_dDiagnostic.C_Check_ErrC (dtb__405))
  | _ -> failwith "DT: impossible branch"
))))
# 964 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveRecValues = (fun (mc0 : int) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc6 : string B_dData_dList.t_List) (mc7 : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (match mc7 with
  | B_dData_dList.C_List__x58__x58_ (dtb__406, dtb__407) -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__406).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__406).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind ((((((((v_resolveRecValues (mc0 - 1)) mc1) mc2) mc3) mc4) mc5) mc6) dtb__407)) (fun (tail : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = (dtb__406).Frontend_dAst.f_Binding_bindPat; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__406).Frontend_dAst.f_Binding_bindRef }, tail)))))))))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil)))
  | _ -> failwith "DT: impossible branch"
))
# 1079 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveExpr = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match (v_normalizeSyntaxNames expr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__408) -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__408)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_resolveExprRaw fuel) modules) label) prefix) ns) imports) scope) expr)
  | _ -> failwith "DT: impossible branch"
)))
# 1088 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveExprRaw = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (expr : Frontend_dAst.t_Expr) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match expr with
  | Frontend_dAst.C_Expr_EVar (dtb__409, dtb__410) -> (if (Frontend_dReserved.v_isHoleName dtb__409) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__409, dtb__410)))) else (if (if ((B_dData_dString.v_startsWith "!") dtb__409) then ((String.length dtb__409) > 1) else false) then ((v_hiddenRef dtb__409) dtb__410) else (if (Frontend_dReserved.v_isMacroRefName dtb__409) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_macroRefTarget dtb__409), dtb__410)))) else (if (Frontend_dReserved.v_isMacroSyntaxName dtb__409) then (Base_dDiagnostic.v_icInternal ("unexpanded macro invocation " ^ dtb__409)) else (if (Frontend_dReserved.v_isInternalSyntaxName dtb__409) then (if (((v_isAllowedInternalName ns) prefix) dtb__409) then (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EVar (dtb__409, dtb__410)))) else ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__410))) ((Base_dErrorCatalog_dResolve.v_rnNoLoc1 (Base_dErrorCatalog_dResolve.C_RnError_UnknownVariable (dtb__409))) dtb__409))) else (if (Base_dLoc.v_containsDot dtb__409) then ((((((((v_resolveDottedExpr modules) label) prefix) ns) imports) scope) dtb__409) dtb__410) else ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__410))) (((((((v_resolveGlobal modules) label) prefix) ns) imports) scope) dtb__409))) (fun (n : string) -> (((((v_checkDebugConstruct (ns).Loader_dModules.f_Namespaces_nsRelease) dtb__410) dtb__409) n) scope)))))))))
  | Frontend_dAst.C_Expr_EInt (dtb__411, dtb__412) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EInt (dtb__411, dtb__412))))
  | Frontend_dAst.C_Expr_EStr (dtb__413, dtb__414) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EStr (dtb__413, dtb__414))))
  | Frontend_dAst.C_Expr_EFloat (dtb__415, dtb__416) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EFloat (dtb__415, dtb__416))))
  | Frontend_dAst.C_Expr_EInterp (dtb__417, dtb__418) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapInterpExpr (((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope)) dtb__417)) (fun (ps : Frontend_dAst.t_InterpPart B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC (((v_lowerTemplate dtb__418) ps)))))
  | Frontend_dAst.C_Expr_ELam (dtb__419, dtb__420, dtb__421) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__421))) ((Base_dCheck.v_traverse (v_checkBinder label)) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__419)))) (fun (_u : string B_dData_dList.t_List) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ELam (dtb__419, dtb__420, dtb__421)))))
  | Frontend_dAst.C_Expr_EApp (dtb__422, dtb__423, dtb__424) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EApp (dtb__422, dtb__423, dtb__424)))
  | Frontend_dAst.C_Expr_EPi (dtb__425, dtb__426, dtb__427, dtb__428, dtb__429, dtb__430) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EPi (dtb__425, dtb__426, dtb__427, dtb__428, dtb__429, dtb__430)))
  | Frontend_dAst.C_Expr_ELet (dtb__431, dtb__432, dtb__433, dtb__434) -> ((Base_dCheck.v_bind ((((((((((v_resolveLet (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__433) dtb__431) dtb__432)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__435; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__436 } -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__435, dtb__436, dtb__433, dtb__434))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_Expr_ECase (dtb__437, dtb__438, dtb__439) -> ((((Frontend_dAstWalk.v_mapScopedExprPat ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) ((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ECase (dtb__437, dtb__438, dtb__439)))
  | Frontend_dAst.C_Expr_EIf (dtb__440, dtb__441, dtb__442, dtb__443) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EIf (dtb__440, dtb__441, dtb__442, dtb__443)))
  | Frontend_dAst.C_Expr_EField (dtb__444, dtb__445, dtb__446) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_EField (dtb__444, dtb__445, dtb__446)))
  | Frontend_dAst.C_Expr_ERecord (dtb__447, dtb__448, dtb__449) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__449))) ((((((v_resolveCtor modules) label) prefix) ns) imports) dtb__447))) (fun (name2 : string) -> ((Base_dCheck.v_bind ((Frontend_dAstWalk.v_mapFieldExprs (((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope)) dtb__448)) (fun (fs : (string, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ERecord (name2, fs, dtb__449))))))))
  | Frontend_dAst.C_Expr_ERecUpdate (dtb__450, dtb__451, dtb__452) -> (((Frontend_dAstWalk.v_mapScopedExpr ((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports)) scope) (Frontend_dAst.C_Expr_ERecUpdate (dtb__450, dtb__451, dtb__452)))
  | Frontend_dAst.C_Expr_EDo (dtb__453, dtb__454) -> (((((((((v_resolveDo (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__453) (Frontend_dAst.v_nodeRefSpan dtb__454))
  | _ -> failwith "DT: impossible branch"
)))
# 1138 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveDo = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (stmts : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (blockSpan : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut9 = stmts in (match nd_uscrut9 with
  | B_dData_dList.C_List__x58__x58_ (dtb__455, dtb__456) -> (match dtb__455 with
  | Frontend_dAst.C_DoStmt_DExpr (dtb__457, dtb__458) -> (match dtb__456 with
  | B_dData_dList.C_List_Nil -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__457)
  | _ -> ((Base_dCheck.v_bind (((((((v_resolveDoBind blockSpan) modules) label) prefix) ns) imports) scope)) (fun (bindName : string) -> ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) stmts) blockSpan)))
)
  | _ -> ((Base_dCheck.v_bind (((((((v_resolveDoBind blockSpan) modules) label) prefix) ns) imports) scope)) (fun (bindName : string) -> ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) stmts) blockSpan)))
)
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At blockSpan) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement)
  | _ -> failwith "DT: impossible branch"
))))
# 1185 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveDoChain = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (bindName : string) (stmts : Frontend_dAst.t_DoStmt B_dData_dList.t_List) (blockSpan : Base_dLoc.t_Span) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (let nd_uscrut10 = stmts in (match nd_uscrut10 with
  | B_dData_dList.C_List__x58__x58_ (dtb__459, dtb__460) -> (match dtb__459 with
  | Frontend_dAst.C_DoStmt_DBind (dtb__461, dtb__462, dtb__463) -> (match dtb__461 with
  | Frontend_dAst.C_Pat_PWild (dtb__464) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__462)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) dtb__460) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoIgnore (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), (B_dData_dList.C_List__x58__x58_ (e2, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "_"; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, B_dData_dList.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463))))))))))
  | Frontend_dAst.C_Pat_PVar (dtb__465, dtb__466) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__462)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) (B_dData_dList.C_List__x58__x58_ (dtb__465, scope))) bindName) dtb__460) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoBind (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), (B_dData_dList.C_List__x58__x58_ (e2, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__465; B_dData_dTuple.f_Tuple2_t2_u1 = ((Base_dLoc.v_spanAtName dtb__465) (Frontend_dAst.v_nodeRefSpan dtb__466)) }, B_dData_dList.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463))))))))))
  | _ -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__461)) (fun (rp : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match rp with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__467; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__468 } -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__462)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__468) scope)) bindName) dtb__460) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoBind (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), (B_dData_dList.C_List__x58__x58_ (e2, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Frontend_dReserved.v_doPatternBinderName; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, B_dData_dList.C_List_Nil)), (Frontend_dAst.C_Expr_ECase ((Frontend_dAst.C_Expr_EVar (Frontend_dReserved.v_doPatternBinderName, (Frontend_dAst.v_detachedNodeRef Base_dLoc.v_spanEmpty))), (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Alt_altPat = dtb__467; Frontend_dAst.f_Alt_altBody = tail; Frontend_dAst.f_Alt_altRef = Frontend_dAst.v_noNodeRef }, B_dData_dList.C_List_Nil)), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__463))))))))))
  | _ -> failwith "DT: impossible branch"
)))
)
  | Frontend_dAst.C_DoStmt_DLet (dtb__469, dtb__470) -> ((Base_dCheck.v_bind ((((((((v_resolveDoLet (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__469)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__471; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__472 } -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__472) scope)) bindName) dtb__460) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_ELet (dtb__471, tail, false, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__470))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | Frontend_dAst.C_DoStmt_DExpr (dtb__473, dtb__474) -> (match dtb__460 with
  | B_dData_dList.C_List_Nil -> ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__473)
  | _ -> ((Base_dCheck.v_bind ((((((((v_resolveExpr (fuel - 1)) modules) label) prefix) ns) imports) scope) dtb__473)) (fun (e2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((((((((((v_resolveDoChain (fuel - 1)) modules) label) prefix) ns) imports) scope) bindName) dtb__460) blockSpan)) (fun (tail : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Expr_EApp ((Frontend_dAst.C_Expr_EVar ((Frontend_dReserved.v_reservedText (Frontend_dReserved.C_Reserved_RsDoIgnore (bindName))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__474)))), (B_dData_dList.C_List__x58__x58_ (e2, (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Expr_ELam ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = "_"; B_dData_dTuple.f_Tuple2_t2_u1 = Base_dLoc.v_spanEmpty }, B_dData_dList.C_List_Nil)), tail, (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__474)))), B_dData_dList.C_List_Nil)))), (Frontend_dAst.v_detachedNodeRef (Frontend_dAst.v_nodeRefSpan dtb__474))))))))))
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> ((Base_dErrorCatalog_dLexParse.v_psErr0At blockSpan) Base_dErrorCatalog_dLexParse.C_PsError_DoBlockNeedsStatement)
  | _ -> failwith "DT: impossible branch"
))))
# 1214 "Vuna/Compiler/Loader/Resolve.vuna"
and v_resolveDoLet = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (scope : string B_dData_dList.t_List) (binds : Frontend_dAst.t_Binding B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.v_icFuel "resolver") else (match binds with
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }))
  | B_dData_dList.C_List__x58__x58_ (dtb__475, dtb__476) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingSig (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__475).Frontend_dAst.f_Binding_bindSig)) (fun (sig2 : Frontend_dAst.t_BindingSig B_dData_dMaybe.t_Maybe) -> ((Base_dCheck.v_bind ((((((((v_resolveBindingValue (fuel - 1)) modules) label) prefix) ns) imports) scope) (dtb__475).Frontend_dAst.f_Binding_bindValue)) (fun (value2 : Frontend_dAst.t_BindingValue) -> ((Base_dCheck.v_bind (((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports) (dtb__475).Frontend_dAst.f_Binding_bindPat)) (fun (p : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__477; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__478 } -> ((Base_dCheck.v_bind ((((((((v_resolveDoLet (fuel - 1)) modules) label) prefix) ns) imports) ((B_dData_dList.v_append dtb__478) scope)) dtb__476)) (fun (r : (Frontend_dAst.t_Binding B_dData_dList.t_List, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__479; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__480 } -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ Frontend_dAst.f_Binding_bindPat = dtb__477; Frontend_dAst.f_Binding_bindValue = value2; Frontend_dAst.f_Binding_bindSig = sig2; Frontend_dAst.f_Binding_bindRef = (dtb__475).Frontend_dAst.f_Binding_bindRef }, dtb__479)); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__478) dtb__480) }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)))

# 1428 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveConstraintExpr = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped modules) label) prefix) ns) imports) B_dData_dList.C_List_Nil) cx))

# 1448 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveTypeExpr = (fun (fuel : int) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (ty : Frontend_dAst.t_Expr) -> ((((((((v_resolveTypeExprScoped fuel) modules) label) prefix) ns) imports) B_dData_dList.C_List_Nil) ty))

# 1518 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveCtorSpec = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc5 : string) (mc6 : Frontend_dAst.t_Ctor) -> (match mc6 with
  | { Frontend_dAst.f_Ctor_ctorName = dtb__481; Frontend_dAst.f_Ctor_ctorType = dtb__482; Frontend_dAst.f_Ctor_ctorArity = dtb__483; Frontend_dAst.f_Ctor_ctorRef = dtb__484 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__484))) ((((v_resolveCtorDecl mc1) mc2) mc5) dtb__481))) (fun (c2 : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__482)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Ctor_ctorName = c2; Frontend_dAst.f_Ctor_ctorType = ty2; Frontend_dAst.f_Ctor_ctorArity = dtb__483; Frontend_dAst.f_Ctor_ctorRef = dtb__484 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 1563 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveRecordField = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Field) -> (match mc5 with
  | { Frontend_dAst.f_Field_fieldName = dtb__485; Frontend_dAst.f_Field_fieldType = dtb__486; Frontend_dAst.f_Field_fieldRef = dtb__487 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__487))) ((v_checkBinder mc1) dtb__485))) (fun (_u : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__486)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_Field_fieldName = dtb__485; Frontend_dAst.f_Field_fieldType = ty2; Frontend_dAst.f_Field_fieldRef = dtb__487 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 1569 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveClassMethod = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc5 : string B_dData_dList.t_List) (mc6 : Frontend_dAst.t_ClassMethod) -> (match mc6 with
  | { Frontend_dAst.f_ClassMethod_classMethodName = dtb__488; Frontend_dAst.f_ClassMethod_classMethodCtx = dtb__489; Frontend_dAst.f_ClassMethod_classMethodType = dtb__490; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__491 } -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__491))) (((v_resolveTopName mc1) mc2) dtb__488))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped mc0) mc1) mc2) mc3) mc4) mc5) cx))) dtb__489)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveTypeExprScoped v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) mc5) dtb__490)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ({ Frontend_dAst.f_ClassMethod_classMethodName = n; Frontend_dAst.f_ClassMethod_classMethodCtx = ctx2; Frontend_dAst.f_ClassMethod_classMethodType = ty2; Frontend_dAst.f_ClassMethod_classMethodRef = dtb__491 }))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1575 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveInstanceMethod = (fun (mc0 : Loader_dModules.t_Module B_dData_dList.t_List) (mc1 : string) (mc2 : string) (mc3 : Loader_dModules.t_Namespaces) (mc4 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc5 : Frontend_dAst.t_Decl) -> (match mc5 with
  | Frontend_dAst.C_Decl_DFun (dtb__492, dtb__493, dtb__494, dtb__495) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__495))) ((v_checkTopName mc1) dtb__492))) (fun (_u : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4)) dtb__493)) (fun (parts : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) dtb__494)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (dtb__492, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__495))))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__496, dtb__497, dtb__498, dtb__499) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__499))) ((v_checkTopName mc1) dtb__496))) (fun (_u : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr mc0) mc1) mc2) mc3) mc4) cx))) dtb__497)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) mc0) mc1) mc2) mc3) mc4) dtb__498)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (dtb__496, ctx2, ty2, dtb__499))))))))))
  | _ -> (Base_dDiagnostic.v_icInternal "unexpected instance body declaration")
))

# 1524 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDecl = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (d : Frontend_dAst.t_Decl) -> (match d with
  | Frontend_dAst.C_Decl_DData (dtb__500, dtb__501, dtb__502, dtb__503, dtb__504, dtb__505, dtb__506, dtb__507, dtb__508, dtb__509) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__509))) (((v_resolveTypeTopName label) prefix) dtb__500))) (fun (dn : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__502)) (fun (kind2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveCtorSpec modules) label) prefix) ns) imports) dtb__500)) dtb__503)) (fun (ctors2 : Frontend_dAst.t_Ctor B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveDataDeriving modules) label) prefix) ns) imports) dtb__500)) dtb__504)) (fun (ds2 : string B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DData (dn, dtb__501, kind2, ctors2, ds2, dtb__505, dtb__506, dtb__507, dtb__508, dtb__509))))))))))))
  | Frontend_dAst.C_Decl_DRecord (dtb__510, dtb__511, dtb__512, dtb__513, dtb__514, dtb__515, dtb__516) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__516))) (((v_resolveTypeTopName label) prefix) dtb__510))) (fun (dn : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveRecordField modules) label) prefix) ns) imports)) dtb__512)) (fun (fields2 : Frontend_dAst.t_Field B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveRecordDeriving modules) label) prefix) ns) imports)) dtb__513)) (fun (ds2 : string B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DRecord (dn, dtb__511, fields2, ds2, dtb__514, dtb__515, dtb__516))))))))))
  | Frontend_dAst.C_Decl_DClass (dtb__517, dtb__518, dtb__519, dtb__520, dtb__521) -> (let bound = ((B_dData_dList.v_map Frontend_dAst.v_classParamName) dtb__518) in ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__521))) (((v_resolveTypeTopName label) prefix) dtb__517))) (fun (tn : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> (((((((v_resolveConstraintExprScoped modules) label) prefix) ns) imports) bound) cx))) dtb__519)) (fun (ss : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolveClassMethod modules) label) prefix) ns) imports) bound)) dtb__520)) (fun (ms : Frontend_dAst.t_ClassMethod B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DClass (tn, dtb__518, ss, ms, dtb__521)))))))))))
  | Frontend_dAst.C_Decl_DInstance (dtb__522, dtb__523, dtb__524, dtb__525) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr modules) label) prefix) ns) imports) cx))) dtb__522)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__523)) (fun (head2 : Frontend_dAst.t_Expr) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (((((v_resolveInstanceMethod modules) label) prefix) ns) imports)) dtb__524)) (fun (ms : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DInstance (ctx2, head2, ms, dtb__525))))))))))
  | Frontend_dAst.C_Decl_DSig (dtb__526, dtb__527, dtb__528, dtb__529) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__529))) ((((v_resolveTopValueName ns) label) prefix) dtb__526))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse (fun (cx : Frontend_dAst.t_Expr) -> ((((((v_resolveConstraintExpr modules) label) prefix) ns) imports) cx))) dtb__527)) (fun (ctx2 : Frontend_dAst.t_Expr B_dData_dList.t_List) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__528)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DSig (n, ctx2, ty2, dtb__529))))))))))
  | Frontend_dAst.C_Decl_DAxiom (dtb__530, dtb__531, dtb__532) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__532))) ((((v_resolveTopValueName ns) label) prefix) dtb__530))) (fun (n : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__531)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DAxiom (n, ty2, dtb__532))))))))
  | Frontend_dAst.C_Decl_DExtern (dtb__533, dtb__534, dtb__535, dtb__536) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__536))) ((((v_resolveTopValueName ns) label) prefix) dtb__533))) (fun (n : string) -> ((Base_dCheck.v_bind (((((((v_resolveTypeExpr v_resolveFuelBound) modules) label) prefix) ns) imports) dtb__535)) (fun (ty2 : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DExtern (n, dtb__534, ty2, dtb__536))))))))
  | Frontend_dAst.C_Decl_DFun (dtb__537, dtb__538, dtb__539, dtb__540) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__540))) ((((v_resolveTopValueName ns) label) prefix) dtb__537))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) modules) label) prefix) ns) imports)) dtb__538)) (fun (parts : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) modules) label) prefix) ns) imports) ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) dtb__539)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (n, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__540))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 1634 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveDeclWithImplicitScopes = (fun (mc0 : (string, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Loader_dModules.t_Module B_dData_dList.t_List) (mc2 : string) (mc3 : string) (mc4 : Loader_dModules.t_Namespaces) (mc5 : Frontend_dAst.t_Import B_dData_dList.t_List) (mc6 : Frontend_dAst.t_Decl) -> (match mc6 with
  | Frontend_dAst.C_Decl_DFun (dtb__541, dtb__542, dtb__543, dtb__544) -> ((Base_dCheck.v_bind ((Base_dDiagnostic.v_onErrDiag (Base_dDiagnostic.v_withFallbackSpan (Frontend_dAst.v_nodeRefSpan dtb__544))) ((((v_resolveTopValueName mc4) mc2) mc3) dtb__541))) (fun (n : string) -> ((Base_dCheck.v_bind ((Base_dCheck.v_traverse ((((((v_resolvePattern v_resolveFuelBound) mc1) mc2) mc3) mc4) mc5)) dtb__542)) (fun (parts : (Frontend_dAst.t_Pat, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCheck.v_bind ((((((((v_resolveExpr v_resolveFuelBound) mc1) mc2) mc3) mc4) mc5) ((B_dData_dList.v_append ((B_dData_dList.v_concatMap B_dData_dTuple_dOps.v_secondOf) parts)) ((v_scopeNamesOf dtb__541) mc0))) dtb__543)) (fun (b : Frontend_dAst.t_Expr) -> (Base_dDiagnostic.C_Check_OkC ((Frontend_dAst.C_Decl_DFun (n, ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) parts), b, dtb__544))))))))))
  | _ -> ((((((v_resolveDecl mc1) mc2) mc3) mc4) mc5) mc6)
))

# 1682 "Vuna/Compiler/Loader/Resolve.vuna"
let v_implicitBinderDomainNames = (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_strTypeName, (B_dData_dList.C_List__x58__x58_ ("Base.Data.String.String", (B_dData_dList.C_List__x58__x58_ ("Type", (B_dData_dList.C_List__x58__x58_ ("Row", (B_dData_dList.C_List__x58__x58_ (Base_dIntrinsics.v_effRowFamilyName, B_dData_dList.C_List_Nil))))))))))

# 1686 "Vuna/Compiler/Loader/Resolve.vuna"
let v_isImplicitBinderDomain = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EVar (dtb__545, dtb__546) -> ((B_dData_dList.v_memName dtb__545) v_implicitBinderDomainNames)
  | _ -> false
))

# 1611 "Vuna/Compiler/Loader/Resolve.vuna"
let[@tail_mod_cons] rec v_leadingImplicitNames = (fun (mc0 : Frontend_dAst.t_Expr) -> (match mc0 with
  | Frontend_dAst.C_Expr_EPi (dtb__547, dtb__548, dtb__549, dtb__550, dtb__551, dtb__552) -> (if dtb__548 then (if (dtb__547 = "_") then (v_leadingImplicitNames dtb__551) else (if (v_isImplicitBinderDomain dtb__550) then (B_dData_dList.C_List__x58__x58_ (dtb__547, (v_leadingImplicitNames dtb__551))) else (v_leadingImplicitNames dtb__551))) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 1599 "Vuna/Compiler/Loader/Resolve.vuna"
let rec v_implicitScopeTable = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__553, dtb__554) -> (match dtb__553 with
  | Frontend_dAst.C_Decl_DSig (dtb__555, dtb__556, dtb__557, dtb__558) -> (let names = (B_dData_dList.v_nubNames ((B_dData_dList.v_append (v_leadingImplicitNames dtb__557)) ((B_dData_dList.v_concatMap v_exprLowerNames) dtb__556))) in (match names with
  | B_dData_dList.C_List_Nil -> (v_implicitScopeTable dtb__554)
  | _ -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__555; B_dData_dTuple.f_Tuple2_t2_u1 = names }, (v_implicitScopeTable dtb__554)))
))
  | _ -> (v_implicitScopeTable dtb__554)
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1587 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveProgram = (fun (modules : Loader_dModules.t_Module B_dData_dList.t_List) (label : string) (prefix : string) (ns : Loader_dModules.t_Namespaces) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (let implicitScopes = (v_implicitScopeTable decls) in ((Base_dCheck.v_traverse ((((((v_resolveDeclWithImplicitScopes implicitScopes) modules) label) prefix) ns) imports)) decls)))

# 1643 "Vuna/Compiler/Loader/Resolve.vuna"
let v_resolveEntry = (fun (release : bool) (modules : Loader_dModules.t_Module B_dData_dList.t_List) (entryPkg : string) (entryModule : string) (imports : Frontend_dAst.t_Import B_dData_dList.t_List) (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((((((v_resolveProgram modules) "<entry>") entryModule) { ((((v_namespacesOfWith release) modules) decls) imports) with Loader_dModules.f_Namespaces_nsPackage = entryPkg; Loader_dModules.f_Namespaces_nsEntryModule = entryModule }) imports) decls))
