.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 90
  .ascii "ambiguous macro <0> imported from <1> and <2> (define it in this module or use one import)"
.Llit_1:
  .quad 65
  .ascii "ambiguous <0> <1> (imported from <2>; qualify it at the use site)"
.Llit_2:
  .quad 42
  .ascii "macro <0> expects <1> argument(s), got <2>"
.Llit_3:
  .quad 56
  .ascii "deriving (Selectors) only applies to record declarations"
.Llit_4:
  .quad 74
  .ascii "selector <0> for record <1> collides with an existing top-level definition"
.Llit_5:
  .quad 89
  .ascii "field <0> is shared by <1>; add deriving (Selectors) to the record that owns the selector"
.Llit_6:
  .quad 62
  .ascii "field <0> has a selector claimed by more than one record (<1>)"
.Llit_7:
  .quad 26
  .ascii "<0> is not exported by <1>"
.Llit_8:
  .quad 31
  .ascii "type <0> is not exported by <1>"
.Llit_9:
  .quad 55
  .ascii "ambiguous constructor <0> in <1> (export T(..) instead)"
.Llit_10:
  .quad 45
  .ascii "ambiguous constructor <0> (qualify it as <1>)"
.Llit_11:
  .quad 42
  .ascii "ambiguous automatic import (found in: <0>)"
.Llit_12:
  .quad 35
  .ascii "log! level must be a string literal"
.Llit_13:
  .quad 67
  .ascii "unknown log level <0> (expected error, warn, info, debug, or trace)"
.Llit_14:
  .quad 49
  .ascii "macro name <0> is reserved for the built-in macro"
.Llit_15:
  .quad 51
  .ascii "macro <0> is declared more than once in this module"
.Llit_16:
  .quad 27
  .ascii "macro <0> expands to itself"
.Llit_17:
  .quad 74
  .ascii "macro <1> template binds parameter <0>; rename the binder or the parameter"
.Llit_18:
  .quad 37
  .ascii "macro <0> has duplicate parameter <1>"
.Llit_19:
  .quad 17
  .ascii "unknown macro <0>"
.Llit_20:
  .quad 20
  .ascii "unbound variable <0>"
.Llit_21:
  .quad 85
  .ascii "the fixity of built-in operator <0> is fixed by the compiler (remove the declaration)"
.Llit_22:
  .quad 120
  .ascii "operator <0> has more than one fixity declaration (a symbol must have exactly one precedence/associativity in a program)"
.Llit_23:
  .quad 69
  .ascii "unknown fixity for operator <0> (declare it with infixl/infixr/infix)"
.Llit_24:
  .quad 16
  .ascii "unknown type <0>"
.Llit_25:
  .quad 17
  .ascii "unknown class <0>"
.Llit_26:
  .quad 23
  .ascii "unknown constructor <0>"
.Llit_27:
  .quad 31
  .ascii "type <0> has no constructor <1>"
.Llit_28:
  .quad 26
  .ascii "module <0> is not imported"
.Llit_29:
  .quad 41
  .ascii "module name mismatch: source declares <0>"
.Llit_30:
  .quad 50
  .ascii "module alias <0> conflicts with an imported module"
.Llit_31:
  .quad 25
  .ascii "invalid variable name <0>"
.Llit_32:
  .quad 29
  .ascii "invalid type expression (<0>)"
.Llit_33:
  .quad 26
  .ascii "invalid top-level name <0>"
.Llit_34:
  .quad 24
  .ascii "invalid module alias <0>"
.Llit_35:
  .quad 26
  .ascii "duplicate module alias <0>"
.Llit_36:
  .quad 20
  .ascii "duplicate export <0>"
.Llit_37:
  .quad 30
  .ascii "cannot export unknown name <0>"
.Llit_38:
  .quad 36
  .ascii "ambiguous module <0> (found in: <1>)"
.Llit_39:
  .quad 60
  .ascii "ambiguous constructor export <0> (write T(..) or qualify it)"
.Llit_40:
  .quad 16
  .ascii "duplicate import"
.Llit_41:
  .quad 21
  .ascii "\345\257\274\345\205\245\347\232\204\345\256\217\345\220\215\346\255\247\344\271\211"
.Llit_42:
  .quad 24
  .ascii "\345\257\274\345\205\245\347\232\204\346\235\241\347\233\256\345\220\215\346\255\247\344\271\211"
.Llit_43:
  .quad 24
  .ascii "\345\256\217\345\256\236\345\217\202\344\270\252\346\225\260\344\270\215\345\214\271\351\205\215"
.Llit_44:
  .quad 36
  .ascii "\351\200\211\346\213\251\345\231\250\344\270\216\345\267\262\346\234\211\351\241\266\345\261\202\345\243\260\346\230\216\345\220\214\345\220\215"
.Llit_45:
  .quad 33
  .ascii "\345\220\214\345\220\215\345\255\227\346\256\265\346\227\240\344\272\272\350\256\244\351\242\206\351\200\211\346\213\251\345\231\250"
.Llit_46:
  .quad 38
  .ascii "\345\255\227\346\256\265\351\200\211\346\213\251\345\231\250\350\242\253\345\244\232\344\270\252 record \350\256\244\351\242\206"
.Llit_47:
  .quad 15
  .ascii "\345\200\274\346\234\252\350\242\253\345\257\274\345\207\272"
.Llit_48:
  .quad 18
  .ascii "\347\261\273\345\236\213\346\234\252\350\242\253\345\257\274\345\207\272"
.Llit_49:
  .quad 24
  .ascii "\345\257\274\345\207\272\344\270\255\346\236\204\351\200\240\345\255\220\346\255\247\344\271\211"
.Llit_50:
  .quad 15
  .ascii "\346\236\204\351\200\240\345\255\220\346\255\247\344\271\211"
.Llit_51:
  .quad 18
  .ascii "\350\207\252\345\212\250\345\257\274\345\205\245\346\255\247\344\271\211"
.Llit_52:
  .quad 39
  .ascii "\346\227\245\345\277\227\347\272\247\345\210\253\345\277\205\351\241\273\346\230\257\345\255\227\347\254\246\344\270\262\345\255\227\351\235\242\351\207\217"
.Llit_53:
  .quad 18
  .ascii "\346\234\252\347\237\245\346\227\245\345\277\227\347\272\247\345\210\253"
.Llit_54:
  .quad 30
  .ascii "\345\256\217\345\220\215\346\230\257\344\277\235\347\225\231\347\232\204\345\206\205\347\275\256\345\256\217\345\220\215"
.Llit_55:
  .quad 24
  .ascii "\345\220\214\344\270\200\346\250\241\345\235\227\345\206\205\345\256\217\351\207\215\345\220\215"
.Llit_56:
  .quad 15
  .ascii "\345\256\217\345\261\225\345\274\200\345\276\252\347\216\257"
.Llit_57:
  .quad 29
  .ascii "\345\256\217\346\250\241\346\235\277 binder \351\201\256\350\224\275\345\217\202\346\225\260"
.Llit_58:
  .quad 15
  .ascii "\345\256\217\345\217\202\346\225\260\351\207\215\345\220\215"
.Llit_59:
  .quad 9
  .ascii "\346\234\252\347\237\245\345\256\217"
.Llit_60:
  .quad 15
  .ascii "\346\234\252\347\273\221\345\256\232\345\217\230\351\207\217"
.Llit_61:
  .quad 22
  .ascii "\346\234\252\347\237\245\350\277\220\347\256\227\347\254\246 fixity"
.Llit_62:
  .quad 12
  .ascii "\346\234\252\347\237\245\347\261\273\345\236\213"
.Llit_63:
  .quad 15
  .ascii "\346\234\252\347\237\245\347\261\273\345\236\213\347\261\273"
.Llit_64:
  .quad 15
  .ascii "\346\234\252\347\237\245\346\236\204\351\200\240\345\255\220"
.Llit_65:
  .quad 24
  .ascii "\347\261\273\345\236\213\346\262\241\346\234\211\350\257\245\346\236\204\351\200\240\345\255\220"
.Llit_66:
  .quad 18
  .ascii "\346\250\241\345\235\227\346\234\252\350\242\253\345\257\274\345\205\245"
.Llit_67:
  .quad 18
  .ascii "\346\250\241\345\235\227\345\220\215\344\270\215\345\214\271\351\205\215"
.Llit_68:
  .quad 27
  .ascii "\346\250\241\345\235\227\345\210\253\345\220\215\344\270\216\345\257\274\345\205\245\345\206\262\347\252\201"
.Llit_69:
  .quad 15
  .ascii "\351\235\236\346\263\225\345\217\230\351\207\217\345\220\215"
.Llit_70:
  .quad 21
  .ascii "\351\235\236\346\263\225\347\261\273\345\236\213\350\241\250\350\276\276\345\274\217"
.Llit_71:
  .quad 15
  .ascii "\351\235\236\346\263\225\351\241\266\345\261\202\345\220\215"
.Llit_72:
  .quad 18
  .ascii "\351\235\236\346\263\225\346\250\241\345\235\227\345\210\253\345\220\215"
.Llit_73:
  .quad 18
  .ascii "\351\207\215\345\244\215\346\250\241\345\235\227\345\210\253\345\220\215"
.Llit_74:
  .quad 12
  .ascii "\351\207\215\345\244\215\345\257\274\345\207\272"
.Llit_75:
  .quad 18
  .ascii "\345\257\274\345\207\272\346\234\252\347\237\245\345\220\215\345\255\227"
.Llit_76:
  .quad 41
  .ascii "\345\206\205\345\273\272\350\277\220\347\256\227\347\254\246 fixity \347\224\261\347\274\226\350\257\221\345\231\250\345\233\272\345\256\232"
.Llit_77:
  .quad 29
  .ascii "\350\277\220\347\256\227\347\254\246 fixity \351\207\215\345\244\215\345\243\260\346\230\216"
.Llit_78:
  .quad 15
  .ascii "\346\250\241\345\235\227\345\220\215\346\255\247\344\271\211"
.Llit_79:
  .quad 41
  .ascii "deriving (Selectors) \347\224\250\345\234\250\351\235\236 record \344\270\212"
.Llit_80:
  .quad 30
  .ascii "\345\257\274\345\207\272\347\232\204\346\236\204\351\200\240\345\255\220\345\220\215\346\234\211\346\255\247\344\271\211"
.Llit_81:
  .quad 12
  .ascii "\351\207\215\345\244\215\345\257\274\345\205\245"
.Llit_82:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeText:
  mov rax, 1521
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Resolve_x36_46_x36_RnCode]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_show
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeOf:
  mov rax, 1522
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 40
  jne .L2
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, rdx
  jmp .L3
  .L2:
  cmp rbx, 39
  jne .L4
  .L2x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  jmp .L5
  .L4:
  cmp rbx, 38
  jne .L6
  .L4x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, rdx
  jmp .L7
  .L6:
  cmp rbx, 37
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, rdx
  jmp .L9
  .L8:
  cmp rbx, 36
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  jmp .L11
  .L10:
  cmp rbx, 35
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  jmp .L13
  .L12:
  cmp rbx, 34
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 33
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, rdx
  jmp .L17
  .L16:
  cmp rbx, 32
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, rdx
  jmp .L19
  .L18:
  cmp rbx, 31
  jne .L20
  .L18x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  jmp .L21
  .L20:
  cmp rbx, 30
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, rdx
  jmp .L23
  .L22:
  cmp rbx, 29
  jne .L24
  .L22x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  jmp .L25
  .L24:
  cmp rbx, 28
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, rdx
  jmp .L27
  .L26:
  cmp rbx, 27
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, rdx
  jmp .L29
  .L28:
  cmp rbx, 26
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, rdx
  jmp .L31
  .L30:
  cmp rbx, 25
  jne .L32
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, rdx
  jmp .L33
  .L32:
  cmp rbx, 24
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, rdx
  jmp .L35
  .L34:
  cmp rbx, 23
  jne .L36
  .L34x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, rdx
  jmp .L37
  .L36:
  cmp rbx, 22
  jne .L38
  .L36x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 21
  jne .L40
  .L38x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 20
  jne .L42
  .L40x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 19
  jne .L44
  .L42x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 18
  jne .L46
  .L44x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 17
  jne .L48
  .L46x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, rdx
  jmp .L49
  .L48:
  cmp rbx, 16
  jne .L50
  .L48x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, rdx
  jmp .L51
  .L50:
  cmp rbx, 15
  jne .L52
  .L50x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  jmp .L53
  .L52:
  cmp rbx, 14
  jne .L54
  .L52x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  jmp .L55
  .L54:
  cmp rbx, 13
  jne .L56
  .L54x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  jmp .L57
  .L56:
  cmp rbx, 12
  jne .L58
  .L56x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L59
  .L58:
  cmp rbx, 11
  jne .L60
  .L58x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L61
  .L60:
  cmp rbx, 10
  jne .L62
  .L60x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L63
  .L62:
  cmp rbx, 9
  jne .L64
  .L62x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L65
  .L64:
  cmp rbx, 8
  jne .L66
  .L64x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L67
  .L66:
  cmp rbx, 7
  jne .L68
  .L66x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L69
  .L68:
  cmp rbx, 6
  jne .L70
  .L68x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L71
  .L70:
  cmp rbx, 5
  jne .L72
  .L70x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L73
  .L72:
  cmp rbx, 4
  jne .L74
  .L72x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L75
  .L74:
  cmp rbx, 3
  jne .L76
  .L74x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L77
  .L76:
  cmp rbx, 2
  jne .L78
  .L76x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L79
  .L78:
  cmp rbx, 1
  jne .L80
  .L78x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L81
  .L80:
  test rbx, rbx
  jne .L82
  .L80x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L83
  .L82:
  call rt_trap_impossible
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate:
  mov rax, 1523
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L84:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 40
  jne .L85
  lea rax, [rip + .Llit_0]
  jmp .L86
  .L85:
  cmp rbx, 39
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_1]
  jmp .L88
  .L87:
  cmp rbx, 38
  jne .L89
  .L87x:
  lea rax, [rip + .Llit_2]
  jmp .L90
  .L89:
  cmp rbx, 2
  jne .L91
  .L89x:
  lea rax, [rip + .Llit_3]
  jmp .L92
  .L91:
  cmp rbx, 37
  jne .L93
  .L91x:
  lea rax, [rip + .Llit_4]
  jmp .L94
  .L93:
  cmp rbx, 36
  jne .L95
  .L93x:
  lea rax, [rip + .Llit_5]
  jmp .L96
  .L95:
  cmp rbx, 35
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_6]
  jmp .L98
  .L97:
  cmp rbx, 34
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_7]
  jmp .L100
  .L99:
  cmp rbx, 33
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_8]
  jmp .L102
  .L101:
  cmp rbx, 32
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_9]
  jmp .L104
  .L103:
  cmp rbx, 31
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_10]
  jmp .L106
  .L105:
  cmp rbx, 30
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_11]
  jmp .L108
  .L107:
  cmp rbx, 29
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_12]
  jmp .L110
  .L109:
  cmp rbx, 28
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_13]
  jmp .L112
  .L111:
  cmp rbx, 27
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_14]
  jmp .L114
  .L113:
  cmp rbx, 26
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_15]
  jmp .L116
  .L115:
  cmp rbx, 25
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_16]
  jmp .L118
  .L117:
  cmp rbx, 24
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_17]
  jmp .L120
  .L119:
  cmp rbx, 23
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_18]
  jmp .L122
  .L121:
  cmp rbx, 22
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_19]
  jmp .L124
  .L123:
  cmp rbx, 21
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_20]
  jmp .L126
  .L125:
  cmp rbx, 5
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_21]
  jmp .L128
  .L127:
  cmp rbx, 4
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_22]
  jmp .L130
  .L129:
  cmp rbx, 20
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_23]
  jmp .L132
  .L131:
  cmp rbx, 19
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_24]
  jmp .L134
  .L133:
  cmp rbx, 18
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_25]
  jmp .L136
  .L135:
  cmp rbx, 17
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_26]
  jmp .L138
  .L137:
  cmp rbx, 16
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_27]
  jmp .L140
  .L139:
  cmp rbx, 15
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_28]
  jmp .L142
  .L141:
  cmp rbx, 14
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_29]
  jmp .L144
  .L143:
  cmp rbx, 13
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_30]
  jmp .L146
  .L145:
  cmp rbx, 12
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_31]
  jmp .L148
  .L147:
  cmp rbx, 11
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_32]
  jmp .L150
  .L149:
  cmp rbx, 10
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_33]
  jmp .L152
  .L151:
  cmp rbx, 9
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_34]
  jmp .L154
  .L153:
  cmp rbx, 8
  jne .L155
  .L153x:
  lea rax, [rip + .Llit_35]
  jmp .L156
  .L155:
  cmp rbx, 7
  jne .L157
  .L155x:
  lea rax, [rip + .Llit_36]
  jmp .L158
  .L157:
  cmp rbx, 6
  jne .L159
  .L157x:
  lea rax, [rip + .Llit_37]
  jmp .L160
  .L159:
  cmp rbx, 3
  jne .L161
  .L159x:
  lea rax, [rip + .Llit_38]
  jmp .L162
  .L161:
  cmp rbx, 1
  jne .L163
  .L161x:
  lea rax, [rip + .Llit_39]
  jmp .L164
  .L163:
  test rbx, rbx
  jne .L165
  .L163x:
  lea rax, [rip + .Llit_40]
  jmp .L166
  .L165:
  call rt_trap_impossible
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
  .L94:
  .L92:
  .L90:
  .L88:
  .L86:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnDesc:
  mov rax, 1524
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L167:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 40
  jne .L168
  lea rax, [rip + .Llit_41]
  jmp .L169
  .L168:
  cmp rbx, 39
  jne .L170
  .L168x:
  lea rax, [rip + .Llit_42]
  jmp .L171
  .L170:
  cmp rbx, 38
  jne .L172
  .L170x:
  lea rax, [rip + .Llit_43]
  jmp .L173
  .L172:
  cmp rbx, 37
  jne .L174
  .L172x:
  lea rax, [rip + .Llit_44]
  jmp .L175
  .L174:
  cmp rbx, 36
  jne .L176
  .L174x:
  lea rax, [rip + .Llit_45]
  jmp .L177
  .L176:
  cmp rbx, 35
  jne .L178
  .L176x:
  lea rax, [rip + .Llit_46]
  jmp .L179
  .L178:
  cmp rbx, 34
  jne .L180
  .L178x:
  lea rax, [rip + .Llit_47]
  jmp .L181
  .L180:
  cmp rbx, 33
  jne .L182
  .L180x:
  lea rax, [rip + .Llit_48]
  jmp .L183
  .L182:
  cmp rbx, 32
  jne .L184
  .L182x:
  lea rax, [rip + .Llit_49]
  jmp .L185
  .L184:
  cmp rbx, 31
  jne .L186
  .L184x:
  lea rax, [rip + .Llit_50]
  jmp .L187
  .L186:
  cmp rbx, 30
  jne .L188
  .L186x:
  lea rax, [rip + .Llit_51]
  jmp .L189
  .L188:
  cmp rbx, 29
  jne .L190
  .L188x:
  lea rax, [rip + .Llit_52]
  jmp .L191
  .L190:
  cmp rbx, 28
  jne .L192
  .L190x:
  lea rax, [rip + .Llit_53]
  jmp .L193
  .L192:
  cmp rbx, 27
  jne .L194
  .L192x:
  lea rax, [rip + .Llit_54]
  jmp .L195
  .L194:
  cmp rbx, 26
  jne .L196
  .L194x:
  lea rax, [rip + .Llit_55]
  jmp .L197
  .L196:
  cmp rbx, 25
  jne .L198
  .L196x:
  lea rax, [rip + .Llit_56]
  jmp .L199
  .L198:
  cmp rbx, 24
  jne .L200
  .L198x:
  lea rax, [rip + .Llit_57]
  jmp .L201
  .L200:
  cmp rbx, 23
  jne .L202
  .L200x:
  lea rax, [rip + .Llit_58]
  jmp .L203
  .L202:
  cmp rbx, 22
  jne .L204
  .L202x:
  lea rax, [rip + .Llit_59]
  jmp .L205
  .L204:
  cmp rbx, 21
  jne .L206
  .L204x:
  lea rax, [rip + .Llit_60]
  jmp .L207
  .L206:
  cmp rbx, 20
  jne .L208
  .L206x:
  lea rax, [rip + .Llit_61]
  jmp .L209
  .L208:
  cmp rbx, 19
  jne .L210
  .L208x:
  lea rax, [rip + .Llit_62]
  jmp .L211
  .L210:
  cmp rbx, 18
  jne .L212
  .L210x:
  lea rax, [rip + .Llit_63]
  jmp .L213
  .L212:
  cmp rbx, 17
  jne .L214
  .L212x:
  lea rax, [rip + .Llit_64]
  jmp .L215
  .L214:
  cmp rbx, 16
  jne .L216
  .L214x:
  lea rax, [rip + .Llit_65]
  jmp .L217
  .L216:
  cmp rbx, 15
  jne .L218
  .L216x:
  lea rax, [rip + .Llit_66]
  jmp .L219
  .L218:
  cmp rbx, 14
  jne .L220
  .L218x:
  lea rax, [rip + .Llit_67]
  jmp .L221
  .L220:
  cmp rbx, 13
  jne .L222
  .L220x:
  lea rax, [rip + .Llit_68]
  jmp .L223
  .L222:
  cmp rbx, 12
  jne .L224
  .L222x:
  lea rax, [rip + .Llit_69]
  jmp .L225
  .L224:
  cmp rbx, 11
  jne .L226
  .L224x:
  lea rax, [rip + .Llit_70]
  jmp .L227
  .L226:
  cmp rbx, 10
  jne .L228
  .L226x:
  lea rax, [rip + .Llit_71]
  jmp .L229
  .L228:
  cmp rbx, 9
  jne .L230
  .L228x:
  lea rax, [rip + .Llit_72]
  jmp .L231
  .L230:
  cmp rbx, 8
  jne .L232
  .L230x:
  lea rax, [rip + .Llit_73]
  jmp .L233
  .L232:
  cmp rbx, 7
  jne .L234
  .L232x:
  lea rax, [rip + .Llit_74]
  jmp .L235
  .L234:
  cmp rbx, 6
  jne .L236
  .L234x:
  lea rax, [rip + .Llit_75]
  jmp .L237
  .L236:
  cmp rbx, 5
  jne .L238
  .L236x:
  lea rax, [rip + .Llit_76]
  jmp .L239
  .L238:
  cmp rbx, 4
  jne .L240
  .L238x:
  lea rax, [rip + .Llit_77]
  jmp .L241
  .L240:
  cmp rbx, 3
  jne .L242
  .L240x:
  lea rax, [rip + .Llit_78]
  jmp .L243
  .L242:
  cmp rbx, 2
  jne .L244
  .L242x:
  lea rax, [rip + .Llit_79]
  jmp .L245
  .L244:
  cmp rbx, 1
  jne .L246
  .L244x:
  lea rax, [rip + .Llit_80]
  jmp .L247
  .L246:
  test rbx, rbx
  jne .L248
  .L246x:
  lea rax, [rip + .Llit_81]
  jmp .L249
  .L248:
  call rt_trap_impossible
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
  .L187:
  .L185:
  .L183:
  .L181:
  .L179:
  .L177:
  .L175:
  .L173:
  .L171:
  .L169:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg:
  mov rax, 1525
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L250:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeText
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr:
  mov rax, 1526
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L251:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + .Llit_82]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-88]
  mov qword ptr [rdx], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc:
  mov rax, 1527
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L252:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt0:
  mov rax, 1528
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L253:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1:
  mov rax, 1529
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L254:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt2:
  mov rax, 1530
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L255:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_array_empty
  mov qword ptr [rbp-64], rax
  mov rax, 0
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, [rbp-72]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt3
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt3:
  mov rax, 1531
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L256:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  call rt_array_empty
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc1:
  mov rax, 1532
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L257:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc2:
  mov rax, 1533
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L258:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_array_empty
  mov qword ptr [rbp-48], rax
  mov rax, 0
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-72], rax
  mov rax, 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, [rbp-80]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc3
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc3:
  mov rax, 1534
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L259:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_array_empty
  mov qword ptr [rbp-56], rax
  mov rax, 0
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-80], rax
  mov rax, 0
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-112]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_allRnCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_allRnCodes:
  mov rax, 1535
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Resolve_x36_46_x36_RnCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam260
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam260:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnDesc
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll:
  mov rax, 1536
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam260_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_allRnCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
