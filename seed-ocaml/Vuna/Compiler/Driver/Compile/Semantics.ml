open Vuna_runtime
# 16 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let v_maybeSemanticText = (fun (mc0 : string B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> dtb__0
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 21 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let v_depSemanticText = (fun (d : Frontend_dManifest.t_Dependency) -> (String.concat "" [(d).Frontend_dManifest.f_Dependency_depAlias; "|"; (Frontend_dManifest.v_depSourceText (d).Frontend_dManifest.f_Dependency_depSource); "|"; (v_maybeSemanticText (d).Frontend_dManifest.f_Dependency_depHash); "|"; (v_maybeSemanticText (d).Frontend_dManifest.f_Dependency_depIdentity)]))

# 25 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let v_manifestSemanticText = (fun (mc0 : Frontend_dPackages_dPkg.t_Package B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1) -> (let man = (dtb__1).Frontend_dPackages_dPkg.f_Package_packageManifest in (let exportsText = (match (man).Frontend_dManifest.f_Manifest_manifestExports with
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> ((B_dData_dString.v_join ",") dtb__2)
  | _ -> failwith "DT: impossible branch"
) in (let preludeText = (if (man).Frontend_dManifest.f_Manifest_manifestImplicitPrelude then "true" else "false") in ((B_dData_dString.v_join "\n") (B_dData_dList.C_List__x58__x58_ (("name:" ^ (v_maybeSemanticText (man).Frontend_dManifest.f_Manifest_manifestName)), (B_dData_dList.C_List__x58__x58_ (("exports:" ^ exportsText), (B_dData_dList.C_List__x58__x58_ (("implicit-prelude:" ^ preludeText), ((B_dData_dList.v_map v_depSemanticText) (man).Frontend_dManifest.f_Manifest_manifestDependencies)))))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> ""
  | _ -> failwith "DT: impossible branch"
))

# 55 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let v_depPackagesOf = (fun (mc0 : Frontend_dPackages_dPkg.t_Package) -> (match mc0 with
  | { Frontend_dPackages_dPkg.f_Package_packageManifest = dtb__3; Frontend_dPackages_dPkg.f_Package_packageDependencies = dtb__4; Frontend_dPackages_dPkg.f_Package_packageAppDependencies = dtb__5; Frontend_dPackages_dPkg.f_Package_packageTestDependencies = dtb__6; Frontend_dPackages_dPkg.f_Package_packageDir = dtb__7 } -> dtb__4
  | _ -> failwith "DT: impossible branch"
))

# 43 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let rec v_collectDepPackages = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Frontend_dPackages_dPkg.t_Package B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__9) -> (if ((B_dData_dList.v_memName (Frontend_dPackages_dPkg.v_packageName dtb__8)) mc0) then ((v_collectDepPackages mc0) dtb__9) else (match ((v_collectDepPackages (B_dData_dList.C_List__x58__x58_ ((Frontend_dPackages_dPkg.v_packageName dtb__8), mc0))) (v_depPackagesOf dtb__8)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__10; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 } -> (match ((v_collectDepPackages dtb__10) dtb__9) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__12; B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append dtb__11) (B_dData_dList.C_List__x58__x58_ (dtb__8, dtb__13))) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = B_dData_dList.C_List_Nil }
  | _ -> failwith "DT: impossible branch"
))

# 58 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let rec v_allNamesIn = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (if ((B_dData_dList.v_memName dtb__14) mc1) then ((v_allNamesIn dtb__15) mc1) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 63 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let v_depPackageList = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (match (ctx).Frontend_dPackages_dPkg.f_PackageContext_contextPackage with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> (B_dData_dTuple_dOps.v_secondOf ((v_collectDepPackages B_dData_dList.C_List_Nil) (dtb__16).Frontend_dPackages_dPkg.f_Package_packageDependencies))
  | _ -> failwith "DT: impossible branch"
))

# 69 "Vuna/Compiler/Driver/Compile/Semantics.vuna"
let v_depPackageCount = (fun (ctx : Frontend_dPackages_dPkg.t_PackageContext) -> (B_dData_dList.v_length (v_depPackageList ctx)))
