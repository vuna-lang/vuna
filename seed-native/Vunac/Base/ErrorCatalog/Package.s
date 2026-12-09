.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 100
  .ascii "duplicate package name \"<0>\" in <1> and <2> (package names must be unique within a dependency graph)"
.Llit_1:
  .quad 82
  .ascii "package \"<0>\" was not fetched from the declared source: <1> (run: vuna deps fetch)"
.Llit_2:
  .quad 36
  .ascii "package \"<0>\" identity mismatch: <1>"
.Llit_3:
  .quad 40
  .ascii "package \"<0>\" content hash mismatch: <1>"
.Llit_4:
  .quad 26
  .ascii "invalid package index: <0>"
.Llit_5:
  .quad 25
  .ascii "cannot fetch package: <0>"
.Llit_6:
  .quad 62
  .ascii "package \"<0>\" is not in the local store (run: vuna deps fetch)"
.Llit_7:
  .quad 66
  .ascii "dependency \"<0>\" specifies more than one source (path / git / url)"
.Llit_8:
  .quad 70
  .ascii "dependency \"<0>\" must have a hash (only path dependencies may omit it)"
.Llit_9:
  .quad 60
  .ascii "invalid dependency identity \"<0>\" (expected sha256:<64 hex>)"
.Llit_10:
  .quad 56
  .ascii "invalid dependency hash \"<0>\" (expected sha256:<64 hex>)"
.Llit_11:
  .quad 36
  .ascii "missing rev for git dependency \"<0>\""
.Llit_12:
  .quad 57
  .ascii "dependency \"<0>\" must specify path, git (with rev) or url"
.Llit_13:
  .quad 39
  .ascii "unknown key \"<0>\" in [dependencies.<1>]"
.Llit_14:
  .quad 26
  .ascii "unknown key \"<0>\" in [<1>]"
.Llit_15:
  .quad 66
  .ascii "section [<0>] is not allowed in a workspace root without [package]"
.Llit_16:
  .quad 27
  .ascii "layer dependency cycle: <0>"
.Llit_17:
  .quad 60
  .ascii "layer \"<0>\" must be a quoted key in [layers] (\"<0>\" = [...])"
.Llit_18:
  .quad 72
  .ascii "invalid layer target \"<0>\" (expected a module prefix such as Vunac.Base)"
.Llit_19:
  .quad 67
  .ascii "invalid layer name \"<0>\" (expected a module prefix such as Vuna.Ir)"
.Llit_20:
  .quad 21
  .ascii "unknown section [<0>]"
.Llit_21:
  .quad 30
  .ascii "unexpected top-level key \"<0>\""
.Llit_22:
  .quad 3
  .ascii "<0>"
.Llit_23:
  .quad 33
  .ascii "missing vuna.toml upward from <0>"
.Llit_24:
  .quad 86
  .ascii "library package <0> must have app/Main.vuna (executable) or [export].modules (library)"
.Llit_25:
  .quad 86
  .ascii "cannot locate vuna-base: tried <0> (set VUNA_BASE to a directory containing vuna.toml)"
.Llit_26:
  .quad 24
  .ascii "missing vuna.toml in <0>"
.Llit_27:
  .quad 62
  .ascii "invalid package name \"<0>\" (allowed characters: a-z, 0-9, '-')"
.Llit_28:
  .quad 68
  .ascii "invalid export module \"<0>\" (segments must match [A-Z][A-Za-z0-9_]*)"
.Llit_29:
  .quad 38
  .ascii "expected an array of strings for \"<0>\""
.Llit_30:
  .quad 49
  .ascii "invalid [diagnostics] lang \"<0>\" (expected en|zh)"
.Llit_31:
  .quad 68
  .ascii "invalid [diagnostics] max-errors \"<0>\" (expected a positive integer)"
.Llit_32:
  .quad 68
  .ascii "invalid [diagnostics] format \"<0>\" (expected short|human|json|sarif)"
.Llit_33:
  .quad 29
  .ascii "expected an integer for \"<0>\""
.Llit_34:
  .quad 27
  .ascii "expected a string for \"<0>\""
.Llit_35:
  .quad 28
  .ascii "expected a boolean for \"<0>\""
.Llit_36:
  .quad 39
  .ascii "dependency \"<0>\" path must not be empty"
.Llit_37:
  .quad 26
  .ascii "duplicate dependency \"<0>\""
.Llit_38:
  .quad 49
  .ascii "dependency \"<0>\" must have a string relative path"
.Llit_39:
  .quad 90
  .ascii "manifest has no [package] (a workspace root is not a package; run inside a member package)"
.Llit_40:
  .quad 65
  .ascii "workspace root without [package] must declare [workspace].members"
.Llit_41:
  .quad 22
  .ascii "missing [package] name"
.Llit_42:
  .quad 30
  .ascii "package name must not be empty"
.Llit_43:
  .quad 34
  .ascii "workspace member must not be empty"
.Llit_44:
  .quad 33
  .ascii "dependency name must not be empty"
.Llit_45:
  .quad 24
  .ascii "\344\276\235\350\265\226\345\233\276\345\206\205\345\214\205\345\220\215\351\207\215\345\244\215"
.Llit_46:
  .quad 31
  .ascii "\345\214\205\345\207\272\345\244\204\344\270\216 store \350\256\260\345\275\225\344\270\215\347\254\246"
.Llit_47:
  .quad 21
  .ascii "\345\214\205\350\257\255\344\271\211\350\272\253\344\273\275\344\270\215\347\254\246"
.Llit_48:
  .quad 21
  .ascii "\345\214\205\345\206\205\345\256\271\346\221\230\350\246\201\344\270\215\347\254\246"
.Llit_49:
  .quad 19
  .ascii "\344\276\235\350\265\226\350\241\250\346\234\252\347\237\245 key"
.Llit_50:
  .quad 21
  .ascii "section \345\206\205\346\234\252\347\237\245 key"
.Llit_51:
  .quad 27
  .ascii "\350\231\232\346\213\237\346\240\271\345\207\272\347\216\260\345\214\205\350\257\255\344\271\211\346\256\265"
.Llit_52:
  .quad 15
  .ascii "\345\261\202\344\276\235\350\265\226\345\276\252\347\216\257"
.Llit_53:
  .quad 18
  .ascii "\345\261\202\351\224\256\346\234\252\345\212\240\345\274\225\345\217\267"
.Llit_54:
  .quad 15
  .ascii "\345\261\202\347\233\256\346\240\207\351\235\236\346\263\225"
.Llit_55:
  .quad 12
  .ascii "\345\261\202\345\220\215\351\235\236\346\263\225"
.Llit_56:
  .quad 14
  .ascii "\346\234\252\347\237\245 section"
.Llit_57:
  .quad 16
  .ascii "\351\241\266\345\261\202\346\234\252\347\237\245 key"
.Llit_58:
  .quad 21
  .ascii "\345\214\205\347\264\242\345\274\225\346\240\274\345\274\217\351\235\236\346\263\225"
.Llit_59:
  .quad 12
  .ascii "\345\217\226\345\214\205\345\244\261\350\264\245"
.Llit_60:
  .quad 12
  .ascii "\345\214\205\346\234\252\347\211\251\345\214\226"
.Llit_61:
  .quad 15
  .ascii "\344\276\235\350\265\226\346\272\220\345\206\262\347\252\201"
.Llit_62:
  .quad 21
  .ascii "\344\270\215\345\217\257\345\217\230\346\272\220\347\274\272\345\223\210\345\270\214"
.Llit_63:
  .quad 24
  .ascii "\344\276\235\350\265\226\350\272\253\344\273\275\346\240\274\345\274\217\351\235\236\346\263\225"
.Llit_64:
  .quad 24
  .ascii "\344\276\235\350\265\226\345\223\210\345\270\214\346\240\274\345\274\217\351\235\236\346\263\225"
.Llit_65:
  .quad 19
  .ascii "git \344\276\235\350\265\226\347\274\272\344\277\256\350\256\242"
.Llit_66:
  .quad 18
  .ascii "\344\276\235\350\265\226\346\234\252\346\214\207\345\256\232\346\272\220"
.Llit_67:
  .quad 22
  .ascii "vuna.toml \350\257\255\346\263\225\351\224\231\350\257\257"
.Llit_68:
  .quad 25
  .ascii "\345\220\221\344\270\212\346\211\276\344\270\215\345\210\260 vuna.toml"
.Llit_69:
  .quad 24
  .ascii "\345\272\223\345\214\205\347\274\272\345\205\245\345\217\243\346\210\226\345\257\274\345\207\272"
.Llit_70:
  .quad 19
  .ascii "\346\211\276\344\270\215\345\210\260 vuna-base"
.Llit_71:
  .quad 19
  .ascii "\346\211\276\344\270\215\345\210\260 vuna.toml"
.Llit_72:
  .quad 12
  .ascii "\351\235\236\346\263\225\345\214\205\345\220\215"
.Llit_73:
  .quad 21
  .ascii "\351\235\236\346\263\225\345\257\274\345\207\272\346\250\241\345\235\227\345\220\215"
.Llit_74:
  .quad 27
  .ascii "\351\200\232\347\224\250\346\270\205\345\215\225\344\270\216\345\214\205\345\233\276\351\224\231\350\257\257"
.Llit_75:
  .quad 33
  .ascii "\345\255\227\347\254\246\344\270\262\346\225\260\347\273\204\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_76:
  .quad 18
  .ascii "\351\235\236\346\263\225\350\257\212\346\226\255\350\257\255\350\250\200"
.Llit_77:
  .quad 17
  .ascii "\351\235\236\346\263\225 max-errors"
.Llit_78:
  .quad 18
  .ascii "\351\235\236\346\263\225\350\257\212\346\226\255\346\240\274\345\274\217"
.Llit_79:
  .quad 24
  .ascii "\346\225\264\346\225\260\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_80:
  .quad 27
  .ascii "\345\255\227\347\254\246\344\270\262\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_81:
  .quad 24
  .ascii "\345\270\203\345\260\224\345\255\227\346\256\265\347\261\273\345\236\213\351\224\231\350\257\257"
.Llit_82:
  .quad 18
  .ascii "\344\276\235\350\265\226\350\267\257\345\276\204\344\270\272\347\251\272"
.Llit_83:
  .quad 12
  .ascii "\351\207\215\345\244\215\344\276\235\350\265\226"
.Llit_84:
  .quad 30
  .ascii "\344\276\235\350\265\226\350\267\257\345\276\204\345\277\205\351\241\273\346\230\257\345\255\227\347\254\246\344\270\262"
.Llit_85:
  .quad 31
  .ascii "workspace \346\240\271\344\270\215\350\203\275\345\275\223\345\214\205\344\275\277\347\224\250"
.Llit_86:
  .quad 34
  .ascii "\350\231\232\346\213\237 workspace \346\240\271\346\262\241\346\234\211 members"
.Llit_87:
  .quad 22
  .ascii "\347\274\272 [package] \347\232\204 name"
.Llit_88:
  .quad 12
  .ascii "\345\214\205\345\220\215\344\270\272\347\251\272"
.Llit_89:
  .quad 22
  .ascii "workspace \346\210\220\345\221\230\344\270\272\347\251\272"
.Llit_90:
  .quad 15
  .ascii "\344\276\235\350\265\226\345\220\215\344\270\272\347\251\272"
.Llit_91:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeText:
  mov rax, 1537
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Package_x36_46_x36_PkgCode]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_show
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeOf:
  mov rax, 1538
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 768
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 45
  jne .L2
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 45
  mov rax, rdx
  jmp .L3
  .L2:
  cmp rbx, 44
  jne .L4
  .L2x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, rdx
  jmp .L5
  .L4:
  cmp rbx, 43
  jne .L6
  .L4x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, rdx
  jmp .L7
  .L6:
  cmp rbx, 42
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, rdx
  jmp .L9
  .L8:
  cmp rbx, 41
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, rdx
  jmp .L11
  .L10:
  cmp rbx, 40
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, rdx
  jmp .L13
  .L12:
  cmp rbx, 39
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 38
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, rdx
  jmp .L17
  .L16:
  cmp rbx, 37
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, rdx
  jmp .L19
  .L18:
  cmp rbx, 36
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  jmp .L21
  .L20:
  cmp rbx, 35
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  jmp .L23
  .L22:
  cmp rbx, 34
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, rdx
  jmp .L25
  .L24:
  cmp rbx, 33
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, rdx
  jmp .L27
  .L26:
  cmp rbx, 32
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, rdx
  jmp .L29
  .L28:
  cmp rbx, 31
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  jmp .L31
  .L30:
  cmp rbx, 30
  jne .L32
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, rdx
  jmp .L33
  .L32:
  cmp rbx, 29
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  jmp .L35
  .L34:
  cmp rbx, 28
  jne .L36
  .L34x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, rdx
  jmp .L37
  .L36:
  cmp rbx, 27
  jne .L38
  .L36x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 26
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 25
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 24
  jne .L44
  .L42x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 23
  jne .L46
  .L44x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 22
  jne .L48
  .L46x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  jmp .L49
  .L48:
  cmp rbx, 21
  jne .L50
  .L48x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, rdx
  jmp .L51
  .L50:
  cmp rbx, 20
  jne .L52
  .L50x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, rdx
  jmp .L53
  .L52:
  cmp rbx, 19
  jne .L54
  .L52x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, rdx
  jmp .L55
  .L54:
  cmp rbx, 18
  jne .L56
  .L54x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, rdx
  jmp .L57
  .L56:
  cmp rbx, 17
  jne .L58
  .L56x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, rdx
  jmp .L59
  .L58:
  cmp rbx, 16
  jne .L60
  .L58x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, rdx
  jmp .L61
  .L60:
  cmp rbx, 15
  jne .L62
  .L60x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  jmp .L63
  .L62:
  cmp rbx, 14
  jne .L64
  .L62x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  jmp .L65
  .L64:
  cmp rbx, 13
  jne .L66
  .L64x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  jmp .L67
  .L66:
  cmp rbx, 12
  jne .L68
  .L66x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L69
  .L68:
  cmp rbx, 11
  jne .L70
  .L68x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L71
  .L70:
  cmp rbx, 10
  jne .L72
  .L70x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L73
  .L72:
  cmp rbx, 9
  jne .L74
  .L72x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L75
  .L74:
  cmp rbx, 8
  jne .L76
  .L74x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L77
  .L76:
  cmp rbx, 7
  jne .L78
  .L76x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L79
  .L78:
  cmp rbx, 6
  jne .L80
  .L78x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L81
  .L80:
  cmp rbx, 5
  jne .L82
  .L80x:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L83
  .L82:
  cmp rbx, 4
  jne .L84
  .L82x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L85
  .L84:
  cmp rbx, 3
  jne .L86
  .L84x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L87
  .L86:
  cmp rbx, 2
  jne .L88
  .L86x:
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L89
  .L88:
  cmp rbx, 1
  jne .L90
  .L88x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L91
  .L90:
  test rbx, rbx
  jne .L92
  .L90x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L93
  .L92:
  call rt_trap_impossible
  .L93:
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  .L79:
  .L77:
  .L75:
  .L73:
  .L71:
  .L69:
  .L67:
  .L65:
  .L63:
  .L61:
  .L59:
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  .L21:
  .L19:
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  .L5:
  .L3:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate:
  mov rax, 1539
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L94:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 45
  jne .L95
  lea rax, [rip + .Llit_0]
  jmp .L96
  .L95:
  cmp rbx, 44
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_1]
  jmp .L98
  .L97:
  cmp rbx, 43
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_2]
  jmp .L100
  .L99:
  cmp rbx, 42
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_3]
  jmp .L102
  .L101:
  cmp rbx, 32
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_4]
  jmp .L104
  .L103:
  cmp rbx, 31
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_5]
  jmp .L106
  .L105:
  cmp rbx, 30
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_6]
  jmp .L108
  .L107:
  cmp rbx, 29
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_7]
  jmp .L110
  .L109:
  cmp rbx, 28
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_8]
  jmp .L112
  .L111:
  cmp rbx, 27
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_9]
  jmp .L114
  .L113:
  cmp rbx, 26
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_10]
  jmp .L116
  .L115:
  cmp rbx, 25
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_11]
  jmp .L118
  .L117:
  cmp rbx, 24
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_12]
  jmp .L120
  .L119:
  cmp rbx, 41
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_13]
  jmp .L122
  .L121:
  cmp rbx, 40
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_14]
  jmp .L124
  .L123:
  cmp rbx, 39
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_15]
  jmp .L126
  .L125:
  cmp rbx, 38
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_16]
  jmp .L128
  .L127:
  cmp rbx, 37
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_17]
  jmp .L130
  .L129:
  cmp rbx, 36
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_18]
  jmp .L132
  .L131:
  cmp rbx, 35
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_19]
  jmp .L134
  .L133:
  cmp rbx, 34
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_20]
  jmp .L136
  .L135:
  cmp rbx, 33
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_21]
  jmp .L138
  .L137:
  cmp rbx, 23
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_22]
  jmp .L140
  .L139:
  cmp rbx, 22
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_23]
  jmp .L142
  .L141:
  cmp rbx, 21
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_24]
  jmp .L144
  .L143:
  cmp rbx, 20
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_25]
  jmp .L146
  .L145:
  cmp rbx, 19
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_26]
  jmp .L148
  .L147:
  cmp rbx, 18
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_27]
  jmp .L150
  .L149:
  cmp rbx, 17
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_28]
  jmp .L152
  .L151:
  cmp rbx, 16
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_22]
  jmp .L154
  .L153:
  cmp rbx, 15
  jne .L155
  .L153x:
  lea rax, [rip + .Llit_29]
  jmp .L156
  .L155:
  cmp rbx, 14
  jne .L157
  .L155x:
  lea rax, [rip + .Llit_30]
  jmp .L158
  .L157:
  cmp rbx, 13
  jne .L159
  .L157x:
  lea rax, [rip + .Llit_31]
  jmp .L160
  .L159:
  cmp rbx, 12
  jne .L161
  .L159x:
  lea rax, [rip + .Llit_32]
  jmp .L162
  .L161:
  cmp rbx, 11
  jne .L163
  .L161x:
  lea rax, [rip + .Llit_33]
  jmp .L164
  .L163:
  cmp rbx, 10
  jne .L165
  .L163x:
  lea rax, [rip + .Llit_34]
  jmp .L166
  .L165:
  cmp rbx, 9
  jne .L167
  .L165x:
  lea rax, [rip + .Llit_35]
  jmp .L168
  .L167:
  cmp rbx, 8
  jne .L169
  .L167x:
  lea rax, [rip + .Llit_36]
  jmp .L170
  .L169:
  cmp rbx, 7
  jne .L171
  .L169x:
  lea rax, [rip + .Llit_37]
  jmp .L172
  .L171:
  cmp rbx, 6
  jne .L173
  .L171x:
  lea rax, [rip + .Llit_38]
  jmp .L174
  .L173:
  cmp rbx, 5
  jne .L175
  .L173x:
  lea rax, [rip + .Llit_39]
  jmp .L176
  .L175:
  cmp rbx, 4
  jne .L177
  .L175x:
  lea rax, [rip + .Llit_40]
  jmp .L178
  .L177:
  cmp rbx, 3
  jne .L179
  .L177x:
  lea rax, [rip + .Llit_41]
  jmp .L180
  .L179:
  cmp rbx, 2
  jne .L181
  .L179x:
  lea rax, [rip + .Llit_42]
  jmp .L182
  .L181:
  cmp rbx, 1
  jne .L183
  .L181x:
  lea rax, [rip + .Llit_43]
  jmp .L184
  .L183:
  test rbx, rbx
  jne .L185
  .L183x:
  lea rax, [rip + .Llit_44]
  jmp .L186
  .L185:
  call rt_trap_impossible
  .L186:
  .L184:
  .L182:
  .L180:
  .L178:
  .L176:
  .L174:
  .L172:
  .L170:
  .L168:
  .L166:
  .L164:
  .L162:
  .L160:
  .L158:
  .L156:
  .L154:
  .L152:
  .L150:
  .L148:
  .L146:
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L132:
  .L130:
  .L128:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  .L112:
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
  .L96:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgDesc:
  mov rax, 1540
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L187:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 45
  jne .L188
  lea rax, [rip + .Llit_45]
  jmp .L189
  .L188:
  cmp rbx, 44
  jne .L190
  .L188x:
  lea rax, [rip + .Llit_46]
  jmp .L191
  .L190:
  cmp rbx, 43
  jne .L192
  .L190x:
  lea rax, [rip + .Llit_47]
  jmp .L193
  .L192:
  cmp rbx, 42
  jne .L194
  .L192x:
  lea rax, [rip + .Llit_48]
  jmp .L195
  .L194:
  cmp rbx, 41
  jne .L196
  .L194x:
  lea rax, [rip + .Llit_49]
  jmp .L197
  .L196:
  cmp rbx, 40
  jne .L198
  .L196x:
  lea rax, [rip + .Llit_50]
  jmp .L199
  .L198:
  cmp rbx, 39
  jne .L200
  .L198x:
  lea rax, [rip + .Llit_51]
  jmp .L201
  .L200:
  cmp rbx, 38
  jne .L202
  .L200x:
  lea rax, [rip + .Llit_52]
  jmp .L203
  .L202:
  cmp rbx, 37
  jne .L204
  .L202x:
  lea rax, [rip + .Llit_53]
  jmp .L205
  .L204:
  cmp rbx, 36
  jne .L206
  .L204x:
  lea rax, [rip + .Llit_54]
  jmp .L207
  .L206:
  cmp rbx, 35
  jne .L208
  .L206x:
  lea rax, [rip + .Llit_55]
  jmp .L209
  .L208:
  cmp rbx, 34
  jne .L210
  .L208x:
  lea rax, [rip + .Llit_56]
  jmp .L211
  .L210:
  cmp rbx, 33
  jne .L212
  .L210x:
  lea rax, [rip + .Llit_57]
  jmp .L213
  .L212:
  cmp rbx, 32
  jne .L214
  .L212x:
  lea rax, [rip + .Llit_58]
  jmp .L215
  .L214:
  cmp rbx, 31
  jne .L216
  .L214x:
  lea rax, [rip + .Llit_59]
  jmp .L217
  .L216:
  cmp rbx, 30
  jne .L218
  .L216x:
  lea rax, [rip + .Llit_60]
  jmp .L219
  .L218:
  cmp rbx, 29
  jne .L220
  .L218x:
  lea rax, [rip + .Llit_61]
  jmp .L221
  .L220:
  cmp rbx, 28
  jne .L222
  .L220x:
  lea rax, [rip + .Llit_62]
  jmp .L223
  .L222:
  cmp rbx, 27
  jne .L224
  .L222x:
  lea rax, [rip + .Llit_63]
  jmp .L225
  .L224:
  cmp rbx, 26
  jne .L226
  .L224x:
  lea rax, [rip + .Llit_64]
  jmp .L227
  .L226:
  cmp rbx, 25
  jne .L228
  .L226x:
  lea rax, [rip + .Llit_65]
  jmp .L229
  .L228:
  cmp rbx, 24
  jne .L230
  .L228x:
  lea rax, [rip + .Llit_66]
  jmp .L231
  .L230:
  cmp rbx, 23
  jne .L232
  .L230x:
  lea rax, [rip + .Llit_67]
  jmp .L233
  .L232:
  cmp rbx, 22
  jne .L234
  .L232x:
  lea rax, [rip + .Llit_68]
  jmp .L235
  .L234:
  cmp rbx, 21
  jne .L236
  .L234x:
  lea rax, [rip + .Llit_69]
  jmp .L237
  .L236:
  cmp rbx, 20
  jne .L238
  .L236x:
  lea rax, [rip + .Llit_70]
  jmp .L239
  .L238:
  cmp rbx, 19
  jne .L240
  .L238x:
  lea rax, [rip + .Llit_71]
  jmp .L241
  .L240:
  cmp rbx, 18
  jne .L242
  .L240x:
  lea rax, [rip + .Llit_72]
  jmp .L243
  .L242:
  cmp rbx, 17
  jne .L244
  .L242x:
  lea rax, [rip + .Llit_73]
  jmp .L245
  .L244:
  cmp rbx, 16
  jne .L246
  .L244x:
  lea rax, [rip + .Llit_74]
  jmp .L247
  .L246:
  cmp rbx, 15
  jne .L248
  .L246x:
  lea rax, [rip + .Llit_75]
  jmp .L249
  .L248:
  cmp rbx, 14
  jne .L250
  .L248x:
  lea rax, [rip + .Llit_76]
  jmp .L251
  .L250:
  cmp rbx, 13
  jne .L252
  .L250x:
  lea rax, [rip + .Llit_77]
  jmp .L253
  .L252:
  cmp rbx, 12
  jne .L254
  .L252x:
  lea rax, [rip + .Llit_78]
  jmp .L255
  .L254:
  cmp rbx, 11
  jne .L256
  .L254x:
  lea rax, [rip + .Llit_79]
  jmp .L257
  .L256:
  cmp rbx, 10
  jne .L258
  .L256x:
  lea rax, [rip + .Llit_80]
  jmp .L259
  .L258:
  cmp rbx, 9
  jne .L260
  .L258x:
  lea rax, [rip + .Llit_81]
  jmp .L261
  .L260:
  cmp rbx, 8
  jne .L262
  .L260x:
  lea rax, [rip + .Llit_82]
  jmp .L263
  .L262:
  cmp rbx, 7
  jne .L264
  .L262x:
  lea rax, [rip + .Llit_83]
  jmp .L265
  .L264:
  cmp rbx, 6
  jne .L266
  .L264x:
  lea rax, [rip + .Llit_84]
  jmp .L267
  .L266:
  cmp rbx, 5
  jne .L268
  .L266x:
  lea rax, [rip + .Llit_85]
  jmp .L269
  .L268:
  cmp rbx, 4
  jne .L270
  .L268x:
  lea rax, [rip + .Llit_86]
  jmp .L271
  .L270:
  cmp rbx, 3
  jne .L272
  .L270x:
  lea rax, [rip + .Llit_87]
  jmp .L273
  .L272:
  cmp rbx, 2
  jne .L274
  .L272x:
  lea rax, [rip + .Llit_88]
  jmp .L275
  .L274:
  cmp rbx, 1
  jne .L276
  .L274x:
  lea rax, [rip + .Llit_89]
  jmp .L277
  .L276:
  test rbx, rbx
  jne .L278
  .L276x:
  lea rax, [rip + .Llit_90]
  jmp .L279
  .L278:
  call rt_trap_impossible
  .L279:
  .L277:
  .L275:
  .L273:
  .L271:
  .L269:
  .L267:
  .L265:
  .L263:
  .L261:
  .L259:
  .L257:
  .L255:
  .L253:
  .L251:
  .L249:
  .L247:
  .L245:
  .L243:
  .L241:
  .L239:
  .L237:
  .L235:
  .L233:
  .L231:
  .L229:
  .L227:
  .L225:
  .L223:
  .L221:
  .L219:
  .L217:
  .L215:
  .L213:
  .L211:
  .L209:
  .L207:
  .L205:
  .L203:
  .L201:
  .L199:
  .L197:
  .L195:
  .L193:
  .L191:
  .L189:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg:
  mov rax, 1541
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L280:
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
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeText
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgSpan
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgSpan:
  mov rax, 1542
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L281:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L282
  lea rax, [rip + rt_zero_ctor]
  jmp .L283
  .L282:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, 1
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L283:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_atSpan
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_atSpan:
  mov rax, 1543
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L284:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L285
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  .L285:
  cmp qword ptr [rbp-40], 0
  jne .L287
  .L285x:
  mov rax, [rbp-24]
  jmp .L288
  .L287:
  call rt_trap_impossible
  .L288:
  .L286:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt:
  mov rax, 1544
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L289:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgSpan
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_atSpan
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath:
  mov rax, 1545
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L290:
  mov rdi, [rbp-16]
  mov rsi, 1
  mov rdx, [rbp-24]
  mov rcx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAt
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc:
  mov rax, 1546
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L291:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgMsg
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withAbsent
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgNoLoc1:
  mov rax, 1547
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L292:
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
  mov rax, 1548
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L293:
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
  mov rax, 1549
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L294:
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
  mov rax, 1550
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L295:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_array_empty
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgPath1:
  mov rax, 1551
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L296:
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
  mov rax, 1552
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L297:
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
  mov rax, 1553
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Package_x36_46_x36_PkgCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam298
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam298:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgCodeText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgDesc
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll:
  mov rax, 1554
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_pkgAll_lam298_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Package_x46_allPkgCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
