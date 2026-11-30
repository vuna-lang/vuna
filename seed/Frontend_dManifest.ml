open Vuna_runtime
type t_DependencySource = C_DependencySource_DepPath of (string) | C_DependencySource_DepGit of (string) * (string) | C_DependencySource_DepUrl of (string)
and t_Dependency = { f_Dependency_depAlias : string; f_Dependency_depSource : t_DependencySource; f_Dependency_depHash : string B_dData_dMaybe.t_Maybe; f_Dependency_depIdentity : string B_dData_dMaybe.t_Maybe }
and t_Layer = { f_Layer_layerName : string; f_Layer_layerUses : string B_dData_dList.t_List; f_Layer_layerLine : int }
and t_Manifest = { f_Manifest_manifestName : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestMembers : string B_dData_dList.t_List; f_Manifest_manifestIsWorkspace : bool; f_Manifest_manifestExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Manifest_manifestImplicitPrelude : bool; f_Manifest_manifestDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestPath : string; f_Manifest_manifestDiagFormat : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagMaxErrors : int B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagLang : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagDenyWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestRegistryIndex : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestLayers : t_Layer B_dData_dList.t_List }
and t_DepAcc = { f_DepAcc_depAccAlias : string; f_DepAcc_depAccPath : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccGit : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccRev : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccUrl : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccHash : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccIdentity : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccTableLine : int }

# 44 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAliasOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__0; f_Dependency_depSource = dtb__1; f_Dependency_depHash = dtb__2; f_Dependency_depIdentity = dtb__3 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__4; f_Dependency_depSource = dtb__5; f_Dependency_depHash = dtb__6; f_Dependency_depIdentity = dtb__7 } -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHashOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__8; f_Dependency_depSource = dtb__9; f_Dependency_depHash = dtb__10; f_Dependency_depIdentity = dtb__11 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentityOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__12; f_Dependency_depSource = dtb__13; f_Dependency_depHash = dtb__14; f_Dependency_depIdentity = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 60 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceText = (fun (mc0 : t_DependencySource) -> (match mc0 with
  | C_DependencySource_DepUrl (dtb__16) -> ("url:" ^ dtb__16)
  | C_DependencySource_DepGit (dtb__17, dtb__18) -> (String.concat "" ["git:"; dtb__17; "@"; dtb__18])
  | C_DependencySource_DepPath (dtb__19) -> ("path:" ^ dtb__19)
  | _ -> failwith "DT: impossible branch"
))

# 102 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_emptyDepAcc = (fun (alias : string) (line : int) -> { f_DepAcc_depAccAlias = alias; f_DepAcc_depAccPath = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccGit = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccRev = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccUrl = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccHash = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccIdentity = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccTableLine = line })

# 106 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDigitChar = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 109 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isUpperAlphaChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 112 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLowerAlphaChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 115 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_atLine = (fun (path : string) (line : int) (msg : string) -> (if (path = "") then (String.concat "" ["line "; (string_of_int line); ": "; msg]) else (String.concat "" [path; ":"; (string_of_int line); ": "; msg])))

# 118 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestErr = (fun (path : string) (msg : string) -> (if (path = "") then msg else (String.concat "" [path; ": "; msg])))

# 121 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sameSection = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) dtb__20) dtb__22) then (((v_sameSection _uctx0) dtb__21) dtb__23) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldLine = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> dtb__24
  | B_dData_dMaybe.C_Maybe_Nothing -> 1
  | _ -> failwith "DT: impossible branch"
))

# 132 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldLoc = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__25) -> (if (path = "") then (String.concat "" ["line "; (string_of_int dtb__25); ": "]) else (String.concat "" [path; ":"; (string_of_int dtb__25); ": "]))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (path = "") then "" else (path ^ ": "))
  | _ -> failwith "DT: impossible branch"
))

# 138 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__26) -> (match dtb__26 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__27) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__27))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 145 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> (match dtb__28 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__29) -> (match (Frontend_dToml.v_arrayStrings dtb__29) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (key))) key)
  | B_dData_dMaybe.C_Maybe_Just (dtb__30) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__30))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 156 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match dtb__31 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__32) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__32))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 163 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (match dtb__33 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__34) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__34))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 170 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_orEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__35) -> dtb__35
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 175 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_preludeEnabled = (fun (mc0 : bool B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> dtb__36
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLayersSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__37, dtb__38) -> (if (dtb__37 = "layers") then (match dtb__38 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> true
  | _ -> false
) else false)
  | _ -> false
))

# 186 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__41, dtb__42) -> (if (mc0 = dtb__41) then true else ((v_layerSeen mc0) dtb__42))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 190 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectLayers = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__43, dtb__44) -> (match dtb__43 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__45; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__46; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__47; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__48 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__45) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (if ((v_layerSeen dtb__46) mc2) then (((v_collectLayers mc0) dtb__44) mc2) else (match dtb__47 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__49) -> (match (Frontend_dToml.v_arrayStrings dtb__49) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__48) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__46))) dtb__46)
  | B_dData_dMaybe.C_Maybe_Just (dtb__50) -> ((Base_dCommon.v_bind (((v_collectLayers mc0) dtb__44) (B_dData_dList.C_List__x58__x58_ (dtb__46, mc2)))) (fun (ls : t_Layer B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_Layer_layerName = dtb__46; f_Layer_layerUses = dtb__50; f_Layer_layerLine = dtb__48 }, ls))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__48) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__46))) dtb__46)
)) else (((v_collectLayers mc0) dtb__44) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 206 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesOf = (fun (mc0 : t_Layer B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__51, dtb__52) -> (if ((dtb__51).f_Layer_layerName = mc1) then (dtb__51).f_Layer_layerUses else ((v_layerUsesOf dtb__52) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 210 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_reachesFrom = (fun (fuel : int) (layers : t_Layer B_dData_dList.t_List) (todo : string B_dContainer_dQueue.t_Queue) (seen : string B_dData_dList.t_List) (target : string) -> (if (fuel <= 0) then false else (let nd_uscrut5 = (B_dContainer_dQueue.v_pop todo) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__53) -> (match dtb__53 with
  | { B_dData_dPair.f_Pair_first = dtb__54; B_dData_dPair.f_Pair_second = dtb__55 } -> (if (dtb__54 = target) then true else (if ((v_layerSeen dtb__54) seen) then (((((v_reachesFrom (fuel - 1)) layers) dtb__55) seen) target) else (((((v_reachesFrom (fuel - 1)) layers) ((B_dContainer_dQueue.v_pushAll ((v_layerUsesOf layers) dtb__54)) dtb__55)) (B_dData_dList.C_List__x58__x58_ (dtb__54, seen))) target)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 224 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesTotal = (fun (mc0 : t_Layer B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__56, dtb__57) -> ((B_dData_dList.v_length (dtb__56).f_Layer_layerUses) + (v_layerUsesTotal dtb__57))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 221 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerVisitBound = (fun (layers : t_Layer B_dData_dList.t_List) -> (((v_layerUsesTotal layers) + (B_dData_dList.v_length layers)) + 1))

# 228 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerHasCycle = (fun (layers : t_Layer B_dData_dList.t_List) (l : t_Layer) -> (((((v_reachesFrom (v_layerVisitBound layers)) layers) (B_dContainer_dQueue.v_fromList ((v_layerUsesOf layers) (l).f_Layer_layerName))) B_dData_dList.C_List_Nil) (l).f_Layer_layerName))

# 256 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_orFalse = (fun (mc0 : bool B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__58) -> dtb__58
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 261 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDepTableSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__59, dtb__60) -> (match dtb__60 with
  | B_dData_dList.C_List__x58__x58_ (dtb__61, dtb__62) -> (match dtb__62 with
  | B_dData_dList.C_List_Nil -> (dtb__59 = "dependencies")
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 267 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLintSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> (if (dtb__63 = "lint") then true else false)
  | _ -> false
))

# 271 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAliasOfSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (match dtb__66 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__68 with
  | B_dData_dList.C_List_Nil -> dtb__67
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 275 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDepSourceKey = (fun (key : string) -> (if (if (if (if (if (key = "path") then true else (key = "git")) then true else (key = "rev")) then true else (key = "url")) then true else (key = "hash")) then true else (key = "identity")))

# 281 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__69; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__70; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__71; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__72 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) B_dData_dList.C_List_Nil) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnexpectedTopLevelKey (dtb__70))) dtb__70) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) then (if (if (dtb__70 = "name") then true else (dtb__70 = "implicit-prelude")) then (Base_dDiag.C_Check_OkC (0)) else (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__70, "package"))) dtb__70) "package")) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil))) then (if (dtb__70 = "members") then (Base_dDiag.C_Check_OkC (0)) else (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__70, "workspace"))) dtb__70) "workspace")) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil))) then (if (dtb__70 = "modules") then (Base_dDiag.C_Check_OkC (0)) else (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__70, "export"))) dtb__70) "export")) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) then (if (if (if (if (if (dtb__70 = "format") then true else (dtb__70 = "warnings")) then true else (dtb__70 = "max-errors")) then true else (dtb__70 = "lang")) then true else (dtb__70 = "deny-warnings")) then (Base_dDiag.C_Check_OkC (0)) else (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__70, "diagnostics"))) dtb__70) "diagnostics")) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (match dtb__71 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__73) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__70))) dtb__70)
) else (if (v_isLayersSection dtb__69) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_LayerKeyMustBeQuoted ((Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__69) (B_dData_dList.C_List__x58__x58_ (dtb__70, B_dData_dList.C_List_Nil))))))) (Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__69) (B_dData_dList.C_List__x58__x58_ (dtb__70, B_dData_dList.C_List_Nil))))) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__69) (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil))) then (if (dtb__70 = "index") then (Base_dDiag.C_Check_OkC (0)) else (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__70, "registry"))) dtb__70) "registry")) else (if (v_isDepTableSection dtb__69) then (if (v_isDepSourceKey dtb__70) then (Base_dDiag.C_Check_OkC (0)) else (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__70, (v_depAliasOfSection dtb__69)))) dtb__70) (v_depAliasOfSection dtb__69))) else (if (v_isLintSection dtb__69) then (Base_dDiag.C_Check_OkC (0)) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__72) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSection ((Base_dSource.v_joinDots dtb__69)))) (Base_dSource.v_joinDots dtb__69)))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__74, dtb__75) -> (match ((v_checkOneEntry mc0) dtb__74) with
  | Base_dDiag.C_Check_ErrC (dtb__76) -> (Base_dDiag.C_Check_ErrC (dtb__76))
  | Base_dDiag.C_Check_OkC (dtb__77) -> ((v_checkEntries mc0) dtb__75)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 308 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (if ((dtb__78).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__79))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (((v_emptyDepAcc alias) line), B_dData_dList.C_List_Nil)))))

# 315 "Vuna/Compiler/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((dtb__80).f_DepAcc_depAccAlias = mc0) then (B_dData_dList.C_List__x58__x58_ ((mc1 dtb__80), dtb__81)) else (B_dData_dList.C_List__x58__x58_ (dtb__80, (((v_mapAcc mc0) mc1) dtb__81))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 320 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 323 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 326 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 329 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 332 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 335 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 338 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__82) -> (Base_dDiag.C_Check_OkC (dtb__82))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) mc3) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (mc1))) mc1)
))

# 343 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (if (key = "path") then (match ((((v_stringValueOf path) key) value) line) with
  | Base_dDiag.C_Check_ErrC (dtb__83) -> (Base_dDiag.C_Check_ErrC (dtb__83))
  | Base_dDiag.C_Check_OkC (dtb__84) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) (v_setAccPath dtb__84)) ensured)))
  | _ -> failwith "DT: impossible branch"
) else (if (key = "git") then (match ((((v_stringValueOf path) key) value) line) with
  | Base_dDiag.C_Check_ErrC (dtb__85) -> (Base_dDiag.C_Check_ErrC (dtb__85))
  | Base_dDiag.C_Check_OkC (dtb__86) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) (v_setAccGit dtb__86)) ensured)))
  | _ -> failwith "DT: impossible branch"
) else (if (key = "rev") then (match ((((v_stringValueOf path) key) value) line) with
  | Base_dDiag.C_Check_ErrC (dtb__87) -> (Base_dDiag.C_Check_ErrC (dtb__87))
  | Base_dDiag.C_Check_OkC (dtb__88) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) (v_setAccRev dtb__88)) ensured)))
  | _ -> failwith "DT: impossible branch"
) else (if (key = "url") then (match ((((v_stringValueOf path) key) value) line) with
  | Base_dDiag.C_Check_ErrC (dtb__89) -> (Base_dDiag.C_Check_ErrC (dtb__89))
  | Base_dDiag.C_Check_OkC (dtb__90) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) (v_setAccUrl dtb__90)) ensured)))
  | _ -> failwith "DT: impossible branch"
) else (if (key = "hash") then (match ((((v_stringValueOf path) key) value) line) with
  | Base_dDiag.C_Check_ErrC (dtb__91) -> (Base_dDiag.C_Check_ErrC (dtb__91))
  | Base_dDiag.C_Check_OkC (dtb__92) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) (v_setAccHash dtb__92)) ensured)))
  | _ -> failwith "DT: impossible branch"
) else (match ((((v_stringValueOf path) key) value) line) with
  | Base_dDiag.C_Check_ErrC (dtb__93) -> (Base_dDiag.C_Check_ErrC (dtb__93))
  | Base_dDiag.C_Check_OkC (dtb__94) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) (v_setAccIdentity dtb__94)) ensured)))
  | _ -> failwith "DT: impossible branch"
))))))))

# 373 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__95, dtb__96) -> (match dtb__95 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__97; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__98; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__99; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__100 } -> (if (v_isDepTableSection dtb__97) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__97)) dtb__98) dtb__99) dtb__100) mc2) with
  | Base_dDiag.C_Check_ErrC (dtb__101) -> (Base_dDiag.C_Check_ErrC (dtb__101))
  | Base_dDiag.C_Check_OkC (dtb__102) -> (((v_collectTables mc0) dtb__96) dtb__102)
  | _ -> failwith "DT: impossible branch"
) else (((v_collectTables mc0) dtb__96) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc2))
  | _ -> failwith "DT: impossible branch"
))

# 384 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__103, dtb__104) -> (match dtb__103 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__105; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__106; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__107; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__108 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__105) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (match dtb__107 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__109) -> (((v_collectStrings mc0) dtb__104) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__106; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__109; B_dData_dPair.f_Pair_second = dtb__108 } }, mc2)))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__108) (Base_dDiagnostics_dPkg.C_PkgErr_DependencyPathNotString (dtb__106))) dtb__106)
) else (((v_collectStrings mc0) dtb__104) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 395 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dSource.v_normalizePath p)))))

# 398 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__110) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__111) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__110); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__113, dtb__114)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__116)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 433 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (match ((v_buildDependency mc0) dtb__117) with
  | Base_dDiag.C_Check_ErrC (dtb__119) -> (Base_dDiag.C_Check_ErrC (dtb__119))
  | Base_dDiag.C_Check_OkC (dtb__120) -> (((v_buildTables mc0) dtb__118) (B_dData_dList.C_List__x58__x58_ (dtb__120, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((v_collectStrings path) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__121) -> (Base_dDiag.C_Check_ErrC (dtb__121))
  | Base_dDiag.C_Check_OkC (dtb__122) -> (match (((v_collectTables path) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__123) -> (Base_dDiag.C_Check_ErrC (dtb__123))
  | Base_dDiag.C_Check_OkC (dtb__124) -> (match (((v_buildTables path) dtb__124) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__125) -> (Base_dDiag.C_Check_ErrC (dtb__125))
  | Base_dDiag.C_Check_OkC (dtb__126) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (p : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> { f_Dependency_depAlias = (B_dData_dPair.v_firstOf (Obj.magic p)); f_Dependency_depSource = (v_pathSource (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf (Obj.magic p)))); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing })) dtb__122)) dtb__126)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 455 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 458 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__127, dtb__128) -> (if (v_isHexChar dtb__127) then (v_allHex dtb__128) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 463 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (B_dData_dList.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (B_dData_dList.dtp_unpack s)) else false)))

# 470 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (if (v_validHashText dtb__129) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_HashMalformed (dtb__129))) dtb__129))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 475 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> (if (v_validHashText dtb__130) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMalformed (dtb__130))) dtb__130))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__131; f_Dependency_depSource = dtb__132; f_Dependency_depHash = dtb__133; f_Dependency_depIdentity = dtb__134 } -> (if (dtb__131 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__134) with
  | Base_dDiag.C_Check_ErrC (dtb__135) -> (Base_dDiag.C_Check_ErrC (dtb__135))
  | Base_dDiag.C_Check_OkC (dtb__136) -> (match dtb__132 with
  | C_DependencySource_DepPath (dtb__137) -> (if (dtb__137 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyPath (dtb__131))) dtb__131) else (((v_checkHashForm mc0) dtb__131) dtb__133))
  | C_DependencySource_DepGit (dtb__138, dtb__139) -> (match dtb__133 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__131))) dtb__131)
  | B_dData_dMaybe.C_Maybe_Just (dtb__140) -> (if (dtb__138 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__131))) dtb__131) else (if (dtb__139 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired (dtb__131))) dtb__131) else (((v_checkHashForm mc0) dtb__131) dtb__133)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__141) -> (match dtb__133 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__131))) dtb__131)
  | B_dData_dMaybe.C_Maybe_Just (dtb__142) -> (if (dtb__141 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__131))) dtb__131) else (((v_checkHashForm mc0) dtb__131) dtb__133))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__143, dtb__144) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__143)) mc1) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DuplicateDependency ((v_depAliasOf dtb__143)))) (v_depAliasOf dtb__143)) else (match ((v_validateDependency mc0) dtb__143) with
  | Base_dDiag.C_Check_ErrC (dtb__145) -> (Base_dDiag.C_Check_ErrC (dtb__145))
  | Base_dDiag.C_Check_OkC (dtb__146) -> (((v_validateDepsSeen mc0) (B_dData_dList.C_List__x58__x58_ ((v_depAliasOf dtb__143), mc1))) dtb__144)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 509 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency B_dData_dList.t_List) -> (((v_validateDepsSeen path) B_dData_dList.C_List_Nil) deps))

# 513 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (if (if (if (if (dtb__147 = "short") then true else (dtb__147 = "human")) then true else (dtb__147 = "json")) then true else (dtb__147 = "sarif")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagFormat (dtb__147))) dtb__147))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (if (dtb__148 >= 1) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagMaxErrors ((string_of_int dtb__148)))) (string_of_int dtb__148)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 532 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__149, dtb__150) -> (dtb__149 = mc1)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 527 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__151, dtb__152) -> (match dtb__151 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__153; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__154; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__155; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__156 } -> (if ((v_startsWithSection dtb__153) mc1) then true else ((v_sectionPresent dtb__152) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 547 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__157, dtb__158) -> (if ((v_sectionPresent mc1) dtb__157) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_PackageSectionInWorkspaceRoot (dtb__157))) dtb__157) else (((v_checkRootSections mc0) mc1) dtb__158))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (B_dData_dBool.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName) else (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) mc3) B_dData_dList.C_List_Nil) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (B_dData_dList.C_List__x58__x58_ ("package", (B_dData_dList.C_List__x58__x58_ ("export", (B_dData_dList.C_List__x58__x58_ ("layers", (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil)))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__159) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 588 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (if (if (v_isLowerAlphaChar dtb__160) then true else (v_isDigitChar dtb__160)) then true else (dtb__160 = 45)) then (v_validPackageChars dtb__161) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (B_dData_dList.dtp_unpack name)))

# 607 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (if (if (if (if (v_isUpperAlphaChar dtb__162) then true else (v_isLowerAlphaChar dtb__162)) then true else (v_isDigitChar dtb__162)) then true else (dtb__162 = 95)) then (v_validModuleTail dtb__163) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (if (v_isUpperAlphaChar dtb__164) then (v_validModuleTail dtb__165) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 600 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (B_dData_dList.dtp_unpack seg)))

# 596 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__166, dtb__167) -> (if (v_validModuleSegment dtb__166) then (v_validModuleSegments dtb__167) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dSource.v_splitOnDot name)))

# 247 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__168, dtb__169) -> (if (v_validModuleName dtb__168) then ((v_validateLayerTargets mc0) dtb__169) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidTarget (dtb__168))) dtb__168))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 237 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer B_dData_dList.t_List) (mc2 : t_Layer B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__170, dtb__171) -> (if (v_validModuleName (dtb__170).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__170).f_Layer_layerUses) with
  | Base_dDiag.C_Check_ErrC (dtb__172) -> (Base_dDiag.C_Check_ErrC (dtb__172))
  | Base_dDiag.C_Check_OkC (dtb__173) -> (if ((v_layerHasCycle mc1) dtb__170) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__170).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerCycle ((dtb__170).f_Layer_layerName))) (dtb__170).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__171))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__170).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidName ((dtb__170).f_Layer_layerName))) (dtb__170).f_Layer_layerName))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 617 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (if (dtb__174 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_EmptyPackageName) else (if (v_validPackageName dtb__174) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc2) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidPackageName (dtb__174))) dtb__174)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiag.C_Check_OkC (0)) else ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 625 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (if (dtb__175 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyMember) else ((v_validateMembers mc0) dtb__176))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 630 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (v_validModuleName dtb__177) then ((v_validateModules mc0) dtb__178) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidExportModule (dtb__177))) dtb__177))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 635 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> ((v_validateModules mc0) dtb__179)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__180; f_Manifest_manifestMembers = dtb__181; f_Manifest_manifestIsWorkspace = dtb__182; f_Manifest_manifestExports = dtb__183; f_Manifest_manifestImplicitPrelude = dtb__184; f_Manifest_manifestDependencies = dtb__185; f_Manifest_manifestPath = dtb__186; f_Manifest_manifestDiagFormat = dtb__187; f_Manifest_manifestDiagWarnings = dtb__188; f_Manifest_manifestDiagMaxErrors = dtb__189; f_Manifest_manifestDiagLang = dtb__190; f_Manifest_manifestDiagDenyWarnings = dtb__191; f_Manifest_manifestRegistryIndex = dtb__192; f_Manifest_manifestLayers = dtb__193 } -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateName dtb__182) dtb__181) dtb__186) dtb__180)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateMembers dtb__186) dtb__181)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateExports dtb__186) dtb__183)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDependencies dtb__186) dtb__185)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_validateLayers dtb__186) dtb__193) dtb__193)) (fun _u -> ((B_dTrait_dApplicative.v_pure Base_dDiag.v_Applicative_u19070277251d295b_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = dtb__180; f_Manifest_manifestMembers = dtb__181; f_Manifest_manifestIsWorkspace = dtb__182; f_Manifest_manifestExports = dtb__183; f_Manifest_manifestImplicitPrelude = dtb__184; f_Manifest_manifestDependencies = dtb__185; f_Manifest_manifestPath = dtb__186; f_Manifest_manifestDiagFormat = dtb__187; f_Manifest_manifestDiagWarnings = dtb__188; f_Manifest_manifestDiagMaxErrors = dtb__189; f_Manifest_manifestDiagLang = dtb__190; f_Manifest_manifestDiagDenyWarnings = dtb__191; f_Manifest_manifestRegistryIndex = dtb__192; f_Manifest_manifestLayers = dtb__193 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 658 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 654 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (if (dtb__194 = 47) then (v_dirResult (B_dData_dList.dtp_pack (B_dData_dList.v_reverse dtb__195))) else (v_dirFromRev dtb__195))
  | B_dData_dList.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 651 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack path))))

# 662 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dSource.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 666 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__196) -> (if (if (dtb__196 = "en") then true else (dtb__196 = "zh")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagLang (dtb__196))) dtb__196))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 555 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_collectLayers path) entries) B_dData_dList.C_List_Nil)) (fun layers -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "name") entries)) (fun name -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "implicit-prelude") entries)) (fun preludeField -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil))) "members") entries)) (fun members -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil))) "modules") entries)) (fun exports -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "format") entries)) (fun diagFmt -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_intField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "lang") entries)) (fun diagLang -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil))) "index") entries)) (fun regIndex -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((B_dTrait_dApplicative.v_pure Base_dDiag.v_Applicative_u19070277251d295b_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestImplicitPrelude = (v_preludeEnabled preludeField); f_Manifest_manifestDependencies = deps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers }))))))))))))))))))))))))))))))))))))

# 578 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCommon.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((v_buildManifest path) entries))))

# 38 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__197; f_Dependency_depSource = dtb__198; f_Dependency_depHash = dtb__199; f_Dependency_depIdentity = dtb__200 } -> dtb__197
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__201; f_Dependency_depSource = dtb__202; f_Dependency_depHash = dtb__203; f_Dependency_depIdentity = dtb__204 } -> dtb__202
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__205; f_Dependency_depSource = dtb__206; f_Dependency_depHash = dtb__207; f_Dependency_depIdentity = dtb__208 } -> dtb__207
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__209; f_Dependency_depSource = dtb__210; f_Dependency_depHash = dtb__211; f_Dependency_depIdentity = dtb__212 } -> dtb__212
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__213; f_Layer_layerUses = dtb__214; f_Layer_layerLine = dtb__215 } -> dtb__213
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__216; f_Layer_layerUses = dtb__217; f_Layer_layerLine = dtb__218 } -> dtb__217
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__219; f_Layer_layerUses = dtb__220; f_Layer_layerLine = dtb__221 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__222; f_Manifest_manifestMembers = dtb__223; f_Manifest_manifestIsWorkspace = dtb__224; f_Manifest_manifestExports = dtb__225; f_Manifest_manifestImplicitPrelude = dtb__226; f_Manifest_manifestDependencies = dtb__227; f_Manifest_manifestPath = dtb__228; f_Manifest_manifestDiagFormat = dtb__229; f_Manifest_manifestDiagWarnings = dtb__230; f_Manifest_manifestDiagMaxErrors = dtb__231; f_Manifest_manifestDiagLang = dtb__232; f_Manifest_manifestDiagDenyWarnings = dtb__233; f_Manifest_manifestRegistryIndex = dtb__234; f_Manifest_manifestLayers = dtb__235 } -> dtb__222
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__236; f_Manifest_manifestMembers = dtb__237; f_Manifest_manifestIsWorkspace = dtb__238; f_Manifest_manifestExports = dtb__239; f_Manifest_manifestImplicitPrelude = dtb__240; f_Manifest_manifestDependencies = dtb__241; f_Manifest_manifestPath = dtb__242; f_Manifest_manifestDiagFormat = dtb__243; f_Manifest_manifestDiagWarnings = dtb__244; f_Manifest_manifestDiagMaxErrors = dtb__245; f_Manifest_manifestDiagLang = dtb__246; f_Manifest_manifestDiagDenyWarnings = dtb__247; f_Manifest_manifestRegistryIndex = dtb__248; f_Manifest_manifestLayers = dtb__249 } -> dtb__237
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__250; f_Manifest_manifestMembers = dtb__251; f_Manifest_manifestIsWorkspace = dtb__252; f_Manifest_manifestExports = dtb__253; f_Manifest_manifestImplicitPrelude = dtb__254; f_Manifest_manifestDependencies = dtb__255; f_Manifest_manifestPath = dtb__256; f_Manifest_manifestDiagFormat = dtb__257; f_Manifest_manifestDiagWarnings = dtb__258; f_Manifest_manifestDiagMaxErrors = dtb__259; f_Manifest_manifestDiagLang = dtb__260; f_Manifest_manifestDiagDenyWarnings = dtb__261; f_Manifest_manifestRegistryIndex = dtb__262; f_Manifest_manifestLayers = dtb__263 } -> dtb__252
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__264; f_Manifest_manifestMembers = dtb__265; f_Manifest_manifestIsWorkspace = dtb__266; f_Manifest_manifestExports = dtb__267; f_Manifest_manifestImplicitPrelude = dtb__268; f_Manifest_manifestDependencies = dtb__269; f_Manifest_manifestPath = dtb__270; f_Manifest_manifestDiagFormat = dtb__271; f_Manifest_manifestDiagWarnings = dtb__272; f_Manifest_manifestDiagMaxErrors = dtb__273; f_Manifest_manifestDiagLang = dtb__274; f_Manifest_manifestDiagDenyWarnings = dtb__275; f_Manifest_manifestRegistryIndex = dtb__276; f_Manifest_manifestLayers = dtb__277 } -> dtb__267
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestImplicitPrelude = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__278; f_Manifest_manifestMembers = dtb__279; f_Manifest_manifestIsWorkspace = dtb__280; f_Manifest_manifestExports = dtb__281; f_Manifest_manifestImplicitPrelude = dtb__282; f_Manifest_manifestDependencies = dtb__283; f_Manifest_manifestPath = dtb__284; f_Manifest_manifestDiagFormat = dtb__285; f_Manifest_manifestDiagWarnings = dtb__286; f_Manifest_manifestDiagMaxErrors = dtb__287; f_Manifest_manifestDiagLang = dtb__288; f_Manifest_manifestDiagDenyWarnings = dtb__289; f_Manifest_manifestRegistryIndex = dtb__290; f_Manifest_manifestLayers = dtb__291 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__292; f_Manifest_manifestMembers = dtb__293; f_Manifest_manifestIsWorkspace = dtb__294; f_Manifest_manifestExports = dtb__295; f_Manifest_manifestImplicitPrelude = dtb__296; f_Manifest_manifestDependencies = dtb__297; f_Manifest_manifestPath = dtb__298; f_Manifest_manifestDiagFormat = dtb__299; f_Manifest_manifestDiagWarnings = dtb__300; f_Manifest_manifestDiagMaxErrors = dtb__301; f_Manifest_manifestDiagLang = dtb__302; f_Manifest_manifestDiagDenyWarnings = dtb__303; f_Manifest_manifestRegistryIndex = dtb__304; f_Manifest_manifestLayers = dtb__305 } -> dtb__297
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__306; f_Manifest_manifestMembers = dtb__307; f_Manifest_manifestIsWorkspace = dtb__308; f_Manifest_manifestExports = dtb__309; f_Manifest_manifestImplicitPrelude = dtb__310; f_Manifest_manifestDependencies = dtb__311; f_Manifest_manifestPath = dtb__312; f_Manifest_manifestDiagFormat = dtb__313; f_Manifest_manifestDiagWarnings = dtb__314; f_Manifest_manifestDiagMaxErrors = dtb__315; f_Manifest_manifestDiagLang = dtb__316; f_Manifest_manifestDiagDenyWarnings = dtb__317; f_Manifest_manifestRegistryIndex = dtb__318; f_Manifest_manifestLayers = dtb__319 } -> dtb__312
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__320; f_Manifest_manifestMembers = dtb__321; f_Manifest_manifestIsWorkspace = dtb__322; f_Manifest_manifestExports = dtb__323; f_Manifest_manifestImplicitPrelude = dtb__324; f_Manifest_manifestDependencies = dtb__325; f_Manifest_manifestPath = dtb__326; f_Manifest_manifestDiagFormat = dtb__327; f_Manifest_manifestDiagWarnings = dtb__328; f_Manifest_manifestDiagMaxErrors = dtb__329; f_Manifest_manifestDiagLang = dtb__330; f_Manifest_manifestDiagDenyWarnings = dtb__331; f_Manifest_manifestRegistryIndex = dtb__332; f_Manifest_manifestLayers = dtb__333 } -> dtb__327
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__334; f_Manifest_manifestMembers = dtb__335; f_Manifest_manifestIsWorkspace = dtb__336; f_Manifest_manifestExports = dtb__337; f_Manifest_manifestImplicitPrelude = dtb__338; f_Manifest_manifestDependencies = dtb__339; f_Manifest_manifestPath = dtb__340; f_Manifest_manifestDiagFormat = dtb__341; f_Manifest_manifestDiagWarnings = dtb__342; f_Manifest_manifestDiagMaxErrors = dtb__343; f_Manifest_manifestDiagLang = dtb__344; f_Manifest_manifestDiagDenyWarnings = dtb__345; f_Manifest_manifestRegistryIndex = dtb__346; f_Manifest_manifestLayers = dtb__347 } -> dtb__342
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__348; f_Manifest_manifestMembers = dtb__349; f_Manifest_manifestIsWorkspace = dtb__350; f_Manifest_manifestExports = dtb__351; f_Manifest_manifestImplicitPrelude = dtb__352; f_Manifest_manifestDependencies = dtb__353; f_Manifest_manifestPath = dtb__354; f_Manifest_manifestDiagFormat = dtb__355; f_Manifest_manifestDiagWarnings = dtb__356; f_Manifest_manifestDiagMaxErrors = dtb__357; f_Manifest_manifestDiagLang = dtb__358; f_Manifest_manifestDiagDenyWarnings = dtb__359; f_Manifest_manifestRegistryIndex = dtb__360; f_Manifest_manifestLayers = dtb__361 } -> dtb__357
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__362; f_Manifest_manifestMembers = dtb__363; f_Manifest_manifestIsWorkspace = dtb__364; f_Manifest_manifestExports = dtb__365; f_Manifest_manifestImplicitPrelude = dtb__366; f_Manifest_manifestDependencies = dtb__367; f_Manifest_manifestPath = dtb__368; f_Manifest_manifestDiagFormat = dtb__369; f_Manifest_manifestDiagWarnings = dtb__370; f_Manifest_manifestDiagMaxErrors = dtb__371; f_Manifest_manifestDiagLang = dtb__372; f_Manifest_manifestDiagDenyWarnings = dtb__373; f_Manifest_manifestRegistryIndex = dtb__374; f_Manifest_manifestLayers = dtb__375 } -> dtb__372
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__376; f_Manifest_manifestMembers = dtb__377; f_Manifest_manifestIsWorkspace = dtb__378; f_Manifest_manifestExports = dtb__379; f_Manifest_manifestImplicitPrelude = dtb__380; f_Manifest_manifestDependencies = dtb__381; f_Manifest_manifestPath = dtb__382; f_Manifest_manifestDiagFormat = dtb__383; f_Manifest_manifestDiagWarnings = dtb__384; f_Manifest_manifestDiagMaxErrors = dtb__385; f_Manifest_manifestDiagLang = dtb__386; f_Manifest_manifestDiagDenyWarnings = dtb__387; f_Manifest_manifestRegistryIndex = dtb__388; f_Manifest_manifestLayers = dtb__389 } -> dtb__387
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__390; f_Manifest_manifestMembers = dtb__391; f_Manifest_manifestIsWorkspace = dtb__392; f_Manifest_manifestExports = dtb__393; f_Manifest_manifestImplicitPrelude = dtb__394; f_Manifest_manifestDependencies = dtb__395; f_Manifest_manifestPath = dtb__396; f_Manifest_manifestDiagFormat = dtb__397; f_Manifest_manifestDiagWarnings = dtb__398; f_Manifest_manifestDiagMaxErrors = dtb__399; f_Manifest_manifestDiagLang = dtb__400; f_Manifest_manifestDiagDenyWarnings = dtb__401; f_Manifest_manifestRegistryIndex = dtb__402; f_Manifest_manifestLayers = dtb__403 } -> dtb__402
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__404; f_Manifest_manifestMembers = dtb__405; f_Manifest_manifestIsWorkspace = dtb__406; f_Manifest_manifestExports = dtb__407; f_Manifest_manifestImplicitPrelude = dtb__408; f_Manifest_manifestDependencies = dtb__409; f_Manifest_manifestPath = dtb__410; f_Manifest_manifestDiagFormat = dtb__411; f_Manifest_manifestDiagWarnings = dtb__412; f_Manifest_manifestDiagMaxErrors = dtb__413; f_Manifest_manifestDiagLang = dtb__414; f_Manifest_manifestDiagDenyWarnings = dtb__415; f_Manifest_manifestRegistryIndex = dtb__416; f_Manifest_manifestLayers = dtb__417 } -> dtb__417
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__418; f_DepAcc_depAccPath = dtb__419; f_DepAcc_depAccGit = dtb__420; f_DepAcc_depAccRev = dtb__421; f_DepAcc_depAccUrl = dtb__422; f_DepAcc_depAccHash = dtb__423; f_DepAcc_depAccIdentity = dtb__424; f_DepAcc_depAccTableLine = dtb__425 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__426; f_DepAcc_depAccPath = dtb__427; f_DepAcc_depAccGit = dtb__428; f_DepAcc_depAccRev = dtb__429; f_DepAcc_depAccUrl = dtb__430; f_DepAcc_depAccHash = dtb__431; f_DepAcc_depAccIdentity = dtb__432; f_DepAcc_depAccTableLine = dtb__433 } -> dtb__427
  | _ -> failwith "DT: impossible branch"
))

# 94 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__434; f_DepAcc_depAccPath = dtb__435; f_DepAcc_depAccGit = dtb__436; f_DepAcc_depAccRev = dtb__437; f_DepAcc_depAccUrl = dtb__438; f_DepAcc_depAccHash = dtb__439; f_DepAcc_depAccIdentity = dtb__440; f_DepAcc_depAccTableLine = dtb__441 } -> dtb__436
  | _ -> failwith "DT: impossible branch"
))

# 95 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__442; f_DepAcc_depAccPath = dtb__443; f_DepAcc_depAccGit = dtb__444; f_DepAcc_depAccRev = dtb__445; f_DepAcc_depAccUrl = dtb__446; f_DepAcc_depAccHash = dtb__447; f_DepAcc_depAccIdentity = dtb__448; f_DepAcc_depAccTableLine = dtb__449 } -> dtb__445
  | _ -> failwith "DT: impossible branch"
))

# 96 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__450; f_DepAcc_depAccPath = dtb__451; f_DepAcc_depAccGit = dtb__452; f_DepAcc_depAccRev = dtb__453; f_DepAcc_depAccUrl = dtb__454; f_DepAcc_depAccHash = dtb__455; f_DepAcc_depAccIdentity = dtb__456; f_DepAcc_depAccTableLine = dtb__457 } -> dtb__454
  | _ -> failwith "DT: impossible branch"
))

# 97 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__458; f_DepAcc_depAccPath = dtb__459; f_DepAcc_depAccGit = dtb__460; f_DepAcc_depAccRev = dtb__461; f_DepAcc_depAccUrl = dtb__462; f_DepAcc_depAccHash = dtb__463; f_DepAcc_depAccIdentity = dtb__464; f_DepAcc_depAccTableLine = dtb__465 } -> dtb__463
  | _ -> failwith "DT: impossible branch"
))

# 98 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__466; f_DepAcc_depAccPath = dtb__467; f_DepAcc_depAccGit = dtb__468; f_DepAcc_depAccRev = dtb__469; f_DepAcc_depAccUrl = dtb__470; f_DepAcc_depAccHash = dtb__471; f_DepAcc_depAccIdentity = dtb__472; f_DepAcc_depAccTableLine = dtb__473 } -> dtb__472
  | _ -> failwith "DT: impossible branch"
))

# 99 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__474; f_DepAcc_depAccPath = dtb__475; f_DepAcc_depAccGit = dtb__476; f_DepAcc_depAccRev = dtb__477; f_DepAcc_depAccUrl = dtb__478; f_DepAcc_depAccHash = dtb__479; f_DepAcc_depAccIdentity = dtb__480; f_DepAcc_depAccTableLine = dtb__481 } -> dtb__481
  | _ -> failwith "DT: impossible branch"
))
