.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 41
  .ascii "Vunac.Base.ErrorCatalog.Codegen.cgCodeOf\000"
.Llit_1:
  .quad 43
  .ascii "Vunac.Base.ErrorCatalog.Codegen.cgTemplate\000"
.Llit_2:
  .quad 56
  .ascii "runtime symbol <1> is not supported by this target (<0>)"
.Llit_3:
  .quad 3
  .ascii "<0>"
.Llit_4:
  .quad 40
  .ascii "unsolved metavariable in runtime code<0>"
.Llit_5:
  .quad 38
  .ascii "type-level name <0> is used at runtime"
.Llit_6:
  .quad 41
  .ascii "type-level binding <0> is used at runtime"
.Llit_7:
  .quad 93
  .ascii "top-level value definition <0> cannot be recursive, so make it a function or remove the cycle"
.Llit_8:
  .quad 118
  .ascii "builtin <0> requires the canonical Base.Data.List.List declaration from vuna-base (no base dependency in this package)"
.Llit_9:
  .quad 66
  .ascii "axiom <0> cannot be used at runtime (it has no runtime definition)"
.Llit_10:
  .quad 25
  .ascii "a type is used at runtime"
.Llit_11:
  .quad 18
  .ascii "no main definition"
.Llit_12:
  .quad 46
  .ascii "main does not reduce to a value (stuck at <0>)"
.Llit_13:
  .quad 87
  .ascii "interp cannot execute effects (main : Eff [] a), so compile and run the program instead"
.Llit_14:
  .quad 44
  .ascii "dependency cycle between runtime definitions"
.Llit_15:
  .quad 39
  .ascii "Vunac.Base.ErrorCatalog.Codegen.cgDesc\000"
.Llit_16:
  .quad 39
  .ascii "\350\277\220\350\241\214\346\227\266\347\254\246\345\217\267\345\234\250\350\257\245\347\233\256\346\240\207\344\270\212\344\270\215\345\217\257\347\224\250"
.Llit_17:
  .quad 63
  .ascii "\345\220\216\347\253\257\346\213\222\347\273\235\347\224\237\346\210\220\350\257\245\347\250\213\345\272\217\357\274\210\347\233\256\346\240\207\350\203\275\345\212\233\346\210\226\345\220\216\347\253\257\344\270\215\345\217\230\345\274\217\357\274\211"
.Llit_18:
  .quad 39
  .ascii "\350\277\220\350\241\214\346\227\266\344\273\243\347\240\201\344\270\255\345\255\230\345\234\250\346\234\252\350\247\243\345\205\203\345\217\230\351\207\217"
.Llit_19:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\272\247\345\220\215\345\255\227\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_20:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\272\247\347\273\221\345\256\232\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_21:
  .quad 48
  .ascii "\351\200\222\345\275\222\347\273\204\344\270\255\347\232\204\351\233\266\345\217\202\345\200\274\345\256\232\344\271\211\346\227\240\346\263\225\345\256\211\345\205\250\347\224\237\346\210\220"
.Llit_22:
  .quad 20
  .ascii "main \346\234\252\345\275\222\347\272\246\344\270\272\345\200\274"
.Llit_23:
  .quad 95
  .ascii "\345\206\205\345\273\272\351\234\200\350\246\201 vuna-base \347\232\204 Base.Data.List.List \345\243\260\346\230\216\346\211\215\350\203\275\346\241\245\346\216\245\357\274\214\344\275\206\345\214\205\345\206\205\346\262\241\346\234\211 base \344\276\235\350\265\226"
.Llit_24:
  .quad 54
  .ascii "axiom \345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266\357\274\210\345\256\203\346\262\241\346\234\211\350\277\220\350\241\214\346\227\266\345\256\232\344\271\211\357\274\211"
.Llit_25:
  .quad 24
  .ascii "\347\261\273\345\236\213\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_26:
  .quad 24
  .ascii "\345\205\245\345\217\243\347\274\272\345\260\221 main \345\256\232\344\271\211"
.Llit_27:
  .quad 25
  .ascii "interp \344\270\215\350\203\275\346\211\247\350\241\214\346\225\210\345\272\224"
.Llit_28:
  .quad 30
  .ascii "\350\277\220\350\241\214\346\227\266\345\256\232\344\271\211\351\227\264\344\276\235\350\265\226\346\210\220\347\216\257"
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeText:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L0:
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Codegen_x36_46_x36_CgCode]
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_show
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 12
  jne .L2
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  jmp .L3
  .L2:
  cmp rbx, 11
  jne .L4
  .L2x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  jmp .L5
  .L4:
  cmp rbx, 10
  jne .L6
  .L4x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  jmp .L7
  .L6:
  cmp rbx, 9
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  jmp .L9
  .L8:
  cmp rbx, 8
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L11
  .L10:
  cmp rbx, 7
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L13
  .L12:
  cmp rbx, 6
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 5
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L17
  .L16:
  cmp rbx, 4
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L19
  .L18:
  cmp rbx, 3
  jne .L20
  .L18x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L21
  .L20:
  cmp rbx, 2
  jne .L22
  .L20x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L23
  .L22:
  cmp rbx, 1
  jne .L24
  .L22x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L25
  .L24:
  test rbx, rbx
  jne .L26
  .L24x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L27
  .L26:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L28:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 12
  jne .L29
  lea rax, [rip + .Llit_2]
  jmp .L30
  .L29:
  cmp rbx, 11
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_3]
  jmp .L32
  .L31:
  cmp rbx, 10
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_4]
  jmp .L34
  .L33:
  cmp rbx, 9
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_5]
  jmp .L36
  .L35:
  cmp rbx, 8
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_6]
  jmp .L38
  .L37:
  cmp rbx, 7
  jne .L39
  .L37x:
  lea rax, [rip + .Llit_7]
  jmp .L40
  .L39:
  cmp rbx, 5
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_8]
  jmp .L42
  .L41:
  cmp rbx, 4
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_9]
  jmp .L44
  .L43:
  cmp rbx, 3
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_10]
  jmp .L46
  .L45:
  cmp rbx, 2
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_11]
  jmp .L48
  .L47:
  cmp rbx, 6
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_12]
  jmp .L50
  .L49:
  cmp rbx, 1
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_13]
  jmp .L52
  .L51:
  test rbx, rbx
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_14]
  jmp .L54
  .L53:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 12
  jne .L56
  lea rax, [rip + .Llit_16]
  jmp .L57
  .L56:
  cmp rbx, 11
  jne .L58
  .L56x:
  lea rax, [rip + .Llit_17]
  jmp .L59
  .L58:
  cmp rbx, 10
  jne .L60
  .L58x:
  lea rax, [rip + .Llit_18]
  jmp .L61
  .L60:
  cmp rbx, 9
  jne .L62
  .L60x:
  lea rax, [rip + .Llit_19]
  jmp .L63
  .L62:
  cmp rbx, 8
  jne .L64
  .L62x:
  lea rax, [rip + .Llit_20]
  jmp .L65
  .L64:
  cmp rbx, 7
  jne .L66
  .L64x:
  lea rax, [rip + .Llit_21]
  jmp .L67
  .L66:
  cmp rbx, 6
  jne .L68
  .L66x:
  lea rax, [rip + .Llit_22]
  jmp .L69
  .L68:
  cmp rbx, 5
  jne .L70
  .L68x:
  lea rax, [rip + .Llit_23]
  jmp .L71
  .L70:
  cmp rbx, 4
  jne .L72
  .L70x:
  lea rax, [rip + .Llit_24]
  jmp .L73
  .L72:
  cmp rbx, 3
  jne .L74
  .L72x:
  lea rax, [rip + .Llit_25]
  jmp .L75
  .L74:
  cmp rbx, 2
  jne .L76
  .L74x:
  lea rax, [rip + .Llit_26]
  jmp .L77
  .L76:
  cmp rbx, 1
  jne .L78
  .L76x:
  lea rax, [rip + .Llit_27]
  jmp .L79
  .L78:
  test rbx, rbx
  jne .L80
  .L78x:
  lea rax, [rip + .Llit_28]
  jmp .L81
  .L80:
  lea rdi, [rip + .Llit_15]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Codegen_x36_46_x36_CgCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam82
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam82:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeText
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgDesc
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgAll_lam82_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_allCgCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L83:
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeOf
  mov qword ptr [rbp-32], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov qword ptr [rbp-56], rdx
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-72], rdx
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgCodeText
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgTemplate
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_mkDiag
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L84:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr0:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L85:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_array_empty
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr1:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L86:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr2
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr2:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L87:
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
  jmp vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErr
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErrDefAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgErrDefAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L88:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Codegen_x46_cgMsg
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withContext
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
