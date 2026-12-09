open Vuna_runtime
type t_DependencySource = C_DependencySource_DepPath of (string) | C_DependencySource_DepGit of (string) * (string) | C_DependencySource_DepUrl of (string)
and t_Dependency = { f_Dependency_depAlias : string; f_Dependency_depSource : t_DependencySource; f_Dependency_depHash : string B_dData_dMaybe.t_Maybe; f_Dependency_depIdentity : string B_dData_dMaybe.t_Maybe }
and t_Layer = { f_Layer_layerName : string; f_Layer_layerUses : string Core.t_List; f_Layer_layerLine : int }
and t_Manifest = { f_Manifest_manifestName : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestMembers : string Core.t_List; f_Manifest_manifestIsWorkspace : bool; f_Manifest_manifestExports : string Core.t_List B_dData_dMaybe.t_Maybe; f_Manifest_manifestDependencies : t_Dependency Core.t_List; f_Manifest_manifestAppDependencies : t_Dependency Core.t_List; f_Manifest_manifestTestDependencies : t_Dependency Core.t_List; f_Manifest_manifestPath : string; f_Manifest_manifestDiagFormat : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagMaxErrors : int B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagLang : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestDiagDenyWarnings : bool B_dData_dMaybe.t_Maybe; f_Manifest_manifestRegistryIndex : string B_dData_dMaybe.t_Maybe; f_Manifest_manifestLayers : t_Layer Core.t_List; f_Manifest_manifestCheckRules : (string, string) B_dData_dTuple.t_Tuple2 Core.t_List }
and t_FieldKind = C_FieldKind_FkString | C_FieldKind_FkStringList | C_FieldKind_FkInt | C_FieldKind_FkBool
and t_FieldValue = C_FieldValue_FvString of (string) | C_FieldValue_FvStringList of (string Core.t_List) | C_FieldValue_FvInt of (int) | C_FieldValue_FvBool of (bool)
and t_Field = { f_Field_fieldSection : string Core.t_List; f_Field_fieldKey : string; f_Field_fieldKind : t_FieldKind }
and t_DepSourceField = { f_DepSourceField_depSourceFieldKey : string; f_DepSourceField_depSourceFieldSet : (string) -> (t_DepAcc) -> t_DepAcc }
and t_ManifestSchema = { f_ManifestSchema_schemaFields : t_Field Core.t_List; f_ManifestSchema_schemaDepKeys : t_DepSourceField Core.t_List }
and t_DepAcc = { f_DepAcc_depAccAlias : string; f_DepAcc_depAccPath : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccGit : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccRev : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccUrl : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccHash : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccIdentity : string B_dData_dMaybe.t_Maybe; f_DepAcc_depAccTableLine : int }

# 45 "Vunac/Frontend/Manifest.vuna"
let v_depAliasOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__0; f_Dependency_depSource = dtb__1; f_Dependency_depHash = dtb__2; f_Dependency_depIdentity = dtb__3 } -> dtb__0
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vunac/Frontend/Manifest.vuna"
let v_depSourceOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__4; f_Dependency_depSource = dtb__5; f_Dependency_depHash = dtb__6; f_Dependency_depIdentity = dtb__7 } -> dtb__5
  | _ -> failwith "DT: impossible branch"
))

# 51 "Vunac/Frontend/Manifest.vuna"
let v_depHashOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__8; f_Dependency_depSource = dtb__9; f_Dependency_depHash = dtb__10; f_Dependency_depIdentity = dtb__11 } -> dtb__10
  | _ -> failwith "DT: impossible branch"
))

# 54 "Vunac/Frontend/Manifest.vuna"
let v_depIdentityOf = (fun (mc0 : t_Dependency) -> (match mc0 with
  | { f_Dependency_depAlias = dtb__12; f_Dependency_depSource = dtb__13; f_Dependency_depHash = dtb__14; f_Dependency_depIdentity = dtb__15 } -> dtb__15
  | _ -> failwith "DT: impossible branch"
))

# 61 "Vunac/Frontend/Manifest.vuna"
let v_depSourceText = (fun (mc0 : t_DependencySource) -> (match mc0 with
  | C_DependencySource_DepUrl (dtb__16) -> ("url:" ^ dtb__16)
  | C_DependencySource_DepGit (dtb__17, dtb__18) -> (String.concat "" ["git:"; dtb__17; "@"; dtb__18])
  | C_DependencySource_DepPath (dtb__19) -> ("path:" ^ dtb__19)
  | _ -> failwith "DT: impossible branch"
))

# 145 "Vunac/Frontend/Manifest.vuna"
let rec v_lookupDepSourceField = (fun (mc0 : string) (mc1 : t_DepSourceField Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((dtb__20).f_DepSourceField_depSourceFieldKey = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__20)) else ((v_lookupDepSourceField mc0) dtb__21))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vunac/Frontend/Manifest.vuna"
let v_emptyDepAcc = (fun (alias : string) (line : int) -> { f_DepAcc_depAccAlias = alias; f_DepAcc_depAccPath = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccGit = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccRev = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccUrl = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccHash = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccIdentity = B_dData_dMaybe.C_Maybe_Nothing; f_DepAcc_depAccTableLine = line })

# 165 "Vunac/Frontend/Manifest.vuna"
let v_isDigitChar = (fun (c : int) -> (if (c >= 48) then (c <= 57) else false))

# 168 "Vunac/Frontend/Manifest.vuna"
let v_isUpperAlphaChar = (fun (c : int) -> (if (c >= 65) then (c <= 90) else false))

# 171 "Vunac/Frontend/Manifest.vuna"
let v_isLowerAlphaChar = (fun (c : int) -> (if (c >= 97) then (c <= 122) else false))

# 174 "Vunac/Frontend/Manifest.vuna"
let rec v_sameSection = (fun _uctx0 mc0 mc1 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__22, dtb__23) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__24, dtb__25) -> (if (((Core.v__x61__x61_ _uctx0) dtb__22) dtb__24) then (((v_sameSection _uctx0) dtb__23) dtb__25) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 136 "Vunac/Frontend/Manifest.vuna"
let rec v_lookupFieldIn = (fun (mc0 : string Core.t_List) (mc1 : string) (mc2 : t_Field Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__26, dtb__27) -> (if (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__26).f_Field_fieldSection) mc0) then ((dtb__26).f_Field_fieldKey = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__26)) else (((v_lookupFieldIn mc0) mc1) dtb__27))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vunac/Frontend/Manifest.vuna"
let v_fieldLine = (fun (_upath : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (match (((Frontend_dToml.v_lookupEntryLine section) key) entries) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__28) -> dtb__28
  | B_dData_dMaybe.C_Maybe_Nothing -> 1
  | _ -> failwith "DT: impossible branch"
))

# 185 "Vunac/Frontend/Manifest.vuna"
let v_rawStringField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (match dtb__29 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__30) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__30))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedString (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 192 "Vunac/Frontend/Manifest.vuna"
let v_rawStringListField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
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

# 202 "Vunac/Frontend/Manifest.vuna"
let v_rawIntField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> (match dtb__34 with
  | Frontend_dToml.C_TomlValue_TInt (dtb__35) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__35))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedInt (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 209 "Vunac/Frontend/Manifest.vuna"
let v_rawBoolField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (let nd_uscrut4 = (((Frontend_dToml.v_lookupEntry section) key) entries) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__36) -> (match dtb__36 with
  | Frontend_dToml.C_TomlValue_TBool (dtb__37) -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just (dtb__37))))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) ((((v_fieldLine path) section) key) entries)) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedBool (key))) key)
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 231 "Vunac/Frontend/Manifest.vuna"
let v_fvString = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvString (dtb__38) -> (B_dData_dMaybe.C_Maybe_Just (dtb__38))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 235 "Vunac/Frontend/Manifest.vuna"
let v_fvStringList = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvStringList (dtb__39) -> (B_dData_dMaybe.C_Maybe_Just (dtb__39))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 239 "Vunac/Frontend/Manifest.vuna"
let v_fvInt = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvInt (dtb__40) -> (B_dData_dMaybe.C_Maybe_Just (dtb__40))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 243 "Vunac/Frontend/Manifest.vuna"
let v_fvBool = (fun (mc0 : t_FieldValue) -> (match mc0 with
  | C_FieldValue_FvBool (dtb__41) -> (B_dData_dMaybe.C_Maybe_Just (dtb__41))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 264 "Vunac/Frontend/Manifest.vuna"
let v_orEmptyList = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> dtb__42
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 271 "Vunac/Frontend/Manifest.vuna"
let v_isLayersSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__43, dtb__44) -> (if (dtb__43 = "layers") then (match dtb__44 with
  | Core.C_List__x58__x58_ (dtb__45, dtb__46) -> true
  | _ -> false
) else false)
  | _ -> false
))

# 275 "Vunac/Frontend/Manifest.vuna"
let rec v_layerSeen = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__47, dtb__48) -> (if (mc0 = dtb__47) then true else ((v_layerSeen mc0) dtb__48))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vunac/Frontend/Manifest.vuna"
let rec v_collectLayers = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) (mc2 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__49, dtb__50) -> (match dtb__49 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__51; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__52; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__53; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__54 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__51) (Core.C_List__x58__x58_ ("layers", Core.C_List_Nil))) then (if ((v_layerSeen dtb__52) mc2) then (((v_collectLayers mc0) dtb__50) mc2) else (match dtb__53 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__55) -> (match (Frontend_dToml.v_arrayStrings dtb__55) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__54) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__52))) dtb__52)
  | B_dData_dMaybe.C_Maybe_Just (dtb__56) -> ((Base_dCheck.v_bind (((v_collectLayers mc0) dtb__50) (Core.C_List__x58__x58_ (dtb__52, mc2)))) (fun (ls : t_Layer Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ f_Layer_layerName = dtb__52; f_Layer_layerUses = dtb__56; f_Layer_layerLine = dtb__54 }, ls))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__54) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__52))) dtb__52)
)) else (((v_collectLayers mc0) dtb__50) mc2))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 295 "Vunac/Frontend/Manifest.vuna"
let rec v_layerUsesOf = (fun (mc0 : t_Layer Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__57, dtb__58) -> (if ((dtb__57).f_Layer_layerName = mc1) then (dtb__57).f_Layer_layerUses else ((v_layerUsesOf dtb__58) mc1))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "Vunac/Frontend/Manifest.vuna"
let rec v_reachesFrom = (fun (fuel : int) (layers : t_Layer Core.t_List) (todo : string B_dContainer_dQueue.t_Queue) (seen : string Core.t_List) (target : string) -> (if (fuel <= 0) then false else (let nd_uscrut5 = (B_dContainer_dQueue.v_pop todo) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (if (dtb__60 = target) then true else (if ((v_layerSeen dtb__60) seen) then (((((v_reachesFrom (fuel - 1)) layers) dtb__61) seen) target) else (((((v_reachesFrom (fuel - 1)) layers) ((B_dContainer_dQueue.v_pushAll ((v_layerUsesOf layers) dtb__60)) dtb__61)) (Core.C_List__x58__x58_ (dtb__60, seen))) target)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))))

# 313 "Vunac/Frontend/Manifest.vuna"
let rec v_layerUsesTotal = (fun (mc0 : t_Layer Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> ((B_dData_dList.v_length (dtb__62).f_Layer_layerUses) + (v_layerUsesTotal dtb__63))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 310 "Vunac/Frontend/Manifest.vuna"
let v_layerVisitBound = (fun (layers : t_Layer Core.t_List) -> (((v_layerUsesTotal layers) + (B_dData_dList.v_length layers)) + 1))

# 317 "Vunac/Frontend/Manifest.vuna"
let v_layerHasCycle = (fun (layers : t_Layer Core.t_List) (l : t_Layer) -> (((((v_reachesFrom (v_layerVisitBound layers)) layers) (B_dContainer_dQueue.v_fromList ((v_layerUsesOf layers) (l).f_Layer_layerName))) Core.C_List_Nil) (l).f_Layer_layerName))

# 345 "Vunac/Frontend/Manifest.vuna"
let v_isDepTableSectionFor = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (match dtb__65 with
  | Core.C_List__x58__x58_ (dtb__66, dtb__67) -> (match dtb__67 with
  | Core.C_List_Nil -> (dtb__64 = mc0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 349 "Vunac/Frontend/Manifest.vuna"
let v_isDepTableSection = (v_isDepTableSectionFor "dependencies")

# 354 "Vunac/Frontend/Manifest.vuna"
let v_isLintSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__68, dtb__69) -> (if (dtb__68 = "lint") then true else false)
  | _ -> false
))

# 358 "Vunac/Frontend/Manifest.vuna"
let v_isCheckSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__70, dtb__71) -> (if (dtb__70 = "check") then true else false)
  | _ -> false
))

# 362 "Vunac/Frontend/Manifest.vuna"
let v_isTestSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__72, dtb__73) -> (if (dtb__72 = "test") then true else false)
  | _ -> false
))

# 366 "Vunac/Frontend/Manifest.vuna"
let v_depAliasOfSection = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (match dtb__75 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (match dtb__77 with
  | Core.C_List_Nil -> dtb__76
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 374 "Vunac/Frontend/Manifest.vuna"
let rec v_sectionHasField = (fun (mc0 : string Core.t_List) (mc1 : t_Field Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) (dtb__78).f_Field_fieldSection) mc0) then true else ((v_sectionHasField mc0) dtb__79))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 430 "Vunac/Frontend/Manifest.vuna"
let rec v_hasAcc = (fun (mc0 : string) (mc1 : t_DepAcc Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (if ((dtb__80).f_DepAcc_depAccAlias = mc0) then true else ((v_hasAcc mc0) dtb__81))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 434 "Vunac/Frontend/Manifest.vuna"
let v_ensureAcc = (fun (alias : string) (line : int) (acc : t_DepAcc Core.t_List) -> (if ((v_hasAcc alias) acc) then acc else ((B_dData_dList.v_append acc) (Core.C_List__x58__x58_ (((v_emptyDepAcc alias) line), Core.C_List_Nil)))))

# 437 "Vunac/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_mapAcc = (fun (mc0 : string) (mc1 : (t_DepAcc) -> t_DepAcc) (mc2 : t_DepAcc Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__82, dtb__83) -> (if ((dtb__82).f_DepAcc_depAccAlias = mc0) then (Core.C_List__x58__x58_ ((mc1 dtb__82), dtb__83)) else (Core.C_List__x58__x58_ (dtb__82, (((v_mapAcc mc0) mc1) dtb__83))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 442 "Vunac/Frontend/Manifest.vuna"
let v_setAccPath = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccPath = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 445 "Vunac/Frontend/Manifest.vuna"
let v_setAccGit = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccGit = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 448 "Vunac/Frontend/Manifest.vuna"
let v_setAccRev = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccRev = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 451 "Vunac/Frontend/Manifest.vuna"
let v_setAccUrl = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccUrl = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 454 "Vunac/Frontend/Manifest.vuna"
let v_setAccHash = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccHash = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 457 "Vunac/Frontend/Manifest.vuna"
let v_setAccIdentity = (fun (s : string) (acc : t_DepAcc) -> { acc with f_DepAcc_depAccIdentity = (B_dData_dMaybe.C_Maybe_Just (s)) })

# 129 "Vunac/Frontend/Manifest.vuna"
let v_manifestSchema = { f_ManifestSchema_schemaFields = (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("package", Core.C_List_Nil)); f_Field_fieldKey = "name"; f_Field_fieldKind = C_FieldKind_FkString }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("workspace", Core.C_List_Nil)); f_Field_fieldKey = "members"; f_Field_fieldKind = C_FieldKind_FkStringList }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("export", Core.C_List_Nil)); f_Field_fieldKey = "modules"; f_Field_fieldKind = C_FieldKind_FkStringList }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "format"; f_Field_fieldKind = C_FieldKind_FkString }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "max-errors"; f_Field_fieldKind = C_FieldKind_FkInt }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "lang"; f_Field_fieldKind = C_FieldKind_FkString }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil)); f_Field_fieldKey = "deny-warnings"; f_Field_fieldKind = C_FieldKind_FkBool }, (Core.C_List__x58__x58_ ({ f_Field_fieldSection = (Core.C_List__x58__x58_ ("registry", Core.C_List_Nil)); f_Field_fieldKey = "index"; f_Field_fieldKind = C_FieldKind_FkString }, Core.C_List_Nil)))))))))))))))))); f_ManifestSchema_schemaDepKeys = (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "path"; f_DepSourceField_depSourceFieldSet = v_setAccPath }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "git"; f_DepSourceField_depSourceFieldSet = v_setAccGit }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "rev"; f_DepSourceField_depSourceFieldSet = v_setAccRev }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "url"; f_DepSourceField_depSourceFieldSet = v_setAccUrl }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "hash"; f_DepSourceField_depSourceFieldSet = v_setAccHash }, (Core.C_List__x58__x58_ ({ f_DepSourceField_depSourceFieldKey = "identity"; f_DepSourceField_depSourceFieldSet = v_setAccIdentity }, Core.C_List_Nil)))))))))))) }

# 218 "Vunac/Frontend/Manifest.vuna"
let v_readField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (match (((v_lookupFieldIn section) key) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__84) -> (match (dtb__84).f_Field_fieldKind with
  | C_FieldKind_FkString -> ((Base_dCheck.v_bind ((((v_rawStringField path) section) key) entries)) (fun (v : string B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvString (_heta0)))) v)))))
  | C_FieldKind_FkStringList -> ((Base_dCheck.v_bind ((((v_rawStringListField path) section) key) entries)) (fun (v : string Core.t_List B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvStringList (_heta0)))) v)))))
  | C_FieldKind_FkInt -> ((Base_dCheck.v_bind ((((v_rawIntField path) section) key) entries)) (fun (v : int B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvInt (_heta0)))) v)))))
  | C_FieldKind_FkBool -> ((Base_dCheck.v_bind ((((v_rawBoolField path) section) key) entries)) (fun (v : bool B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((Core.v_fmap B_dData_dMaybe.v_Functor_u1585bd5821564ec3_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe) (fun _heta0 -> (C_FieldValue_FvBool (_heta0)))) v)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["manifest field "; (Base_dLoc.v_joinDots ((B_dData_dList.v_append section) (Core.C_List__x58__x58_ (key, Core.C_List_Nil)))); " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
))

# 247 "Vunac/Frontend/Manifest.vuna"
let v_stringField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvString) v))))))

# 251 "Vunac/Frontend/Manifest.vuna"
let v_stringListField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvStringList) v))))))

# 256 "Vunac/Frontend/Manifest.vuna"
let v_intField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvInt) v))))))

# 260 "Vunac/Frontend/Manifest.vuna"
let v_boolField = (fun (path : string) (section : string Core.t_List) (key : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((Base_dCheck.v_bind ((((v_readField path) section) key) entries)) (fun (v : t_FieldValue B_dData_dMaybe.t_Maybe) -> (Base_dDiagnostic.C_Check_OkC ((((B_dData_dMaybe.v_maybe B_dData_dMaybe.C_Maybe_Nothing) v_fvBool) v))))))

# 371 "Vunac/Frontend/Manifest.vuna"
let v_schemaSectionKnown = (fun (section : string Core.t_List) -> ((v_sectionHasField section) (v_manifestSchema).f_ManifestSchema_schemaFields))

# 380 "Vunac/Frontend/Manifest.vuna"
let v_checkOneEntry = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry) -> (match mc1 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__85; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__86; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__87; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__88 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__85) Core.C_List_Nil) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_UnexpectedTopLevelKey (dtb__86))) dtb__86) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__85) (Core.C_List__x58__x58_ ("layers", Core.C_List_Nil))) then (match dtb__87 with
  | Frontend_dToml.C_TomlValue_TArray (dtb__89) -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedStringArray (dtb__86))) dtb__86)
) else (if (v_isLayersSection dtb__85) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_LayerKeyMustBeQuoted ((Base_dLoc.v_joinDots ((B_dData_dList.v_append dtb__85) (Core.C_List__x58__x58_ (dtb__86, Core.C_List_Nil))))))) (Base_dLoc.v_joinDots ((B_dData_dList.v_append dtb__85) (Core.C_List__x58__x58_ (dtb__86, Core.C_List_Nil))))) else (if ((v_isDepTableSectionFor "app-dependencies") dtb__85) then (match ((v_lookupDepSourceField dtb__86) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__90) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__86, (v_depAliasOfSection dtb__85)))) dtb__86) (v_depAliasOfSection dtb__85))
  | _ -> failwith "DT: impossible branch"
) else (if ((v_isDepTableSectionFor "test-dependencies") dtb__85) then (match ((v_lookupDepSourceField dtb__86) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__91) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__86, (v_depAliasOfSection dtb__85)))) dtb__86) (v_depAliasOfSection dtb__85))
  | _ -> failwith "DT: impossible branch"
) else (if (v_isDepTableSection dtb__85) then (match ((v_lookupDepSourceField dtb__86) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__92) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSourceKey (dtb__86, (v_depAliasOfSection dtb__85)))) dtb__86) (v_depAliasOfSection dtb__85))
  | _ -> failwith "DT: impossible branch"
) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__85) (Core.C_List__x58__x58_ ("dependencies", Core.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__85) (Core.C_List__x58__x58_ ("app-dependencies", Core.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__85) (Core.C_List__x58__x58_ ("test-dependencies", Core.C_List_Nil))) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isLintSection dtb__85) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isCheckSection dtb__85) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_isTestSection dtb__85) then (Base_dDiagnostic.C_Check_OkC (0)) else (if (v_schemaSectionKnown dtb__85) then (match (((v_lookupFieldIn dtb__85) dtb__86) (v_manifestSchema).f_ManifestSchema_schemaFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__93) -> (Base_dDiagnostic.C_Check_OkC (0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((Base_dErrorCatalog_dPackage.v_pkgAt2 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownKey (dtb__86, (Base_dLoc.v_joinDots dtb__85)))) dtb__86) (Base_dLoc.v_joinDots dtb__85))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__88) (Base_dErrorCatalog_dPackage.C_PkgError_UnknownSection ((Base_dLoc.v_joinDots dtb__85)))) (Base_dLoc.v_joinDots dtb__85)))))))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 421 "Vunac/Frontend/Manifest.vuna"
let rec v_checkEntries = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__94, dtb__95) -> (match ((v_checkOneEntry mc0) dtb__94) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__96) -> (Base_dDiagnostic.C_Check_ErrC (dtb__96))
  | Base_dDiagnostic.C_Check_OkC (dtb__97) -> ((v_checkEntries mc0) dtb__95)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 460 "Vunac/Frontend/Manifest.vuna"
let v_stringValueOf = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlValue) (mc3 : int) -> (match mc2 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__98) -> (Base_dDiagnostic.C_Check_OkC (dtb__98))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) mc3) (Base_dErrorCatalog_dPackage.C_PkgError_ExpectedString (mc1))) mc1)
))

# 466 "Vunac/Frontend/Manifest.vuna"
let v_applyDepEntry = (fun (path : string) (alias : string) (key : string) (value : Frontend_dToml.t_TomlValue) (line : int) (acc : t_DepAcc Core.t_List) -> (let ensured = (((v_ensureAcc alias) line) acc) in (match ((v_lookupDepSourceField key) (v_manifestSchema).f_ManifestSchema_schemaDepKeys) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__99) -> ((Base_dCheck.v_bind ((((v_stringValueOf path) key) value) line)) (fun (s : string) -> (Base_dDiagnostic.C_Check_OkC ((((v_mapAcc alias) ((dtb__99).f_DepSourceField_depSourceFieldSet s)) ensured)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal (String.concat "" ["dependency source key "; key; " is not in the schema table"]))
  | _ -> failwith "DT: impossible branch"
)))

# 477 "Vunac/Frontend/Manifest.vuna"
let rec v_collectTables = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry Core.t_List) (mc3 : t_DepAcc Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__100, dtb__101) -> (match dtb__100 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__102; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__103; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__104; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__105 } -> (if ((v_isDepTableSectionFor mc1) dtb__102) then (match ((((((v_applyDepEntry mc0) (v_depAliasOfSection dtb__102)) dtb__103) dtb__104) dtb__105) mc3) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__106) -> (Base_dDiagnostic.C_Check_ErrC (dtb__106))
  | Base_dDiagnostic.C_Check_OkC (dtb__107) -> ((((v_collectTables mc0) mc1) dtb__101) dtb__107)
  | _ -> failwith "DT: impossible branch"
) else ((((v_collectTables mc0) mc1) dtb__101) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc3))
  | _ -> failwith "DT: impossible branch"
))

# 488 "Vunac/Frontend/Manifest.vuna"
let rec v_collectStrings = (fun (mc0 : string) (mc1 : string) (mc2 : Frontend_dToml.t_TomlEntry Core.t_List) (mc3 : (string, string, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__108, dtb__109) -> (match dtb__108 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__110; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__111; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__112; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__113 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__110) (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))) then (match dtb__112 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__114) -> ((((v_collectStrings mc0) mc1) dtb__109) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__111; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__114; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__113 }, mc3)))
  | _ -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) dtb__113) (Base_dErrorCatalog_dPackage.C_PkgError_DependencyPathNotString (dtb__111))) dtb__111)
) else ((((v_collectStrings mc0) mc1) dtb__109) mc3))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc3)))
  | _ -> failwith "DT: impossible branch"
))

# 499 "Vunac/Frontend/Manifest.vuna"
let v_pathSource = (fun (p : string) -> (C_DependencySource_DepPath ((if (p = "") then "" else (Base_dLoc.v_normalizePath p)))))

# 502 "Vunac/Frontend/Manifest.vuna"
let v_buildDependency = (fun (path : string) (acc : t_DepAcc) -> (match (acc).f_DepAcc_depAccPath with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__116) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__117) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (v_pathSource dtb__115); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccGit with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (match (acc).f_DepAcc_depAccRev with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_GitRevRequired ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__120) -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_SourceConflict ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepGit (dtb__118, dtb__119)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (acc).f_DepAcc_depAccUrl with
  | B_dData_dMaybe.C_Maybe_Just (dtb__121) -> (Base_dDiagnostic.C_Check_OkC ({ f_Dependency_depAlias = (acc).f_DepAcc_depAccAlias; f_Dependency_depSource = (C_DependencySource_DepUrl (dtb__121)); f_Dependency_depHash = (acc).f_DepAcc_depAccHash; f_Dependency_depIdentity = (acc).f_DepAcc_depAccIdentity }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((Base_dErrorCatalog_dPackage.v_pkgAt1 path) (acc).f_DepAcc_depAccTableLine) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing ((acc).f_DepAcc_depAccAlias))) (acc).f_DepAcc_depAccAlias)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 537 "Vunac/Frontend/Manifest.vuna"
let rec v_buildTables = (fun (mc0 : string) (mc1 : t_DepAcc Core.t_List) (mc2 : t_Dependency Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__122, dtb__123) -> (match ((v_buildDependency mc0) dtb__122) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__124) -> (Base_dDiagnostic.C_Check_ErrC (dtb__124))
  | Base_dDiagnostic.C_Check_OkC (dtb__125) -> (((v_buildTables mc0) dtb__123) (Core.C_List__x58__x58_ (dtb__125, mc2)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dList.v_reverse mc2)))
  | _ -> failwith "DT: impossible branch"
))

# 566 "Vunac/Frontend/Manifest.vuna"
let v_depOfString = (fun (mc0 : (string, string, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__126; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__127; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__128 } -> { f_Dependency_depAlias = dtb__126; f_Dependency_depSource = (v_pathSource dtb__127); f_Dependency_depHash = B_dData_dMaybe.C_Maybe_Nothing; f_Dependency_depIdentity = B_dData_dMaybe.C_Maybe_Nothing }
  | _ -> failwith "DT: impossible branch"
))

# 553 "Vunac/Frontend/Manifest.vuna"
let v_collectDependenciesNamed = (fun (path : string) (name : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (match ((((v_collectStrings path) name) entries) Core.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__129) -> (Base_dDiagnostic.C_Check_ErrC (dtb__129))
  | Base_dDiagnostic.C_Check_OkC (dtb__130) -> (match ((((v_collectTables path) name) entries) Core.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__131) -> (Base_dDiagnostic.C_Check_ErrC (dtb__131))
  | Base_dDiagnostic.C_Check_OkC (dtb__132) -> (match (((v_buildTables path) dtb__132) Core.C_List_Nil) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__133) -> (Base_dDiagnostic.C_Check_ErrC (dtb__133))
  | Base_dDiagnostic.C_Check_OkC (dtb__134) -> (Base_dDiagnostic.C_Check_OkC (((B_dData_dList.v_append ((B_dData_dList.v_map v_depOfString) dtb__130)) dtb__134)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 544 "Vunac/Frontend/Manifest.vuna"
let v_collectDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((v_collectDependenciesNamed path) "dependencies") entries))

# 547 "Vunac/Frontend/Manifest.vuna"
let v_collectAppDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((v_collectDependenciesNamed path) "app-dependencies") entries))

# 550 "Vunac/Frontend/Manifest.vuna"
let v_collectTestDependencies = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((v_collectDependenciesNamed path) "test-dependencies") entries))

# 570 "Vunac/Frontend/Manifest.vuna"
let v_isHexChar = (fun (c : int) -> (if (if (v_isDigitChar c) then true else (if (c >= 65) then (c <= 70) else false)) then true else (if (c >= 97) then (c <= 102) else false)))

# 573 "Vunac/Frontend/Manifest.vuna"
let rec v_allHex = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__135, dtb__136) -> (if (v_isHexChar dtb__135) then (v_allHex dtb__136) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 578 "Vunac/Frontend/Manifest.vuna"
let v_validHashText = (fun (s : string) -> (if ((B_dData_dString.v_startsWith "sha256:") s) then (if ((String.length s) = 71) then (v_allHex (Core.dtp_unpack (((B_dData_dString.v_substring 7) 64) s))) else false) else (if ((String.length s) = 64) then (v_allHex (Core.dtp_unpack s)) else false)))

# 585 "Vunac/Frontend/Manifest.vuna"
let v_checkHashForm = (fun (mc0 : string) (mc1 : string) (mc2 : string B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__137) -> (if (v_validHashText dtb__137) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_HashMalformed (dtb__137))) dtb__137))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 590 "Vunac/Frontend/Manifest.vuna"
let v_checkIdentityForm = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (if (v_validHashText dtb__138) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_IdentityMalformed (dtb__138))) dtb__138))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 595 "Vunac/Frontend/Manifest.vuna"
let v_validateDependency = (fun (mc0 : string) (mc1 : t_Dependency) -> (match mc1 with
  | { f_Dependency_depAlias = dtb__139; f_Dependency_depSource = dtb__140; f_Dependency_depHash = dtb__141; f_Dependency_depIdentity = dtb__142 } -> (if (dtb__139 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyDependencyName) else (match ((v_checkIdentityForm mc0) dtb__142) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__143) -> (Base_dDiagnostic.C_Check_ErrC (dtb__143))
  | Base_dDiagnostic.C_Check_OkC (dtb__144) -> (match dtb__140 with
  | C_DependencySource_DepPath (dtb__145) -> (if (dtb__145 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_EmptyDependencyPath (dtb__139))) dtb__139) else (((v_checkHashForm mc0) dtb__139) dtb__141))
  | C_DependencySource_DepGit (dtb__146, dtb__147) -> (match dtb__141 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_MissingHash (dtb__139))) dtb__139)
  | B_dData_dMaybe.C_Maybe_Just (dtb__148) -> (if (dtb__146 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing (dtb__139))) dtb__139) else (if (dtb__147 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_GitRevRequired (dtb__139))) dtb__139) else (((v_checkHashForm mc0) dtb__139) dtb__141)))
  | _ -> failwith "DT: impossible branch"
)
  | C_DependencySource_DepUrl (dtb__149) -> (match dtb__141 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_MissingHash (dtb__139))) dtb__139)
  | B_dData_dMaybe.C_Maybe_Just (dtb__150) -> (if (dtb__149 = "") then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DependencySourceMissing (dtb__139))) dtb__139) else (((v_checkHashForm mc0) dtb__139) dtb__141))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))

# 614 "Vunac/Frontend/Manifest.vuna"
let rec v_validateDepsSeen = (fun (mc0 : string) (mc1 : string Core.t_List) (mc2 : t_Dependency Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__151, dtb__152) -> (if ((B_dData_dList.v_memName (v_depAliasOf dtb__151)) mc1) then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_DuplicateDependency ((v_depAliasOf dtb__151)))) (v_depAliasOf dtb__151)) else (match ((v_validateDependency mc0) dtb__151) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__153) -> (Base_dDiagnostic.C_Check_ErrC (dtb__153))
  | Base_dDiagnostic.C_Check_OkC (dtb__154) -> (((v_validateDepsSeen mc0) (Core.C_List__x58__x58_ ((v_depAliasOf dtb__151), mc1))) dtb__152)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 624 "Vunac/Frontend/Manifest.vuna"
let v_validateDependencies = (fun (path : string) (deps : t_Dependency Core.t_List) -> (((v_validateDepsSeen path) Core.C_List_Nil) deps))

# 628 "Vunac/Frontend/Manifest.vuna"
let v_validateDiagFormat = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__155) -> (if (if (if (if (dtb__155 = "short") then true else (dtb__155 = "human")) then true else (dtb__155 = "json")) then true else (dtb__155 = "sarif")) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagFormat (dtb__155))) dtb__155))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 636 "Vunac/Frontend/Manifest.vuna"
let v_validateDiagMax = (fun (mc0 : string) (mc1 : int B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__156) -> (if (dtb__156 >= 1) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagMaxErrors ((string_of_int dtb__156)))) (string_of_int dtb__156)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 647 "Vunac/Frontend/Manifest.vuna"
let v_startsWithSection = (fun (mc0 : string Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__157, dtb__158) -> (dtb__157 = mc1)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 642 "Vunac/Frontend/Manifest.vuna"
let rec v_sectionPresent = (fun (mc0 : Frontend_dToml.t_TomlEntry Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__159, dtb__160) -> (match dtb__159 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__161; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__162; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__163; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__164 } -> (if ((v_startsWithSection dtb__161) mc1) then true else ((v_sectionPresent dtb__160) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 665 "Vunac/Frontend/Manifest.vuna"
let rec v_checkRootSections = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) (mc2 : string Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__165, dtb__166) -> (if ((v_sectionPresent mc1) dtb__165) then (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_PackageSectionInWorkspaceRoot (dtb__165))) dtb__165) else (((v_checkRootSections mc0) mc1) dtb__166))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vunac/Frontend/Manifest.vuna"
let v_validateRootShape = (fun (mc0 : string) (mc1 : Frontend_dToml.t_TomlEntry Core.t_List) (mc2 : string B_dData_dMaybe.t_Maybe) (mc3 : string Core.t_List) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (Core.v_not ((v_sectionPresent mc1) "workspace")) then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_MissingPackageName) else (if (((Core.v__x61__x61_ (B_dData_dList.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_List_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) mc3) Core.C_List_Nil) then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyWorkspace) else (((v_checkRootSections mc0) mc1) (Core.C_List__x58__x58_ ("package", (Core.C_List__x58__x58_ ("export", (Core.C_List__x58__x58_ ("layers", (Core.C_List__x58__x58_ ("dependencies", (Core.C_List__x58__x58_ ("app-dependencies", (Core.C_List__x58__x58_ ("test-dependencies", Core.C_List_Nil)))))))))))))))
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 674 "Vunac/Frontend/Manifest.vuna"
let[@tail_mod_cons] rec v_collectCheckRules = (fun (mc0 : Frontend_dToml.t_TomlEntry Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__168, dtb__169) -> (match dtb__168 with
  | { Frontend_dToml.f_TomlEntry_tomlEntrySection = dtb__170; Frontend_dToml.f_TomlEntry_tomlEntryKey = dtb__171; Frontend_dToml.f_TomlEntry_tomlEntryValue = dtb__172; Frontend_dToml.f_TomlEntry_tomlEntryLine = dtb__173 } -> (if (((v_sameSection B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) dtb__170) (Core.C_List__x58__x58_ ("check", (Core.C_List__x58__x58_ ("rules", Core.C_List_Nil))))) then (match dtb__172 with
  | Frontend_dToml.C_TomlValue_TStr (dtb__174) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__171; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__174 }, (v_collectCheckRules dtb__169)))
  | _ -> (v_collectCheckRules dtb__169)
) else (v_collectCheckRules dtb__169))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 717 "Vunac/Frontend/Manifest.vuna"
let rec v_validPackageChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__175, dtb__176) -> (if (if (if (v_isLowerAlphaChar dtb__175) then true else (v_isDigitChar dtb__175)) then true else (dtb__175 = 45)) then (v_validPackageChars dtb__176) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 714 "Vunac/Frontend/Manifest.vuna"
let v_validPackageName = (fun (name : string) -> (v_validPackageChars (Core.dtp_unpack name)))

# 736 "Vunac/Frontend/Manifest.vuna"
let rec v_validModuleTail = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__177, dtb__178) -> (if (if (if (if (v_isUpperAlphaChar dtb__177) then true else (v_isLowerAlphaChar dtb__177)) then true else (v_isDigitChar dtb__177)) then true else (dtb__177 = 95)) then (v_validModuleTail dtb__178) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 732 "Vunac/Frontend/Manifest.vuna"
let v_validModuleSegmentChars = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (if (v_isUpperAlphaChar dtb__179) then (v_validModuleTail dtb__180) else false)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 729 "Vunac/Frontend/Manifest.vuna"
let v_validModuleSegment = (fun (seg : string) -> (v_validModuleSegmentChars (Core.dtp_unpack seg)))

# 725 "Vunac/Frontend/Manifest.vuna"
let rec v_validModuleSegments = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> (if (v_validModuleSegment dtb__181) then (v_validModuleSegments dtb__182) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 722 "Vunac/Frontend/Manifest.vuna"
let v_validModuleName = (fun (name : string) -> (v_validModuleSegments (Base_dLoc.v_splitOnDot name)))

# 336 "Vunac/Frontend/Manifest.vuna"
let rec v_validateLayerTargets = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__183, dtb__184) -> (if (v_validModuleName dtb__183) then ((v_validateLayerTargets mc0) dtb__184) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_LayerInvalidTarget (dtb__183))) dtb__183))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 326 "Vunac/Frontend/Manifest.vuna"
let rec v_validateLayers = (fun (mc0 : string) (mc1 : t_Layer Core.t_List) (mc2 : t_Layer Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__185, dtb__186) -> (if (v_validModuleName (dtb__185).f_Layer_layerName) then (match ((v_validateLayerTargets mc0) (dtb__185).f_Layer_layerUses) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__187) -> (Base_dDiagnostic.C_Check_ErrC (dtb__187))
  | Base_dDiagnostic.C_Check_OkC (dtb__188) -> (if ((v_layerHasCycle mc1) dtb__185) then ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) (dtb__185).f_Layer_layerLine) (Base_dErrorCatalog_dPackage.C_PkgError_LayerCycle ((dtb__185).f_Layer_layerName))) (dtb__185).f_Layer_layerName) else (((v_validateLayers mc0) mc1) dtb__186))
  | _ -> failwith "DT: impossible branch"
) else ((((Base_dErrorCatalog_dPackage.v_pkgAt1 mc0) (dtb__185).f_Layer_layerLine) (Base_dErrorCatalog_dPackage.C_PkgError_LayerInvalidName ((dtb__185).f_Layer_layerName))) (dtb__185).f_Layer_layerName))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 746 "Vunac/Frontend/Manifest.vuna"
let v_validateName = (fun (mc0 : bool) (mc1 : string Core.t_List) (mc2 : string) (mc3 : string B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__189) -> (if (dtb__189 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc2) Base_dErrorCatalog_dPackage.C_PkgError_EmptyPackageName) else (if (v_validPackageName dtb__189) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc2) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidPackageName (dtb__189))) dtb__189)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if mc0 then ((B_dData_dList.v_length mc1) > 0) else false) then (Base_dDiagnostic.C_Check_OkC (0)) else ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc2) Base_dErrorCatalog_dPackage.C_PkgError_MissingPackageName))
  | _ -> failwith "DT: impossible branch"
))

# 754 "Vunac/Frontend/Manifest.vuna"
let rec v_validateMembers = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__190, dtb__191) -> (if (dtb__190 = "") then ((Base_dErrorCatalog_dPackage.v_pkgPath0 mc0) Base_dErrorCatalog_dPackage.C_PkgError_EmptyMember) else ((v_validateMembers mc0) dtb__191))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 759 "Vunac/Frontend/Manifest.vuna"
let rec v_validateModules = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__192, dtb__193) -> (if (v_validModuleName dtb__192) then ((v_validateModules mc0) dtb__193) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidExportModule (dtb__192))) dtb__192))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 764 "Vunac/Frontend/Manifest.vuna"
let v_validateExports = (fun (mc0 : string) (mc1 : string Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__194) -> ((v_validateModules mc0) dtb__194)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 768 "Vunac/Frontend/Manifest.vuna"
let v_validateManifest = (fun (mc0 : t_Manifest) -> (match mc0 with
  | { f_Manifest_manifestName = dtb__195; f_Manifest_manifestMembers = dtb__196; f_Manifest_manifestIsWorkspace = dtb__197; f_Manifest_manifestExports = dtb__198; f_Manifest_manifestDependencies = dtb__199; f_Manifest_manifestAppDependencies = dtb__200; f_Manifest_manifestTestDependencies = dtb__201; f_Manifest_manifestPath = dtb__202; f_Manifest_manifestDiagFormat = dtb__203; f_Manifest_manifestDiagWarnings = dtb__204; f_Manifest_manifestDiagMaxErrors = dtb__205; f_Manifest_manifestDiagLang = dtb__206; f_Manifest_manifestDiagDenyWarnings = dtb__207; f_Manifest_manifestRegistryIndex = dtb__208; f_Manifest_manifestLayers = dtb__209; f_Manifest_manifestCheckRules = dtb__210 } -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_validateName dtb__197) dtb__196) dtb__202) dtb__195)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateMembers dtb__202) dtb__196)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateExports dtb__202) dtb__198)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDependencies dtb__202) ((B_dData_dList.v_append dtb__199) dtb__200))) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) (((v_validateLayers dtb__202) dtb__209) dtb__209)) (fun _u -> ((Core.v_pure Base_dDiagnostic.v_Applicative_ue2e0552ca939fe75_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) { f_Manifest_manifestName = dtb__195; f_Manifest_manifestMembers = dtb__196; f_Manifest_manifestIsWorkspace = dtb__197; f_Manifest_manifestExports = dtb__198; f_Manifest_manifestDependencies = dtb__199; f_Manifest_manifestAppDependencies = dtb__200; f_Manifest_manifestTestDependencies = dtb__201; f_Manifest_manifestPath = dtb__202; f_Manifest_manifestDiagFormat = dtb__203; f_Manifest_manifestDiagWarnings = dtb__204; f_Manifest_manifestDiagMaxErrors = dtb__205; f_Manifest_manifestDiagLang = dtb__206; f_Manifest_manifestDiagDenyWarnings = dtb__207; f_Manifest_manifestRegistryIndex = dtb__208; f_Manifest_manifestLayers = dtb__209; f_Manifest_manifestCheckRules = dtb__210 })))))))))))
  | _ -> failwith "DT: impossible branch"
))

# 787 "Vunac/Frontend/Manifest.vuna"
let v_dirResult = (fun (dir : string) -> (if (dir = "") then "/" else dir))

# 783 "Vunac/Frontend/Manifest.vuna"
let rec v_dirFromRev = (fun (mc0 : int Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__211, dtb__212) -> (if (dtb__211 = 47) then (v_dirResult (Core.dtp_pack (B_dData_dList.v_reverse dtb__212))) else (v_dirFromRev dtb__212))
  | Core.C_List_Nil -> "."
  | _ -> failwith "DT: impossible branch"
))

# 780 "Vunac/Frontend/Manifest.vuna"
let v_manifestDir = (fun (path : string) -> (v_dirFromRev (B_dData_dList.v_reverse (Core.dtp_unpack path))))

# 791 "Vunac/Frontend/Manifest.vuna"
let v_resolveManifestPath = (fun (manifest : t_Manifest) (rel : string) -> ((Base_dLoc.v_joinPath (v_manifestDir (manifest).f_Manifest_manifestPath)) rel))

# 795 "Vunac/Frontend/Manifest.vuna"
let v_validateDiagLang = (fun (mc0 : string) (mc1 : string B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__213) -> (if (if (dtb__213 = "en") then true else (dtb__213 = "zh")) then (Base_dDiagnostic.C_Check_OkC (0)) else (((Base_dErrorCatalog_dPackage.v_pkgPath1 mc0) (Base_dErrorCatalog_dPackage.C_PkgError_InvalidDiagLang (dtb__213))) dtb__213))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vunac/Frontend/Manifest.vuna"
let v_buildManifest = (fun (path : string) (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_checkEntries path) entries)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) (((v_collectLayers path) entries) Core.C_List_Nil)) (fun layers -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("package", Core.C_List_Nil))) "name") entries)) (fun name -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringListField path) (Core.C_List__x58__x58_ ("workspace", Core.C_List_Nil))) "members") entries)) (fun members -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_validateRootShape path) entries) name) (v_orEmptyList members))) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringListField path) (Core.C_List__x58__x58_ ("export", Core.C_List_Nil))) "modules") entries)) (fun exports -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectDependencies path) entries)) (fun deps -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectAppDependencies path) entries)) (fun appDeps -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_collectTestDependencies path) entries)) (fun testDeps -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "format") entries)) (fun diagFmt -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "warnings") entries)) (fun diagWarns -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_intField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "max-errors") entries)) (fun diagMax -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "lang") entries)) (fun diagLang -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_boolField path) (Core.C_List__x58__x58_ ("diagnostics", Core.C_List_Nil))) "deny-warnings") entries)) (fun diagDeny -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((((v_stringField path) (Core.C_List__x58__x58_ ("registry", Core.C_List_Nil))) "index") entries)) (fun regIndex -> (let checkRules = (v_collectCheckRules entries) in (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagFormat path) diagFmt)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagMax path) diagMax)) (fun _u -> (((Core.v__x62__x62__x61_ Base_dDiagnostic.v_Monad_u5e9a06959043f60e_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) ((v_validateDiagLang path) diagLang)) (fun _u -> ((Core.v_pure Base_dDiagnostic.v_Applicative_ue2e0552ca939fe75_uVunac_x36_46_x36_Base_x36_46_x36_Diagnostic_x36_46_x36_Check) { f_Manifest_manifestName = name; f_Manifest_manifestMembers = (v_orEmptyList members); f_Manifest_manifestIsWorkspace = ((v_sectionPresent entries) "workspace"); f_Manifest_manifestExports = exports; f_Manifest_manifestDependencies = deps; f_Manifest_manifestAppDependencies = appDeps; f_Manifest_manifestTestDependencies = testDeps; f_Manifest_manifestPath = path; f_Manifest_manifestDiagFormat = diagFmt; f_Manifest_manifestDiagWarnings = diagWarns; f_Manifest_manifestDiagMaxErrors = diagMax; f_Manifest_manifestDiagLang = diagLang; f_Manifest_manifestDiagDenyWarnings = diagDeny; f_Manifest_manifestRegistryIndex = regIndex; f_Manifest_manifestLayers = layers; f_Manifest_manifestCheckRules = checkRules })))))))))))))))))))))))))))))))))))))))

# 709 "Vunac/Frontend/Manifest.vuna"
let v_parseManifest = (fun (path : string) (contents : string) -> ((Base_dCheck.v_bind ((Frontend_dToml.v_parseTomlAt path) contents)) (fun (entries : Frontend_dToml.t_TomlEntry Core.t_List) -> ((v_buildManifest path) entries))))

# 39 "Vunac/Frontend/Manifest.vuna"
let v_depAlias = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__214; f_Dependency_depSource = dtb__215; f_Dependency_depHash = dtb__216; f_Dependency_depIdentity = dtb__217 } -> dtb__214
  | _ -> failwith "DT: impossible branch"
))

# 40 "Vunac/Frontend/Manifest.vuna"
let v_depSource = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__218; f_Dependency_depSource = dtb__219; f_Dependency_depHash = dtb__220; f_Dependency_depIdentity = dtb__221 } -> dtb__219
  | _ -> failwith "DT: impossible branch"
))

# 41 "Vunac/Frontend/Manifest.vuna"
let v_depHash = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__222; f_Dependency_depSource = dtb__223; f_Dependency_depHash = dtb__224; f_Dependency_depIdentity = dtb__225 } -> dtb__224
  | _ -> failwith "DT: impossible branch"
))

# 42 "Vunac/Frontend/Manifest.vuna"
let v_depIdentity = (fun (p : t_Dependency) -> (match p with
  | { f_Dependency_depAlias = dtb__226; f_Dependency_depSource = dtb__227; f_Dependency_depHash = dtb__228; f_Dependency_depIdentity = dtb__229 } -> dtb__229
  | _ -> failwith "DT: impossible branch"
))

# 66 "Vunac/Frontend/Manifest.vuna"
let v_layerName = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__230; f_Layer_layerUses = dtb__231; f_Layer_layerLine = dtb__232 } -> dtb__230
  | _ -> failwith "DT: impossible branch"
))

# 67 "Vunac/Frontend/Manifest.vuna"
let v_layerUses = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__233; f_Layer_layerUses = dtb__234; f_Layer_layerLine = dtb__235 } -> dtb__234
  | _ -> failwith "DT: impossible branch"
))

# 68 "Vunac/Frontend/Manifest.vuna"
let v_layerLine = (fun (p : t_Layer) -> (match p with
  | { f_Layer_layerName = dtb__236; f_Layer_layerUses = dtb__237; f_Layer_layerLine = dtb__238 } -> dtb__238
  | _ -> failwith "DT: impossible branch"
))

# 71 "Vunac/Frontend/Manifest.vuna"
let v_manifestName = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__239; f_Manifest_manifestMembers = dtb__240; f_Manifest_manifestIsWorkspace = dtb__241; f_Manifest_manifestExports = dtb__242; f_Manifest_manifestDependencies = dtb__243; f_Manifest_manifestAppDependencies = dtb__244; f_Manifest_manifestTestDependencies = dtb__245; f_Manifest_manifestPath = dtb__246; f_Manifest_manifestDiagFormat = dtb__247; f_Manifest_manifestDiagWarnings = dtb__248; f_Manifest_manifestDiagMaxErrors = dtb__249; f_Manifest_manifestDiagLang = dtb__250; f_Manifest_manifestDiagDenyWarnings = dtb__251; f_Manifest_manifestRegistryIndex = dtb__252; f_Manifest_manifestLayers = dtb__253; f_Manifest_manifestCheckRules = dtb__254 } -> dtb__239
  | _ -> failwith "DT: impossible branch"
))

# 72 "Vunac/Frontend/Manifest.vuna"
let v_manifestMembers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__255; f_Manifest_manifestMembers = dtb__256; f_Manifest_manifestIsWorkspace = dtb__257; f_Manifest_manifestExports = dtb__258; f_Manifest_manifestDependencies = dtb__259; f_Manifest_manifestAppDependencies = dtb__260; f_Manifest_manifestTestDependencies = dtb__261; f_Manifest_manifestPath = dtb__262; f_Manifest_manifestDiagFormat = dtb__263; f_Manifest_manifestDiagWarnings = dtb__264; f_Manifest_manifestDiagMaxErrors = dtb__265; f_Manifest_manifestDiagLang = dtb__266; f_Manifest_manifestDiagDenyWarnings = dtb__267; f_Manifest_manifestRegistryIndex = dtb__268; f_Manifest_manifestLayers = dtb__269; f_Manifest_manifestCheckRules = dtb__270 } -> dtb__256
  | _ -> failwith "DT: impossible branch"
))

# 74 "Vunac/Frontend/Manifest.vuna"
let v_manifestIsWorkspace = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__271; f_Manifest_manifestMembers = dtb__272; f_Manifest_manifestIsWorkspace = dtb__273; f_Manifest_manifestExports = dtb__274; f_Manifest_manifestDependencies = dtb__275; f_Manifest_manifestAppDependencies = dtb__276; f_Manifest_manifestTestDependencies = dtb__277; f_Manifest_manifestPath = dtb__278; f_Manifest_manifestDiagFormat = dtb__279; f_Manifest_manifestDiagWarnings = dtb__280; f_Manifest_manifestDiagMaxErrors = dtb__281; f_Manifest_manifestDiagLang = dtb__282; f_Manifest_manifestDiagDenyWarnings = dtb__283; f_Manifest_manifestRegistryIndex = dtb__284; f_Manifest_manifestLayers = dtb__285; f_Manifest_manifestCheckRules = dtb__286 } -> dtb__273
  | _ -> failwith "DT: impossible branch"
))

# 75 "Vunac/Frontend/Manifest.vuna"
let v_manifestExports = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__287; f_Manifest_manifestMembers = dtb__288; f_Manifest_manifestIsWorkspace = dtb__289; f_Manifest_manifestExports = dtb__290; f_Manifest_manifestDependencies = dtb__291; f_Manifest_manifestAppDependencies = dtb__292; f_Manifest_manifestTestDependencies = dtb__293; f_Manifest_manifestPath = dtb__294; f_Manifest_manifestDiagFormat = dtb__295; f_Manifest_manifestDiagWarnings = dtb__296; f_Manifest_manifestDiagMaxErrors = dtb__297; f_Manifest_manifestDiagLang = dtb__298; f_Manifest_manifestDiagDenyWarnings = dtb__299; f_Manifest_manifestRegistryIndex = dtb__300; f_Manifest_manifestLayers = dtb__301; f_Manifest_manifestCheckRules = dtb__302 } -> dtb__290
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vunac/Frontend/Manifest.vuna"
let v_manifestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__303; f_Manifest_manifestMembers = dtb__304; f_Manifest_manifestIsWorkspace = dtb__305; f_Manifest_manifestExports = dtb__306; f_Manifest_manifestDependencies = dtb__307; f_Manifest_manifestAppDependencies = dtb__308; f_Manifest_manifestTestDependencies = dtb__309; f_Manifest_manifestPath = dtb__310; f_Manifest_manifestDiagFormat = dtb__311; f_Manifest_manifestDiagWarnings = dtb__312; f_Manifest_manifestDiagMaxErrors = dtb__313; f_Manifest_manifestDiagLang = dtb__314; f_Manifest_manifestDiagDenyWarnings = dtb__315; f_Manifest_manifestRegistryIndex = dtb__316; f_Manifest_manifestLayers = dtb__317; f_Manifest_manifestCheckRules = dtb__318 } -> dtb__307
  | _ -> failwith "DT: impossible branch"
))

# 78 "Vunac/Frontend/Manifest.vuna"
let v_manifestAppDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__319; f_Manifest_manifestMembers = dtb__320; f_Manifest_manifestIsWorkspace = dtb__321; f_Manifest_manifestExports = dtb__322; f_Manifest_manifestDependencies = dtb__323; f_Manifest_manifestAppDependencies = dtb__324; f_Manifest_manifestTestDependencies = dtb__325; f_Manifest_manifestPath = dtb__326; f_Manifest_manifestDiagFormat = dtb__327; f_Manifest_manifestDiagWarnings = dtb__328; f_Manifest_manifestDiagMaxErrors = dtb__329; f_Manifest_manifestDiagLang = dtb__330; f_Manifest_manifestDiagDenyWarnings = dtb__331; f_Manifest_manifestRegistryIndex = dtb__332; f_Manifest_manifestLayers = dtb__333; f_Manifest_manifestCheckRules = dtb__334 } -> dtb__324
  | _ -> failwith "DT: impossible branch"
))

# 80 "Vunac/Frontend/Manifest.vuna"
let v_manifestTestDependencies = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__335; f_Manifest_manifestMembers = dtb__336; f_Manifest_manifestIsWorkspace = dtb__337; f_Manifest_manifestExports = dtb__338; f_Manifest_manifestDependencies = dtb__339; f_Manifest_manifestAppDependencies = dtb__340; f_Manifest_manifestTestDependencies = dtb__341; f_Manifest_manifestPath = dtb__342; f_Manifest_manifestDiagFormat = dtb__343; f_Manifest_manifestDiagWarnings = dtb__344; f_Manifest_manifestDiagMaxErrors = dtb__345; f_Manifest_manifestDiagLang = dtb__346; f_Manifest_manifestDiagDenyWarnings = dtb__347; f_Manifest_manifestRegistryIndex = dtb__348; f_Manifest_manifestLayers = dtb__349; f_Manifest_manifestCheckRules = dtb__350 } -> dtb__341
  | _ -> failwith "DT: impossible branch"
))

# 81 "Vunac/Frontend/Manifest.vuna"
let v_manifestPath = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__351; f_Manifest_manifestMembers = dtb__352; f_Manifest_manifestIsWorkspace = dtb__353; f_Manifest_manifestExports = dtb__354; f_Manifest_manifestDependencies = dtb__355; f_Manifest_manifestAppDependencies = dtb__356; f_Manifest_manifestTestDependencies = dtb__357; f_Manifest_manifestPath = dtb__358; f_Manifest_manifestDiagFormat = dtb__359; f_Manifest_manifestDiagWarnings = dtb__360; f_Manifest_manifestDiagMaxErrors = dtb__361; f_Manifest_manifestDiagLang = dtb__362; f_Manifest_manifestDiagDenyWarnings = dtb__363; f_Manifest_manifestRegistryIndex = dtb__364; f_Manifest_manifestLayers = dtb__365; f_Manifest_manifestCheckRules = dtb__366 } -> dtb__358
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagFormat = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__367; f_Manifest_manifestMembers = dtb__368; f_Manifest_manifestIsWorkspace = dtb__369; f_Manifest_manifestExports = dtb__370; f_Manifest_manifestDependencies = dtb__371; f_Manifest_manifestAppDependencies = dtb__372; f_Manifest_manifestTestDependencies = dtb__373; f_Manifest_manifestPath = dtb__374; f_Manifest_manifestDiagFormat = dtb__375; f_Manifest_manifestDiagWarnings = dtb__376; f_Manifest_manifestDiagMaxErrors = dtb__377; f_Manifest_manifestDiagLang = dtb__378; f_Manifest_manifestDiagDenyWarnings = dtb__379; f_Manifest_manifestRegistryIndex = dtb__380; f_Manifest_manifestLayers = dtb__381; f_Manifest_manifestCheckRules = dtb__382 } -> dtb__375
  | _ -> failwith "DT: impossible branch"
))

# 84 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__383; f_Manifest_manifestMembers = dtb__384; f_Manifest_manifestIsWorkspace = dtb__385; f_Manifest_manifestExports = dtb__386; f_Manifest_manifestDependencies = dtb__387; f_Manifest_manifestAppDependencies = dtb__388; f_Manifest_manifestTestDependencies = dtb__389; f_Manifest_manifestPath = dtb__390; f_Manifest_manifestDiagFormat = dtb__391; f_Manifest_manifestDiagWarnings = dtb__392; f_Manifest_manifestDiagMaxErrors = dtb__393; f_Manifest_manifestDiagLang = dtb__394; f_Manifest_manifestDiagDenyWarnings = dtb__395; f_Manifest_manifestRegistryIndex = dtb__396; f_Manifest_manifestLayers = dtb__397; f_Manifest_manifestCheckRules = dtb__398 } -> dtb__392
  | _ -> failwith "DT: impossible branch"
))

# 85 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagMaxErrors = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__399; f_Manifest_manifestMembers = dtb__400; f_Manifest_manifestIsWorkspace = dtb__401; f_Manifest_manifestExports = dtb__402; f_Manifest_manifestDependencies = dtb__403; f_Manifest_manifestAppDependencies = dtb__404; f_Manifest_manifestTestDependencies = dtb__405; f_Manifest_manifestPath = dtb__406; f_Manifest_manifestDiagFormat = dtb__407; f_Manifest_manifestDiagWarnings = dtb__408; f_Manifest_manifestDiagMaxErrors = dtb__409; f_Manifest_manifestDiagLang = dtb__410; f_Manifest_manifestDiagDenyWarnings = dtb__411; f_Manifest_manifestRegistryIndex = dtb__412; f_Manifest_manifestLayers = dtb__413; f_Manifest_manifestCheckRules = dtb__414 } -> dtb__409
  | _ -> failwith "DT: impossible branch"
))

# 86 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagLang = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__415; f_Manifest_manifestMembers = dtb__416; f_Manifest_manifestIsWorkspace = dtb__417; f_Manifest_manifestExports = dtb__418; f_Manifest_manifestDependencies = dtb__419; f_Manifest_manifestAppDependencies = dtb__420; f_Manifest_manifestTestDependencies = dtb__421; f_Manifest_manifestPath = dtb__422; f_Manifest_manifestDiagFormat = dtb__423; f_Manifest_manifestDiagWarnings = dtb__424; f_Manifest_manifestDiagMaxErrors = dtb__425; f_Manifest_manifestDiagLang = dtb__426; f_Manifest_manifestDiagDenyWarnings = dtb__427; f_Manifest_manifestRegistryIndex = dtb__428; f_Manifest_manifestLayers = dtb__429; f_Manifest_manifestCheckRules = dtb__430 } -> dtb__426
  | _ -> failwith "DT: impossible branch"
))

# 87 "Vunac/Frontend/Manifest.vuna"
let v_manifestDiagDenyWarnings = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__431; f_Manifest_manifestMembers = dtb__432; f_Manifest_manifestIsWorkspace = dtb__433; f_Manifest_manifestExports = dtb__434; f_Manifest_manifestDependencies = dtb__435; f_Manifest_manifestAppDependencies = dtb__436; f_Manifest_manifestTestDependencies = dtb__437; f_Manifest_manifestPath = dtb__438; f_Manifest_manifestDiagFormat = dtb__439; f_Manifest_manifestDiagWarnings = dtb__440; f_Manifest_manifestDiagMaxErrors = dtb__441; f_Manifest_manifestDiagLang = dtb__442; f_Manifest_manifestDiagDenyWarnings = dtb__443; f_Manifest_manifestRegistryIndex = dtb__444; f_Manifest_manifestLayers = dtb__445; f_Manifest_manifestCheckRules = dtb__446 } -> dtb__443
  | _ -> failwith "DT: impossible branch"
))

# 89 "Vunac/Frontend/Manifest.vuna"
let v_manifestRegistryIndex = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__447; f_Manifest_manifestMembers = dtb__448; f_Manifest_manifestIsWorkspace = dtb__449; f_Manifest_manifestExports = dtb__450; f_Manifest_manifestDependencies = dtb__451; f_Manifest_manifestAppDependencies = dtb__452; f_Manifest_manifestTestDependencies = dtb__453; f_Manifest_manifestPath = dtb__454; f_Manifest_manifestDiagFormat = dtb__455; f_Manifest_manifestDiagWarnings = dtb__456; f_Manifest_manifestDiagMaxErrors = dtb__457; f_Manifest_manifestDiagLang = dtb__458; f_Manifest_manifestDiagDenyWarnings = dtb__459; f_Manifest_manifestRegistryIndex = dtb__460; f_Manifest_manifestLayers = dtb__461; f_Manifest_manifestCheckRules = dtb__462 } -> dtb__460
  | _ -> failwith "DT: impossible branch"
))

# 91 "Vunac/Frontend/Manifest.vuna"
let v_manifestLayers = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__463; f_Manifest_manifestMembers = dtb__464; f_Manifest_manifestIsWorkspace = dtb__465; f_Manifest_manifestExports = dtb__466; f_Manifest_manifestDependencies = dtb__467; f_Manifest_manifestAppDependencies = dtb__468; f_Manifest_manifestTestDependencies = dtb__469; f_Manifest_manifestPath = dtb__470; f_Manifest_manifestDiagFormat = dtb__471; f_Manifest_manifestDiagWarnings = dtb__472; f_Manifest_manifestDiagMaxErrors = dtb__473; f_Manifest_manifestDiagLang = dtb__474; f_Manifest_manifestDiagDenyWarnings = dtb__475; f_Manifest_manifestRegistryIndex = dtb__476; f_Manifest_manifestLayers = dtb__477; f_Manifest_manifestCheckRules = dtb__478 } -> dtb__477
  | _ -> failwith "DT: impossible branch"
))

# 93 "Vunac/Frontend/Manifest.vuna"
let v_manifestCheckRules = (fun (p : t_Manifest) -> (match p with
  | { f_Manifest_manifestName = dtb__479; f_Manifest_manifestMembers = dtb__480; f_Manifest_manifestIsWorkspace = dtb__481; f_Manifest_manifestExports = dtb__482; f_Manifest_manifestDependencies = dtb__483; f_Manifest_manifestAppDependencies = dtb__484; f_Manifest_manifestTestDependencies = dtb__485; f_Manifest_manifestPath = dtb__486; f_Manifest_manifestDiagFormat = dtb__487; f_Manifest_manifestDiagWarnings = dtb__488; f_Manifest_manifestDiagMaxErrors = dtb__489; f_Manifest_manifestDiagLang = dtb__490; f_Manifest_manifestDiagDenyWarnings = dtb__491; f_Manifest_manifestRegistryIndex = dtb__492; f_Manifest_manifestLayers = dtb__493; f_Manifest_manifestCheckRules = dtb__494 } -> dtb__494
  | _ -> failwith "DT: impossible branch"
))

# 115 "Vunac/Frontend/Manifest.vuna"
let v_fieldSection = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__495; f_Field_fieldKey = dtb__496; f_Field_fieldKind = dtb__497 } -> dtb__495
  | _ -> failwith "DT: impossible branch"
))

# 116 "Vunac/Frontend/Manifest.vuna"
let v_fieldKey = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__498; f_Field_fieldKey = dtb__499; f_Field_fieldKind = dtb__500 } -> dtb__499
  | _ -> failwith "DT: impossible branch"
))

# 117 "Vunac/Frontend/Manifest.vuna"
let v_fieldKind = (fun (p : t_Field) -> (match p with
  | { f_Field_fieldSection = dtb__501; f_Field_fieldKey = dtb__502; f_Field_fieldKind = dtb__503 } -> dtb__503
  | _ -> failwith "DT: impossible branch"
))

# 121 "Vunac/Frontend/Manifest.vuna"
let v_depSourceFieldKey = (fun (p : t_DepSourceField) -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__504; f_DepSourceField_depSourceFieldSet = dtb__505 } -> dtb__504
  | _ -> failwith "DT: impossible branch"
))

# 122 "Vunac/Frontend/Manifest.vuna"
let v_depSourceFieldSet = (fun p -> (match p with
  | { f_DepSourceField_depSourceFieldKey = dtb__506; f_DepSourceField_depSourceFieldSet = dtb__507 } -> dtb__507
  | _ -> failwith "DT: impossible branch"
))

# 125 "Vunac/Frontend/Manifest.vuna"
let v_schemaFields = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__508; f_ManifestSchema_schemaDepKeys = dtb__509 } -> dtb__508
  | _ -> failwith "DT: impossible branch"
))

# 126 "Vunac/Frontend/Manifest.vuna"
let v_schemaDepKeys = (fun (p : t_ManifestSchema) -> (match p with
  | { f_ManifestSchema_schemaFields = dtb__510; f_ManifestSchema_schemaDepKeys = dtb__511 } -> dtb__511
  | _ -> failwith "DT: impossible branch"
))

# 151 "Vunac/Frontend/Manifest.vuna"
let v_depAccAlias = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__512; f_DepAcc_depAccPath = dtb__513; f_DepAcc_depAccGit = dtb__514; f_DepAcc_depAccRev = dtb__515; f_DepAcc_depAccUrl = dtb__516; f_DepAcc_depAccHash = dtb__517; f_DepAcc_depAccIdentity = dtb__518; f_DepAcc_depAccTableLine = dtb__519 } -> dtb__512
  | _ -> failwith "DT: impossible branch"
))

# 152 "Vunac/Frontend/Manifest.vuna"
let v_depAccPath = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__520; f_DepAcc_depAccPath = dtb__521; f_DepAcc_depAccGit = dtb__522; f_DepAcc_depAccRev = dtb__523; f_DepAcc_depAccUrl = dtb__524; f_DepAcc_depAccHash = dtb__525; f_DepAcc_depAccIdentity = dtb__526; f_DepAcc_depAccTableLine = dtb__527 } -> dtb__521
  | _ -> failwith "DT: impossible branch"
))

# 153 "Vunac/Frontend/Manifest.vuna"
let v_depAccGit = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__528; f_DepAcc_depAccPath = dtb__529; f_DepAcc_depAccGit = dtb__530; f_DepAcc_depAccRev = dtb__531; f_DepAcc_depAccUrl = dtb__532; f_DepAcc_depAccHash = dtb__533; f_DepAcc_depAccIdentity = dtb__534; f_DepAcc_depAccTableLine = dtb__535 } -> dtb__530
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vunac/Frontend/Manifest.vuna"
let v_depAccRev = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__536; f_DepAcc_depAccPath = dtb__537; f_DepAcc_depAccGit = dtb__538; f_DepAcc_depAccRev = dtb__539; f_DepAcc_depAccUrl = dtb__540; f_DepAcc_depAccHash = dtb__541; f_DepAcc_depAccIdentity = dtb__542; f_DepAcc_depAccTableLine = dtb__543 } -> dtb__539
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vunac/Frontend/Manifest.vuna"
let v_depAccUrl = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__544; f_DepAcc_depAccPath = dtb__545; f_DepAcc_depAccGit = dtb__546; f_DepAcc_depAccRev = dtb__547; f_DepAcc_depAccUrl = dtb__548; f_DepAcc_depAccHash = dtb__549; f_DepAcc_depAccIdentity = dtb__550; f_DepAcc_depAccTableLine = dtb__551 } -> dtb__548
  | _ -> failwith "DT: impossible branch"
))

# 156 "Vunac/Frontend/Manifest.vuna"
let v_depAccHash = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__552; f_DepAcc_depAccPath = dtb__553; f_DepAcc_depAccGit = dtb__554; f_DepAcc_depAccRev = dtb__555; f_DepAcc_depAccUrl = dtb__556; f_DepAcc_depAccHash = dtb__557; f_DepAcc_depAccIdentity = dtb__558; f_DepAcc_depAccTableLine = dtb__559 } -> dtb__557
  | _ -> failwith "DT: impossible branch"
))

# 157 "Vunac/Frontend/Manifest.vuna"
let v_depAccIdentity = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__560; f_DepAcc_depAccPath = dtb__561; f_DepAcc_depAccGit = dtb__562; f_DepAcc_depAccRev = dtb__563; f_DepAcc_depAccUrl = dtb__564; f_DepAcc_depAccHash = dtb__565; f_DepAcc_depAccIdentity = dtb__566; f_DepAcc_depAccTableLine = dtb__567 } -> dtb__566
  | _ -> failwith "DT: impossible branch"
))

# 158 "Vunac/Frontend/Manifest.vuna"
let v_depAccTableLine = (fun (p : t_DepAcc) -> (match p with
  | { f_DepAcc_depAccAlias = dtb__568; f_DepAcc_depAccPath = dtb__569; f_DepAcc_depAccGit = dtb__570; f_DepAcc_depAccRev = dtb__571; f_DepAcc_depAccUrl = dtb__572; f_DepAcc_depAccHash = dtb__573; f_DepAcc_depAccIdentity = dtb__574; f_DepAcc_depAccTableLine = dtb__575 } -> dtb__575
  | _ -> failwith "DT: impossible branch"
))
