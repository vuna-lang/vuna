open Vuna_runtime
type t_DependencySource = C_DependencySource_DepPath of (string) | C_DependencySource_DepGit of (string) * (string) | C_DependencySource_DepUrl of (string)
and t_Dependency = { f_Dependency_depAlias : string; f_Dependency_depSource : t_DependencySource; f_Dependency_depHash : string B_dData_dMaybe.t_Maybe; f_Dependency_depIdentity : string B_dData_dMaybe.t_Maybe }
and t_Layer = { f_Layer_layerName : string; f_Layer_layerUses : string B_dData_dList.t_List; f_Layer_layerLine : int }
and t_Manifest = { f_Manifest_manifestName : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestMembers : string B_dData_dList.t_List; f_Manifest_manifestIsWorkspace : bool; f_Manifest_manifestExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Manifest_manifestImplicitPrelude : bool; f_Manifest_manifestDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestTestDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestPath : string; f_Manifest_manifestDiagFormat : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagMaxErrors : int B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagLang : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagDenyWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestRegistryIndex : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestLayers : t_Layer B_dData_dList.t_List }
and t_FieldKind = C_FieldKind_FkString | C_FieldKind_FkStringList | C_FieldKind_FkInt | C_FieldKind_FkBool
and t_FieldValue = C_FieldValue_FvString of (string) | C_FieldValue_FvStringList of (string B_dData_dList.t_List) | C_FieldValue_FvInt of (int) | C_FieldValue_FvBool of (bool)
and t_Field = { f_Field_fieldSection : string B_dData_dList.t_List; f_Field_fieldKey : string; f_Field_fieldKind : t_FieldKind }
and t_DepSourceField = { f_DepSourceField_depSourceFieldKey : string; f_DepSourceField_depSourceFieldSet : (string) -> (t_DepAcc) -> t_DepAcc }
and t_ManifestSchema = { f_ManifestSchema_schemaFields : t_Field B_dData_dList.t_List; f_ManifestSchema_schemaDepKeys : t_DepSourceField B_dData_dList.t_List }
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

# 142 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_lookupDepSourceField = (fun (mc0 : string) (mc1 : t_DepSourceField B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((dtb__20).f_DepSourceField_depSourceFieldKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_lookupDepSourceField mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_emptyDepAcc = (fun (alias : string) (line : int) -> { f_DepAcc_depAccAlias = alias; f_DepAcc_depAccPath = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccGit = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccRev = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccUrl = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccHash = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccIdentity = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccTableLine = line })

# 162 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDigitChar = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 165 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isUpperAlphaChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 168 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLowerAlphaChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 171 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sameSection = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (((B_dTrait_dEq.v__x61__x61_ _uctx0) dtb__22) dtb__24) then (((v_sameSection _uctx0) dtb__23) dtb__25) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 133 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_lookupFieldIn = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_Field B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__26).f_Field_fieldSection) mc0) then ((dtb__26).f_Field_fieldKey = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else (((v_lookupFieldIn mc0) mc1) dtb__27))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 176 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldLine = (fun (_upath : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> 1
  | _ -> failwith "DT: impossible branch"
))

# 182 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawStringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (match dtb__29 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__30) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__30))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 189 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawStringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match dtb__31 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__32) -> (match (Frontend_dToml.v_arrayStrings dtb__32) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (key))) key)
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__33))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 199 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawIntField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (match dtb__34 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__35) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__35))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 206 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawBoolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__37) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__37))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 228 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvString = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvString (dtb__38) -> (B_dData_dMaybe.C_Maybe_Just (dtb__38))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 232 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvStringList = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvStringList (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just (dtb__39))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 236 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvInt = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvInt (dtb__40) -> (B_dData_dMaybe.C_Maybe_Just (dtb__40))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 240 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvBool = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvBool (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (dtb__41))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 261 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_orEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> dtb__42
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 266 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_preludeEnabled = (fun (mc0 : bool B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> dtb__43
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLayersSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (if (dtb__44 = "layers") then (match dtb__45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> true
  | _ -> false
) else false)
  | _ -> false
))

# 277 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (if (mc0 = dtb__48) then true else ((v_layerSeen mc0) dtb__49))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 281 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectLayers = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__52; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__53; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__54; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__55 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__52) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (if ((v_layerSeen dtb__53) mc2) then (((v_collectLayers mc0) dtb__51) mc2) else (match dtb__54 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__56) -> (match (Frontend_dToml.v_arrayStrings dtb__56) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__55) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__53))) dtb__53)
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> ((Base_dCommon.v_bind (((v_collectLayers mc0) dtb__51) (B_dData_dList.C_List__x58__x58_ (dtb__53, mc2)))) (fun (ls : t_Layer B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_Layer_layerName = dtb__53; f_Layer_layerUses = dtb__57; f_Layer_layerLine = dtb__55 }, ls))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__55) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__53))) dtb__53)
)) else (((v_collectLayers mc0) dtb__51) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 297 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesOf = (fun (mc0 : t_Layer B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (if ((dtb__58).f_Layer_layerName = mc1) then (dtb__58).f_Layer_layerUses else ((v_layerUsesOf dtb__59) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 301 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_reachesFrom = (fun (fuel : int) (layers : t_Layer B_dData_dList.t_List) (todo : string B_dContainer_dQueue.t_Queue) (seen : string B_dData_dList.t_List) (target : string) -> (if (fuel <= 0) then false else (let nd_uscrut5 = (B_dContainer_dQueue.v_pop todo) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (match dtb__60 with
  | { B_dData_dPair.f_Pair_first = dtb__61; B_dData_dPair.f_Pair_second = dtb__62 } -> (if (dtb__61 = target) then true else (if ((v_layerSeen dtb__61) seen) then (((((v_reachesFrom (fuel - 1)) layers) dtb__62) seen) target) else (((((v_reachesFrom (fuel - 1)) layers) ((B_dContainer_dQueue.v_pushAll ((v_layerUsesOf layers) dtb__61)) dtb__62)) (B_dData_dList.C_List__x58__x58_ (dtb__61, seen))) target)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 315 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesTotal = (fun (mc0 : t_Layer B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> ((B_dData_dList.v_length (dtb__63).f_Layer_layerUses) + (v_layerUsesTotal dtb__64))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 312 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerVisitBound = (fun (layers : t_Layer B_dData_dList.t_List) -> (((v_layerUsesTotal layers) + (B_dData_dList.v_length layers)) + 1))

# 319 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerHasCycle = (fun (layers : t_Layer B_dData_dList.t_List) (l : t_Layer) -> (((((v_reachesFrom (v_layerVisitBound layers)) layers) (B_dContainer_dQueue.v_fromList ((v_layerUsesOf layers) (l).f_Layer_layerName))) B_dData_dList.C_List_Nil) (l).f_Layer_layerName))

# 347 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDepTableSectionFor = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__65, dtb__66) -> (match dtb__66 with
  | B_dData_dList.C_List__x58__x58_ (dtb__67, dtb__68) -> (match dtb__68 with
  | B_dData_dList.C_List_Nil -> (dtb__65 = mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 351 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDepTableSection = (v_isDepTableSectionFor "dependencies")

# 356 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLintSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (if (dtb__69 = "lint") then true else false)
  | _ -> false
))

# 360 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAliasOfSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (match dtb__72 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (match dtb__74 with
  | B_dData_dList.C_List_Nil -> dtb__73
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 368 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionHasField = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Field B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) (dtb__75).f_Field_fieldSection) mc0) then true else ((v_sectionHasField mc0) dtb__76))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 414 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if ((dtb__77).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__78))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 418 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (((v_emptyDepAcc alias) line), B_dData_dList.C_List_Nil)))))

# 421 "Vuna/Compiler/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if ((dtb__79).f_DepAcc_depAccAlias = mc0) then (B_dData_dList.C_List__x58__x58_ ((mc1 dtb__79), dtb__80)) else (B_dData_dList.C_List__x58__x58_ (dtb__79, (((v_mapAcc mc0) mc1) dtb__80))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 429 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 432 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 435 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 438 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 441 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 126 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestSchema = { f_ManifestSchema_schemaFields = (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "name"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "implicit-prelude"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "members"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "modules"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "format"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "max-errors"; f_Field_fieldKind = C_FieldKind_FkInt }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "lang"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "deny-warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "index"; f_Field_fieldKind = C_FieldKind_FkString }, B_dData_dList.C_List_Nil)))))))))))))))))))); f_ManifestSchema_schemaDepKeys = (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "path"; f_DepSourceField_depSourceFieldSet = v_setAccPath }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "git"; f_DepSourceField_depSourceFieldSet = v_setAccGit }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "rev"; f_DepSourceField_depSourceFieldSet = v_setAccRev }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "url"; f_DepSourceField_depSourceFieldSet = v_setAccUrl }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "hash"; f_DepSourceField_depSourceFieldSet = v_setAccHash }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "identity"; f_DepSourceField_depSourceFieldSet = v_setAccIdentity }, B_dData_dList.C_List_Nil)))))))))))) }

# 215 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_readField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((v_lookupFieldIn section) key) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (match (dtb__81).f_Field_fieldKind with
  | C_FieldKind_FkString -> ((Base_dCommon.v_bind ((((v_rawStringField path) section) key) entries)) (fun (v : string B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvString (_heta0)))) v)))))
  | C_FieldKind_FkStringList -> ((Base_dCommon.v_bind ((((v_rawStringListField path) section) key) entries)) (fun (v : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvStringList (_heta0)))) v)))))
  | C_FieldKind_FkInt -> ((Base_dCommon.v_bind ((((v_rawIntField path) section) key) entries)) (fun (v : int B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvInt (_heta0)))) v)))))
  | C_FieldKind_FkBool -> ((Base_dCommon.v_bind ((((v_rawBoolField path) section) key) entries)) (fun (v : bool B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dTrait_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ua5312def40ac3976_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvBool (_heta0)))) v)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["manifest field "; (Base_dSource.v_joinDots ((B_dData_dList.v_append section) (B_dData_dList.C_List__x58__x58_ (key, B_dData_dList.C_List_Nil)))); " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
))

# 244 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvString) v))))))

# 248 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvStringList) v))))))

# 253 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvInt) v))))))

# 257 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvBool) v))))))

# 365 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaSectionKnown = (fun (section : string B_dData_dList.t_List) -> ((v_sectionHasField section) (v_manifestSchema).f_ManifestSchema_schemaFields))

# 374 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__82; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__83; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__84; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__85 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__82) B_dData_dList.C_List_Nil) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnexpectedTopLevelKey (dtb__83))) dtb__83) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (match dtb__84 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__86) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__83))) dtb__83)
) else (if (v_isLayersSection dtb__82) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_LayerKeyMustBeQuoted ((Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__82) (B_dData_dList.C_List__x58__x58_ (dtb__83, B_dData_dList.C_List_Nil))))))) (Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__82) (B_dData_dList.C_List__x58__x58_ (dtb__83, B_dData_dList.C_List_Nil))))) else (if ((v_isDepTableSectionFor "test-dependencies") dtb__82) then (match ((v_lookupDepSourceField dtb__83) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__83, (v_depAliasOfSection dtb__82)))) dtb__83) (v_depAliasOfSection dtb__82))
  | _ -> failwith "DT: impossible branch"
) else (if (v_isDepTableSection dtb__82) then (match ((v_lookupDepSourceField dtb__83) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__83, (v_depAliasOfSection dtb__82)))) dtb__83) (v_depAliasOfSection dtb__82))
  | _ -> failwith "DT: impossible branch"
) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("test-dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (v_isLintSection dtb__82) then (Base_dDiag.C_Check_OkC (0)) else (if (v_schemaSectionKnown dtb__82) then (match (((v_lookupFieldIn dtb__82) dtb__83) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__83, (Base_dSource.v_joinDots dtb__82)))) dtb__83) (Base_dSource.v_joinDots dtb__82))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSection ((Base_dSource.v_joinDots dtb__82)))) (Base_dSource.v_joinDots dtb__82)))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 405 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__90, dtb__91) -> (match ((v_checkOneEntry mc0) dtb__90) with
  | Base_dDiag.C_Check_ErrC (dtb__92) -> (Base_dDiag.C_Check_ErrC (dtb__92))
  | Base_dDiag.C_Check_OkC (dtb__93) -> ((v_checkEntries mc0) dtb__91)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 444 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__94) -> (Base_dDiag.C_Check_OkC (dtb__94))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) mc3) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (mc1))) mc1)
))

# 450 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (match ((v_lookupDepSourceField key) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> ((Base_dCommon.v_bind ((((v_stringValueOf path) key) value) line)) (fun (s : string) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) ((dtb__95).f_DepSourceField_depSourceFieldSet s)) ensured)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["dependency source key "; key; " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
)))

# 461 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc3 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__96, dtb__97) -> (match dtb__96 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__98; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__99; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__100; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__101 } -> (if ((v_isDepTableSectionFor mc1) dtb__98) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__98)) dtb__99) dtb__100) dtb__101) mc3) with
  | Base_dDiag.C_Check_ErrC (dtb__102) -> (Base_dDiag.C_Check_ErrC (dtb__102))
  | Base_dDiag.C_Check_OkC (dtb__103) -> ((((v_collectTables mc0) mc1) dtb__97) dtb__103)
  | _ -> failwith "DT: impossible branch"
) else ((((v_collectTables mc0) mc1) dtb__97) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc3))
  | _ -> failwith "DT: impossible branch"
))

# 472 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc3 : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__104, dtb__105) -> (match dtb__104 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__106; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__107; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__108; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__109 } -> (if (((v_sameSection B_dData_dString.v_Eq_u018fc178ff3df1b4_uString) dtb__106) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil))) then (match dtb__108 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__110) -> ((((v_collectStrings mc0) mc1) dtb__105) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__107; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = dtb__110; B_dData_dPair.f_Pair_second = dtb__109 } }, mc3)))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__109) (Base_dDiagnostics_dPkg.C_PkgErr_DependencyPathNotString (dtb__107))) dtb__107)
) else ((((v_collectStrings mc0) mc1) dtb__105) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 483 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dSource.v_normalizePath p)))))

# 486 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__111) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__111); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__114, dtb__115)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__117)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 521 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__118, dtb__119) -> (match ((v_buildDependency mc0) dtb__118) with
  | Base_dDiag.C_Check_ErrC (dtb__120) -> (Base_dDiag.C_Check_ErrC (dtb__120))
  | Base_dDiag.C_Check_OkC (dtb__121) -> (((v_buildTables mc0) dtb__119) (B_dData_dList.C_List__x58__x58_ (dtb__121, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 534 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependenciesNamed = (fun (path : string) (name : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match ((((v_collectStrings path) name) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__122) -> (Base_dDiag.C_Check_ErrC (dtb__122))
  | Base_dDiag.C_Check_OkC (dtb__123) -> (match ((((v_collectTables path) name) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__124) -> (Base_dDiag.C_Check_ErrC (dtb__124))
  | Base_dDiag.C_Check_OkC (dtb__125) -> (match (((v_buildTables path) dtb__125) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__126) -> (Base_dDiag.C_Check_ErrC (dtb__126))
  | Base_dDiag.C_Check_OkC (dtb__127) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map (fun (p : (string, (string, int) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> { f_Dependency_depAlias = (B_dData_dPair.v_firstOf (Obj.magic p)); f_Dependency_depSource = (v_pathSource (B_dData_dPair.v_firstOf (B_dData_dPair.v_secondOf (Obj.magic p)))); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing })) dtb__123)) dtb__127)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 528 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "dependencies") entries))

# 531 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectTestDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "test-dependencies") entries))

# 549 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 552 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__128, dtb__129) -> (if (v_isHexChar dtb__128) then (v_allHex dtb__129) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 557 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (B_dData_dList.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (B_dData_dList.dtp_unpack s)) else false)))

# 564 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__130) -> (if (v_validHashText dtb__130) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_HashMalformed (dtb__130))) dtb__130))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__131) -> (if (v_validHashText dtb__131) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMalformed (dtb__131))) dtb__131))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__132; f_Dependency_depSource = dtb__133; f_Dependency_depHash = dtb__134; f_Dependency_depIdentity = dtb__135 } -> (if (dtb__132 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__135) with
  | Base_dDiag.C_Check_ErrC (dtb__136) -> (Base_dDiag.C_Check_ErrC (dtb__136))
  | Base_dDiag.C_Check_OkC (dtb__137) -> (match dtb__133 with
  | C_DependencySource_DepPath (dtb__138) -> (if (dtb__138 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyPath (dtb__132))) dtb__132) else (((v_checkHashForm mc0) dtb__132) dtb__134))
  | C_DependencySource_DepGit (dtb__139, dtb__140) -> (match dtb__134 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__132))) dtb__132)
  | B_dData_dMaybe.C_Maybe_Just (dtb__141) -> (if (dtb__139 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__132))) dtb__132) else (if (dtb__140 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired (dtb__132))) dtb__132) else (((v_checkHashForm mc0) dtb__132) dtb__134)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__142) -> (match dtb__134 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__132))) dtb__132)
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> (if (dtb__142 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__132))) dtb__132) else (((v_checkHashForm mc0) dtb__132) dtb__134))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__144, dtb__145) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__144)) mc1) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DuplicateDependency ((v_depAliasOf dtb__144)))) (v_depAliasOf dtb__144)) else (match ((v_validateDependency mc0) dtb__144) with
  | Base_dDiag.C_Check_ErrC (dtb__146) -> (Base_dDiag.C_Check_ErrC (dtb__146))
  | Base_dDiag.C_Check_OkC (dtb__147) -> (((v_validateDepsSeen mc0) (B_dData_dList.C_List__x58__x58_ ((v_depAliasOf dtb__144), mc1))) dtb__145)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 603 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency B_dData_dList.t_List) -> (((v_validateDepsSeen path) B_dData_dList.C_List_Nil) deps))

# 607 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (if (if (if (if (dtb__148 = "short") then true else (dtb__148 = "human")) then true else (dtb__148 = "json")) then true else (dtb__148 = "sarif")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagFormat (dtb__148))) dtb__148))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 615 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (if (dtb__149 >= 1) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagMaxErrors ((string_of_int dtb__149)))) (string_of_int dtb__149)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 626 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__150, dtb__151) -> (dtb__150 = mc1)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 621 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__152, dtb__153) -> (match dtb__152 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__154; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__155; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__156; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__157 } -> (if ((v_startsWithSection dtb__154) mc1) then true else ((v_sectionPresent dtb__153) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (if ((v_sectionPresent mc1) dtb__158) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_PackageSectionInWorkspaceRoot (dtb__158))) dtb__158) else (((v_checkRootSections mc0) mc1) dtb__159))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 631 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (B_dData_dBool.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName) else (if (((B_dTrait_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u018fc178ff3df1b4_uString)) mc3) B_dData_dList.C_List_Nil) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (B_dData_dList.C_List__x58__x58_ ("package", (B_dData_dList.C_List__x58__x58_ ("export", (B_dData_dList.C_List__x58__x58_ ("layers", (B_dData_dList.C_List__x58__x58_ ("dependencies", (B_dData_dList.C_List__x58__x58_ ("test-dependencies", B_dData_dList.C_List_Nil)))))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__160) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 686 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__161, dtb__162) -> (if (if (if (v_isLowerAlphaChar dtb__161) then true else (v_isDigitChar dtb__161)) then true else (dtb__161 = 45)) then (v_validPackageChars dtb__162) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 683 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (B_dData_dList.dtp_unpack name)))

# 705 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__163, dtb__164) -> (if (if (if (if (v_isUpperAlphaChar dtb__163) then true else (v_isLowerAlphaChar dtb__163)) then true else (v_isDigitChar dtb__163)) then true else (dtb__163 = 95)) then (v_validModuleTail dtb__164) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 701 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (if (v_isUpperAlphaChar dtb__165) then (v_validModuleTail dtb__166) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 698 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (B_dData_dList.dtp_unpack seg)))

# 694 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (v_validModuleSegment dtb__167) then (v_validModuleSegments dtb__168) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 691 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dSource.v_splitOnDot name)))

# 338 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (v_validModuleName dtb__169) then ((v_validateLayerTargets mc0) dtb__170) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidTarget (dtb__169))) dtb__169))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 328 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer B_dData_dList.t_List) (mc2 : t_Layer B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (if (v_validModuleName (dtb__171).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__171).f_Layer_layerUses) with
  | Base_dDiag.C_Check_ErrC (dtb__173) -> (Base_dDiag.C_Check_ErrC (dtb__173))
  | Base_dDiag.C_Check_OkC (dtb__174) -> (if ((v_layerHasCycle mc1) dtb__171) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__171).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerCycle ((dtb__171).f_Layer_layerName))) (dtb__171).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__172))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__171).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidName ((dtb__171).f_Layer_layerName))) (dtb__171).f_Layer_layerName))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (if (dtb__175 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_EmptyPackageName) else (if (v_validPackageName dtb__175) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc2) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidPackageName (dtb__175))) dtb__175)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiag.C_Check_OkC (0)) else ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 723 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__176, dtb__177) -> (if (dtb__176 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyMember) else ((v_validateMembers mc0) dtb__177))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 728 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__178, dtb__179) -> (if (v_validModuleName dtb__178) then ((v_validateModules mc0) dtb__179) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidExportModule (dtb__178))) dtb__178))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__180) -> ((v_validateModules mc0) dtb__180)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__181; f_Manifest_manifestMembers = dtb__182; f_Manifest_manifestIsWorkspace = dtb__183; f_Manifest_manifestExports = dtb__184; f_Manifest_manifestImplicitPrelude = dtb__185; f_Manifest_manifestDependencies = dtb__186; f_Manifest_manifestTestDependencies = dtb__187; f_Manifest_manifestPath = dtb__188; f_Manifest_manifestDiagFormat = dtb__189; f_Manifest_manifestDiagWarnings = dtb__190; f_Manifest_manifestDiagMaxErrors = dtb__191; f_Manifest_manifestDiagLang = dtb__192; f_Manifest_manifestDiagDenyWarnings = dtb__193; f_Manifest_manifestRegistryIndex = dtb__194; f_Manifest_manifestLayers = dtb__195 } -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateName dtb__183) dtb__182) dtb__188) dtb__181)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateMembers dtb__188) dtb__182)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateExports dtb__188) dtb__184)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDependencies dtb__188) dtb__186)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_validateLayers dtb__188) dtb__195) dtb__195)) (fun _u -> ((B_dTrait_dApplicative.v_pure Base_dDiag.v_Applicative_u19070277251d295b_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = dtb__181; f_Manifest_manifestMembers = dtb__182; f_Manifest_manifestIsWorkspace = dtb__183; f_Manifest_manifestExports = dtb__184; f_Manifest_manifestImplicitPrelude = dtb__185; f_Manifest_manifestDependencies = dtb__186; f_Manifest_manifestTestDependencies = dtb__187; f_Manifest_manifestPath = dtb__188; f_Manifest_manifestDiagFormat = dtb__189; f_Manifest_manifestDiagWarnings = dtb__190; f_Manifest_manifestDiagMaxErrors = dtb__191; f_Manifest_manifestDiagLang = dtb__192; f_Manifest_manifestDiagDenyWarnings = dtb__193; f_Manifest_manifestRegistryIndex = dtb__194; f_Manifest_manifestLayers = dtb__195 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 756 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 752 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (if (dtb__196 = 47) then (v_dirResult (B_dData_dList.dtp_pack (B_dData_dList.v_reverse dtb__197))) else (v_dirFromRev dtb__197))
  | B_dData_dList.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 749 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack path))))

# 760 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dSource.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 764 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (if (if (dtb__198 = "en") then true else (dtb__198 = "zh")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagLang (dtb__198))) dtb__198))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_collectLayers path) entries) B_dData_dList.C_List_Nil)) (fun layers -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "name") entries)) (fun name -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "implicit-prelude") entries)) (fun preludeField -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil))) "members") entries)) (fun members -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil))) "modules") entries)) (fun exports -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectTestDependencies path) entries)) (fun testDeps -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "format") entries)) (fun diagFmt -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_intField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "lang") entries)) (fun diagLang -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil))) "index") entries)) (fun regIndex -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((B_dTrait_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_ucc99eea03f4e7df1_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((B_dTrait_dApplicative.v_pure Base_dDiag.v_Applicative_u19070277251d295b_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestImplicitPrelude = (v_preludeEnabled preludeField); f_Manifest_manifestDependencies = deps; f_Manifest_manifestTestDependencies = testDeps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers }))))))))))))))))))))))))))))))))))))))

# 676 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCommon.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((v_buildManifest path) entries))))

# 38 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__199; f_Dependency_depSource = dtb__200; f_Dependency_depHash = dtb__201; f_Dependency_depIdentity = dtb__202 } -> dtb__199
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__203; f_Dependency_depSource = dtb__204; f_Dependency_depHash = dtb__205; f_Dependency_depIdentity = dtb__206 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__207; f_Dependency_depSource = dtb__208; f_Dependency_depHash = dtb__209; f_Dependency_depIdentity = dtb__210 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__211; f_Dependency_depSource = dtb__212; f_Dependency_depHash = dtb__213; f_Dependency_depIdentity = dtb__214 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__215; f_Layer_layerUses = dtb__216; f_Layer_layerLine = dtb__217 } -> dtb__215
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__218; f_Layer_layerUses = dtb__219; f_Layer_layerLine = dtb__220 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__221; f_Layer_layerUses = dtb__222; f_Layer_layerLine = dtb__223 } -> dtb__223
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__224; f_Manifest_manifestMembers = dtb__225; f_Manifest_manifestIsWorkspace = dtb__226; f_Manifest_manifestExports = dtb__227; f_Manifest_manifestImplicitPrelude = dtb__228; f_Manifest_manifestDependencies = dtb__229; f_Manifest_manifestTestDependencies = dtb__230; f_Manifest_manifestPath = dtb__231; f_Manifest_manifestDiagFormat = dtb__232; f_Manifest_manifestDiagWarnings = dtb__233; f_Manifest_manifestDiagMaxErrors = dtb__234; f_Manifest_manifestDiagLang = dtb__235; f_Manifest_manifestDiagDenyWarnings = dtb__236; f_Manifest_manifestRegistryIndex = dtb__237; f_Manifest_manifestLayers = dtb__238 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__239; f_Manifest_manifestMembers = dtb__240; f_Manifest_manifestIsWorkspace = dtb__241; f_Manifest_manifestExports = dtb__242; f_Manifest_manifestImplicitPrelude = dtb__243; f_Manifest_manifestDependencies = dtb__244; f_Manifest_manifestTestDependencies = dtb__245; f_Manifest_manifestPath = dtb__246; f_Manifest_manifestDiagFormat = dtb__247; f_Manifest_manifestDiagWarnings = dtb__248; f_Manifest_manifestDiagMaxErrors = dtb__249; f_Manifest_manifestDiagLang = dtb__250; f_Manifest_manifestDiagDenyWarnings = dtb__251; f_Manifest_manifestRegistryIndex = dtb__252; f_Manifest_manifestLayers = dtb__253 } -> dtb__240
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__254; f_Manifest_manifestMembers = dtb__255; f_Manifest_manifestIsWorkspace = dtb__256; f_Manifest_manifestExports = dtb__257; f_Manifest_manifestImplicitPrelude = dtb__258; f_Manifest_manifestDependencies = dtb__259; f_Manifest_manifestTestDependencies = dtb__260; f_Manifest_manifestPath = dtb__261; f_Manifest_manifestDiagFormat = dtb__262; f_Manifest_manifestDiagWarnings = dtb__263; f_Manifest_manifestDiagMaxErrors = dtb__264; f_Manifest_manifestDiagLang = dtb__265; f_Manifest_manifestDiagDenyWarnings = dtb__266; f_Manifest_manifestRegistryIndex = dtb__267; f_Manifest_manifestLayers = dtb__268 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__269; f_Manifest_manifestMembers = dtb__270; f_Manifest_manifestIsWorkspace = dtb__271; f_Manifest_manifestExports = dtb__272; f_Manifest_manifestImplicitPrelude = dtb__273; f_Manifest_manifestDependencies = dtb__274; f_Manifest_manifestTestDependencies = dtb__275; f_Manifest_manifestPath = dtb__276; f_Manifest_manifestDiagFormat = dtb__277; f_Manifest_manifestDiagWarnings = dtb__278; f_Manifest_manifestDiagMaxErrors = dtb__279; f_Manifest_manifestDiagLang = dtb__280; f_Manifest_manifestDiagDenyWarnings = dtb__281; f_Manifest_manifestRegistryIndex = dtb__282; f_Manifest_manifestLayers = dtb__283 } -> dtb__272
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestImplicitPrelude = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__284; f_Manifest_manifestMembers = dtb__285; f_Manifest_manifestIsWorkspace = dtb__286; f_Manifest_manifestExports = dtb__287; f_Manifest_manifestImplicitPrelude = dtb__288; f_Manifest_manifestDependencies = dtb__289; f_Manifest_manifestTestDependencies = dtb__290; f_Manifest_manifestPath = dtb__291; f_Manifest_manifestDiagFormat = dtb__292; f_Manifest_manifestDiagWarnings = dtb__293; f_Manifest_manifestDiagMaxErrors = dtb__294; f_Manifest_manifestDiagLang = dtb__295; f_Manifest_manifestDiagDenyWarnings = dtb__296; f_Manifest_manifestRegistryIndex = dtb__297; f_Manifest_manifestLayers = dtb__298 } -> dtb__288
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__299; f_Manifest_manifestMembers = dtb__300; f_Manifest_manifestIsWorkspace = dtb__301; f_Manifest_manifestExports = dtb__302; f_Manifest_manifestImplicitPrelude = dtb__303; f_Manifest_manifestDependencies = dtb__304; f_Manifest_manifestTestDependencies = dtb__305; f_Manifest_manifestPath = dtb__306; f_Manifest_manifestDiagFormat = dtb__307; f_Manifest_manifestDiagWarnings = dtb__308; f_Manifest_manifestDiagMaxErrors = dtb__309; f_Manifest_manifestDiagLang = dtb__310; f_Manifest_manifestDiagDenyWarnings = dtb__311; f_Manifest_manifestRegistryIndex = dtb__312; f_Manifest_manifestLayers = dtb__313 } -> dtb__304
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestTestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__314; f_Manifest_manifestMembers = dtb__315; f_Manifest_manifestIsWorkspace = dtb__316; f_Manifest_manifestExports = dtb__317; f_Manifest_manifestImplicitPrelude = dtb__318; f_Manifest_manifestDependencies = dtb__319; f_Manifest_manifestTestDependencies = dtb__320; f_Manifest_manifestPath = dtb__321; f_Manifest_manifestDiagFormat = dtb__322; f_Manifest_manifestDiagWarnings = dtb__323; f_Manifest_manifestDiagMaxErrors = dtb__324; f_Manifest_manifestDiagLang = dtb__325; f_Manifest_manifestDiagDenyWarnings = dtb__326; f_Manifest_manifestRegistryIndex = dtb__327; f_Manifest_manifestLayers = dtb__328 } -> dtb__320
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__329; f_Manifest_manifestMembers = dtb__330; f_Manifest_manifestIsWorkspace = dtb__331; f_Manifest_manifestExports = dtb__332; f_Manifest_manifestImplicitPrelude = dtb__333; f_Manifest_manifestDependencies = dtb__334; f_Manifest_manifestTestDependencies = dtb__335; f_Manifest_manifestPath = dtb__336; f_Manifest_manifestDiagFormat = dtb__337; f_Manifest_manifestDiagWarnings = dtb__338; f_Manifest_manifestDiagMaxErrors = dtb__339; f_Manifest_manifestDiagLang = dtb__340; f_Manifest_manifestDiagDenyWarnings = dtb__341; f_Manifest_manifestRegistryIndex = dtb__342; f_Manifest_manifestLayers = dtb__343 } -> dtb__336
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__344; f_Manifest_manifestMembers = dtb__345; f_Manifest_manifestIsWorkspace = dtb__346; f_Manifest_manifestExports = dtb__347; f_Manifest_manifestImplicitPrelude = dtb__348; f_Manifest_manifestDependencies = dtb__349; f_Manifest_manifestTestDependencies = dtb__350; f_Manifest_manifestPath = dtb__351; f_Manifest_manifestDiagFormat = dtb__352; f_Manifest_manifestDiagWarnings = dtb__353; f_Manifest_manifestDiagMaxErrors = dtb__354; f_Manifest_manifestDiagLang = dtb__355; f_Manifest_manifestDiagDenyWarnings = dtb__356; f_Manifest_manifestRegistryIndex = dtb__357; f_Manifest_manifestLayers = dtb__358 } -> dtb__352
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__359; f_Manifest_manifestMembers = dtb__360; f_Manifest_manifestIsWorkspace = dtb__361; f_Manifest_manifestExports = dtb__362; f_Manifest_manifestImplicitPrelude = dtb__363; f_Manifest_manifestDependencies = dtb__364; f_Manifest_manifestTestDependencies = dtb__365; f_Manifest_manifestPath = dtb__366; f_Manifest_manifestDiagFormat = dtb__367; f_Manifest_manifestDiagWarnings = dtb__368; f_Manifest_manifestDiagMaxErrors = dtb__369; f_Manifest_manifestDiagLang = dtb__370; f_Manifest_manifestDiagDenyWarnings = dtb__371; f_Manifest_manifestRegistryIndex = dtb__372; f_Manifest_manifestLayers = dtb__373 } -> dtb__368
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__374; f_Manifest_manifestMembers = dtb__375; f_Manifest_manifestIsWorkspace = dtb__376; f_Manifest_manifestExports = dtb__377; f_Manifest_manifestImplicitPrelude = dtb__378; f_Manifest_manifestDependencies = dtb__379; f_Manifest_manifestTestDependencies = dtb__380; f_Manifest_manifestPath = dtb__381; f_Manifest_manifestDiagFormat = dtb__382; f_Manifest_manifestDiagWarnings = dtb__383; f_Manifest_manifestDiagMaxErrors = dtb__384; f_Manifest_manifestDiagLang = dtb__385; f_Manifest_manifestDiagDenyWarnings = dtb__386; f_Manifest_manifestRegistryIndex = dtb__387; f_Manifest_manifestLayers = dtb__388 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__389; f_Manifest_manifestMembers = dtb__390; f_Manifest_manifestIsWorkspace = dtb__391; f_Manifest_manifestExports = dtb__392; f_Manifest_manifestImplicitPrelude = dtb__393; f_Manifest_manifestDependencies = dtb__394; f_Manifest_manifestTestDependencies = dtb__395; f_Manifest_manifestPath = dtb__396; f_Manifest_manifestDiagFormat = dtb__397; f_Manifest_manifestDiagWarnings = dtb__398; f_Manifest_manifestDiagMaxErrors = dtb__399; f_Manifest_manifestDiagLang = dtb__400; f_Manifest_manifestDiagDenyWarnings = dtb__401; f_Manifest_manifestRegistryIndex = dtb__402; f_Manifest_manifestLayers = dtb__403 } -> dtb__400
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__404; f_Manifest_manifestMembers = dtb__405; f_Manifest_manifestIsWorkspace = dtb__406; f_Manifest_manifestExports = dtb__407; f_Manifest_manifestImplicitPrelude = dtb__408; f_Manifest_manifestDependencies = dtb__409; f_Manifest_manifestTestDependencies = dtb__410; f_Manifest_manifestPath = dtb__411; f_Manifest_manifestDiagFormat = dtb__412; f_Manifest_manifestDiagWarnings = dtb__413; f_Manifest_manifestDiagMaxErrors = dtb__414; f_Manifest_manifestDiagLang = dtb__415; f_Manifest_manifestDiagDenyWarnings = dtb__416; f_Manifest_manifestRegistryIndex = dtb__417; f_Manifest_manifestLayers = dtb__418 } -> dtb__416
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__419; f_Manifest_manifestMembers = dtb__420; f_Manifest_manifestIsWorkspace = dtb__421; f_Manifest_manifestExports = dtb__422; f_Manifest_manifestImplicitPrelude = dtb__423; f_Manifest_manifestDependencies = dtb__424; f_Manifest_manifestTestDependencies = dtb__425; f_Manifest_manifestPath = dtb__426; f_Manifest_manifestDiagFormat = dtb__427; f_Manifest_manifestDiagWarnings = dtb__428; f_Manifest_manifestDiagMaxErrors = dtb__429; f_Manifest_manifestDiagLang = dtb__430; f_Manifest_manifestDiagDenyWarnings = dtb__431; f_Manifest_manifestRegistryIndex = dtb__432; f_Manifest_manifestLayers = dtb__433 } -> dtb__432
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__434; f_Manifest_manifestMembers = dtb__435; f_Manifest_manifestIsWorkspace = dtb__436; f_Manifest_manifestExports = dtb__437; f_Manifest_manifestImplicitPrelude = dtb__438; f_Manifest_manifestDependencies = dtb__439; f_Manifest_manifestTestDependencies = dtb__440; f_Manifest_manifestPath = dtb__441; f_Manifest_manifestDiagFormat = dtb__442; f_Manifest_manifestDiagWarnings = dtb__443; f_Manifest_manifestDiagMaxErrors = dtb__444; f_Manifest_manifestDiagLang = dtb__445; f_Manifest_manifestDiagDenyWarnings = dtb__446; f_Manifest_manifestRegistryIndex = dtb__447; f_Manifest_manifestLayers = dtb__448 } -> dtb__448
  | _ -> failwith "DT: impossible branch"
))

# 112 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldSection = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__449; f_Field_fieldKey = dtb__450; f_Field_fieldKind = dtb__451 } -> dtb__449
  | _ -> failwith "DT: impossible branch"
))

# 113 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKey = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__452; f_Field_fieldKey = dtb__453; f_Field_fieldKind = dtb__454 } -> dtb__453
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKind = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__455; f_Field_fieldKey = dtb__456; f_Field_fieldKind = dtb__457 } -> dtb__457
  | _ -> failwith "DT: impossible branch"
))

# 118 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldKey = (fun (p : t_DepSourceField) -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__458; f_DepSourceField_depSourceFieldSet = dtb__459 } -> dtb__458
  | _ -> failwith "DT: impossible branch"
))

# 119 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldSet = (fun p -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__460; f_DepSourceField_depSourceFieldSet = dtb__461 } -> dtb__461
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaFields = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__462; f_ManifestSchema_schemaDepKeys = dtb__463 } -> dtb__462
  | _ -> failwith "DT: impossible branch"
))

# 123 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaDepKeys = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__464; f_ManifestSchema_schemaDepKeys = dtb__465 } -> dtb__465
  | _ -> failwith "DT: impossible branch"
))

# 148 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__466; f_DepAcc_depAccPath = dtb__467; f_DepAcc_depAccGit = dtb__468; f_DepAcc_depAccRev = dtb__469; f_DepAcc_depAccUrl = dtb__470; f_DepAcc_depAccHash = dtb__471; f_DepAcc_depAccIdentity = dtb__472; f_DepAcc_depAccTableLine = dtb__473 } -> dtb__466
  | _ -> failwith "DT: impossible branch"
))

# 149 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__474; f_DepAcc_depAccPath = dtb__475; f_DepAcc_depAccGit = dtb__476; f_DepAcc_depAccRev = dtb__477; f_DepAcc_depAccUrl = dtb__478; f_DepAcc_depAccHash = dtb__479; f_DepAcc_depAccIdentity = dtb__480; f_DepAcc_depAccTableLine = dtb__481 } -> dtb__475
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__482; f_DepAcc_depAccPath = dtb__483; f_DepAcc_depAccGit = dtb__484; f_DepAcc_depAccRev = dtb__485; f_DepAcc_depAccUrl = dtb__486; f_DepAcc_depAccHash = dtb__487; f_DepAcc_depAccIdentity = dtb__488; f_DepAcc_depAccTableLine = dtb__489 } -> dtb__484
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__490; f_DepAcc_depAccPath = dtb__491; f_DepAcc_depAccGit = dtb__492; f_DepAcc_depAccRev = dtb__493; f_DepAcc_depAccUrl = dtb__494; f_DepAcc_depAccHash = dtb__495; f_DepAcc_depAccIdentity = dtb__496; f_DepAcc_depAccTableLine = dtb__497 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__498; f_DepAcc_depAccPath = dtb__499; f_DepAcc_depAccGit = dtb__500; f_DepAcc_depAccRev = dtb__501; f_DepAcc_depAccUrl = dtb__502; f_DepAcc_depAccHash = dtb__503; f_DepAcc_depAccIdentity = dtb__504; f_DepAcc_depAccTableLine = dtb__505 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__506; f_DepAcc_depAccPath = dtb__507; f_DepAcc_depAccGit = dtb__508; f_DepAcc_depAccRev = dtb__509; f_DepAcc_depAccUrl = dtb__510; f_DepAcc_depAccHash = dtb__511; f_DepAcc_depAccIdentity = dtb__512; f_DepAcc_depAccTableLine = dtb__513 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__514; f_DepAcc_depAccPath = dtb__515; f_DepAcc_depAccGit = dtb__516; f_DepAcc_depAccRev = dtb__517; f_DepAcc_depAccUrl = dtb__518; f_DepAcc_depAccHash = dtb__519; f_DepAcc_depAccIdentity = dtb__520; f_DepAcc_depAccTableLine = dtb__521 } -> dtb__520
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__522; f_DepAcc_depAccPath = dtb__523; f_DepAcc_depAccGit = dtb__524; f_DepAcc_depAccRev = dtb__525; f_DepAcc_depAccUrl = dtb__526; f_DepAcc_depAccHash = dtb__527; f_DepAcc_depAccIdentity = dtb__528; f_DepAcc_depAccTableLine = dtb__529 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))
