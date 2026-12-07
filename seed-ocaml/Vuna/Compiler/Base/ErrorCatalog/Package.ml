open Vuna_runtime
type t_PkgError = C_PkgError_EmptyDependencyName | C_PkgError_EmptyMember | C_PkgError_EmptyPackageName | C_PkgError_MissingPackageName | C_PkgError_EmptyWorkspace | C_PkgError_NotPackage | C_PkgError_DependencyPathNotString of (string) | C_PkgError_DuplicateDependency of (string) | C_PkgError_EmptyDependencyPath of (string) | C_PkgError_ExpectedBool of (string) | C_PkgError_ExpectedString of (string) | C_PkgError_ExpectedInt of (string) | C_PkgError_InvalidDiagFormat of (string) | C_PkgError_InvalidDiagMaxErrors of (string) | C_PkgError_InvalidDiagLang of (string) | C_PkgError_ExpectedStringArray of (string) | C_PkgError_Invalid of (string) | C_PkgError_InvalidExportModule of (string) | C_PkgError_InvalidPackageName of (string) | C_PkgError_MissingManifest of (string) | C_PkgError_MissingBase of (string) | C_PkgError_LibraryWithoutEntry of (string) | C_PkgError_NoManifestUpward of (string) | C_PkgError_TomlSyntax of (string) | C_PkgError_DependencySourceMissing of (string) | C_PkgError_GitRevRequired of (string) | C_PkgError_HashMalformed of (string) | C_PkgError_IdentityMalformed of (string) | C_PkgError_MissingHash of (string) | C_PkgError_SourceConflict of (string) | C_PkgError_NotMaterialized of (string) | C_PkgError_FetchFailed of (string) | C_PkgError_IndexMalformed of (string) | C_PkgError_UnexpectedTopLevelKey of (string) | C_PkgError_UnknownSection of (string) | C_PkgError_LayerInvalidName of (string) | C_PkgError_LayerInvalidTarget of (string) | C_PkgError_LayerKeyMustBeQuoted of (string) | C_PkgError_LayerCycle of (string) | C_PkgError_PackageSectionInWorkspaceRoot of (string) | C_PkgError_UnknownKey of (string) * (string) | C_PkgError_UnknownSourceKey of (string) * (string) | C_PkgError_HashMismatch of (string) * (string) | C_PkgError_IdentityMismatch of (string) * (string) | C_PkgError_ProvenanceMismatch of (string) * (string) | C_PkgError_DuplicatePackageName of (string) * (string) * (string)
and t_PkgCode = C_PkgCode_PKG_uEmptyDependencyName | C_PkgCode_PKG_uEmptyMember | C_PkgCode_PKG_uEmptyPackageName | C_PkgCode_PKG_uMissingPackageName | C_PkgCode_PKG_uEmptyWorkspace | C_PkgCode_PKG_uNotPackage | C_PkgCode_PKG_uDependencyPathNotString | C_PkgCode_PKG_uDuplicateDependency | C_PkgCode_PKG_uEmptyDependencyPath | C_PkgCode_PKG_uExpectedBool | C_PkgCode_PKG_uExpectedString | C_PkgCode_PKG_uExpectedInt | C_PkgCode_PKG_uInvalidDiagFormat | C_PkgCode_PKG_uInvalidDiagMaxErrors | C_PkgCode_PKG_uInvalidDiagLang | C_PkgCode_PKG_uExpectedStringArray | C_PkgCode_PKG_uInvalid | C_PkgCode_PKG_uInvalidExportModule | C_PkgCode_PKG_uInvalidPackageName | C_PkgCode_PKG_uMissingManifest | C_PkgCode_PKG_uMissingBase | C_PkgCode_PKG_uLibraryWithoutEntry | C_PkgCode_PKG_uNoManifestUpward | C_PkgCode_PKG_uTomlSyntax | C_PkgCode_PKG_uDependencySourceMissing | C_PkgCode_PKG_uGitRevRequired | C_PkgCode_PKG_uHashMalformed | C_PkgCode_PKG_uIdentityMalformed | C_PkgCode_PKG_uMissingHash | C_PkgCode_PKG_uSourceConflict | C_PkgCode_PKG_uNotMaterialized | C_PkgCode_PKG_uFetchFailed | C_PkgCode_PKG_uIndexMalformed | C_PkgCode_PKG_uUnexpectedTopLevelKey | C_PkgCode_PKG_uUnknownSection | C_PkgCode_PKG_uLayerInvalidName | C_PkgCode_PKG_uLayerInvalidTarget | C_PkgCode_PKG_uLayerKeyMustBeQuoted | C_PkgCode_PKG_uLayerCycle | C_PkgCode_PKG_uPackageSectionInWorkspaceRoot | C_PkgCode_PKG_uUnknownKey | C_PkgCode_PKG_uUnknownSourceKey | C_PkgCode_PKG_uHashMismatch | C_PkgCode_PKG_uIdentityMismatch | C_PkgCode_PKG_uProvenanceMismatch | C_PkgCode_PKG_uDuplicatePackageName
and t_PkgEntry = { f_PkgEntry_pkgEntryCode : string; f_PkgEntry_pkgEntryTemplate : string; f_PkgEntry_pkgEntryDesc : string }

# 72 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Package_x36_46_x36_PkgCode = (Vuna_dCore.C_Show_Show ((fun sx -> (match sx with
  | C_PkgCode_PKG_uEmptyDependencyName -> "PKG_EmptyDependencyName"
  | C_PkgCode_PKG_uEmptyMember -> "PKG_EmptyMember"
  | C_PkgCode_PKG_uEmptyPackageName -> "PKG_EmptyPackageName"
  | C_PkgCode_PKG_uMissingPackageName -> "PKG_MissingPackageName"
  | C_PkgCode_PKG_uEmptyWorkspace -> "PKG_EmptyWorkspace"
  | C_PkgCode_PKG_uNotPackage -> "PKG_NotPackage"
  | C_PkgCode_PKG_uDependencyPathNotString -> "PKG_DependencyPathNotString"
  | C_PkgCode_PKG_uDuplicateDependency -> "PKG_DuplicateDependency"
  | C_PkgCode_PKG_uEmptyDependencyPath -> "PKG_EmptyDependencyPath"
  | C_PkgCode_PKG_uExpectedBool -> "PKG_ExpectedBool"
  | C_PkgCode_PKG_uExpectedString -> "PKG_ExpectedString"
  | C_PkgCode_PKG_uExpectedInt -> "PKG_ExpectedInt"
  | C_PkgCode_PKG_uInvalidDiagFormat -> "PKG_InvalidDiagFormat"
  | C_PkgCode_PKG_uInvalidDiagMaxErrors -> "PKG_InvalidDiagMaxErrors"
  | C_PkgCode_PKG_uInvalidDiagLang -> "PKG_InvalidDiagLang"
  | C_PkgCode_PKG_uExpectedStringArray -> "PKG_ExpectedStringArray"
  | C_PkgCode_PKG_uInvalid -> "PKG_Invalid"
  | C_PkgCode_PKG_uInvalidExportModule -> "PKG_InvalidExportModule"
  | C_PkgCode_PKG_uInvalidPackageName -> "PKG_InvalidPackageName"
  | C_PkgCode_PKG_uMissingManifest -> "PKG_MissingManifest"
  | C_PkgCode_PKG_uMissingBase -> "PKG_MissingBase"
  | C_PkgCode_PKG_uLibraryWithoutEntry -> "PKG_LibraryWithoutEntry"
  | C_PkgCode_PKG_uNoManifestUpward -> "PKG_NoManifestUpward"
  | C_PkgCode_PKG_uTomlSyntax -> "PKG_TomlSyntax"
  | C_PkgCode_PKG_uDependencySourceMissing -> "PKG_DependencySourceMissing"
  | C_PkgCode_PKG_uGitRevRequired -> "PKG_GitRevRequired"
  | C_PkgCode_PKG_uHashMalformed -> "PKG_HashMalformed"
  | C_PkgCode_PKG_uIdentityMalformed -> "PKG_IdentityMalformed"
  | C_PkgCode_PKG_uMissingHash -> "PKG_MissingHash"
  | C_PkgCode_PKG_uSourceConflict -> "PKG_SourceConflict"
  | C_PkgCode_PKG_uNotMaterialized -> "PKG_NotMaterialized"
  | C_PkgCode_PKG_uFetchFailed -> "PKG_FetchFailed"
  | C_PkgCode_PKG_uIndexMalformed -> "PKG_IndexMalformed"
  | C_PkgCode_PKG_uUnexpectedTopLevelKey -> "PKG_UnexpectedTopLevelKey"
  | C_PkgCode_PKG_uUnknownSection -> "PKG_UnknownSection"
  | C_PkgCode_PKG_uLayerInvalidName -> "PKG_LayerInvalidName"
  | C_PkgCode_PKG_uLayerInvalidTarget -> "PKG_LayerInvalidTarget"
  | C_PkgCode_PKG_uLayerKeyMustBeQuoted -> "PKG_LayerKeyMustBeQuoted"
  | C_PkgCode_PKG_uLayerCycle -> "PKG_LayerCycle"
  | C_PkgCode_PKG_uPackageSectionInWorkspaceRoot -> "PKG_PackageSectionInWorkspaceRoot"
  | C_PkgCode_PKG_uUnknownKey -> "PKG_UnknownKey"
  | C_PkgCode_PKG_uUnknownSourceKey -> "PKG_UnknownSourceKey"
  | C_PkgCode_PKG_uHashMismatch -> "PKG_HashMismatch"
  | C_PkgCode_PKG_uIdentityMismatch -> "PKG_IdentityMismatch"
  | C_PkgCode_PKG_uProvenanceMismatch -> "PKG_ProvenanceMismatch"
  | C_PkgCode_PKG_uDuplicatePackageName -> "PKG_DuplicatePackageName"
  | _ -> failwith "DT: impossible branch"
))))

# 72 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Package_x36_46_x36_PkgCode = (B_dClass_dEnumerate.C_Enumerate_Enumerate ((Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uEmptyDependencyName, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uEmptyMember, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uEmptyPackageName, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uMissingPackageName, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uEmptyWorkspace, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uNotPackage, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uDependencyPathNotString, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uDuplicateDependency, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uEmptyDependencyPath, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uExpectedBool, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uExpectedString, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uExpectedInt, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uInvalidDiagFormat, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uInvalidDiagMaxErrors, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uInvalidDiagLang, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uExpectedStringArray, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uInvalid, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uInvalidExportModule, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uInvalidPackageName, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uMissingManifest, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uMissingBase, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uLibraryWithoutEntry, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uNoManifestUpward, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uTomlSyntax, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uDependencySourceMissing, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uGitRevRequired, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uHashMalformed, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uIdentityMalformed, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uMissingHash, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uSourceConflict, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uNotMaterialized, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uFetchFailed, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uIndexMalformed, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uUnexpectedTopLevelKey, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uUnknownSection, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uLayerInvalidName, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uLayerInvalidTarget, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uLayerKeyMustBeQuoted, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uLayerCycle, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uPackageSectionInWorkspaceRoot, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uUnknownKey, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uUnknownSourceKey, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uHashMismatch, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uIdentityMismatch, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uProvenanceMismatch, (Vuna_dCore.C_List__x58__x58_ (C_PkgCode_PKG_uDuplicatePackageName, Vuna_dCore.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

# 125 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgCodeText = (fun (c : t_PkgCode) -> ((Vuna_dCore.v_show v_Show_u80a6a2355a295350_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Package_x36_46_x36_PkgCode) c))

# 129 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgCodeOf = (fun (mc0 : t_PkgError) -> (match mc0 with
  | C_PkgError_DuplicatePackageName (dtb__0, dtb__1, dtb__2) -> C_PkgCode_PKG_uDuplicatePackageName
  | C_PkgError_ProvenanceMismatch (dtb__3, dtb__4) -> C_PkgCode_PKG_uProvenanceMismatch
  | C_PkgError_IdentityMismatch (dtb__5, dtb__6) -> C_PkgCode_PKG_uIdentityMismatch
  | C_PkgError_HashMismatch (dtb__7, dtb__8) -> C_PkgCode_PKG_uHashMismatch
  | C_PkgError_UnknownSourceKey (dtb__9, dtb__10) -> C_PkgCode_PKG_uUnknownSourceKey
  | C_PkgError_UnknownKey (dtb__11, dtb__12) -> C_PkgCode_PKG_uUnknownKey
  | C_PkgError_PackageSectionInWorkspaceRoot (dtb__13) -> C_PkgCode_PKG_uPackageSectionInWorkspaceRoot
  | C_PkgError_LayerCycle (dtb__14) -> C_PkgCode_PKG_uLayerCycle
  | C_PkgError_LayerKeyMustBeQuoted (dtb__15) -> C_PkgCode_PKG_uLayerKeyMustBeQuoted
  | C_PkgError_LayerInvalidTarget (dtb__16) -> C_PkgCode_PKG_uLayerInvalidTarget
  | C_PkgError_LayerInvalidName (dtb__17) -> C_PkgCode_PKG_uLayerInvalidName
  | C_PkgError_UnknownSection (dtb__18) -> C_PkgCode_PKG_uUnknownSection
  | C_PkgError_UnexpectedTopLevelKey (dtb__19) -> C_PkgCode_PKG_uUnexpectedTopLevelKey
  | C_PkgError_IndexMalformed (dtb__20) -> C_PkgCode_PKG_uIndexMalformed
  | C_PkgError_FetchFailed (dtb__21) -> C_PkgCode_PKG_uFetchFailed
  | C_PkgError_NotMaterialized (dtb__22) -> C_PkgCode_PKG_uNotMaterialized
  | C_PkgError_SourceConflict (dtb__23) -> C_PkgCode_PKG_uSourceConflict
  | C_PkgError_MissingHash (dtb__24) -> C_PkgCode_PKG_uMissingHash
  | C_PkgError_IdentityMalformed (dtb__25) -> C_PkgCode_PKG_uIdentityMalformed
  | C_PkgError_HashMalformed (dtb__26) -> C_PkgCode_PKG_uHashMalformed
  | C_PkgError_GitRevRequired (dtb__27) -> C_PkgCode_PKG_uGitRevRequired
  | C_PkgError_DependencySourceMissing (dtb__28) -> C_PkgCode_PKG_uDependencySourceMissing
  | C_PkgError_TomlSyntax (dtb__29) -> C_PkgCode_PKG_uTomlSyntax
  | C_PkgError_NoManifestUpward (dtb__30) -> C_PkgCode_PKG_uNoManifestUpward
  | C_PkgError_LibraryWithoutEntry (dtb__31) -> C_PkgCode_PKG_uLibraryWithoutEntry
  | C_PkgError_MissingBase (dtb__32) -> C_PkgCode_PKG_uMissingBase
  | C_PkgError_MissingManifest (dtb__33) -> C_PkgCode_PKG_uMissingManifest
  | C_PkgError_InvalidPackageName (dtb__34) -> C_PkgCode_PKG_uInvalidPackageName
  | C_PkgError_InvalidExportModule (dtb__35) -> C_PkgCode_PKG_uInvalidExportModule
  | C_PkgError_Invalid (dtb__36) -> C_PkgCode_PKG_uInvalid
  | C_PkgError_ExpectedStringArray (dtb__37) -> C_PkgCode_PKG_uExpectedStringArray
  | C_PkgError_InvalidDiagLang (dtb__38) -> C_PkgCode_PKG_uInvalidDiagLang
  | C_PkgError_InvalidDiagMaxErrors (dtb__39) -> C_PkgCode_PKG_uInvalidDiagMaxErrors
  | C_PkgError_InvalidDiagFormat (dtb__40) -> C_PkgCode_PKG_uInvalidDiagFormat
  | C_PkgError_ExpectedInt (dtb__41) -> C_PkgCode_PKG_uExpectedInt
  | C_PkgError_ExpectedString (dtb__42) -> C_PkgCode_PKG_uExpectedString
  | C_PkgError_ExpectedBool (dtb__43) -> C_PkgCode_PKG_uExpectedBool
  | C_PkgError_EmptyDependencyPath (dtb__44) -> C_PkgCode_PKG_uEmptyDependencyPath
  | C_PkgError_DuplicateDependency (dtb__45) -> C_PkgCode_PKG_uDuplicateDependency
  | C_PkgError_DependencyPathNotString (dtb__46) -> C_PkgCode_PKG_uDependencyPathNotString
  | C_PkgError_NotPackage -> C_PkgCode_PKG_uNotPackage
  | C_PkgError_EmptyWorkspace -> C_PkgCode_PKG_uEmptyWorkspace
  | C_PkgError_MissingPackageName -> C_PkgCode_PKG_uMissingPackageName
  | C_PkgError_EmptyPackageName -> C_PkgCode_PKG_uEmptyPackageName
  | C_PkgError_EmptyMember -> C_PkgCode_PKG_uEmptyMember
  | C_PkgError_EmptyDependencyName -> C_PkgCode_PKG_uEmptyDependencyName
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgCode = (fun (e : t_PkgError) -> (v_pkgCodeText (v_pkgCodeOf e)))

# 184 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgTemplate = (fun (mc0 : t_PkgCode) -> (match mc0 with
  | C_PkgCode_PKG_uDuplicatePackageName -> "duplicate package name \"<0>\" in <1> and <2> (package names must be unique within a dependency graph)"
  | C_PkgCode_PKG_uProvenanceMismatch -> "package \"<0>\" was not fetched from the declared source: <1> (run: vuna deps fetch)"
  | C_PkgCode_PKG_uIdentityMismatch -> "package \"<0>\" identity mismatch: <1>"
  | C_PkgCode_PKG_uHashMismatch -> "package \"<0>\" content hash mismatch: <1>"
  | C_PkgCode_PKG_uIndexMalformed -> "invalid package index: <0>"
  | C_PkgCode_PKG_uFetchFailed -> "cannot fetch package: <0>"
  | C_PkgCode_PKG_uNotMaterialized -> "package \"<0>\" is not in the local store (run: vuna deps fetch)"
  | C_PkgCode_PKG_uSourceConflict -> "dependency \"<0>\" specifies more than one source (path / git / url)"
  | C_PkgCode_PKG_uMissingHash -> "dependency \"<0>\" must have a hash (only path dependencies may omit it)"
  | C_PkgCode_PKG_uIdentityMalformed -> "invalid dependency identity \"<0>\" (expected sha256:<64 hex>)"
  | C_PkgCode_PKG_uHashMalformed -> "invalid dependency hash \"<0>\" (expected sha256:<64 hex>)"
  | C_PkgCode_PKG_uGitRevRequired -> "missing rev for git dependency \"<0>\""
  | C_PkgCode_PKG_uDependencySourceMissing -> "dependency \"<0>\" must specify path, git (with rev) or url"
  | C_PkgCode_PKG_uUnknownSourceKey -> "unknown key \"<0>\" in [dependencies.<1>]"
  | C_PkgCode_PKG_uUnknownKey -> "unknown key \"<0>\" in [<1>]"
  | C_PkgCode_PKG_uPackageSectionInWorkspaceRoot -> "section [<0>] is not allowed in a workspace root without [package]"
  | C_PkgCode_PKG_uLayerCycle -> "layer dependency cycle: <0>"
  | C_PkgCode_PKG_uLayerKeyMustBeQuoted -> "layer \"<0>\" must be a quoted key in [layers] (\"<0>\" = [...])"
  | C_PkgCode_PKG_uLayerInvalidTarget -> "invalid layer target \"<0>\" (expected a module prefix such as Vuna.Compiler.Base)"
  | C_PkgCode_PKG_uLayerInvalidName -> "invalid layer name \"<0>\" (expected a module prefix such as Vuna.Ir)"
  | C_PkgCode_PKG_uUnknownSection -> "unknown section [<0>]"
  | C_PkgCode_PKG_uUnexpectedTopLevelKey -> "unexpected top-level key \"<0>\""
  | C_PkgCode_PKG_uTomlSyntax -> "<0>"
  | C_PkgCode_PKG_uNoManifestUpward -> "missing vuna.toml upward from <0>"
  | C_PkgCode_PKG_uLibraryWithoutEntry -> "library package <0> must have app/Main.vuna (executable) or [export].modules (library)"
  | C_PkgCode_PKG_uMissingBase -> "cannot locate vuna-base: tried <0> (set VUNA_BASE to a directory containing vuna.toml)"
  | C_PkgCode_PKG_uMissingManifest -> "missing vuna.toml in <0>"
  | C_PkgCode_PKG_uInvalidPackageName -> "invalid package name \"<0>\" (allowed characters: a-z, 0-9, '-')"
  | C_PkgCode_PKG_uInvalidExportModule -> "invalid export module \"<0>\" (segments must match [A-Z][A-Za-z0-9_]*)"
  | C_PkgCode_PKG_uInvalid -> "<0>"
  | C_PkgCode_PKG_uExpectedStringArray -> "expected an array of strings for \"<0>\""
  | C_PkgCode_PKG_uInvalidDiagLang -> "invalid [diagnostics] lang \"<0>\" (expected en|zh)"
  | C_PkgCode_PKG_uInvalidDiagMaxErrors -> "invalid [diagnostics] max-errors \"<0>\" (expected a positive integer)"
  | C_PkgCode_PKG_uInvalidDiagFormat -> "invalid [diagnostics] format \"<0>\" (expected short|human|json|sarif)"
  | C_PkgCode_PKG_uExpectedInt -> "expected an integer for \"<0>\""
  | C_PkgCode_PKG_uExpectedString -> "expected a string for \"<0>\""
  | C_PkgCode_PKG_uExpectedBool -> "expected a boolean for \"<0>\""
  | C_PkgCode_PKG_uEmptyDependencyPath -> "dependency \"<0>\" path must not be empty"
  | C_PkgCode_PKG_uDuplicateDependency -> "duplicate dependency \"<0>\""
  | C_PkgCode_PKG_uDependencyPathNotString -> "dependency \"<0>\" must have a string relative path"
  | C_PkgCode_PKG_uNotPackage -> "manifest has no [package] (a workspace root is not a package; run inside a member package)"
  | C_PkgCode_PKG_uEmptyWorkspace -> "workspace root without [package] must declare [workspace].members"
  | C_PkgCode_PKG_uMissingPackageName -> "missing [package] name"
  | C_PkgCode_PKG_uEmptyPackageName -> "package name must not be empty"
  | C_PkgCode_PKG_uEmptyMember -> "workspace member must not be empty"
  | C_PkgCode_PKG_uEmptyDependencyName -> "dependency name must not be empty"
  | _ -> failwith "DT: impossible branch"
))

# 249 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgDesc = (fun (mc0 : t_PkgCode) -> (match mc0 with
  | C_PkgCode_PKG_uDuplicatePackageName -> "\228\190\157\232\181\150\229\155\190\229\134\133\229\140\133\229\144\141\233\135\141\229\164\141"
  | C_PkgCode_PKG_uProvenanceMismatch -> "\229\140\133\229\135\186\229\164\132\228\184\142 store \232\174\176\229\189\149\228\184\141\231\172\166"
  | C_PkgCode_PKG_uIdentityMismatch -> "\229\140\133\232\175\173\228\185\137\232\186\171\228\187\189\228\184\141\231\172\166"
  | C_PkgCode_PKG_uHashMismatch -> "\229\140\133\229\134\133\229\174\185\230\145\152\232\166\129\228\184\141\231\172\166"
  | C_PkgCode_PKG_uUnknownSourceKey -> "\228\190\157\232\181\150\232\161\168\230\156\170\231\159\165 key"
  | C_PkgCode_PKG_uUnknownKey -> "section \229\134\133\230\156\170\231\159\165 key"
  | C_PkgCode_PKG_uPackageSectionInWorkspaceRoot -> "\232\153\154\230\139\159\230\160\185\229\135\186\231\142\176\229\140\133\232\175\173\228\185\137\230\174\181"
  | C_PkgCode_PKG_uLayerCycle -> "\229\177\130\228\190\157\232\181\150\229\190\170\231\142\175"
  | C_PkgCode_PKG_uLayerKeyMustBeQuoted -> "\229\177\130\233\148\174\230\156\170\229\138\160\229\188\149\229\143\183"
  | C_PkgCode_PKG_uLayerInvalidTarget -> "\229\177\130\231\155\174\230\160\135\233\157\158\230\179\149"
  | C_PkgCode_PKG_uLayerInvalidName -> "\229\177\130\229\144\141\233\157\158\230\179\149"
  | C_PkgCode_PKG_uUnknownSection -> "\230\156\170\231\159\165 section"
  | C_PkgCode_PKG_uUnexpectedTopLevelKey -> "\233\161\182\229\177\130\230\156\170\231\159\165 key"
  | C_PkgCode_PKG_uIndexMalformed -> "\229\140\133\231\180\162\229\188\149\230\160\188\229\188\143\233\157\158\230\179\149"
  | C_PkgCode_PKG_uFetchFailed -> "\229\143\150\229\140\133\229\164\177\232\180\165"
  | C_PkgCode_PKG_uNotMaterialized -> "\229\140\133\230\156\170\231\137\169\229\140\150"
  | C_PkgCode_PKG_uSourceConflict -> "\228\190\157\232\181\150\230\186\144\229\134\178\231\170\129"
  | C_PkgCode_PKG_uMissingHash -> "\228\184\141\229\143\175\229\143\152\230\186\144\231\188\186\229\147\136\229\184\140"
  | C_PkgCode_PKG_uIdentityMalformed -> "\228\190\157\232\181\150\232\186\171\228\187\189\230\160\188\229\188\143\233\157\158\230\179\149"
  | C_PkgCode_PKG_uHashMalformed -> "\228\190\157\232\181\150\229\147\136\229\184\140\230\160\188\229\188\143\233\157\158\230\179\149"
  | C_PkgCode_PKG_uGitRevRequired -> "git \228\190\157\232\181\150\231\188\186\228\191\174\232\174\162"
  | C_PkgCode_PKG_uDependencySourceMissing -> "\228\190\157\232\181\150\230\156\170\230\140\135\229\174\154\230\186\144"
  | C_PkgCode_PKG_uTomlSyntax -> "vuna.toml \232\175\173\230\179\149\233\148\153\232\175\175"
  | C_PkgCode_PKG_uNoManifestUpward -> "\229\144\145\228\184\138\230\137\190\228\184\141\229\136\176 vuna.toml"
  | C_PkgCode_PKG_uLibraryWithoutEntry -> "\229\186\147\229\140\133\231\188\186\229\133\165\229\143\163\230\136\150\229\175\188\229\135\186"
  | C_PkgCode_PKG_uMissingBase -> "\230\137\190\228\184\141\229\136\176 vuna-base"
  | C_PkgCode_PKG_uMissingManifest -> "\230\137\190\228\184\141\229\136\176 vuna.toml"
  | C_PkgCode_PKG_uInvalidPackageName -> "\233\157\158\230\179\149\229\140\133\229\144\141"
  | C_PkgCode_PKG_uInvalidExportModule -> "\233\157\158\230\179\149\229\175\188\229\135\186\230\168\161\229\157\151\229\144\141"
  | C_PkgCode_PKG_uInvalid -> "\233\128\154\231\148\168\230\184\133\229\141\149\228\184\142\229\140\133\229\155\190\233\148\153\232\175\175"
  | C_PkgCode_PKG_uExpectedStringArray -> "\229\173\151\231\172\166\228\184\178\230\149\176\231\187\132\229\173\151\230\174\181\231\177\187\229\158\139\233\148\153\232\175\175"
  | C_PkgCode_PKG_uInvalidDiagLang -> "\233\157\158\230\179\149\232\175\138\230\150\173\232\175\173\232\168\128"
  | C_PkgCode_PKG_uInvalidDiagMaxErrors -> "\233\157\158\230\179\149 max-errors"
  | C_PkgCode_PKG_uInvalidDiagFormat -> "\233\157\158\230\179\149\232\175\138\230\150\173\230\160\188\229\188\143"
  | C_PkgCode_PKG_uExpectedInt -> "\230\149\180\230\149\176\229\173\151\230\174\181\231\177\187\229\158\139\233\148\153\232\175\175"
  | C_PkgCode_PKG_uExpectedString -> "\229\173\151\231\172\166\228\184\178\229\173\151\230\174\181\231\177\187\229\158\139\233\148\153\232\175\175"
  | C_PkgCode_PKG_uExpectedBool -> "\229\184\131\229\176\148\229\173\151\230\174\181\231\177\187\229\158\139\233\148\153\232\175\175"
  | C_PkgCode_PKG_uEmptyDependencyPath -> "\228\190\157\232\181\150\232\183\175\229\190\132\228\184\186\231\169\186"
  | C_PkgCode_PKG_uDuplicateDependency -> "\233\135\141\229\164\141\228\190\157\232\181\150"
  | C_PkgCode_PKG_uDependencyPathNotString -> "\228\190\157\232\181\150\232\183\175\229\190\132\229\191\133\233\161\187\230\152\175\229\173\151\231\172\166\228\184\178"
  | C_PkgCode_PKG_uNotPackage -> "workspace \230\160\185\228\184\141\232\131\189\229\189\147\229\140\133\228\189\191\231\148\168"
  | C_PkgCode_PKG_uEmptyWorkspace -> "\232\153\154\230\139\159 workspace \230\160\185\230\178\161\230\156\137 members"
  | C_PkgCode_PKG_uMissingPackageName -> "\231\188\186 [package] \231\154\132 name"
  | C_PkgCode_PKG_uEmptyPackageName -> "\229\140\133\229\144\141\228\184\186\231\169\186"
  | C_PkgCode_PKG_uEmptyMember -> "workspace \230\136\144\229\145\152\228\184\186\231\169\186"
  | C_PkgCode_PKG_uEmptyDependencyName -> "\228\190\157\232\181\150\229\144\141\228\184\186\231\169\186"
  | _ -> failwith "DT: impossible branch"
))

# 298 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgMsg = (fun (e : t_PkgError) (args : string Vuna_dCore.t_Vec) -> (let c = (v_pkgCodeOf e) in (((((Base_dDiagnostic.v_diagNoLoc Base_dDiagnostic.C_Severity_SevError) Base_dDiagnostic.C_Phase_PhLoad) Base_dDiagnostic.C_Category_CatPackage) (v_pkgCodeText c)) ((Base_dErrorCatalog_dCatalogSupport.v_diagBody (v_pkgTemplate c)) args))))

# 305 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgSpan = (fun (path : string) (line : int) -> (if (path = "") then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ Base_dLoc.f_Span_spanFile = path; Base_dLoc.f_Span_spanStartLine = line; Base_dLoc.f_Span_spanStartCol = 1; Base_dLoc.f_Span_spanEndLine = line; Base_dLoc.f_Span_spanEndCol = 1; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }))))

# 309 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_atSpan = (fun (mc0 : Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) (mc1 : Base_dDiagnostic.t_Diagnostic) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__47) -> ((Base_dDiagnostic.v_withLabel { Base_dDiagnostic.f_Label_labelSpan = (B_dData_dMaybe.C_Maybe_Just (dtb__47)); Base_dDiagnostic.f_Label_labelText = ""; Base_dDiagnostic.f_Label_labelStyle = Base_dDiagnostic.C_LabelStyle_LabelPrimary; Base_dDiagnostic.f_Label_labelProvenance = B_dData_dMaybe.C_Maybe_Nothing }) mc1)
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 314 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgAt = (fun (path : string) (line : int) (e : t_PkgError) (args : string Vuna_dCore.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((v_atSpan ((v_pkgSpan path) line)) ((v_pkgMsg e) args)))))

# 318 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgPath = (fun (path : string) (e : t_PkgError) (args : string Vuna_dCore.t_Vec) -> ((((v_pkgAt path) 1) e) args))

# 322 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgNoLoc = (fun (e : t_PkgError) (args : string Vuna_dCore.t_Vec) -> (Base_dDiagnostic.C_Check_ErrC (((Base_dDiagnostic.v_withAbsent Base_dDiagnostic.C_NoSourceReason_NsPackageGraph) ((v_pkgMsg e) args)))))

# 326 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgNoLoc1 = (fun (e : t_PkgError) (a0 : string) -> ((v_pkgNoLoc e) (Vuna_dCore.C_Vec__x58__x58_ (a0, Vuna_dCore.C_Vec_Nil))))

# 330 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgAt0 = (fun (path : string) (line : int) (e : t_PkgError) -> ((((v_pkgAt path) line) e) Vuna_dCore.C_Vec_Nil))

# 334 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgAt1 = (fun (path : string) (line : int) (e : t_PkgError) (a0 : string) -> ((((v_pkgAt path) line) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, Vuna_dCore.C_Vec_Nil))))

# 338 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgAt2 = (fun (path : string) (line : int) (e : t_PkgError) (a0 : string) (a1 : string) -> ((((v_pkgAt path) line) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, Vuna_dCore.C_Vec_Nil))))))

# 342 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgPath0 = (fun (path : string) (e : t_PkgError) -> (((v_pkgPath path) e) Vuna_dCore.C_Vec_Nil))

# 346 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgPath1 = (fun (path : string) (e : t_PkgError) (a0 : string) -> (((v_pkgPath path) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, Vuna_dCore.C_Vec_Nil))))

# 350 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgPath2 = (fun (path : string) (e : t_PkgError) (a0 : string) (a1 : string) -> (((v_pkgPath path) e) (Vuna_dCore.C_Vec__x58__x58_ (a0, (Vuna_dCore.C_Vec__x58__x58_ (a1, Vuna_dCore.C_Vec_Nil))))))

# 354 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgInvalid = (fun (msg : string) -> ((v_pkgNoLoc (C_PkgError_Invalid (msg))) (Vuna_dCore.C_Vec__x58__x58_ (msg, Vuna_dCore.C_Vec_Nil))))

# 363 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_allPkgCodes = (B_dClass_dEnumerate.v_allValues v_Enumerate_u6f4d383ea39441f9_uVuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Package_x36_46_x36_PkgCode)

# 367 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgAll = ((B_dData_dList.v_map (fun (c : t_PkgCode) -> { f_PkgEntry_pkgEntryCode = (v_pkgCodeText c); f_PkgEntry_pkgEntryTemplate = (v_pkgTemplate c); f_PkgEntry_pkgEntryDesc = (v_pkgDesc c) })) v_allPkgCodes)

# 358 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgEntryCode = (fun (p : t_PkgEntry) -> (match p with
  | { f_PkgEntry_pkgEntryCode = dtb__48; f_PkgEntry_pkgEntryTemplate = dtb__49; f_PkgEntry_pkgEntryDesc = dtb__50 } -> dtb__48
  | _ -> failwith "DT: impossible branch"
))

# 359 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgEntryTemplate = (fun (p : t_PkgEntry) -> (match p with
  | { f_PkgEntry_pkgEntryCode = dtb__51; f_PkgEntry_pkgEntryTemplate = dtb__52; f_PkgEntry_pkgEntryDesc = dtb__53 } -> dtb__52
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Base/ErrorCatalog/Package.vuna"
let v_pkgEntryDesc = (fun (p : t_PkgEntry) -> (match p with
  | { f_PkgEntry_pkgEntryCode = dtb__54; f_PkgEntry_pkgEntryTemplate = dtb__55; f_PkgEntry_pkgEntryDesc = dtb__56 } -> dtb__56
  | _ -> failwith "DT: impossible branch"
))
