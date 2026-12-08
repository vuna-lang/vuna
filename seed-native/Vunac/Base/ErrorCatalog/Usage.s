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
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText:
  push rbp
  mov rbp, rsp
  sub rsp, 64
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
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L3
  mov rsi, [rbp-56]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L3:
  sub rsp, 8
  mov rax, [rbp-56]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L4:
  jmp .L2
  .L1:
  call rt_trap_impossible
  .L2:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L5:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L6
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L7
  .L6:
  cmp rbx, 6
  jne .L8
  .L6x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L9
  .L8:
  cmp rbx, 5
  jne .L10
  .L8x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L11
  .L10:
  cmp rbx, 4
  jne .L12
  .L10x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L13
  .L12:
  cmp rbx, 3
  jne .L14
  .L12x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L15
  .L14:
  cmp rbx, 2
  jne .L16
  .L14x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L17
  .L16:
  cmp rbx, 1
  jne .L18
  .L16x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L19
  .L18:
  test rbx, rbx
  jne .L20
  .L18x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L21
  .L20:
  call rt_trap_impossible
  .L21:
  .L19:
  .L17:
  .L15:
  .L13:
  .L11:
  .L9:
  .L7:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 192
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L22:
  mov rax, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L23
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 7
  jne .L25
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L26
  .L25:
  cmp rbx, 6
  jne .L27
  .L25x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L28
  .L27:
  cmp rbx, 5
  jne .L29
  .L27x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L30
  .L29:
  cmp rbx, 4
  jne .L31
  .L29x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L32
  .L31:
  cmp rbx, 3
  jne .L33
  .L31x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L34
  .L33:
  cmp rbx, 2
  jne .L35
  .L33x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L36
  .L35:
  cmp rbx, 1
  jne .L37
  .L35x:
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L38
  .L37:
  test rbx, rbx
  jne .L39
  .L37x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L40
  .L39:
  call rt_trap_impossible
  .L40:
  .L38:
  .L36:
  .L34:
  .L32:
  .L30:
  .L28:
  .L26:
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-48]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L41
  mov rsi, [rbp-192]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp r11
  .L41:
  sub rsp, 8
  mov rax, [rbp-192]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L42:
  jmp .L24
  .L23:
  call rt_trap_impossible
  .L24:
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
  .L43:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 7
  jne .L44
  lea rax, [rip + .Llit_0]
  jmp .L45
  .L44:
  cmp rbx, 6
  jne .L46
  .L44x:
  lea rax, [rip + .Llit_1]
  jmp .L47
  .L46:
  cmp rbx, 5
  jne .L48
  .L46x:
  lea rax, [rip + .Llit_2]
  jmp .L49
  .L48:
  cmp rbx, 4
  jne .L50
  .L48x:
  lea rax, [rip + .Llit_3]
  jmp .L51
  .L50:
  cmp rbx, 3
  jne .L52
  .L50x:
  lea rax, [rip + .Llit_4]
  jmp .L53
  .L52:
  cmp rbx, 2
  jne .L54
  .L52x:
  lea rax, [rip + .Llit_5]
  jmp .L55
  .L54:
  cmp rbx, 1
  jne .L56
  .L54x:
  lea rax, [rip + .Llit_6]
  jmp .L57
  .L56:
  test rbx, rbx
  jne .L58
  .L56x:
  lea rax, [rip + .Llit_7]
  jmp .L59
  .L58:
  call rt_trap_impossible
  .L59:
  .L57:
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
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
  .L60:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 7
  jne .L61
  lea rax, [rip + .Llit_8]
  jmp .L62
  .L61:
  cmp rbx, 6
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_9]
  jmp .L64
  .L63:
  cmp rbx, 5
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_10]
  jmp .L66
  .L65:
  cmp rbx, 4
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_11]
  jmp .L68
  .L67:
  cmp rbx, 3
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_12]
  jmp .L70
  .L69:
  cmp rbx, 2
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_13]
  jmp .L72
  .L71:
  cmp rbx, 1
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_14]
  jmp .L74
  .L73:
  test rbx, rbx
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_15]
  jmp .L76
  .L75:
  call rt_trap_impossible
  .L76:
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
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
  .L77:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 7
  jne .L78
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L79
  .L78:
  cmp r12, 6
  jne .L80
  .L78x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L81
  .L80:
  cmp r12, 5
  jne .L82
  .L80x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L83
  .L82:
  cmp r12, 4
  jne .L84
  .L82x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L85
  .L84:
  cmp r12, 3
  jne .L86
  .L84x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L87
  .L86:
  cmp r12, 2
  jne .L88
  .L86x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L89
  .L88:
  cmp r12, 1
  jne .L90
  .L88x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L91
  .L90:
  test r12, r12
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
  jne .L94
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-248]
  mov rax, [rax+8]
  cmp rax, 1
  jne .L96
  mov rsi, [rbp-256]
  mov rdi, [rbp-248]
  mov r11, [rdi]
  call r11
  jmp .L97
  .L96:
  sub rsp, 8
  mov rax, [rbp-256]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-248]
  call rt_apply
  add rsp, 16
  .L97:
  jmp .L95
  .L94:
  call rt_trap_impossible
  .L95:
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-168]
  mov rbx, [rdx]
  cmp rbx, 7
  jne .L98
  lea rax, [rip + .Llit_0]
  jmp .L99
  .L98:
  cmp rbx, 6
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_1]
  jmp .L101
  .L100:
  cmp rbx, 5
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_2]
  jmp .L103
  .L102:
  cmp rbx, 4
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_3]
  jmp .L105
  .L104:
  cmp rbx, 3
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_4]
  jmp .L107
  .L106:
  cmp rbx, 2
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_5]
  jmp .L109
  .L108:
  cmp rbx, 1
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_6]
  jmp .L111
  .L110:
  test rbx, rbx
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_7]
  jmp .L113
  .L112:
  call rt_trap_impossible
  .L113:
  .L111:
  .L109:
  .L107:
  .L105:
  .L103:
  .L101:
  .L99:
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
  .L114:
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
  .L115:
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
  jne .L116
  mov rsi, [rbp-128]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L116:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L117:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn:
  push rbp
  mov rbp, rsp
  sub rsp, 240
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L118:
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-40], rdx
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
  mov rax, [rip + rt_caf_Show_3e145ddacaf73fcb_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Core_x46_show
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-136]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeOf
  mov qword ptr [rbp-168], rax
  mov rdi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnTemplate
  mov qword ptr [rbp-176], rax
  call rt_array_empty
  mov qword ptr [rbp-184], rax
  mov rax, 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-184]
  mov rsi, [rbp-192]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-208], rax
  mov rax, 0
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-216]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-128]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vunac_x36_46_x36_Base_x36_46_x36_ErrorCatalog_x36_46_x36_Usage_x36_46_x36_WarnCode]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Class_x46_Enumerate_x46_allValues
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam119
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam119:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rsi
  mov rdi, rsi
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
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
  lea rax, [rip + vuna_static_vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll_lam119_1]
  mov qword ptr [rbp-16], rax
  mov rax, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map
.section .note.GNU-stack,"",@progbits
