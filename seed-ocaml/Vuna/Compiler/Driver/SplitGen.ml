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

# 65 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitOfLocName = (fun (name : string) -> (let p = (Driver_dOwner.v_modulePrefixOfName name) in (if (p = "") then (v_splitUnitOfModule Driver_dOwner.v_entryOwner) else (v_splitUnitOfModule p))))

# 73 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mainInitPrologue = "open Vuna_runtime\nlet () = dt_record_backtrace true\n"

# 81 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_ownerTblOf = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 90 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_defBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : (string, Elab_dTypes.t_DtDef B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDefName dtb__0)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> dtb__2
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_defBucketsGo mc0) dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) (B_dData_dList.C_List__x58__x58_ (dtb__0, bucket))) mc2))))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (((v_defBucketsGo ownerT) (B_dData_dList.v_reverse defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 107 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_dataBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc2 : (string, Elab_dTypes.t_DtData B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDataName dtb__4)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_dataBucketsGo mc0) dtb__5) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) owner) (B_dData_dList.C_List__x58__x58_ (dtb__4, bucket))) mc2))))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 104 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dataBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (((v_dataBucketsGo ownerT) (B_dData_dList.v_reverse datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 131 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_knownUnit = (fun (units : string B_dData_dList.t_List) (u : string) -> ((B_dData_dList.v_memName u) units))

# 134 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDepsKnown = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (B_dData_dBool.v_not ((v_knownUnit mc0) dtb__8)) then (Base_dDiag.v_icInternal (String.concat "" [mc1; " references unknown unit `"; dtb__8; "`"])) else (if (B_dData_dBool.v_not ((v_knownUnit mc0) mc1)) then (Base_dDiag.v_icInternal (String.concat "" ["split unit `"; mc1; "` is not in the module order"])) else (((v_checkDepsKnown mc0) mc1) dtb__9)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_depsInOrder = (fun (ordered : string B_dData_dList.t_List) (self : string) (deps : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (fun (u : string) -> (if (B_dData_dBool.v_not (u = self)) then ((B_dData_dList.v_memName u) deps) else false))) ordered))

# 148 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitDepsOf = (fun (ordered : string B_dData_dList.t_List) (self : string) (deps : string B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_checkDepsKnown ordered) self) deps)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ((((v_depsInOrder ordered) self) deps))))))

# 158 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_uniqueSplitNames = (fun (mc0 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { Driver_dSplit.f_SplitFile_splitName = dtb__12; Driver_dSplit.f_SplitFile_splitPath = dtb__13; Driver_dSplit.f_SplitFile_splitText = dtb__14; Driver_dSplit.f_SplitFile_splitDeps = dtb__15 } -> (if ((B_dData_dList.v_memName dtb__12) mc1) then false else ((v_uniqueSplitNames dtb__11) (B_dData_dList.C_List__x58__x58_ (dtb__12, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitNames = (fun (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (if ((v_uniqueSplitNames files) B_dData_dList.C_List_Nil) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal "split unit name collides with another module (codegen unit naming)")))

# 173 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitAcyclic = (fun (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (if (Driver_dSplit.v_splitGraphAcyclic files) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal "split dependency graph has a cycle (unit order is not a DAG)")))

# 186 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityTblOf = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__16, dtb__17) -> (let tail = ((v_effArityTblOf mc0) dtb__17) in (match ((Lowering_dEnv.v_lwGlobalTyOf (Elab_dTypes.v_dtDefName dtb__16)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (match (Lowering_dTy.v_effArityOfTy dtb__18) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDefName dtb__16)) dtb__19) tail)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 198 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityOfDefList = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((Elab_dTypes.v_dtDefName dtb__20) = mc1) then (Lowering_dTy.v_effArityOfTy (Elab_dTypes.v_dtDefType dtb__20)) else ((v_effArityOfDefList dtb__21) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 204 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_effPredFor = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (B_dData_dMaybe.C_Maybe_Just (dtb__22))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityOfDefList defs) n)
  | _ -> failwith "DT: impossible branch"
))

# 211 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_directPairOf = (fun (effTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (p : (string, string) B_dData_dPair.t_Pair) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (B_dData_dPair.v_firstOf p)) effTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> (if (dtb__23 > 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dPair.v_firstOf p) ^ "__direct"); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 234 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defsOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) u) (ctx).f_SplitGenCtx_sgcDefBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> dtb__24
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 240 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_datasOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) u) (ctx).f_SplitGenCtx_sgcDataBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> dtb__25
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mapToUnit = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (q : (string, string) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf (Obj.magic q)); B_dData_dPair.f_Pair_second = (v_splitUnitOfModule (B_dData_dPair.v_secondOf (Obj.magic q))) })) pairs))

# 252 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkModuleDeclName = (fun (knownModules : string B_dData_dList.t_List) (mname : string) (name : string) -> (if (Base_dSource.v_containsDot name) then (if ((B_dData_dList.v_memName (Driver_dOwner.v_modulePrefixOfName name)) knownModules) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["module "; mname; " declares `"; name; "` whose module prefix `"; (Driver_dOwner.v_modulePrefixOfName name); "` is not a known module (codegen requires Loader-resolved decls)"]))) else (Base_dDiag.v_icInternal (String.concat "" ["module "; mname; " has an unresolved declaration name `"; name; "` (codegen requires Loader-resolved decls)"]))))

# 264 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDeclNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> ((Base_dCommon.v_bind (((v_checkModuleDeclName mc0) mc1) dtb__26)) (fun (_u : int) -> (((v_checkModuleDeclNames mc0) mc1) dtb__27)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDecls = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__28, dtb__29) -> ((Base_dCommon.v_bind (((v_checkModuleDeclNames mc0) (Driver_dOwner.v_unitOwnerName dtb__28)) (Driver_dOwner.v_unitOwnerDeclNames dtb__28))) (fun (_u : int) -> ((v_checkModuleDecls mc0) dtb__29)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 282 "Vuna/Compiler/Driver/SplitGen.vuna"
let[@tail_mod_cons] rec v_entryDeclIdentities = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__30, dtb__31) -> (match dtb__30 with
  | Frontend_dAst.C_Decl_DSig (dtb__32, dtb__33, dtb__34, dtb__35) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = dtb__32 }, (v_entryDeclIdentities dtb__31)))
  | Frontend_dAst.C_Decl_DExtern (dtb__36, dtb__37, dtb__38, dtb__39) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = dtb__36 }, (v_entryDeclIdentities dtb__31)))
  | Frontend_dAst.C_Decl_DData (dtb__40, dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48, dtb__49) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__40 }, (v_entryDeclIdentities dtb__31)))
  | Frontend_dAst.C_Decl_DRecord (dtb__50, dtb__51, dtb__52, dtb__53, dtb__54, dtb__55, dtb__56) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__50 }, (v_entryDeclIdentities dtb__31)))
  | Frontend_dAst.C_Decl_DClass (dtb__57, dtb__58, dtb__59, dtb__60, dtb__61) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__57 }, (v_entryDeclIdentities dtb__31)))
  | Frontend_dAst.C_Decl_DFun (dtb__62, dtb__63, dtb__64, dtb__65) -> (v_entryDeclIdentities dtb__31)
  | Frontend_dAst.C_Decl_DAxiom (dtb__66, dtb__67, dtb__68) -> (v_entryDeclIdentities dtb__31)
  | Frontend_dAst.C_Decl_DInstance (dtb__69, dtb__70, dtb__71, dtb__72) -> (v_entryDeclIdentities dtb__31)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryDeclKey = (fun (mc0 : (bool, string) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__73; B_dData_dPair.f_Pair_second = dtb__74 } -> (if dtb__73 then ("type\t" ^ dtb__74) else ("value\t" ^ dtb__74))
  | _ -> failwith "DT: impossible branch"
))

# 305 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDeclName = (fun (seen : string B_dData_dList.t_List) (identity : (bool, string) B_dData_dPair.t_Pair) -> (let name = (B_dData_dPair.v_secondOf identity) in (let key = (v_entryDeclKey identity) in (if (name = "") then (Base_dDiag.v_icInternal "entry declaration has an empty name") else (if (Base_dSource.v_containsDot name) then (if ((Driver_dOwner.v_modulePrefixOfName name) = Driver_dOwner.v_entryOwner) then (if ((B_dData_dList.v_memName key) seen) then (Base_dDiag.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiag.C_Check_OkC (0))) else (Base_dDiag.v_icInternal (String.concat "" ["entry declaration `"; name; "` is neither bare nor under the entry module `"; Driver_dOwner.v_entryOwner; "` (codegen requires Loader-resolved decls)"]))) else (if ((B_dData_dList.v_memName key) seen) then (Base_dDiag.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiag.C_Check_OkC (0))))))))

# 320 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkEntryDeclsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (bool, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> ((Base_dCommon.v_bind ((v_checkEntryDeclName mc0) dtb__75)) (fun (_u : int) -> ((v_checkEntryDeclsGo (B_dData_dList.C_List__x58__x58_ ((v_entryDeclKey dtb__75), mc0))) dtb__76)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 327 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_checkEntryDeclsGo B_dData_dList.C_List_Nil) (v_entryDeclIdentities decls)))

# 332 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDefOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> ((Base_dCommon.v_bind ((Driver_dOwner.v_splitDefOwnerOf mc0) (Elab_dTypes.v_dtDefName dtb__77))) (fun (_u : string) -> ((v_checkDefOwners mc0) dtb__78)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDataOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> ((Base_dCommon.v_bind ((Driver_dOwner.v_splitDataOwnerOf mc0) dtb__79)) (fun (_u : string) -> ((v_checkDataOwners mc0) dtb__80)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 344 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkResolvedModules = (fun (meta : Driver_dOwner.t_SplitMeta) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (runtime : Elab_dTypes.t_DtDef B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_checkModuleDecls (meta).Driver_dOwner.f_SplitMeta_smKnownModules) modules)) (fun (_u : int) -> ((Base_dCommon.v_bind (v_checkEntryDecls entryDecls)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkDefOwners meta) runtime)) (fun (_u : int) -> ((v_checkDataOwners meta) datas))))))))

# 350 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitLocPath = (fun (roots : string B_dData_dList.t_List) (contextDir : string) (path : string) -> (((Base_dSource.v_locationPathUnder roots) contextDir) path))

# 357 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInText = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((B_dData_dString.v_contains mc0) dtb__81) then true else ((v_helperInText mc0) dtb__82))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 361 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInTexts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__83, dtb__84) -> (if ((v_helperInText dtb__83) mc1) then true else ((v_helperInTexts dtb__84) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 367 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dtRuntimeFor = (fun (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (keptTexts : string B_dData_dList.t_List) -> (((((((((Vuna_dTarget_dOcaml_dTerm.v_dtRuntimeWith (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesHost) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesSched then true else entryIsAction)) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesEff then true else entryIsAction)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtStrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtArrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtBufHelperNames) keptTexts)))

# 381 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryIsActionM = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__85) -> (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__85)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_splitModuleFiles = (fun (dtb_u_u186 : t_SplitGenCtx) (dtb_u_u187 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) -> (match dtb_u_u187 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u188, dtb_u_u189) -> (let dtb_u_u190 = (Driver_dOwner.v_unitOwnerName dtb_u_u188) in (let dtb_u_u191 = (v_splitUnitOfModule dtb_u_u190) in (let dtb_u_u192 = ((v_datasOfUnit dtb_u_u186) dtb_u_u190) in (let dtb_u_u193 = ((v_defsOfUnit dtb_u_u186) dtb_u_u190) in (let dtb_u_u194 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u191; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u186).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u186).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u195 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u191) (dtb_u_u186).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u195) dtb_u_u192) dtb_u_u193) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u196) -> (let dtb_u_u198 = (Base_dDiag.C_Check_ErrC (dtb_u_u196)) in (Obj.repr ((fun (dtb_u_u199 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u198))))
  | Base_dDiag.C_Check_OkC (dtb_u_u200) -> (let dtb_u_u201 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u186).f_SplitGenCtx_sgcEffArity) dtb_u_u193)) dtb_u_u200) in (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (dtb_u_u186).f_SplitGenCtx_sgcNormPath) dtb_u_u194) (Lowering_dEnv.v_lwEnvShared dtb_u_u195)) dtb_u_u201) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u202) -> (let dtb_u_u204 = (Base_dDiag.C_Check_ErrC (dtb_u_u202)) in (Obj.repr ((fun (dtb_u_u205 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u204))))
  | Base_dDiag.C_Check_OkC (dtb_u_u206) -> (Obj.repr ((fun (dtb_u_u211 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u214 = (((v_splitModuleFiles_u_udirect dtb_u_u186) dtb_u_u189) dtb_u_u211) in (match dtb_u_u214 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u215) -> (let dtb_u_u217 = (Base_dDiag.C_Check_ErrC (dtb_u_u215)) in dtb_u_u217)
  | Base_dDiag.C_Check_OkC (dtb_u_u219) -> (match (((v_unitDepsOf (dtb_u_u186).f_SplitGenCtx_sgcOrdered) dtb_u_u191) (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u206)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u220) -> (let dtb_u_u222 = (Base_dDiag.C_Check_ErrC (dtb_u_u220)) in dtb_u_u222)
  | Base_dDiag.C_Check_OkC (dtb_u_u224) -> (let dtb_u_u225 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u191 ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule dtb_u_u190); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u206) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u224 } in (let dtb_u_u227 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u225, dtb_u_u219)))) in dtb_u_u227))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u230 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u231 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u230))))
  | _ -> failwith "DT: impossible branch"
))
# 529 "Vuna/Compiler/Driver/SplitGen.vuna"
and v_splitModuleFiles_u_udirect = (fun (mc0 : t_SplitGenCtx) (mc1 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u188, dtb_u_u189) -> (let dtb_u_u190 = (Driver_dOwner.v_unitOwnerName dtb_u_u188) in (let dtb_u_u191 = (v_splitUnitOfModule dtb_u_u190) in (let dtb_u_u192 = ((v_datasOfUnit mc0) dtb_u_u190) in (let dtb_u_u193 = ((v_defsOfUnit mc0) dtb_u_u190) in (let dtb_u_u194 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u191; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (mc0).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (mc0).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u195 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u191) (mc0).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u195) dtb_u_u192) dtb_u_u193) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u196) -> (let dtb_u_u198 = (Base_dDiag.C_Check_ErrC (dtb_u_u196)) in dtb_u_u198)
  | Base_dDiag.C_Check_OkC (dtb_u_u200) -> (let dtb_u_u201 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (mc0).f_SplitGenCtx_sgcEffArity) dtb_u_u193)) dtb_u_u200) in (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (mc0).f_SplitGenCtx_sgcNormPath) dtb_u_u194) (Lowering_dEnv.v_lwEnvShared dtb_u_u195)) dtb_u_u201) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u202) -> (let dtb_u_u204 = (Base_dDiag.C_Check_ErrC (dtb_u_u202)) in dtb_u_u204)
  | Base_dDiag.C_Check_OkC (dtb_u_u206) -> (let dtb_u_u214 = (((v_splitModuleFiles_u_udirect mc0) dtb_u_u189) _u_ueffTok) in (match dtb_u_u214 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u215) -> (let dtb_u_u217 = (Base_dDiag.C_Check_ErrC (dtb_u_u215)) in dtb_u_u217)
  | Base_dDiag.C_Check_OkC (dtb_u_u219) -> (match (((v_unitDepsOf (mc0).f_SplitGenCtx_sgcOrdered) dtb_u_u191) (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u206)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u220) -> (let dtb_u_u222 = (Base_dDiag.C_Check_ErrC (dtb_u_u220)) in dtb_u_u222)
  | Base_dDiag.C_Check_OkC (dtb_u_u224) -> (let dtb_u_u225 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u191 ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule dtb_u_u190); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u206) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u224 } in (let dtb_u_u227 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u225, dtb_u_u219)))) in dtb_u_u227))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u230 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u230)
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile = (fun (dtb_u_u233 : t_SplitGenCtx) (dtb_u_u234 : bool) -> (let dtb_u_u235 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u236 = ((v_defsOfUnit dtb_u_u233) Driver_dOwner.v_entryOwner) in (let dtb_u_u237 = ((v_datasOfUnit dtb_u_u233) Driver_dOwner.v_entryOwner) in (let dtb_u_u238 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u235; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u233).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u233).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u239 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u235) (dtb_u_u233).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u239) dtb_u_u237) dtb_u_u236) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u240) -> (let dtb_u_u242 = (Base_dDiag.C_Check_ErrC (dtb_u_u240)) in (Obj.repr ((fun (dtb_u_u243 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u242))))
  | Base_dDiag.C_Check_OkC (dtb_u_u244) -> (let dtb_u_u245 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u233).f_SplitGenCtx_sgcEffArity) dtb_u_u236)) dtb_u_u244) in (match (Lowering_dEntry.v_lowerEntryOf (dtb_u_u233).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u246) -> (let dtb_u_u248 = (Base_dDiag.C_Check_ErrC (dtb_u_u246)) in (Obj.repr ((fun (dtb_u_u249 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u248))))
  | Base_dDiag.C_Check_OkC (dtb_u_u250) -> (match dtb_u_u250 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain) in (Obj.repr ((fun (dtb_u_u253 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u252))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (dtb_u_u233).f_SplitGenCtx_sgcNormPath) dtb_u_u238) (Lowering_dEnv.v_lwEnvShared dtb_u_u239)) dtb_u_u245) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u255) -> (let dtb_u_u257 = (Base_dDiag.C_Check_ErrC (dtb_u_u255)) in (Obj.repr ((fun (dtb_u_u258 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u257))))
  | Base_dDiag.C_Check_OkC (dtb_u_u259) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (dtb_u_u233).f_SplitGenCtx_sgcNormPath) dtb_u_u238) (Lowering_dEnv.v_lwEnvShared dtb_u_u239))) dtb_u_u254) dtb_u_u234) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u260) -> (let dtb_u_u262 = (Base_dDiag.C_Check_ErrC (dtb_u_u260)) in (Obj.repr ((fun (dtb_u_u263 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u262))))
  | Base_dDiag.C_Check_OkC (dtb_u_u264) -> (match (((v_unitDepsOf (dtb_u_u233).f_SplitGenCtx_sgcOrdered) dtb_u_u235) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u259)) (B_dData_dPair.v_secondOf dtb_u_u264))) (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u265) -> (let dtb_u_u267 = (Base_dDiag.C_Check_ErrC (dtb_u_u265)) in (Obj.repr ((fun (dtb_u_u268 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u267))))
  | Base_dDiag.C_Check_OkC (dtb_u_u269) -> (let dtb_u_u270 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule Driver_dOwner.v_entryOwner); Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u259); (B_dData_dPair.v_firstOf dtb_u_u264)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u269 } in (let dtb_u_u272 = (Base_dDiag.C_Check_OkC (dtb_u_u270)) in (Obj.repr ((fun (dtb_u_u273 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u272)))))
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

# 560 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile_u_udirect = (fun (ctx : t_SplitGenCtx) (printResult : bool) _u_ueffTok -> (let dtb_u_u235 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u236 = ((v_defsOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u237 = ((v_datasOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u238 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u235; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (ctx).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (ctx).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u239 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u235) (ctx).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u239) dtb_u_u237) dtb_u_u236) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u240) -> (let dtb_u_u242 = (Base_dDiag.C_Check_ErrC (dtb_u_u240)) in dtb_u_u242)
  | Base_dDiag.C_Check_OkC (dtb_u_u244) -> (let dtb_u_u245 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (ctx).f_SplitGenCtx_sgcEffArity) dtb_u_u236)) dtb_u_u244) in (match (Lowering_dEntry.v_lowerEntryOf (ctx).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u246) -> (let dtb_u_u248 = (Base_dDiag.C_Check_ErrC (dtb_u_u246)) in dtb_u_u248)
  | Base_dDiag.C_Check_OkC (dtb_u_u250) -> (match dtb_u_u250 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u252 = (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain) in dtb_u_u252)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u254) -> (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u238) (Lowering_dEnv.v_lwEnvShared dtb_u_u239)) dtb_u_u245) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u255) -> (let dtb_u_u257 = (Base_dDiag.C_Check_ErrC (dtb_u_u255)) in dtb_u_u257)
  | Base_dDiag.C_Check_OkC (dtb_u_u259) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u238) (Lowering_dEnv.v_lwEnvShared dtb_u_u239))) dtb_u_u254) printResult) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u260) -> (let dtb_u_u262 = (Base_dDiag.C_Check_ErrC (dtb_u_u260)) in dtb_u_u262)
  | Base_dDiag.C_Check_OkC (dtb_u_u264) -> (match (((v_unitDepsOf (ctx).f_SplitGenCtx_sgcOrdered) dtb_u_u235) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u259)) (B_dData_dPair.v_secondOf dtb_u_u264))) (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u265) -> (let dtb_u_u267 = (Base_dDiag.C_Check_ErrC (dtb_u_u265)) in dtb_u_u267)
  | Base_dDiag.C_Check_OkC (dtb_u_u269) -> (let dtb_u_u270 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitPath = (v_splitPathOfModule Driver_dOwner.v_entryOwner); Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u259); (B_dData_dPair.v_firstOf dtb_u_u264)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u269 } in (let dtb_u_u272 = (Base_dDiag.C_Check_OkC (dtb_u_u270)) in dtb_u_u272))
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

# 470 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners = (fun (dtb_u_u275 : Lowering_dEnv.t_LwEnv) (dtb_u_u276 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u277 : bool) (dtb_u_u278 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u279 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u280 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u281 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u282 : (string) -> string) (dtb_u_u283 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u284 : bool) (dtb_u_u285 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u286 = ((v_effArityTblOf dtb_u_u275) dtb_u_u279) in (let dtb_u_u287 = ((B_dData_dList.v_append dtb_u_u280) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u286)) dtb_u_u280)) in (let dtb_u_u288 = (v_ownerTblOf dtb_u_u287) in (let dtb_u_u289 = (v_ownerTblOf dtb_u_u281) in (let dtb_u_u290 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u287)) in (let dtb_u_u291 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u281)) in (let dtb_u_u292 = ((B_dData_dList.v_append ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u336 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u336)))) dtb_u_u276))) (B_dData_dList.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), B_dData_dList.C_List_Nil))) in (let dtb_u_u293 = { f_SplitGenCtx_sgcEnv = dtb_u_u275; f_SplitGenCtx_sgcAllDefs = dtb_u_u279; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u288; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u289; f_SplitGenCtx_sgcDefUnitT = dtb_u_u290; f_SplitGenCtx_sgcDataUnitT = dtb_u_u291; f_SplitGenCtx_sgcOrdered = dtb_u_u292; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u288) dtb_u_u279); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u289) dtb_u_u278); f_SplitGenCtx_sgcNormPath = dtb_u_u282; f_SplitGenCtx_sgcEffArity = dtb_u_u286 } in (Obj.repr ((fun (dtb_u_u298 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u301 = (((v_splitModuleFiles_u_udirect dtb_u_u293) dtb_u_u276) dtb_u_u298) in (match dtb_u_u301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u302) -> (let dtb_u_u304 = (Base_dDiag.C_Check_ErrC (dtb_u_u302)) in dtb_u_u304)
  | Base_dDiag.C_Check_OkC (dtb_u_u306) -> (let dtb_u_u314 = (((v_splitMainFile_u_udirect dtb_u_u293) dtb_u_u277) dtb_u_u298) in (let dtb_u_u316 = (match dtb_u_u314 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u318) -> (Base_dDiag.C_Check_ErrC (dtb_u_u318))
  | Base_dDiag.C_Check_OkC (dtb_u_u319) -> (let dtb_u_u320 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = B_dData_dList.C_List_Nil } in (let dtb_u_u321 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, B_dData_dList.C_List_Nil)) } in (let dtb_u_u322 = ((Driver_dSplit.v_pruneSplitFiles (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, (B_dData_dList.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u319), B_dData_dList.C_List_Nil))))))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u320, (B_dData_dList.C_List__x58__x58_ (dtb_u_u321, ((B_dData_dList.v_append dtb_u_u306) (B_dData_dList.C_List__x58__x58_ (dtb_u_u319, B_dData_dList.C_List_Nil)))))))) in (let dtb_u_u323 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u322) in (let dtb_u_u324 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u335 : Driver_dSplit.t_SplitFile) -> (B_dData_dBool.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u335) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u335) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit))))) dtb_u_u322)) in (let dtb_u_u325 = (((v_dtRuntimeFor dtb_u_u283) dtb_u_u284) dtb_u_u324) in (let dtb_u_u326 = ((B_dData_dList.v_filter (fun (dtb_u_u334 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (v_unitOfLocName (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u334)))) dtb_u_u323))) dtb_u_u285) in (let dtb_u_u327 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable dtb_u_u282) v_unitOfLocName) dtb_u_u326)) in (let dtb_u_u328 = ((B_dData_dList.v_map (fun (dtb_u_u333 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u333); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u333); Driver_dSplit.f_SplitFile_splitText = dtb_u_u325; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u333) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u333); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u333); Driver_dSplit.f_SplitFile_splitText = dtb_u_u327; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u333) } else dtb_u_u333)))) dtb_u_u322) in (match (v_checkSplitNames dtb_u_u328) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u329) -> (Base_dDiag.C_Check_ErrC (dtb_u_u329))
  | Base_dDiag.C_Check_OkC (dtb_u_u330) -> (match (v_checkSplitAcyclic dtb_u_u328) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u331) -> (Base_dDiag.C_Check_ErrC (dtb_u_u331))
  | Base_dDiag.C_Check_OkC (dtb_u_u332) -> (Base_dDiag.C_Check_OkC (dtb_u_u328))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u316))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 470 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (printResult : bool) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (allDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (defPairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dataPairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u286 = ((v_effArityTblOf env) allDefs) in (let dtb_u_u287 = ((B_dData_dList.v_append defPairs) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u286)) defPairs)) in (let dtb_u_u288 = (v_ownerTblOf dtb_u_u287) in (let dtb_u_u289 = (v_ownerTblOf dataPairs) in (let dtb_u_u290 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u287)) in (let dtb_u_u291 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dataPairs)) in (let dtb_u_u292 = ((B_dData_dList.v_append ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u336 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u336)))) modules))) (B_dData_dList.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), B_dData_dList.C_List_Nil))) in (let dtb_u_u293 = { f_SplitGenCtx_sgcEnv = env; f_SplitGenCtx_sgcAllDefs = allDefs; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u288; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u289; f_SplitGenCtx_sgcDefUnitT = dtb_u_u290; f_SplitGenCtx_sgcDataUnitT = dtb_u_u291; f_SplitGenCtx_sgcOrdered = dtb_u_u292; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u288) allDefs); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u289) allDatas); f_SplitGenCtx_sgcNormPath = normPath; f_SplitGenCtx_sgcEffArity = dtb_u_u286 } in (let dtb_u_u301 = (((v_splitModuleFiles_u_udirect dtb_u_u293) modules) _u_ueffTok) in (match dtb_u_u301 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u302) -> (let dtb_u_u304 = (Base_dDiag.C_Check_ErrC (dtb_u_u302)) in dtb_u_u304)
  | Base_dDiag.C_Check_OkC (dtb_u_u306) -> (let dtb_u_u314 = (((v_splitMainFile_u_udirect dtb_u_u293) printResult) _u_ueffTok) in (let dtb_u_u316 = (match dtb_u_u314 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u318) -> (Base_dDiag.C_Check_ErrC (dtb_u_u318))
  | Base_dDiag.C_Check_OkC (dtb_u_u319) -> (let dtb_u_u320 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = B_dData_dList.C_List_Nil } in (let dtb_u_u321 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitPath = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, B_dData_dList.C_List_Nil)) } in (let dtb_u_u322 = ((Driver_dSplit.v_pruneSplitFiles (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, (B_dData_dList.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u319), B_dData_dList.C_List_Nil))))))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u320, (B_dData_dList.C_List__x58__x58_ (dtb_u_u321, ((B_dData_dList.v_append dtb_u_u306) (B_dData_dList.C_List__x58__x58_ (dtb_u_u319, B_dData_dList.C_List_Nil)))))))) in (let dtb_u_u323 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u322) in (let dtb_u_u324 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u335 : Driver_dSplit.t_SplitFile) -> (B_dData_dBool.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u335) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u335) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit))))) dtb_u_u322)) in (let dtb_u_u325 = (((v_dtRuntimeFor shared) entryIsAction) dtb_u_u324) in (let dtb_u_u326 = ((B_dData_dList.v_filter (fun (dtb_u_u334 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (v_unitOfLocName (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u334)))) dtb_u_u323))) locRows) in (let dtb_u_u327 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable normPath) v_unitOfLocName) dtb_u_u326)) in (let dtb_u_u328 = ((B_dData_dList.v_map (fun (dtb_u_u333 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u333); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u333); Driver_dSplit.f_SplitFile_splitText = dtb_u_u325; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u333) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u333); Driver_dSplit.f_SplitFile_splitPath = (Driver_dSplit.v_splitPath dtb_u_u333); Driver_dSplit.f_SplitFile_splitText = dtb_u_u327; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u333) } else dtb_u_u333)))) dtb_u_u322) in (match (v_checkSplitNames dtb_u_u328) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u329) -> (Base_dDiag.C_Check_ErrC (dtb_u_u329))
  | Base_dDiag.C_Check_OkC (dtb_u_u330) -> (match (v_checkSplitAcyclic dtb_u_u328) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u331) -> (Base_dDiag.C_Check_ErrC (dtb_u_u331))
  | Base_dDiag.C_Check_OkC (dtb_u_u332) -> (Base_dDiag.C_Check_OkC (dtb_u_u328))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u316))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 446 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked = (fun (dtb_u_u338 : Lowering_dEnv.t_LwEnv) (dtb_u_u339 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u340 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u341 : bool) (dtb_u_u342 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u343 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u344 : Driver_dOwner.t_SplitMeta) (dtb_u_u345 : (string) -> string) (dtb_u_u346 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u347 : bool) (dtb_u_u348 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (((((v_checkResolvedModules dtb_u_u344) dtb_u_u339) dtb_u_u340) dtb_u_u342) dtb_u_u343) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u349) -> (let dtb_u_u351 = (Base_dDiag.C_Check_ErrC (dtb_u_u349)) in (Obj.repr ((fun (dtb_u_u352 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u351))))
  | Base_dDiag.C_Check_OkC (dtb_u_u353) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs dtb_u_u344) dtb_u_u342) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u354) -> (let dtb_u_u356 = (Base_dDiag.C_Check_ErrC (dtb_u_u354)) in (Obj.repr ((fun (dtb_u_u357 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u356))))
  | Base_dDiag.C_Check_OkC (dtb_u_u358) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas dtb_u_u344) dtb_u_u343) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u359) -> (let dtb_u_u361 = (Base_dDiag.C_Check_ErrC (dtb_u_u359)) in (Obj.repr ((fun (dtb_u_u362 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u361))))
  | Base_dDiag.C_Check_OkC (dtb_u_u363) -> (((((((((((v_splitWithOwners dtb_u_u338) dtb_u_u339) dtb_u_u341) dtb_u_u343) dtb_u_u342) dtb_u_u358) dtb_u_u363) dtb_u_u345) dtb_u_u346) dtb_u_u347) dtb_u_u348)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 446 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match (((((v_checkResolvedModules meta) modules) entryDecls) runtimeDefs) allDatas) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u349) -> (let dtb_u_u351 = (Base_dDiag.C_Check_ErrC (dtb_u_u349)) in dtb_u_u351)
  | Base_dDiag.C_Check_OkC (dtb_u_u353) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs meta) runtimeDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u354) -> (let dtb_u_u356 = (Base_dDiag.C_Check_ErrC (dtb_u_u354)) in dtb_u_u356)
  | Base_dDiag.C_Check_OkC (dtb_u_u358) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas meta) allDatas) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u359) -> (let dtb_u_u361 = (Base_dDiag.C_Check_ErrC (dtb_u_u359)) in dtb_u_u361)
  | Base_dDiag.C_Check_OkC (dtb_u_u363) -> ((Obj.magic (((((((((((v_splitWithOwners env) modules) printResult) allDatas) runtimeDefs) dtb_u_u358) dtb_u_u363) normPath) shared) entryIsAction) locRows)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles = (fun (dtb_u_u365 : Lowering_dEnv.t_LwEnv) (dtb_u_u366 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u367 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u368 : bool) (dtb_u_u369 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u370 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u371 : Driver_dOwner.t_SplitMeta) (dtb_u_u372 : (string) -> string) (dtb_u_u373 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u374 : bool) (dtb_u_u375 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (Lowering_dProgram.v_checkProgramOf dtb_u_u365) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u376) -> (let dtb_u_u378 = (Base_dDiag.C_Check_ErrC (dtb_u_u376)) in (Obj.repr ((fun (dtb_u_u379 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u378))))
  | Base_dDiag.C_Check_OkC (dtb_u_u380) -> (((((((((((v_splitProgramChecked dtb_u_u365) dtb_u_u366) dtb_u_u367) dtb_u_u368) dtb_u_u369) dtb_u_u370) dtb_u_u371) dtb_u_u372) dtb_u_u373) dtb_u_u374) dtb_u_u375)
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match (Lowering_dProgram.v_checkProgramOf env) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u376) -> (let dtb_u_u378 = (Base_dDiag.C_Check_ErrC (dtb_u_u376)) in dtb_u_u378)
  | Base_dDiag.C_Check_OkC (dtb_u_u380) -> ((Obj.magic (((((((((((v_splitProgramChecked env) modules) entryDecls) printResult) runtimeDefs) allDatas) meta) normPath) shared) entryIsAction) locRows)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram = (fun (dtb_u_u382 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u383 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u384 : Elab_dTypes.t_DtProgram) (dtb_u_u385 : bool) (dtb_u_u386 : string B_dData_dList.t_List) (dtb_u_u387 : string) (dtb_u_u388 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (Lowering_dEnv.v_eraseDefs (Elab_dTypes.v_dtProgDefs dtb_u_u384)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u389) -> (let dtb_u_u391 = (Base_dDiag.C_Check_ErrC (dtb_u_u389)) in (Obj.repr ((fun (dtb_u_u392 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u391))))
  | Base_dDiag.C_Check_OkC (dtb_u_u393) -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u393) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u394) -> (let dtb_u_u396 = (Base_dDiag.C_Check_ErrC (dtb_u_u394)) in (Obj.repr ((fun (dtb_u_u397 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u396))))
  | Base_dDiag.C_Check_OkC (dtb_u_u398) -> (let dtb_u_u399 = (v_entryIsActionM dtb_u_u398) in (let dtb_u_u400 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u401 = (Lowering_dEnv.v_rtDatasOf (Elab_dTypes.v_dtProgDatas dtb_u_u384)) in (let dtb_u_u402 = (Lowering_dProgram.v_partitionRuntimeDefs dtb_u_u393) in (let dtb_u_u403 = (((((Lowering_dEnv.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas dtb_u_u384)) dtb_u_u393) (Elab_dTypes.v_dtProgDefs dtb_u_u384)) (Elab_dTypes.v_dtProgGlobals dtb_u_u384)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u404 = (Lowering_dEnv.v_lwEnvShared dtb_u_u403) in (let dtb_u_u405 = ((Driver_dOwner.v_splitMetaOf dtb_u_u382) dtb_u_u383) in (let dtb_u_u406 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u407 = ((B_dData_dList.v_append (dtb_u_u404).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) dtb_u_u388) in (let dtb_u_u408 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in (((((((((((v_splitProgramFiles dtb_u_u403) dtb_u_u382) dtb_u_u383) dtb_u_u385) dtb_u_u402) dtb_u_u401) dtb_u_u405) ((v_splitLocPath dtb_u_u386) dtb_u_u387)) dtb_u_u404) dtb_u_u399) dtb_u_u407)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 385 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram_u_udirect = (fun (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (roots : string B_dData_dList.t_List) (contextDir : string) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match (Lowering_dEnv.v_eraseDefs (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u389) -> (let dtb_u_u391 = (Base_dDiag.C_Check_ErrC (dtb_u_u389)) in dtb_u_u391)
  | Base_dDiag.C_Check_OkC (dtb_u_u393) -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u393) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u394) -> (let dtb_u_u396 = (Base_dDiag.C_Check_ErrC (dtb_u_u394)) in dtb_u_u396)
  | Base_dDiag.C_Check_OkC (dtb_u_u398) -> (let dtb_u_u399 = (v_entryIsActionM dtb_u_u398) in (let dtb_u_u400 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u401 = (Lowering_dEnv.v_rtDatasOf (Elab_dTypes.v_dtProgDatas prog)) in (let dtb_u_u402 = (Lowering_dProgram.v_partitionRuntimeDefs dtb_u_u393) in (let dtb_u_u403 = (((((Lowering_dEnv.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas prog)) dtb_u_u393) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u404 = (Lowering_dEnv.v_lwEnvShared dtb_u_u403) in (let dtb_u_u405 = ((Driver_dOwner.v_splitMetaOf modules) entryDecls) in (let dtb_u_u406 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u407 = ((B_dData_dList.v_append (dtb_u_u404).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) extraDefLocs) in (let dtb_u_u408 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in ((Obj.magic (((((((((((v_splitProgramFiles dtb_u_u403) modules) entryDecls) printResult) dtb_u_u402) dtb_u_u401) dtb_u_u405) ((v_splitLocPath roots) contextDir)) dtb_u_u404) dtb_u_u399) dtb_u_u407)) _u_ueffTok)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEnv = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__133; f_SplitGenCtx_sgcAllDefs = dtb__134; f_SplitGenCtx_sgcDefOwnerT = dtb__135; f_SplitGenCtx_sgcDataOwnerT = dtb__136; f_SplitGenCtx_sgcDefUnitT = dtb__137; f_SplitGenCtx_sgcDataUnitT = dtb__138; f_SplitGenCtx_sgcOrdered = dtb__139; f_SplitGenCtx_sgcDefBuckets = dtb__140; f_SplitGenCtx_sgcDataBuckets = dtb__141; f_SplitGenCtx_sgcNormPath = dtb__142; f_SplitGenCtx_sgcEffArity = dtb__143 } -> dtb__133
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcAllDefs = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__144; f_SplitGenCtx_sgcAllDefs = dtb__145; f_SplitGenCtx_sgcDefOwnerT = dtb__146; f_SplitGenCtx_sgcDataOwnerT = dtb__147; f_SplitGenCtx_sgcDefUnitT = dtb__148; f_SplitGenCtx_sgcDataUnitT = dtb__149; f_SplitGenCtx_sgcOrdered = dtb__150; f_SplitGenCtx_sgcDefBuckets = dtb__151; f_SplitGenCtx_sgcDataBuckets = dtb__152; f_SplitGenCtx_sgcNormPath = dtb__153; f_SplitGenCtx_sgcEffArity = dtb__154 } -> dtb__145
  | _ -> failwith "DT: impossible branch"
))

# 220 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__155; f_SplitGenCtx_sgcAllDefs = dtb__156; f_SplitGenCtx_sgcDefOwnerT = dtb__157; f_SplitGenCtx_sgcDataOwnerT = dtb__158; f_SplitGenCtx_sgcDefUnitT = dtb__159; f_SplitGenCtx_sgcDataUnitT = dtb__160; f_SplitGenCtx_sgcOrdered = dtb__161; f_SplitGenCtx_sgcDefBuckets = dtb__162; f_SplitGenCtx_sgcDataBuckets = dtb__163; f_SplitGenCtx_sgcNormPath = dtb__164; f_SplitGenCtx_sgcEffArity = dtb__165 } -> dtb__157
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__166; f_SplitGenCtx_sgcAllDefs = dtb__167; f_SplitGenCtx_sgcDefOwnerT = dtb__168; f_SplitGenCtx_sgcDataOwnerT = dtb__169; f_SplitGenCtx_sgcDefUnitT = dtb__170; f_SplitGenCtx_sgcDataUnitT = dtb__171; f_SplitGenCtx_sgcOrdered = dtb__172; f_SplitGenCtx_sgcDefBuckets = dtb__173; f_SplitGenCtx_sgcDataBuckets = dtb__174; f_SplitGenCtx_sgcNormPath = dtb__175; f_SplitGenCtx_sgcEffArity = dtb__176 } -> dtb__169
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__177; f_SplitGenCtx_sgcAllDefs = dtb__178; f_SplitGenCtx_sgcDefOwnerT = dtb__179; f_SplitGenCtx_sgcDataOwnerT = dtb__180; f_SplitGenCtx_sgcDefUnitT = dtb__181; f_SplitGenCtx_sgcDataUnitT = dtb__182; f_SplitGenCtx_sgcOrdered = dtb__183; f_SplitGenCtx_sgcDefBuckets = dtb__184; f_SplitGenCtx_sgcDataBuckets = dtb__185; f_SplitGenCtx_sgcNormPath = dtb__186; f_SplitGenCtx_sgcEffArity = dtb__187 } -> dtb__181
  | _ -> failwith "DT: impossible branch"
))

# 223 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__188; f_SplitGenCtx_sgcAllDefs = dtb__189; f_SplitGenCtx_sgcDefOwnerT = dtb__190; f_SplitGenCtx_sgcDataOwnerT = dtb__191; f_SplitGenCtx_sgcDefUnitT = dtb__192; f_SplitGenCtx_sgcDataUnitT = dtb__193; f_SplitGenCtx_sgcOrdered = dtb__194; f_SplitGenCtx_sgcDefBuckets = dtb__195; f_SplitGenCtx_sgcDataBuckets = dtb__196; f_SplitGenCtx_sgcNormPath = dtb__197; f_SplitGenCtx_sgcEffArity = dtb__198 } -> dtb__193
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcOrdered = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__199; f_SplitGenCtx_sgcAllDefs = dtb__200; f_SplitGenCtx_sgcDefOwnerT = dtb__201; f_SplitGenCtx_sgcDataOwnerT = dtb__202; f_SplitGenCtx_sgcDefUnitT = dtb__203; f_SplitGenCtx_sgcDataUnitT = dtb__204; f_SplitGenCtx_sgcOrdered = dtb__205; f_SplitGenCtx_sgcDefBuckets = dtb__206; f_SplitGenCtx_sgcDataBuckets = dtb__207; f_SplitGenCtx_sgcNormPath = dtb__208; f_SplitGenCtx_sgcEffArity = dtb__209 } -> dtb__205
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__210; f_SplitGenCtx_sgcAllDefs = dtb__211; f_SplitGenCtx_sgcDefOwnerT = dtb__212; f_SplitGenCtx_sgcDataOwnerT = dtb__213; f_SplitGenCtx_sgcDefUnitT = dtb__214; f_SplitGenCtx_sgcDataUnitT = dtb__215; f_SplitGenCtx_sgcOrdered = dtb__216; f_SplitGenCtx_sgcDefBuckets = dtb__217; f_SplitGenCtx_sgcDataBuckets = dtb__218; f_SplitGenCtx_sgcNormPath = dtb__219; f_SplitGenCtx_sgcEffArity = dtb__220 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 227 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__221; f_SplitGenCtx_sgcAllDefs = dtb__222; f_SplitGenCtx_sgcDefOwnerT = dtb__223; f_SplitGenCtx_sgcDataOwnerT = dtb__224; f_SplitGenCtx_sgcDefUnitT = dtb__225; f_SplitGenCtx_sgcDataUnitT = dtb__226; f_SplitGenCtx_sgcOrdered = dtb__227; f_SplitGenCtx_sgcDefBuckets = dtb__228; f_SplitGenCtx_sgcDataBuckets = dtb__229; f_SplitGenCtx_sgcNormPath = dtb__230; f_SplitGenCtx_sgcEffArity = dtb__231 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcNormPath = (fun p -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__232; f_SplitGenCtx_sgcAllDefs = dtb__233; f_SplitGenCtx_sgcDefOwnerT = dtb__234; f_SplitGenCtx_sgcDataOwnerT = dtb__235; f_SplitGenCtx_sgcDefUnitT = dtb__236; f_SplitGenCtx_sgcDataUnitT = dtb__237; f_SplitGenCtx_sgcOrdered = dtb__238; f_SplitGenCtx_sgcDefBuckets = dtb__239; f_SplitGenCtx_sgcDataBuckets = dtb__240; f_SplitGenCtx_sgcNormPath = dtb__241; f_SplitGenCtx_sgcEffArity = dtb__242 } -> dtb__241
  | _ -> failwith "DT: impossible branch"
))

# 231 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEffArity = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__243; f_SplitGenCtx_sgcAllDefs = dtb__244; f_SplitGenCtx_sgcDefOwnerT = dtb__245; f_SplitGenCtx_sgcDataOwnerT = dtb__246; f_SplitGenCtx_sgcDefUnitT = dtb__247; f_SplitGenCtx_sgcDataUnitT = dtb__248; f_SplitGenCtx_sgcOrdered = dtb__249; f_SplitGenCtx_sgcDefBuckets = dtb__250; f_SplitGenCtx_sgcDataBuckets = dtb__251; f_SplitGenCtx_sgcNormPath = dtb__252; f_SplitGenCtx_sgcEffArity = dtb__253 } -> dtb__253
  | _ -> failwith "DT: impossible branch"
))
