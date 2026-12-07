open Vuna_runtime
type t_SplitGenCtx = { f_SplitGenCtx_sgcEnv : Lowering_dContext.t_LwEnv; f_SplitGenCtx_sgcAllDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List; f_SplitGenCtx_sgcDefOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDefUnitT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataUnitT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcOrdered : string Vuna_dCore.t_List; f_SplitGenCtx_sgcDefBuckets : (string, Elab_dTypes.t_DtDef Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataBuckets : (string, Elab_dTypes.t_DtData Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcNormPath : (string) -> string; f_SplitGenCtx_sgcEffArity : (string, int) B_dContainer_dHashMap.t_HashMap }

# 48 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitPathOfModule = (fun (modName : string) -> ((Base_dLoc.v_joinSlashes (Base_dLoc.v_splitOnDot modName)) ^ ".ml"))

# 51 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_compilerPkgPrefix = "Vuna.Compiler."

# 54 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_basePkgPrefix = "Base."

# 57 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitPathOf = (fun (m : string) -> (if ((B_dData_dString.v_startsWith v_compilerPkgPrefix) m) then (((dtp_substring (String.length v_compilerPkgPrefix)) ((String.length m) - (String.length v_compilerPkgPrefix))) m) else (if ((B_dData_dString.v_startsWith v_basePkgPrefix) m) then ("B." ^ (((dtp_substring (String.length v_basePkgPrefix)) ((String.length m) - (String.length v_basePkgPrefix))) m)) else m)))

# 43 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitUnitOfModule = (fun (modName : string) -> (Vuna_dTarget_dOcaml_dDecl.v_sanitizeName (v_unitPathOf modName)))

# 69 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_locRowName = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__0; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitOfLocName = (fun (name : string) -> (let p = (Driver_dOwner.v_modulePrefixOfName name) in (if (p = "") then (v_splitUnitOfModule Driver_dOwner.v_entryOwner) else (v_splitUnitOfModule p))))

# 80 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mainInitPrologue = "open Vuna_runtime\nlet () = dt_record_backtrace true\n"

# 88 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_ownerTblOf = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 97 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_defBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc2 : (string, Elab_dTypes.t_DtDef Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__3, dtb__4) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDefName dtb__3)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> dtb__5
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_defBucketsGo mc0) dtb__4) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) owner) (Vuna_dCore.C_List__x58__x58_ (dtb__3, bucket))) mc2))))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (((v_defBucketsGo ownerT) (B_dData_dList.v_reverse defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 114 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_dataBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (mc2 : (string, Elab_dTypes.t_DtData Vuna_dCore.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__7, dtb__8) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDataName dtb__7)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> dtb__10
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> dtb__9
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_dataBucketsGo mc0) dtb__8) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) owner) (Vuna_dCore.C_List__x58__x58_ (dtb__7, bucket))) mc2))))
  | Vuna_dCore.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 111 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dataBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (((v_dataBucketsGo ownerT) (B_dData_dList.v_reverse datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)))

# 138 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_knownUnit = (fun (units : string Vuna_dCore.t_List) (u : string) -> ((B_dData_dList.v_memName u) units))

# 141 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDepsKnown = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string) (mc2 : string Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (Vuna_dCore.v_not ((v_knownUnit mc0) dtb__11)) then (Base_dDiagnostic.v_icInternal (String.concat "" [mc1; " references unknown unit `"; dtb__11; "`"])) else (if (Vuna_dCore.v_not ((v_knownUnit mc0) mc1)) then (Base_dDiagnostic.v_icInternal (String.concat "" ["split unit `"; mc1; "` is not in the module order"])) else (((v_checkDepsKnown mc0) mc1) dtb__12)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_depsInOrder = (fun (ordered : string Vuna_dCore.t_List) (self : string) (deps : string Vuna_dCore.t_List) -> ((B_dData_dList.v_filter (fun (u : string) -> (if (Vuna_dCore.v_not (u = self)) then ((B_dData_dList.v_memName u) deps) else false))) ordered))

# 155 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitDepsOf = (fun (ordered : string Vuna_dCore.t_List) (self : string) (deps : string Vuna_dCore.t_List) -> ((Base_dCheck.v_bind (((v_checkDepsKnown ordered) self) deps)) (fun (_u : int) -> (Base_dDiagnostic.C_Check_OkC ((((v_depsInOrder ordered) self) deps))))))

# 165 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_uniqueSplitNames = (fun (mc0 : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__13 with
  | { Driver_dSplit.f_SplitFile_splitName = dtb__15; Driver_dSplit.f_SplitFile_splitPath = dtb__16; Driver_dSplit.f_SplitFile_splitText = dtb__17; Driver_dSplit.f_SplitFile_splitDeps = dtb__18 } -> (if ((B_dData_dList.v_memName dtb__15) mc1) then false else ((v_uniqueSplitNames dtb__14) (Vuna_dCore.C_List__x58__x58_ (dtb__15, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitNames = (fun (files : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) -> (if ((v_uniqueSplitNames files) Vuna_dCore.C_List_Nil) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal "split unit name collides with another module (codegen unit naming)")))

# 180 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitAcyclic = (fun (files : Driver_dSplit.t_SplitFile Vuna_dCore.t_List) -> (if (Driver_dSplit.v_splitGraphAcyclic files) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal "split dependency graph has a cycle (unit order is not a DAG)")))

# 193 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityTblOf = (fun (mc0 : Lowering_dContext.t_LwEnv) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__19, dtb__20) -> (let tail = ((v_effArityTblOf mc0) dtb__20) in (match ((Lowering_dContext.v_lwGlobalTyOf (Elab_dTypes.v_dtDefName dtb__19)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (match (Lowering_dTypeRender.v_effArityOfTy dtb__21) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (Elab_dTypes.v_dtDefName dtb__19)) dtb__22) tail)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
))
  | Vuna_dCore.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) Vuna_dCore.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 205 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityOfDefList = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (mc1 : string) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__23, dtb__24) -> (if ((Elab_dTypes.v_dtDefName dtb__23) = mc1) then (Lowering_dTypeRender.v_effArityOfTy (Elab_dTypes.v_dtDefType dtb__23)) else ((v_effArityOfDefList dtb__24) mc1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_effPredFor = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (B_dData_dMaybe.C_Maybe_Just (dtb__25))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityOfDefList defs) n)
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_directPairOf = (fun (effTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (p : (string, string) B_dData_dTuple.t_Tuple2) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (B_dData_dTuple_dOps.v_firstOf p)) effTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (if (dtb__26 > 0) then (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dTuple_dOps.v_firstOf p) ^ "__direct"); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }, Vuna_dCore.C_List_Nil)) else Vuna_dCore.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defsOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) u) (ctx).f_SplitGenCtx_sgcDefBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__27) -> dtb__27
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_datasOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) u) (ctx).f_SplitGenCtx_sgcDataBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mapToUnit = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> ((B_dData_dList.v_map (fun (q : (string, string) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic q)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_splitUnitOfModule (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))) })) pairs))

# 259 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkModuleDeclName = (fun (knownModules : string Vuna_dCore.t_List) (mname : string) (name : string) -> (if (if (mname = Driver_dOwner.v_entryOwner) then (name = "main") else false) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (Base_dLoc.v_containsDot name) then (if ((B_dData_dList.v_memName (Driver_dOwner.v_modulePrefixOfName name)) knownModules) then (Base_dDiagnostic.C_Check_OkC (0)) else (Base_dDiagnostic.v_icInternal (String.concat "" ["module "; mname; " declares `"; name; "` whose module prefix `"; (Driver_dOwner.v_modulePrefixOfName name); "` is not a known module (codegen requires Loader-resolved decls)"]))) else (Base_dDiagnostic.v_icInternal (String.concat "" ["module "; mname; " has an unresolved declaration name `"; name; "` (codegen requires Loader-resolved decls)"])))))

# 273 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDeclNames = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string) (mc2 : string Vuna_dCore.t_List) -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__29, dtb__30) -> ((Base_dCheck.v_bind (((v_checkModuleDeclName mc0) mc1) dtb__29)) (fun (_u : int) -> (((v_checkModuleDeclNames mc0) mc1) dtb__30)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 280 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDecls = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__31, dtb__32) -> ((Base_dCheck.v_bind (((v_checkModuleDeclNames mc0) (Driver_dOwner.v_unitOwnerName dtb__31)) (Driver_dOwner.v_unitOwnerDeclNames dtb__31))) (fun (_u : int) -> ((v_checkModuleDecls mc0) dtb__32)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 291 "Vuna/Compiler/Driver/SplitGen.vuna"
let[@tail_mod_cons] rec v_entryDeclIdentities = (fun (mc0 : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | Frontend_dAst.C_Decl_DSig (dtb__35, dtb__36, dtb__37, dtb__38) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DExtern (dtb__39, dtb__40, dtb__41, dtb__42) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DData (dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DRecord (dtb__53, dtb__54, dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DClass (dtb__60, dtb__61, dtb__62, dtb__63, dtb__64) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__60 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DFun (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_entryDeclIdentities dtb__34)
  | Frontend_dAst.C_Decl_DAxiom (dtb__69, dtb__70, dtb__71) -> (v_entryDeclIdentities dtb__34)
  | Frontend_dAst.C_Decl_DInstance (dtb__72, dtb__73, dtb__74, dtb__75) -> (v_entryDeclIdentities dtb__34)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryDeclKey = (fun (mc0 : (bool, string) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__76; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__77 } -> (if dtb__76 then ("type\t" ^ dtb__77) else ("value\t" ^ dtb__77))
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDeclName = (fun (seen : string Vuna_dCore.t_List) (identity : (bool, string) B_dData_dTuple.t_Tuple2) -> (let name = (B_dData_dTuple_dOps.v_secondOf identity) in (let key = (v_entryDeclKey identity) in (if (name = "") then (Base_dDiagnostic.v_icInternal "entry declaration has an empty name") else (if (Base_dLoc.v_containsDot name) then (if ((Driver_dOwner.v_modulePrefixOfName name) = Driver_dOwner.v_entryOwner) then (if ((B_dData_dList.v_memName key) seen) then (Base_dDiagnostic.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiagnostic.C_Check_OkC (0))) else (Base_dDiagnostic.v_icInternal (String.concat "" ["entry declaration `"; name; "` is neither bare nor under the entry module `"; Driver_dOwner.v_entryOwner; "` (codegen requires Loader-resolved decls)"]))) else (if ((B_dData_dList.v_memName key) seen) then (Base_dDiagnostic.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiagnostic.C_Check_OkC (0))))))))

# 329 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkEntryDeclsGo = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : (bool, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__78, dtb__79) -> ((Base_dCheck.v_bind ((v_checkEntryDeclName mc0) dtb__78)) (fun (_u : int) -> ((v_checkEntryDeclsGo (Vuna_dCore.C_List__x58__x58_ ((v_entryDeclKey dtb__78), mc0))) dtb__79)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 336 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDecls = (fun (decls : Frontend_dAst.t_Decl Vuna_dCore.t_List) -> ((v_checkEntryDeclsGo Vuna_dCore.C_List_Nil) (v_entryDeclIdentities decls)))

# 341 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDefOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__80, dtb__81) -> ((Base_dCheck.v_bind ((Driver_dOwner.v_splitDefOwnerOf mc0) (Elab_dTypes.v_dtDefName dtb__80))) (fun (_u : string) -> ((v_checkDefOwners mc0) dtb__81)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDataOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__82, dtb__83) -> ((Base_dCheck.v_bind ((Driver_dOwner.v_splitDataOwnerOf mc0) dtb__82)) (fun (_u : string) -> ((v_checkDataOwners mc0) dtb__83)))
  | Vuna_dCore.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 353 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkResolvedModules = (fun (meta : Driver_dOwner.t_SplitMeta) (modules : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (runtime : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (datas : Elab_dTypes.t_DtData Vuna_dCore.t_List) -> ((Base_dCheck.v_bind ((v_checkModuleDecls (meta).Driver_dOwner.f_SplitMeta_smKnownModules) modules)) (fun (_u : int) -> ((Base_dCheck.v_bind (v_checkEntryDecls entryDecls)) (fun (_u : int) -> ((Base_dCheck.v_bind ((v_checkDefOwners meta) runtime)) (fun (_u : int) -> ((v_checkDataOwners meta) datas))))))))

# 359 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitLocPath = (fun (roots : string Vuna_dCore.t_List) (contextDir : string) (path : string) -> (((Base_dLoc.v_locationPathUnder roots) contextDir) path))

# 366 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInText = (fun (mc0 : string) (mc1 : string Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__84, dtb__85) -> (if ((B_dData_dString.v_contains mc0) dtb__84) then true else ((v_helperInText mc0) dtb__85))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 370 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInTexts = (fun (mc0 : string Vuna_dCore.t_List) (mc1 : string Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__86, dtb__87) -> (if ((v_helperInText dtb__86) mc1) then true else ((v_helperInTexts dtb__87) mc1))
  | Vuna_dCore.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 376 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dtRuntimeFor = (fun (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (keptTexts : string Vuna_dCore.t_List) -> (((((((((Vuna_dTarget_dOcaml_dTerm.v_dtRuntimeWith (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesHost) entryIsAction) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesEff then true else entryIsAction)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtStrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtArrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtBufHelperNames) keptTexts)))

# 390 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryIsActionM = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__88)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 601 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_reuseKeyOf = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__89, dtb__90) -> (match dtb__89 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__91; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__92 } -> (if (dtb__91 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__92)) else ((v_reuseKeyOf mc0) dtb__90))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_readReuseFile = (fun (dtb_u_u195 : string) (dtb_u_u198 : Driver_dSplit.t_SplitReuse) (dtb_u_u199 : string) (dtb_u_u200 : string) -> (let dtb_u_u201 = (String.concat "" [(dtb_u_u198).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; dtb_u_u200; ".meta"]) in (Obj.repr ((fun (dtb_u_u206 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u209 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u195) dtb_u_u201) dtb_u_u206) in (if (Vuna_dCore.v_not dtb_u_u209) then (let dtb_u_u211 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u211) else (let dtb_u_u220 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u195) dtb_u_u201) dtb_u_u206) in (let dtb_u_u221 = ((B_dData_dString.v_split "\n") dtb_u_u220) in (match dtb_u_u221 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u222, dtb_u_u223) -> (match dtb_u_u223 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u224, dtb_u_u225) -> (match dtb_u_u225 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u226, dtb_u_u227) -> (match dtb_u_u227 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u228, dtb_u_u229) -> (if (dtb_u_u222 <> dtb_u_u199) then (let dtb_u_u231 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u231) else (let dtb_u_u240 = (((B_dEffect_dFs.v_fsFileExists_u_udirect dtb_u_u195) (String.concat "" [(dtb_u_u198).Driver_dSplit.f_SplitReuse_srDir; "/"; dtb_u_u226])) dtb_u_u206) in (if (Vuna_dCore.v_not dtb_u_u240) then (let dtb_u_u242 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u242) else (let dtb_u_u251 = (((B_dEffect_dFs.v_fsReadFile_u_udirect dtb_u_u195) (String.concat "" [(dtb_u_u198).Driver_dSplit.f_SplitReuse_srDir; "/"; dtb_u_u226])) dtb_u_u206) in (let dtb_u_u253 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitFile_splitName = dtb_u_u224; Driver_dSplit.f_SplitFile_splitPath = dtb_u_u226; Driver_dSplit.f_SplitFile_splitText = dtb_u_u251; Driver_dSplit.f_SplitFile_splitDeps = ((B_dData_dList.v_filter (fun (dtb_u_u255 : string) -> (dtb_u_u255 <> ""))) ((B_dData_dString.v_split " ") dtb_u_u228)) })) in dtb_u_u253)))))
  | _ -> (let dtb_u_u257 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u257)
)
  | _ -> (let dtb_u_u260 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u260)
)
  | _ -> (let dtb_u_u263 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u263)
)
  | _ -> (let dtb_u_u266 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u266)
))))))))))

# 606 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_readReuseFile_u_udirect = (fun (nFs : string) (r : Driver_dSplit.t_SplitReuse) (key : string) (unit : string) _u_ueffTok -> (let dtb_u_u201 = (String.concat "" [(r).Driver_dSplit.f_SplitReuse_srDir; "/.codegen-reuse/"; unit; ".meta"]) in (let dtb_u_u209 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) dtb_u_u201) _u_ueffTok) in (if (Vuna_dCore.v_not dtb_u_u209) then (let dtb_u_u211 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u211) else (let dtb_u_u220 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) dtb_u_u201) _u_ueffTok) in (let dtb_u_u221 = ((B_dData_dString.v_split "\n") dtb_u_u220) in (match dtb_u_u221 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u222, dtb_u_u223) -> (match dtb_u_u223 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u224, dtb_u_u225) -> (match dtb_u_u225 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u226, dtb_u_u227) -> (match dtb_u_u227 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u228, dtb_u_u229) -> (if (dtb_u_u222 <> key) then (let dtb_u_u231 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u231) else (let dtb_u_u240 = (((B_dEffect_dFs.v_fsFileExists_u_udirect nFs) (String.concat "" [(r).Driver_dSplit.f_SplitReuse_srDir; "/"; dtb_u_u226])) _u_ueffTok) in (if (Vuna_dCore.v_not dtb_u_u240) then (let dtb_u_u242 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u242) else (let dtb_u_u251 = (((B_dEffect_dFs.v_fsReadFile_u_udirect nFs) (String.concat "" [(r).Driver_dSplit.f_SplitReuse_srDir; "/"; dtb_u_u226])) _u_ueffTok) in (let dtb_u_u253 = (B_dData_dMaybe.C_Maybe_Just ({ Driver_dSplit.f_SplitFile_splitName = dtb_u_u224; Driver_dSplit.f_SplitFile_splitPath = dtb_u_u226; Driver_dSplit.f_SplitFile_splitText = dtb_u_u251; Driver_dSplit.f_SplitFile_splitDeps = ((B_dData_dList.v_filter (fun (dtb_u_u255 : string) -> (dtb_u_u255 <> ""))) ((B_dData_dString.v_split " ") dtb_u_u228)) })) in dtb_u_u253)))))
  | _ -> (let dtb_u_u257 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u257)
)
  | _ -> (let dtb_u_u260 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u260)
)
  | _ -> (let dtb_u_u263 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u263)
)
  | _ -> (let dtb_u_u266 = B_dData_dMaybe.C_Maybe_Nothing in dtb_u_u266)
)))))))

# 548 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_splitModuleFiles = (fun (dtb_u_u268 : string) (dtb_u_u271 : t_SplitGenCtx) (dtb_u_u272 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (dtb_u_u273 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) -> (match dtb_u_u273 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u274, dtb_u_u275) -> (let dtb_u_u276 = (Driver_dOwner.v_unitOwnerName dtb_u_u274) in (let dtb_u_u277 = (v_splitUnitOfModule dtb_u_u276) in (Obj.repr ((fun (dtb_u_u282 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u283 = Obj.obj ((match dtb_u_u272 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u286 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u287 : Vuna_dCore.t_EffUnit) -> dtb_u_u286)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u288) -> (match ((v_reuseKeyOf dtb_u_u276) (dtb_u_u288).Driver_dSplit.f_SplitReuse_srKeys) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u290 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u291 : Vuna_dCore.t_EffUnit) -> dtb_u_u290)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u292) -> ((((v_readReuseFile dtb_u_u268) dtb_u_u288) dtb_u_u292) dtb_u_u277)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u293 = (dtb_u_u283 dtb_u_u282) in (match dtb_u_u293 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u294) -> (let dtb_u_u295 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") ("codegen-reuse hit=" ^ dtb_u_u277)) else 0) in (let dtb_u_u303 = (((((v_splitModuleFiles_u_udirect dtb_u_u268) dtb_u_u271) dtb_u_u272) dtb_u_u275) dtb_u_u282) in (match dtb_u_u303 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u304) -> (let dtb_u_u306 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u304)) in dtb_u_u306)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u308) -> (let dtb_u_u310 = (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u294, dtb_u_u308)))) in dtb_u_u310)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u312 = (if (B_dData_dMaybe.v_isJust dtb_u_u272) then (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") ("codegen-reuse gen=" ^ dtb_u_u277)) else 0) else 0) in (let dtb_u_u313 = ((v_datasOfUnit dtb_u_u271) dtb_u_u276) in (let dtb_u_u314 = ((v_defsOfUnit dtb_u_u271) dtb_u_u276) in (let dtb_u_u315 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u277; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u271).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u271).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u316 = ((Lowering_dContext.v_lwEnvWithUnit dtb_u_u277) (dtb_u_u271).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u316) dtb_u_u313) dtb_u_u314) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u317) -> (let dtb_u_u319 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u317)) in dtb_u_u319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u321) -> (let dtb_u_u322 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u271).f_SplitGenCtx_sgcEffArity) dtb_u_u314)) dtb_u_u321) in (match ((((Vuna_dTarget_dOcaml_dUnitGen.v_genUnitPartsWith (dtb_u_u271).f_SplitGenCtx_sgcNormPath) dtb_u_u315) (Lowering_dContext.v_lwEnvShared dtb_u_u316)) dtb_u_u322) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u323) -> (let dtb_u_u325 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u323)) in dtb_u_u325)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u327) -> (let dtb_u_u335 = (((((v_splitModuleFiles_u_udirect dtb_u_u268) dtb_u_u271) dtb_u_u272) dtb_u_u275) dtb_u_u282) in (match dtb_u_u335 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u336) -> (let dtb_u_u338 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u336)) in dtb_u_u338)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u340) -> (match (((v_unitDepsOf (dtb_u_u271).f_SplitGenCtx_sgcOrdered) dtb_u_u277) (Vuna_dTarget_dOcaml_dUnitGen.v_unitPartsDeps dtb_u_u327)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u341) -> (let dtb_u_u343 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u341)) in dtb_u_u343)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u345) -> (let dtb_u_u346 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u277 ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule dtb_u_u276); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dUnitGen.v_genUnitText dtb_u_u327) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u345 } in (let dtb_u_u348 = (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u346, dtb_u_u340)))) in dtb_u_u348))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
))))))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u351 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u352 : Vuna_dCore.t_EffUnit) -> dtb_u_u351))))
  | _ -> failwith "DT: impossible branch"
))
# 548 "Vuna/Compiler/Driver/SplitGen.vuna"
and v_splitModuleFiles_u_udirect = (fun (nFs : string) (mc0 : t_SplitGenCtx) (mc1 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) (mc2 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) _u_ueffTok -> (match mc2 with
  | Vuna_dCore.C_List__x58__x58_ (dtb_u_u274, dtb_u_u275) -> (let dtb_u_u276 = (Driver_dOwner.v_unitOwnerName dtb_u_u274) in (let dtb_u_u277 = (v_splitUnitOfModule dtb_u_u276) in (let dtb_u_u283 = Obj.obj ((match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u286 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u287 : Vuna_dCore.t_EffUnit) -> dtb_u_u286)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u288) -> (match ((v_reuseKeyOf dtb_u_u276) (dtb_u_u288).Driver_dSplit.f_SplitReuse_srKeys) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic (let dtb_u_u290 = B_dData_dMaybe.C_Maybe_Nothing in (Obj.repr ((fun (dtb_u_u291 : Vuna_dCore.t_EffUnit) -> dtb_u_u290)))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u292) -> ((((v_readReuseFile nFs) dtb_u_u288) dtb_u_u292) dtb_u_u277)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) in (let dtb_u_u293 = (dtb_u_u283 _u_ueffTok) in (match dtb_u_u293 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u294) -> (let dtb_u_u295 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") ("codegen-reuse hit=" ^ dtb_u_u277)) else 0) in (let dtb_u_u303 = (((((v_splitModuleFiles_u_udirect nFs) mc0) mc1) dtb_u_u275) _u_ueffTok) in (match dtb_u_u303 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u304) -> (let dtb_u_u306 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u304)) in dtb_u_u306)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u308) -> (let dtb_u_u310 = (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u294, dtb_u_u308)))) in dtb_u_u310)
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u312 = (if (B_dData_dMaybe.v_isJust mc1) then (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") ("codegen-reuse gen=" ^ dtb_u_u277)) else 0) else 0) in (let dtb_u_u313 = ((v_datasOfUnit mc0) dtb_u_u276) in (let dtb_u_u314 = ((v_defsOfUnit mc0) dtb_u_u276) in (let dtb_u_u315 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u277; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (mc0).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (mc0).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u316 = ((Lowering_dContext.v_lwEnvWithUnit dtb_u_u277) (mc0).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u316) dtb_u_u313) dtb_u_u314) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u317) -> (let dtb_u_u319 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u317)) in dtb_u_u319)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u321) -> (let dtb_u_u322 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (mc0).f_SplitGenCtx_sgcEffArity) dtb_u_u314)) dtb_u_u321) in (match ((((Vuna_dTarget_dOcaml_dUnitGen.v_genUnitPartsWith (mc0).f_SplitGenCtx_sgcNormPath) dtb_u_u315) (Lowering_dContext.v_lwEnvShared dtb_u_u316)) dtb_u_u322) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u323) -> (let dtb_u_u325 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u323)) in dtb_u_u325)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u327) -> (let dtb_u_u335 = (((((v_splitModuleFiles_u_udirect nFs) mc0) mc1) dtb_u_u275) _u_ueffTok) in (match dtb_u_u335 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u336) -> (let dtb_u_u338 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u336)) in dtb_u_u338)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u340) -> (match (((v_unitDepsOf (mc0).f_SplitGenCtx_sgcOrdered) dtb_u_u277) (Vuna_dTarget_dOcaml_dUnitGen.v_unitPartsDeps dtb_u_u327)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u341) -> (let dtb_u_u343 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u341)) in dtb_u_u343)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u345) -> (let dtb_u_u346 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u277 ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule dtb_u_u276); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dUnitGen.v_genUnitText dtb_u_u327) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u345 } in (let dtb_u_u348 = (Base_dDiagnostic.C_Check_OkC ((Vuna_dCore.C_List__x58__x58_ (dtb_u_u346, dtb_u_u340)))) in dtb_u_u348))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | Vuna_dCore.C_List_Nil -> (let dtb_u_u351 = (Base_dDiagnostic.C_Check_OkC (Vuna_dCore.C_List_Nil)) in dtb_u_u351)
  | _ -> failwith "DT: impossible branch"
))

# 633 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile = (fun (dtb_u_u354 : t_SplitGenCtx) (dtb_u_u355 : bool) -> (let dtb_u_u356 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u357 = ((v_defsOfUnit dtb_u_u354) Driver_dOwner.v_entryOwner) in (let dtb_u_u358 = ((v_datasOfUnit dtb_u_u354) Driver_dOwner.v_entryOwner) in (let dtb_u_u359 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u356; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u354).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u354).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u360 = ((Lowering_dContext.v_lwEnvWithUnit dtb_u_u356) (dtb_u_u354).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u360) dtb_u_u358) dtb_u_u357) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u361) -> (let dtb_u_u363 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u361)) in (Obj.repr ((fun (dtb_u_u364 : Vuna_dCore.t_EffUnit) -> dtb_u_u363))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u365) -> (let dtb_u_u366 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u354).f_SplitGenCtx_sgcEffArity) dtb_u_u357)) dtb_u_u365) in (match (Lowering_dEntry.v_lowerEntryOf (dtb_u_u354).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u367) -> (let dtb_u_u369 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u367)) in (Obj.repr ((fun (dtb_u_u370 : Vuna_dCore.t_EffUnit) -> dtb_u_u369))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u371) -> (match dtb_u_u371 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u373 = (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_NoMain) in (Obj.repr ((fun (dtb_u_u374 : Vuna_dCore.t_EffUnit) -> dtb_u_u373))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u375) -> (match ((((Vuna_dTarget_dOcaml_dUnitGen.v_genUnitPartsWith (dtb_u_u354).f_SplitGenCtx_sgcNormPath) dtb_u_u359) (Lowering_dContext.v_lwEnvShared dtb_u_u360)) dtb_u_u366) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u376) -> (let dtb_u_u378 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u376)) in (Obj.repr ((fun (dtb_u_u379 : Vuna_dCore.t_EffUnit) -> dtb_u_u378))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u380) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (dtb_u_u354).f_SplitGenCtx_sgcNormPath) dtb_u_u359) (Lowering_dContext.v_lwEnvShared dtb_u_u360))) dtb_u_u375) dtb_u_u355) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u381) -> (let dtb_u_u383 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u381)) in (Obj.repr ((fun (dtb_u_u384 : Vuna_dCore.t_EffUnit) -> dtb_u_u383))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u385) -> (match (((v_unitDepsOf (dtb_u_u354).f_SplitGenCtx_sgcOrdered) dtb_u_u356) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dUnitGen.v_unitPartsDeps dtb_u_u380)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u385))) (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit, Vuna_dCore.C_List_Nil)))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u386) -> (let dtb_u_u388 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u386)) in (Obj.repr ((fun (dtb_u_u389 : Vuna_dCore.t_EffUnit) -> dtb_u_u388))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u390) -> (let dtb_u_u391 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule Driver_dOwner.v_entryOwner); Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dUnitGen.v_genUnitText dtb_u_u380); (B_dData_dTuple_dOps.v_firstOf dtb_u_u385)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u390 } in (let dtb_u_u393 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u391)) in (Obj.repr ((fun (dtb_u_u394 : Vuna_dCore.t_EffUnit) -> dtb_u_u393)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 633 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile_u_udirect = (fun (ctx : t_SplitGenCtx) (printResult : bool) _u_ueffTok -> (let dtb_u_u356 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u357 = ((v_defsOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u358 = ((v_datasOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u359 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u356; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (ctx).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (ctx).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u360 = ((Lowering_dContext.v_lwEnvWithUnit dtb_u_u356) (ctx).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u360) dtb_u_u358) dtb_u_u357) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u361) -> (let dtb_u_u363 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u361)) in dtb_u_u363)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u365) -> (let dtb_u_u366 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (ctx).f_SplitGenCtx_sgcEffArity) dtb_u_u357)) dtb_u_u365) in (match (Lowering_dEntry.v_lowerEntryOf (ctx).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u367) -> (let dtb_u_u369 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u367)) in dtb_u_u369)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u371) -> (match dtb_u_u371 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u373 = (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_NoMain) in dtb_u_u373)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u375) -> (match ((((Vuna_dTarget_dOcaml_dUnitGen.v_genUnitPartsWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u359) (Lowering_dContext.v_lwEnvShared dtb_u_u360)) dtb_u_u366) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u376) -> (let dtb_u_u378 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u376)) in dtb_u_u378)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u380) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u359) (Lowering_dContext.v_lwEnvShared dtb_u_u360))) dtb_u_u375) printResult) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u381) -> (let dtb_u_u383 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u381)) in dtb_u_u383)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u385) -> (match (((v_unitDepsOf (ctx).f_SplitGenCtx_sgcOrdered) dtb_u_u356) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dUnitGen.v_unitPartsDeps dtb_u_u380)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u385))) (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit, Vuna_dCore.C_List_Nil)))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u386) -> (let dtb_u_u388 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u386)) in dtb_u_u388)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u390) -> (let dtb_u_u391 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule Driver_dOwner.v_entryOwner); Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dUnitGen.v_genUnitText dtb_u_u380); (B_dData_dTuple_dOps.v_firstOf dtb_u_u385)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u390 } in (let dtb_u_u393 = (Base_dDiagnostic.C_Check_OkC (dtb_u_u391)) in dtb_u_u393))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))

# 485 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners = (fun (dtb_u_u395 : string) (dtb_u_u398 : Lowering_dContext.t_LwEnv) (dtb_u_u399 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (dtb_u_u400 : bool) (dtb_u_u401 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (dtb_u_u402 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (dtb_u_u403 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u404 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dtb_u_u405 : (string) -> string) (dtb_u_u406 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u407 : bool) (dtb_u_u408 : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (dtb_u_u409 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (let dtb_u_u410 = ((v_effArityTblOf dtb_u_u398) dtb_u_u402) in (let dtb_u_u411 = ((B_dData_dList.v_append dtb_u_u403) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u410)) dtb_u_u403)) in (let dtb_u_u412 = (v_ownerTblOf dtb_u_u411) in (let dtb_u_u413 = (v_ownerTblOf dtb_u_u404) in (let dtb_u_u414 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u411)) in (let dtb_u_u415 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u404)) in (let dtb_u_u416 = ((B_dData_dList.v_filter (fun (dtb_u_u462 : Driver_dOwner.t_UnitOwners) -> (Vuna_dCore.v_not ((Driver_dOwner.v_unitOwnerName dtb_u_u462) = Driver_dOwner.v_entryOwner)))) dtb_u_u399) in (let dtb_u_u417 = ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit, (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit, Vuna_dCore.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u461 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u461)))) dtb_u_u416))) (Vuna_dCore.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), Vuna_dCore.C_List_Nil))) in (let dtb_u_u418 = { f_SplitGenCtx_sgcEnv = dtb_u_u398; f_SplitGenCtx_sgcAllDefs = dtb_u_u402; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u412; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u413; f_SplitGenCtx_sgcDefUnitT = dtb_u_u414; f_SplitGenCtx_sgcDataUnitT = dtb_u_u415; f_SplitGenCtx_sgcOrdered = dtb_u_u417; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u412) dtb_u_u402); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u413) dtb_u_u401); f_SplitGenCtx_sgcNormPath = dtb_u_u405; f_SplitGenCtx_sgcEffArity = dtb_u_u410 } in (Obj.repr ((fun (dtb_u_u423 : Vuna_dCore.t_EffUnit) -> (let dtb_u_u426 = (((((v_splitModuleFiles_u_udirect dtb_u_u395) dtb_u_u418) dtb_u_u409) dtb_u_u416) dtb_u_u423) in (match dtb_u_u426 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u427) -> (let dtb_u_u429 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u427)) in dtb_u_u429)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u431) -> (let dtb_u_u439 = (((v_splitMainFile_u_udirect dtb_u_u418) dtb_u_u400) dtb_u_u423) in (let dtb_u_u441 = (match dtb_u_u439 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u443) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u443))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u444) -> (let dtb_u_u445 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = Vuna_dCore.C_List_Nil } in (let dtb_u_u446 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit, Vuna_dCore.C_List_Nil)) } in (let dtb_u_u447 = ((Driver_dSplit.v_pruneSplitFiles (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit, (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit, (Vuna_dCore.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u444), Vuna_dCore.C_List_Nil))))))) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u445, (Vuna_dCore.C_List__x58__x58_ (dtb_u_u446, ((B_dData_dList.v_append dtb_u_u431) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u444, Vuna_dCore.C_List_Nil)))))))) in (let dtb_u_u448 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u447) in (let dtb_u_u449 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u460 : Driver_dSplit.t_SplitFile) -> (Vuna_dCore.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u460) = Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u460) = Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit))))) dtb_u_u447)) in (let dtb_u_u450 = (((v_dtRuntimeFor dtb_u_u406) dtb_u_u407) dtb_u_u449) in (let dtb_u_u451 = ((B_dData_dList.v_filter (fun (dtb_u_u459 : (string, string, int) B_dData_dTuple.t_Tuple3) -> ((B_dData_dList.v_memName (v_unitOfLocName (v_locRowName dtb_u_u459))) dtb_u_u448))) dtb_u_u408) in (let dtb_u_u452 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable dtb_u_u405) v_unitOfLocName) dtb_u_u451)) in (let dtb_u_u453 = ((B_dData_dList.v_map (fun (dtb_u_u458 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u458) = Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u458); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u458); Driver_dSplit.f_SplitFile_splitText = dtb_u_u450; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u458) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u458) = Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u458); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u458); Driver_dSplit.f_SplitFile_splitText = dtb_u_u452; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u458) } else dtb_u_u458)))) dtb_u_u447) in (match (v_checkSplitNames dtb_u_u453) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u454) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u454))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u455) -> (match (v_checkSplitAcyclic dtb_u_u453) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u456) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u456))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u457) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u453))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u441))
  | _ -> failwith "DT: impossible branch"
)))))))))))))))

# 485 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners_u_udirect = (fun (nFs : string) (env : Lowering_dContext.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (printResult : bool) (allDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (allDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (defPairs : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (dataPairs : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u410 = ((v_effArityTblOf env) allDefs) in (let dtb_u_u411 = ((B_dData_dList.v_append defPairs) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u410)) defPairs)) in (let dtb_u_u412 = (v_ownerTblOf dtb_u_u411) in (let dtb_u_u413 = (v_ownerTblOf dataPairs) in (let dtb_u_u414 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u411)) in (let dtb_u_u415 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dataPairs)) in (let dtb_u_u416 = ((B_dData_dList.v_filter (fun (dtb_u_u462 : Driver_dOwner.t_UnitOwners) -> (Vuna_dCore.v_not ((Driver_dOwner.v_unitOwnerName dtb_u_u462) = Driver_dOwner.v_entryOwner)))) modules) in (let dtb_u_u417 = ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit, (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit, Vuna_dCore.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u461 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u461)))) dtb_u_u416))) (Vuna_dCore.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), Vuna_dCore.C_List_Nil))) in (let dtb_u_u418 = { f_SplitGenCtx_sgcEnv = env; f_SplitGenCtx_sgcAllDefs = allDefs; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u412; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u413; f_SplitGenCtx_sgcDefUnitT = dtb_u_u414; f_SplitGenCtx_sgcDataUnitT = dtb_u_u415; f_SplitGenCtx_sgcOrdered = dtb_u_u417; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u412) allDefs); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u413) allDatas); f_SplitGenCtx_sgcNormPath = normPath; f_SplitGenCtx_sgcEffArity = dtb_u_u410 } in (let dtb_u_u426 = (((((v_splitModuleFiles_u_udirect nFs) dtb_u_u418) reuse) dtb_u_u416) _u_ueffTok) in (match dtb_u_u426 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u427) -> (let dtb_u_u429 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u427)) in dtb_u_u429)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u431) -> (let dtb_u_u439 = (((v_splitMainFile_u_udirect dtb_u_u418) printResult) _u_ueffTok) in (let dtb_u_u441 = (match dtb_u_u439 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u443) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u443))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u444) -> (let dtb_u_u445 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = Vuna_dCore.C_List_Nil } in (let dtb_u_u446 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit, Vuna_dCore.C_List_Nil)) } in (let dtb_u_u447 = ((Driver_dSplit.v_pruneSplitFiles (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit, (Vuna_dCore.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit, (Vuna_dCore.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u444), Vuna_dCore.C_List_Nil))))))) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u445, (Vuna_dCore.C_List__x58__x58_ (dtb_u_u446, ((B_dData_dList.v_append dtb_u_u431) (Vuna_dCore.C_List__x58__x58_ (dtb_u_u444, Vuna_dCore.C_List_Nil)))))))) in (let dtb_u_u448 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u447) in (let dtb_u_u449 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u460 : Driver_dSplit.t_SplitFile) -> (Vuna_dCore.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u460) = Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u460) = Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit))))) dtb_u_u447)) in (let dtb_u_u450 = (((v_dtRuntimeFor shared) entryIsAction) dtb_u_u449) in (let dtb_u_u451 = ((B_dData_dList.v_filter (fun (dtb_u_u459 : (string, string, int) B_dData_dTuple.t_Tuple3) -> ((B_dData_dList.v_memName (v_unitOfLocName (v_locRowName dtb_u_u459))) dtb_u_u448))) locRows) in (let dtb_u_u452 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable normPath) v_unitOfLocName) dtb_u_u451)) in (let dtb_u_u453 = ((B_dData_dList.v_map (fun (dtb_u_u458 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u458) = Vuna_dTarget_dOcaml_dUnitGen.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u458); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u458); Driver_dSplit.f_SplitFile_splitText = dtb_u_u450; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u458) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u458) = Vuna_dTarget_dOcaml_dUnitGen.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u458); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u458); Driver_dSplit.f_SplitFile_splitText = dtb_u_u452; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u458) } else dtb_u_u458)))) dtb_u_u447) in (match (v_checkSplitNames dtb_u_u453) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u454) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u454))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u455) -> (match (v_checkSplitAcyclic dtb_u_u453) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u456) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u456))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u457) -> (Base_dDiagnostic.C_Check_OkC (dtb_u_u453))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u441))
  | _ -> failwith "DT: impossible branch"
))))))))))))

# 460 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked = (fun (dtb_u_u463 : string) (dtb_u_u466 : Lowering_dContext.t_LwEnv) (dtb_u_u467 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (dtb_u_u468 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (dtb_u_u469 : bool) (dtb_u_u470 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (dtb_u_u471 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (dtb_u_u472 : Driver_dOwner.t_SplitMeta) (dtb_u_u473 : (string) -> string) (dtb_u_u474 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u475 : bool) (dtb_u_u476 : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (dtb_u_u477 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (match (((((v_checkResolvedModules dtb_u_u472) dtb_u_u467) dtb_u_u468) dtb_u_u470) dtb_u_u471) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u478) -> (let dtb_u_u480 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u478)) in (Obj.repr ((fun (dtb_u_u481 : Vuna_dCore.t_EffUnit) -> dtb_u_u480))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u482) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs dtb_u_u472) dtb_u_u470) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u483)) in (Obj.repr ((fun (dtb_u_u486 : Vuna_dCore.t_EffUnit) -> dtb_u_u485))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u487) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas dtb_u_u472) dtb_u_u471) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u488) -> (let dtb_u_u490 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u488)) in (Obj.repr ((fun (dtb_u_u491 : Vuna_dCore.t_EffUnit) -> dtb_u_u490))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u492) -> (((((((((((((v_splitWithOwners dtb_u_u463) dtb_u_u466) dtb_u_u467) dtb_u_u469) dtb_u_u471) dtb_u_u470) dtb_u_u487) dtb_u_u492) dtb_u_u473) dtb_u_u474) dtb_u_u475) dtb_u_u476) dtb_u_u477)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked_u_udirect = (fun (nFs : string) (env : Lowering_dContext.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (allDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match (((((v_checkResolvedModules meta) modules) entryDecls) runtimeDefs) allDatas) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u478) -> (let dtb_u_u480 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u478)) in dtb_u_u480)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u482) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs meta) runtimeDefs) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u483) -> (let dtb_u_u485 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u483)) in dtb_u_u485)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u487) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas meta) allDatas) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u488) -> (let dtb_u_u490 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u488)) in dtb_u_u490)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u492) -> ((((((((((((((v_splitWithOwners_u_udirect nFs) env) modules) printResult) allDatas) runtimeDefs) dtb_u_u487) dtb_u_u492) normPath) shared) entryIsAction) locRows) reuse) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles = (fun (dtb_u_u493 : string) (dtb_u_u496 : Lowering_dContext.t_LwEnv) (dtb_u_u497 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (dtb_u_u498 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (dtb_u_u499 : bool) (dtb_u_u500 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (dtb_u_u501 : Elab_dTypes.t_DtData Vuna_dCore.t_List) (dtb_u_u502 : Driver_dOwner.t_SplitMeta) (dtb_u_u503 : (string) -> string) (dtb_u_u504 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u505 : bool) (dtb_u_u506 : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (dtb_u_u507 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (match (Lowering_dProgram.v_checkProgramOf dtb_u_u496) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u508) -> (let dtb_u_u510 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u508)) in (Obj.repr ((fun (dtb_u_u511 : Vuna_dCore.t_EffUnit) -> dtb_u_u510))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u512) -> (((((((((((((v_splitProgramChecked dtb_u_u493) dtb_u_u496) dtb_u_u497) dtb_u_u498) dtb_u_u499) dtb_u_u500) dtb_u_u501) dtb_u_u502) dtb_u_u503) dtb_u_u504) dtb_u_u505) dtb_u_u506) dtb_u_u507)
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles_u_udirect = (fun (nFs : string) (env : Lowering_dContext.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) (allDatas : Elab_dTypes.t_DtData Vuna_dCore.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match (Lowering_dProgram.v_checkProgramOf env) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u508) -> (let dtb_u_u510 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u508)) in dtb_u_u510)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u512) -> ((((((((((((((v_splitProgramChecked_u_udirect nFs) env) modules) entryDecls) printResult) runtimeDefs) allDatas) meta) normPath) shared) entryIsAction) locRows) reuse) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram = (fun (dtb_u_u513 : string) (dtb_u_u516 : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (dtb_u_u517 : Frontend_dAst.t_Decl Vuna_dCore.t_List) (dtb_u_u518 : Elab_dTypes.t_DtProgram) (dtb_u_u519 : bool) (dtb_u_u520 : string Vuna_dCore.t_List) (dtb_u_u521 : string) (dtb_u_u522 : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (dtb_u_u523 : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) -> (match (Lowering_dContext.v_eraseDefs (Elab_dTypes.v_dtProgDefs dtb_u_u518)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u524) -> (let dtb_u_u526 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u524)) in (Obj.repr ((fun (dtb_u_u527 : Vuna_dCore.t_EffUnit) -> dtb_u_u526))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u528) -> (match dtb_u_u528 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u529; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u530 } -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u529) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u531) -> (let dtb_u_u533 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u531)) in (Obj.repr ((fun (dtb_u_u534 : Vuna_dCore.t_EffUnit) -> dtb_u_u533))))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u535) -> (let dtb_u_u536 = (v_entryIsActionM dtb_u_u535) in (let dtb_u_u537 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u538 = (Lowering_dContext.v_rtDatasOf (Elab_dTypes.v_dtProgDatas dtb_u_u518)) in (let dtb_u_u539 = ((((((Lowering_dContext.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas dtb_u_u518)) dtb_u_u529) (Elab_dTypes.v_dtProgDefs dtb_u_u518)) dtb_u_u530) (Elab_dTypes.v_dtProgGlobals dtb_u_u518)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u540 = (Lowering_dContext.v_runtimeDefsOf dtb_u_u539) in (let dtb_u_u541 = (Lowering_dContext.v_lwEnvShared dtb_u_u539) in (let dtb_u_u542 = ((Driver_dOwner.v_splitMetaOf dtb_u_u516) dtb_u_u517) in (let dtb_u_u543 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u544 = ((B_dData_dList.v_append (dtb_u_u541).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) dtb_u_u522) in (let dtb_u_u545 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in (((((((((((((v_splitProgramFiles dtb_u_u513) dtb_u_u539) dtb_u_u516) dtb_u_u517) dtb_u_u519) dtb_u_u540) dtb_u_u538) dtb_u_u542) ((v_splitLocPath dtb_u_u520) dtb_u_u521)) dtb_u_u541) dtb_u_u536) dtb_u_u544) dtb_u_u523)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 394 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram_u_udirect = (fun (nFs : string) (modules : Driver_dOwner.t_UnitOwners Vuna_dCore.t_List) (entryDecls : Frontend_dAst.t_Decl Vuna_dCore.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (roots : string Vuna_dCore.t_List) (contextDir : string) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 Vuna_dCore.t_List) (reuse : Driver_dSplit.t_SplitReuse B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match (Lowering_dContext.v_eraseDefs (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u524) -> (let dtb_u_u526 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u524)) in dtb_u_u526)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u528) -> (match dtb_u_u528 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u529; B_dData_dTuple.f_Tuple2_t2_u1 = dtb_u_u530 } -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u529) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u531) -> (let dtb_u_u533 = (Base_dDiagnostic.C_Check_ErrC (dtb_u_u531)) in dtb_u_u533)
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u535) -> (let dtb_u_u536 = (v_entryIsActionM dtb_u_u535) in (let dtb_u_u537 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u538 = (Lowering_dContext.v_rtDatasOf (Elab_dTypes.v_dtProgDatas prog)) in (let dtb_u_u539 = ((((((Lowering_dContext.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas prog)) dtb_u_u529) (Elab_dTypes.v_dtProgDefs prog)) dtb_u_u530) (Elab_dTypes.v_dtProgGlobals prog)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u540 = (Lowering_dContext.v_runtimeDefsOf dtb_u_u539) in (let dtb_u_u541 = (Lowering_dContext.v_lwEnvShared dtb_u_u539) in (let dtb_u_u542 = ((Driver_dOwner.v_splitMetaOf modules) entryDecls) in (let dtb_u_u543 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u544 = ((B_dData_dList.v_append (dtb_u_u541).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) extraDefLocs) in (let dtb_u_u545 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in ((((((((((((((v_splitProgramFiles_u_udirect nFs) dtb_u_u539) modules) entryDecls) printResult) dtb_u_u540) dtb_u_u538) dtb_u_u542) ((v_splitLocPath roots) contextDir)) dtb_u_u541) dtb_u_u536) dtb_u_u544) reuse) _u_ueffTok)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEnv = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__167; f_SplitGenCtx_sgcAllDefs = dtb__168; f_SplitGenCtx_sgcDefOwnerT = dtb__169; f_SplitGenCtx_sgcDataOwnerT = dtb__170; f_SplitGenCtx_sgcDefUnitT = dtb__171; f_SplitGenCtx_sgcDataUnitT = dtb__172; f_SplitGenCtx_sgcOrdered = dtb__173; f_SplitGenCtx_sgcDefBuckets = dtb__174; f_SplitGenCtx_sgcDataBuckets = dtb__175; f_SplitGenCtx_sgcNormPath = dtb__176; f_SplitGenCtx_sgcEffArity = dtb__177 } -> dtb__167
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcAllDefs = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__178; f_SplitGenCtx_sgcAllDefs = dtb__179; f_SplitGenCtx_sgcDefOwnerT = dtb__180; f_SplitGenCtx_sgcDataOwnerT = dtb__181; f_SplitGenCtx_sgcDefUnitT = dtb__182; f_SplitGenCtx_sgcDataUnitT = dtb__183; f_SplitGenCtx_sgcOrdered = dtb__184; f_SplitGenCtx_sgcDefBuckets = dtb__185; f_SplitGenCtx_sgcDataBuckets = dtb__186; f_SplitGenCtx_sgcNormPath = dtb__187; f_SplitGenCtx_sgcEffArity = dtb__188 } -> dtb__179
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__189; f_SplitGenCtx_sgcAllDefs = dtb__190; f_SplitGenCtx_sgcDefOwnerT = dtb__191; f_SplitGenCtx_sgcDataOwnerT = dtb__192; f_SplitGenCtx_sgcDefUnitT = dtb__193; f_SplitGenCtx_sgcDataUnitT = dtb__194; f_SplitGenCtx_sgcOrdered = dtb__195; f_SplitGenCtx_sgcDefBuckets = dtb__196; f_SplitGenCtx_sgcDataBuckets = dtb__197; f_SplitGenCtx_sgcNormPath = dtb__198; f_SplitGenCtx_sgcEffArity = dtb__199 } -> dtb__191
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__200; f_SplitGenCtx_sgcAllDefs = dtb__201; f_SplitGenCtx_sgcDefOwnerT = dtb__202; f_SplitGenCtx_sgcDataOwnerT = dtb__203; f_SplitGenCtx_sgcDefUnitT = dtb__204; f_SplitGenCtx_sgcDataUnitT = dtb__205; f_SplitGenCtx_sgcOrdered = dtb__206; f_SplitGenCtx_sgcDefBuckets = dtb__207; f_SplitGenCtx_sgcDataBuckets = dtb__208; f_SplitGenCtx_sgcNormPath = dtb__209; f_SplitGenCtx_sgcEffArity = dtb__210 } -> dtb__203
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__211; f_SplitGenCtx_sgcAllDefs = dtb__212; f_SplitGenCtx_sgcDefOwnerT = dtb__213; f_SplitGenCtx_sgcDataOwnerT = dtb__214; f_SplitGenCtx_sgcDefUnitT = dtb__215; f_SplitGenCtx_sgcDataUnitT = dtb__216; f_SplitGenCtx_sgcOrdered = dtb__217; f_SplitGenCtx_sgcDefBuckets = dtb__218; f_SplitGenCtx_sgcDataBuckets = dtb__219; f_SplitGenCtx_sgcNormPath = dtb__220; f_SplitGenCtx_sgcEffArity = dtb__221 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__222; f_SplitGenCtx_sgcAllDefs = dtb__223; f_SplitGenCtx_sgcDefOwnerT = dtb__224; f_SplitGenCtx_sgcDataOwnerT = dtb__225; f_SplitGenCtx_sgcDefUnitT = dtb__226; f_SplitGenCtx_sgcDataUnitT = dtb__227; f_SplitGenCtx_sgcOrdered = dtb__228; f_SplitGenCtx_sgcDefBuckets = dtb__229; f_SplitGenCtx_sgcDataBuckets = dtb__230; f_SplitGenCtx_sgcNormPath = dtb__231; f_SplitGenCtx_sgcEffArity = dtb__232 } -> dtb__227
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcOrdered = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__233; f_SplitGenCtx_sgcAllDefs = dtb__234; f_SplitGenCtx_sgcDefOwnerT = dtb__235; f_SplitGenCtx_sgcDataOwnerT = dtb__236; f_SplitGenCtx_sgcDefUnitT = dtb__237; f_SplitGenCtx_sgcDataUnitT = dtb__238; f_SplitGenCtx_sgcOrdered = dtb__239; f_SplitGenCtx_sgcDefBuckets = dtb__240; f_SplitGenCtx_sgcDataBuckets = dtb__241; f_SplitGenCtx_sgcNormPath = dtb__242; f_SplitGenCtx_sgcEffArity = dtb__243 } -> dtb__239
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__244; f_SplitGenCtx_sgcAllDefs = dtb__245; f_SplitGenCtx_sgcDefOwnerT = dtb__246; f_SplitGenCtx_sgcDataOwnerT = dtb__247; f_SplitGenCtx_sgcDefUnitT = dtb__248; f_SplitGenCtx_sgcDataUnitT = dtb__249; f_SplitGenCtx_sgcOrdered = dtb__250; f_SplitGenCtx_sgcDefBuckets = dtb__251; f_SplitGenCtx_sgcDataBuckets = dtb__252; f_SplitGenCtx_sgcNormPath = dtb__253; f_SplitGenCtx_sgcEffArity = dtb__254 } -> dtb__251
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__255; f_SplitGenCtx_sgcAllDefs = dtb__256; f_SplitGenCtx_sgcDefOwnerT = dtb__257; f_SplitGenCtx_sgcDataOwnerT = dtb__258; f_SplitGenCtx_sgcDefUnitT = dtb__259; f_SplitGenCtx_sgcDataUnitT = dtb__260; f_SplitGenCtx_sgcOrdered = dtb__261; f_SplitGenCtx_sgcDefBuckets = dtb__262; f_SplitGenCtx_sgcDataBuckets = dtb__263; f_SplitGenCtx_sgcNormPath = dtb__264; f_SplitGenCtx_sgcEffArity = dtb__265 } -> dtb__263
  | _ -> failwith "DT: impossible branch"
))

# 236 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcNormPath = (fun p -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__266; f_SplitGenCtx_sgcAllDefs = dtb__267; f_SplitGenCtx_sgcDefOwnerT = dtb__268; f_SplitGenCtx_sgcDataOwnerT = dtb__269; f_SplitGenCtx_sgcDefUnitT = dtb__270; f_SplitGenCtx_sgcDataUnitT = dtb__271; f_SplitGenCtx_sgcOrdered = dtb__272; f_SplitGenCtx_sgcDefBuckets = dtb__273; f_SplitGenCtx_sgcDataBuckets = dtb__274; f_SplitGenCtx_sgcNormPath = dtb__275; f_SplitGenCtx_sgcEffArity = dtb__276 } -> dtb__275
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEffArity = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__277; f_SplitGenCtx_sgcAllDefs = dtb__278; f_SplitGenCtx_sgcDefOwnerT = dtb__279; f_SplitGenCtx_sgcDataOwnerT = dtb__280; f_SplitGenCtx_sgcDefUnitT = dtb__281; f_SplitGenCtx_sgcDataUnitT = dtb__282; f_SplitGenCtx_sgcOrdered = dtb__283; f_SplitGenCtx_sgcDefBuckets = dtb__284; f_SplitGenCtx_sgcDataBuckets = dtb__285; f_SplitGenCtx_sgcNormPath = dtb__286; f_SplitGenCtx_sgcEffArity = dtb__287 } -> dtb__287
  | _ -> failwith "DT: impossible branch"
))
