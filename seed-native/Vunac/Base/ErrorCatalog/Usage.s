.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 22
  .ascii "UN_BranchAfterCatchAll"
.Llit_1:
  .quad 22
  .ascii "UN_RedundantCtorBranch"
.Llit_2:
  .quad 25
  .ascii "UN_RedundantLiteralBranch"
.Llit_3:
  .quad 15
  .ascii "UN_UnusedBinder"
.Llit_4:
  .quad 19
  .ascii "UN_UnusedDefinition"
.Llit_5:
  .quad 15
  .ascii "UN_UnusedImport"
.Llit_6:
  .quad 17
  .ascii "UN_ShadowedBinder"
.Llit_7:
  .quad 26
  .ascii "UN_TargetEffectUnavailable"
.Llit_8:
  .quad 20
  .ascii "UN_CatchAllHidesCtor"
.Llit_9:
  .quad 50
  .ascii "catch-all hides missing constructor(s) of <0>: <1>"
.Llit_10:
  .quad 86
  .ascii "target <0> does not fully implement effect <1>: unsupported operations trap at runtime"
.Llit_11:
  .quad 34
  .ascii "binder <0> shadows an outer binder"
.Llit_12:
  .quad 37
  .ascii "module <0> is imported but never used"
.Llit_13:
  .quad 28
  .ascii "definition <0> is never used"
.Llit_14:
  .quad 24
  .ascii "binder <0> is never used"
.Llit_15:
  .quad 69
  .ascii "redundant literal branch: <0> is already covered by an earlier branch"
.Llit_16:
  .quad 73
  .ascii "redundant constructor branch: <0> is already covered by an earlier branch"
.Llit_17:
  .quad 43
  .ascii "unreachable branch: a catch-all precedes it"
.Llit_18:
  .quad 45
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\346\216\251\347\233\226\344\272\206\346\227\217\351\207\214\346\234\252\345\206\231\347\232\204\346\236\204\351\200\240\345\255\220"
.Llit_19:
  .quad 45
  .ascii "\347\233\256\346\240\207\344\270\215\345\256\236\347\216\260\345\205\245\345\217\243\350\241\214\345\243\260\346\230\216\347\232\204\345\206\205\345\273\272\346\225\210\345\272\224"
.Llit_20:
  .quad 25
  .ascii "\351\201\256\350\224\275\345\244\226\345\261\202\345\220\214\345\220\215 binder"
.Llit_21:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\257\274\345\205\245"
.Llit_22:
  .quad 18
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204\345\256\232\344\271\211"
.Llit_23:
  .quad 19
  .ascii "\346\234\252\344\275\277\347\224\250\347\232\204 binder"
.Llit_24:
  .quad 21
  .ascii "\345\206\227\344\275\231\345\255\227\351\235\242\351\207\217\345\210\206\346\224\257"
.Llit_25:
  .quad 21
  .ascii "\345\206\227\344\275\231\346\236\204\351\200\240\345\255\220\345\210\206\346\224\257"
.Llit_26:
  .quad 36
  .ascii "\345\205\234\345\272\225\345\210\206\346\224\257\344\271\213\345\220\216\347\232\204\345\210\206\346\224\257\344\270\215\345\217\257\350\276\276"
.Llit_27:
  .quad 0
  .ascii ""
.section .text
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCodeText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  test rbx, rbx
  jne .L1
  lea rax, [rip + .Llit_0]
  jmp .L2
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  cmp rbx, 2
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  jmp .L6
  .L5:
  cmp rbx, 3
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_3]
  jmp .L8
  .L7:
  cmp rbx, 4
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_4]
  jmp .L10
  .L9:
  cmp rbx, 5
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_5]
  jmp .L12
  .L11:
  cmp rbx, 6
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_6]
  jmp .L14
  .L13:
  cmp rbx, 7
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_7]
  jmp .L16
  .L15:
  cmp rbx, 8
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_8]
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
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnCode:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 208
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L19:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 8
  jne .L20
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L21
  .L20:
  cmp r12, 7
  jne .L22
  .L20x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L23
  .L22:
  cmp r12, 6
  jne .L24
  .L22x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L25
  .L24:
  cmp r12, 5
  jne .L26
  .L24x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L27
  .L26:
  cmp r12, 4
  jne .L28
  .L26x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L29
  .L28:
  cmp r12, 3
  jne .L30
  .L28x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L31
  .L30:
  cmp r12, 2
  jne .L32
  .L30x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L33
  .L32:
  cmp r12, 1
  jne .L34
  .L32x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L35
  .L34:
  test r12, r12
  jne .L36
  .L34x:
  lea rax, [rip + rt_zero_ctor]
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
  .L21:
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L38
  lea rax, [rip + .Llit_0]
  jmp .L39
  .L38:
  cmp rbx, 1
  jne .L40
  .L38x:
  lea rax, [rip + .Llit_1]
  jmp .L41
  .L40:
  cmp rbx, 2
  jne .L42
  .L40x:
  lea rax, [rip + .Llit_2]
  jmp .L43
  .L42:
  cmp rbx, 3
  jne .L44
  .L42x:
  lea rax, [rip + .Llit_3]
  jmp .L45
  .L44:
  cmp rbx, 4
  jne .L46
  .L44x:
  lea rax, [rip + .Llit_4]
  jmp .L47
  .L46:
  cmp rbx, 5
  jne .L48
  .L46x:
  lea rax, [rip + .Llit_5]
  jmp .L49
  .L48:
  cmp rbx, 6
  jne .L50
  .L48x:
  lea rax, [rip + .Llit_6]
  jmp .L51
  .L50:
  cmp rbx, 7
  jne .L52
  .L50x:
  lea rax, [rip + .Llit_7]
  jmp .L53
  .L52:
  cmp rbx, 8
  jne .L54
  .L52x:
  lea rax, [rip + .Llit_8]
  jmp .L55
  .L54:
  call rt_trap_impossible
  .L55:
  .L53:
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  pop r12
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
  .L56:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L57
  lea rax, [rip + .Llit_9]
  jmp .L58
  .L57:
  cmp rbx, 7
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_10]
  jmp .L60
  .L59:
  cmp rbx, 6
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_11]
  jmp .L62
  .L61:
  cmp rbx, 5
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_12]
  jmp .L64
  .L63:
  cmp rbx, 4
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_13]
  jmp .L66
  .L65:
  cmp rbx, 3
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_14]
  jmp .L68
  .L67:
  cmp rbx, 2
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_15]
  jmp .L70
  .L69:
  cmp rbx, 1
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_16]
  jmp .L72
  .L71:
  test rbx, rbx
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_17]
  jmp .L74
  .L73:
  call rt_trap_impossible
  .L74:
  .L72:
  .L70:
  .L68:
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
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
  .L75:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L76
  lea rax, [rip + .Llit_18]
  jmp .L77
  .L76:
  cmp rbx, 7
  jne .L78
  .L76x:
  lea rax, [rip + .Llit_19]
  jmp .L79
  .L78:
  cmp rbx, 6
  jne .L80
  .L78x:
  lea rax, [rip + .Llit_20]
  jmp .L81
  .L80:
  cmp rbx, 5
  jne .L82
  .L80x:
  lea rax, [rip + .Llit_21]
  jmp .L83
  .L82:
  cmp rbx, 4
  jne .L84
  .L82x:
  lea rax, [rip + .Llit_22]
  jmp .L85
  .L84:
  cmp rbx, 3
  jne .L86
  .L84x:
  lea rax, [rip + .Llit_23]
  jmp .L87
  .L86:
  cmp rbx, 2
  jne .L88
  .L86x:
  lea rax, [rip + .Llit_24]
  jmp .L89
  .L88:
  cmp rbx, 1
  jne .L90
  .L88x:
  lea rax, [rip + .Llit_25]
  jmp .L91
  .L90:
  test rbx, rbx
  jne .L92
  .L90x:
  lea rax, [rip + .Llit_26]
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnMsg:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 304
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L94:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 8
  jne .L95
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L96
  .L95:
  cmp r13, 7
  jne .L97
  .L95x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L98
  .L97:
  cmp r13, 6
  jne .L99
  .L97x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L100
  .L99:
  cmp r13, 5
  jne .L101
  .L99x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L102
  .L101:
  cmp r13, 4
  jne .L103
  .L101x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L104
  .L103:
  cmp r13, 3
  jne .L105
  .L103x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L106
  .L105:
  cmp r13, 2
  jne .L107
  .L105x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L108
  .L107:
  cmp r13, 1
  jne .L109
  .L107x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L110
  .L109:
  test r13, r13
  jne .L111
  .L109x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L112
  .L111:
  call rt_trap_impossible
  .L112:
  .L110:
  .L108:
  .L106:
  .L104:
  .L102:
  .L100:
  .L98:
  .L96:
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-208], rdx
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-224], rdx
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-240], rdx
  mov rdx, [rbp-192]
  mov r12, [rdx]
  test r12, r12
  jne .L113
  lea rax, [rip + .Llit_0]
  jmp .L114
  .L113:
  cmp r12, 1
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_1]
  jmp .L116
  .L115:
  cmp r12, 2
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_2]
  jmp .L118
  .L117:
  cmp r12, 3
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_3]
  jmp .L120
  .L119:
  cmp r12, 4
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_4]
  jmp .L122
  .L121:
  cmp r12, 5
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_5]
  jmp .L124
  .L123:
  cmp r12, 6
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_6]
  jmp .L126
  .L125:
  cmp r12, 7
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_7]
  jmp .L128
  .L127:
  cmp r12, 8
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_8]
  jmp .L130
  .L129:
  call rt_trap_impossible
  .L130:
  .L128:
  .L126:
  .L124:
  .L122:
  .L120:
  .L118:
  .L116:
  .L114:
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-192]
  mov rbx, [rdx]
  cmp rbx, 8
  jne .L131
  lea rax, [rip + .Llit_9]
  jmp .L132
  .L131:
  cmp rbx, 7
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_10]
  jmp .L134
  .L133:
  cmp rbx, 6
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_11]
  jmp .L136
  .L135:
  cmp rbx, 5
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_12]
  jmp .L138
  .L137:
  cmp rbx, 4
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_13]
  jmp .L140
  .L139:
  cmp rbx, 3
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_14]
  jmp .L142
  .L141:
  cmp rbx, 2
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_15]
  jmp .L144
  .L143:
  cmp rbx, 1
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_16]
  jmp .L146
  .L145:
  test rbx, rbx
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_17]
  jmp .L148
  .L147:
  call rt_trap_impossible
  .L148:
  .L146:
  .L144:
  .L142:
  .L140:
  .L138:
  .L136:
  .L134:
  .L132:
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-24]
  call vuna_Core_x46_vecToList
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call rt_strSubstTemplate
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-208]
  mov rsi, [rbp-224]
  mov rdx, [rbp-240]
  mov rcx, [rbp-264]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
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
  .L149:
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
  lea rax, [rip + .Llit_27]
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
  .L150:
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
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-72], rdx
  lea rax, [rip + .Llit_27]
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
  jne .L151
  mov rsi, [rbp-128]
  mov rdi, [rbp-48]
  mov r11, [rdi]
  mov rsp, rbp
  pop rbp
  jmp r11
  .L151:
  sub rsp, 8
  mov rax, [rbp-128]
  push rax
  mov rdx, rsp
  mov rsi, 1
  mov rdi, [rbp-48]
  call rt_apply
  add rsp, 16
  .L152:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_targetEffectWarn:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L153:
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
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-88], rax
  call rt_array_empty
  mov qword ptr [rbp-96], rax
  mov rax, 0
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, [rbp-104]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-120], rax
  mov rax, 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, [rbp-128]
  mov rdx, rax
  call rt_array_insert_at
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_CatalogSupport_x46_diagBody
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-40]
  mov rsi, [rbp-56]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vunac_x46_Base_x46_Diagnostic_x46_diagNoLoc
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes:
  mov rax, [rip + rt_caf_Base_x46_Class_x46_Enumerate_x46_allValues_x36_s9304]
  ret
.globl vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll
vuna_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_warnAll:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, [rip + rt_caf_Vunac_x46_Base_x46_ErrorCatalog_x46_Usage_x46_allWarnCodes]
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_map_x36_s9305
.section .note.GNU-stack,"",@progbits
