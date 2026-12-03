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
  .quad 80
  .ascii "invalid layer target \"<0>\" (expected a module prefix such as Vuna.Compiler.Base)"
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
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgCodeOf
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 784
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
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  mov rdx, [rbp-24]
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
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L92
  .L91:
  call rt_trap_impossible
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
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgTemplate
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L93:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 45
  jne .L94
  lea rax, [rip + .Llit_0]
  jmp .L95
  .L94:
  cmp rbx, 44
  jne .L96
  .L94x:
  lea rax, [rip + .Llit_1]
  jmp .L97
  .L96:
  cmp rbx, 43
  jne .L98
  .L96x:
  lea rax, [rip + .Llit_2]
  jmp .L99
  .L98:
  cmp rbx, 42
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_3]
  jmp .L101
  .L100:
  cmp rbx, 32
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_4]
  jmp .L103
  .L102:
  cmp rbx, 31
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_5]
  jmp .L105
  .L104:
  cmp rbx, 30
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_6]
  jmp .L107
  .L106:
  cmp rbx, 29
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_7]
  jmp .L109
  .L108:
  cmp rbx, 28
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_8]
  jmp .L111
  .L110:
  cmp rbx, 27
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_9]
  jmp .L113
  .L112:
  cmp rbx, 26
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_10]
  jmp .L115
  .L114:
  cmp rbx, 25
  jne .L116
  .L114x:
  lea rax, [rip + .Llit_11]
  jmp .L117
  .L116:
  cmp rbx, 24
  jne .L118
  .L116x:
  lea rax, [rip + .Llit_12]
  jmp .L119
  .L118:
  cmp rbx, 41
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_13]
  jmp .L121
  .L120:
  cmp rbx, 40
  jne .L122
  .L120x:
  lea rax, [rip + .Llit_14]
  jmp .L123
  .L122:
  cmp rbx, 39
  jne .L124
  .L122x:
  lea rax, [rip + .Llit_15]
  jmp .L125
  .L124:
  cmp rbx, 38
  jne .L126
  .L124x:
  lea rax, [rip + .Llit_16]
  jmp .L127
  .L126:
  cmp rbx, 37
  jne .L128
  .L126x:
  lea rax, [rip + .Llit_17]
  jmp .L129
  .L128:
  cmp rbx, 36
  jne .L130
  .L128x:
  lea rax, [rip + .Llit_18]
  jmp .L131
  .L130:
  cmp rbx, 35
  jne .L132
  .L130x:
  lea rax, [rip + .Llit_19]
  jmp .L133
  .L132:
  cmp rbx, 34
  jne .L134
  .L132x:
  lea rax, [rip + .Llit_20]
  jmp .L135
  .L134:
  cmp rbx, 33
  jne .L136
  .L134x:
  lea rax, [rip + .Llit_21]
  jmp .L137
  .L136:
  cmp rbx, 23
  jne .L138
  .L136x:
  lea rax, [rip + .Llit_22]
  jmp .L139
  .L138:
  cmp rbx, 22
  jne .L140
  .L138x:
  lea rax, [rip + .Llit_23]
  jmp .L141
  .L140:
  cmp rbx, 21
  jne .L142
  .L140x:
  lea rax, [rip + .Llit_24]
  jmp .L143
  .L142:
  cmp rbx, 20
  jne .L144
  .L142x:
  lea rax, [rip + .Llit_25]
  jmp .L145
  .L144:
  cmp rbx, 19
  jne .L146
  .L144x:
  lea rax, [rip + .Llit_26]
  jmp .L147
  .L146:
  cmp rbx, 18
  jne .L148
  .L146x:
  lea rax, [rip + .Llit_27]
  jmp .L149
  .L148:
  cmp rbx, 17
  jne .L150
  .L148x:
  lea rax, [rip + .Llit_28]
  jmp .L151
  .L150:
  cmp rbx, 16
  jne .L152
  .L150x:
  lea rax, [rip + .Llit_22]
  jmp .L153
  .L152:
  cmp rbx, 15
  jne .L154
  .L152x:
  lea rax, [rip + .Llit_29]
  jmp .L155
  .L154:
  cmp rbx, 14
  jne .L156
  .L154x:
  lea rax, [rip + .Llit_30]
  jmp .L157
  .L156:
  cmp rbx, 13
  jne .L158
  .L156x:
  lea rax, [rip + .Llit_31]
  jmp .L159
  .L158:
  cmp rbx, 12
  jne .L160
  .L158x:
  lea rax, [rip + .Llit_32]
  jmp .L161
  .L160:
  cmp rbx, 11
  jne .L162
  .L160x:
  lea rax, [rip + .Llit_33]
  jmp .L163
  .L162:
  cmp rbx, 10
  jne .L164
  .L162x:
  lea rax, [rip + .Llit_34]
  jmp .L165
  .L164:
  cmp rbx, 9
  jne .L166
  .L164x:
  lea rax, [rip + .Llit_35]
  jmp .L167
  .L166:
  cmp rbx, 8
  jne .L168
  .L166x:
  lea rax, [rip + .Llit_36]
  jmp .L169
  .L168:
  cmp rbx, 7
  jne .L170
  .L168x:
  lea rax, [rip + .Llit_37]
  jmp .L171
  .L170:
  cmp rbx, 6
  jne .L172
  .L170x:
  lea rax, [rip + .Llit_38]
  jmp .L173
  .L172:
  cmp rbx, 5
  jne .L174
  .L172x:
  lea rax, [rip + .Llit_39]
  jmp .L175
  .L174:
  cmp rbx, 4
  jne .L176
  .L174x:
  lea rax, [rip + .Llit_40]
  jmp .L177
  .L176:
  cmp rbx, 3
  jne .L178
  .L176x:
  lea rax, [rip + .Llit_41]
  jmp .L179
  .L178:
  cmp rbx, 2
  jne .L180
  .L178x:
  lea rax, [rip + .Llit_42]
  jmp .L181
  .L180:
  cmp rbx, 1
  jne .L182
  .L180x:
  lea rax, [rip + .Llit_43]
  jmp .L183
  .L182:
  test rbx, rbx
  jne .L184
  .L182x:
  lea rax, [rip + .Llit_44]
  jmp .L185
  .L184:
  call rt_trap_impossible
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
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgDesc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L186:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 45
  jne .L187
  lea rax, [rip + .Llit_45]
  jmp .L188
  .L187:
  cmp rbx, 44
  jne .L189
  .L187x:
  lea rax, [rip + .Llit_46]
  jmp .L190
  .L189:
  cmp rbx, 43
  jne .L191
  .L189x:
  lea rax, [rip + .Llit_47]
  jmp .L192
  .L191:
  cmp rbx, 42
  jne .L193
  .L191x:
  lea rax, [rip + .Llit_48]
  jmp .L194
  .L193:
  cmp rbx, 41
  jne .L195
  .L193x:
  lea rax, [rip + .Llit_49]
  jmp .L196
  .L195:
  cmp rbx, 40
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_50]
  jmp .L198
  .L197:
  cmp rbx, 39
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_51]
  jmp .L200
  .L199:
  cmp rbx, 38
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_52]
  jmp .L202
  .L201:
  cmp rbx, 37
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_53]
  jmp .L204
  .L203:
  cmp rbx, 36
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_54]
  jmp .L206
  .L205:
  cmp rbx, 35
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_55]
  jmp .L208
  .L207:
  cmp rbx, 34
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_56]
  jmp .L210
  .L209:
  cmp rbx, 33
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_57]
  jmp .L212
  .L211:
  cmp rbx, 32
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_58]
  jmp .L214
  .L213:
  cmp rbx, 31
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_59]
  jmp .L216
  .L215:
  cmp rbx, 30
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_60]
  jmp .L218
  .L217:
  cmp rbx, 29
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_61]
  jmp .L220
  .L219:
  cmp rbx, 28
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_62]
  jmp .L222
  .L221:
  cmp rbx, 27
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_63]
  jmp .L224
  .L223:
  cmp rbx, 26
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_64]
  jmp .L226
  .L225:
  cmp rbx, 25
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_65]
  jmp .L228
  .L227:
  cmp rbx, 24
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_66]
  jmp .L230
  .L229:
  cmp rbx, 23
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_67]
  jmp .L232
  .L231:
  cmp rbx, 22
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_68]
  jmp .L234
  .L233:
  cmp rbx, 21
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_69]
  jmp .L236
  .L235:
  cmp rbx, 20
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_70]
  jmp .L238
  .L237:
  cmp rbx, 19
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_71]
  jmp .L240
  .L239:
  cmp rbx, 18
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_72]
  jmp .L242
  .L241:
  cmp rbx, 17
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_73]
  jmp .L244
  .L243:
  cmp rbx, 16
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_74]
  jmp .L246
  .L245:
  cmp rbx, 15
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_75]
  jmp .L248
  .L247:
  cmp rbx, 14
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_76]
  jmp .L250
  .L249:
  cmp rbx, 13
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_77]
  jmp .L252
  .L251:
  cmp rbx, 12
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_78]
  jmp .L254
  .L253:
  cmp rbx, 11
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_79]
  jmp .L256
  .L255:
  cmp rbx, 10
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_80]
  jmp .L258
  .L257:
  cmp rbx, 9
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_81]
  jmp .L260
  .L259:
  cmp rbx, 8
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_82]
  jmp .L262
  .L261:
  cmp rbx, 7
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_83]
  jmp .L264
  .L263:
  cmp rbx, 6
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_84]
  jmp .L266
  .L265:
  cmp rbx, 5
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_85]
  jmp .L268
  .L267:
  cmp rbx, 4
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_86]
  jmp .L270
  .L269:
  cmp rbx, 3
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_87]
  jmp .L272
  .L271:
  cmp rbx, 2
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_88]
  jmp .L274
  .L273:
  cmp rbx, 1
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_89]
  jmp .L276
  .L275:
  test rbx, rbx
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_90]
  jmp .L278
  .L277:
  call rt_trap_impossible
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
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L279:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgCodeOf
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-48], rdx
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-64], rdx
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov qword ptr [rbp-80], rdx
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Pkg_x36_46_x36_PkgCode]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L280
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-112]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L282
  mov rsi, [rbp-120]
  mov rdi, [rbp-112]
  mov r11, [rdi]
  call r11
  jmp .L283
  .L282:
  sub rsp, 8
  mov rax, [rbp-120]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-112]
  call rt_apply
  add rsp, 16
  .L283:
  jmp .L281
  .L280:
  call rt_trap_impossible
  .L281:
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-32]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgTemplate
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Vec_x46_vecToList
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-64]
  mov rdx, [rbp-80]
  mov rcx, [rbp-128]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_diagNoLoc
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgNoLoc
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgNoLoc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 448
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L284:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-40], rdx
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_hasPrimaryLabel
  test rax, rax
  je .L285
  mov rax, [rbp-48]
  jmp .L286
  .L285:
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
  mov rdx, [rbp-216]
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
  mov rdx, [rbp-40]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L287
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L288
  .L287:
  cmp rbx, 2
  jne .L289
  .L287x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L290
  .L289:
  cmp rbx, 1
  jne .L291
  .L289x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L292
  .L291:
  test rbx, rbx
  jne .L293
  .L291x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L294
  .L293:
  call rt_trap_impossible
  .L294:
  .L292:
  .L290:
  .L288:
  mov rdx, [rbp-248]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-248]
  .L286:
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgNoLoc1
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgNoLoc1:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 496
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L295:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-40], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_hasPrimaryLabel
  test rax, rax
  je .L296
  mov rax, [rbp-96]
  jmp .L297
  .L296:
  mov rax, [rbp-96]
  mov qword ptr [rbp-120], rax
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
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-120]
  mov rax, [rdx]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+8]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+16]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+24]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+40]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+48]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+56]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+64]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+72]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+80]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+88]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+96]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-40]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rdx, [rbp-128]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-120]
  mov rax, [rdx+128]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-128]
  mov qword ptr [rbp-288], rax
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
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-288]
  mov rax, [rdx]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+8]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+16]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+24]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+32]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+40]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+48]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+56]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+64]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+72]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+80]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+88]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+96]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+104]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+112]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-288]
  mov rax, [rdx+120]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-40]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L298
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L299
  .L298:
  cmp rbx, 2
  jne .L300
  .L298x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L301
  .L300:
  cmp rbx, 1
  jne .L302
  .L300x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L303
  .L302:
  test rbx, rbx
  jne .L304
  .L302x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L305
  .L304:
  call rt_trap_impossible
  .L305:
  .L303:
  .L301:
  .L299:
  mov rdx, [rbp-296]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-296]
  .L297:
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt1:
  push rbp
  mov rbp, rsp
  sub rsp, 336
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L306:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L307
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L308
  .L307:
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-152], rax
  mov rax, 1
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rax, 0
  mov qword ptr [rbp-176], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-184]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-192], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L308:
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-216], rax
  cmp qword ptr [rbp-216], 1
  jne .L309
  mov rdx, [rbp-208]
  mov rax, [rdx+8]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-248], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-272], rdx
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-288], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-304], rdx
  mov rax, [rbp-96]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
  jmp .L310
  .L309:
  cmp qword ptr [rbp-216], 0
  jne .L311
  .L309x:
  mov rax, [rbp-96]
  jmp .L312
  .L311:
  call rt_trap_impossible
  .L312:
  .L310:
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt2
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAt2:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L313:
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L314
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L315
  .L314:
  mov rax, [rbp-16]
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  mov rax, 1
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  mov rax, 0
  mov qword ptr [rbp-208], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L315:
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 1
  jne .L316
  mov rdx, [rbp-240]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-288], rax
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-304], rdx
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-320], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-328]
  mov qword ptr [rdx], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-336], rdx
  mov rax, [rbp-128]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
  jmp .L317
  .L316:
  cmp qword ptr [rbp-248], 0
  jne .L318
  .L316x:
  mov rax, [rbp-128]
  jmp .L319
  .L318:
  call rt_trap_impossible
  .L319:
  .L317:
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath0:
  push rbp
  mov rbp, rsp
  sub rsp, 288
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L320:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-32]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L321
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L322
  .L321:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, 1
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, 1
  mov qword ptr [rbp-112], rax
  mov rax, 1
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, 0
  mov qword ptr [rbp-136], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L322:
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-176], rax
  cmp qword ptr [rbp-176], 1
  jne .L323
  mov rdx, [rbp-168]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-232], rdx
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-248], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-216]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-264], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-264]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
  jmp .L324
  .L323:
  cmp qword ptr [rbp-176], 0
  jne .L325
  .L323x:
  mov rax, [rbp-56]
  jmp .L326
  .L325:
  call rt_trap_impossible
  .L326:
  .L324:
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgPath1:
  push rbp
  mov rbp, rsp
  sub rsp, 320
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L327:
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L328
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L329
  .L328:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  mov rax, 1
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, 1
  mov qword ptr [rbp-144], rax
  mov rax, 1
  mov qword ptr [rbp-152], rax
  mov rax, 0
  mov qword ptr [rbp-160], rax
  mov rax, 0
  mov qword ptr [rbp-168], rax
  mov rdi, 56
  call rt_alloc_fast
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-176]
  mov qword ptr [rdx], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+32], rax
  mov rax, [rbp-160]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+40], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+48], rax
  mov qword ptr [rbp-184], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L329:
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L330
  mov rdx, [rbp-200]
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  lea rax, [rip + .Llit_91]
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-264], rdx
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-280], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-296], rdx
  mov rax, [rbp-88]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withLabel
  jmp .L331
  .L330:
  cmp qword ptr [rbp-208], 0
  jne .L332
  .L330x:
  mov rax, [rbp-88]
  jmp .L333
  .L332:
  call rt_trap_impossible
  .L333:
  .L331:
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgInvalid
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgInvalid:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 512
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L334:
  call rt_alloc16
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-32], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-80], rdx
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgMsg
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx+48]
  mov qword ptr [rbp-120], rax
  mov rdi, rax
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_hasPrimaryLabel
  test rax, rax
  je .L335
  mov rax, [rbp-104]
  jmp .L336
  .L335:
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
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
  mov qword ptr [rbp-136], rax
  mov rdx, [rbp-128]
  mov rax, [rdx]
  mov rdx, [rbp-136]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+16]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+24]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+32]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+40]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+48]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+56]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+64]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+72]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+80]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+88]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+96]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+104]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-32]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rdx, [rbp-136]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-128]
  mov rax, [rdx+128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-136]
  mov qword ptr [rbp-296], rax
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
  mov qword ptr [rbp-304], rax
  mov rdx, [rbp-296]
  mov rax, [rdx]
  mov rdx, [rbp-304]
  mov qword ptr [rdx], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+8]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+16]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+24]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+24], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+32]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+32], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+40]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+40], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+48]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+48], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+56]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+56], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+64]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+64], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+72]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+72], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+80]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+80], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+88]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+88], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+96]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+96], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+104]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+104], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+112]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+112], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-296]
  mov rax, [rdx+120]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+120], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rdx, [rbp-32]
  mov rbx, [rdx]
  cmp rbx, 3
  jne .L337
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L338
  .L337:
  cmp rbx, 2
  jne .L339
  .L337x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L340
  .L339:
  cmp rbx, 1
  jne .L341
  .L339x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L342
  .L341:
  test rbx, rbx
  jne .L343
  .L341x:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L344
  .L343:
  call rt_trap_impossible
  .L344:
  .L342:
  .L340:
  .L338:
  mov rdx, [rbp-304]
  mov qword ptr [rdx+128], rax
  mov rdi, rdx
  call rt_write_barrier
  mov rax, [rbp-304]
  .L336:
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_allPkgCodes
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_allPkgCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Pkg_x36_46_x36_PkgCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L345
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L346
  .L345:
  call rt_trap_impossible
  .L346:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAll_lam347
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAll_lam347:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Pkg_x36_46_x36_PkgCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L348
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, rsi
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L350
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L351
  .L350:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L351:
  jmp .L349
  .L348:
  call rt_trap_impossible
  .L349:
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgTemplate
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgDesc
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAll
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_pkgAll_lam347_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Pkg_x46_allPkgCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
