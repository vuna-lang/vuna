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
  | Frontend_dToml.C_TomlValue_TStr (dtb__30) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__30))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 191 "Vuna/Compiler/Frontend/Manifest.vuna"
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

# 201 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawIntField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (match dtb__34 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__35) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__35))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 208 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_rawBoolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__37) -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__37))))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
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

# 370 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionHasField = (fun (mc0 : string B_dData_dList.t_List) (mc1 : t_Field B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__75, dtb__76) -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (dtb__75).f_Field_fieldSection) mc0) then true else ((v_sectionHasField mc0) dtb__76))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 422 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__77, dtb__78) -> (if ((dtb__77).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__78))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 426 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (B_dData_dList.C_List__x58__x58_ (((v_emptyDepAcc alias) line), B_dData_dList.C_List_Nil)))))

# 429 "Vuna/Compiler/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__79, dtb__80) -> (if ((dtb__79).f_DepAcc_depAccAlias = mc0) then (B_dData_dList.C_List__x58__x58_ ((mc1 dtb__79), dtb__80)) else (B_dData_dList.C_List__x58__x58_ (dtb__79, (((v_mapAcc mc0) mc1) dtb__80))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 437 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 440 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 443 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 446 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 449 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 128 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestSchema = { f_ManifestSchema_schemaFields = (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "name"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "implicit-prelude"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "members"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "modules"; f_Field_fieldKind = C_FieldKind_FkStringList }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "format"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "max-errors"; f_Field_fieldKind = C_FieldKind_FkInt }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "lang"; f_Field_fieldKind = C_FieldKind_FkString }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "deny-warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (B_dData_dList.C_List__x58__x58_ ({ f_Field_fieldSection = (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil)); f_Field_fieldKey = "index"; f_Field_fieldKind = C_FieldKind_FkString }, B_dData_dList.C_List_Nil)))))))))))))))))))); f_ManifestSchema_schemaDepKeys = (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "path"; f_DepSourceField_depSourceFieldSet = v_setAccPath }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "git"; f_DepSourceField_depSourceFieldSet = v_setAccGit }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "rev"; f_DepSourceField_depSourceFieldSet = v_setAccRev }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "url"; f_DepSourceField_depSourceFieldSet = v_setAccUrl }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "hash"; f_DepSourceField_depSourceFieldSet = v_setAccHash }, (B_dData_dList.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "identity"; f_DepSourceField_depSourceFieldSet = v_setAccIdentity }, B_dData_dList.C_List_Nil)))))))))))) }

# 217 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_readField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match (((v_lookupFieldIn section) key) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__81) -> (match (dtb__81).f_Field_fieldKind with
  | C_FieldKind_FkString -> ((Base_dCommon.v_bind ((((v_rawStringField path) section) key) entries)) (fun (v : string B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvString (_heta0)))) v)))))
  | C_FieldKind_FkStringList -> ((Base_dCommon.v_bind ((((v_rawStringListField path) section) key) entries)) (fun (v : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvStringList (_heta0)))) v)))))
  | C_FieldKind_FkInt -> ((Base_dCommon.v_bind ((((v_rawIntField path) section) key) entries)) (fun (v : int B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvInt (_heta0)))) v)))))
  | C_FieldKind_FkBool -> ((Base_dCommon.v_bind ((((v_rawBoolField path) section) key) entries)) (fun (v : bool B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dClass_dFunctor.v_fmap B_dData_dMaybe.v_Functor_ucb3149af90c98a8e_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvBool (_heta0)))) v)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["manifest field "; (Base_dSource.v_joinDots ((B_dData_dList.v_append section) (B_dData_dList.C_List__x58__x58_ (key, B_dData_dList.C_List_Nil)))); " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
))

# 246 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvString) v))))))

# 250 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvStringList) v))))))

# 255 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvInt) v))))))

# 259 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string B_dData_dList.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvBool) v))))))

# 367 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaSectionKnown = (fun (section : string B_dData_dList.t_List) -> ((v_sectionHasField section) (v_manifestSchema).f_ManifestSchema_schemaFields))

# 376 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__82; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__83; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__84; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__85 } -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__82) B_dData_dList.C_List_Nil) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnexpectedTopLevelKey (dtb__83))) dtb__83) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("layers", B_dData_dList.C_List_Nil))) then (match dtb__84 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__86) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedStringArray (dtb__83))) dtb__83)
) else (if (v_isLayersSection dtb__82) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_LayerKeyMustBeQuoted ((Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__82) (B_dData_dList.C_List__x58__x58_ (dtb__83, B_dData_dList.C_List_Nil))))))) (Base_dSource.v_joinDots ((B_dData_dList.v_append dtb__82) (B_dData_dList.C_List__x58__x58_ (dtb__83, B_dData_dList.C_List_Nil))))) else (if ((v_isDepTableSectionFor "app-dependencies") dtb__82) then (match ((v_lookupDepSourceField dtb__83) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__83, (v_depAliasOfSection dtb__82)))) dtb__83) (v_depAliasOfSection dtb__82))
  | _ -> failwith "DT: impossible branch"
) else (if ((v_isDepTableSectionFor "test-dependencies") dtb__82) then (match ((v_lookupDepSourceField dtb__83) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__83, (v_depAliasOfSection dtb__82)))) dtb__83) (v_depAliasOfSection dtb__82))
  | _ -> failwith "DT: impossible branch"
) else (if (v_isDepTableSection dtb__82) then (match ((v_lookupDepSourceField dtb__83) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__89) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSourceKey (dtb__83, (v_depAliasOfSection dtb__82)))) dtb__83) (v_depAliasOfSection dtb__82))
  | _ -> failwith "DT: impossible branch"
) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("app-dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__82) (B_dData_dList.C_List__x58__x58_ ("test-dependencies", B_dData_dList.C_List_Nil))) then (Base_dDiag.C_Check_OkC (0)) else (if (v_isLintSection dtb__82) then (Base_dDiag.C_Check_OkC (0)) else (if (v_schemaSectionKnown dtb__82) then (match (((v_lookupFieldIn dtb__82) dtb__83) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (Base_dDiag.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dDiagnostics_dPkg.v_pkgAt2 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownKey (dtb__83, (Base_dSource.v_joinDots dtb__82)))) dtb__83) (Base_dSource.v_joinDots dtb__82))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__85) (Base_dDiagnostics_dPkg.C_PkgErr_UnknownSection ((Base_dSource.v_joinDots dtb__82)))) (Base_dSource.v_joinDots dtb__82)))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 413 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__91, dtb__92) -> (match ((v_checkOneEntry mc0) dtb__91) with
  | Base_dDiag.C_Check_ErrC (dtb__93) -> (Base_dDiag.C_Check_ErrC (dtb__93))
  | Base_dDiag.C_Check_OkC (dtb__94) -> ((v_checkEntries mc0) dtb__92)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 452 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__95) -> (Base_dDiag.C_Check_OkC (dtb__95))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) mc3) (Base_dDiagnostics_dPkg.C_PkgErr_ExpectedString (mc1))) mc1)
))

# 458 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc B_dData_dList.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (match ((v_lookupDepSourceField key) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__96) -> ((Base_dCommon.v_bind ((((v_stringValueOf path) key) value) line)) (fun (s : string) -> (Base_dDiag.C_Check_OkC ((((v_mapAcc alias) ((dtb__96).f_DepSourceField_depSourceFieldSet s)) ensured)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["dependency source key "; key; " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
)))

# 469 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc3 : t_DepAcc B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__97, dtb__98) -> (match dtb__97 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__99; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__100; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__101; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__102 } -> (if ((v_isDepTableSectionFor mc1) dtb__99) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__99)) dtb__100) dtb__101) dtb__102) mc3) with
  | Base_dDiag.C_Check_ErrC (dtb__103) -> (Base_dDiag.C_Check_ErrC (dtb__103))
  | Base_dDiag.C_Check_OkC (dtb__104) -> ((((v_collectTables mc0) mc1) dtb__98) dtb__104)
  | _ -> failwith "DT: impossible branch"
) else ((((v_collectTables mc0) mc1) dtb__98) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc3))
  | _ -> failwith "DT: impossible branch"
))

# 480 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc3 : (string, string, int) B_dData_dTuple.t_Tuple3 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__105, dtb__106) -> (match dtb__105 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__107; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__108; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__109; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__110 } -> (if (((v_sameSection B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__107) (B_dData_dList.C_List__x58__x58_ (mc1, B_dData_dList.C_List_Nil))) then (match dtb__109 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__111) -> ((((v_collectStrings mc0) mc1) dtb__106) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__108; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__111; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__110 }, mc3)))
  | _ -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) dtb__110) (Base_dDiagnostics_dPkg.C_PkgErr_DependencyPathNotString (dtb__108))) dtb__108)
) else ((((v_collectStrings mc0) mc1) dtb__106) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 491 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dSource.v_normalizePath p)))))

# 494 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__113) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__114) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__112); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__115, dtb__116)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (Base_dDiag.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__118)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dDiagnostics_dPkg.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 529 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__119, dtb__120) -> (match ((v_buildDependency mc0) dtb__119) with
  | Base_dDiag.C_Check_ErrC (dtb__121) -> (Base_dDiag.C_Check_ErrC (dtb__121))
  | Base_dDiag.C_Check_OkC (dtb__122) -> (((v_buildTables mc0) dtb__120) (B_dData_dList.C_List__x58__x58_ (dtb__122, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 558 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depOfString = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__123; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__124; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__125 } -> { f_Dependency_depAlias = dtb__123; f_Dependency_depSource = (v_pathSource dtb__124); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing }
  | _ -> failwith "DT: impossible branch"
))

# 545 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependenciesNamed = (fun (path : string) (name : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (match ((((v_collectStrings path) name) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__126) -> (Base_dDiag.C_Check_ErrC (dtb__126))
  | Base_dDiag.C_Check_OkC (dtb__127) -> (match ((((v_collectTables path) name) entries) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__128) -> (Base_dDiag.C_Check_ErrC (dtb__128))
  | Base_dDiag.C_Check_OkC (dtb__129) -> (match (((v_buildTables path) dtb__129) B_dData_dList.C_List_Nil) with
  | Base_dDiag.C_Check_ErrC (dtb__130) -> (Base_dDiag.C_Check_ErrC (dtb__130))
  | Base_dDiag.C_Check_OkC (dtb__131) -> (Base_dDiag.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map v_depOfString) dtb__127)) dtb__131)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 536 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "dependencies") entries))

# 539 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectAppDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "app-dependencies") entries))

# 542 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_collectTestDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((v_collectDependenciesNamed path) "test-dependencies") entries))

# 562 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 565 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__132, dtb__133) -> (if (v_isHexChar dtb__132) then (v_allHex dtb__133) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 570 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (B_dData_dList.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (B_dData_dList.dtp_unpack s)) else false)))

# 577 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (if (v_validHashText dtb__134) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_HashMalformed (dtb__134))) dtb__134))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (if (v_validHashText dtb__135) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_IdentityMalformed (dtb__135))) dtb__135))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 587 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__136; f_Dependency_depSource = dtb__137; f_Dependency_depHash = dtb__138; f_Dependency_depIdentity = dtb__139 } -> (if (dtb__136 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__139) with
  | Base_dDiag.C_Check_ErrC (dtb__140) -> (Base_dDiag.C_Check_ErrC (dtb__140))
  | Base_dDiag.C_Check_OkC (dtb__141) -> (match dtb__137 with
  | C_DependencySource_DepPath (dtb__142) -> (if (dtb__142 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_EmptyDependencyPath (dtb__136))) dtb__136) else (((v_checkHashForm mc0) dtb__136) dtb__138))
  | C_DependencySource_DepGit (dtb__143, dtb__144) -> (match dtb__138 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__136))) dtb__136)
  | B_dData_dMaybe.C_Maybe_Just (dtb__145) -> (if (dtb__143 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__136))) dtb__136) else (if (dtb__144 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_GitRevRequired (dtb__136))) dtb__136) else (((v_checkHashForm mc0) dtb__136) dtb__138)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__146) -> (match dtb__138 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_MissingHash (dtb__136))) dtb__136)
  | B_dData_dMaybe.C_Maybe_Just (dtb__147) -> (if (dtb__146 = "") then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DependencySourceMissing (dtb__136))) dtb__136) else (((v_checkHashForm mc0) dtb__136) dtb__138))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 606 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) (mc2 : t_Dependency B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__148, dtb__149) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__148)) mc1) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_DuplicateDependency ((v_depAliasOf dtb__148)))) (v_depAliasOf dtb__148)) else (match ((v_validateDependency mc0) dtb__148) with
  | Base_dDiag.C_Check_ErrC (dtb__150) -> (Base_dDiag.C_Check_ErrC (dtb__150))
  | Base_dDiag.C_Check_OkC (dtb__151) -> (((v_validateDepsSeen mc0) (B_dData_dList.C_List__x58__x58_ ((v_depAliasOf dtb__148), mc1))) dtb__149)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency B_dData_dList.t_List) -> (((v_validateDepsSeen path) B_dData_dList.C_List_Nil) deps))

# 620 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__152) -> (if (if (if (if (dtb__152 = "short") then true else (dtb__152 = "human")) then true else (dtb__152 = "json")) then true else (dtb__152 = "sarif")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagFormat (dtb__152))) dtb__152))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 628 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (if (dtb__153 >= 1) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagMaxErrors ((string_of_int dtb__153)))) (string_of_int dtb__153)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 639 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (dtb__154 = mc1)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 634 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc1 : string) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> (match dtb__156 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__158; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__159; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__160; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__161 } -> (if ((v_startsWithSection dtb__158) mc1) then true else ((v_sectionPresent dtb__157) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 657 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (if ((v_sectionPresent mc1) dtb__162) then (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_PackageSectionInWorkspaceRoot (dtb__162))) dtb__162) else (((v_checkRootSections mc0) mc1) dtb__163))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 644 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (B_dData_dBool.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName) else (if (((B_dClass_dEq.v__x61__x61_ (B_dData_dList.v_Eq_u3a1097edcb32d251_uBase_x36_46_x36_Data_x36_46_x36_List_x36_46_x36_List_ua B_dData_dString.v_Eq_u3a1097edcb32d251_uString)) mc3) B_dData_dList.C_List_Nil) then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (B_dData_dList.C_List__x58__x58_ ("package", (B_dData_dList.C_List__x58__x58_ ("export", (B_dData_dList.C_List__x58__x58_ ("layers", (B_dData_dList.C_List__x58__x58_ ("dependencies", (B_dData_dList.C_List__x58__x58_ ("app-dependencies", (B_dData_dList.C_List__x58__x58_ ("test-dependencies", B_dData_dList.C_List_Nil)))))))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__164) -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 700 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__165, dtb__166) -> (if (if (if (v_isLowerAlphaChar dtb__165) then true else (v_isDigitChar dtb__165)) then true else (dtb__165 = 45)) then (v_validPackageChars dtb__166) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 697 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (B_dData_dList.dtp_unpack name)))

# 719 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (if (if (if (if (v_isUpperAlphaChar dtb__167) then true else (v_isLowerAlphaChar dtb__167)) then true else (v_isDigitChar dtb__167)) then true else (dtb__167 = 95)) then (v_validModuleTail dtb__168) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 715 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if (v_isUpperAlphaChar dtb__169) then (v_validModuleTail dtb__170) else false)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 712 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (B_dData_dList.dtp_unpack seg)))

# 708 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (if (v_validModuleSegment dtb__171) then (v_validModuleSegments dtb__172) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 705 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dSource.v_splitOnDot name)))

# 340 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (if (v_validModuleName dtb__173) then ((v_validateLayerTargets mc0) dtb__174) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidTarget (dtb__173))) dtb__173))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 330 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer B_dData_dList.t_List) (mc2 : t_Layer B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (if (v_validModuleName (dtb__175).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__175).f_Layer_layerUses) with
  | Base_dDiag.C_Check_ErrC (dtb__177) -> (Base_dDiag.C_Check_ErrC (dtb__177))
  | Base_dDiag.C_Check_OkC (dtb__178) -> (if ((v_layerHasCycle mc1) dtb__175) then ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__175).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerCycle ((dtb__175).f_Layer_layerName))) (dtb__175).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__176))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dDiagnostics_dPkg.v_pkgAt1 mc0) (dtb__175).f_Layer_layerLine) (Base_dDiagnostics_dPkg.C_PkgErr_LayerInvalidName ((dtb__175).f_Layer_layerName))) (dtb__175).f_Layer_layerName))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string B_dData_dList.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__179) -> (if (dtb__179 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_EmptyPackageName) else (if (v_validPackageName dtb__179) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc2) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidPackageName (dtb__179))) dtb__179)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiag.C_Check_OkC (0)) else ((Base_dDiagnostics_dPkg.v_pkgPath0 mc2) Base_dDiagnostics_dPkg.C_PkgErr_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 737 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__180, dtb__181) -> (if (dtb__180 = "") then ((Base_dDiagnostics_dPkg.v_pkgPath0 mc0) Base_dDiagnostics_dPkg.C_PkgErr_EmptyMember) else ((v_validateMembers mc0) dtb__181))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 742 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__182, dtb__183) -> (if (v_validModuleName dtb__182) then ((v_validateModules mc0) dtb__183) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidExportModule (dtb__182))) dtb__182))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 747 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> ((v_validateModules mc0) dtb__184)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__185; f_Manifest_manifestMembers = dtb__186; f_Manifest_manifestIsWorkspace = dtb__187; f_Manifest_manifestExports = dtb__188; f_Manifest_manifestImplicitPrelude = dtb__189; f_Manifest_manifestDependencies = dtb__190; f_Manifest_manifestAppDependencies = dtb__191; f_Manifest_manifestTestDependencies = dtb__192; f_Manifest_manifestPath = dtb__193; f_Manifest_manifestDiagFormat = dtb__194; f_Manifest_manifestDiagWarnings = dtb__195; f_Manifest_manifestDiagMaxErrors = dtb__196; f_Manifest_manifestDiagLang = dtb__197; f_Manifest_manifestDiagDenyWarnings = dtb__198; f_Manifest_manifestRegistryIndex = dtb__199; f_Manifest_manifestLayers = dtb__200 } -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateName dtb__187) dtb__186) dtb__193) dtb__185)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateMembers dtb__193) dtb__186)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateExports dtb__193) dtb__188)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDependencies dtb__193) ((B_dData_dList.v_append dtb__190) dtb__191))) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_validateLayers dtb__193) dtb__200) dtb__200)) (fun _u -> ((B_dClass_dApplicative.v_pure Base_dDiag.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = dtb__185; f_Manifest_manifestMembers = dtb__186; f_Manifest_manifestIsWorkspace = dtb__187; f_Manifest_manifestExports = dtb__188; f_Manifest_manifestImplicitPrelude = dtb__189; f_Manifest_manifestDependencies = dtb__190; f_Manifest_manifestAppDependencies = dtb__191; f_Manifest_manifestTestDependencies = dtb__192; f_Manifest_manifestPath = dtb__193; f_Manifest_manifestDiagFormat = dtb__194; f_Manifest_manifestDiagWarnings = dtb__195; f_Manifest_manifestDiagMaxErrors = dtb__196; f_Manifest_manifestDiagLang = dtb__197; f_Manifest_manifestDiagDenyWarnings = dtb__198; f_Manifest_manifestRegistryIndex = dtb__199; f_Manifest_manifestLayers = dtb__200 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 770 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 766 "Vuna/Compiler/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__201, dtb__202) -> (if (dtb__201 = 47) then (v_dirResult (B_dData_dList.dtp_pack (B_dData_dList.v_reverse dtb__202))) else (v_dirFromRev dtb__202))
  | B_dData_dList.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 763 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (B_dData_dList.dtp_unpack path))))

# 774 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dSource.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 778 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__203) -> (if (if (dtb__203 = "en") then true else (dtb__203 = "zh")) then (Base_dDiag.C_Check_OkC (0)) else (((Base_dDiagnostics_dPkg.v_pkgPath1 mc0) (Base_dDiagnostics_dPkg.C_PkgErr_InvalidDiagLang (dtb__203))) dtb__203))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) (((v_collectLayers path) entries) B_dData_dList.C_List_Nil)) (fun layers -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "name") entries)) (fun name -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("package", B_dData_dList.C_List_Nil))) "implicit-prelude") entries)) (fun preludeField -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("workspace", B_dData_dList.C_List_Nil))) "members") entries)) (fun members -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringListField path) (B_dData_dList.C_List__x58__x58_ ("export", B_dData_dList.C_List_Nil))) "modules") entries)) (fun exports -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectAppDependencies path) entries)) (fun appDeps -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_collectTestDependencies path) entries)) (fun testDeps -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "format") entries)) (fun diagFmt -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_intField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "lang") entries)) (fun diagLang -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_boolField path) (B_dData_dList.C_List__x58__x58_ ("diagnostics", B_dData_dList.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((((v_stringField path) (B_dData_dList.C_List__x58__x58_ ("registry", B_dData_dList.C_List_Nil))) "index") entries)) (fun regIndex -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((B_dClass_dMonad.v__x62__x62__x61_ Base_dDiag.v_Monad_u36d5386002e94315_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((B_dClass_dApplicative.v_pure Base_dDiag.v_Applicative_u83f629f6859439d4_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diag_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestImplicitPrelude = (v_preludeEnabled preludeField); f_Manifest_manifestDependencies = deps; f_Manifest_manifestAppDependencies = appDeps; f_Manifest_manifestTestDependencies = testDeps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers }))))))))))))))))))))))))))))))))))))))))

# 690 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCommon.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry B_dData_dList.t_List) -> ((v_buildManifest path) entries))))

# 38 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__204; f_Dependency_depSource = dtb__205; f_Dependency_depHash = dtb__206; f_Dependency_depIdentity = dtb__207 } -> dtb__204
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__208; f_Dependency_depSource = dtb__209; f_Dependency_depHash = dtb__210; f_Dependency_depIdentity = dtb__211 } -> dtb__209
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__212; f_Dependency_depSource = dtb__213; f_Dependency_depHash = dtb__214; f_Dependency_depIdentity = dtb__215 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__216; f_Dependency_depSource = dtb__217; f_Dependency_depHash = dtb__218; f_Dependency_depIdentity = dtb__219 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 65 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__220; f_Layer_layerUses = dtb__221; f_Layer_layerLine = dtb__222 } -> dtb__220
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__223; f_Layer_layerUses = dtb__224; f_Layer_layerLine = dtb__225 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__226; f_Layer_layerUses = dtb__227; f_Layer_layerLine = dtb__228 } -> dtb__228
  | _ -> failwith "DT: impossible branch"
))

# 70 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__229; f_Manifest_manifestMembers = dtb__230; f_Manifest_manifestIsWorkspace = dtb__231; f_Manifest_manifestExports = dtb__232; f_Manifest_manifestImplicitPrelude = dtb__233; f_Manifest_manifestDependencies = dtb__234; f_Manifest_manifestAppDependencies = dtb__235; f_Manifest_manifestTestDependencies = dtb__236; f_Manifest_manifestPath = dtb__237; f_Manifest_manifestDiagFormat = dtb__238; f_Manifest_manifestDiagWarnings = dtb__239; f_Manifest_manifestDiagMaxErrors = dtb__240; f_Manifest_manifestDiagLang = dtb__241; f_Manifest_manifestDiagDenyWarnings = dtb__242; f_Manifest_manifestRegistryIndex = dtb__243; f_Manifest_manifestLayers = dtb__244 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__245; f_Manifest_manifestMembers = dtb__246; f_Manifest_manifestIsWorkspace = dtb__247; f_Manifest_manifestExports = dtb__248; f_Manifest_manifestImplicitPrelude = dtb__249; f_Manifest_manifestDependencies = dtb__250; f_Manifest_manifestAppDependencies = dtb__251; f_Manifest_manifestTestDependencies = dtb__252; f_Manifest_manifestPath = dtb__253; f_Manifest_manifestDiagFormat = dtb__254; f_Manifest_manifestDiagWarnings = dtb__255; f_Manifest_manifestDiagMaxErrors = dtb__256; f_Manifest_manifestDiagLang = dtb__257; f_Manifest_manifestDiagDenyWarnings = dtb__258; f_Manifest_manifestRegistryIndex = dtb__259; f_Manifest_manifestLayers = dtb__260 } -> dtb__246
  | _ -> failwith "DT: impossible branch"
))

# 73 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__261; f_Manifest_manifestMembers = dtb__262; f_Manifest_manifestIsWorkspace = dtb__263; f_Manifest_manifestExports = dtb__264; f_Manifest_manifestImplicitPrelude = dtb__265; f_Manifest_manifestDependencies = dtb__266; f_Manifest_manifestAppDependencies = dtb__267; f_Manifest_manifestTestDependencies = dtb__268; f_Manifest_manifestPath = dtb__269; f_Manifest_manifestDiagFormat = dtb__270; f_Manifest_manifestDiagWarnings = dtb__271; f_Manifest_manifestDiagMaxErrors = dtb__272; f_Manifest_manifestDiagLang = dtb__273; f_Manifest_manifestDiagDenyWarnings = dtb__274; f_Manifest_manifestRegistryIndex = dtb__275; f_Manifest_manifestLayers = dtb__276 } -> dtb__263
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__277; f_Manifest_manifestMembers = dtb__278; f_Manifest_manifestIsWorkspace = dtb__279; f_Manifest_manifestExports = dtb__280; f_Manifest_manifestImplicitPrelude = dtb__281; f_Manifest_manifestDependencies = dtb__282; f_Manifest_manifestAppDependencies = dtb__283; f_Manifest_manifestTestDependencies = dtb__284; f_Manifest_manifestPath = dtb__285; f_Manifest_manifestDiagFormat = dtb__286; f_Manifest_manifestDiagWarnings = dtb__287; f_Manifest_manifestDiagMaxErrors = dtb__288; f_Manifest_manifestDiagLang = dtb__289; f_Manifest_manifestDiagDenyWarnings = dtb__290; f_Manifest_manifestRegistryIndex = dtb__291; f_Manifest_manifestLayers = dtb__292 } -> dtb__280
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestImplicitPrelude = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__293; f_Manifest_manifestMembers = dtb__294; f_Manifest_manifestIsWorkspace = dtb__295; f_Manifest_manifestExports = dtb__296; f_Manifest_manifestImplicitPrelude = dtb__297; f_Manifest_manifestDependencies = dtb__298; f_Manifest_manifestAppDependencies = dtb__299; f_Manifest_manifestTestDependencies = dtb__300; f_Manifest_manifestPath = dtb__301; f_Manifest_manifestDiagFormat = dtb__302; f_Manifest_manifestDiagWarnings = dtb__303; f_Manifest_manifestDiagMaxErrors = dtb__304; f_Manifest_manifestDiagLang = dtb__305; f_Manifest_manifestDiagDenyWarnings = dtb__306; f_Manifest_manifestRegistryIndex = dtb__307; f_Manifest_manifestLayers = dtb__308 } -> dtb__297
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__309; f_Manifest_manifestMembers = dtb__310; f_Manifest_manifestIsWorkspace = dtb__311; f_Manifest_manifestExports = dtb__312; f_Manifest_manifestImplicitPrelude = dtb__313; f_Manifest_manifestDependencies = dtb__314; f_Manifest_manifestAppDependencies = dtb__315; f_Manifest_manifestTestDependencies = dtb__316; f_Manifest_manifestPath = dtb__317; f_Manifest_manifestDiagFormat = dtb__318; f_Manifest_manifestDiagWarnings = dtb__319; f_Manifest_manifestDiagMaxErrors = dtb__320; f_Manifest_manifestDiagLang = dtb__321; f_Manifest_manifestDiagDenyWarnings = dtb__322; f_Manifest_manifestRegistryIndex = dtb__323; f_Manifest_manifestLayers = dtb__324 } -> dtb__314
  | _ -> failwith "DT: impossible branch"
))

# 79 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestAppDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__325; f_Manifest_manifestMembers = dtb__326; f_Manifest_manifestIsWorkspace = dtb__327; f_Manifest_manifestExports = dtb__328; f_Manifest_manifestImplicitPrelude = dtb__329; f_Manifest_manifestDependencies = dtb__330; f_Manifest_manifestAppDependencies = dtb__331; f_Manifest_manifestTestDependencies = dtb__332; f_Manifest_manifestPath = dtb__333; f_Manifest_manifestDiagFormat = dtb__334; f_Manifest_manifestDiagWarnings = dtb__335; f_Manifest_manifestDiagMaxErrors = dtb__336; f_Manifest_manifestDiagLang = dtb__337; f_Manifest_manifestDiagDenyWarnings = dtb__338; f_Manifest_manifestRegistryIndex = dtb__339; f_Manifest_manifestLayers = dtb__340 } -> dtb__331
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestTestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__341; f_Manifest_manifestMembers = dtb__342; f_Manifest_manifestIsWorkspace = dtb__343; f_Manifest_manifestExports = dtb__344; f_Manifest_manifestImplicitPrelude = dtb__345; f_Manifest_manifestDependencies = dtb__346; f_Manifest_manifestAppDependencies = dtb__347; f_Manifest_manifestTestDependencies = dtb__348; f_Manifest_manifestPath = dtb__349; f_Manifest_manifestDiagFormat = dtb__350; f_Manifest_manifestDiagWarnings = dtb__351; f_Manifest_manifestDiagMaxErrors = dtb__352; f_Manifest_manifestDiagLang = dtb__353; f_Manifest_manifestDiagDenyWarnings = dtb__354; f_Manifest_manifestRegistryIndex = dtb__355; f_Manifest_manifestLayers = dtb__356 } -> dtb__348
  | _ -> failwith "DT: impossible branch"
))

# 82 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__357; f_Manifest_manifestMembers = dtb__358; f_Manifest_manifestIsWorkspace = dtb__359; f_Manifest_manifestExports = dtb__360; f_Manifest_manifestImplicitPrelude = dtb__361; f_Manifest_manifestDependencies = dtb__362; f_Manifest_manifestAppDependencies = dtb__363; f_Manifest_manifestTestDependencies = dtb__364; f_Manifest_manifestPath = dtb__365; f_Manifest_manifestDiagFormat = dtb__366; f_Manifest_manifestDiagWarnings = dtb__367; f_Manifest_manifestDiagMaxErrors = dtb__368; f_Manifest_manifestDiagLang = dtb__369; f_Manifest_manifestDiagDenyWarnings = dtb__370; f_Manifest_manifestRegistryIndex = dtb__371; f_Manifest_manifestLayers = dtb__372 } -> dtb__365
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__373; f_Manifest_manifestMembers = dtb__374; f_Manifest_manifestIsWorkspace = dtb__375; f_Manifest_manifestExports = dtb__376; f_Manifest_manifestImplicitPrelude = dtb__377; f_Manifest_manifestDependencies = dtb__378; f_Manifest_manifestAppDependencies = dtb__379; f_Manifest_manifestTestDependencies = dtb__380; f_Manifest_manifestPath = dtb__381; f_Manifest_manifestDiagFormat = dtb__382; f_Manifest_manifestDiagWarnings = dtb__383; f_Manifest_manifestDiagMaxErrors = dtb__384; f_Manifest_manifestDiagLang = dtb__385; f_Manifest_manifestDiagDenyWarnings = dtb__386; f_Manifest_manifestRegistryIndex = dtb__387; f_Manifest_manifestLayers = dtb__388 } -> dtb__382
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__389; f_Manifest_manifestMembers = dtb__390; f_Manifest_manifestIsWorkspace = dtb__391; f_Manifest_manifestExports = dtb__392; f_Manifest_manifestImplicitPrelude = dtb__393; f_Manifest_manifestDependencies = dtb__394; f_Manifest_manifestAppDependencies = dtb__395; f_Manifest_manifestTestDependencies = dtb__396; f_Manifest_manifestPath = dtb__397; f_Manifest_manifestDiagFormat = dtb__398; f_Manifest_manifestDiagWarnings = dtb__399; f_Manifest_manifestDiagMaxErrors = dtb__400; f_Manifest_manifestDiagLang = dtb__401; f_Manifest_manifestDiagDenyWarnings = dtb__402; f_Manifest_manifestRegistryIndex = dtb__403; f_Manifest_manifestLayers = dtb__404 } -> dtb__399
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__405; f_Manifest_manifestMembers = dtb__406; f_Manifest_manifestIsWorkspace = dtb__407; f_Manifest_manifestExports = dtb__408; f_Manifest_manifestImplicitPrelude = dtb__409; f_Manifest_manifestDependencies = dtb__410; f_Manifest_manifestAppDependencies = dtb__411; f_Manifest_manifestTestDependencies = dtb__412; f_Manifest_manifestPath = dtb__413; f_Manifest_manifestDiagFormat = dtb__414; f_Manifest_manifestDiagWarnings = dtb__415; f_Manifest_manifestDiagMaxErrors = dtb__416; f_Manifest_manifestDiagLang = dtb__417; f_Manifest_manifestDiagDenyWarnings = dtb__418; f_Manifest_manifestRegistryIndex = dtb__419; f_Manifest_manifestLayers = dtb__420 } -> dtb__416
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__421; f_Manifest_manifestMembers = dtb__422; f_Manifest_manifestIsWorkspace = dtb__423; f_Manifest_manifestExports = dtb__424; f_Manifest_manifestImplicitPrelude = dtb__425; f_Manifest_manifestDependencies = dtb__426; f_Manifest_manifestAppDependencies = dtb__427; f_Manifest_manifestTestDependencies = dtb__428; f_Manifest_manifestPath = dtb__429; f_Manifest_manifestDiagFormat = dtb__430; f_Manifest_manifestDiagWarnings = dtb__431; f_Manifest_manifestDiagMaxErrors = dtb__432; f_Manifest_manifestDiagLang = dtb__433; f_Manifest_manifestDiagDenyWarnings = dtb__434; f_Manifest_manifestRegistryIndex = dtb__435; f_Manifest_manifestLayers = dtb__436 } -> dtb__433
  | _ -> failwith "DT: impossible branch"
))

# 88 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__437; f_Manifest_manifestMembers = dtb__438; f_Manifest_manifestIsWorkspace = dtb__439; f_Manifest_manifestExports = dtb__440; f_Manifest_manifestImplicitPrelude = dtb__441; f_Manifest_manifestDependencies = dtb__442; f_Manifest_manifestAppDependencies = dtb__443; f_Manifest_manifestTestDependencies = dtb__444; f_Manifest_manifestPath = dtb__445; f_Manifest_manifestDiagFormat = dtb__446; f_Manifest_manifestDiagWarnings = dtb__447; f_Manifest_manifestDiagMaxErrors = dtb__448; f_Manifest_manifestDiagLang = dtb__449; f_Manifest_manifestDiagDenyWarnings = dtb__450; f_Manifest_manifestRegistryIndex = dtb__451; f_Manifest_manifestLayers = dtb__452 } -> dtb__450
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__453; f_Manifest_manifestMembers = dtb__454; f_Manifest_manifestIsWorkspace = dtb__455; f_Manifest_manifestExports = dtb__456; f_Manifest_manifestImplicitPrelude = dtb__457; f_Manifest_manifestDependencies = dtb__458; f_Manifest_manifestAppDependencies = dtb__459; f_Manifest_manifestTestDependencies = dtb__460; f_Manifest_manifestPath = dtb__461; f_Manifest_manifestDiagFormat = dtb__462; f_Manifest_manifestDiagWarnings = dtb__463; f_Manifest_manifestDiagMaxErrors = dtb__464; f_Manifest_manifestDiagLang = dtb__465; f_Manifest_manifestDiagDenyWarnings = dtb__466; f_Manifest_manifestRegistryIndex = dtb__467; f_Manifest_manifestLayers = dtb__468 } -> dtb__467
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__469; f_Manifest_manifestMembers = dtb__470; f_Manifest_manifestIsWorkspace = dtb__471; f_Manifest_manifestExports = dtb__472; f_Manifest_manifestImplicitPrelude = dtb__473; f_Manifest_manifestDependencies = dtb__474; f_Manifest_manifestAppDependencies = dtb__475; f_Manifest_manifestTestDependencies = dtb__476; f_Manifest_manifestPath = dtb__477; f_Manifest_manifestDiagFormat = dtb__478; f_Manifest_manifestDiagWarnings = dtb__479; f_Manifest_manifestDiagMaxErrors = dtb__480; f_Manifest_manifestDiagLang = dtb__481; f_Manifest_manifestDiagDenyWarnings = dtb__482; f_Manifest_manifestRegistryIndex = dtb__483; f_Manifest_manifestLayers = dtb__484 } -> dtb__484
  | _ -> failwith "DT: impossible branch"
))

# 114 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldSection = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__485; f_Field_fieldKey = dtb__486; f_Field_fieldKind = dtb__487 } -> dtb__485
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKey = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__488; f_Field_fieldKey = dtb__489; f_Field_fieldKind = dtb__490 } -> dtb__489
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_fieldKind = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__491; f_Field_fieldKey = dtb__492; f_Field_fieldKind = dtb__493 } -> dtb__493
  | _ -> failwith "DT: impossible branch"
))

# 120 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldKey = (fun (p : t_DepSourceField) -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__494; f_DepSourceField_depSourceFieldSet = dtb__495 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depSourceFieldSet = (fun p -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__496; f_DepSourceField_depSourceFieldSet = dtb__497 } -> dtb__497
  | _ -> failwith "DT: impossible branch"
))

# 124 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaFields = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__498; f_ManifestSchema_schemaDepKeys = dtb__499 } -> dtb__498
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_schemaDepKeys = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__500; f_ManifestSchema_schemaDepKeys = dtb__501 } -> dtb__501
  | _ -> failwith "DT: impossible branch"
))

# 150 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__502; f_DepAcc_depAccPath = dtb__503; f_DepAcc_depAccGit = dtb__504; f_DepAcc_depAccRev = dtb__505; f_DepAcc_depAccUrl = dtb__506; f_DepAcc_depAccHash = dtb__507; f_DepAcc_depAccIdentity = dtb__508; f_DepAcc_depAccTableLine = dtb__509 } -> dtb__502
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__510; f_DepAcc_depAccPath = dtb__511; f_DepAcc_depAccGit = dtb__512; f_DepAcc_depAccRev = dtb__513; f_DepAcc_depAccUrl = dtb__514; f_DepAcc_depAccHash = dtb__515; f_DepAcc_depAccIdentity = dtb__516; f_DepAcc_depAccTableLine = dtb__517 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__518; f_DepAcc_depAccPath = dtb__519; f_DepAcc_depAccGit = dtb__520; f_DepAcc_depAccRev = dtb__521; f_DepAcc_depAccUrl = dtb__522; f_DepAcc_depAccHash = dtb__523; f_DepAcc_depAccIdentity = dtb__524; f_DepAcc_depAccTableLine = dtb__525 } -> dtb__520
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__526; f_DepAcc_depAccPath = dtb__527; f_DepAcc_depAccGit = dtb__528; f_DepAcc_depAccRev = dtb__529; f_DepAcc_depAccUrl = dtb__530; f_DepAcc_depAccHash = dtb__531; f_DepAcc_depAccIdentity = dtb__532; f_DepAcc_depAccTableLine = dtb__533 } -> dtb__529
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__534; f_DepAcc_depAccPath = dtb__535; f_DepAcc_depAccGit = dtb__536; f_DepAcc_depAccRev = dtb__537; f_DepAcc_depAccUrl = dtb__538; f_DepAcc_depAccHash = dtb__539; f_DepAcc_depAccIdentity = dtb__540; f_DepAcc_depAccTableLine = dtb__541 } -> dtb__538
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__542; f_DepAcc_depAccPath = dtb__543; f_DepAcc_depAccGit = dtb__544; f_DepAcc_depAccRev = dtb__545; f_DepAcc_depAccUrl = dtb__546; f_DepAcc_depAccHash = dtb__547; f_DepAcc_depAccIdentity = dtb__548; f_DepAcc_depAccTableLine = dtb__549 } -> dtb__547
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__550; f_DepAcc_depAccPath = dtb__551; f_DepAcc_depAccGit = dtb__552; f_DepAcc_depAccRev = dtb__553; f_DepAcc_depAccUrl = dtb__554; f_DepAcc_depAccHash = dtb__555; f_DepAcc_depAccIdentity = dtb__556; f_DepAcc_depAccTableLine = dtb__557 } -> dtb__556
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vuna/Compiler/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__558; f_DepAcc_depAccPath = dtb__559; f_DepAcc_depAccGit = dtb__560; f_DepAcc_depAccRev = dtb__561; f_DepAcc_depAccUrl = dtb__562; f_DepAcc_depAccHash = dtb__563; f_DepAcc_depAccIdentity = dtb__564; f_DepAcc_depAccTableLine = dtb__565 } -> dtb__565
  | _ -> failwith "DT: impossible branch"
))
