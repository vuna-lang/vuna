.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 42
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgCodeOf\000"
.Llit_1:
  .quad 44
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgTemplate\000"
.Llit_2:
  .quad 100
  .ascii "duplicate package name \"<0>\" in <1> and <2> (package names must be unique within a dependency graph)"
.Llit_3:
  .quad 82
  .ascii "package \"<0>\" was not fetched from the declared source: <1> (run: vuna deps fetch)"
.Llit_4:
  .quad 36
  .ascii "package \"<0>\" identity mismatch: <1>"
.Llit_5:
  .quad 40
  .ascii "package \"<0>\" content hash mismatch: <1>"
.Llit_6:
  .quad 26
  .ascii "invalid package index: <0>"
.Llit_7:
  .quad 25
  .ascii "cannot fetch package: <0>"
.Llit_8:
  .quad 62
  .ascii "package \"<0>\" is not in the local store (run: vuna deps fetch)"
.Llit_9:
  .quad 66
  .ascii "dependency \"<0>\" specifies more than one source (path / git / url)"
.Llit_10:
  .quad 70
  .ascii "dependency \"<0>\" must have a hash (only path dependencies may omit it)"
.Llit_11:
  .quad 60
  .ascii "invalid dependency identity \"<0>\" (expected sha256:<64 hex>)"
.Llit_12:
  .quad 56
  .ascii "invalid dependency hash \"<0>\" (expected sha256:<64 hex>)"
.Llit_13:
  .quad 36
  .ascii "missing rev for git dependency \"<0>\""
.Llit_14:
  .quad 57
  .ascii "dependency \"<0>\" must specify path, git (with rev) or url"
.Llit_15:
  .quad 39
  .ascii "unknown key \"<0>\" in [dependencies.<1>]"
.Llit_16:
  .quad 26
  .ascii "unknown key \"<0>\" in [<1>]"
.Llit_17:
  .quad 66
  .ascii "section [<0>] is not allowed in a workspace root without [package]"
.Llit_18:
  .quad 27
  .ascii "layer dependency cycle: <0>"
.Llit_19:
  .quad 60
  .ascii "layer \"<0>\" must be a quoted key in [layers] (\"<0>\" = [...])"
.Llit_20:
  .quad 72
  .ascii "invalid layer target \"<0>\" (expected a module prefix such as Vunac.Base)"
.Llit_21:
  .quad 67
  .ascii "invalid layer name \"<0>\" (expected a module prefix such as Vuna.Ir)"
.Llit_22:
  .quad 21
  .ascii "unknown section [<0>]"
.Llit_23:
  .quad 30
  .ascii "unexpected top-level key \"<0>\""
.Llit_24:
  .quad 3
  .ascii "<0>"
.Llit_25:
  .quad 33
  .ascii "missing vuna.toml upward from <0>"
.Llit_26:
  .quad 86
  .ascii "library package <0> must have app/Main.vuna (executable) or [export].modules (library)"
.Llit_27:
  .quad 86
  .ascii "cannot locate vuna-base: tried <0> (set VUNA_BASE to a directory containing vuna.toml)"
.Llit_28:
  .quad 24
  .ascii "missing vuna.toml in <0>"
.Llit_29:
  .quad 62
  .ascii "invalid package name \"<0>\" (allowed characters: a-z, 0-9, '-')"
.Llit_30:
  .quad 68
  .ascii "invalid export module \"<0>\" (segments must match [A-Z][A-Za-z0-9_]*)"
.Llit_31:
  .quad 38
  .ascii "expected an array of strings for \"<0>\""
.Llit_32:
  .quad 49
  .ascii "invalid [diagnostics] lang \"<0>\" (expected en|zh)"
.Llit_33:
  .quad 68
  .ascii "invalid [diagnostics] max-errors \"<0>\" (expected a positive integer)"
.Llit_34:
  .quad 68
  .ascii "invalid [diagnostics] format \"<0>\" (expected short|human|json|sarif)"
.Llit_35:
  .quad 29
  .ascii "expected an integer for \"<0>\""
.Llit_36:
  .quad 27
  .ascii "expected a string for \"<0>\""
.Llit_37:
  .quad 28
  .ascii "expected a boolean for \"<0>\""
.Llit_38:
  .quad 39
  .ascii "dependency \"<0>\" path must not be empty"
.Llit_39:
  .quad 26
  .ascii "duplicate dependency \"<0>\""
.Llit_40:
  .quad 49
  .ascii "dependency \"<0>\" must have a string relative path"
.Llit_41:
  .quad 90
  .ascii "manifest has no [package] (a workspace root is not a package; run inside a member package)"
.Llit_42:
  .quad 65
  .ascii "workspace root without [package] must declare [workspace].members"
.Llit_43:
  .quad 22
  .ascii "missing [package] name"
.Llit_44:
  .quad 30
  .ascii "package name must not be empty"
.Llit_45:
  .quad 34
  .ascii "workspace member must not be empty"
.Llit_46:
  .quad 33
  .ascii "dependency name must not be empty"
.Llit_47:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgDesc\000"
.Llit_48:
  .quad 24
  .ascii "\344\276\235\350\265\226\345\233\276\345\206\205\345\214\205\345\220\215\351\207\215\345\244\215"
.Llit_49:
  .quad 31
  .ascii "\345\214\205\345\207\272\345\244\204\344\270\216 store \350\256\260\345\275\225\344\270\215\347\254\246"
.Llit_50:
  .quad 21
  .ascii "\345\214\205\350\257\255\344\271\211\350\272\253\344\273\275\344\270\215\347\254\246"
.Llit_51:
  .quad 21
  .ascii "\345\214\205\345\206\205\345\256\271\346\221\230\350\246\201\344\270\215\347\254\246"
.Llit_52:
  .quad 19
  .ascii "\344\276\235\350\265\226\350\241\250\346\234\252\347\237\245 key"
.Llit_53:
  .quad 21
  .ascii "section \345\206\205\346\234\252\347\237\245 key"
.Llit_54:
  .quad 27
  .ascii "\350\231\232\346\213\237\346\240\271\345\207\272\347\216\260\345\214\205\350\257\255\344\271\211\346\256\265"
.Llit_55:
  .quad 15
  .ascii "\345\261\202\344\276\235\350\265\226\345\276\252\347\216\257"
.Llit_56:
  .quad 18
  .ascii "\345\261\202\351\224\256\346\234\252\345\212\240\345\274\225\345\217\267"
.Llit_57:
  .quad 15
  .ascii "\345\261\202\347\233\256\346\240\207\351\235\236\346\263\225"
.Llit_58:
  .quad 12
  .ascii "\345\261\202\345\220\215\351\235\236\346\263\225"
.Llit_59:
  .quad 14
  .ascii "\346\234\252\347\237\245 section"
.Llit_60:
  .quad 16
  .ascii "\351\241\266\345\261\202\346\234\252\347\237\245 key"
.Llit_61:
  .quad 21
  .ascii "\345\214\205\347\264\242\345\274\225\346\240\274\345\274\217\351\235\236\346\263\225"
.Llit_62:
  .quad 12
  .ascii "\345\217\226\345\214\205\345\244\261\350\264\245"
.Llit_63:
  .quad 12
  .ascii "\345\214\205\346\234\252\347\211\251\345\214\226"
.Llit_64:
  .quad 15
  .ascii "\344\276\235\350\265\226\346\272\220\345\206\262\347\252\201"
.Llit_65:
  .quad 21
  .ascii "\344\270\215\345\217\257\345\217\230\346\272\220\347\274\272\345\223\210\345\270\214"
.Llit_66:
  .quad 24
  .ascii "\344\276\235\350\265\226\350\272\253\344\273\275\346\240\274\345\274\217\351\235\236\346\263\225"
.Llit_67:
  .quad 24
  .ascii "\344\276\235\350\265\226\345\223\210\345\270\214\346\240\274\345\274\217\351\235\236\346\263\225"
.Llit_68:
  .quad 19
  .ascii "git \344\276\235\350\265\226\347\274\272\344\277\256\350\256\242"
.Llit_69:
  .quad 18
  .ascii "\344\276\235\350\265\226\346\234\252\346\214\207\345\256\232\346\272\220"
.Llit_70:
  .quad 22
  .ascii "vuna.toml \350\257\255\346\263\225\351\224\231\350\257\257"
.Llit_71:
  .quad 25
  .ascii "\345\220\221\344\270\212\346\211\276\344\270\215\345\210\260 vuna.toml"
.Llit_72:
  .quad 24
  .ascii "\345\272\223\345\214\205\347\274\272\345\205\245\345\217\243\346\210\226\345\257\274\345\207\272"
.Llit_73:
  .quad 19
  .ascii "\346\211\276\344\270\215\345\210\260 vuna-base"
.Llit_74:
  .quad 19
  .ascii "\346\211\276\344\270\215\345\210\260 vuna.toml"
.Llit_75:
  .quad 12
  .ascii "\351\235\236\346\263\225\345\214\205\345\220\215"
.Llit_76:
  .quad 21
  .ascii "\351\235\236\346\263\225\345\257\274\345\207\272\346\250\241\345\235\227\345\220\215"
.Llit_77:
  .quad 27
  .ascii "\351\200\232\347\224\250\346\270\205\345\215\225\344\270\216\345\214\205\345\233\276\351\224\231\350\257\257"
.Llit_78:
  .quad 33
  .ascii "\345\255\227\347\254\246\344\270\262\346\225\260\347\273\204\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_79:
  .quad 18
  .ascii "\351\235\236\346\263\225\350\257\212\346\226\255\350\257\255\350\250\200"
.Llit_80:
  .quad 17
  .ascii "\351\235\236\346\263\225 max-errors"
.Llit_81:
  .quad 18
  .ascii "\351\235\236\346\263\225\350\257\212\346\226\255\346\240\274\345\274\217"
.Llit_82:
  .quad 24
  .ascii "\346\225\264\346\225\260\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_83:
  .quad 27
  .ascii "\345\255\227\347\254\246\344\270\262\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_84:
  .quad 24
  .ascii "\345\270\203\345\260\224\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_85:
  .quad 18
  .ascii "\344\276\235\350\265\226\350\267\257\345\276\204\344\270\272\347\251\272"
.Llit_86:
  .quad 12
  .ascii "\351\207\215\345\244\215\344\276\235\350\265\226"
.Llit_87:
  .quad 30
  .ascii "\344\276\235\350\265\226\350\267\257\345\276\204\345\277\205\351\241\273\346\230\257\345\255\227\347\254\246\344\270\262"
.Llit_88:
  .quad 31
  .ascii "workspace \346\240\271\344\270\215\350\203\275\345\275\223\345\214\205\344\275\277\347\224\250"
.Llit_89:
  .quad 34
  .ascii "\350\231\232\346\213\237 workspace \346\240\271\346\262\241\346\234\211 members"
.Llit_90:
  .quad 22
  .ascii "\347\274\272 [package] \347\232\204 name"
.Llit_91:
  .quad 12
  .ascii "\345\214\205\345\220\215\344\270\272\347\251\272"
.Llit_92:
  .quad 22
  .ascii "workspace \346\210\220\345\221\230\344\270\272\347\251\272"
.Llit_93:
  .quad 15
  .ascii "\344\276\235\350\265\226\345\220\215\344\270\272\347\251\272"
.Llit_94:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgMsg\000"
.Llit_95:
  .quad 23
  .ascii "PKG_EmptyDependencyName"
.Llit_96:
  .quad 15
  .ascii "PKG_EmptyMember"
.Llit_97:
  .quad 20
  .ascii "PKG_EmptyPackageName"
.Llit_98:
  .quad 22
  .ascii "PKG_MissingPackageName"
.Llit_99:
  .quad 18
  .ascii "PKG_EmptyWorkspace"
.Llit_100:
  .quad 14
  .ascii "PKG_NotPackage"
.Llit_101:
  .quad 27
  .ascii "PKG_DependencyPathNotString"
.Llit_102:
  .quad 23
  .ascii "PKG_DuplicateDependency"
.Llit_103:
  .quad 23
  .ascii "PKG_EmptyDependencyPath"
.Llit_104:
  .quad 16
  .ascii "PKG_ExpectedBool"
.Llit_105:
  .quad 18
  .ascii "PKG_ExpectedString"
.Llit_106:
  .quad 15
  .ascii "PKG_ExpectedInt"
.Llit_107:
  .quad 21
  .ascii "PKG_InvalidDiagFormat"
.Llit_108:
  .quad 24
  .ascii "PKG_InvalidDiagMaxErrors"
.Llit_109:
  .quad 19
  .ascii "PKG_InvalidDiagLang"
.Llit_110:
  .quad 23
  .ascii "PKG_ExpectedStringArray"
.Llit_111:
  .quad 11
  .ascii "PKG_Invalid"
.Llit_112:
  .quad 23
  .ascii "PKG_InvalidExportModule"
.Llit_113:
  .quad 22
  .ascii "PKG_InvalidPackageName"
.Llit_114:
  .quad 19
  .ascii "PKG_MissingManifest"
.Llit_115:
  .quad 15
  .ascii "PKG_MissingBase"
.Llit_116:
  .quad 23
  .ascii "PKG_LibraryWithoutEntry"
.Llit_117:
  .quad 20
  .ascii "PKG_NoManifestUpward"
.Llit_118:
  .quad 14
  .ascii "PKG_TomlSyntax"
.Llit_119:
  .quad 27
  .ascii "PKG_DependencySourceMissing"
.Llit_120:
  .quad 18
  .ascii "PKG_GitRevRequired"
.Llit_121:
  .quad 17
  .ascii "PKG_HashMalformed"
.Llit_122:
  .quad 21
  .ascii "PKG_IdentityMalformed"
.Llit_123:
  .quad 15
  .ascii "PKG_MissingHash"
.Llit_124:
  .quad 18
  .ascii "PKG_SourceConflict"
.Llit_125:
  .quad 19
  .ascii "PKG_NotMaterialized"
.Llit_126:
  .quad 15
  .ascii "PKG_FetchFailed"
.Llit_127:
  .quad 18
  .ascii "PKG_IndexMalformed"
.Llit_128:
  .quad 25
  .ascii "PKG_UnexpectedTopLevelKey"
.Llit_129:
  .quad 18
  .ascii "PKG_UnknownSection"
.Llit_130:
  .quad 20
  .ascii "PKG_LayerInvalidName"
.Llit_131:
  .quad 22
  .ascii "PKG_LayerInvalidTarget"
.Llit_132:
  .quad 24
  .ascii "PKG_LayerKeyMustBeQuoted"
.Llit_133:
  .quad 14
  .ascii "PKG_LayerCycle"
.Llit_134:
  .quad 33
  .ascii "PKG_PackageSectionInWorkspaceRoot"
.Llit_135:
  .quad 14
  .ascii "PKG_UnknownKey"
.Llit_136:
  .quad 20
  .ascii "PKG_UnknownSourceKey"
.Llit_137:
  .quad 16
  .ascii "PKG_HashMismatch"
.Llit_138:
  .quad 20
  .ascii "PKG_IdentityMismatch"
.Llit_139:
  .quad 22
  .ascii "PKG_ProvenanceMismatch"
.Llit_140:
  .quad 24
  .ascii "PKG_DuplicatePackageName"
.Llit_141:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgAt\000"
.Llit_142:
  .quad 0
  .ascii ""
.Llit_143:
  .quad 40
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgPath\000"
.Llit_144:
  .quad 41
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgNoLoc\000"
.Llit_145:
  .quad 41
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgPath0\000"
.Llit_146:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.Package.pkgAll\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 768
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 45
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 44
  jne .L3
  .L1x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 43
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 42
  jne .L7
  .L5x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 41
  jne .L9
  .L7x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 40
  jne .L11
  .L9x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, rdx
  jmp .L12
  .L11:
  cmp rbx, 39
  jne .L13
  .L11x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  jmp .L14
  .L13:
  cmp rbx, 38
  jne .L15
  .L13x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, rdx
  jmp .L16
  .L15:
  cmp rbx, 37
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, rdx
  jmp .L18
  .L17:
  cmp rbx, 36
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  jmp .L20
  .L19:
  cmp rbx, 35
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  jmp .L22
  .L21:
  cmp rbx, 34
  jne .L23
  .L21x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, rdx
  jmp .L24
  .L23:
  cmp rbx, 33
  jne .L25
  .L23x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, rdx
  jmp .L26
  .L25:
  cmp rbx, 32
  jne .L27
  .L25x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, rdx
  jmp .L28
  .L27:
  cmp rbx, 31
  jne .L29
  .L27x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  jmp .L30
  .L29:
  cmp rbx, 30
  jne .L31
  .L29x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, rdx
  jmp .L32
  .L31:
  cmp rbx, 29
  jne .L33
  .L31x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 28
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, rdx
  jmp .L36
  .L35:
  cmp rbx, 27
  jne .L37
  .L35x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, rdx
  jmp .L38
  .L37:
  cmp rbx, 26
  jne .L39
  .L37x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, rdx
  jmp .L40
  .L39:
  cmp rbx, 25
  jne .L41
  .L39x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, rdx
  jmp .L42
  .L41:
  cmp rbx, 24
  jne .L43
  .L41x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, rdx
  jmp .L44
  .L43:
  cmp rbx, 23
  jne .L45
  .L43x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, rdx
  jmp .L46
  .L45:
  cmp rbx, 22
  jne .L47
  .L45x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  jmp .L48
  .L47:
  cmp rbx, 21
  jne .L49
  .L47x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, rdx
  jmp .L50
  .L49:
  cmp rbx, 20
  jne .L51
  .L49x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, rdx
  jmp .L52
  .L51:
  cmp rbx, 19
  jne .L53
  .L51x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 18
  jne .L55
  .L53x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, rdx
  jmp .L56
  .L55:
  cmp rbx, 17
  jne .L57
  .L55x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, rdx
  jmp .L58
  .L57:
  cmp rbx, 16
  jne .L59
  .L57x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, rdx
  jmp .L60
  .L59:
  cmp rbx, 15
  jne .L61
  .L59x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  jmp .L62
  .L61:
  cmp rbx, 14
  jne .L63
  .L61x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  jmp .L64
  .L63:
  cmp rbx, 13
  jne .L65
  .L63x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  jmp .L66
  .L65:
  cmp rbx, 12
  jne .L67
  .L65x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L68
  .L67:
  cmp rbx, 11
  jne .L69
  .L67x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L70
  .L69:
  cmp rbx, 10
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L72
  .L71:
  cmp rbx, 9
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L74
  .L73:
  cmp rbx, 8
  jne .L75
  .L73x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L76
  .L75:
  cmp rbx, 7
  jne .L77
  .L75x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L78
  .L77:
  cmp rbx, 6
  jne .L79
  .L77x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L80
  .L79:
  cmp rbx, 5
  jne .L81
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L82
  .L81:
  cmp rbx, 4
  jne .L83
  .L81x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L84
  .L83:
  cmp rbx, 3
  jne .L85
  .L83x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L86
  .L85:
  cmp rbx, 2
  jne .L87
  .L85x:
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L88
  .L87:
  cmp rbx, 1
  jne .L89
  .L87x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L90
  .L89:
  test rbx, rbx
  jne .L91
  .L89x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L92
  .L91:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L92:
  .L90:
  .L88:
  .L86:
  .L84:
  .L82:
  .L80:
  .L78:
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  .L56:
  .L54:
  .L52:
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  .L24:
  .L22:
  .L20:
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 45
  jne .L94
  lea rax, [rip + .Llit_2]
  jmp .L95
  .L94:
  cmp rbx, 44
  jne .L96
  .L94x:
  lea rax, [rip + .Llit_3]
  jmp .L97
  .L96:
  cmp rbx, 43
  jne .L98
  .L96x:
  lea rax, [rip + .Llit_4]
  jmp .L99
  .L98:
  cmp rbx, 42
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_5]
  jmp .L101
  .L100:
  cmp rbx, 32
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_6]
  jmp .L103
  .L102:
  cmp rbx, 31
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_7]
  jmp .L105
  .L104:
  cmp rbx, 30
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_8]
  jmp .L107
  .L106:
  cmp rbx, 29
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_9]
  jmp .L109
  .L108:
  cmp rbx, 28
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_10]
  jmp .L111
  .L110:
  cmp rbx, 27
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_11]
  jmp .L113
  .L112:
  cmp rbx, 26
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_12]
  jmp .L115
  .L114:
  cmp rbx, 25
  jne .L116
  .L114x:
  lea rax, [rip + .Llit_13]
  jmp .L117
  .L116:
  cmp rbx, 24
  jne .L118
  .L116x:
  lea rax, [rip + .Llit_14]
  jmp .L119
  .L118:
  cmp rbx, 41
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_15]
  jmp .L121
  .L120:
  cmp rbx, 40
  jne .L122
  .L120x:
  lea rax, [rip + .Llit_16]
  jmp .L123
  .L122:
  cmp rbx, 39
  jne .L124
  .L122x:
  lea rax, [rip + .Llit_17]
  jmp .L125
  .L124:
  cmp rbx, 38
  jne .L126
  .L124x:
  lea rax, [rip + .Llit_18]
  jmp .L127
  .L126:
  cmp rbx, 37
  jne .L128
  .L126x:
  lea rax, [rip + .Llit_19]
  jmp .L129
  .L128:
  cmp rbx, 36
  jne .L130
  .L128x:
  lea rax, [rip + .Llit_20]
  jmp .L131
  .L130:
  cmp rbx, 35
  jne .L132
  .L130x:
  lea rax, [rip + .Llit_21]
  jmp .L133
  .L132:
  cmp rbx, 34
  jne .L134
  .L132x:
  lea rax, [rip + .Llit_22]
  jmp .L135
  .L134:
  cmp rbx, 33
  jne .L136
  .L134x:
  lea rax, [rip + .Llit_23]
  jmp .L137
  .L136:
  cmp rbx, 23
  jne .L138
  .L136x:
  lea rax, [rip + .Llit_24]
  jmp .L139
  .L138:
  cmp rbx, 22
  jne .L140
  .L138x:
  lea rax, [rip + .Llit_25]
  jmp .L141
  .L140:
  cmp rbx, 21
  jne .L142
  .L140x:
  lea rax, [rip + .Llit_26]
  jmp .L143
  .L142:
  cmp rbx, 20
  jne .L144
  .L142x:
  lea rax, [rip + .Llit_27]
  jmp .L145
  .L144:
  cmp rbx, 19
  jne .L146
  .L144x:
  lea rax, [rip + .Llit_28]
  jmp .L147
  .L146:
  cmp rbx, 18
  jne .L148
  .L146x:
  lea rax, [rip + .Llit_29]
  jmp .L149
  .L148:
  cmp rbx, 17
  jne .L150
  .L148x:
  lea rax, [rip + .Llit_30]
  jmp .L151
  .L150:
  cmp rbx, 16
  jne .L152
  .L150x:
  lea rax, [rip + .Llit_24]
  jmp .L153
  .L152:
  cmp rbx, 15
  jne .L154
  .L152x:
  lea rax, [rip + .Llit_31]
  jmp .L155
  .L154:
  cmp rbx, 14
  jne .L156
  .L154x:
  lea rax, [rip + .Llit_32]
  jmp .L157
  .L156:
  cmp rbx, 13
  jne .L158
  .L156x:
  lea rax, [rip + .Llit_33]
  jmp .L159
  .L158:
  cmp rbx, 12
  jne .L160
  .L158x:
  lea rax, [rip + .Llit_34]
  jmp .L161
  .L160:
  cmp rbx, 11
  jne .L162
  .L160x:
  lea rax, [rip + .Llit_35]
  jmp .L163
  .L162:
  cmp rbx, 10
  jne .L164
  .L162x:
  lea rax, [rip + .Llit_36]
  jmp .L165
  .L164:
  cmp rbx, 9
  jne .L166
  .L164x:
  lea rax, [rip + .Llit_37]
  jmp .L167
  .L166:
  cmp rbx, 8
  jne .L168
  .L166x:
  lea rax, [rip + .Llit_38]
  jmp .L169
  .L168:
  cmp rbx, 7
  jne .L170
  .L168x:
  lea rax, [rip + .Llit_39]
  jmp .L171
  .L170:
  cmp rbx, 6
  jne .L172
  .L170x:
  lea rax, [rip + .Llit_40]
  jmp .L173
  .L172:
  cmp rbx, 5
  jne .L174
  .L172x:
  lea rax, [rip + .Llit_41]
  jmp .L175
  .L174:
  cmp rbx, 4
  jne .L176
  .L174x:
  lea rax, [rip + .Llit_42]
  jmp .L177
  .L176:
  cmp rbx, 3
  jne .L178
  .L176x:
  lea rax, [rip + .Llit_43]
  jmp .L179
  .L178:
  cmp rbx, 2
  jne .L180
  .L178x:
  lea rax, [rip + .Llit_44]
  jmp .L181
  .L180:
  cmp rbx, 1
  jne .L182
  .L180x:
  lea rax, [rip + .Llit_45]
  jmp .L183
  .L182:
  test rbx, rbx
  jne .L184
  .L182x:
  lea rax, [rip + .Llit_46]
  jmp .L185
  .L184:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  .L173:
  .L171:
  .L169:
  .L167:
  .L165:
  .L163:
  .L161:
  .L159:
  .L157:
  .L155:
  .L153:
  .L151:
  .L149:
  .L147:
  .L145:
  .L143:
  .L141:
  .L139:
  .L137:
  .L135:
  .L133:
  .L131:
  .L129:
  .L127:
  .L125:
  .L123:
  .L121:
  .L119:
  .L117:
  .L115:
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L101:
  .L99:
  .L97:
  .L95:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L186:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 45
  jne .L187
  lea rax, [rip + .Llit_48]
  jmp .L188
  .L187:
  cmp rbx, 44
  jne .L189
  .L187x:
  lea rax, [rip + .Llit_49]
  jmp .L190
  .L189:
  cmp rbx, 43
  jne .L191
  .L189x:
  lea rax, [rip + .Llit_50]
  jmp .L192
  .L191:
  cmp rbx, 42
  jne .L193
  .L191x:
  lea rax, [rip + .Llit_51]
  jmp .L194
  .L193:
  cmp rbx, 41
  jne .L195
  .L193x:
  lea rax, [rip + .Llit_52]
  jmp .L196
  .L195:
  cmp rbx, 40
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_53]
  jmp .L198
  .L197:
  cmp rbx, 39
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_54]
  jmp .L200
  .L199:
  cmp rbx, 38
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_55]
  jmp .L202
  .L201:
  cmp rbx, 37
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_56]
  jmp .L204
  .L203:
  cmp rbx, 36
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_57]
  jmp .L206
  .L205:
  cmp rbx, 35
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_58]
  jmp .L208
  .L207:
  cmp rbx, 34
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_59]
  jmp .L210
  .L209:
  cmp rbx, 33
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_60]
  jmp .L212
  .L211:
  cmp rbx, 32
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_61]
  jmp .L214
  .L213:
  cmp rbx, 31
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_62]
  jmp .L216
  .L215:
  cmp rbx, 30
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_63]
  jmp .L218
  .L217:
  cmp rbx, 29
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_64]
  jmp .L220
  .L219:
  cmp rbx, 28
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_65]
  jmp .L222
  .L221:
  cmp rbx, 27
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_66]
  jmp .L224
  .L223:
  cmp rbx, 26
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_67]
  jmp .L226
  .L225:
  cmp rbx, 25
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_68]
  jmp .L228
  .L227:
  cmp rbx, 24
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_69]
  jmp .L230
  .L229:
  cmp rbx, 23
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_70]
  jmp .L232
  .L231:
  cmp rbx, 22
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_71]
  jmp .L234
  .L233:
  cmp rbx, 21
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_72]
  jmp .L236
  .L235:
  cmp rbx, 20
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_73]
  jmp .L238
  .L237:
  cmp rbx, 19
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_74]
  jmp .L240
  .L239:
  cmp rbx, 18
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_75]
  jmp .L242
  .L241:
  cmp rbx, 17
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_76]
  jmp .L244
  .L243:
  cmp rbx, 16
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_77]
  jmp .L246
  .L245:
  cmp rbx, 15
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_78]
  jmp .L248
  .L247:
  cmp rbx, 14
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_79]
  jmp .L250
  .L249:
  cmp rbx, 13
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_80]
  jmp .L252
  .L251:
  cmp rbx, 12
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_81]
  jmp .L254
  .L253:
  cmp rbx, 11
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_82]
  jmp .L256
  .L255:
  cmp rbx, 10
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_83]
  jmp .L258
  .L257:
  cmp rbx, 9
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_84]
  jmp .L260
  .L259:
  cmp rbx, 8
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_85]
  jmp .L262
  .L261:
  cmp rbx, 7
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_86]
  jmp .L264
  .L263:
  cmp rbx, 6
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_87]
  jmp .L266
  .L265:
  cmp rbx, 5
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_88]
  jmp .L268
  .L267:
  cmp rbx, 4
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_89]
  jmp .L270
  .L269:
  cmp rbx, 3
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_90]
  jmp .L272
  .L271:
  cmp rbx, 2
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_91]
  jmp .L274
  .L273:
  cmp rbx, 1
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_92]
  jmp .L276
  .L275:
  test rbx, rbx
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_93]
  jmp .L278
  .L277:
  lea rdi, [rip + .Llit_47]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L278:
  .L276:
  .L274:
  .L272:
  .L270:
  .L268:
  .L266:
  .L264:
  .L262:
  .L260:
  .L258:
  .L256:
  .L254:
  .L252:
  .L250:
  .L248:
  .L246:
  .L244:
  .L242:
  .L240:
  .L238:
  .L236:
  .L234:
  .L232:
  .L230:
  .L228:
  .L226:
  .L224:
  .L222:
  .L220:
  .L218:
  .L216:
  .L214:
  .L212:
  .L210:
  .L208:
  .L206:
  .L204:
  .L202:
  .L200:
  .L198:
  .L196:
  .L194:
  .L192:
  .L190:
  .L188:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L279:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-72], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L280
  lea rax, [rip + .Llit_95]
  jmp .L281
  .L280:
  cmp rbx, 1
  jne .L282
  .L280x:
  lea rax, [rip + .Llit_96]
  jmp .L283
  .L282:
  cmp rbx, 2
  jne .L284
  .L282x:
  lea rax, [rip + .Llit_97]
  jmp .L285
  .L284:
  cmp rbx, 3
  jne .L286
  .L284x:
  lea rax, [rip + .Llit_98]
  jmp .L287
  .L286:
  cmp rbx, 4
  jne .L288
  .L286x:
  lea rax, [rip + .Llit_99]
  jmp .L289
  .L288:
  cmp rbx, 5
  jne .L290
  .L288x:
  lea rax, [rip + .Llit_100]
  jmp .L291
  .L290:
  cmp rbx, 6
  jne .L292
  .L290x:
  lea rax, [rip + .Llit_101]
  jmp .L293
  .L292:
  cmp rbx, 7
  jne .L294
  .L292x:
  lea rax, [rip + .Llit_102]
  jmp .L295
  .L294:
  cmp rbx, 8
  jne .L296
  .L294x:
  lea rax, [rip + .Llit_103]
  jmp .L297
  .L296:
  cmp rbx, 9
  jne .L298
  .L296x:
  lea rax, [rip + .Llit_104]
  jmp .L299
  .L298:
  cmp rbx, 10
  jne .L300
  .L298x:
  lea rax, [rip + .Llit_105]
  jmp .L301
  .L300:
  cmp rbx, 11
  jne .L302
  .L300x:
  lea rax, [rip + .Llit_106]
  jmp .L303
  .L302:
  cmp rbx, 12
  jne .L304
  .L302x:
  lea rax, [rip + .Llit_107]
  jmp .L305
  .L304:
  cmp rbx, 13
  jne .L306
  .L304x:
  lea rax, [rip + .Llit_108]
  jmp .L307
  .L306:
  cmp rbx, 14
  jne .L308
  .L306x:
  lea rax, [rip + .Llit_109]
  jmp .L309
  .L308:
  cmp rbx, 15
  jne .L310
  .L308x:
  lea rax, [rip + .Llit_110]
  jmp .L311
  .L310:
  cmp rbx, 16
  jne .L312
  .L310x:
  lea rax, [rip + .Llit_111]
  jmp .L313
  .L312:
  cmp rbx, 17
  jne .L314
  .L312x:
  lea rax, [rip + .Llit_112]
  jmp .L315
  .L314:
  cmp rbx, 18
  jne .L316
  .L314x:
  lea rax, [rip + .Llit_113]
  jmp .L317
  .L316:
  cmp rbx, 19
  jne .L318
  .L316x:
  lea rax, [rip + .Llit_114]
  jmp .L319
  .L318:
  cmp rbx, 20
  jne .L320
  .L318x:
  lea rax, [rip + .Llit_115]
  jmp .L321
  .L320:
  cmp rbx, 21
  jne .L322
  .L320x:
  lea rax, [rip + .Llit_116]
  jmp .L323
  .L322:
  cmp rbx, 22
  jne .L324
  .L322x:
  lea rax, [rip + .Llit_117]
  jmp .L325
  .L324:
  cmp rbx, 23
  jne .L326
  .L324x:
  lea rax, [rip + .Llit_118]
  jmp .L327
  .L326:
  cmp rbx, 24
  jne .L328
  .L326x:
  lea rax, [rip + .Llit_119]
  jmp .L329
  .L328:
  cmp rbx, 25
  jne .L330
  .L328x:
  lea rax, [rip + .Llit_120]
  jmp .L331
  .L330:
  cmp rbx, 26
  jne .L332
  .L330x:
  lea rax, [rip + .Llit_121]
  jmp .L333
  .L332:
  cmp rbx, 27
  jne .L334
  .L332x:
  lea rax, [rip + .Llit_122]
  jmp .L335
  .L334:
  cmp rbx, 28
  jne .L336
  .L334x:
  lea rax, [rip + .Llit_123]
  jmp .L337
  .L336:
  cmp rbx, 29
  jne .L338
  .L336x:
  lea rax, [rip + .Llit_124]
  jmp .L339
  .L338:
  cmp rbx, 30
  jne .L340
  .L338x:
  lea rax, [rip + .Llit_125]
  jmp .L341
  .L340:
  cmp rbx, 31
  jne .L342
  .L340x:
  lea rax, [rip + .Llit_126]
  jmp .L343
  .L342:
  cmp rbx, 32
  jne .L344
  .L342x:
  lea rax, [rip + .Llit_127]
  jmp .L345
  .L344:
  cmp rbx, 33
  jne .L346
  .L344x:
  lea rax, [rip + .Llit_128]
  jmp .L347
  .L346:
  cmp rbx, 34
  jne .L348
  .L346x:
  lea rax, [rip + .Llit_129]
  jmp .L349
  .L348:
  cmp rbx, 35
  jne .L350
  .L348x:
  lea rax, [rip + .Llit_130]
  jmp .L351
  .L350:
  cmp rbx, 36
  jne .L352
  .L350x:
  lea rax, [rip + .Llit_131]
  jmp .L353
  .L352:
  cmp rbx, 37
  jne .L354
  .L352x:
  lea rax, [rip + .Llit_132]
  jmp .L355
  .L354:
  cmp rbx, 38
  jne .L356
  .L354x:
  lea rax, [rip + .Llit_133]
  jmp .L357
  .L356:
  cmp rbx, 39
  jne .L358
  .L356x:
  lea rax, [rip + .Llit_134]
  jmp .L359
  .L358:
  cmp rbx, 40
  jne .L360
  .L358x:
  lea rax, [rip + .Llit_135]
  jmp .L361
  .L360:
  cmp rbx, 41
  jne .L362
  .L360x:
  lea rax, [rip + .Llit_136]
  jmp .L363
  .L362:
  cmp rbx, 42
  jne .L364
  .L362x:
  lea rax, [rip + .Llit_137]
  jmp .L365
  .L364:
  cmp rbx, 43
  jne .L366
  .L364x:
  lea rax, [rip + .Llit_138]
  jmp .L367
  .L366:
  cmp rbx, 44
  jne .L368
  .L366x:
  lea rax, [rip + .Llit_139]
  jmp .L369
  .L368:
  cmp rbx, 45
  jne .L370
  .L368x:
  lea rax, [rip + .Llit_140]
  jmp .L371
  .L370:
  lea rdi, [rip + .Llit_94]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-80]
  call rt_trap_case
  .L371:
  .L369:
  .L367:
  .L365:
  .L363:
  .L361:
  .L359:
  .L357:
  .L355:
  .L353:
  .L351:
  .L349:
  .L347:
  .L345:
  .L343:
  .L341:
  .L339:
  .L337:
  .L335:
  .L333:
  .L331:
  .L329:
  .L327:
  .L325:
  .L323:
  .L321:
  .L319:
  .L317:
  .L315:
  .L313:
  .L311:
  .L309:
  .L307:
  .L305:
  .L303:
  .L301:
  .L299:
  .L297:
  .L295:
  .L293:
  .L291:
  .L289:
  .L287:
  .L285:
  .L283:
  .L281:
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-96]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L372:
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L373
  lea rax, [rip + rt_zero_ctor]
  jmp .L374
  .L373:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L374:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L375
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  jmp .L376
  .L375:
  test rbx, rbx
  jne .L377
  .L375x:
  mov rax, [rbp-48]
  jmp .L378
  .L377:
  lea rdi, [rip + .Llit_141]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-152]
  call rt_trap_case
  .L378:
  .L376:
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L379:
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L380
  lea rax, [rip + rt_zero_ctor]
  jmp .L381
  .L380:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rax, 1
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L381:
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L382
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-192], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-224], rdx
  mov rax, [rbp-40]
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  jmp .L383
  .L382:
  test rbx, rbx
  jne .L384
  .L382x:
  mov rax, [rbp-40]
  jmp .L385
  .L384:
  lea rdi, [rip + .Llit_143]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-144]
  call rt_trap_case
  .L385:
  .L383:
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L386:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_hasPrimaryLabel
  test rax, rax
  je .L387
  mov rax, [rbp-48]
  jmp .L388
  .L387:
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-72]
  mov rax, [rdx]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+8]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+16]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+24]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+32]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+40]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+80]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+88]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+96]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+104]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+112]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rdx, [rbp-80]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-72]
  mov rax, [rdx+128]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-80]
  mov qword ptr [rbp-240], rax
  mov rdi, 136
  call rt_alloc_fast
  mov qword ptr [rax+136], 0
  mov qword ptr [rax+144], 0
  mov qword ptr [rax+152], 0
  mov qword ptr [rax+160], 0
  mov qword ptr [rax+168], 0
  mov qword ptr [rax+176], 0
  mov qword ptr [rax+184], 0
  mov qword ptr [rax+192], 0
  mov qword ptr [rax+200], 0
  mov qword ptr [rax+208], 0
  mov qword ptr [rax+216], 0
  mov qword ptr [rax+224], 0
  mov qword ptr [rax+232], 0
  mov qword ptr [rax+240], 0
  mov qword ptr [rbp-248], rax
  mov rdx, [rbp-240]
  mov rax, [rdx]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+16]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+24]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+32]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+40]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+48]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+56]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+64]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+72]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+80]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+88]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+96]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+104]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+112]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-240]
  mov rax, [rdx+120]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L389
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L390
  .L389:
  cmp rbx, 2
  jne .L391
  .L389x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L392
  .L391:
  cmp rbx, 1
  jne .L393
  .L391x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L394
  .L393:
  test rbx, rbx
  jne .L395
  .L393x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L396
  .L395:
  lea rdi, [rip + .Llit_144]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-384]
  call rt_trap_case
  .L396:
  .L394:
  .L392:
  .L390:
  mov rdx, [rbp-248]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  .L388:
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc1:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L397:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_array_empty
  mov qword ptr [rbp-40], rax
  mov rax, 0
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt1:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L398:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_array_empty
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt2:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L399:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  call rt_array_empty
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath0:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L400:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_array_empty
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L401
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 1
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, 0
  mov qword ptr [rbp-120], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L402:
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L403
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  lea rax, [rip + .Llit_142]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-208], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-216], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-232], rdx
  mov rax, [rbp-48]
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  jmp .L404
  .L403:
  test rbx, rbx
  jne .L405
  .L403x:
  mov rax, [rbp-48]
  jmp .L406
  .L405:
  lea rdi, [rip + .Llit_145]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-152]
  call rt_trap_case
  .L406:
  .L404:
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L407:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_array_empty
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-48]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgInvalid
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgInvalid:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L408:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-40], rdx
  call rt_array_empty
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_allPkgCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_allPkgCodes:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9438]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam409
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam409:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov rax, rsi
  mov qword ptr [rbp-16], rax
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L410
  lea rax, [rip + .Llit_95]
  jmp .L411
  .L410:
  cmp rbx, 1
  jne .L412
  lea rax, [rip + .Llit_96]
  jmp .L413
  .L412:
  cmp rbx, 2
  jne .L414
  lea rax, [rip + .Llit_97]
  jmp .L415
  .L414:
  cmp rbx, 3
  jne .L416
  lea rax, [rip + .Llit_98]
  jmp .L417
  .L416:
  cmp rbx, 4
  jne .L418
  lea rax, [rip + .Llit_99]
  jmp .L419
  .L418:
  cmp rbx, 5
  jne .L420
  lea rax, [rip + .Llit_100]
  jmp .L421
  .L420:
  cmp rbx, 6
  jne .L422
  lea rax, [rip + .Llit_101]
  jmp .L423
  .L422:
  cmp rbx, 7
  jne .L424
  lea rax, [rip + .Llit_102]
  jmp .L425
  .L424:
  cmp rbx, 8
  jne .L426
  lea rax, [rip + .Llit_103]
  jmp .L427
  .L426:
  cmp rbx, 9
  jne .L428
  lea rax, [rip + .Llit_104]
  jmp .L429
  .L428:
  cmp rbx, 10
  jne .L430
  lea rax, [rip + .Llit_105]
  jmp .L431
  .L430:
  cmp rbx, 11
  jne .L432
  lea rax, [rip + .Llit_106]
  jmp .L433
  .L432:
  cmp rbx, 12
  jne .L434
  lea rax, [rip + .Llit_107]
  jmp .L435
  .L434:
  cmp rbx, 13
  jne .L436
  lea rax, [rip + .Llit_108]
  jmp .L437
  .L436:
  cmp rbx, 14
  jne .L438
  lea rax, [rip + .Llit_109]
  jmp .L439
  .L438:
  cmp rbx, 15
  jne .L440
  lea rax, [rip + .Llit_110]
  jmp .L441
  .L440:
  cmp rbx, 16
  jne .L442
  lea rax, [rip + .Llit_111]
  jmp .L443
  .L442:
  cmp rbx, 17
  jne .L444
  lea rax, [rip + .Llit_112]
  jmp .L445
  .L444:
  cmp rbx, 18
  jne .L446
  lea rax, [rip + .Llit_113]
  jmp .L447
  .L446:
  cmp rbx, 19
  jne .L448
  lea rax, [rip + .Llit_114]
  jmp .L449
  .L448:
  cmp rbx, 20
  jne .L450
  lea rax, [rip + .Llit_115]
  jmp .L451
  .L450:
  cmp rbx, 21
  jne .L452
  lea rax, [rip + .Llit_116]
  jmp .L453
  .L452:
  cmp rbx, 22
  jne .L454
  lea rax, [rip + .Llit_117]
  jmp .L455
  .L454:
  cmp rbx, 23
  jne .L456
  lea rax, [rip + .Llit_118]
  jmp .L457
  .L456:
  cmp rbx, 24
  jne .L458
  lea rax, [rip + .Llit_119]
  jmp .L459
  .L458:
  cmp rbx, 25
  jne .L460
  lea rax, [rip + .Llit_120]
  jmp .L461
  .L460:
  cmp rbx, 26
  jne .L462
  lea rax, [rip + .Llit_121]
  jmp .L463
  .L462:
  cmp rbx, 27
  jne .L464
  lea rax, [rip + .Llit_122]
  jmp .L465
  .L464:
  cmp rbx, 28
  jne .L466
  lea rax, [rip + .Llit_123]
  jmp .L467
  .L466:
  cmp rbx, 29
  jne .L468
  lea rax, [rip + .Llit_124]
  jmp .L469
  .L468:
  cmp rbx, 30
  jne .L470
  lea rax, [rip + .Llit_125]
  jmp .L471
  .L470:
  cmp rbx, 31
  jne .L472
  lea rax, [rip + .Llit_126]
  jmp .L473
  .L472:
  cmp rbx, 32
  jne .L474
  lea rax, [rip + .Llit_127]
  jmp .L475
  .L474:
  cmp rbx, 33
  jne .L476
  lea rax, [rip + .Llit_128]
  jmp .L477
  .L476:
  cmp rbx, 34
  jne .L478
  lea rax, [rip + .Llit_129]
  jmp .L479
  .L478:
  cmp rbx, 35
  jne .L480
  lea rax, [rip + .Llit_130]
  jmp .L481
  .L480:
  cmp rbx, 36
  jne .L482
  lea rax, [rip + .Llit_131]
  jmp .L483
  .L482:
  cmp rbx, 37
  jne .L484
  lea rax, [rip + .Llit_132]
  jmp .L485
  .L484:
  cmp rbx, 38
  jne .L486
  lea rax, [rip + .Llit_133]
  jmp .L487
  .L486:
  cmp rbx, 39
  jne .L488
  lea rax, [rip + .Llit_134]
  jmp .L489
  .L488:
  cmp rbx, 40
  jne .L490
  lea rax, [rip + .Llit_135]
  jmp .L491
  .L490:
  cmp rbx, 41
  jne .L492
  lea rax, [rip + .Llit_136]
  jmp .L493
  .L492:
  cmp rbx, 42
  jne .L494
  lea rax, [rip + .Llit_137]
  jmp .L495
  .L494:
  cmp rbx, 43
  jne .L496
  lea rax, [rip + .Llit_138]
  jmp .L497
  .L496:
  cmp rbx, 44
  jne .L498
  lea rax, [rip + .Llit_139]
  jmp .L499
  .L498:
  cmp rbx, 45
  jne .L500
  lea rax, [rip + .Llit_140]
  jmp .L501
  .L500:
  lea rdi, [rip + .Llit_146]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L501:
  .L499:
  .L497:
  .L495:
  .L493:
  .L491:
  .L489:
  .L487:
  .L485:
  .L483:
  .L481:
  .L479:
  .L477:
  .L475:
  .L473:
  .L471:
  .L469:
  .L467:
  .L465:
  .L463:
  .L461:
  .L459:
  .L457:
  .L455:
  .L453:
  .L451:
  .L449:
  .L447:
  .L445:
  .L443:
  .L441:
  .L439:
  .L437:
  .L435:
  .L433:
  .L431:
  .L429:
  .L427:
  .L425:
  .L423:
  .L421:
  .L419:
  .L417:
  .L415:
  .L413:
  .L411:
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgDesc
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam409_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_allPkgCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
