open Vuna_runtime
type t_SplitGenCtx = { f_SplitGenCtx_sgcEnv : Lowering_dEnv.t_LwEnv; f_SplitGenCtx_sgcAllDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List; f_SplitGenCtx_sgcDefOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataOwnerT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDefUnitT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataUnitT : (string, string) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcOrdered : string B_dData_dList.t_List; f_SplitGenCtx_sgcDefBuckets : (string, Elab_dTypes.t_DtDef B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcDataBuckets : (string, Elab_dTypes.t_DtData B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap; f_SplitGenCtx_sgcNormPath : (string) -> string; f_SplitGenCtx_sgcEffArity : (string, int) B_dContainer_dHashMap.t_HashMap }

# 43 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_compilerPkgPrefix = "Vuna.Compiler."

# 46 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_basePkgPrefix = "Base."

# 49 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitPathOf = (fun (m : string) -> (if ((B_dData_dString.v_startsWith v_compilerPkgPrefix) m) then (((dtp_substring (String.length v_compilerPkgPrefix)) ((String.length m) - (String.length v_compilerPkgPrefix))) m) else (if ((B_dData_dString.v_startsWith v_basePkgPrefix) m) then ("B." ^ (((dtp_substring (String.length v_basePkgPrefix)) ((String.length m) - (String.length v_basePkgPrefix))) m)) else m)))

# 40 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitUnitOfModule = (fun (modName : string) -> (Vuna_dTarget_dOcaml_dDecl.v_sanitizeName (v_unitPathOf modName)))

# 60 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitOfLocName = (fun (name : string) -> (let p = (Driver_dOwner.v_modulePrefixOfName name) in (if (p = "") then (v_splitUnitOfModule Driver_dOwner.v_entryOwner) else (v_splitUnitOfModule p))))

# 68 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mainInitPrologue = "open Vuna_runtime\nlet () = dt_record_backtrace true\n"

# 76 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_ownerTblOf = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) pairs) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 85 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_defBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc2 : (string, Elab_dTypes.t_DtDef B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (Elab_dTypes.v_dtDefName dtb__0)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__3) -> dtb__3
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> dtb__2
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_defBucketsGo mc0) dtb__1) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) owner) (B_dData_dList.C_List__x58__x58_ (dtb__0, bucket))) mc2))))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (((v_defBucketsGo ownerT) (B_dData_dList.v_reverse defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 102 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_dataBucketsGo = (fun (mc0 : (string, string) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) (mc2 : (string, Elab_dTypes.t_DtData B_dData_dList.t_List) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__4, dtb__5) -> (let owner = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (Elab_dTypes.v_dtDataName dtb__4)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__7) -> dtb__7
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
) in (let bucket = (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) owner) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> dtb__6
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
) in (((v_dataBucketsGo mc0) dtb__5) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) owner) (B_dData_dList.C_List__x58__x58_ (dtb__4, bucket))) mc2))))
  | B_dData_dList.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dataBucketsOf = (fun (ownerT : (string, string) B_dContainer_dHashMap.t_HashMap) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (((v_dataBucketsGo ownerT) (B_dData_dList.v_reverse datas)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)))

# 126 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_knownUnit = (fun (units : string B_dData_dList.t_List) (u : string) -> ((B_dData_dList.v_memName u) units))

# 129 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDepsKnown = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if (B_dData_dBool.v_not ((v_knownUnit mc0) dtb__8)) then (Base_dDiag.v_icInternal (String.concat "" [mc1; " references unknown unit `"; dtb__8; "`"])) else (if (B_dData_dBool.v_not ((v_knownUnit mc0) mc1)) then (Base_dDiag.v_icInternal (String.concat "" ["split unit `"; mc1; "` is not in the module order"])) else (((v_checkDepsKnown mc0) mc1) dtb__9)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 140 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_depsInOrder = (fun (ordered : string B_dData_dList.t_List) (self : string) (deps : string B_dData_dList.t_List) -> ((B_dData_dList.v_filter (fun (u : string) -> (if (B_dData_dBool.v_not (u = self)) then ((B_dData_dList.v_memName u) deps) else false))) ordered))

# 143 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_unitDepsOf = (fun (ordered : string B_dData_dList.t_List) (self : string) (deps : string B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_checkDepsKnown ordered) self) deps)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC ((((v_depsInOrder ordered) self) deps))))))

# 153 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_uniqueSplitNames = (fun (mc0 : Driver_dSplit.t_SplitFile B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__10, dtb__11) -> (match dtb__10 with
  | { Driver_dSplit.f_SplitFile_splitName = dtb__12; Driver_dSplit.f_SplitFile_splitText = dtb__13; Driver_dSplit.f_SplitFile_splitDeps = dtb__14 } -> (if ((B_dData_dList.v_memName dtb__12) mc1) then false else ((v_uniqueSplitNames dtb__11) (B_dData_dList.C_List__x58__x58_ (dtb__12, mc1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitNames = (fun (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (if ((v_uniqueSplitNames files) B_dData_dList.C_List_Nil) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal "split unit name collides with another module (codegen unit naming)")))

# 168 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkSplitAcyclic = (fun (files : Driver_dSplit.t_SplitFile B_dData_dList.t_List) -> (if (Driver_dSplit.v_splitGraphAcyclic files) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal "split dependency graph has a cycle (unit order is not a DAG)")))

# 181 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityTblOf = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__15, dtb__16) -> (let tail = ((v_effArityTblOf mc0) dtb__16) in (match ((Lowering_dEnv.v_lwGlobalTyOf (Elab_dTypes.v_dtDefName dtb__15)) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__17) -> (match (Lowering_dTy.v_effArityOfTy dtb__17) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__18) -> (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (Elab_dTypes.v_dtDefName dtb__15)) dtb__18) tail)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
))

# 193 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_effArityOfDefList = (fun (mc0 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (if ((Elab_dTypes.v_dtDefName dtb__19) = mc1) then (Lowering_dTy.v_effArityOfTy (Elab_dTypes.v_dtDefType dtb__19)) else ((v_effArityOfDefList dtb__20) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_effPredFor = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__21) -> (B_dData_dMaybe.C_Maybe_Just (dtb__21))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_effArityOfDefList defs) n)
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_directPairOf = (fun (effTbl : (string, int) B_dContainer_dHashMap.t_HashMap) (p : (string, string) B_dData_dPair.t_Pair) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (B_dData_dPair.v_firstOf p)) effTbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__22) -> (if (dtb__22 > 0) then (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = ((B_dData_dPair.v_firstOf p) ^ "__direct"); B_dData_dPair.f_Pair_second = (B_dData_dPair.v_secondOf p) }, B_dData_dList.C_List_Nil)) else B_dData_dList.C_List_Nil)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 229 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_defsOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) u) (ctx).f_SplitGenCtx_sgcDefBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> dtb__23
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 235 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_datasOfUnit = (fun (ctx : t_SplitGenCtx) (u : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_ue4b0f10b020a5e82_uString) B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) u) (ctx).f_SplitGenCtx_sgcDataBuckets) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> dtb__24
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_mapToUnit = (fun (pairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (q : (string, string) B_dData_dPair.t_Pair) -> { B_dData_dPair.f_Pair_first = (B_dData_dPair.v_firstOf (Obj.magic q)); B_dData_dPair.f_Pair_second = (v_splitUnitOfModule (B_dData_dPair.v_secondOf (Obj.magic q))) })) pairs))

# 247 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkModuleDeclName = (fun (knownModules : string B_dData_dList.t_List) (mname : string) (name : string) -> (if (Base_dSource.v_containsDot name) then (if ((B_dData_dList.v_memName (Driver_dOwner.v_modulePrefixOfName name)) knownModules) then (Base_dDiag.C_Check_OkC (0)) else (Base_dDiag.v_icInternal (String.concat "" ["module "; mname; " declares `"; name; "` whose module prefix `"; (Driver_dOwner.v_modulePrefixOfName name); "` is not a known module (codegen requires Loader-resolved decls)"]))) else (Base_dDiag.v_icInternal (String.concat "" ["module "; mname; " has an unresolved declaration name `"; name; "` (codegen requires Loader-resolved decls)"]))))

# 259 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDeclNames = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> ((Base_dCommon.v_bind (((v_checkModuleDeclName mc0) mc1) dtb__25)) (fun (_u : int) -> (((v_checkModuleDeclNames mc0) mc1) dtb__26)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkModuleDecls = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__28) -> ((Base_dCommon.v_bind (((v_checkModuleDeclNames mc0) (Driver_dOwner.v_unitOwnerName dtb__27)) (Driver_dOwner.v_unitOwnerDeclNames dtb__27))) (fun (_u : int) -> ((v_checkModuleDecls mc0) dtb__28)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 277 "Vuna/Compiler/Driver/SplitGen.vuna"
let[@tail_mod_cons] rec v_entryDeclIdentities = (fun (mc0 : Frontend_dAst.t_Decl B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__29, dtb__30) -> (match dtb__29 with
  | Frontend_dAst.C_Decl_DSig (dtb__31, dtb__32, dtb__33, dtb__34) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = dtb__31 }, (v_entryDeclIdentities dtb__30)))
  | Frontend_dAst.C_Decl_DExtern (dtb__35, dtb__36, dtb__37, dtb__38) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = false; B_dData_dPair.f_Pair_second = dtb__35 }, (v_entryDeclIdentities dtb__30)))
  | Frontend_dAst.C_Decl_DData (dtb__39, dtb__40, dtb__41, dtb__42, dtb__43, dtb__44, dtb__45, dtb__46, dtb__47, dtb__48) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__39 }, (v_entryDeclIdentities dtb__30)))
  | Frontend_dAst.C_Decl_DRecord (dtb__49, dtb__50, dtb__51, dtb__52, dtb__53, dtb__54, dtb__55) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__49 }, (v_entryDeclIdentities dtb__30)))
  | Frontend_dAst.C_Decl_DTrait (dtb__56, dtb__57, dtb__58, dtb__59, dtb__60) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = true; B_dData_dPair.f_Pair_second = dtb__56 }, (v_entryDeclIdentities dtb__30)))
  | Frontend_dAst.C_Decl_DFun (dtb__61, dtb__62, dtb__63, dtb__64) -> (v_entryDeclIdentities dtb__30)
  | Frontend_dAst.C_Decl_DAxiom (dtb__65, dtb__66, dtb__67) -> (v_entryDeclIdentities dtb__30)
  | Frontend_dAst.C_Decl_DInstance (dtb__68, dtb__69, dtb__70, dtb__71) -> (v_entryDeclIdentities dtb__30)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 294 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryDeclKey = (fun (mc0 : (bool, string) B_dData_dPair.t_Pair) -> (match mc0 with
  | { B_dData_dPair.f_Pair_first = dtb__72; B_dData_dPair.f_Pair_second = dtb__73 } -> (if dtb__72 then ("type\t" ^ dtb__73) else ("value\t" ^ dtb__73))
  | _ -> failwith "DT: impossible branch"
))

# 300 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDeclName = (fun (seen : string B_dData_dList.t_List) (identity : (bool, string) B_dData_dPair.t_Pair) -> (let name = (B_dData_dPair.v_secondOf identity) in (let key = (v_entryDeclKey identity) in (if (name = "") then (Base_dDiag.v_icInternal "entry declaration has an empty name") else (if (Base_dSource.v_containsDot name) then (if ((Driver_dOwner.v_modulePrefixOfName name) = Driver_dOwner.v_entryOwner) then (if ((B_dData_dList.v_memName key) seen) then (Base_dDiag.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiag.C_Check_OkC (0))) else (Base_dDiag.v_icInternal (String.concat "" ["entry declaration `"; name; "` is neither bare nor under the entry module `"; Driver_dOwner.v_entryOwner; "` (codegen requires Loader-resolved decls)"]))) else (if ((B_dData_dList.v_memName key) seen) then (Base_dDiag.v_icInternal (String.concat "" ["duplicate entry declaration `"; name; "`"])) else (Base_dDiag.C_Check_OkC (0))))))))

# 315 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkEntryDeclsGo = (fun (mc0 : string B_dData_dList.t_List) (mc1 : (bool, string) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> ((Base_dCommon.v_bind ((v_checkEntryDeclName mc0) dtb__74)) (fun (_u : int) -> ((v_checkEntryDeclsGo (B_dData_dList.C_List__x58__x58_ ((v_entryDeclKey dtb__74), mc0))) dtb__75)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 322 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkEntryDecls = (fun (decls : Frontend_dAst.t_Decl B_dData_dList.t_List) -> ((v_checkEntryDeclsGo B_dData_dList.C_List_Nil) (v_entryDeclIdentities decls)))

# 327 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDefOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__76, dtb__77) -> ((Base_dCommon.v_bind ((Driver_dOwner.v_splitDefOwnerOf mc0) (Elab_dTypes.v_dtDefName dtb__76))) (fun (_u : string) -> ((v_checkDefOwners mc0) dtb__77)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 334 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_checkDataOwners = (fun (mc0 : Driver_dOwner.t_SplitMeta) (mc1 : Elab_dTypes.t_DtData B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> ((Base_dCommon.v_bind ((Driver_dOwner.v_splitDataOwnerOf mc0) dtb__78)) (fun (_u : string) -> ((v_checkDataOwners mc0) dtb__79)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_checkResolvedModules = (fun (meta : Driver_dOwner.t_SplitMeta) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (runtime : Elab_dTypes.t_DtDef B_dData_dList.t_List) (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_checkModuleDecls (meta).Driver_dOwner.f_SplitMeta_smKnownModules) modules)) (fun (_u : int) -> ((Base_dCommon.v_bind (v_checkEntryDecls entryDecls)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkDefOwners meta) runtime)) (fun (_u : int) -> ((v_checkDataOwners meta) datas))))))))

# 345 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitLocPath = (fun (roots : string B_dData_dList.t_List) (contextDir : string) (path : string) -> (((Base_dSource.v_locationPathUnder roots) contextDir) path))

# 352 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInText = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((B_dData_dString.v_contains mc0) dtb__80) then true else ((v_helperInText mc0) dtb__81))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 356 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_helperInTexts = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__82, dtb__83) -> (if ((v_helperInText dtb__82) mc1) then true else ((v_helperInTexts dtb__83) mc1))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 362 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_dtRuntimeFor = (fun (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (keptTexts : string B_dData_dList.t_List) -> (((((((((Vuna_dTarget_dOcaml_dTerm.v_dtRuntimeWith (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesFloat) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesTrace) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesObs) (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesHost) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesSched then true else entryIsAction)) (if (shared).Vuna_dIr_dModel.f_IrShared_irSharedUsesEff then true else entryIsAction)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtStrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtArrHelperNames) keptTexts)) ((v_helperInTexts Vuna_dTarget_dOcaml_dTerm.v_dtBufHelperNames) keptTexts)))

# 376 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_entryIsActionM = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__84)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 524 "Vuna/Compiler/Driver/SplitGen.vuna"
let rec v_splitModuleFiles = (fun (dtb_u_u184 : t_SplitGenCtx) (dtb_u_u185 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) -> (match dtb_u_u185 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u186, dtb_u_u187) -> (let dtb_u_u188 = (Driver_dOwner.v_unitOwnerName dtb_u_u186) in (let dtb_u_u189 = (v_splitUnitOfModule dtb_u_u188) in (let dtb_u_u190 = ((v_datasOfUnit dtb_u_u184) dtb_u_u188) in (let dtb_u_u191 = ((v_defsOfUnit dtb_u_u184) dtb_u_u188) in (let dtb_u_u192 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u189; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u184).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u184).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u193 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u189) (dtb_u_u184).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u193) dtb_u_u190) dtb_u_u191) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u194) -> (let dtb_u_u196 = (Base_dDiag.C_Check_ErrC (dtb_u_u194)) in (Obj.repr ((fun (dtb_u_u197 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u196))))
  | Base_dDiag.C_Check_OkC (dtb_u_u198) -> (let dtb_u_u199 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u184).f_SplitGenCtx_sgcEffArity) dtb_u_u191)) dtb_u_u198) in (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (dtb_u_u184).f_SplitGenCtx_sgcNormPath) dtb_u_u192) (Lowering_dEnv.v_lwEnvShared dtb_u_u193)) dtb_u_u199) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u200) -> (let dtb_u_u202 = (Base_dDiag.C_Check_ErrC (dtb_u_u200)) in (Obj.repr ((fun (dtb_u_u203 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u202))))
  | Base_dDiag.C_Check_OkC (dtb_u_u204) -> (Obj.repr ((fun (dtb_u_u209 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u212 = (((v_splitModuleFiles_u_udirect dtb_u_u184) dtb_u_u187) dtb_u_u209) in (match dtb_u_u212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u213) -> (let dtb_u_u215 = (Base_dDiag.C_Check_ErrC (dtb_u_u213)) in dtb_u_u215)
  | Base_dDiag.C_Check_OkC (dtb_u_u217) -> (match (((v_unitDepsOf (dtb_u_u184).f_SplitGenCtx_sgcOrdered) dtb_u_u189) (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u204)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u218) -> (let dtb_u_u220 = (Base_dDiag.C_Check_ErrC (dtb_u_u218)) in dtb_u_u220)
  | Base_dDiag.C_Check_OkC (dtb_u_u222) -> (let dtb_u_u223 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u189 ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u204) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u222 } in (let dtb_u_u225 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u223, dtb_u_u217)))) in dtb_u_u225))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u228 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in (Obj.repr ((fun (dtb_u_u229 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u228))))
  | _ -> failwith "DT: impossible branch"
))
# 524 "Vuna/Compiler/Driver/SplitGen.vuna"
and v_splitModuleFiles_u_udirect = (fun (mc0 : t_SplitGenCtx) (mc1 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) _u_ueffTok -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb_u_u186, dtb_u_u187) -> (let dtb_u_u188 = (Driver_dOwner.v_unitOwnerName dtb_u_u186) in (let dtb_u_u189 = (v_splitUnitOfModule dtb_u_u188) in (let dtb_u_u190 = ((v_datasOfUnit mc0) dtb_u_u188) in (let dtb_u_u191 = ((v_defsOfUnit mc0) dtb_u_u188) in (let dtb_u_u192 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u189; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (mc0).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (mc0).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u193 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u189) (mc0).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u193) dtb_u_u190) dtb_u_u191) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u194) -> (let dtb_u_u196 = (Base_dDiag.C_Check_ErrC (dtb_u_u194)) in dtb_u_u196)
  | Base_dDiag.C_Check_OkC (dtb_u_u198) -> (let dtb_u_u199 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (mc0).f_SplitGenCtx_sgcEffArity) dtb_u_u191)) dtb_u_u198) in (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (mc0).f_SplitGenCtx_sgcNormPath) dtb_u_u192) (Lowering_dEnv.v_lwEnvShared dtb_u_u193)) dtb_u_u199) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u200) -> (let dtb_u_u202 = (Base_dDiag.C_Check_ErrC (dtb_u_u200)) in dtb_u_u202)
  | Base_dDiag.C_Check_OkC (dtb_u_u204) -> (let dtb_u_u212 = (((v_splitModuleFiles_u_udirect mc0) dtb_u_u187) _u_ueffTok) in (match dtb_u_u212 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u213) -> (let dtb_u_u215 = (Base_dDiag.C_Check_ErrC (dtb_u_u213)) in dtb_u_u215)
  | Base_dDiag.C_Check_OkC (dtb_u_u217) -> (match (((v_unitDepsOf (mc0).f_SplitGenCtx_sgcOrdered) dtb_u_u189) (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u204)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u218) -> (let dtb_u_u220 = (Base_dDiag.C_Check_ErrC (dtb_u_u218)) in dtb_u_u220)
  | Base_dDiag.C_Check_OkC (dtb_u_u222) -> (let dtb_u_u223 = { Driver_dSplit.f_SplitFile_splitName = (dtb_u_u189 ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ((Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u204) ^ "\n"); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u222 } in (let dtb_u_u225 = (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ (dtb_u_u223, dtb_u_u217)))) in dtb_u_u225))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dList.C_List_Nil -> (let dtb_u_u228 = (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil)) in dtb_u_u228)
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile = (fun (dtb_u_u231 : t_SplitGenCtx) (dtb_u_u232 : bool) -> (let dtb_u_u233 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u234 = ((v_defsOfUnit dtb_u_u231) Driver_dOwner.v_entryOwner) in (let dtb_u_u235 = ((v_datasOfUnit dtb_u_u231) Driver_dOwner.v_entryOwner) in (let dtb_u_u236 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u233; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (dtb_u_u231).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (dtb_u_u231).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u237 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u233) (dtb_u_u231).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u237) dtb_u_u235) dtb_u_u234) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u238) -> (let dtb_u_u240 = (Base_dDiag.C_Check_ErrC (dtb_u_u238)) in (Obj.repr ((fun (dtb_u_u241 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u240))))
  | Base_dDiag.C_Check_OkC (dtb_u_u242) -> (let dtb_u_u243 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (dtb_u_u231).f_SplitGenCtx_sgcEffArity) dtb_u_u234)) dtb_u_u242) in (match (Lowering_dEntry.v_lowerEntryOf (dtb_u_u231).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u244) -> (let dtb_u_u246 = (Base_dDiag.C_Check_ErrC (dtb_u_u244)) in (Obj.repr ((fun (dtb_u_u247 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u246))))
  | Base_dDiag.C_Check_OkC (dtb_u_u248) -> (match dtb_u_u248 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u250 = (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain) in (Obj.repr ((fun (dtb_u_u251 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u250))))
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u252) -> (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (dtb_u_u231).f_SplitGenCtx_sgcNormPath) dtb_u_u236) (Lowering_dEnv.v_lwEnvShared dtb_u_u237)) dtb_u_u243) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u253) -> (let dtb_u_u255 = (Base_dDiag.C_Check_ErrC (dtb_u_u253)) in (Obj.repr ((fun (dtb_u_u256 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u255))))
  | Base_dDiag.C_Check_OkC (dtb_u_u257) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (dtb_u_u231).f_SplitGenCtx_sgcNormPath) dtb_u_u236) (Lowering_dEnv.v_lwEnvShared dtb_u_u237))) dtb_u_u252) dtb_u_u232) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u258) -> (let dtb_u_u260 = (Base_dDiag.C_Check_ErrC (dtb_u_u258)) in (Obj.repr ((fun (dtb_u_u261 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u260))))
  | Base_dDiag.C_Check_OkC (dtb_u_u262) -> (match (((v_unitDepsOf (dtb_u_u231).f_SplitGenCtx_sgcOrdered) dtb_u_u233) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u257)) (B_dData_dPair.v_secondOf dtb_u_u262))) (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiag.C_Check_ErrC (dtb_u_u263)) in (Obj.repr ((fun (dtb_u_u266 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u265))))
  | Base_dDiag.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u257); (B_dData_dPair.v_firstOf dtb_u_u262)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u267 } in (let dtb_u_u270 = (Base_dDiag.C_Check_OkC (dtb_u_u268)) in (Obj.repr ((fun (dtb_u_u271 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u270)))))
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

# 555 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitMainFile_u_udirect = (fun (ctx : t_SplitGenCtx) (printResult : bool) _u_ueffTok -> (let dtb_u_u233 = (v_splitUnitOfModule Driver_dOwner.v_entryOwner) in (let dtb_u_u234 = ((v_defsOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u235 = ((v_datasOfUnit ctx) Driver_dOwner.v_entryOwner) in (let dtb_u_u236 = { Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcUnit = dtb_u_u233; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDefs = (ctx).f_SplitGenCtx_sgcDefUnitT; Vuna_dTarget_dOcaml_dDecl.f_QualCtx_qcDatas = (ctx).f_SplitGenCtx_sgcDataUnitT } in (let dtb_u_u237 = ((Lowering_dEnv.v_lwEnvWithUnit dtb_u_u233) (ctx).f_SplitGenCtx_sgcEnv) in (match (((Lowering_dProgram.v_lowerUnitCheckedFrom dtb_u_u237) dtb_u_u235) dtb_u_u234) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u238) -> (let dtb_u_u240 = (Base_dDiag.C_Check_ErrC (dtb_u_u238)) in dtb_u_u240)
  | Base_dDiag.C_Check_OkC (dtb_u_u242) -> (let dtb_u_u243 = ((Vuna_dIr_dDirect.v_directUnit ((v_effPredFor (ctx).f_SplitGenCtx_sgcEffArity) dtb_u_u234)) dtb_u_u242) in (match (Lowering_dEntry.v_lowerEntryOf (ctx).f_SplitGenCtx_sgcAllDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u244) -> (let dtb_u_u246 = (Base_dDiag.C_Check_ErrC (dtb_u_u244)) in dtb_u_u246)
  | Base_dDiag.C_Check_OkC (dtb_u_u248) -> (match dtb_u_u248 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (let dtb_u_u250 = (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_NoMain) in dtb_u_u250)
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u252) -> (match ((((Vuna_dTarget_dOcaml_dAssembly.v_genUnitPartsWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u236) (Lowering_dEnv.v_lwEnvShared dtb_u_u237)) dtb_u_u243) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u253) -> (let dtb_u_u255 = (Base_dDiag.C_Check_ErrC (dtb_u_u253)) in dtb_u_u255)
  | Base_dDiag.C_Check_OkC (dtb_u_u257) -> (match (((Vuna_dTarget_dOcaml_dTerm.v_genEntryHook (((Vuna_dTarget_dOcaml_dTerm.v_mkGenStWith (ctx).f_SplitGenCtx_sgcNormPath) dtb_u_u236) (Lowering_dEnv.v_lwEnvShared dtb_u_u237))) dtb_u_u252) printResult) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u258) -> (let dtb_u_u260 = (Base_dDiag.C_Check_ErrC (dtb_u_u258)) in dtb_u_u260)
  | Base_dDiag.C_Check_OkC (dtb_u_u262) -> (match (((v_unitDepsOf (ctx).f_SplitGenCtx_sgcOrdered) dtb_u_u233) ((B_dData_dList.v_append ((B_dData_dList.v_append (Vuna_dTarget_dOcaml_dAssembly.v_unitPartsDeps dtb_u_u257)) (B_dData_dPair.v_secondOf dtb_u_u262))) (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil)))) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u263) -> (let dtb_u_u265 = (Base_dDiag.C_Check_ErrC (dtb_u_u263)) in dtb_u_u265)
  | Base_dDiag.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = { Driver_dSplit.f_SplitFile_splitName = "Main.ml"; Driver_dSplit.f_SplitFile_splitText = (String.concat "" [v_mainInitPrologue; (Vuna_dTarget_dOcaml_dAssembly.v_genUnitText dtb_u_u257); (B_dData_dPair.v_firstOf dtb_u_u262)]); Driver_dSplit.f_SplitFile_splitDeps = dtb_u_u267 } in (let dtb_u_u270 = (Base_dDiag.C_Check_OkC (dtb_u_u268)) in dtb_u_u270))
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

# 465 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners = (fun (dtb_u_u273 : Lowering_dEnv.t_LwEnv) (dtb_u_u274 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u275 : bool) (dtb_u_u276 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u277 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u278 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u279 : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dtb_u_u280 : (string) -> string) (dtb_u_u281 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u282 : bool) (dtb_u_u283 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let dtb_u_u284 = ((v_effArityTblOf dtb_u_u273) dtb_u_u277) in (let dtb_u_u285 = ((B_dData_dList.v_append dtb_u_u278) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u284)) dtb_u_u278)) in (let dtb_u_u286 = (v_ownerTblOf dtb_u_u285) in (let dtb_u_u287 = (v_ownerTblOf dtb_u_u279) in (let dtb_u_u288 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u285)) in (let dtb_u_u289 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u279)) in (let dtb_u_u290 = ((B_dData_dList.v_append ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u334 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u334)))) dtb_u_u274))) (B_dData_dList.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), B_dData_dList.C_List_Nil))) in (let dtb_u_u291 = { f_SplitGenCtx_sgcEnv = dtb_u_u273; f_SplitGenCtx_sgcAllDefs = dtb_u_u277; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u286; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u287; f_SplitGenCtx_sgcDefUnitT = dtb_u_u288; f_SplitGenCtx_sgcDataUnitT = dtb_u_u289; f_SplitGenCtx_sgcOrdered = dtb_u_u290; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u286) dtb_u_u277); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u287) dtb_u_u276); f_SplitGenCtx_sgcNormPath = dtb_u_u280; f_SplitGenCtx_sgcEffArity = dtb_u_u284 } in (Obj.repr ((fun (dtb_u_u296 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u299 = (((v_splitModuleFiles_u_udirect dtb_u_u291) dtb_u_u274) dtb_u_u296) in (match dtb_u_u299 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u300) -> (let dtb_u_u302 = (Base_dDiag.C_Check_ErrC (dtb_u_u300)) in dtb_u_u302)
  | Base_dDiag.C_Check_OkC (dtb_u_u304) -> (let dtb_u_u312 = (((v_splitMainFile_u_udirect dtb_u_u291) dtb_u_u275) dtb_u_u296) in (let dtb_u_u314 = (match dtb_u_u312 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u316) -> (Base_dDiag.C_Check_ErrC (dtb_u_u316))
  | Base_dDiag.C_Check_OkC (dtb_u_u317) -> (let dtb_u_u318 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = B_dData_dList.C_List_Nil } in (let dtb_u_u319 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, B_dData_dList.C_List_Nil)) } in (let dtb_u_u320 = ((Driver_dSplit.v_pruneSplitFiles (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, (B_dData_dList.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u317), B_dData_dList.C_List_Nil))))))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u318, (B_dData_dList.C_List__x58__x58_ (dtb_u_u319, ((B_dData_dList.v_append dtb_u_u304) (B_dData_dList.C_List__x58__x58_ (dtb_u_u317, B_dData_dList.C_List_Nil)))))))) in (let dtb_u_u321 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u320) in (let dtb_u_u322 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u333 : Driver_dSplit.t_SplitFile) -> (B_dData_dBool.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit))))) dtb_u_u320)) in (let dtb_u_u323 = (((v_dtRuntimeFor dtb_u_u281) dtb_u_u282) dtb_u_u322) in (let dtb_u_u324 = ((B_dData_dList.v_filter (fun (dtb_u_u332 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (v_unitOfLocName (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u332)))) dtb_u_u321))) dtb_u_u283) in (let dtb_u_u325 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable dtb_u_u280) v_unitOfLocName) dtb_u_u324)) in (let dtb_u_u326 = ((B_dData_dList.v_map (fun (dtb_u_u331 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u331) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u331); Driver_dSplit.f_SplitFile_splitText = dtb_u_u323; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u331) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u331) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u331); Driver_dSplit.f_SplitFile_splitText = dtb_u_u325; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u331) } else dtb_u_u331)))) dtb_u_u320) in (match (v_checkSplitNames dtb_u_u326) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u327) -> (Base_dDiag.C_Check_ErrC (dtb_u_u327))
  | Base_dDiag.C_Check_OkC (dtb_u_u328) -> (match (v_checkSplitAcyclic dtb_u_u326) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u329) -> (Base_dDiag.C_Check_ErrC (dtb_u_u329))
  | Base_dDiag.C_Check_OkC (dtb_u_u330) -> (Base_dDiag.C_Check_OkC (dtb_u_u326))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u314))
  | _ -> failwith "DT: impossible branch"
))))))))))))))

# 465 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitWithOwners_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (printResult : bool) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (allDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (defPairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (dataPairs : (string, string) B_dData_dPair.t_Pair B_dData_dList.t_List) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u284 = ((v_effArityTblOf env) allDefs) in (let dtb_u_u285 = ((B_dData_dList.v_append defPairs) ((B_dData_dList.v_concatMap (v_directPairOf dtb_u_u284)) defPairs)) in (let dtb_u_u286 = (v_ownerTblOf dtb_u_u285) in (let dtb_u_u287 = (v_ownerTblOf dataPairs) in (let dtb_u_u288 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dtb_u_u285)) in (let dtb_u_u289 = (Vuna_dTarget_dOcaml_dDecl.v_unitTblOf (v_mapToUnit dataPairs)) in (let dtb_u_u290 = ((B_dData_dList.v_append ((B_dData_dList.v_append (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, B_dData_dList.C_List_Nil))))) ((B_dData_dList.v_map (fun (dtb_u_u334 : Driver_dOwner.t_UnitOwners) -> (v_splitUnitOfModule (Driver_dOwner.v_unitOwnerName dtb_u_u334)))) modules))) (B_dData_dList.C_List__x58__x58_ ((v_splitUnitOfModule Driver_dOwner.v_entryOwner), B_dData_dList.C_List_Nil))) in (let dtb_u_u291 = { f_SplitGenCtx_sgcEnv = env; f_SplitGenCtx_sgcAllDefs = allDefs; f_SplitGenCtx_sgcDefOwnerT = dtb_u_u286; f_SplitGenCtx_sgcDataOwnerT = dtb_u_u287; f_SplitGenCtx_sgcDefUnitT = dtb_u_u288; f_SplitGenCtx_sgcDataUnitT = dtb_u_u289; f_SplitGenCtx_sgcOrdered = dtb_u_u290; f_SplitGenCtx_sgcDefBuckets = ((v_defBucketsOf dtb_u_u286) allDefs); f_SplitGenCtx_sgcDataBuckets = ((v_dataBucketsOf dtb_u_u287) allDatas); f_SplitGenCtx_sgcNormPath = normPath; f_SplitGenCtx_sgcEffArity = dtb_u_u284 } in (let dtb_u_u299 = (((v_splitModuleFiles_u_udirect dtb_u_u291) modules) _u_ueffTok) in (match dtb_u_u299 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u300) -> (let dtb_u_u302 = (Base_dDiag.C_Check_ErrC (dtb_u_u300)) in dtb_u_u302)
  | Base_dDiag.C_Check_OkC (dtb_u_u304) -> (let dtb_u_u312 = (((v_splitMainFile_u_udirect dtb_u_u291) printResult) _u_ueffTok) in (let dtb_u_u314 = (match dtb_u_u312 with
  | Base_dDiag.C_Check_ErrC (dtb_u_u316) -> (Base_dDiag.C_Check_ErrC (dtb_u_u316))
  | Base_dDiag.C_Check_OkC (dtb_u_u317) -> (let dtb_u_u318 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = B_dData_dList.C_List_Nil } in (let dtb_u_u319 = { Driver_dSplit.f_SplitFile_splitName = (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit ^ ".ml"); Driver_dSplit.f_SplitFile_splitText = ""; Driver_dSplit.f_SplitFile_splitDeps = (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, B_dData_dList.C_List_Nil)) } in (let dtb_u_u320 = ((Driver_dSplit.v_pruneSplitFiles (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit, (B_dData_dList.C_List__x58__x58_ (Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit, (B_dData_dList.C_List__x58__x58_ ((Driver_dSplit.v_splitUnitOfFile dtb_u_u317), B_dData_dList.C_List_Nil))))))) (B_dData_dList.C_List__x58__x58_ (dtb_u_u318, (B_dData_dList.C_List__x58__x58_ (dtb_u_u319, ((B_dData_dList.v_append dtb_u_u304) (B_dData_dList.C_List__x58__x58_ (dtb_u_u317, B_dData_dList.C_List_Nil)))))))) in (let dtb_u_u321 = ((B_dData_dList.v_map Driver_dSplit.v_splitUnitOfFile) dtb_u_u320) in (let dtb_u_u322 = ((B_dData_dList.v_map Driver_dSplit.v_splitText) ((B_dData_dList.v_filter (fun (dtb_u_u333 : Driver_dSplit.t_SplitFile) -> (B_dData_dBool.v_not (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then true else ((Driver_dSplit.v_splitUnitOfFile dtb_u_u333) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit))))) dtb_u_u320)) in (let dtb_u_u323 = (((v_dtRuntimeFor shared) entryIsAction) dtb_u_u322) in (let dtb_u_u324 = ((B_dData_dList.v_filter (fun (dtb_u_u332 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> ((B_dData_dList.v_memName (v_unitOfLocName (B_dData_dPair.v_firstOf (Obj.magic dtb_u_u332)))) dtb_u_u321))) locRows) in (let dtb_u_u325 = (Vuna_dTarget_dOcaml_dTerm.v_dtDefLocsUnit (((Vuna_dTarget_dOcaml_dTerm.v_dtDefLocTable normPath) v_unitOfLocName) dtb_u_u324)) in (let dtb_u_u326 = ((B_dData_dList.v_map (fun (dtb_u_u331 : Driver_dSplit.t_SplitFile) -> (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u331) = Vuna_dTarget_dOcaml_dAssembly.v_runtimeUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u331); Driver_dSplit.f_SplitFile_splitText = dtb_u_u323; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u331) } else (if ((Driver_dSplit.v_splitUnitOfFile dtb_u_u331) = Vuna_dTarget_dOcaml_dAssembly.v_deflocsUnit) then { Driver_dSplit.f_SplitFile_splitName = (Driver_dSplit.v_splitName dtb_u_u331); Driver_dSplit.f_SplitFile_splitText = dtb_u_u325; Driver_dSplit.f_SplitFile_splitDeps = (Driver_dSplit.v_splitDeps dtb_u_u331) } else dtb_u_u331)))) dtb_u_u320) in (match (v_checkSplitNames dtb_u_u326) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u327) -> (Base_dDiag.C_Check_ErrC (dtb_u_u327))
  | Base_dDiag.C_Check_OkC (dtb_u_u328) -> (match (v_checkSplitAcyclic dtb_u_u326) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u329) -> (Base_dDiag.C_Check_ErrC (dtb_u_u329))
  | Base_dDiag.C_Check_OkC (dtb_u_u330) -> (Base_dDiag.C_Check_OkC (dtb_u_u326))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u314))
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 441 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked = (fun (dtb_u_u336 : Lowering_dEnv.t_LwEnv) (dtb_u_u337 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u338 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u339 : bool) (dtb_u_u340 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u341 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u342 : Driver_dOwner.t_SplitMeta) (dtb_u_u343 : (string) -> string) (dtb_u_u344 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u345 : bool) (dtb_u_u346 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (((((v_checkResolvedModules dtb_u_u342) dtb_u_u337) dtb_u_u338) dtb_u_u340) dtb_u_u341) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u347) -> (let dtb_u_u349 = (Base_dDiag.C_Check_ErrC (dtb_u_u347)) in (Obj.repr ((fun (dtb_u_u350 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u349))))
  | Base_dDiag.C_Check_OkC (dtb_u_u351) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs dtb_u_u342) dtb_u_u340) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u352) -> (let dtb_u_u354 = (Base_dDiag.C_Check_ErrC (dtb_u_u352)) in (Obj.repr ((fun (dtb_u_u355 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u354))))
  | Base_dDiag.C_Check_OkC (dtb_u_u356) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas dtb_u_u342) dtb_u_u341) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u357) -> (let dtb_u_u359 = (Base_dDiag.C_Check_ErrC (dtb_u_u357)) in (Obj.repr ((fun (dtb_u_u360 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u359))))
  | Base_dDiag.C_Check_OkC (dtb_u_u361) -> (((((((((((v_splitWithOwners dtb_u_u336) dtb_u_u337) dtb_u_u339) dtb_u_u341) dtb_u_u340) dtb_u_u356) dtb_u_u361) dtb_u_u343) dtb_u_u344) dtb_u_u345) dtb_u_u346)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 441 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramChecked_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match (((((v_checkResolvedModules meta) modules) entryDecls) runtimeDefs) allDatas) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u347) -> (let dtb_u_u349 = (Base_dDiag.C_Check_ErrC (dtb_u_u347)) in dtb_u_u349)
  | Base_dDiag.C_Check_OkC (dtb_u_u351) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDefs meta) runtimeDefs) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u352) -> (let dtb_u_u354 = (Base_dDiag.C_Check_ErrC (dtb_u_u352)) in dtb_u_u354)
  | Base_dDiag.C_Check_OkC (dtb_u_u356) -> (match ((Driver_dOwner.v_nameOwnerPairsOfDatas meta) allDatas) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u357) -> (let dtb_u_u359 = (Base_dDiag.C_Check_ErrC (dtb_u_u357)) in dtb_u_u359)
  | Base_dDiag.C_Check_OkC (dtb_u_u361) -> ((Obj.magic (((((((((((v_splitWithOwners env) modules) printResult) allDatas) runtimeDefs) dtb_u_u356) dtb_u_u361) normPath) shared) entryIsAction) locRows)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles = (fun (dtb_u_u363 : Lowering_dEnv.t_LwEnv) (dtb_u_u364 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u365 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u366 : bool) (dtb_u_u367 : Elab_dTypes.t_DtDef B_dData_dList.t_List) (dtb_u_u368 : Elab_dTypes.t_DtData B_dData_dList.t_List) (dtb_u_u369 : Driver_dOwner.t_SplitMeta) (dtb_u_u370 : (string) -> string) (dtb_u_u371 : Vuna_dIr_dModel.t_IrShared) (dtb_u_u372 : bool) (dtb_u_u373 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (Lowering_dProgram.v_checkProgramOf dtb_u_u363) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u374) -> (let dtb_u_u376 = (Base_dDiag.C_Check_ErrC (dtb_u_u374)) in (Obj.repr ((fun (dtb_u_u377 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u376))))
  | Base_dDiag.C_Check_OkC (dtb_u_u378) -> (((((((((((v_splitProgramChecked dtb_u_u363) dtb_u_u364) dtb_u_u365) dtb_u_u366) dtb_u_u367) dtb_u_u368) dtb_u_u369) dtb_u_u370) dtb_u_u371) dtb_u_u372) dtb_u_u373)
  | _ -> failwith "DT: impossible branch"
))

# 423 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_splitProgramFiles_u_udirect = (fun (env : Lowering_dEnv.t_LwEnv) (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (printResult : bool) (runtimeDefs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (allDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (meta : Driver_dOwner.t_SplitMeta) (normPath : (string) -> string) (shared : Vuna_dIr_dModel.t_IrShared) (entryIsAction : bool) (locRows : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match (Lowering_dProgram.v_checkProgramOf env) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u374) -> (let dtb_u_u376 = (Base_dDiag.C_Check_ErrC (dtb_u_u374)) in dtb_u_u376)
  | Base_dDiag.C_Check_OkC (dtb_u_u378) -> ((Obj.magic (((((((((((v_splitProgramChecked env) modules) entryDecls) printResult) runtimeDefs) allDatas) meta) normPath) shared) entryIsAction) locRows)) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram = (fun (dtb_u_u380 : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (dtb_u_u381 : Frontend_dAst.t_Decl B_dData_dList.t_List) (dtb_u_u382 : Elab_dTypes.t_DtProgram) (dtb_u_u383 : bool) (dtb_u_u384 : string B_dData_dList.t_List) (dtb_u_u385 : string) (dtb_u_u386 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match (Lowering_dEnv.v_eraseDefs (Elab_dTypes.v_dtProgDefs dtb_u_u382)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u387) -> (let dtb_u_u389 = (Base_dDiag.C_Check_ErrC (dtb_u_u387)) in (Obj.repr ((fun (dtb_u_u390 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u389))))
  | Base_dDiag.C_Check_OkC (dtb_u_u391) -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u391) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u392) -> (let dtb_u_u394 = (Base_dDiag.C_Check_ErrC (dtb_u_u392)) in (Obj.repr ((fun (dtb_u_u395 : B_dEffect_dCore.t_EffUnit) -> dtb_u_u394))))
  | Base_dDiag.C_Check_OkC (dtb_u_u396) -> (let dtb_u_u397 = (v_entryIsActionM dtb_u_u396) in (let dtb_u_u398 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u399 = (Lowering_dEnv.v_rtDatasOf (Elab_dTypes.v_dtProgDatas dtb_u_u382)) in (let dtb_u_u400 = (Lowering_dProgram.v_partitionRuntimeDefs dtb_u_u391) in (let dtb_u_u401 = (((((Lowering_dEnv.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas dtb_u_u382)) dtb_u_u391) (Elab_dTypes.v_dtProgDefs dtb_u_u382)) (Elab_dTypes.v_dtProgGlobals dtb_u_u382)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u402 = (Lowering_dEnv.v_lwEnvShared dtb_u_u401) in (let dtb_u_u403 = ((Driver_dOwner.v_splitMetaOf dtb_u_u380) dtb_u_u381) in (let dtb_u_u404 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u405 = ((B_dData_dList.v_append (dtb_u_u402).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) dtb_u_u386) in (let dtb_u_u406 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in (((((((((((v_splitProgramFiles dtb_u_u401) dtb_u_u380) dtb_u_u381) dtb_u_u383) dtb_u_u400) dtb_u_u399) dtb_u_u403) ((v_splitLocPath dtb_u_u384) dtb_u_u385)) dtb_u_u402) dtb_u_u397) dtb_u_u405)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 380 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_generateDtSplitProgram_u_udirect = (fun (modules : Driver_dOwner.t_UnitOwners B_dData_dList.t_List) (entryDecls : Frontend_dAst.t_Decl B_dData_dList.t_List) (prog : Elab_dTypes.t_DtProgram) (printResult : bool) (roots : string B_dData_dList.t_List) (contextDir : string) (extraDefLocs : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) _u_ueffTok -> (match (Lowering_dEnv.v_eraseDefs (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u387) -> (let dtb_u_u389 = (Base_dDiag.C_Check_ErrC (dtb_u_u387)) in dtb_u_u389)
  | Base_dDiag.C_Check_OkC (dtb_u_u391) -> (match (Lowering_dEntry.v_lowerEntryOf dtb_u_u391) with
  | Base_dDiag.C_Check_ErrC (dtb_u_u392) -> (let dtb_u_u394 = (Base_dDiag.C_Check_ErrC (dtb_u_u392)) in dtb_u_u394)
  | Base_dDiag.C_Check_OkC (dtb_u_u396) -> (let dtb_u_u397 = (v_entryIsActionM dtb_u_u396) in (let dtb_u_u398 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitstart") else 0) in (let dtb_u_u399 = (Lowering_dEnv.v_rtDatasOf (Elab_dTypes.v_dtProgDatas prog)) in (let dtb_u_u400 = (Lowering_dProgram.v_partitionRuntimeDefs dtb_u_u391) in (let dtb_u_u401 = (((((Lowering_dEnv.v_mkLwEnvFromErased (Elab_dTypes.v_dtProgDatas prog)) dtb_u_u391) (Elab_dTypes.v_dtProgDefs prog)) (Elab_dTypes.v_dtProgGlobals prog)) (v_splitUnitOfModule Driver_dOwner.v_entryOwner)) in (let dtb_u_u402 = (Lowering_dEnv.v_lwEnvShared dtb_u_u401) in (let dtb_u_u403 = ((Driver_dOwner.v_splitMetaOf modules) entryDecls) in (let dtb_u_u404 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-splitmeta-done") else 0) in (let dtb_u_u405 = ((B_dData_dList.v_append (dtb_u_u402).Vuna_dIr_dModel.f_IrShared_irSharedDefLocs) extraDefLocs) in (let dtb_u_u406 = (if ((dtp_log_on 2) "Vuna.Compiler.Driver.SplitGen") then (((dtp_log_emit 2) "Vuna.Compiler.Driver.SplitGen") "cg-deflocs-done") else 0) in ((Obj.magic (((((((((((v_splitProgramFiles dtb_u_u401) modules) entryDecls) printResult) dtb_u_u400) dtb_u_u399) dtb_u_u403) ((v_splitLocPath roots) contextDir)) dtb_u_u402) dtb_u_u397) dtb_u_u405)) _u_ueffTok)))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 213 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEnv = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__132; f_SplitGenCtx_sgcAllDefs = dtb__133; f_SplitGenCtx_sgcDefOwnerT = dtb__134; f_SplitGenCtx_sgcDataOwnerT = dtb__135; f_SplitGenCtx_sgcDefUnitT = dtb__136; f_SplitGenCtx_sgcDataUnitT = dtb__137; f_SplitGenCtx_sgcOrdered = dtb__138; f_SplitGenCtx_sgcDefBuckets = dtb__139; f_SplitGenCtx_sgcDataBuckets = dtb__140; f_SplitGenCtx_sgcNormPath = dtb__141; f_SplitGenCtx_sgcEffArity = dtb__142 } -> dtb__132
  | _ -> failwith "DT: impossible branch"
))

# 214 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcAllDefs = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__143; f_SplitGenCtx_sgcAllDefs = dtb__144; f_SplitGenCtx_sgcDefOwnerT = dtb__145; f_SplitGenCtx_sgcDataOwnerT = dtb__146; f_SplitGenCtx_sgcDefUnitT = dtb__147; f_SplitGenCtx_sgcDataUnitT = dtb__148; f_SplitGenCtx_sgcOrdered = dtb__149; f_SplitGenCtx_sgcDefBuckets = dtb__150; f_SplitGenCtx_sgcDataBuckets = dtb__151; f_SplitGenCtx_sgcNormPath = dtb__152; f_SplitGenCtx_sgcEffArity = dtb__153 } -> dtb__144
  | _ -> failwith "DT: impossible branch"
))

# 215 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__154; f_SplitGenCtx_sgcAllDefs = dtb__155; f_SplitGenCtx_sgcDefOwnerT = dtb__156; f_SplitGenCtx_sgcDataOwnerT = dtb__157; f_SplitGenCtx_sgcDefUnitT = dtb__158; f_SplitGenCtx_sgcDataUnitT = dtb__159; f_SplitGenCtx_sgcOrdered = dtb__160; f_SplitGenCtx_sgcDefBuckets = dtb__161; f_SplitGenCtx_sgcDataBuckets = dtb__162; f_SplitGenCtx_sgcNormPath = dtb__163; f_SplitGenCtx_sgcEffArity = dtb__164 } -> dtb__156
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataOwnerT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__165; f_SplitGenCtx_sgcAllDefs = dtb__166; f_SplitGenCtx_sgcDefOwnerT = dtb__167; f_SplitGenCtx_sgcDataOwnerT = dtb__168; f_SplitGenCtx_sgcDefUnitT = dtb__169; f_SplitGenCtx_sgcDataUnitT = dtb__170; f_SplitGenCtx_sgcOrdered = dtb__171; f_SplitGenCtx_sgcDefBuckets = dtb__172; f_SplitGenCtx_sgcDataBuckets = dtb__173; f_SplitGenCtx_sgcNormPath = dtb__174; f_SplitGenCtx_sgcEffArity = dtb__175 } -> dtb__168
  | _ -> failwith "DT: impossible branch"
))

# 217 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__176; f_SplitGenCtx_sgcAllDefs = dtb__177; f_SplitGenCtx_sgcDefOwnerT = dtb__178; f_SplitGenCtx_sgcDataOwnerT = dtb__179; f_SplitGenCtx_sgcDefUnitT = dtb__180; f_SplitGenCtx_sgcDataUnitT = dtb__181; f_SplitGenCtx_sgcOrdered = dtb__182; f_SplitGenCtx_sgcDefBuckets = dtb__183; f_SplitGenCtx_sgcDataBuckets = dtb__184; f_SplitGenCtx_sgcNormPath = dtb__185; f_SplitGenCtx_sgcEffArity = dtb__186 } -> dtb__180
  | _ -> failwith "DT: impossible branch"
))

# 218 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataUnitT = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__187; f_SplitGenCtx_sgcAllDefs = dtb__188; f_SplitGenCtx_sgcDefOwnerT = dtb__189; f_SplitGenCtx_sgcDataOwnerT = dtb__190; f_SplitGenCtx_sgcDefUnitT = dtb__191; f_SplitGenCtx_sgcDataUnitT = dtb__192; f_SplitGenCtx_sgcOrdered = dtb__193; f_SplitGenCtx_sgcDefBuckets = dtb__194; f_SplitGenCtx_sgcDataBuckets = dtb__195; f_SplitGenCtx_sgcNormPath = dtb__196; f_SplitGenCtx_sgcEffArity = dtb__197 } -> dtb__192
  | _ -> failwith "DT: impossible branch"
))

# 219 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcOrdered = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__198; f_SplitGenCtx_sgcAllDefs = dtb__199; f_SplitGenCtx_sgcDefOwnerT = dtb__200; f_SplitGenCtx_sgcDataOwnerT = dtb__201; f_SplitGenCtx_sgcDefUnitT = dtb__202; f_SplitGenCtx_sgcDataUnitT = dtb__203; f_SplitGenCtx_sgcOrdered = dtb__204; f_SplitGenCtx_sgcDefBuckets = dtb__205; f_SplitGenCtx_sgcDataBuckets = dtb__206; f_SplitGenCtx_sgcNormPath = dtb__207; f_SplitGenCtx_sgcEffArity = dtb__208 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDefBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__209; f_SplitGenCtx_sgcAllDefs = dtb__210; f_SplitGenCtx_sgcDefOwnerT = dtb__211; f_SplitGenCtx_sgcDataOwnerT = dtb__212; f_SplitGenCtx_sgcDefUnitT = dtb__213; f_SplitGenCtx_sgcDataUnitT = dtb__214; f_SplitGenCtx_sgcOrdered = dtb__215; f_SplitGenCtx_sgcDefBuckets = dtb__216; f_SplitGenCtx_sgcDataBuckets = dtb__217; f_SplitGenCtx_sgcNormPath = dtb__218; f_SplitGenCtx_sgcEffArity = dtb__219 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 222 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcDataBuckets = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__220; f_SplitGenCtx_sgcAllDefs = dtb__221; f_SplitGenCtx_sgcDefOwnerT = dtb__222; f_SplitGenCtx_sgcDataOwnerT = dtb__223; f_SplitGenCtx_sgcDefUnitT = dtb__224; f_SplitGenCtx_sgcDataUnitT = dtb__225; f_SplitGenCtx_sgcOrdered = dtb__226; f_SplitGenCtx_sgcDefBuckets = dtb__227; f_SplitGenCtx_sgcDataBuckets = dtb__228; f_SplitGenCtx_sgcNormPath = dtb__229; f_SplitGenCtx_sgcEffArity = dtb__230 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 224 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcNormPath = (fun p -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__231; f_SplitGenCtx_sgcAllDefs = dtb__232; f_SplitGenCtx_sgcDefOwnerT = dtb__233; f_SplitGenCtx_sgcDataOwnerT = dtb__234; f_SplitGenCtx_sgcDefUnitT = dtb__235; f_SplitGenCtx_sgcDataUnitT = dtb__236; f_SplitGenCtx_sgcOrdered = dtb__237; f_SplitGenCtx_sgcDefBuckets = dtb__238; f_SplitGenCtx_sgcDataBuckets = dtb__239; f_SplitGenCtx_sgcNormPath = dtb__240; f_SplitGenCtx_sgcEffArity = dtb__241 } -> dtb__240
  | _ -> failwith "DT: impossible branch"
))

# 226 "Vuna/Compiler/Driver/SplitGen.vuna"
let v_sgcEffArity = (fun (p : t_SplitGenCtx) -> (match p with
  | { f_SplitGenCtx_sgcEnv = dtb__242; f_SplitGenCtx_sgcAllDefs = dtb__243; f_SplitGenCtx_sgcDefOwnerT = dtb__244; f_SplitGenCtx_sgcDataOwnerT = dtb__245; f_SplitGenCtx_sgcDefUnitT = dtb__246; f_SplitGenCtx_sgcDataUnitT = dtb__247; f_SplitGenCtx_sgcOrdered = dtb__248; f_SplitGenCtx_sgcDefBuckets = dtb__249; f_SplitGenCtx_sgcDataBuckets = dtb__250; f_SplitGenCtx_sgcNormPath = dtb__251; f_SplitGenCtx_sgcEffArity = dtb__252 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))
