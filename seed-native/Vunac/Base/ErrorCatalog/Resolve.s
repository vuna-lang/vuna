.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 41
  .ascii "Vunac.Base.ErrorCatalog.Resolve.rnCodeOf\000"
.Llit_1:
  .quad 43
  .ascii "Vunac.Base.ErrorCatalog.Resolve.rnTemplate\000"
.Llit_2:
  .quad 90
  .ascii "ambiguous macro <0> imported from <1> and <2> (define it in this module or use one import)"
.Llit_3:
  .quad 65
  .ascii "ambiguous <0> <1> (imported from <2>; qualify it at the use site)"
.Llit_4:
  .quad 42
  .ascii "macro <0> expects <1> argument(s), got <2>"
.Llit_5:
  .quad 56
  .ascii "deriving (Selectors) only applies to record declarations"
.Llit_6:
  .quad 74
  .ascii "selector <0> for record <1> collides with an existing top-level definition"
.Llit_7:
  .quad 89
  .ascii "field <0> is shared by <1>; add deriving (Selectors) to the record that owns the selector"
.Llit_8:
  .quad 62
  .ascii "field <0> has a selector claimed by more than one record (<1>)"
.Llit_9:
  .quad 26
  .ascii "<0> is not exported by <1>"
.Llit_10:
  .quad 31
  .ascii "type <0> is not exported by <1>"
.Llit_11:
  .quad 55
  .ascii "ambiguous constructor <0> in <1> (export T(..) instead)"
.Llit_12:
  .quad 45
  .ascii "ambiguous constructor <0> (qualify it as <1>)"
.Llit_13:
  .quad 42
  .ascii "ambiguous automatic import (found in: <0>)"
.Llit_14:
  .quad 35
  .ascii "log! level must be a string literal"
.Llit_15:
  .quad 67
  .ascii "unknown log level <0> (expected error, warn, info, debug, or trace)"
.Llit_16:
  .quad 49
  .ascii "macro name <0> is reserved for the built-in macro"
.Llit_17:
  .quad 51
  .ascii "macro <0> is declared more than once in this module"
.Llit_18:
  .quad 27
  .ascii "macro <0> expands to itself"
.Llit_19:
  .quad 74
  .ascii "macro <1> template binds parameter <0>; rename the binder or the parameter"
.Llit_20:
  .quad 37
  .ascii "macro <0> has duplicate parameter <1>"
.Llit_21:
  .quad 17
  .ascii "unknown macro <0>"
.Llit_22:
  .quad 20
  .ascii "unbound variable <0>"
.Llit_23:
  .quad 85
  .ascii "the fixity of built-in operator <0> is fixed by the compiler (remove the declaration)"
.Llit_24:
  .quad 120
  .ascii "operator <0> has more than one fixity declaration (a symbol must have exactly one precedence/associativity in a program)"
.Llit_25:
  .quad 69
  .ascii "unknown fixity for operator <0> (declare it with infixl/infixr/infix)"
.Llit_26:
  .quad 16
  .ascii "unknown type <0>"
.Llit_27:
  .quad 17
  .ascii "unknown class <0>"
.Llit_28:
  .quad 23
  .ascii "unknown constructor <0>"
.Llit_29:
  .quad 31
  .ascii "type <0> has no constructor <1>"
.Llit_30:
  .quad 26
  .ascii "module <0> is not imported"
.Llit_31:
  .quad 41
  .ascii "module name mismatch: source declares <0>"
.Llit_32:
  .quad 50
  .ascii "module alias <0> conflicts with an imported module"
.Llit_33:
  .quad 25
  .ascii "invalid variable name <0>"
.Llit_34:
  .quad 29
  .ascii "invalid type expression (<0>)"
.Llit_35:
  .quad 26
  .ascii "invalid top-level name <0>"
.Llit_36:
  .quad 24
  .ascii "invalid module alias <0>"
.Llit_37:
  .quad 26
  .ascii "duplicate module alias <0>"
.Llit_38:
  .quad 20
  .ascii "duplicate export <0>"
.Llit_39:
  .quad 30
  .ascii "cannot export unknown name <0>"
.Llit_40:
  .quad 36
  .ascii "ambiguous module <0> (found in: <1>)"
.Llit_41:
  .quad 60
  .ascii "ambiguous constructor export <0> (write T(..) or qualify it)"
.Llit_42:
  .quad 16
  .ascii "duplicate import"
.Llit_43:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.Resolve.rnDesc\000"
.Llit_44:
  .quad 21
  .ascii "\345\257\274\345\205\245\347\232\204\345\256\217\345\220\215\346\255\247\344\271\211"
.Llit_45:
  .quad 24
  .ascii "\345\257\274\345\205\245\347\232\204\346\235\241\347\233\256\345\220\215\346\255\247\344\271\211"
.Llit_46:
  .quad 24
  .ascii "\345\256\217\345\256\236\345\217\202\344\270\252\346\225\260\344\270\215\345\214\271\351\205\215"
.Llit_47:
  .quad 36
  .ascii "\351\200\211\346\213\251\345\231\250\344\270\216\345\267\262\346\234\211\351\241\266\345\261\202\345\243\260\346\230\216\345\220\214\345\220\215"
.Llit_48:
  .quad 33
  .ascii "\345\220\214\345\220\215\345\255\227\346\256\265\346\227\240\344\272\272\350\256\244\351\242\206\351\200\211\346\213\251\345\231\250"
.Llit_49:
  .quad 38
  .ascii "\345\255\227\346\256\265\351\200\211\346\213\251\345\231\250\350\242\253\345\244\232\344\270\252 record \350\256\244\351\242\206"
.Llit_50:
  .quad 15
  .ascii "\345\200\274\346\234\252\350\242\253\345\257\274\345\207\272"
.Llit_51:
  .quad 18
  .ascii "\347\261\273\345\236\213\346\234\252\350\242\253\345\257\274\345\207\272"
.Llit_52:
  .quad 24
  .ascii "\345\257\274\345\207\272\344\270\255\346\236\204\351\200\240\345\255\220\346\255\247\344\271\211"
.Llit_53:
  .quad 15
  .ascii "\346\236\204\351\200\240\345\255\220\346\255\247\344\271\211"
.Llit_54:
  .quad 18
  .ascii "\350\207\252\345\212\250\345\257\274\345\205\245\346\255\247\344\271\211"
.Llit_55:
  .quad 39
  .ascii "\346\227\245\345\277\227\347\272\247\345\210\253\345\277\205\351\241\273\346\230\257\345\255\227\347\254\246\344\270\262\345\255\227\351\235\242\351\207\217"
.Llit_56:
  .quad 18
  .ascii "\346\234\252\347\237\245\346\227\245\345\277\227\347\272\247\345\210\253"
.Llit_57:
  .quad 30
  .ascii "\345\256\217\345\220\215\346\230\257\344\277\235\347\225\231\347\232\204\345\206\205\347\275\256\345\256\217\345\220\215"
.Llit_58:
  .quad 24
  .ascii "\345\220\214\344\270\200\346\250\241\345\235\227\345\206\205\345\256\217\351\207\215\345\220\215"
.Llit_59:
  .quad 15
  .ascii "\345\256\217\345\261\225\345\274\200\345\276\252\347\216\257"
.Llit_60:
  .quad 29
  .ascii "\345\256\217\346\250\241\346\235\277 binder \351\201\256\350\224\275\345\217\202\346\225\260"
.Llit_61:
  .quad 15
  .ascii "\345\256\217\345\217\202\346\225\260\351\207\215\345\220\215"
.Llit_62:
  .quad 9
  .ascii "\346\234\252\347\237\245\345\256\217"
.Llit_63:
  .quad 15
  .ascii "\346\234\252\347\273\221\345\256\232\345\217\230\351\207\217"
.Llit_64:
  .quad 22
  .ascii "\346\234\252\347\237\245\350\277\220\347\256\227\347\254\246 fixity"
.Llit_65:
  .quad 12
  .ascii "\346\234\252\347\237\245\347\261\273\345\236\213"
.Llit_66:
  .quad 15
  .ascii "\346\234\252\347\237\245\347\261\273\345\236\213\347\261\273"
.Llit_67:
  .quad 15
  .ascii "\346\234\252\347\237\245\346\236\204\351\200\240\345\255\220"
.Llit_68:
  .quad 24
  .ascii "\347\261\273\345\236\213\346\262\241\346\234\211\350\257\245\346\236\204\351\200\240\345\255\220"
.Llit_69:
  .quad 18
  .ascii "\346\250\241\345\235\227\346\234\252\350\242\253\345\257\274\345\205\245"
.Llit_70:
  .quad 18
  .ascii "\346\250\241\345\235\227\345\220\215\344\270\215\345\214\271\351\205\215"
.Llit_71:
  .quad 27
  .ascii "\346\250\241\345\235\227\345\210\253\345\220\215\344\270\216\345\257\274\345\205\245\345\206\262\347\252\201"
.Llit_72:
  .quad 15
  .ascii "\351\235\236\346\263\225\345\217\230\351\207\217\345\220\215"
.Llit_73:
  .quad 21
  .ascii "\351\235\236\346\263\225\347\261\273\345\236\213\350\241\250\350\276\276\345\274\217"
.Llit_74:
  .quad 15
  .ascii "\351\235\236\346\263\225\351\241\266\345\261\202\345\220\215"
.Llit_75:
  .quad 18
  .ascii "\351\235\236\346\263\225\346\250\241\345\235\227\345\210\253\345\220\215"
.Llit_76:
  .quad 18
  .ascii "\351\207\215\345\244\215\346\250\241\345\235\227\345\210\253\345\220\215"
.Llit_77:
  .quad 12
  .ascii "\351\207\215\345\244\215\345\257\274\345\207\272"
.Llit_78:
  .quad 18
  .ascii "\345\257\274\345\207\272\346\234\252\347\237\245\345\220\215\345\255\227"
.Llit_79:
  .quad 41
  .ascii "\345\206\205\345\273\272\350\277\220\347\256\227\347\254\246 fixity \347\224\261\347\274\226\350\257\221\345\231\250\345\233\272\345\256\232"
.Llit_80:
  .quad 29
  .ascii "\350\277\220\347\256\227\347\254\246 fixity \351\207\215\345\244\215\345\243\260\346\230\216"
.Llit_81:
  .quad 15
  .ascii "\346\250\241\345\235\227\345\220\215\346\255\247\344\271\211"
.Llit_82:
  .quad 41
  .ascii "deriving (Selectors) \347\224\250\345\234\250\351\235\236 record \344\270\212"
.Llit_83:
  .quad 30
  .ascii "\345\257\274\345\207\272\347\232\204\346\236\204\351\200\240\345\255\220\345\220\215\346\234\211\346\255\247\344\271\211"
.Llit_84:
  .quad 12
  .ascii "\351\207\215\345\244\215\345\257\274\345\205\245"
.Llit_85:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Resolve.rnMsg\000"
.Llit_86:
  .quad 18
  .ascii "RN_DuplicateImport"
.Llit_87:
  .quad 29
  .ascii "RN_AmbiguousConstructorExport"
.Llit_88:
  .quad 20
  .ascii "RN_SelectorNotRecord"
.Llit_89:
  .quad 18
  .ascii "RN_AmbiguousModule"
.Llit_90:
  .quad 18
  .ascii "RN_DuplicateFixity"
.Llit_91:
  .quad 16
  .ascii "RN_BuiltinFixity"
.Llit_92:
  .quad 26
  .ascii "RN_CannotExportUnknownName"
.Llit_93:
  .quad 18
  .ascii "RN_DuplicateExport"
.Llit_94:
  .quad 23
  .ascii "RN_DuplicateModuleAlias"
.Llit_95:
  .quad 21
  .ascii "RN_InvalidModuleAlias"
.Llit_96:
  .quad 22
  .ascii "RN_InvalidTopLevelName"
.Llit_97:
  .quad 24
  .ascii "RN_InvalidTypeExpression"
.Llit_98:
  .quad 22
  .ascii "RN_InvalidVariableName"
.Llit_99:
  .quad 22
  .ascii "RN_ModuleAliasConflict"
.Llit_100:
  .quad 21
  .ascii "RN_ModuleNameMismatch"
.Llit_101:
  .quad 20
  .ascii "RN_ModuleNotImported"
.Llit_102:
  .quad 23
  .ascii "RN_TypeHasNoConstructor"
.Llit_103:
  .quad 21
  .ascii "RN_UnknownConstructor"
.Llit_104:
  .quad 15
  .ascii "RN_UnknownClass"
.Llit_105:
  .quad 14
  .ascii "RN_UnknownType"
.Llit_106:
  .quad 16
  .ascii "RN_UnknownFixity"
.Llit_107:
  .quad 18
  .ascii "RN_UnknownVariable"
.Llit_108:
  .quad 15
  .ascii "RN_UnknownMacro"
.Llit_109:
  .quad 22
  .ascii "RN_DuplicateMacroParam"
.Llit_110:
  .quad 19
  .ascii "RN_MacroParamShadow"
.Llit_111:
  .quad 13
  .ascii "RN_MacroCycle"
.Llit_112:
  .quad 17
  .ascii "RN_DuplicateMacro"
.Llit_113:
  .quad 20
  .ascii "RN_MacroReservedName"
.Llit_114:
  .quad 18
  .ascii "RN_LogLevelUnknown"
.Llit_115:
  .quad 21
  .ascii "RN_LogLevelNotLiteral"
.Llit_116:
  .quad 20
  .ascii "RN_AmbiguousImplicit"
.Llit_117:
  .quad 23
  .ascii "RN_AmbiguousConstructor"
.Llit_118:
  .quad 31
  .ascii "RN_AmbiguousConstructorInExport"
.Llit_119:
  .quad 18
  .ascii "RN_TypeNotExported"
.Llit_120:
  .quad 19
  .ascii "RN_ValueNotExported"
.Llit_121:
  .quad 19
  .ascii "RN_SelectorConflict"
.Llit_122:
  .quad 17
  .ascii "RN_SelectorShared"
.Llit_123:
  .quad 20
  .ascii "RN_SelectorNameTaken"
.Llit_124:
  .quad 13
  .ascii "RN_MacroArity"
.Llit_125:
  .quad 16
  .ascii "RN_AmbiguousName"
.Llit_126:
  .quad 17
  .ascii "RN_AmbiguousMacro"
.Llit_127:
  .quad 0
  .ascii ""
.Llit_128:
  .quad 38
  .ascii "Vunac.Base.ErrorCatalog.Resolve.rnAll\000"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 40
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, rdx
  jmp .L2
  .L1:
  cmp rbx, 39
  jne .L3
  .L1x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 38
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 37
  jne .L7
  .L5x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 36
  jne .L9
  .L7x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 35
  jne .L11
  .L9x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, rdx
  jmp .L12
  .L11:
  cmp rbx, 34
  jne .L13
  .L11x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 34
  mov rax, rdx
  jmp .L14
  .L13:
  cmp rbx, 33
  jne .L15
  .L13x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 33
  mov rax, rdx
  jmp .L16
  .L15:
  cmp rbx, 32
  jne .L17
  .L15x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, rdx
  jmp .L18
  .L17:
  cmp rbx, 31
  jne .L19
  .L17x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, rdx
  jmp .L20
  .L19:
  cmp rbx, 30
  jne .L21
  .L19x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, rdx
  jmp .L22
  .L21:
  cmp rbx, 29
  jne .L23
  .L21x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 29
  mov rax, rdx
  jmp .L24
  .L23:
  cmp rbx, 28
  jne .L25
  .L23x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, rdx
  jmp .L26
  .L25:
  cmp rbx, 27
  jne .L27
  .L25x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, rdx
  jmp .L28
  .L27:
  cmp rbx, 26
  jne .L29
  .L27x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, rdx
  jmp .L30
  .L29:
  cmp rbx, 25
  jne .L31
  .L29x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, rdx
  jmp .L32
  .L31:
  cmp rbx, 24
  jne .L33
  .L31x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 23
  jne .L35
  .L33x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, rdx
  jmp .L36
  .L35:
  cmp rbx, 22
  jne .L37
  .L35x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, rdx
  jmp .L38
  .L37:
  cmp rbx, 21
  jne .L39
  .L37x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, rdx
  jmp .L40
  .L39:
  cmp rbx, 20
  jne .L41
  .L39x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, rdx
  jmp .L42
  .L41:
  cmp rbx, 19
  jne .L43
  .L41x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, rdx
  jmp .L44
  .L43:
  cmp rbx, 18
  jne .L45
  .L43x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov rax, rdx
  jmp .L46
  .L45:
  cmp rbx, 17
  jne .L47
  .L45x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, rdx
  jmp .L48
  .L47:
  cmp rbx, 16
  jne .L49
  .L47x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, rdx
  jmp .L50
  .L49:
  cmp rbx, 15
  jne .L51
  .L49x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  jmp .L52
  .L51:
  cmp rbx, 14
  jne .L53
  .L51x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 13
  jne .L55
  .L53x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  jmp .L56
  .L55:
  cmp rbx, 12
  jne .L57
  .L55x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L58
  .L57:
  cmp rbx, 11
  jne .L59
  .L57x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L60
  .L59:
  cmp rbx, 10
  jne .L61
  .L59x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L62
  .L61:
  cmp rbx, 9
  jne .L63
  .L61x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L64
  .L63:
  cmp rbx, 8
  jne .L65
  .L63x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L66
  .L65:
  cmp rbx, 7
  jne .L67
  .L65x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L68
  .L67:
  cmp rbx, 6
  jne .L69
  .L67x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L70
  .L69:
  cmp rbx, 5
  jne .L71
  .L69x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L72
  .L71:
  cmp rbx, 4
  jne .L73
  .L71x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L74
  .L73:
  cmp rbx, 3
  jne .L75
  .L73x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L76
  .L75:
  cmp rbx, 2
  jne .L77
  .L75x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L78
  .L77:
  cmp rbx, 1
  jne .L79
  .L77x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L80
  .L79:
  test rbx, rbx
  jne .L81
  .L79x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L82
  .L81:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L83:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 40
  jne .L84
  lea rax, [rip + .Llit_2]
  jmp .L85
  .L84:
  cmp rbx, 39
  jne .L86
  .L84x:
  lea rax, [rip + .Llit_3]
  jmp .L87
  .L86:
  cmp rbx, 38
  jne .L88
  .L86x:
  lea rax, [rip + .Llit_4]
  jmp .L89
  .L88:
  cmp rbx, 2
  jne .L90
  .L88x:
  lea rax, [rip + .Llit_5]
  jmp .L91
  .L90:
  cmp rbx, 37
  jne .L92
  .L90x:
  lea rax, [rip + .Llit_6]
  jmp .L93
  .L92:
  cmp rbx, 36
  jne .L94
  .L92x:
  lea rax, [rip + .Llit_7]
  jmp .L95
  .L94:
  cmp rbx, 35
  jne .L96
  .L94x:
  lea rax, [rip + .Llit_8]
  jmp .L97
  .L96:
  cmp rbx, 34
  jne .L98
  .L96x:
  lea rax, [rip + .Llit_9]
  jmp .L99
  .L98:
  cmp rbx, 33
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_10]
  jmp .L101
  .L100:
  cmp rbx, 32
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_11]
  jmp .L103
  .L102:
  cmp rbx, 31
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_12]
  jmp .L105
  .L104:
  cmp rbx, 30
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_13]
  jmp .L107
  .L106:
  cmp rbx, 29
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_14]
  jmp .L109
  .L108:
  cmp rbx, 28
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_15]
  jmp .L111
  .L110:
  cmp rbx, 27
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_16]
  jmp .L113
  .L112:
  cmp rbx, 26
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_17]
  jmp .L115
  .L114:
  cmp rbx, 25
  jne .L116
  .L114x:
  lea rax, [rip + .Llit_18]
  jmp .L117
  .L116:
  cmp rbx, 24
  jne .L118
  .L116x:
  lea rax, [rip + .Llit_19]
  jmp .L119
  .L118:
  cmp rbx, 23
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_20]
  jmp .L121
  .L120:
  cmp rbx, 22
  jne .L122
  .L120x:
  lea rax, [rip + .Llit_21]
  jmp .L123
  .L122:
  cmp rbx, 21
  jne .L124
  .L122x:
  lea rax, [rip + .Llit_22]
  jmp .L125
  .L124:
  cmp rbx, 5
  jne .L126
  .L124x:
  lea rax, [rip + .Llit_23]
  jmp .L127
  .L126:
  cmp rbx, 4
  jne .L128
  .L126x:
  lea rax, [rip + .Llit_24]
  jmp .L129
  .L128:
  cmp rbx, 20
  jne .L130
  .L128x:
  lea rax, [rip + .Llit_25]
  jmp .L131
  .L130:
  cmp rbx, 19
  jne .L132
  .L130x:
  lea rax, [rip + .Llit_26]
  jmp .L133
  .L132:
  cmp rbx, 18
  jne .L134
  .L132x:
  lea rax, [rip + .Llit_27]
  jmp .L135
  .L134:
  cmp rbx, 17
  jne .L136
  .L134x:
  lea rax, [rip + .Llit_28]
  jmp .L137
  .L136:
  cmp rbx, 16
  jne .L138
  .L136x:
  lea rax, [rip + .Llit_29]
  jmp .L139
  .L138:
  cmp rbx, 15
  jne .L140
  .L138x:
  lea rax, [rip + .Llit_30]
  jmp .L141
  .L140:
  cmp rbx, 14
  jne .L142
  .L140x:
  lea rax, [rip + .Llit_31]
  jmp .L143
  .L142:
  cmp rbx, 13
  jne .L144
  .L142x:
  lea rax, [rip + .Llit_32]
  jmp .L145
  .L144:
  cmp rbx, 12
  jne .L146
  .L144x:
  lea rax, [rip + .Llit_33]
  jmp .L147
  .L146:
  cmp rbx, 11
  jne .L148
  .L146x:
  lea rax, [rip + .Llit_34]
  jmp .L149
  .L148:
  cmp rbx, 10
  jne .L150
  .L148x:
  lea rax, [rip + .Llit_35]
  jmp .L151
  .L150:
  cmp rbx, 9
  jne .L152
  .L150x:
  lea rax, [rip + .Llit_36]
  jmp .L153
  .L152:
  cmp rbx, 8
  jne .L154
  .L152x:
  lea rax, [rip + .Llit_37]
  jmp .L155
  .L154:
  cmp rbx, 7
  jne .L156
  .L154x:
  lea rax, [rip + .Llit_38]
  jmp .L157
  .L156:
  cmp rbx, 6
  jne .L158
  .L156x:
  lea rax, [rip + .Llit_39]
  jmp .L159
  .L158:
  cmp rbx, 3
  jne .L160
  .L158x:
  lea rax, [rip + .Llit_40]
  jmp .L161
  .L160:
  cmp rbx, 1
  jne .L162
  .L160x:
  lea rax, [rip + .Llit_41]
  jmp .L163
  .L162:
  test rbx, rbx
  jne .L164
  .L162x:
  lea rax, [rip + .Llit_42]
  jmp .L165
  .L164:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  .L93:
  .L91:
  .L89:
  .L87:
  .L85:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L166:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 40
  jne .L167
  lea rax, [rip + .Llit_44]
  jmp .L168
  .L167:
  cmp rbx, 39
  jne .L169
  .L167x:
  lea rax, [rip + .Llit_45]
  jmp .L170
  .L169:
  cmp rbx, 38
  jne .L171
  .L169x:
  lea rax, [rip + .Llit_46]
  jmp .L172
  .L171:
  cmp rbx, 37
  jne .L173
  .L171x:
  lea rax, [rip + .Llit_47]
  jmp .L174
  .L173:
  cmp rbx, 36
  jne .L175
  .L173x:
  lea rax, [rip + .Llit_48]
  jmp .L176
  .L175:
  cmp rbx, 35
  jne .L177
  .L175x:
  lea rax, [rip + .Llit_49]
  jmp .L178
  .L177:
  cmp rbx, 34
  jne .L179
  .L177x:
  lea rax, [rip + .Llit_50]
  jmp .L180
  .L179:
  cmp rbx, 33
  jne .L181
  .L179x:
  lea rax, [rip + .Llit_51]
  jmp .L182
  .L181:
  cmp rbx, 32
  jne .L183
  .L181x:
  lea rax, [rip + .Llit_52]
  jmp .L184
  .L183:
  cmp rbx, 31
  jne .L185
  .L183x:
  lea rax, [rip + .Llit_53]
  jmp .L186
  .L185:
  cmp rbx, 30
  jne .L187
  .L185x:
  lea rax, [rip + .Llit_54]
  jmp .L188
  .L187:
  cmp rbx, 29
  jne .L189
  .L187x:
  lea rax, [rip + .Llit_55]
  jmp .L190
  .L189:
  cmp rbx, 28
  jne .L191
  .L189x:
  lea rax, [rip + .Llit_56]
  jmp .L192
  .L191:
  cmp rbx, 27
  jne .L193
  .L191x:
  lea rax, [rip + .Llit_57]
  jmp .L194
  .L193:
  cmp rbx, 26
  jne .L195
  .L193x:
  lea rax, [rip + .Llit_58]
  jmp .L196
  .L195:
  cmp rbx, 25
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_59]
  jmp .L198
  .L197:
  cmp rbx, 24
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_60]
  jmp .L200
  .L199:
  cmp rbx, 23
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_61]
  jmp .L202
  .L201:
  cmp rbx, 22
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_62]
  jmp .L204
  .L203:
  cmp rbx, 21
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_63]
  jmp .L206
  .L205:
  cmp rbx, 20
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_64]
  jmp .L208
  .L207:
  cmp rbx, 19
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_65]
  jmp .L210
  .L209:
  cmp rbx, 18
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_66]
  jmp .L212
  .L211:
  cmp rbx, 17
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_67]
  jmp .L214
  .L213:
  cmp rbx, 16
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_68]
  jmp .L216
  .L215:
  cmp rbx, 15
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_69]
  jmp .L218
  .L217:
  cmp rbx, 14
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_70]
  jmp .L220
  .L219:
  cmp rbx, 13
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_71]
  jmp .L222
  .L221:
  cmp rbx, 12
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_72]
  jmp .L224
  .L223:
  cmp rbx, 11
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_73]
  jmp .L226
  .L225:
  cmp rbx, 10
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_74]
  jmp .L228
  .L227:
  cmp rbx, 9
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_75]
  jmp .L230
  .L229:
  cmp rbx, 8
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_76]
  jmp .L232
  .L231:
  cmp rbx, 7
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_77]
  jmp .L234
  .L233:
  cmp rbx, 6
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_78]
  jmp .L236
  .L235:
  cmp rbx, 5
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_79]
  jmp .L238
  .L237:
  cmp rbx, 4
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_80]
  jmp .L240
  .L239:
  cmp rbx, 3
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_81]
  jmp .L242
  .L241:
  cmp rbx, 2
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_82]
  jmp .L244
  .L243:
  cmp rbx, 1
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_83]
  jmp .L246
  .L245:
  test rbx, rbx
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_84]
  jmp .L248
  .L247:
  lea rdi, [rip + .Llit_43]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L249:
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
  mov rax, [rbp-32]
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L250
  lea rax, [rip + .Llit_86]
  jmp .L251
  .L250:
  cmp rbx, 1
  jne .L252
  .L250x:
  lea rax, [rip + .Llit_87]
  jmp .L253
  .L252:
  cmp rbx, 2
  jne .L254
  .L252x:
  lea rax, [rip + .Llit_88]
  jmp .L255
  .L254:
  cmp rbx, 3
  jne .L256
  .L254x:
  lea rax, [rip + .Llit_89]
  jmp .L257
  .L256:
  cmp rbx, 4
  jne .L258
  .L256x:
  lea rax, [rip + .Llit_90]
  jmp .L259
  .L258:
  cmp rbx, 5
  jne .L260
  .L258x:
  lea rax, [rip + .Llit_91]
  jmp .L261
  .L260:
  cmp rbx, 6
  jne .L262
  .L260x:
  lea rax, [rip + .Llit_92]
  jmp .L263
  .L262:
  cmp rbx, 7
  jne .L264
  .L262x:
  lea rax, [rip + .Llit_93]
  jmp .L265
  .L264:
  cmp rbx, 8
  jne .L266
  .L264x:
  lea rax, [rip + .Llit_94]
  jmp .L267
  .L266:
  cmp rbx, 9
  jne .L268
  .L266x:
  lea rax, [rip + .Llit_95]
  jmp .L269
  .L268:
  cmp rbx, 10
  jne .L270
  .L268x:
  lea rax, [rip + .Llit_96]
  jmp .L271
  .L270:
  cmp rbx, 11
  jne .L272
  .L270x:
  lea rax, [rip + .Llit_97]
  jmp .L273
  .L272:
  cmp rbx, 12
  jne .L274
  .L272x:
  lea rax, [rip + .Llit_98]
  jmp .L275
  .L274:
  cmp rbx, 13
  jne .L276
  .L274x:
  lea rax, [rip + .Llit_99]
  jmp .L277
  .L276:
  cmp rbx, 14
  jne .L278
  .L276x:
  lea rax, [rip + .Llit_100]
  jmp .L279
  .L278:
  cmp rbx, 15
  jne .L280
  .L278x:
  lea rax, [rip + .Llit_101]
  jmp .L281
  .L280:
  cmp rbx, 16
  jne .L282
  .L280x:
  lea rax, [rip + .Llit_102]
  jmp .L283
  .L282:
  cmp rbx, 17
  jne .L284
  .L282x:
  lea rax, [rip + .Llit_103]
  jmp .L285
  .L284:
  cmp rbx, 18
  jne .L286
  .L284x:
  lea rax, [rip + .Llit_104]
  jmp .L287
  .L286:
  cmp rbx, 19
  jne .L288
  .L286x:
  lea rax, [rip + .Llit_105]
  jmp .L289
  .L288:
  cmp rbx, 20
  jne .L290
  .L288x:
  lea rax, [rip + .Llit_106]
  jmp .L291
  .L290:
  cmp rbx, 21
  jne .L292
  .L290x:
  lea rax, [rip + .Llit_107]
  jmp .L293
  .L292:
  cmp rbx, 22
  jne .L294
  .L292x:
  lea rax, [rip + .Llit_108]
  jmp .L295
  .L294:
  cmp rbx, 23
  jne .L296
  .L294x:
  lea rax, [rip + .Llit_109]
  jmp .L297
  .L296:
  cmp rbx, 24
  jne .L298
  .L296x:
  lea rax, [rip + .Llit_110]
  jmp .L299
  .L298:
  cmp rbx, 25
  jne .L300
  .L298x:
  lea rax, [rip + .Llit_111]
  jmp .L301
  .L300:
  cmp rbx, 26
  jne .L302
  .L300x:
  lea rax, [rip + .Llit_112]
  jmp .L303
  .L302:
  cmp rbx, 27
  jne .L304
  .L302x:
  lea rax, [rip + .Llit_113]
  jmp .L305
  .L304:
  cmp rbx, 28
  jne .L306
  .L304x:
  lea rax, [rip + .Llit_114]
  jmp .L307
  .L306:
  cmp rbx, 29
  jne .L308
  .L306x:
  lea rax, [rip + .Llit_115]
  jmp .L309
  .L308:
  cmp rbx, 30
  jne .L310
  .L308x:
  lea rax, [rip + .Llit_116]
  jmp .L311
  .L310:
  cmp rbx, 31
  jne .L312
  .L310x:
  lea rax, [rip + .Llit_117]
  jmp .L313
  .L312:
  cmp rbx, 32
  jne .L314
  .L312x:
  lea rax, [rip + .Llit_118]
  jmp .L315
  .L314:
  cmp rbx, 33
  jne .L316
  .L314x:
  lea rax, [rip + .Llit_119]
  jmp .L317
  .L316:
  cmp rbx, 34
  jne .L318
  .L316x:
  lea rax, [rip + .Llit_120]
  jmp .L319
  .L318:
  cmp rbx, 35
  jne .L320
  .L318x:
  lea rax, [rip + .Llit_121]
  jmp .L321
  .L320:
  cmp rbx, 36
  jne .L322
  .L320x:
  lea rax, [rip + .Llit_122]
  jmp .L323
  .L322:
  cmp rbx, 37
  jne .L324
  .L322x:
  lea rax, [rip + .Llit_123]
  jmp .L325
  .L324:
  cmp rbx, 38
  jne .L326
  .L324x:
  lea rax, [rip + .Llit_124]
  jmp .L327
  .L326:
  cmp rbx, 39
  jne .L328
  .L326x:
  lea rax, [rip + .Llit_125]
  jmp .L329
  .L328:
  cmp rbx, 40
  jne .L330
  .L328x:
  lea rax, [rip + .Llit_126]
  jmp .L331
  .L330:
  lea rdi, [rip + .Llit_85]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-80]
  call rt_trap_case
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
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnErr:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L332:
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
  lea rax, [rip + .Llit_127]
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
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L333:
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
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L334:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-48], rdx
  lea rax, [rip + .Llit_127]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-80]
  mov qword ptr [rdx], rax
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_array_empty
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnMsg
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAt1:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L335:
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
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L336:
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
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  mov qword ptr [rbp-48], r8
  .L337:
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
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L338:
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
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L339:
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
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L340:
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
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9339]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam341
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam341:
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
  jne .L342
  lea rax, [rip + .Llit_86]
  jmp .L343
  .L342:
  cmp rbx, 1
  jne .L344
  lea rax, [rip + .Llit_87]
  jmp .L345
  .L344:
  cmp rbx, 2
  jne .L346
  lea rax, [rip + .Llit_88]
  jmp .L347
  .L346:
  cmp rbx, 3
  jne .L348
  lea rax, [rip + .Llit_89]
  jmp .L349
  .L348:
  cmp rbx, 4
  jne .L350
  lea rax, [rip + .Llit_90]
  jmp .L351
  .L350:
  cmp rbx, 5
  jne .L352
  lea rax, [rip + .Llit_91]
  jmp .L353
  .L352:
  cmp rbx, 6
  jne .L354
  lea rax, [rip + .Llit_92]
  jmp .L355
  .L354:
  cmp rbx, 7
  jne .L356
  lea rax, [rip + .Llit_93]
  jmp .L357
  .L356:
  cmp rbx, 8
  jne .L358
  lea rax, [rip + .Llit_94]
  jmp .L359
  .L358:
  cmp rbx, 9
  jne .L360
  lea rax, [rip + .Llit_95]
  jmp .L361
  .L360:
  cmp rbx, 10
  jne .L362
  lea rax, [rip + .Llit_96]
  jmp .L363
  .L362:
  cmp rbx, 11
  jne .L364
  lea rax, [rip + .Llit_97]
  jmp .L365
  .L364:
  cmp rbx, 12
  jne .L366
  lea rax, [rip + .Llit_98]
  jmp .L367
  .L366:
  cmp rbx, 13
  jne .L368
  lea rax, [rip + .Llit_99]
  jmp .L369
  .L368:
  cmp rbx, 14
  jne .L370
  lea rax, [rip + .Llit_100]
  jmp .L371
  .L370:
  cmp rbx, 15
  jne .L372
  lea rax, [rip + .Llit_101]
  jmp .L373
  .L372:
  cmp rbx, 16
  jne .L374
  lea rax, [rip + .Llit_102]
  jmp .L375
  .L374:
  cmp rbx, 17
  jne .L376
  lea rax, [rip + .Llit_103]
  jmp .L377
  .L376:
  cmp rbx, 18
  jne .L378
  lea rax, [rip + .Llit_104]
  jmp .L379
  .L378:
  cmp rbx, 19
  jne .L380
  lea rax, [rip + .Llit_105]
  jmp .L381
  .L380:
  cmp rbx, 20
  jne .L382
  lea rax, [rip + .Llit_106]
  jmp .L383
  .L382:
  cmp rbx, 21
  jne .L384
  lea rax, [rip + .Llit_107]
  jmp .L385
  .L384:
  cmp rbx, 22
  jne .L386
  lea rax, [rip + .Llit_108]
  jmp .L387
  .L386:
  cmp rbx, 23
  jne .L388
  lea rax, [rip + .Llit_109]
  jmp .L389
  .L388:
  cmp rbx, 24
  jne .L390
  lea rax, [rip + .Llit_110]
  jmp .L391
  .L390:
  cmp rbx, 25
  jne .L392
  lea rax, [rip + .Llit_111]
  jmp .L393
  .L392:
  cmp rbx, 26
  jne .L394
  lea rax, [rip + .Llit_112]
  jmp .L395
  .L394:
  cmp rbx, 27
  jne .L396
  lea rax, [rip + .Llit_113]
  jmp .L397
  .L396:
  cmp rbx, 28
  jne .L398
  lea rax, [rip + .Llit_114]
  jmp .L399
  .L398:
  cmp rbx, 29
  jne .L400
  lea rax, [rip + .Llit_115]
  jmp .L401
  .L400:
  cmp rbx, 30
  jne .L402
  lea rax, [rip + .Llit_116]
  jmp .L403
  .L402:
  cmp rbx, 31
  jne .L404
  lea rax, [rip + .Llit_117]
  jmp .L405
  .L404:
  cmp rbx, 32
  jne .L406
  lea rax, [rip + .Llit_118]
  jmp .L407
  .L406:
  cmp rbx, 33
  jne .L408
  lea rax, [rip + .Llit_119]
  jmp .L409
  .L408:
  cmp rbx, 34
  jne .L410
  lea rax, [rip + .Llit_120]
  jmp .L411
  .L410:
  cmp rbx, 35
  jne .L412
  lea rax, [rip + .Llit_121]
  jmp .L413
  .L412:
  cmp rbx, 36
  jne .L414
  lea rax, [rip + .Llit_122]
  jmp .L415
  .L414:
  cmp rbx, 37
  jne .L416
  lea rax, [rip + .Llit_123]
  jmp .L417
  .L416:
  cmp rbx, 38
  jne .L418
  lea rax, [rip + .Llit_124]
  jmp .L419
  .L418:
  cmp rbx, 39
  jne .L420
  lea rax, [rip + .Llit_125]
  jmp .L421
  .L420:
  cmp rbx, 40
  jne .L422
  lea rax, [rip + .Llit_126]
  jmp .L423
  .L422:
  lea rdi, [rip + .Llit_128]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L423:
  .L421:
  .L419:
  .L417:
  .L415:
  .L413:
  .L411:
  .L409:
  .L407:
  .L405:
  .L403:
  .L401:
  .L399:
  .L397:
  .L395:
  .L393:
  .L391:
  .L389:
  .L387:
  .L385:
  .L383:
  .L381:
  .L379:
  .L377:
  .L375:
  .L373:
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
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnTemplate
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnDesc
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_rnAll_lam341_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Resolve_x46_allRnCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
