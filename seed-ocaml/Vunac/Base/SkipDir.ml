open Vuna_runtime
type t_SkipDir = C_SkipDir_SKGit | C_SkipDir_SKLocal | C_SkipDir_SKOutput | C_SkipDir_SKVuna | C_SkipDir_SKVunaBuild | C_SkipDir_SKDirenv | C_SkipDir_SKNodeModules | C_SkipDir_SKVscode | C_SkipDir_SKDshPlugins | C_SkipDir_SKScratch | C_SkipDir_SKSeed | C_SkipDir_SKResult | C_SkipDir_SKCorpus
and t_SkipRole = C_SkipRole_SRPackage | C_SkipRole_SRGenerated | C_SkipRole_SRIndex | C_SkipRole_SRClean

# 20 "Vunac/Base/SkipDir.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipDir = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Core.C_List__x58__x58_ (C_SkipDir_SKGit, (Core.C_List__x58__x58_ (C_SkipDir_SKLocal, (Core.C_List__x58__x58_ (C_SkipDir_SKOutput, (Core.C_List__x58__x58_ (C_SkipDir_SKVuna, (Core.C_List__x58__x58_ (C_SkipDir_SKVunaBuild, (Core.C_List__x58__x58_ (C_SkipDir_SKDirenv, (Core.C_List__x58__x58_ (C_SkipDir_SKNodeModules, (Core.C_List__x58__x58_ (C_SkipDir_SKVscode, (Core.C_List__x58__x58_ (C_SkipDir_SKDshPlugins, (Core.C_List__x58__x58_ (C_SkipDir_SKScratch, (Core.C_List__x58__x58_ (C_SkipDir_SKSeed, (Core.C_List__x58__x58_ (C_SkipDir_SKResult, (Core.C_List__x58__x58_ (C_SkipDir_SKCorpus, Core.C_List_Nil))))))))))))))))))))))))))))

# 66 "Vunac/Base/SkipDir.vuna"
let rec v_Eq_ue3b81211eb806eeb_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole = (Core.C_Eq_Eq ((fun sx sy -> (match sx with
  | C_SkipRole_SRPackage -> (match sy with
  | C_SkipRole_SRPackage -> true
  | _ -> false
)
  | C_SkipRole_SRGenerated -> (match sy with
  | C_SkipRole_SRGenerated -> true
  | _ -> false
)
  | C_SkipRole_SRIndex -> (match sy with
  | C_SkipRole_SRIndex -> true
  | _ -> false
)
  | C_SkipRole_SRClean -> (match sy with
  | C_SkipRole_SRClean -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)), (fun sx sy -> (if (((Core.v__x61__x61_ v_Eq_ue3b81211eb806eeb_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole) sx) sy) then false else true))))

# 51 "Vunac/Base/SkipDir.vuna"
let v_skipDirName = (fun (mc0 : t_SkipDir) -> (match mc0 with
  | C_SkipDir_SKCorpus -> "corpus"
  | C_SkipDir_SKResult -> "result"
  | C_SkipDir_SKSeed -> "seed"
  | C_SkipDir_SKScratch -> "_scratch"
  | C_SkipDir_SKDshPlugins -> ".dsh-plugins"
  | C_SkipDir_SKVscode -> ".vscode"
  | C_SkipDir_SKNodeModules -> "node_modules"
  | C_SkipDir_SKDirenv -> ".direnv"
  | C_SkipDir_SKVunaBuild -> ".vuna-build"
  | C_SkipDir_SKVuna -> ".vuna"
  | C_SkipDir_SKOutput -> ".output"
  | C_SkipDir_SKLocal -> ".local"
  | C_SkipDir_SKGit -> ".git"
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vunac/Base/SkipDir.vuna"
let v_skipDirRoles = (fun (mc0 : t_SkipDir) -> (match mc0 with
  | C_SkipDir_SKCorpus -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, Core.C_List_Nil))))
  | C_SkipDir_SKResult -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))))
  | C_SkipDir_SKSeed -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))
  | C_SkipDir_SKScratch -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))))
  | C_SkipDir_SKDshPlugins -> (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))
  | C_SkipDir_SKVscode -> (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))
  | C_SkipDir_SKNodeModules -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))))
  | C_SkipDir_SKDirenv -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))))
  | C_SkipDir_SKVunaBuild -> (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, Core.C_List_Nil))
  | C_SkipDir_SKVuna -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))))
  | C_SkipDir_SKOutput -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, Core.C_List_Nil))))))
  | C_SkipDir_SKLocal -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, Core.C_List_Nil))))))
  | C_SkipDir_SKGit -> (Core.C_List__x58__x58_ (C_SkipRole_SRPackage, (Core.C_List__x58__x58_ (C_SkipRole_SRGenerated, (Core.C_List__x58__x58_ (C_SkipRole_SRIndex, (Core.C_List__x58__x58_ (C_SkipRole_SRClean, Core.C_List_Nil))))))))
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vunac/Base/SkipDir.vuna"
let v_skipsFor = (fun (role : t_SkipRole) -> ((B_dData_dList.v_map v_skipDirName) ((B_dData_dList.v_filter (fun (d : t_SkipDir) -> (((B_dData_dList.v_mem v_Eq_ue3b81211eb806eeb_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole) role) (v_skipDirRoles d)))) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipDir))))

# 103 "Vunac/Base/SkipDir.vuna"
let rec v_skipDirInGo = (fun (mc0 : t_SkipRole) (mc1 : string) (mc2 : t_SkipDir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if (if ((v_skipDirName dtb__0) = mc1) then (((B_dData_dList.v_mem v_Eq_ue3b81211eb806eeb_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipRole) mc0) (v_skipDirRoles dtb__0)) else false) then true else (((v_skipDirInGo mc0) mc1) dtb__1))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 100 "Vunac/Base/SkipDir.vuna"
let v_skipDirIn = (fun (role : t_SkipRole) (name : string) -> (((v_skipDirInGo role) name) (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVunac_x36_46_x36_Base_x36_46_x36_SkipDir_x36_46_x36_SkipDir)))

# 110 "Vunac/Base/SkipDir.vuna"
let v_isResultSibling = (fun (name : string) -> ((B_dData_dString.v_startsWith "result-") name))
