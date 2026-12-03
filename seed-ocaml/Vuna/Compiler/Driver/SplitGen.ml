open Vuna_runtime
type t_SplitGenCtx = { f_SplitGenCtx_sgcEnv : Lowering_dEnv.t_LwEnv; f_SplitGenCtx_sgcAllDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_SplitGenCtx_sgcDefOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDefUnitT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataUnitT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcOrdered : string B_dData_dList.t_List; f_SplitGenCtx_sgcDefBuckets : (string, Elab_dTypes.t_DtDef B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataBuckets : (string, Elab_dTypes.t_DtData B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcNormPath : (string) -> string; f_SplitGenCtx_sgcEffArity : (string, int) B_dContainer_dHashMap.t_HashMap }

# 45 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitPathOfModule = (fun (modName : string) -> ((Base_dSource.v_joinSlashes (Base_dSource.v_splitOnDot modName)) ^ ".ml"))

# 48 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_compilerPkgPrefix = "Vuna.Compiler."

# 51 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_basePkgPrefix = "Base."

# 54 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitPathOf = (fun (m : string) -> (if ((B_dData_dString.v_startsWith v_compilerPkgPrefix) m) then (((dtp_substring (String.length v_compilerPkgPrefix)) ((String.length m) - (String.length v_compilerPkgPrefix))) m) else (if ((B_dData_dString.v_startsWith v_basePkgPrefix) m) then ("B." ^ (((dtp_substring (String.length v_basePkgPrefix)) ((String.length m) - (String.length v_basePkgPrefix))) m)) else m)))

# 40 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitUnitOfModule = (fun (modName : string) -> (Vuna_dTarget_dOcaml_dDecl.v_sanitizeName (v_unitPathOf modName)))

# 66 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_locRowName = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__0; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__2 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitOfLocName = (fun (name : string) -> (let p = (Driver_dOwner.v_modulePrefixOfName name) in (if (p = "") then (v_splitUnitOfModule Driver_dOwner.v_entryOwner) else (v_splitUnitOfModule p))))

# 77 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mainInitPrologue = "open Vuna_runtime\nlet () = dt_record_backtrace true\n"

# 85 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_ownerTblOf = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 94 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_defBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : (string, Elab_dTypes.t_DtDef B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDefName dtb__3)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> dtb__5
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_defBucketsGo mc0) dtb__4) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) (B_dData_dList.C_List__x58__x58_ (dtb__3, bucket))) mc2))))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (((v_defBucketsGo ownerT) (B_dData_dList.v_reverse defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 111 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_dataBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc2 : (string, Elab_dTypes.t_DtData B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDataName dtb__7)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__10) -> dtb__10
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__9) -> dtb__9
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_dataBucketsGo mc0) dtb__8) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) (B_dData_dList.C_List__x58__x58_ (dtb__7, bucket))) mc2))))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 108 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dataBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (((v_dataBucketsGo ownerT) (B_dData_dList.v_reverse datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 135 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_knownUnit = (fun (units : string B_dData_dList.t_List) (u : string) -> ((B_dData_dList.v_memName u) units))

# 138 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDepsKnown = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (if (B_dData_dBool.v_not ((v_knownUnit mc0) dtb__11)) then (Base_dDiag.v_icInternal (String.concat "" [mc1; " references unknown unit `"; dtb__11; "`"])) else (if (B_dData_dBool.v_not ((v_knownUnit mc0) mc1)) then (Base_dDiag.v_icInternal (String.concat "" ["split unit `"; mc1; "` is not in the module order"])) else (((v_checkDepsKnown mc0) mc1) dtb__12)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_depsInOrder = (fun (ordered : string B_dData_dList.t_List) (self : string) (deps : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (fun (u : string) -> (if (B_dData_dBool.v_not (u = self)) then ((B_dData_dList.v_memName u) deps) else false))) ordered))

# 152 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitDepsOf = (fun (ordered : string B_dData_dList.t_List) (self : string) (deps : string B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_checkDepsKnown ordered) self) deps)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ((((v_depsInOrder ordered) self) deps))))))

# 162 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_uniqueSplitNames = (fun (mc0 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__13, dtb__14) -> (match dtb__13 with
  | { Driver_dSplit.f_SplitFile_splitName = dtb__15; Driver_dSplit.f_SplitFile_splitPath = dtb__16; Driver_dSplit.f_SplitFile_splitText = dtb__17; Driver_dSplit.f_SplitFile_splitDeps = dtb__18 } -> (if ((B_dData_dList.v_memName dtb__15) mc1) then false else ((v_uniqueSplitNames dtb__14) (B_dData_dList.C_List__x58__x58_ (dtb__15, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 167 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitNames = (fun (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (if ((v_uniqueSplitNames files) B_dData_dList.C_List_Nil) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal "split unit name collides with another module (codegen unit naming)")))

# 177 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitAcyclic = (fun (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (if (Driver_dSplit.v_splitGraphAcyclic files) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal "split dependency graph has a cycle (unit order is not a DAG)")))

# 190 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityTblOf = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (let tail = ((v_effArityTblOf mc0) dtb__20) in (match ((Lowering_dEnv.v_lwGlobalTyOf (Elab_dTypes.v_dtDefName dtb__19)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (match (Lowering_dTy.v_effArityOfTy dtb__21) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDefName dtb__19)) dtb__22) tail)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 202 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityOfDefList = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> (if ((Elab_dTypes.v_dtDefName dtb__23) = mc1) then (Lowering_dTy.v_effArityOfTy (Elab_dTypes.v_dtDefType dtb__23)) else ((v_effArityOfDefList dtb__24) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_effPredFor = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (B_dData_dMaybe.C_Maybe_Just (dtb__25))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityOfDefList defs) n)
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_directPairOf = (fun (effTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (p : (string, string) B_dData_dTuple.t_Tuple2) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dTuple_dOps.v_firstOf p)) effTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (if (dtb__26 > 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dTuple_dOps.v_firstOf p) ^ "__direct"); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defsOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) u) (ctx).f_SplitGenCtx_sgcDefBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__27) -> dtb__27
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_datasOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) u) (ctx).f_SplitGenCtx_sgcDataBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 250 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mapToUnit = (fun (pairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (q : (string, string) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic q)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_splitUnitOfModule (B_dData_dTuple_dOps.v_secondOf (Obj.magic q))) })) pairs))

# 256 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkModuleDeclName = (fun (knownModules : string B_dData_dList.t_List) (mname : string) (name : string) -> (if (Base_dSource.v_containsDot name) then (if ((B_dData_dList.v_memName (Driver_dOwner.v_modulePrefixOfName name)) knownModules) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["module "; mname; " declares `"; name; "` whose module prefix `"; (Driver_dOwner.v_modulePrefixOfName name); "` is not a known module (codegen requires Loader-resolved decls)"]))) else (Base_dDiag.v_icInternal (String.concat "" ["module "; mname; " has an unresolved declaration name `"; name; "` (codegen requires Loader-resolved decls)"]))))

# 268 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDeclNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> ((Base_dCommon.v_bind (((v_checkModuleDeclName mc0) mc1) dtb__29)) (fun (_u : int) -> (((v_checkModuleDeclNames mc0) mc1) dtb__30)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDecls = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__31, dtb__32) -> ((Base_dCommon.v_bind (((v_checkModuleDeclNames mc0) (Driver_dOwner.v_unitOwnerName dtb__31)) (Driver_dOwner.v_unitOwnerDeclNames dtb__31))) (fun (_u : int) -> ((v_checkModuleDecls mc0) dtb__32)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 286 "Vuna/Compiler/Driver/SplitGen.vuna"
let[@tail_mod_cons] rec v_entryDeclIdentities = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__33, dtb__34) -> (match dtb__33 with
  | Frontend_dAst.C_Decl_DSig (dtb__35, dtb__36, dtb__37, dtb__38) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__35 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DExtern (dtb__39, dtb__40, dtb__41, dtb__42) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = false; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__39 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DData (dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49, dtb__50, dtb__51, dtb__52) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__43 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DRecord (dtb__53, dtb__54, dtb__55, dtb__56, dtb__57, dtb__58, dtb__59) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__53 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DClass (dtb__60, dtb__61, dtb__62, dtb__63, dtb__64) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = true; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__60 }, (v_entryDeclIdentities dtb__34)))
  | Frontend_dAst.C_Decl_DFun (dtb__65, dtb__66, dtb__67, dtb__68) -> (v_entryDeclIdentities dtb__34)
  | Frontend_dAst.C_Decl_DAxiom (dtb__69, dtb__70, dtb__71) -> (v_entryDeclIdentities dtb__34)
  | Frontend_dAst.C_Decl_DInstance (dtb__72, dtb__73, dtb__74, dtb__75) -> (v_entryDeclIdentities dtb__34)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryDeclKey = (fun (mc0 : (bool, string) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__76; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__77 } -> (if dtb__76 then ("type\t" ^ dtb__77) else ("value\t" ^ dtb__77))
  | _ -> failwith "DT: impossible branch"
))

# 309 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDeclName = (fun (seen : string B_dData_dList.t_List) (identity : (bool, string) B_dData_dTuple.t_Tuple2) -> (let name = (B_dData_dTuple_dOps.v_secondOf identity) in (let key = (v_entryDeclKey identity) in (if (name = "") then (Base_dDiag.v_icInternal "entry declaration has an empty name") else (if (Base_dSource.v_containsDot name) then (if ((Driver_dOwner.v_modulePrefixOfName name) = Driver_dOwner.v_entryOwner) then (if ((B_dData_dList.v_memName key) seen) then (Base_dDiag.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiag.C_Check_OkC (0))) else (Base_dDiag.v_icInternal (String.concat "" ["entry declaration `"; name; "` is neither bare nor under the entry module `"; Driver_dOwner.v_entryOwner; "` (codegen requires Loader-resolved decls)"]))) else (if ((B_dData_dList.v_memName key) seen) then (Base_dDiag.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiag.C_Check_OkC (0))))))))

# 324 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkEntryDeclsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (bool, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> ((Base_dCommon.v_bind ((v_checkEntryDeclName mc0) dtb__78)) (fun (_u : int) -> ((v_checkEntryDeclsGo (B_dData_dList.C_List__x58__x58_ ((v_entryDeclKey dtb__78), mc0))) dtb__79)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 331 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_checkEntryDeclsGo B_dData_dList.C_List_Nil) (v_entryDeclIdentities decls)))

# 336 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDefOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> ((Base_dCommon.v_bind ((Driver_dOwner.v_splitDefOwnerOf mc0) (Elab_dTypes.v_dtDefName dtb__80))) (fun (_u : string) -> ((v_checkDefOwners mc0) dtb__81)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDataOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> ((Base_dCommon.v_bind ((Driver_dOwner.v_splitDataOwnerOf mc0) dtb__82)) (fun (_u : string) -> ((v_checkDataOwners mc0) dtb__83)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 348 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkResolvedModules = (fun (meta : Driver_dOwner.t_SplitMeta) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (runtime : Elab_dTypes.t_DtDef B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_checkModuleDecls (meta).Driver_dOwner.f_SplitMeta_smKnownModules) modules)) (fun (_u : int) -> ((Base_dCommon.v_bind (v_checkEntryDecls entryDecls)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkDefOwners meta) runtime)) (fun (_u : int) -> ((v_checkDataOwners meta) datas))))))))

# 354 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitLocPath = (fun (roots : string B_dData_dList.t_List) (contextDir : string) (path : string) -> (((Base_dSource.v_locationPathUnder roots) contextDir) path))

# 361 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInText = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__84, dtb__85) -> (if ((B_dData_dString.v_contains mc0) dtb__84) then true else ((v_helperInText mc0) dtb__85))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 365 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInTexts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__86, dtb__87) -> (if ((v_helperInText dtb__86) mc1) then true else ((v_helperInTexts dtb__87) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 371 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dtRuntimeFor = (fun (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (keptTexts : string B_dData_dList.t_List) -> (((((((((Vuna_dTarget_dOcaml_dTerm.v_dtRuntimeWith (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesHost) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesSched then true else entryIsAction)) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesEff then true else entryIsAction)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtStrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtArrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtBufHelperNames) keptTexts)))

# 385 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryIsActionM = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__88)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 533 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_splitModuleFiles = (fun (dtb_u_u190 : t_SplitGenCtx) (dtb_u_u191 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) -> (match dtb_u_u191 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u192, dtb_u_u193) -> (let dtb_u_u194 = (Driver_dOwner.v_unitOwnerName dtb_u_u192) in (let dtb_u_u195 = (v_splitUnitOfModule dtb_u_u194) in (let dtb_u_u196 = ((v_datasOfUnit dtb_u_u190) dtb_u_u194) in (let dtb_u_u197 = ((v_defsOfUnit dtb_u_u190) dtb_u_u194) in (let dtb_u_u198 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u195; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u190).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u190).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u199 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u195) (dtb_u_u190).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u199) dtb_u_u196) dtb_u_u197) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u200) -> (let dtb_u_u202 = (Base_dDiag.C_Check_ErrC (dtb_u_u200)) in (Obj.repr ((fun (dtb_u_u203 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u202))))
  | Base_dDiag.C_Check_OkC (dtb_u_u204) -> (let dtb_u_u205 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u190).f_SplitGenCtx_sgcEffArity) dtb_u_u197)) dtb_u_u204) in (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (dtb_u_u190).f_SplitGenCtx_sgcNormPath) dtb_u_u198) (Lowering_dEnv.v_lwEnvShared dtb_u_u199)) dtb_u_u205) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u206) -> (let dtb_u_u208 = (Base_dDiag.C_Check_ErrC (dtb_u_u206)) in (Obj.repr ((fun (dtb_u_u209 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u208))))
  | Base_dDiag.C_Check_OkC (dtb_u_u210) -> (Obj.repr ((fun (dtb_u_u215 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u218 = (((v_splitModuleFiles_u_udirect dtb_u_u190) dtb_u_u193) dtb_u_u215) in (match dtb_u_u218 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u219) -> (let dtb_u_u221 = (Base_dDiag.C_Check_ErrC (dtb_u_u219)) in dtb_u_u221)
  | Base_dDiag.C_Check_OkC (dtb_u_u223) -> (match (((v_unitDepsOf (dtb_u_u190).f_SplitGenCtx_sgcOrdered) dtb_u_u195) (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u210)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u224) -> (let dtb_u_u226 = (Base_dDiag.C_Check_ErrC (dtb_u_u224)) in dtb_u_u226)
  | Base_dDiag.C_Check_OkC (dtb_u_u228) -> (let dtb_u_u229 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u195 ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule dtb_u_u194); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u210) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u228 } in (let dtb_u_u231 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u229, dtb_u_u223)))) in dtb_u_u231))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u234 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u235 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u234))))
  | _ -> failwith "DT: impossible branch"
))
# 533 "Vuna/Compiler/Driver/SplitGen.vuna"
and v_splitModuleFiles_u_udirect = (fun (mc0 : t_SplitGenCtx) (mc1 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u192, dtb_u_u193) -> (let dtb_u_u194 = (Driver_dOwner.v_unitOwnerName dtb_u_u192) in (let dtb_u_u195 = (v_splitUnitOfModule dtb_u_u194) in (let dtb_u_u196 = ((v_datasOfUnit mc0) dtb_u_u194) in (let dtb_u_u197 = ((v_defsOfUnit mc0) dtb_u_u194) in (let dtb_u_u198 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u195; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (mc0).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (mc0).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u199 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u195) (mc0).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u199) dtb_u_u196) dtb_u_u197) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u200) -> (let dtb_u_u202 = (Base_dDiag.C_Check_ErrC (dtb_u_u200)) in dtb_u_u202)
  | Base_dDiag.C_Check_OkC (dtb_u_u204) -> (let dtb_u_u205 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (mc0).f_SplitGenCtx_sgcEffArity) dtb_u_u197)) dtb_u_u204) in (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (mc0).f_SplitGenCtx_sgcNormPath) dtb_u_u198) (Lowering_dEnv.v_lwEnvShared dtb_u_u199)) dtb_u_u205) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u206) -> (let dtb_u_u208 = (Base_dDiag.C_Check_ErrC (dtb_u_u206)) in dtb_u_u208)
  | Base_dDiag.C_Check_OkC (dtb_u_u210) -> (let dtb_u_u218 = (((v_splitModuleFiles_u_udirect mc0) dtb_u_u193) _u_ueffTok) in (match dtb_u_u218 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u219) -> (let dtb_u_u221 = (Base_dDiag.C_Check_ErrC (dtb_u_u219)) in dtb_u_u221)
  | Base_dDiag.C_Check_OkC (dtb_u_u223) -> (match (((v_unitDepsOf (mc0).f_SplitGenCtx_sgcOrdered) dtb_u_u195) (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u210)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u224) -> (let dtb_u_u226 = (Base_dDiag.C_Check_ErrC (dtb_u_u224)) in dtb_u_u226)
  | Base_dDiag.C_Check_OkC (dtb_u_u228) -> (let dtb_u_u229 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u195 ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule dtb_u_u194); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u210) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u228 } in (let dtb_u_u231 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u229, dtb_u_u223)))) in dtb_u_u231))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u234 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u234)
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile = (fun (dtb_u_u237 : t_SplitGenCtx) (dtb_u_u238 : bool) -> (let dtb_u_u239 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u240 = ((v_defsOfUnit dtb_u_u237) Driver_dOwner.v_entryOwner) in (let dtb_u_u241 = ((v_datasOfUnit dtb_u_u237) Driver_dOwner.v_entryOwner) in (let dtb_u_u242 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u239; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u237).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u237).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u243 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u239) (dtb_u_u237).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u243) dtb_u_u241) dtb_u_u240) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u244) -> (let dtb_u_u246 = (Base_dDiag.C_Check_ErrC (dtb_u_u244)) in (Obj.repr ((fun (dtb_u_u247 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u246))))
  | Base_dDiag.C_Check_OkC (dtb_u_u248) -> (let dtb_u_u249 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u237).f_SplitGenCtx_sgcEffArity) dtb_u_u240)) dtb_u_u248) in (match (Lowering_dEntry.v_lowerEntryOf (dtb_u_u237).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u250) -> (let dtb_u_u252 = (Base_dDiag.C_Check_ErrC (dtb_u_u250)) in (Obj.repr ((fun (dtb_u_u253 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u252))))
  | Base_dDiag.C_Check_OkC (dtb_u_u254) -> (match dtb_u_u254 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u256 = (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain) in (Obj.repr ((fun (dtb_u_u257 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u256))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u258) -> (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (dtb_u_u237).f_SplitGenCtx_sgcNormPath) dtb_u_u242) (Lowering_dEnv.v_lwEnvShared dtb_u_u243)) dtb_u_u249) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u259) -> (let dtb_u_u261 = (Base_dDiag.C_Check_ErrC (dtb_u_u259)) in (Obj.repr ((fun (dtb_u_u262 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u261))))
  | Base_dDiag.C_Check_OkC (dtb_u_u263) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (dtb_u_u237).f_SplitGenCtx_sgcNormPath) dtb_u_u242) (Lowering_dEnv.v_lwEnvShared dtb_u_u243))) dtb_u_u258) dtb_u_u238) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u264) -> (let dtb_u_u266 = (Base_dDiag.C_Check_ErrC (dtb_u_u264)) in (Obj.repr ((fun (dtb_u_u267 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u266))))
  | Base_dDiag.C_Check_OkC (dtb_u_u268) -> (match (((v_unitDepsOf (dtb_u_u237).f_SplitGenCtx_sgcOrdered) dtb_u_u239) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u263)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u268))) (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u269) -> (let dtb_u_u271 = (Base_dDiag.C_Check_ErrC (dtb_u_u269)) in (Obj.repr ((fun (dtb_u_u272 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u271))))
  | Base_dDiag.C_Check_OkC (dtb_u_u273) -> (let dtb_u_u274 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule Driver_dOwner.v_entryOwner); Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u263); (B_dData_dTuple_dOps.v_firstOf dtb_u_u268)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u273 } in (let dtb_u_u276 = (Base_dDiag.C_Check_OkC (dtb_u_u274)) in (Obj.repr ((fun (dtb_u_u277 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u276)))))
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

# 564 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile_u_udirect = (fun (ctx : t_SplitGenCtx) (printResult : bool) _u_ueffTok -> (let dtb_u_u239 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u240 = ((v_defsOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u241 = ((v_datasOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u242 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u239; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (ctx).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (ctx).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u243 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u239) (ctx).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u243) dtb_u_u241) dtb_u_u240) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u244) -> (let dtb_u_u246 = (Base_dDiag.C_Check_ErrC (dtb_u_u244)) in dtb_u_u246)
  | Base_dDiag.C_Check_OkC (dtb_u_u248) -> (let dtb_u_u249 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (ctx).f_SplitGenCtx_sgcEffArity) dtb_u_u240)) dtb_u_u248) in (match (Lowering_dEntry.v_lowerEntryOf (ctx).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u250) -> (let dtb_u_u252 = (Base_dDiag.C_Check_ErrC (dtb_u_u250)) in dtb_u_u252)
  | Base_dDiag.C_Check_OkC (dtb_u_u254) -> (match dtb_u_u254 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u256 = (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain) in dtb_u_u256)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u258) -> (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u242) (Lowering_dEnv.v_lwEnvShared dtb_u_u243)) dtb_u_u249) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u259) -> (let dtb_u_u261 = (Base_dDiag.C_Check_ErrC (dtb_u_u259)) in dtb_u_u261)
  | Base_dDiag.C_Check_OkC (dtb_u_u263) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u242) (Lowering_dEnv.v_lwEnvShared dtb_u_u243))) dtb_u_u258) printResult) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u264) -> (let dtb_u_u266 = (Base_dDiag.C_Check_ErrC (dtb_u_u264)) in dtb_u_u266)
  | Base_dDiag.C_Check_OkC (dtb_u_u268) -> (match (((v_unitDepsOf (ctx).f_SplitGenCtx_sgcOrdered) dtb_u_u239) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u263)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u268))) (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u269) -> (let dtb_u_u271 = (Base_dDiag.C_Check_ErrC (dtb_u_u269)) in dtb_u_u271)
  | Base_dDiag.C_Check_OkC (dtb_u_u273) -> (let dtb_u_u274 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule Driver_dOwner.v_entryOwner); Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u263); (B_dData_dTuple_dOps.v_firstOf dtb_u_u268)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u273 } in (let dtb_u_u276 = (Base_dDiag.C_Check_OkC (dtb_u_u274)) in dtb_u_u276))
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

# 474 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners = (fun (dtb_u_u279 : Lowering_dEnv.t_LwEnv) (dtb_u_u280 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u281 : bool) (dtb_u_u282 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u283 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u284 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u285 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dtb_u_u286 : (string) -> string) (dtb_u_u287 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u288 : bool) (dtb_u_u289 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (let dtb_u_u290 = ((v_effArityTblOf dtb_u_u279) dtb_u_u283) in (let dtb_u_u291 = ((B_dData_dList.v_append dtb_u_u284) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u290)) dtb_u_u284)) in (let dtb_u_u292 = (v_ownerTblOf dtb_u_u291) in (let dtb_u_u293 = (v_ownerTblOf dtb_u_u285) in (let dtb_u_u294 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u291)) in (let dtb_u_u295 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u285)) in (let dtb_u_u296 = ((B_dData_dList.v_append ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u340 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u340)))) dtb_u_u280))) (B_dData_dList.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), B_dData_dList.C_List_Nil))) in (let dtb_u_u297 = { f_SplitGenCtx_sgcEnv = dtb_u_u279; f_SplitGenCtx_sgcAllDefs = dtb_u_u283; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u292; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u293; f_SplitGenCtx_sgcDefUnitT = dtb_u_u294; f_SplitGenCtx_sgcDataUnitT = dtb_u_u295; f_SplitGenCtx_sgcOrdered = dtb_u_u296; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u292) dtb_u_u283); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u293) dtb_u_u282); f_SplitGenCtx_sgcNormPath = dtb_u_u286; f_SplitGenCtx_sgcEffArity = dtb_u_u290 } in (Obj.repr ((fun (dtb_u_u302 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u305 = (((v_splitModuleFiles_u_udirect dtb_u_u297) dtb_u_u280) dtb_u_u302) in (match dtb_u_u305 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u306) -> (let dtb_u_u308 = (Base_dDiag.C_Check_ErrC (dtb_u_u306)) in dtb_u_u308)
  | Base_dDiag.C_Check_OkC (dtb_u_u310) -> (let dtb_u_u318 = (((v_splitMainFile_u_udirect dtb_u_u297) dtb_u_u281) dtb_u_u302) in (let dtb_u_u320 = (match dtb_u_u318 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u322) -> (Base_dDiag.C_Check_ErrC (dtb_u_u322))
  | Base_dDiag.C_Check_OkC (dtb_u_u323) -> (let dtb_u_u324 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = B_dData_dList.C_List_Nil } in (let dtb_u_u325 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, B_dData_dList.C_List_Nil)) } in (let dtb_u_u326 = ((Driver_dSplit.v_pruneSplitFiles (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, (B_dData_dList.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u323), B_dData_dList.C_List_Nil))))))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u324, (B_dData_dList.C_List__x58__x58_ (dtb_u_u325, ((B_dData_dList.v_append dtb_u_u310) (B_dData_dList.C_List__x58__x58_ (dtb_u_u323, B_dData_dList.C_List_Nil)))))))) in (let dtb_u_u327 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u326) in (let dtb_u_u328 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u339 : Driver_dSplit.t_SplitFile) -> (B_dData_dBool.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u339) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u339) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit))))) dtb_u_u326)) in (let dtb_u_u329 = (((v_dtRuntimeFor dtb_u_u287) dtb_u_u288) dtb_u_u328) in (let dtb_u_u330 = ((B_dData_dList.v_filter (fun (dtb_u_u338 : (string, string, int) B_dData_dTuple.t_Tuple3) -> ((B_dData_dList.v_memName (v_unitOfLocName (v_locRowName dtb_u_u338))) dtb_u_u327))) dtb_u_u289) in (let dtb_u_u331 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable dtb_u_u286) v_unitOfLocName) dtb_u_u330)) in (let dtb_u_u332 = ((B_dData_dList.v_map (fun (dtb_u_u337 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u337) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u337); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u337); Driver_dSplit.f_SplitFile_splitText = dtb_u_u329; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u337) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u337) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u337); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u337); Driver_dSplit.f_SplitFile_splitText = dtb_u_u331; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u337) } else dtb_u_u337)))) dtb_u_u326) in (match (v_checkSplitNames dtb_u_u332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u333) -> (Base_dDiag.C_Check_ErrC (dtb_u_u333))
  | Base_dDiag.C_Check_OkC (dtb_u_u334) -> (match (v_checkSplitAcyclic dtb_u_u332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u335) -> (Base_dDiag.C_Check_ErrC (dtb_u_u335))
  | Base_dDiag.C_Check_OkC (dtb_u_u336) -> (Base_dDiag.C_Check_OkC (dtb_u_u332))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u320))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 474 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (printResult : bool) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (allDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (defPairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (dataPairs : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u290 = ((v_effArityTblOf env) allDefs) in (let dtb_u_u291 = ((B_dData_dList.v_append defPairs) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u290)) defPairs)) in (let dtb_u_u292 = (v_ownerTblOf dtb_u_u291) in (let dtb_u_u293 = (v_ownerTblOf dataPairs) in (let dtb_u_u294 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u291)) in (let dtb_u_u295 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dataPairs)) in (let dtb_u_u296 = ((B_dData_dList.v_append ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u340 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u340)))) modules))) (B_dData_dList.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), B_dData_dList.C_List_Nil))) in (let dtb_u_u297 = { f_SplitGenCtx_sgcEnv = env; f_SplitGenCtx_sgcAllDefs = allDefs; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u292; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u293; f_SplitGenCtx_sgcDefUnitT = dtb_u_u294; f_SplitGenCtx_sgcDataUnitT = dtb_u_u295; f_SplitGenCtx_sgcOrdered = dtb_u_u296; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u292) allDefs); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u293) allDatas); f_SplitGenCtx_sgcNormPath = normPath; f_SplitGenCtx_sgcEffArity = dtb_u_u290 } in (let dtb_u_u305 = (((v_splitModuleFiles_u_udirect dtb_u_u297) modules) _u_ueffTok) in (match dtb_u_u305 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u306) -> (let dtb_u_u308 = (Base_dDiag.C_Check_ErrC (dtb_u_u306)) in dtb_u_u308)
  | Base_dDiag.C_Check_OkC (dtb_u_u310) -> (let dtb_u_u318 = (((v_splitMainFile_u_udirect dtb_u_u297) printResult) _u_ueffTok) in (let dtb_u_u320 = (match dtb_u_u318 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u322) -> (Base_dDiag.C_Check_ErrC (dtb_u_u322))
  | Base_dDiag.C_Check_OkC (dtb_u_u323) -> (let dtb_u_u324 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = B_dData_dList.C_List_Nil } in (let dtb_u_u325 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, B_dData_dList.C_List_Nil)) } in (let dtb_u_u326 = ((Driver_dSplit.v_pruneSplitFiles (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, (B_dData_dList.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u323), B_dData_dList.C_List_Nil))))))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u324, (B_dData_dList.C_List__x58__x58_ (dtb_u_u325, ((B_dData_dList.v_append dtb_u_u310) (B_dData_dList.C_List__x58__x58_ (dtb_u_u323, B_dData_dList.C_List_Nil)))))))) in (let dtb_u_u327 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u326) in (let dtb_u_u328 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u339 : Driver_dSplit.t_SplitFile) -> (B_dData_dBool.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u339) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u339) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit))))) dtb_u_u326)) in (let dtb_u_u329 = (((v_dtRuntimeFor shared) entryIsAction) dtb_u_u328) in (let dtb_u_u330 = ((B_dData_dList.v_filter (fun (dtb_u_u338 : (string, string, int) B_dData_dTuple.t_Tuple3) -> ((B_dData_dList.v_memName (v_unitOfLocName (v_locRowName dtb_u_u338))) dtb_u_u327))) locRows) in (let dtb_u_u331 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable normPath) v_unitOfLocName) dtb_u_u330)) in (let dtb_u_u332 = ((B_dData_dList.v_map (fun (dtb_u_u337 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u337) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u337); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u337); Driver_dSplit.f_SplitFile_splitText = dtb_u_u329; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u337) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u337) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u337); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u337); Driver_dSplit.f_SplitFile_splitText = dtb_u_u331; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u337) } else dtb_u_u337)))) dtb_u_u326) in (match (v_checkSplitNames dtb_u_u332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u333) -> (Base_dDiag.C_Check_ErrC (dtb_u_u333))
  | Base_dDiag.C_Check_OkC (dtb_u_u334) -> (match (v_checkSplitAcyclic dtb_u_u332) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u335) -> (Base_dDiag.C_Check_ErrC (dtb_u_u335))
  | Base_dDiag.C_Check_OkC (dtb_u_u336) -> (Base_dDiag.C_Check_OkC (dtb_u_u332))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u320))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 450 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked = (fun (dtb_u_u342 : Lowering_dEnv.t_LwEnv) (dtb_u_u343 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u344 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u345 : bool) (dtb_u_u346 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u347 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u348 : Driver_dOwner.t_SplitMeta) (dtb_u_u349 : (string) -> string) (dtb_u_u350 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u351 : bool) (dtb_u_u352 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match (((((v_checkResolvedModules dtb_u_u348) dtb_u_u343) dtb_u_u344) dtb_u_u346) dtb_u_u347) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u353) -> (let dtb_u_u355 = (Base_dDiag.C_Check_ErrC (dtb_u_u353)) in (Obj.repr ((fun (dtb_u_u356 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u355))))
  | Base_dDiag.C_Check_OkC (dtb_u_u357) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs dtb_u_u348) dtb_u_u346) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiag.C_Check_ErrC (dtb_u_u358)) in (Obj.repr ((fun (dtb_u_u361 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u360))))
  | Base_dDiag.C_Check_OkC (dtb_u_u362) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas dtb_u_u348) dtb_u_u347) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u363) -> (let dtb_u_u365 = (Base_dDiag.C_Check_ErrC (dtb_u_u363)) in (Obj.repr ((fun (dtb_u_u366 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u365))))
  | Base_dDiag.C_Check_OkC (dtb_u_u367) -> (((((((((((v_splitWithOwners dtb_u_u342) dtb_u_u343) dtb_u_u345) dtb_u_u347) dtb_u_u346) dtb_u_u362) dtb_u_u367) dtb_u_u349) dtb_u_u350) dtb_u_u351) dtb_u_u352)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 450 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (match (((((v_checkResolvedModules meta) modules) entryDecls) runtimeDefs) allDatas) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u353) -> (let dtb_u_u355 = (Base_dDiag.C_Check_ErrC (dtb_u_u353)) in dtb_u_u355)
  | Base_dDiag.C_Check_OkC (dtb_u_u357) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs meta) runtimeDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u358) -> (let dtb_u_u360 = (Base_dDiag.C_Check_ErrC (dtb_u_u358)) in dtb_u_u360)
  | Base_dDiag.C_Check_OkC (dtb_u_u362) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas meta) allDatas) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u363) -> (let dtb_u_u365 = (Base_dDiag.C_Check_ErrC (dtb_u_u363)) in dtb_u_u365)
  | Base_dDiag.C_Check_OkC (dtb_u_u367) -> ((Obj.magic (((((((((((v_splitWithOwners env) modules) printResult) allDatas) runtimeDefs) dtb_u_u362) dtb_u_u367) normPath) shared) entryIsAction) locRows)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles = (fun (dtb_u_u369 : Lowering_dEnv.t_LwEnv) (dtb_u_u370 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u371 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u372 : bool) (dtb_u_u373 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u374 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u375 : Driver_dOwner.t_SplitMeta) (dtb_u_u376 : (string) -> string) (dtb_u_u377 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u378 : bool) (dtb_u_u379 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match (Lowering_dProgram.v_checkProgramOf dtb_u_u369) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u380) -> (let dtb_u_u382 = (Base_dDiag.C_Check_ErrC (dtb_u_u380)) in (Obj.repr ((fun (dtb_u_u383 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u382))))
  | Base_dDiag.C_Check_OkC (dtb_u_u384) -> (((((((((((v_splitProgramChecked dtb_u_u369) dtb_u_u370) dtb_u_u371) dtb_u_u372) dtb_u_u373) dtb_u_u374) dtb_u_u375) dtb_u_u376) dtb_u_u377) dtb_u_u378) dtb_u_u379)
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (match (Lowering_dProgram.v_checkProgramOf env) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u380) -> (let dtb_u_u382 = (Base_dDiag.C_Check_ErrC (dtb_u_u380)) in dtb_u_u382)
  | Base_dDiag.C_Check_OkC (dtb_u_u384) -> ((Obj.magic (((((((((((v_splitProgramChecked env) modules) entryDecls) printResult) runtimeDefs) allDatas) meta) normPath) shared) entryIsAction) locRows)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram = (fun (dtb_u_u386 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u387 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u388 : Elab_dTypes.t_DtProgram) (dtb_u_u389 : bool) (dtb_u_u390 : string B_dData_dList.t_List) (dtb_u_u391 : string) (dtb_u_u392 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match (Lowering_dEnv.v_eraseDefs (Elab_dTypes.v_dtProgDefs dtb_u_u388)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u393) -> (let dtb_u_u395 = (Base_dDiag.C_Check_ErrC (dtb_u_u393)) in (Obj.repr ((fun (dtb_u_u396 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u395))))
  | Base_dDiag.C_Check_OkC (dtb_u_u397) -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u397) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u398) -> (let dtb_u_u400 = (Base_dDiag.C_Check_ErrC (dtb_u_u398)) in (Obj.repr ((fun (dtb_u_u401 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u400))))
  | Base_dDiag.C_Check_OkC (dtb_u_u402) -> (let dtb_u_u403 = (v_entryIsActionM dtb_u_u402) in (let dtb_u_u404 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u405 = (Lowering_dEnv.v_rtDatasOf (Elab_dTypes.v_dtProgDatas dtb_u_u388)) in (let dtb_u_u406 = (Lowering_dProgram.v_partitionRuntimeDefs dtb_u_u397) in (let dtb_u_u407 = (((((Lowering_dEnv.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas dtb_u_u388)) dtb_u_u397) (Elab_dTypes.v_dtProgDefs dtb_u_u388)) (Elab_dTypes.v_dtProgGlobals dtb_u_u388)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u408 = (Lowering_dEnv.v_lwEnvShared dtb_u_u407) in (let dtb_u_u409 = ((Driver_dOwner.v_splitMetaOf dtb_u_u386) dtb_u_u387) in (let dtb_u_u410 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u411 = ((B_dData_dList.v_append (dtb_u_u408).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) dtb_u_u392) in (let dtb_u_u412 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in (((((((((((v_splitProgramFiles dtb_u_u407) dtb_u_u386) dtb_u_u387) dtb_u_u389) dtb_u_u406) dtb_u_u405) dtb_u_u409) ((v_splitLocPath dtb_u_u390) dtb_u_u391)) dtb_u_u408) dtb_u_u403) dtb_u_u411)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram_u_udirect = (fun (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (roots : string B_dData_dList.t_List) (contextDir : string) (extraDefLocs : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) _u_ueffTok -> (match (Lowering_dEnv.v_eraseDefs (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u393) -> (let dtb_u_u395 = (Base_dDiag.C_Check_ErrC (dtb_u_u393)) in dtb_u_u395)
  | Base_dDiag.C_Check_OkC (dtb_u_u397) -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u397) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u398) -> (let dtb_u_u400 = (Base_dDiag.C_Check_ErrC (dtb_u_u398)) in dtb_u_u400)
  | Base_dDiag.C_Check_OkC (dtb_u_u402) -> (let dtb_u_u403 = (v_entryIsActionM dtb_u_u402) in (let dtb_u_u404 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u405 = (Lowering_dEnv.v_rtDatasOf (Elab_dTypes.v_dtProgDatas prog)) in (let dtb_u_u406 = (Lowering_dProgram.v_partitionRuntimeDefs dtb_u_u397) in (let dtb_u_u407 = (((((Lowering_dEnv.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas prog)) dtb_u_u397) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u408 = (Lowering_dEnv.v_lwEnvShared dtb_u_u407) in (let dtb_u_u409 = ((Driver_dOwner.v_splitMetaOf modules) entryDecls) in (let dtb_u_u410 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u411 = ((B_dData_dList.v_append (dtb_u_u408).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) extraDefLocs) in (let dtb_u_u412 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in ((Obj.magic (((((((((((v_splitProgramFiles dtb_u_u407) modules) entryDecls) printResult) dtb_u_u406) dtb_u_u405) dtb_u_u409) ((v_splitLocPath roots) contextDir)) dtb_u_u408) dtb_u_u403) dtb_u_u411)) _u_ueffTok)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEnv = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__136; f_SplitGenCtx_sgcAllDefs = dtb__137; f_SplitGenCtx_sgcDefOwnerT = dtb__138; f_SplitGenCtx_sgcDataOwnerT = dtb__139; f_SplitGenCtx_sgcDefUnitT = dtb__140; f_SplitGenCtx_sgcDataUnitT = dtb__141; f_SplitGenCtx_sgcOrdered = dtb__142; f_SplitGenCtx_sgcDefBuckets = dtb__143; f_SplitGenCtx_sgcDataBuckets = dtb__144; f_SplitGenCtx_sgcNormPath = dtb__145; f_SplitGenCtx_sgcEffArity = dtb__146 } -> dtb__136
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcAllDefs = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__147; f_SplitGenCtx_sgcAllDefs = dtb__148; f_SplitGenCtx_sgcDefOwnerT = dtb__149; f_SplitGenCtx_sgcDataOwnerT = dtb__150; f_SplitGenCtx_sgcDefUnitT = dtb__151; f_SplitGenCtx_sgcDataUnitT = dtb__152; f_SplitGenCtx_sgcOrdered = dtb__153; f_SplitGenCtx_sgcDefBuckets = dtb__154; f_SplitGenCtx_sgcDataBuckets = dtb__155; f_SplitGenCtx_sgcNormPath = dtb__156; f_SplitGenCtx_sgcEffArity = dtb__157 } -> dtb__148
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__158; f_SplitGenCtx_sgcAllDefs = dtb__159; f_SplitGenCtx_sgcDefOwnerT = dtb__160; f_SplitGenCtx_sgcDataOwnerT = dtb__161; f_SplitGenCtx_sgcDefUnitT = dtb__162; f_SplitGenCtx_sgcDataUnitT = dtb__163; f_SplitGenCtx_sgcOrdered = dtb__164; f_SplitGenCtx_sgcDefBuckets = dtb__165; f_SplitGenCtx_sgcDataBuckets = dtb__166; f_SplitGenCtx_sgcNormPath = dtb__167; f_SplitGenCtx_sgcEffArity = dtb__168 } -> dtb__160
  | _ -> failwith "DT: impossible branch"
))

# 225 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__169; f_SplitGenCtx_sgcAllDefs = dtb__170; f_SplitGenCtx_sgcDefOwnerT = dtb__171; f_SplitGenCtx_sgcDataOwnerT = dtb__172; f_SplitGenCtx_sgcDefUnitT = dtb__173; f_SplitGenCtx_sgcDataUnitT = dtb__174; f_SplitGenCtx_sgcOrdered = dtb__175; f_SplitGenCtx_sgcDefBuckets = dtb__176; f_SplitGenCtx_sgcDataBuckets = dtb__177; f_SplitGenCtx_sgcNormPath = dtb__178; f_SplitGenCtx_sgcEffArity = dtb__179 } -> dtb__172
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__180; f_SplitGenCtx_sgcAllDefs = dtb__181; f_SplitGenCtx_sgcDefOwnerT = dtb__182; f_SplitGenCtx_sgcDataOwnerT = dtb__183; f_SplitGenCtx_sgcDefUnitT = dtb__184; f_SplitGenCtx_sgcDataUnitT = dtb__185; f_SplitGenCtx_sgcOrdered = dtb__186; f_SplitGenCtx_sgcDefBuckets = dtb__187; f_SplitGenCtx_sgcDataBuckets = dtb__188; f_SplitGenCtx_sgcNormPath = dtb__189; f_SplitGenCtx_sgcEffArity = dtb__190 } -> dtb__184
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__191; f_SplitGenCtx_sgcAllDefs = dtb__192; f_SplitGenCtx_sgcDefOwnerT = dtb__193; f_SplitGenCtx_sgcDataOwnerT = dtb__194; f_SplitGenCtx_sgcDefUnitT = dtb__195; f_SplitGenCtx_sgcDataUnitT = dtb__196; f_SplitGenCtx_sgcOrdered = dtb__197; f_SplitGenCtx_sgcDefBuckets = dtb__198; f_SplitGenCtx_sgcDataBuckets = dtb__199; f_SplitGenCtx_sgcNormPath = dtb__200; f_SplitGenCtx_sgcEffArity = dtb__201 } -> dtb__196
  | _ -> failwith "DT: impossible branch"
))

# 228 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcOrdered = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__202; f_SplitGenCtx_sgcAllDefs = dtb__203; f_SplitGenCtx_sgcDefOwnerT = dtb__204; f_SplitGenCtx_sgcDataOwnerT = dtb__205; f_SplitGenCtx_sgcDefUnitT = dtb__206; f_SplitGenCtx_sgcDataUnitT = dtb__207; f_SplitGenCtx_sgcOrdered = dtb__208; f_SplitGenCtx_sgcDefBuckets = dtb__209; f_SplitGenCtx_sgcDataBuckets = dtb__210; f_SplitGenCtx_sgcNormPath = dtb__211; f_SplitGenCtx_sgcEffArity = dtb__212 } -> dtb__208
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__213; f_SplitGenCtx_sgcAllDefs = dtb__214; f_SplitGenCtx_sgcDefOwnerT = dtb__215; f_SplitGenCtx_sgcDataOwnerT = dtb__216; f_SplitGenCtx_sgcDefUnitT = dtb__217; f_SplitGenCtx_sgcDataUnitT = dtb__218; f_SplitGenCtx_sgcOrdered = dtb__219; f_SplitGenCtx_sgcDefBuckets = dtb__220; f_SplitGenCtx_sgcDataBuckets = dtb__221; f_SplitGenCtx_sgcNormPath = dtb__222; f_SplitGenCtx_sgcEffArity = dtb__223 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__224; f_SplitGenCtx_sgcAllDefs = dtb__225; f_SplitGenCtx_sgcDefOwnerT = dtb__226; f_SplitGenCtx_sgcDataOwnerT = dtb__227; f_SplitGenCtx_sgcDefUnitT = dtb__228; f_SplitGenCtx_sgcDataUnitT = dtb__229; f_SplitGenCtx_sgcOrdered = dtb__230; f_SplitGenCtx_sgcDefBuckets = dtb__231; f_SplitGenCtx_sgcDataBuckets = dtb__232; f_SplitGenCtx_sgcNormPath = dtb__233; f_SplitGenCtx_sgcEffArity = dtb__234 } -> dtb__232
  | _ -> failwith "DT: impossible branch"
))

# 233 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcNormPath = (fun p -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__235; f_SplitGenCtx_sgcAllDefs = dtb__236; f_SplitGenCtx_sgcDefOwnerT = dtb__237; f_SplitGenCtx_sgcDataOwnerT = dtb__238; f_SplitGenCtx_sgcDefUnitT = dtb__239; f_SplitGenCtx_sgcDataUnitT = dtb__240; f_SplitGenCtx_sgcOrdered = dtb__241; f_SplitGenCtx_sgcDefBuckets = dtb__242; f_SplitGenCtx_sgcDataBuckets = dtb__243; f_SplitGenCtx_sgcNormPath = dtb__244; f_SplitGenCtx_sgcEffArity = dtb__245 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEffArity = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__246; f_SplitGenCtx_sgcAllDefs = dtb__247; f_SplitGenCtx_sgcDefOwnerT = dtb__248; f_SplitGenCtx_sgcDataOwnerT = dtb__249; f_SplitGenCtx_sgcDefUnitT = dtb__250; f_SplitGenCtx_sgcDataUnitT = dtb__251; f_SplitGenCtx_sgcOrdered = dtb__252; f_SplitGenCtx_sgcDefBuckets = dtb__253; f_SplitGenCtx_sgcDataBuckets = dtb__254; f_SplitGenCtx_sgcNormPath = dtb__255; f_SplitGenCtx_sgcEffArity = dtb__256 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))
