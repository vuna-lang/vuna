.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 56
  .ascii "runtime symbol <1> is not supported by this target (<0>)"
.Llit_1:
  .quad 40
  .ascii "unsolved metavariable in runtime code<0>"
.Llit_2:
  .quad 38
  .ascii "type-level name <0> is used at runtime"
.Llit_3:
  .quad 41
  .ascii "type-level binding <0> is used at runtime"
.Llit_4:
  .quad 93
  .ascii "top-level value definition <0> cannot be recursive, so make it a function or remove the cycle"
.Llit_5:
  .quad 118
  .ascii "builtin <0> requires the canonical Base.Data.List.List declaration from vuna-base (no base dependency in this package)"
.Llit_6:
  .quad 66
  .ascii "axiom <0> cannot be used at runtime (it has no runtime definition)"
.Llit_7:
  .quad 25
  .ascii "a type is used at runtime"
.Llit_8:
  .quad 18
  .ascii "no main definition"
.Llit_9:
  .quad 46
  .ascii "main does not reduce to a value (stuck at <0>)"
.Llit_10:
  .quad 87
  .ascii "interp cannot execute effects (main : Eff [] a), so compile and run the program instead"
.Llit_11:
  .quad 44
  .ascii "dependency cycle between runtime definitions"
.Llit_12:
  .quad 39
  .ascii "\350\277\220\350\241\214\346\227\266\347\254\246\345\217\267\345\234\250\350\257\245\347\233\256\346\240\207\344\270\212\344\270\215\345\217\257\347\224\250"
.Llit_13:
  .quad 39
  .ascii "\350\277\220\350\241\214\346\227\266\344\273\243\347\240\201\344\270\255\345\255\230\345\234\250\346\234\252\350\247\243\345\205\203\345\217\230\351\207\217"
.Llit_14:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\272\247\345\220\215\345\255\227\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_15:
  .quad 33
  .ascii "\347\261\273\345\236\213\347\272\247\347\273\221\345\256\232\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_16:
  .quad 48
  .ascii "\351\200\222\345\275\222\347\273\204\344\270\255\347\232\204\351\233\266\345\217\202\345\200\274\345\256\232\344\271\211\346\227\240\346\263\225\345\256\211\345\205\250\347\224\237\346\210\220"
.Llit_17:
  .quad 20
  .ascii "main \346\234\252\345\275\222\347\272\246\344\270\272\345\200\274"
.Llit_18:
  .quad 95
  .ascii "\345\206\205\345\273\272\351\234\200\350\246\201 vuna-base \347\232\204 Base.Data.List.List \345\243\260\346\230\216\346\211\215\350\203\275\346\241\245\346\216\245\357\274\214\344\275\206\345\214\205\345\206\205\346\262\241\346\234\211 base \344\276\235\350\265\226"
.Llit_19:
  .quad 54
  .ascii "axiom \345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266\357\274\210\345\256\203\346\262\241\346\234\211\350\277\220\350\241\214\346\227\266\345\256\232\344\271\211\357\274\211"
.Llit_20:
  .quad 24
  .ascii "\347\261\273\345\236\213\345\207\272\347\216\260\345\234\250\350\277\220\350\241\214\346\227\266"
.Llit_21:
  .quad 24
  .ascii "\345\205\245\345\217\243\347\274\272\345\260\221 main \345\256\232\344\271\211"
.Llit_22:
  .quad 25
  .ascii "interp \344\270\215\350\203\275\346\211\247\350\241\214\346\225\210\345\272\224"
.Llit_23:
  .quad 30
  .ascii "\350\277\220\350\241\214\346\227\266\345\256\232\344\271\211\351\227\264\344\276\235\350\265\226\346\210\220\347\216\257"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_allCgCodes
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_allCgCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Cg_x36_46_x36_CgCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L0
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L1
  .L0:
  call rt_trap_impossible
  .L1:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgAll_lam2
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgAll_lam2:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-16], rsi
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Cg_x36_46_x36_CgCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L3
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L5
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  call r11
  jmp .L6
  .L5:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L6:
  jmp .L4
  .L3:
  call rt_trap_impossible
  .L4:
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 11
  jne .L7
  lea rax, [rip + .Llit_0]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-80], 10
  jne .L9
  lea rax, [rip + .Llit_1]
  jmp .L10
  .L9:
  cmp qword ptr [rbp-80], 9
  jne .L11
  lea rax, [rip + .Llit_2]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-80], 8
  jne .L13
  lea rax, [rip + .Llit_3]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-80], 7
  jne .L15
  lea rax, [rip + .Llit_4]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-80], 5
  jne .L17
  lea rax, [rip + .Llit_5]
  jmp .L18
  .L17:
  cmp qword ptr [rbp-80], 4
  jne .L19
  lea rax, [rip + .Llit_6]
  jmp .L20
  .L19:
  cmp qword ptr [rbp-80], 3
  jne .L21
  lea rax, [rip + .Llit_7]
  jmp .L22
  .L21:
  cmp qword ptr [rbp-80], 2
  jne .L23
  lea rax, [rip + .Llit_8]
  jmp .L24
  .L23:
  cmp qword ptr [rbp-80], 6
  jne .L25
  lea rax, [rip + .Llit_9]
  jmp .L26
  .L25:
  cmp qword ptr [rbp-80], 1
  jne .L27
  lea rax, [rip + .Llit_10]
  jmp .L28
  .L27:
  cmp qword ptr [rbp-80], 0
  jne .L29
  lea rax, [rip + .Llit_11]
  jmp .L30
  .L29:
  call rt_trap_impossible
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
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 11
  jne .L31
  lea rax, [rip + .Llit_12]
  jmp .L32
  .L31:
  cmp qword ptr [rbp-104], 10
  jne .L33
  lea rax, [rip + .Llit_13]
  jmp .L34
  .L33:
  cmp qword ptr [rbp-104], 9
  jne .L35
  lea rax, [rip + .Llit_14]
  jmp .L36
  .L35:
  cmp qword ptr [rbp-104], 8
  jne .L37
  lea rax, [rip + .Llit_15]
  jmp .L38
  .L37:
  cmp qword ptr [rbp-104], 7
  jne .L39
  lea rax, [rip + .Llit_16]
  jmp .L40
  .L39:
  cmp qword ptr [rbp-104], 6
  jne .L41
  lea rax, [rip + .Llit_17]
  jmp .L42
  .L41:
  cmp qword ptr [rbp-104], 5
  jne .L43
  lea rax, [rip + .Llit_18]
  jmp .L44
  .L43:
  cmp qword ptr [rbp-104], 4
  jne .L45
  lea rax, [rip + .Llit_19]
  jmp .L46
  .L45:
  cmp qword ptr [rbp-104], 3
  jne .L47
  lea rax, [rip + .Llit_20]
  jmp .L48
  .L47:
  cmp qword ptr [rbp-104], 2
  jne .L49
  lea rax, [rip + .Llit_21]
  jmp .L50
  .L49:
  cmp qword ptr [rbp-104], 1
  jne .L51
  lea rax, [rip + .Llit_22]
  jmp .L52
  .L51:
  cmp qword ptr [rbp-104], 0
  jne .L53
  lea rax, [rip + .Llit_23]
  jmp .L54
  .L53:
  call rt_trap_impossible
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
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-120]
  mov qword ptr [rdx], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgAll
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgAll_lam2_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_allCgCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgMsg
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgMsg:
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 11
  jne .L56
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 11
  mov rax, [rbp-64]
  jmp .L57
  .L56:
  cmp qword ptr [rbp-40], 10
  jne .L58
  .L56x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 10
  mov rax, [rbp-80]
  jmp .L59
  .L58:
  cmp qword ptr [rbp-40], 9
  jne .L60
  .L58x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 9
  mov rax, [rbp-96]
  jmp .L61
  .L60:
  cmp qword ptr [rbp-40], 8
  jne .L62
  .L60x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 8
  mov rax, [rbp-112]
  jmp .L63
  .L62:
  cmp qword ptr [rbp-40], 7
  jne .L64
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 7
  mov rax, [rbp-128]
  jmp .L65
  .L64:
  cmp qword ptr [rbp-40], 6
  jne .L66
  .L64x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 6
  mov rax, [rbp-144]
  jmp .L67
  .L66:
  cmp qword ptr [rbp-40], 5
  jne .L68
  .L66x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 5
  mov rax, [rbp-160]
  jmp .L69
  .L68:
  cmp qword ptr [rbp-40], 4
  jne .L70
  .L68x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-176]
  mov qword ptr [rdx], 4
  mov rax, [rbp-176]
  jmp .L71
  .L70:
  cmp qword ptr [rbp-40], 3
  jne .L72
  .L70x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-184]
  mov qword ptr [rdx], 3
  mov rax, [rbp-184]
  jmp .L73
  .L72:
  cmp qword ptr [rbp-40], 2
  jne .L74
  .L72x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, [rbp-192]
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  jmp .L75
  .L74:
  cmp qword ptr [rbp-40], 1
  jne .L76
  .L74x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-200]
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  jmp .L77
  .L76:
  cmp qword ptr [rbp-40], 0
  jne .L78
  .L76x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-208]
  mov qword ptr [rdx], 0
  mov rax, [rbp-208]
  jmp .L79
  .L78:
  call rt_trap_impossible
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
  mov qword ptr [rbp-216], rax
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, [rbp-224]
  mov qword ptr [rdx], 0
  mov rax, [rbp-224]
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, [rbp-240]
  mov qword ptr [rdx], 9
  mov rax, [rbp-240]
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, [rbp-256]
  mov qword ptr [rdx], 10
  mov rax, [rbp-256]
  mov qword ptr [rbp-264], rax
  mov rax, [rip + rt_caf_Show_5d50346ebccee41e_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_Diagnostics_x36_46_x36_Cg_x36_46_x36_CgCode]
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-280], rax
  cmp qword ptr [rbp-280], 0
  jne .L80
  mov rdx, [rbp-272]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L82
  mov rsi, [rbp-304]
  mov rdi, [rbp-296]
  mov r11, [rdi]
  call r11
  jmp .L83
  .L82:
  sub rsp, 8
  mov rax, [rbp-304]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-296]
  call rt_apply
  add rsp, 16
  .L83:
  jmp .L81
  .L80:
  call rt_trap_impossible
  .L81:
  mov qword ptr [rbp-312], rax
  mov rdx, [rbp-216]
  mov rax, [rdx]
  mov qword ptr [rbp-328], rax
  cmp qword ptr [rbp-328], 11
  jne .L84
  lea rax, [rip + .Llit_0]
  jmp .L85
  .L84:
  cmp qword ptr [rbp-328], 10
  jne .L86
  .L84x:
  lea rax, [rip + .Llit_1]
  jmp .L87
  .L86:
  cmp qword ptr [rbp-328], 9
  jne .L88
  .L86x:
  lea rax, [rip + .Llit_2]
  jmp .L89
  .L88:
  cmp qword ptr [rbp-328], 8
  jne .L90
  .L88x:
  lea rax, [rip + .Llit_3]
  jmp .L91
  .L90:
  cmp qword ptr [rbp-328], 7
  jne .L92
  .L90x:
  lea rax, [rip + .Llit_4]
  jmp .L93
  .L92:
  cmp qword ptr [rbp-328], 5
  jne .L94
  .L92x:
  lea rax, [rip + .Llit_5]
  jmp .L95
  .L94:
  cmp qword ptr [rbp-328], 4
  jne .L96
  .L94x:
  lea rax, [rip + .Llit_6]
  jmp .L97
  .L96:
  cmp qword ptr [rbp-328], 3
  jne .L98
  .L96x:
  lea rax, [rip + .Llit_7]
  jmp .L99
  .L98:
  cmp qword ptr [rbp-328], 2
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_8]
  jmp .L101
  .L100:
  cmp qword ptr [rbp-328], 6
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_9]
  jmp .L103
  .L102:
  cmp qword ptr [rbp-328], 1
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_10]
  jmp .L105
  .L104:
  cmp qword ptr [rbp-328], 0
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_11]
  jmp .L107
  .L106:
  call rt_trap_impossible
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
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-24]
  call vuna_Base_x46_Data_x46_Vec_x46_vecToList
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, [rbp-344]
  call rt_strSubstTemplate
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-232]
  mov rsi, [rbp-248]
  mov rdx, [rbp-264]
  mov rcx, [rbp-312]
  mov r8, [rbp-352]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Common_x46_mkDiag
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L108:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgMsg
  mov qword ptr [rbp-32], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-40]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr0
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr0:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L109:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, [rbp-32]
  mov qword ptr [rdx], 0
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr1
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr1:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L110:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-48]
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr2
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr2:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L111:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErr
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErrDefAt
vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgErrDefAt:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L112:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diagnostics_x46_Cg_x46_cgMsg
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, [rbp-56]
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Compiler_x46_Base_x46_Diag_x46_withContext
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
