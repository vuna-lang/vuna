.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 86
  .ascii "target <0> does not fully implement effect <1>: unsupported operations trap at runtime"
.Llit_1:
  .quad 34
  .ascii "binder <0> shadows an outer binder"
.Llit_2:
  .quad 37
  .ascii "module <0> is imported but never used"
.Llit_3:
  .quad 28
  .ascii "definition <0> is never used"
.Llit_4:
  .quad 24
  .ascii "binder <0> is never used"
.Llit_5:
  .quad 69
  .ascii "redundant literal branch: <0> is already covered by an earlier branch"
.Llit_6:
  .quad 73
  .ascii "redundant constructor branch: <0> is already covered by an earlier branch"
.Llit_7:
  .quad 43
  .ascii "unreachable branch: a catch-all precedes it"
.Llit_8:
  .quad 45
  .ascii "\347\233\256\346\240\207\344\270\215\345\256\236\347\216\260\345\205\245\345\217\243\350\241\214\345\243\260\346\230\216\347\232\204\345\206\205\345\273\272\346\225\210\345\272\224"
.Llit_9:
  .quad 25
  .ascii "\351\201\256\350\224\275\345\244\226\345\261\202\345\220\214\345\220\215 binder"
.Llit_10:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\257\274\345\205\245"
.Llit_11:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\256\232\344\271\211"
.Llit_12:
  .quad 19
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204 binder"
.Llit_13:
  .quad 21
  .ascii "\345\206\227\344\275\231\345\255\227\351\235\242\351\207\217\345\210\206\346\224\257"
.Llit_14:
  .quad 21
  .ascii "\345\206\227\344\275\231\346\236\204\351\200\240\345\255\220\345\210\206\346\224\257"
.Llit_15:
  .quad 36
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\344\271\213\345\220\216\347\232\204\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276"
.Llit_16:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L3
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L4
  .L3:
  cmp rbx, 6
  jne .L5
  .L3x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L6
  .L5:
  cmp rbx, 5
  jne .L7
  .L5x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L8
  .L7:
  cmp rbx, 4
  jne .L9
  .L7x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L10
  .L9:
  cmp rbx, 3
  jne .L11
  .L9x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L12
  .L11:
  cmp rbx, 2
  jne .L13
  .L11x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L14
  .L13:
  cmp rbx, 1
  jne .L15
  .L13x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L16
  .L15:
  test rbx, rbx
  jne .L17
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L18
  .L17:
  call rt_trap_impossible
  .L18:
  .L16:
  .L14:
  .L12:
  .L10:
  .L8:
  .L6:
  .L4:
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L19
  mov rsi, [rbp-192]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L19:
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L20:
  jmp .L2
  .L1:
  call rt_trap_impossible
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L21:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 7
  jne .L22
  lea rax, [rip + .Llit_0]
  jmp .L23
  .L22:
  cmp rbx, 6
  jne .L24
  .L22x:
  lea rax, [rip + .Llit_1]
  jmp .L25
  .L24:
  cmp rbx, 5
  jne .L26
  .L24x:
  lea rax, [rip + .Llit_2]
  jmp .L27
  .L26:
  cmp rbx, 4
  jne .L28
  .L26x:
  lea rax, [rip + .Llit_3]
  jmp .L29
  .L28:
  cmp rbx, 3
  jne .L30
  .L28x:
  lea rax, [rip + .Llit_4]
  jmp .L31
  .L30:
  cmp rbx, 2
  jne .L32
  .L30x:
  lea rax, [rip + .Llit_5]
  jmp .L33
  .L32:
  cmp rbx, 1
  jne .L34
  .L32x:
  lea rax, [rip + .Llit_6]
  jmp .L35
  .L34:
  test rbx, rbx
  jne .L36
  .L34x:
  lea rax, [rip + .Llit_7]
  jmp .L37
  .L36:
  call rt_trap_impossible
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
  .L27:
  .L25:
  .L23:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDesc
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDesc:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L38:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 7
  jne .L39
  lea rax, [rip + .Llit_8]
  jmp .L40
  .L39:
  cmp rbx, 6
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_9]
  jmp .L42
  .L41:
  cmp rbx, 5
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_10]
  jmp .L44
  .L43:
  cmp rbx, 4
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_11]
  jmp .L46
  .L45:
  cmp rbx, 3
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_12]
  jmp .L48
  .L47:
  cmp rbx, 2
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_13]
  jmp .L50
  .L49:
  cmp rbx, 1
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_14]
  jmp .L52
  .L51:
  test rbx, rbx
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_15]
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L55:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 7
  jne .L56
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L57
  .L56:
  cmp r12, 6
  jne .L58
  .L56x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L59
  .L58:
  cmp r12, 5
  jne .L60
  .L58x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L61
  .L60:
  cmp r12, 4
  jne .L62
  .L60x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L63
  .L62:
  cmp r12, 3
  jne .L64
  .L62x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L65
  .L64:
  cmp r12, 2
  jne .L66
  .L64x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L67
  .L66:
  cmp r12, 1
  jne .L68
  .L66x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L69
  .L68:
  test r12, r12
  jne .L70
  .L68x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L71
  .L70:
  call rt_trap_impossible
  .L71:
  .L69:
  .L67:
  .L65:
  .L63:
  .L61:
  .L59:
  .L57:
  mov qword ptr [rbp-168], rax
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-184], rdx
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-200], rdx
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-216], rdx
  mov rax, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 0
  jne .L72
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-248]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L74
  mov rsi, [rbp-256]
  mov rdi, [rbp-248]
  mov r11, [rdi]
  call r11
  jmp .L75
  .L74:
  sub rsp, 8
  mov rax, [rbp-256]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-248]
  call rt_apply
  add rsp, 16
  .L75:
  jmp .L73
  .L72:
  call rt_trap_impossible
  .L73:
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-168]
  mov rbx, [rdx]
  cmp rbx, 7
  jne .L76
  lea rax, [rip + .Llit_0]
  jmp .L77
  .L76:
  cmp rbx, 6
  jne .L78
  .L76x:
  lea rax, [rip + .Llit_1]
  jmp .L79
  .L78:
  cmp rbx, 5
  jne .L80
  .L78x:
  lea rax, [rip + .Llit_2]
  jmp .L81
  .L80:
  cmp rbx, 4
  jne .L82
  .L80x:
  lea rax, [rip + .Llit_3]
  jmp .L83
  .L82:
  cmp rbx, 3
  jne .L84
  .L82x:
  lea rax, [rip + .Llit_4]
  jmp .L85
  .L84:
  cmp rbx, 2
  jne .L86
  .L84x:
  lea rax, [rip + .Llit_5]
  jmp .L87
  .L86:
  cmp rbx, 1
  jne .L88
  .L86x:
  lea rax, [rip + .Llit_6]
  jmp .L89
  .L88:
  test rbx, rbx
  jne .L90
  .L88x:
  lea rax, [rip + .Llit_7]
  jmp .L91
  .L90:
  call rt_trap_impossible
  .L91:
  .L89:
  .L87:
  .L85:
  .L83:
  .L81:
  .L79:
  .L77:
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-200]
  mov rdx, [rbp-216]
  mov rcx, [rbp-264]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAt
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAt:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L92:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + .Llit_16]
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAtMod
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDiagAtMod:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L93:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + .Llit_16]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  mov rdi, [rbp-32]
  mov rsi, [rbp-40]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_Diagnostic_x46_withLabel
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L94
  mov rsi, [rbp-128]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L94:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L95:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L96
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L97
  .L96:
  call rt_trap_impossible
  .L97:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam98
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam98:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov rsi, [rbp-16]
  call vuna_Core_x46_show
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-16]
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnDesc
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-24]
  mov rdx, [rbp-48]
  mov qword ptr [rdx], rax
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam98_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
