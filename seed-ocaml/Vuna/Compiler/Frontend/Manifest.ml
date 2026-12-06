open Vuna_runtime
type t_DependencySource = C_DependencySource_DepPath of (string) | C_DependencySource_DepGit of (string) * (string) | C_DependencySource_DepUrl of (string)
and t_Dependency = { f_Dependency_depAlias : string; f_Dependency_depSource : t_DependencySource; f_Dependency_depHash : string B_dData_dMaybe.t_Maybe; f_Dependency_depIdentity : string B_dData_dMaybe.t_Maybe }
and t_Layer = { f_Layer_layerName : string; f_Layer_layerUses : string B_dData_dList.t_List; f_Layer_layerLine : int }
and t_Manifest = { f_Manifest_manifestName : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestMembers : string B_dData_dList.t_List; f_Manifest_manifestIsWorkspace : bool; f_Manifest_manifestExports : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe; f_Manifest_manifestImplicitPrelude : bool; f_Manifest_manifestDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestAppDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestTestDependencies : t_Dependency B_dData_dList.t_List; f_Manifest_manifestPath : string; f_Manifest_manifestDiagFormat : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagMaxErrors : int B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagLang : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagDenyWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestRegistryIndex : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestLayers : t_Layer B_dData_dList.t_List }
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

# 144 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_lookupDepSourceField = (fun (mc0 : string) (mc1 : t_DepSourceField B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((dtb__20).f_DepSourceField_depSourceFieldKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_lookupDepSourceField mc0) dtb__21))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_emptyDepAcc = (fun (alias : string) (line : int) -> { f_DepAcc_depAccAlias = alias; f_DepAcc_depAccPath = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccGit = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccRev = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccUrl = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccHash = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccIdentity = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccTableLine = line })

# 164 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDigitChar = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 167 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isUpperAlphaChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 170 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLowerAlphaChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 173 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sameSection = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__22, dtb__23) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (((B_dClass_dEq.v__x61__x61_ _uctx0) dtb__22) dtb__24) then (((v_sameSection _uctx0) dtb__23) dtb__25) else false)
  | _ -> false
)
  | B_dData_dList.C_List_Nil -> (match mc1 with
  | B_dData_dList.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 135 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_lookupFieldIn = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) (mc2 : t_Field B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__26).f_Field_fieldSection) mc0) then ((dtb__26).f_Field_fieldKey = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else (((v_lookupFieldIn mc0) mc1) dtb__27))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldLine = (fun (_upath : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> 1
  | _ -> failwith "DT: impossible branch"
))

# 184 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawStringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (match dtb__29 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__30) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__30))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 191 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawStringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__31) -> (match dtb__31 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__32) -> (match (Frontend_dToml.v_arrayStrings dtb__32) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (key))) key)
  | B_dData_dMaybe.C_Maybe_Just (dtb__33) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__33))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 201 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawIntField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (match dtb__34 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__35) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__35))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 208 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawBoolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__37) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__37))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 230 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvString = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvString (dtb__38) -> (B_dData_dMaybe.C_Maybe_Just (dtb__38))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 234 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvStringList = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvStringList (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just (dtb__39))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 238 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvInt = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvInt (dtb__40) -> (B_dData_dMaybe.C_Maybe_Just (dtb__40))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 242 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fvBool = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvBool (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (dtb__41))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 263 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_orEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> dtb__42
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_preludeEnabled = (fun (mc0 : bool B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> dtb__43
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 275 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLayersSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (if (dtb__44 = "layers") then (match dtb__45 with
  | B_dData_dList.C_List__x58__x58_ (dtb__46, dtb__47) -> true
  | _ -> false
) else false)
  | _ -> false
))

# 279 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (if (mc0 = dtb__48) then true else ((v_layerSeen mc0) dtb__49))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectLayers = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__50, dtb__51) -> (match dtb__50 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__52; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__53; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__54; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__55 } -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__52) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (if ((v_layerSeen dtb__53) mc2) then (((v_collectLayers mc0) dtb__51) mc2) else (match dtb__54 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__56) -> (match (Frontend_dToml.v_arrayStrings dtb__56) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__55) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__53))) dtb__53)
  | B_dData_dMaybe.C_Maybe_Just (dtb__57) -> ((Base_dCommon.v_bind (((v_collectLayers mc0) dtb__51) (B_dData_dList.C_List__x58__x58_ (dtb__53, mc2)))) (fun (ls : t_Layer B_dData_dList.t_List) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ f_Layer_layerName = dtb__53; f_Layer_layerUses = dtb__57; f_Layer_layerLine = dtb__55 }, ls))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__55) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__53))) dtb__53)
)) else (((v_collectLayers mc0) dtb__51) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesOf = (fun (mc0 : t_Layer B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__58, dtb__59) -> (if ((dtb__58).f_Layer_layerName = mc1) then (dtb__58).f_Layer_layerUses else ((v_layerUsesOf dtb__59) mc1))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 303 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_reachesFrom = (fun (fuel : int) (layers : t_Layer B_dData_dList.t_List) (todo : string B_dContainer_dQueue.t_Queue) (seen : string B_dData_dList.t_List) (target : string) -> (if (fuel <= 0) then false else (let nd_uscrut5 = (B_dContainer_dQueue.v_pop todo) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__60) -> (match dtb__60 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__61; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__62 } -> (if (dtb__61 = target) then true else (if ((v_layerSeen dtb__61) seen) then (((((v_reachesFrom (fuel - 1)) layers) dtb__62) seen) target) else (((((v_reachesFrom (fuel - 1)) layers) ((B_dContainer_dQueue.v_pushAll ((v_layerUsesOf layers) dtb__61)) dtb__62)) (B_dData_dList.C_List__x58__x58_ (dtb__61, seen))) target)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 317 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_layerUsesTotal = (fun (mc0 : t_Layer B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__63, dtb__64) -> ((B_dData_dList.v_length (dtb__63).f_Layer_layerUses) + (v_layerUsesTotal dtb__64))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerVisitBound = (fun (layers : t_Layer B_dData_dList.t_List) -> (((v_layerUsesTotal layers) + (B_dData_dList.v_length layers)) + 1))

# 321 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerHasCycle = (fun (layers : t_Layer B_dData_dList.t_List) (l : t_Layer) -> (((((v_reachesFrom (v_layerVisitBound layers)) layers) (B_dContainer_dQueue.v_fromList ((v_layerUsesOf layers) (l).f_Layer_layerName))) B_dData_dList.C_List_Nil) (l).f_Layer_layerName))

# 349 "Vuna/Compiler/Frontend/Manifest.vuna"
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

# 353 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isDepTableSection = (v_isDepTableSectionFor "dependencies")

# 358 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isLintSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__69, dtb__70) -> (if (dtb__69 = "lint") then true else false)
  | _ -> false
))

# 362 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isTestSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__71, dtb__72) -> (if (dtb__71 = "test") then true else false)
  | _ -> false
))

# 366 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAliasOfSection = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (match dtb__74 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (match dtb__76 with
  | B_dData_dList.C_List_Nil -> dtb__75
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 374 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionHasField = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Field B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__77).f_Field_fieldSection) mc0) then true else ((v_sectionHasField mc0) dtb__78))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 428 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if ((dtb__79).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__80))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (((v_emptyDepAcc alias) line), B_dData_dList.C_List_Nil)))))

# 435 "Vuna/Compiler/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__81, dtb__82) -> (if ((dtb__81).f_DepAcc_depAccAlias = mc0) then (B_dData_dList.C_List__x58__x58_ ((mc1 dtb__81), dtb__82)) else (B_dData_dList.C_List__x58__x58_ (dtb__81, (((v_mapAcc mc0) mc1) dtb__82))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 440 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 443 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 446 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 449 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 452 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 455 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 128 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestSchema = { f_ManifestSchema_schemaFields = (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "name"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "implicit-prelude"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "members"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "modules"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "format"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "max-errors"; f_Field_fieldKind = C_FieldKind_FkInt }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "lang"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "deny-warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "index"; f_Field_fieldKind = C_FieldKind_FkString }, B_dData_dList.C_List_Nil)))))))))))))))))))); f_ManifestSchema_schemaDepKeys = (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "path"; f_DepSourceField_depSourceFieldSet = v_setAccPath }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "git"; f_DepSourceField_depSourceFieldSet = v_setAccGit }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "rev"; f_DepSourceField_depSourceFieldSet = v_setAccRev }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "url"; f_DepSourceField_depSourceFieldSet = v_setAccUrl }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "hash"; f_DepSourceField_depSourceFieldSet = v_setAccHash }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "identity"; f_DepSourceField_depSourceFieldSet = v_setAccIdentity }, B_dData_dList.C_List_Nil)))))))))))) }

# 217 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_readField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((v_lookupFieldIn section) key) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (match (dtb__83).f_Field_fieldKind with
  | C_FieldKind_FkString -> ((Base_dCommon.v_bind ((((v_rawStringField path) section) key) entries)) (fun (v : string B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvString (_heta0)))) v)))))
  | C_FieldKind_FkStringList -> ((Base_dCommon.v_bind ((((v_rawStringListField path) section) key) entries)) (fun (v : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvStringList (_heta0)))) v)))))
  | C_FieldKind_FkInt -> ((Base_dCommon.v_bind ((((v_rawIntField path) section) key) entries)) (fun (v : int B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvInt (_heta0)))) v)))))
  | C_FieldKind_FkBool -> ((Base_dCommon.v_bind ((((v_rawBoolField path) section) key) entries)) (fun (v : bool B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvBool (_heta0)))) v)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["manifest field "; (Base_dLoc.v_joinDots ((B_dData_dList.v_append section) (B_dData_dList.C_List__x58__x58_ (key, B_dData_dList.C_List_Nil)))); " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvString) v))))))

# 250 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvStringList) v))))))

# 255 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvInt) v))))))

# 259 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvBool) v))))))

# 371 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaSectionKnown = (fun (section : string B_dData_dList.t_List) -> ((v_sectionHasField section) (v_manifestSchema).f_ManifestSchema_schemaFields))

# 380 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__84; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__85; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__86; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__87 } -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__84) B_dData_dList.C_List_Nil) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_UnexpectedTopLevelKey (dtb__85))) dtb__85) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__84) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (match dtb__86 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__88) -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__85))) dtb__85)
) else (if (v_isLayersSection dtb__84) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_LayerKeyMustBeQuoted ((Base_dLoc.v_joinDots ((B_dData_dList.v_append dtb__84) (B_dData_dList.C_List__x58__x58_ (dtb__85, B_dData_dList.C_List_Nil))))))) (Base_dLoc.v_joinDots ((B_dData_dList.v_append dtb__84) (B_dData_dList.C_List__x58__x58_ (dtb__85, B_dData_dList.C_List_Nil))))) else (if ((v_isDepTableSectionFor "app-dependencies") dtb__84) then (match ((v_lookupDepSourceField dtb__85) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__85, (v_depAliasOfSection dtb__84)))) dtb__85) (v_depAliasOfSection dtb__84))
  | _ -> failwith "DT: impossible branch"
) else (if ((v_isDepTableSectionFor "test-dependencies") dtb__84) then (match ((v_lookupDepSourceField dtb__85) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__85, (v_depAliasOfSection dtb__84)))) dtb__85) (v_depAliasOfSection dtb__84))
  | _ -> failwith "DT: impossible branch"
) else (if (v_isDepTableSection dtb__84) then (match ((v_lookupDepSourceField dtb__85) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__85, (v_depAliasOfSection dtb__84)))) dtb__85) (v_depAliasOfSection dtb__84))
  | _ -> failwith "DT: impossible branch"
) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__84) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__84) (B_dData_dList.C_List__x58__x58_ ("app-dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__84) (B_dData_dList.C_List__x58__x58_ ("test-dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isLintSection dtb__84) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isTestSection dtb__84) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_schemaSectionKnown dtb__84) then (match (((v_lookupFieldIn dtb__84) dtb__85) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownKey (dtb__85, (Base_dLoc.v_joinDots dtb__84)))) dtb__85) (Base_dLoc.v_joinDots dtb__84))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__87) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSection ((Base_dLoc.v_joinDots dtb__84)))) (Base_dLoc.v_joinDots dtb__84))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 419 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__93, dtb__94) -> (match ((v_checkOneEntry mc0) dtb__93) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__95) -> (Base_dDiagnostic.C_Check_ErrC (dtb__95))
  | Base_dDiagnostic.C_Check_OkC (dtb__96) -> ((v_checkEntries mc0) dtb__94)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 458 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__97) -> (Base_dDiagnostic.C_Check_OkC (dtb__97))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) mc3) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedString (mc1))) mc1)
))

# 464 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (match ((v_lookupDepSourceField key) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__98) -> ((Base_dCommon.v_bind ((((v_stringValueOf path) key) value) line)) (fun (s : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_mapAcc alias) ((dtb__98).f_DepSourceField_depSourceFieldSet s)) ensured)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["dependency source key "; key; " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
)))

# 475 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc3 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__99, dtb__100) -> (match dtb__99 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__101; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__102; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__103; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__104 } -> (if ((v_isDepTableSectionFor mc1) dtb__101) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__101)) dtb__102) dtb__103) dtb__104) mc3) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__105) -> (Base_dDiagnostic.C_Check_ErrC (dtb__105))
  | Base_dDiagnostic.C_Check_OkC (dtb__106) -> ((((v_collectTables mc0) mc1) dtb__100) dtb__106)
  | _ -> failwith "DT: impossible branch"
) else ((((v_collectTables mc0) mc1) dtb__100) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc3))
  | _ -> failwith "DT: impossible branch"
))

# 486 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc3 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__107, dtb__108) -> (match dtb__107 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__109; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__110; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__111; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__112 } -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__109) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil))) then (match dtb__111 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__113) -> ((((v_collectStrings mc0) mc1) dtb__108) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__110; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__113; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__112 }, mc3)))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__112) (Base_dErrorCatalog_dPackage.C_PkgError_DependencyPathNotString (dtb__110))) dtb__110)
) else ((((v_collectStrings mc0) mc1) dtb__108) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 497 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dLoc.v_normalizePath p)))))

# 500 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__114); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__117, dtb__118)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__120)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 535 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__121, dtb__122) -> (match ((v_buildDependency mc0) dtb__121) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__123) -> (Base_dDiagnostic.C_Check_ErrC (dtb__123))
  | Base_dDiagnostic.C_Check_OkC (dtb__124) -> (((v_buildTables mc0) dtb__122) (B_dData_dList.C_List__x58__x58_ (dtb__124, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 564 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depOfString = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__125; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__126; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__127 } -> { f_Dependency_depAlias = dtb__125; f_Dependency_depSource = (v_pathSource dtb__126); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing }
  | _ -> failwith "DT: impossible branch"
))

# 551 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependenciesNamed = (fun (path : string) (name : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match ((((v_collectStrings path) name) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__128) -> (Base_dDiagnostic.C_Check_ErrC (dtb__128))
  | Base_dDiagnostic.C_Check_OkC (dtb__129) -> (match ((((v_collectTables path) name) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__130) -> (Base_dDiagnostic.C_Check_ErrC (dtb__130))
  | Base_dDiagnostic.C_Check_OkC (dtb__131) -> (match (((v_buildTables path) dtb__131) B_dData_dList.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__132) -> (Base_dDiagnostic.C_Check_ErrC (dtb__132))
  | Base_dDiagnostic.C_Check_OkC (dtb__133) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map v_depOfString) dtb__129)) dtb__133)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 542 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "dependencies") entries))

# 545 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectAppDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "app-dependencies") entries))

# 548 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectTestDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "test-dependencies") entries))

# 568 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 571 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__134, dtb__135) -> (if (v_isHexChar dtb__134) then (v_allHex dtb__135) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 576 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (B_dData_dList.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (B_dData_dList.dtp_unpack s)) else false)))

# 583 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__136) -> (if (v_validHashText dtb__136) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_HashMalformed (dtb__136))) dtb__136))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 588 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> (if (v_validHashText dtb__137) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMalformed (dtb__137))) dtb__137))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__138; f_Dependency_depSource = dtb__139; f_Dependency_depHash = dtb__140; f_Dependency_depIdentity = dtb__141 } -> (if (dtb__138 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__141) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__142) -> (Base_dDiagnostic.C_Check_ErrC (dtb__142))
  | Base_dDiagnostic.C_Check_OkC (dtb__143) -> (match dtb__139 with
  | C_DependencySource_DepPath (dtb__144) -> (if (dtb__144 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_EmptyDependencyPath (dtb__138))) dtb__138) else (((v_checkHashForm mc0) dtb__138) dtb__140))
  | C_DependencySource_DepGit (dtb__145, dtb__146) -> (match dtb__140 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_MissingHash (dtb__138))) dtb__138)
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (if (dtb__145 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing (dtb__138))) dtb__138) else (if (dtb__146 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_GitRevRequired (dtb__138))) dtb__138) else (((v_checkHashForm mc0) dtb__138) dtb__140)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__148) -> (match dtb__140 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_MissingHash (dtb__138))) dtb__138)
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (if (dtb__148 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing (dtb__138))) dtb__138) else (((v_checkHashForm mc0) dtb__138) dtb__140))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 612 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__150, dtb__151) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__150)) mc1) then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DuplicateDependency ((v_depAliasOf dtb__150)))) (v_depAliasOf dtb__150)) else (match ((v_validateDependency mc0) dtb__150) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__152) -> (Base_dDiagnostic.C_Check_ErrC (dtb__152))
  | Base_dDiagnostic.C_Check_OkC (dtb__153) -> (((v_validateDepsSeen mc0) (B_dData_dList.C_List__x58__x58_ ((v_depAliasOf dtb__150), mc1))) dtb__151)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 622 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency B_dData_dList.t_List) -> (((v_validateDepsSeen path) B_dData_dList.C_List_Nil) deps))

# 626 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__154) -> (if (if (if (if (dtb__154 = "short") then true else (dtb__154 = "human")) then true else (dtb__154 = "json")) then true else (dtb__154 = "sarif")) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagFormat (dtb__154))) dtb__154))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (if (dtb__155 >= 1) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagMaxErrors ((string_of_int dtb__155)))) (string_of_int dtb__155)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 645 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> (dtb__156 = mc1)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 640 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__158, dtb__159) -> (match dtb__158 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__160; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__161; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__162; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__163 } -> (if ((v_startsWithSection dtb__160) mc1) then true else ((v_sectionPresent dtb__159) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 663 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__164, dtb__165) -> (if ((v_sectionPresent mc1) dtb__164) then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_PackageSectionInWorkspaceRoot (dtb__164))) dtb__164) else (((v_checkRootSections mc0) mc1) dtb__165))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 650 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (B_dData_dBool.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_MissingPackageName) else (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) mc3) B_dData_dList.C_List_Nil) then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (B_dData_dList.C_List__x58__x58_ ("package", (B_dData_dList.C_List__x58__x58_ ("export", (B_dData_dList.C_List__x58__x58_ ("layers", (B_dData_dList.C_List__x58__x58_ ("dependencies", (B_dData_dList.C_List__x58__x58_ ("app-dependencies", (B_dData_dList.C_List__x58__x58_ ("test-dependencies", B_dData_dList.C_List_Nil)))))))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (if (if (v_isLowerAlphaChar dtb__167) then true else (v_isDigitChar dtb__167)) then true else (dtb__167 = 45)) then (v_validPackageChars dtb__168) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 703 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (B_dData_dList.dtp_unpack name)))

# 725 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (if (if (if (v_isUpperAlphaChar dtb__169) then true else (v_isLowerAlphaChar dtb__169)) then true else (v_isDigitChar dtb__169)) then true else (dtb__169 = 95)) then (v_validModuleTail dtb__170) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 721 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (if (v_isUpperAlphaChar dtb__171) then (v_validModuleTail dtb__172) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 718 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (B_dData_dList.dtp_unpack seg)))

# 714 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (if (v_validModuleSegment dtb__173) then (v_validModuleSegments dtb__174) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 711 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dLoc.v_splitOnDot name)))

# 340 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (if (v_validModuleName dtb__175) then ((v_validateLayerTargets mc0) dtb__176) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_LayerInvalidTarget (dtb__175))) dtb__175))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer B_dData_dList.t_List) (mc2 : t_Layer B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (v_validModuleName (dtb__177).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__177).f_Layer_layerUses) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__179) -> (Base_dDiagnostic.C_Check_ErrC (dtb__179))
  | Base_dDiagnostic.C_Check_OkC (dtb__180) -> (if ((v_layerHasCycle mc1) dtb__177) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) (dtb__177).f_Layer_layerLine) (Base_dErrorCatalog_dPackage.C_PkgError_LayerCycle ((dtb__177).f_Layer_layerName))) (dtb__177).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__178))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) (dtb__177).f_Layer_layerLine) (Base_dErrorCatalog_dPackage.C_PkgError_LayerInvalidName ((dtb__177).f_Layer_layerName))) (dtb__177).f_Layer_layerName))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 735 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (if (dtb__181 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc2) Base_dErrorCatalog_dPackage.C_PkgError_EmptyPackageName) else (if (v_validPackageName dtb__181) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc2) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidPackageName (dtb__181))) dtb__181)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiagnostic.C_Check_OkC (0)) else ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc2) Base_dErrorCatalog_dPackage.C_PkgError_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 743 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (if (dtb__182 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyMember) else ((v_validateMembers mc0) dtb__183))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 748 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__184, dtb__185) -> (if (v_validModuleName dtb__184) then ((v_validateModules mc0) dtb__185) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidExportModule (dtb__184))) dtb__184))
  | B_dData_dList.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 753 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__186) -> ((v_validateModules mc0) dtb__186)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 757 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__187; f_Manifest_manifestMembers = dtb__188; f_Manifest_manifestIsWorkspace = dtb__189; f_Manifest_manifestExports = dtb__190; f_Manifest_manifestImplicitPrelude = dtb__191; f_Manifest_manifestDependencies = dtb__192; f_Manifest_manifestAppDependencies = dtb__193; f_Manifest_manifestTestDependencies = dtb__194; f_Manifest_manifestPath = dtb__195; f_Manifest_manifestDiagFormat = dtb__196; f_Manifest_manifestDiagWarnings = dtb__197; f_Manifest_manifestDiagMaxErrors = dtb__198; f_Manifest_manifestDiagLang = dtb__199; f_Manifest_manifestDiagDenyWarnings = dtb__200; f_Manifest_manifestRegistryIndex = dtb__201; f_Manifest_manifestLayers = dtb__202 } -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_validateName dtb__189) dtb__188) dtb__195) dtb__187)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateMembers dtb__195) dtb__188)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateExports dtb__195) dtb__190)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDependencies dtb__195) ((B_dData_dList.v_append dtb__192) dtb__193))) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) (((v_validateLayers dtb__195) dtb__202) dtb__202)) (fun _u -> ((B_dClass_dApplicative.v_pure Base_dDiagnostic.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) { f_Manifest_manifestName = dtb__187; f_Manifest_manifestMembers = dtb__188; f_Manifest_manifestIsWorkspace = dtb__189; f_Manifest_manifestExports = dtb__190; f_Manifest_manifestImplicitPrelude = dtb__191; f_Manifest_manifestDependencies = dtb__192; f_Manifest_manifestAppDependencies = dtb__193; f_Manifest_manifestTestDependencies = dtb__194; f_Manifest_manifestPath = dtb__195; f_Manifest_manifestDiagFormat = dtb__196; f_Manifest_manifestDiagWarnings = dtb__197; f_Manifest_manifestDiagMaxErrors = dtb__198; f_Manifest_manifestDiagLang = dtb__199; f_Manifest_manifestDiagDenyWarnings = dtb__200; f_Manifest_manifestRegistryIndex = dtb__201; f_Manifest_manifestLayers = dtb__202 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 776 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 772 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (if (dtb__203 = 47) then (v_dirResult (B_dData_dList.dtp_pack (B_dData_dList.v_reverse dtb__204))) else (v_dirFromRev dtb__204))
  | B_dData_dList.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 769 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack path))))

# 780 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dLoc.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 784 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__205) -> (if (if (dtb__205 = "en") then true else (dtb__205 = "zh")) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagLang (dtb__205))) dtb__205))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 671 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) (((v_collectLayers path) entries) B_dData_dList.C_List_Nil)) (fun layers -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "name") entries)) (fun name -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "implicit-prelude") entries)) (fun preludeField -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil))) "members") entries)) (fun members -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil))) "modules") entries)) (fun exports -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectAppDependencies path) entries)) (fun appDeps -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectTestDependencies path) entries)) (fun testDeps -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "format") entries)) (fun diagFmt -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_intField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "lang") entries)) (fun diagLang -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil))) "index") entries)) (fun regIndex -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((B_dClass_dApplicative.v_pure Base_dDiagnostic.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestImplicitPrelude = (v_preludeEnabled preludeField); f_Manifest_manifestDependencies = deps; f_Manifest_manifestAppDependencies = appDeps; f_Manifest_manifestTestDependencies = testDeps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers }))))))))))))))))))))))))))))))))))))))))

# 696 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCommon.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((v_buildManifest path) entries))))

# 38 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__206; f_Dependency_depSource = dtb__207; f_Dependency_depHash = dtb__208; f_Dependency_depIdentity = dtb__209 } -> dtb__206
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__210; f_Dependency_depSource = dtb__211; f_Dependency_depHash = dtb__212; f_Dependency_depIdentity = dtb__213 } -> dtb__211
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__214; f_Dependency_depSource = dtb__215; f_Dependency_depHash = dtb__216; f_Dependency_depIdentity = dtb__217 } -> dtb__216
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__218; f_Dependency_depSource = dtb__219; f_Dependency_depHash = dtb__220; f_Dependency_depIdentity = dtb__221 } -> dtb__221
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__222; f_Layer_layerUses = dtb__223; f_Layer_layerLine = dtb__224 } -> dtb__222
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__225; f_Layer_layerUses = dtb__226; f_Layer_layerLine = dtb__227 } -> dtb__226
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__228; f_Layer_layerUses = dtb__229; f_Layer_layerLine = dtb__230 } -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__231; f_Manifest_manifestMembers = dtb__232; f_Manifest_manifestIsWorkspace = dtb__233; f_Manifest_manifestExports = dtb__234; f_Manifest_manifestImplicitPrelude = dtb__235; f_Manifest_manifestDependencies = dtb__236; f_Manifest_manifestAppDependencies = dtb__237; f_Manifest_manifestTestDependencies = dtb__238; f_Manifest_manifestPath = dtb__239; f_Manifest_manifestDiagFormat = dtb__240; f_Manifest_manifestDiagWarnings = dtb__241; f_Manifest_manifestDiagMaxErrors = dtb__242; f_Manifest_manifestDiagLang = dtb__243; f_Manifest_manifestDiagDenyWarnings = dtb__244; f_Manifest_manifestRegistryIndex = dtb__245; f_Manifest_manifestLayers = dtb__246 } -> dtb__231
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__247; f_Manifest_manifestMembers = dtb__248; f_Manifest_manifestIsWorkspace = dtb__249; f_Manifest_manifestExports = dtb__250; f_Manifest_manifestImplicitPrelude = dtb__251; f_Manifest_manifestDependencies = dtb__252; f_Manifest_manifestAppDependencies = dtb__253; f_Manifest_manifestTestDependencies = dtb__254; f_Manifest_manifestPath = dtb__255; f_Manifest_manifestDiagFormat = dtb__256; f_Manifest_manifestDiagWarnings = dtb__257; f_Manifest_manifestDiagMaxErrors = dtb__258; f_Manifest_manifestDiagLang = dtb__259; f_Manifest_manifestDiagDenyWarnings = dtb__260; f_Manifest_manifestRegistryIndex = dtb__261; f_Manifest_manifestLayers = dtb__262 } -> dtb__248
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__263; f_Manifest_manifestMembers = dtb__264; f_Manifest_manifestIsWorkspace = dtb__265; f_Manifest_manifestExports = dtb__266; f_Manifest_manifestImplicitPrelude = dtb__267; f_Manifest_manifestDependencies = dtb__268; f_Manifest_manifestAppDependencies = dtb__269; f_Manifest_manifestTestDependencies = dtb__270; f_Manifest_manifestPath = dtb__271; f_Manifest_manifestDiagFormat = dtb__272; f_Manifest_manifestDiagWarnings = dtb__273; f_Manifest_manifestDiagMaxErrors = dtb__274; f_Manifest_manifestDiagLang = dtb__275; f_Manifest_manifestDiagDenyWarnings = dtb__276; f_Manifest_manifestRegistryIndex = dtb__277; f_Manifest_manifestLayers = dtb__278 } -> dtb__265
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__279; f_Manifest_manifestMembers = dtb__280; f_Manifest_manifestIsWorkspace = dtb__281; f_Manifest_manifestExports = dtb__282; f_Manifest_manifestImplicitPrelude = dtb__283; f_Manifest_manifestDependencies = dtb__284; f_Manifest_manifestAppDependencies = dtb__285; f_Manifest_manifestTestDependencies = dtb__286; f_Manifest_manifestPath = dtb__287; f_Manifest_manifestDiagFormat = dtb__288; f_Manifest_manifestDiagWarnings = dtb__289; f_Manifest_manifestDiagMaxErrors = dtb__290; f_Manifest_manifestDiagLang = dtb__291; f_Manifest_manifestDiagDenyWarnings = dtb__292; f_Manifest_manifestRegistryIndex = dtb__293; f_Manifest_manifestLayers = dtb__294 } -> dtb__282
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestImplicitPrelude = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__295; f_Manifest_manifestMembers = dtb__296; f_Manifest_manifestIsWorkspace = dtb__297; f_Manifest_manifestExports = dtb__298; f_Manifest_manifestImplicitPrelude = dtb__299; f_Manifest_manifestDependencies = dtb__300; f_Manifest_manifestAppDependencies = dtb__301; f_Manifest_manifestTestDependencies = dtb__302; f_Manifest_manifestPath = dtb__303; f_Manifest_manifestDiagFormat = dtb__304; f_Manifest_manifestDiagWarnings = dtb__305; f_Manifest_manifestDiagMaxErrors = dtb__306; f_Manifest_manifestDiagLang = dtb__307; f_Manifest_manifestDiagDenyWarnings = dtb__308; f_Manifest_manifestRegistryIndex = dtb__309; f_Manifest_manifestLayers = dtb__310 } -> dtb__299
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__311; f_Manifest_manifestMembers = dtb__312; f_Manifest_manifestIsWorkspace = dtb__313; f_Manifest_manifestExports = dtb__314; f_Manifest_manifestImplicitPrelude = dtb__315; f_Manifest_manifestDependencies = dtb__316; f_Manifest_manifestAppDependencies = dtb__317; f_Manifest_manifestTestDependencies = dtb__318; f_Manifest_manifestPath = dtb__319; f_Manifest_manifestDiagFormat = dtb__320; f_Manifest_manifestDiagWarnings = dtb__321; f_Manifest_manifestDiagMaxErrors = dtb__322; f_Manifest_manifestDiagLang = dtb__323; f_Manifest_manifestDiagDenyWarnings = dtb__324; f_Manifest_manifestRegistryIndex = dtb__325; f_Manifest_manifestLayers = dtb__326 } -> dtb__316
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestAppDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__327; f_Manifest_manifestMembers = dtb__328; f_Manifest_manifestIsWorkspace = dtb__329; f_Manifest_manifestExports = dtb__330; f_Manifest_manifestImplicitPrelude = dtb__331; f_Manifest_manifestDependencies = dtb__332; f_Manifest_manifestAppDependencies = dtb__333; f_Manifest_manifestTestDependencies = dtb__334; f_Manifest_manifestPath = dtb__335; f_Manifest_manifestDiagFormat = dtb__336; f_Manifest_manifestDiagWarnings = dtb__337; f_Manifest_manifestDiagMaxErrors = dtb__338; f_Manifest_manifestDiagLang = dtb__339; f_Manifest_manifestDiagDenyWarnings = dtb__340; f_Manifest_manifestRegistryIndex = dtb__341; f_Manifest_manifestLayers = dtb__342 } -> dtb__333
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestTestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__343; f_Manifest_manifestMembers = dtb__344; f_Manifest_manifestIsWorkspace = dtb__345; f_Manifest_manifestExports = dtb__346; f_Manifest_manifestImplicitPrelude = dtb__347; f_Manifest_manifestDependencies = dtb__348; f_Manifest_manifestAppDependencies = dtb__349; f_Manifest_manifestTestDependencies = dtb__350; f_Manifest_manifestPath = dtb__351; f_Manifest_manifestDiagFormat = dtb__352; f_Manifest_manifestDiagWarnings = dtb__353; f_Manifest_manifestDiagMaxErrors = dtb__354; f_Manifest_manifestDiagLang = dtb__355; f_Manifest_manifestDiagDenyWarnings = dtb__356; f_Manifest_manifestRegistryIndex = dtb__357; f_Manifest_manifestLayers = dtb__358 } -> dtb__350
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__359; f_Manifest_manifestMembers = dtb__360; f_Manifest_manifestIsWorkspace = dtb__361; f_Manifest_manifestExports = dtb__362; f_Manifest_manifestImplicitPrelude = dtb__363; f_Manifest_manifestDependencies = dtb__364; f_Manifest_manifestAppDependencies = dtb__365; f_Manifest_manifestTestDependencies = dtb__366; f_Manifest_manifestPath = dtb__367; f_Manifest_manifestDiagFormat = dtb__368; f_Manifest_manifestDiagWarnings = dtb__369; f_Manifest_manifestDiagMaxErrors = dtb__370; f_Manifest_manifestDiagLang = dtb__371; f_Manifest_manifestDiagDenyWarnings = dtb__372; f_Manifest_manifestRegistryIndex = dtb__373; f_Manifest_manifestLayers = dtb__374 } -> dtb__367
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__375; f_Manifest_manifestMembers = dtb__376; f_Manifest_manifestIsWorkspace = dtb__377; f_Manifest_manifestExports = dtb__378; f_Manifest_manifestImplicitPrelude = dtb__379; f_Manifest_manifestDependencies = dtb__380; f_Manifest_manifestAppDependencies = dtb__381; f_Manifest_manifestTestDependencies = dtb__382; f_Manifest_manifestPath = dtb__383; f_Manifest_manifestDiagFormat = dtb__384; f_Manifest_manifestDiagWarnings = dtb__385; f_Manifest_manifestDiagMaxErrors = dtb__386; f_Manifest_manifestDiagLang = dtb__387; f_Manifest_manifestDiagDenyWarnings = dtb__388; f_Manifest_manifestRegistryIndex = dtb__389; f_Manifest_manifestLayers = dtb__390 } -> dtb__384
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__391; f_Manifest_manifestMembers = dtb__392; f_Manifest_manifestIsWorkspace = dtb__393; f_Manifest_manifestExports = dtb__394; f_Manifest_manifestImplicitPrelude = dtb__395; f_Manifest_manifestDependencies = dtb__396; f_Manifest_manifestAppDependencies = dtb__397; f_Manifest_manifestTestDependencies = dtb__398; f_Manifest_manifestPath = dtb__399; f_Manifest_manifestDiagFormat = dtb__400; f_Manifest_manifestDiagWarnings = dtb__401; f_Manifest_manifestDiagMaxErrors = dtb__402; f_Manifest_manifestDiagLang = dtb__403; f_Manifest_manifestDiagDenyWarnings = dtb__404; f_Manifest_manifestRegistryIndex = dtb__405; f_Manifest_manifestLayers = dtb__406 } -> dtb__401
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__407; f_Manifest_manifestMembers = dtb__408; f_Manifest_manifestIsWorkspace = dtb__409; f_Manifest_manifestExports = dtb__410; f_Manifest_manifestImplicitPrelude = dtb__411; f_Manifest_manifestDependencies = dtb__412; f_Manifest_manifestAppDependencies = dtb__413; f_Manifest_manifestTestDependencies = dtb__414; f_Manifest_manifestPath = dtb__415; f_Manifest_manifestDiagFormat = dtb__416; f_Manifest_manifestDiagWarnings = dtb__417; f_Manifest_manifestDiagMaxErrors = dtb__418; f_Manifest_manifestDiagLang = dtb__419; f_Manifest_manifestDiagDenyWarnings = dtb__420; f_Manifest_manifestRegistryIndex = dtb__421; f_Manifest_manifestLayers = dtb__422 } -> dtb__418
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__423; f_Manifest_manifestMembers = dtb__424; f_Manifest_manifestIsWorkspace = dtb__425; f_Manifest_manifestExports = dtb__426; f_Manifest_manifestImplicitPrelude = dtb__427; f_Manifest_manifestDependencies = dtb__428; f_Manifest_manifestAppDependencies = dtb__429; f_Manifest_manifestTestDependencies = dtb__430; f_Manifest_manifestPath = dtb__431; f_Manifest_manifestDiagFormat = dtb__432; f_Manifest_manifestDiagWarnings = dtb__433; f_Manifest_manifestDiagMaxErrors = dtb__434; f_Manifest_manifestDiagLang = dtb__435; f_Manifest_manifestDiagDenyWarnings = dtb__436; f_Manifest_manifestRegistryIndex = dtb__437; f_Manifest_manifestLayers = dtb__438 } -> dtb__435
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__439; f_Manifest_manifestMembers = dtb__440; f_Manifest_manifestIsWorkspace = dtb__441; f_Manifest_manifestExports = dtb__442; f_Manifest_manifestImplicitPrelude = dtb__443; f_Manifest_manifestDependencies = dtb__444; f_Manifest_manifestAppDependencies = dtb__445; f_Manifest_manifestTestDependencies = dtb__446; f_Manifest_manifestPath = dtb__447; f_Manifest_manifestDiagFormat = dtb__448; f_Manifest_manifestDiagWarnings = dtb__449; f_Manifest_manifestDiagMaxErrors = dtb__450; f_Manifest_manifestDiagLang = dtb__451; f_Manifest_manifestDiagDenyWarnings = dtb__452; f_Manifest_manifestRegistryIndex = dtb__453; f_Manifest_manifestLayers = dtb__454 } -> dtb__452
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__455; f_Manifest_manifestMembers = dtb__456; f_Manifest_manifestIsWorkspace = dtb__457; f_Manifest_manifestExports = dtb__458; f_Manifest_manifestImplicitPrelude = dtb__459; f_Manifest_manifestDependencies = dtb__460; f_Manifest_manifestAppDependencies = dtb__461; f_Manifest_manifestTestDependencies = dtb__462; f_Manifest_manifestPath = dtb__463; f_Manifest_manifestDiagFormat = dtb__464; f_Manifest_manifestDiagWarnings = dtb__465; f_Manifest_manifestDiagMaxErrors = dtb__466; f_Manifest_manifestDiagLang = dtb__467; f_Manifest_manifestDiagDenyWarnings = dtb__468; f_Manifest_manifestRegistryIndex = dtb__469; f_Manifest_manifestLayers = dtb__470 } -> dtb__469
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__471; f_Manifest_manifestMembers = dtb__472; f_Manifest_manifestIsWorkspace = dtb__473; f_Manifest_manifestExports = dtb__474; f_Manifest_manifestImplicitPrelude = dtb__475; f_Manifest_manifestDependencies = dtb__476; f_Manifest_manifestAppDependencies = dtb__477; f_Manifest_manifestTestDependencies = dtb__478; f_Manifest_manifestPath = dtb__479; f_Manifest_manifestDiagFormat = dtb__480; f_Manifest_manifestDiagWarnings = dtb__481; f_Manifest_manifestDiagMaxErrors = dtb__482; f_Manifest_manifestDiagLang = dtb__483; f_Manifest_manifestDiagDenyWarnings = dtb__484; f_Manifest_manifestRegistryIndex = dtb__485; f_Manifest_manifestLayers = dtb__486 } -> dtb__486
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldSection = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__487; f_Field_fieldKey = dtb__488; f_Field_fieldKind = dtb__489 } -> dtb__487
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKey = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__490; f_Field_fieldKey = dtb__491; f_Field_fieldKind = dtb__492 } -> dtb__491
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKind = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__493; f_Field_fieldKey = dtb__494; f_Field_fieldKind = dtb__495 } -> dtb__495
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldKey = (fun (p : t_DepSourceField) -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__496; f_DepSourceField_depSourceFieldSet = dtb__497 } -> dtb__496
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldSet = (fun p -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__498; f_DepSourceField_depSourceFieldSet = dtb__499 } -> dtb__499
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaFields = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__500; f_ManifestSchema_schemaDepKeys = dtb__501 } -> dtb__500
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaDepKeys = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__502; f_ManifestSchema_schemaDepKeys = dtb__503 } -> dtb__503
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__504; f_DepAcc_depAccPath = dtb__505; f_DepAcc_depAccGit = dtb__506; f_DepAcc_depAccRev = dtb__507; f_DepAcc_depAccUrl = dtb__508; f_DepAcc_depAccHash = dtb__509; f_DepAcc_depAccIdentity = dtb__510; f_DepAcc_depAccTableLine = dtb__511 } -> dtb__504
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__512; f_DepAcc_depAccPath = dtb__513; f_DepAcc_depAccGit = dtb__514; f_DepAcc_depAccRev = dtb__515; f_DepAcc_depAccUrl = dtb__516; f_DepAcc_depAccHash = dtb__517; f_DepAcc_depAccIdentity = dtb__518; f_DepAcc_depAccTableLine = dtb__519 } -> dtb__513
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__520; f_DepAcc_depAccPath = dtb__521; f_DepAcc_depAccGit = dtb__522; f_DepAcc_depAccRev = dtb__523; f_DepAcc_depAccUrl = dtb__524; f_DepAcc_depAccHash = dtb__525; f_DepAcc_depAccIdentity = dtb__526; f_DepAcc_depAccTableLine = dtb__527 } -> dtb__522
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__528; f_DepAcc_depAccPath = dtb__529; f_DepAcc_depAccGit = dtb__530; f_DepAcc_depAccRev = dtb__531; f_DepAcc_depAccUrl = dtb__532; f_DepAcc_depAccHash = dtb__533; f_DepAcc_depAccIdentity = dtb__534; f_DepAcc_depAccTableLine = dtb__535 } -> dtb__531
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__536; f_DepAcc_depAccPath = dtb__537; f_DepAcc_depAccGit = dtb__538; f_DepAcc_depAccRev = dtb__539; f_DepAcc_depAccUrl = dtb__540; f_DepAcc_depAccHash = dtb__541; f_DepAcc_depAccIdentity = dtb__542; f_DepAcc_depAccTableLine = dtb__543 } -> dtb__540
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__544; f_DepAcc_depAccPath = dtb__545; f_DepAcc_depAccGit = dtb__546; f_DepAcc_depAccRev = dtb__547; f_DepAcc_depAccUrl = dtb__548; f_DepAcc_depAccHash = dtb__549; f_DepAcc_depAccIdentity = dtb__550; f_DepAcc_depAccTableLine = dtb__551 } -> dtb__549
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__552; f_DepAcc_depAccPath = dtb__553; f_DepAcc_depAccGit = dtb__554; f_DepAcc_depAccRev = dtb__555; f_DepAcc_depAccUrl = dtb__556; f_DepAcc_depAccHash = dtb__557; f_DepAcc_depAccIdentity = dtb__558; f_DepAcc_depAccTableLine = dtb__559 } -> dtb__558
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__560; f_DepAcc_depAccPath = dtb__561; f_DepAcc_depAccGit = dtb__562; f_DepAcc_depAccRev = dtb__563; f_DepAcc_depAccUrl = dtb__564; f_DepAcc_depAccHash = dtb__565; f_DepAcc_depAccIdentity = dtb__566; f_DepAcc_depAccTableLine = dtb__567 } -> dtb__567
  | _ -> failwith "DT: impossible branch"
))
