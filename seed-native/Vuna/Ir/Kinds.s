.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 27
  .ascii "Vuna.Ir.Kinds.irKindOfTyGo\000"
.Llit_1:
  .quad 29
  .ascii "Vuna.Ir.Kinds.irKindOfTyFuel\000"
.Llit_2:
  .quad 27
  .ascii "Vuna.Ir.Kinds.irRtKindToTy\000"
.Llit_3:
  .quad 30
  .ascii "Vuna.Ir.Kinds.irRtKindToValue\000"
.Llit_4:
  .quad 33
  .ascii "Vuna.Ir.Kinds.irRtKindOfContract\000"
.Llit_5:
  .quad 32
  .ascii "Vuna.Ir.Kinds.irRtKindOfMachine\000"
.Llit_6:
  .quad 25
  .ascii "Vuna.Ir.Kinds.irRtKindOf\000"
.Llit_7:
  .quad 23
  .ascii "Vuna.Ir.Kinds.irRtKind\000"
.Llit_8:
  .quad 30
  .ascii "Vuna.Ir.Kinds.irKindEnvLookup\000"
.Llit_9:
  .quad 27
  .ascii "Vuna.Ir.Kinds.irDefTyNamed\000"
.Llit_10:
  .quad 28
  .ascii "Vuna.Ir.Kinds.irKindOfValue\000"
.section .text
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyGo
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-128], 0
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L0:
  test rbx, rbx
  jg .L1
  .L0x:
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-40], 0
  jmp .L2
  .L1:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 1
  jne .L3
  lea rax, [rip + rt_zero_ctor]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-56], 3
  jne .L5
  .L3x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-64], 0
  jmp .L6
  .L5:
  cmp qword ptr [rbp-56], 2
  jne .L7
  .L5x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-72], 0
  jmp .L8
  .L7:
  cmp qword ptr [rbp-56], 4
  jne .L9
  .L7x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-80], 0
  jmp .L10
  .L9:
  cmp qword ptr [rbp-56], 7
  jne .L11
  .L9x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-96], 0
  jmp .L12
  .L11:
  cmp qword ptr [rbp-56], 8
  jne .L13
  .L11x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-112], 0
  jmp .L14
  .L13:
  cmp qword ptr [rbp-56], 10
  jne .L15
  .L13x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-136], 0
  jmp .L16
  .L15:
  cmp qword ptr [rbp-56], 0
  jne .L17
  .L15x:
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  mov qword ptr [rbp-152], 0
  jmp .L18
  .L17:
  cmp qword ptr [rbp-56], 5
  jne .L19
  .L17x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-160], 0
  jmp .L20
  .L19:
  cmp qword ptr [rbp-56], 6
  jne .L21
  .L19x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-168], 0
  jmp .L22
  .L21:
  cmp qword ptr [rbp-56], 9
  jne .L23
  .L21x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_FamilyShape_x46_irDeclOf
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-208], rax
  cmp qword ptr [rbp-208], 1
  jne .L25
  mov rdx, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-232], rax
  cmp qword ptr [rbp-232], 2
  jne .L27
  mov rdx, [rbp-224]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-224], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-256], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rsi, [rbp-256]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irTySubstVars
  mov qword ptr [rbp-32], rax
  jmp .L0
  .L27:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  .L28:
  jmp .L26
  .L25:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  .L26:
  jmp .L24
  .L23:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, [rbp-56]
  mov rdx, [rbp-48]
  mov qword ptr [rbp-48], 0
  call rt_trap_case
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
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyFuel
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyFuel:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L29:
  mov rax, [rbp-16]
  test rax, rax
  jg .L30
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L31
  .L30:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rbx, [rdx]
  test rbx, rbx
  jne .L32
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L33
  .L32:
  cmp rbx, 1
  jne .L34
  .L32x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-80]
  mov rsi, [rbp-88]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyGo
  .L34:
  lea rdi, [rip + .Llit_1]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L35:
  .L33:
  .L31:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .p2align 4
  .L36:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyFuel
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToTy
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToTy:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L37:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L38
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 5
  jne .L40
  .L38x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 4
  jne .L42
  .L40x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 3
  jne .L44
  .L42x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 2
  jne .L46
  .L44x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L47
  .L46:
  cmp rbx, 1
  jne .L48
  .L46x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L49
  .L48:
  test rbx, rbx
  jne .L50
  .L48x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L51
  .L50:
  lea rdi, [rip + .Llit_2]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L51:
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToValue
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L52:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L53
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 5
  jne .L55
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L56
  .L55:
  cmp rbx, 4
  jne .L57
  .L55x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L58
  .L57:
  cmp rbx, 3
  jne .L59
  .L57x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L60
  .L59:
  cmp rbx, 2
  jne .L61
  .L59x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L62
  .L61:
  cmp rbx, 1
  jne .L63
  .L61x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L64
  .L63:
  test rbx, rbx
  jne .L65
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L66
  .L65:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L66:
  .L64:
  .L62:
  .L60:
  .L58:
  .L56:
  .L54:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfContract
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfContract:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1392
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L67:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 202
  jne .L68
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L69
  .L68:
  cmp rbx, 201
  jne .L70
  .L68x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L71
  .L70:
  cmp rbx, 200
  jne .L72
  .L70x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L73
  .L72:
  cmp rbx, 199
  jne .L74
  .L72x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L75
  .L74:
  cmp rbx, 198
  jne .L76
  .L74x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L77
  .L76:
  cmp rbx, 197
  jne .L78
  .L76x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L79
  .L78:
  cmp rbx, 196
  jne .L80
  .L78x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L81
  .L80:
  cmp rbx, 195
  jne .L82
  .L80x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L83
  .L82:
  cmp rbx, 194
  jne .L84
  .L82x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L85
  .L84:
  cmp rbx, 193
  jne .L86
  .L84x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L87
  .L86:
  cmp rbx, 192
  jne .L88
  .L86x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L89
  .L88:
  cmp rbx, 191
  jne .L90
  .L88x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L91
  .L90:
  cmp rbx, 190
  jne .L92
  .L90x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L93
  .L92:
  cmp rbx, 189
  jne .L94
  .L92x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L95
  .L94:
  cmp rbx, 188
  jne .L96
  .L94x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L97
  .L96:
  cmp rbx, 187
  jne .L98
  .L96x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L99
  .L98:
  cmp rbx, 186
  jne .L100
  .L98x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L101
  .L100:
  cmp rbx, 185
  jne .L102
  .L100x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L103
  .L102:
  cmp rbx, 184
  jne .L104
  .L102x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L105
  .L104:
  cmp rbx, 183
  jne .L106
  .L104x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L107
  .L106:
  cmp rbx, 182
  jne .L108
  .L106x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L109
  .L108:
  cmp rbx, 181
  jne .L110
  .L108x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L111
  .L110:
  cmp rbx, 180
  jne .L112
  .L110x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L113
  .L112:
  cmp rbx, 179
  jne .L114
  .L112x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L115
  .L114:
  cmp rbx, 178
  jne .L116
  .L114x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L117
  .L116:
  cmp rbx, 177
  jne .L118
  .L116x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L119
  .L118:
  cmp rbx, 176
  jne .L120
  .L118x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L121
  .L120:
  cmp rbx, 175
  jne .L122
  .L120x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L123
  .L122:
  cmp rbx, 174
  jne .L124
  .L122x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L125
  .L124:
  cmp rbx, 173
  jne .L126
  .L124x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L127
  .L126:
  cmp rbx, 172
  jne .L128
  .L126x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L129
  .L128:
  cmp rbx, 171
  jne .L130
  .L128x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L131
  .L130:
  cmp rbx, 170
  jne .L132
  .L130x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L133
  .L132:
  cmp rbx, 169
  jne .L134
  .L132x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L135
  .L134:
  cmp rbx, 168
  jne .L136
  .L134x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L137
  .L136:
  cmp rbx, 167
  jne .L138
  .L136x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L139
  .L138:
  cmp rbx, 166
  jne .L140
  .L138x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L141
  .L140:
  cmp rbx, 165
  jne .L142
  .L140x:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L143
  .L142:
  cmp rbx, 164
  jne .L144
  .L142x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L145
  .L144:
  cmp rbx, 163
  jne .L146
  .L144x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L147
  .L146:
  cmp rbx, 162
  jne .L148
  .L146x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L149
  .L148:
  cmp rbx, 161
  jne .L150
  .L148x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L151
  .L150:
  cmp rbx, 160
  jne .L152
  .L150x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L153
  .L152:
  cmp rbx, 159
  jne .L154
  .L152x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L155
  .L154:
  cmp rbx, 158
  jne .L156
  .L154x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L157
  .L156:
  cmp rbx, 157
  jne .L158
  .L156x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L159
  .L158:
  cmp rbx, 156
  jne .L160
  .L158x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L161
  .L160:
  cmp rbx, 155
  jne .L162
  .L160x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L163
  .L162:
  cmp rbx, 154
  jne .L164
  .L162x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L165
  .L164:
  cmp rbx, 153
  jne .L166
  .L164x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L167
  .L166:
  cmp rbx, 152
  jne .L168
  .L166x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L169
  .L168:
  cmp rbx, 151
  jne .L170
  .L168x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L171
  .L170:
  cmp rbx, 150
  jne .L172
  .L170x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L173
  .L172:
  cmp rbx, 149
  jne .L174
  .L172x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L175
  .L174:
  cmp rbx, 148
  jne .L176
  .L174x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L177
  .L176:
  cmp rbx, 147
  jne .L178
  .L176x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L179
  .L178:
  cmp rbx, 146
  jne .L180
  .L178x:
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L181
  .L180:
  cmp rbx, 145
  jne .L182
  .L180x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L183
  .L182:
  cmp rbx, 144
  jne .L184
  .L182x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L185
  .L184:
  cmp rbx, 143
  jne .L186
  .L184x:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L187
  .L186:
  cmp rbx, 142
  jne .L188
  .L186x:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L189
  .L188:
  cmp rbx, 141
  jne .L190
  .L188x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L191
  .L190:
  cmp rbx, 140
  jne .L192
  .L190x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L193
  .L192:
  cmp rbx, 139
  jne .L194
  .L192x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L195
  .L194:
  cmp rbx, 138
  jne .L196
  .L194x:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L197
  .L196:
  cmp rbx, 137
  jne .L198
  .L196x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L199
  .L198:
  cmp rbx, 136
  jne .L200
  .L198x:
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L201
  .L200:
  cmp rbx, 135
  jne .L202
  .L200x:
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L203
  .L202:
  cmp rbx, 134
  jne .L204
  .L202x:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L205
  .L204:
  cmp rbx, 133
  jne .L206
  .L204x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L207
  .L206:
  cmp rbx, 132
  jne .L208
  .L206x:
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L209
  .L208:
  cmp rbx, 131
  jne .L210
  .L208x:
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L211
  .L210:
  cmp rbx, 130
  jne .L212
  .L210x:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L213
  .L212:
  cmp rbx, 129
  jne .L214
  .L212x:
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L215
  .L214:
  cmp rbx, 128
  jne .L216
  .L214x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L217
  .L216:
  cmp rbx, 127
  jne .L218
  .L216x:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L219
  .L218:
  cmp rbx, 126
  jne .L220
  .L218x:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L221
  .L220:
  cmp rbx, 125
  jne .L222
  .L220x:
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L223
  .L222:
  cmp rbx, 124
  jne .L224
  .L222x:
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L225
  .L224:
  cmp rbx, 123
  jne .L226
  .L224x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L227
  .L226:
  cmp rbx, 122
  jne .L228
  .L226x:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L229
  .L228:
  cmp rbx, 121
  jne .L230
  .L228x:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L231
  .L230:
  cmp rbx, 120
  jne .L232
  .L230x:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L233
  .L232:
  cmp rbx, 119
  jne .L234
  .L232x:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L235
  .L234:
  cmp rbx, 118
  jne .L236
  .L234x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L237
  .L236:
  cmp rbx, 117
  jne .L238
  .L236x:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L239
  .L238:
  cmp rbx, 116
  jne .L240
  .L238x:
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L241
  .L240:
  cmp rbx, 115
  jne .L242
  .L240x:
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L243
  .L242:
  cmp rbx, 114
  jne .L244
  .L242x:
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L245
  .L244:
  cmp rbx, 113
  jne .L246
  .L244x:
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L247
  .L246:
  cmp rbx, 112
  jne .L248
  .L246x:
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L249
  .L248:
  cmp rbx, 111
  jne .L250
  .L248x:
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L251
  .L250:
  cmp rbx, 110
  jne .L252
  .L250x:
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L253
  .L252:
  cmp rbx, 109
  jne .L254
  .L252x:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L255
  .L254:
  cmp rbx, 108
  jne .L256
  .L254x:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L257
  .L256:
  cmp rbx, 107
  jne .L258
  .L256x:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L259
  .L258:
  cmp rbx, 106
  jne .L260
  .L258x:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L261
  .L260:
  cmp rbx, 105
  jne .L262
  .L260x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L263
  .L262:
  cmp rbx, 104
  jne .L264
  .L262x:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L265
  .L264:
  cmp rbx, 103
  jne .L266
  .L264x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L267
  .L266:
  cmp rbx, 102
  jne .L268
  .L266x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L269
  .L268:
  cmp rbx, 101
  jne .L270
  .L268x:
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L271
  .L270:
  cmp rbx, 100
  jne .L272
  .L270x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L273
  .L272:
  cmp rbx, 99
  jne .L274
  .L272x:
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L275
  .L274:
  cmp rbx, 98
  jne .L276
  .L274x:
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L277
  .L276:
  cmp rbx, 97
  jne .L278
  .L276x:
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L279
  .L278:
  cmp rbx, 96
  jne .L280
  .L278x:
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L281
  .L280:
  cmp rbx, 95
  jne .L282
  .L280x:
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L283
  .L282:
  cmp rbx, 94
  jne .L284
  .L282x:
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L285
  .L284:
  cmp rbx, 93
  jne .L286
  .L284x:
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L287
  .L286:
  cmp rbx, 92
  jne .L288
  .L286x:
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L289
  .L288:
  cmp rbx, 91
  jne .L290
  .L288x:
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L291
  .L290:
  cmp rbx, 90
  jne .L292
  .L290x:
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L293
  .L292:
  cmp rbx, 89
  jne .L294
  .L292x:
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L295
  .L294:
  cmp rbx, 88
  jne .L296
  .L294x:
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L297
  .L296:
  cmp rbx, 87
  jne .L298
  .L296x:
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L299
  .L298:
  cmp rbx, 86
  jne .L300
  .L298x:
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L301
  .L300:
  cmp rbx, 85
  jne .L302
  .L300x:
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L303
  .L302:
  cmp rbx, 84
  jne .L304
  .L302x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L305
  .L304:
  cmp rbx, 83
  jne .L306
  .L304x:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L307
  .L306:
  cmp rbx, 82
  jne .L308
  .L306x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L309
  .L308:
  cmp rbx, 81
  jne .L310
  .L308x:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L311
  .L310:
  cmp rbx, 80
  jne .L312
  .L310x:
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L313
  .L312:
  cmp rbx, 79
  jne .L314
  .L312x:
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L315
  .L314:
  cmp rbx, 78
  jne .L316
  .L314x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L317
  .L316:
  cmp rbx, 77
  jne .L318
  .L316x:
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L319
  .L318:
  cmp rbx, 76
  jne .L320
  .L318x:
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L321
  .L320:
  cmp rbx, 75
  jne .L322
  .L320x:
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L323
  .L322:
  cmp rbx, 74
  jne .L324
  .L322x:
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L325
  .L324:
  cmp rbx, 73
  jne .L326
  .L324x:
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L327
  .L326:
  cmp rbx, 72
  jne .L328
  .L326x:
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L329
  .L328:
  cmp rbx, 71
  jne .L330
  .L328x:
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L331
  .L330:
  cmp rbx, 70
  jne .L332
  .L330x:
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L333
  .L332:
  cmp rbx, 69
  jne .L334
  .L332x:
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L335
  .L334:
  cmp rbx, 68
  jne .L336
  .L334x:
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L337
  .L336:
  cmp rbx, 67
  jne .L338
  .L336x:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L339
  .L338:
  cmp rbx, 66
  jne .L340
  .L338x:
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L341
  .L340:
  cmp rbx, 65
  jne .L342
  .L340x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L343
  .L342:
  cmp rbx, 64
  jne .L344
  .L342x:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L345
  .L344:
  cmp rbx, 63
  jne .L346
  .L344x:
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L347
  .L346:
  cmp rbx, 62
  jne .L348
  .L346x:
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L349
  .L348:
  cmp rbx, 61
  jne .L350
  .L348x:
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L351
  .L350:
  cmp rbx, 60
  jne .L352
  .L350x:
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L353
  .L352:
  cmp rbx, 59
  jne .L354
  .L352x:
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L355
  .L354:
  cmp rbx, 58
  jne .L356
  .L354x:
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L357
  .L356:
  cmp rbx, 57
  jne .L358
  .L356x:
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L359
  .L358:
  cmp rbx, 56
  jne .L360
  .L358x:
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L361
  .L360:
  cmp rbx, 55
  jne .L362
  .L360x:
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L363
  .L362:
  cmp rbx, 54
  jne .L364
  .L362x:
  call rt_alloc16
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L365
  .L364:
  cmp rbx, 53
  jne .L366
  .L364x:
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L367
  .L366:
  cmp rbx, 52
  jne .L368
  .L366x:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L369
  .L368:
  cmp rbx, 51
  jne .L370
  .L368x:
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L371
  .L370:
  cmp rbx, 50
  jne .L372
  .L370x:
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L373
  .L372:
  cmp rbx, 49
  jne .L374
  .L372x:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L375
  .L374:
  cmp rbx, 48
  jne .L376
  .L374x:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L377
  .L376:
  cmp rbx, 47
  jne .L378
  .L376x:
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L379
  .L378:
  cmp rbx, 46
  jne .L380
  .L378x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L381
  .L380:
  cmp rbx, 45
  jne .L382
  .L380x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L383
  .L382:
  cmp rbx, 44
  jne .L384
  .L382x:
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L385
  .L384:
  cmp rbx, 43
  jne .L386
  .L384x:
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L387
  .L386:
  cmp rbx, 42
  jne .L388
  .L386x:
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L389
  .L388:
  cmp rbx, 41
  jne .L390
  .L388x:
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L391
  .L390:
  cmp rbx, 40
  jne .L392
  .L390x:
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L393
  .L392:
  cmp rbx, 39
  jne .L394
  .L392x:
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L395
  .L394:
  cmp rbx, 38
  jne .L396
  .L394x:
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L397
  .L396:
  cmp rbx, 37
  jne .L398
  .L396x:
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L399
  .L398:
  cmp rbx, 36
  jne .L400
  .L398x:
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L401
  .L400:
  cmp rbx, 35
  jne .L402
  .L400x:
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L403
  .L402:
  cmp rbx, 34
  jne .L404
  .L402x:
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L405
  .L404:
  cmp rbx, 33
  jne .L406
  .L404x:
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L407
  .L406:
  cmp rbx, 32
  jne .L408
  .L406x:
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L409
  .L408:
  cmp rbx, 31
  jne .L410
  .L408x:
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L411
  .L410:
  cmp rbx, 30
  jne .L412
  .L410x:
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L413
  .L412:
  cmp rbx, 29
  jne .L414
  .L412x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L415
  .L414:
  cmp rbx, 28
  jne .L416
  .L414x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L417
  .L416:
  cmp rbx, 27
  jne .L418
  .L416x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L419
  .L418:
  cmp rbx, 26
  jne .L420
  .L418x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L421
  .L420:
  cmp rbx, 25
  jne .L422
  .L420x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L423
  .L422:
  cmp rbx, 24
  jne .L424
  .L422x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L425
  .L424:
  cmp rbx, 23
  jne .L426
  .L424x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L427
  .L426:
  cmp rbx, 22
  jne .L428
  .L426x:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L429
  .L428:
  cmp rbx, 21
  jne .L430
  .L428x:
  call rt_alloc16
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L431
  .L430:
  cmp rbx, 20
  jne .L432
  .L430x:
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L433
  .L432:
  cmp rbx, 19
  jne .L434
  .L432x:
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L435
  .L434:
  cmp rbx, 18
  jne .L436
  .L434x:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L437
  .L436:
  cmp rbx, 17
  jne .L438
  .L436x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L439
  .L438:
  cmp rbx, 16
  jne .L440
  .L438x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L441
  .L440:
  cmp rbx, 15
  jne .L442
  .L440x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L443
  .L442:
  cmp rbx, 14
  jne .L444
  .L442x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L445
  .L444:
  cmp rbx, 13
  jne .L446
  .L444x:
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L447
  .L446:
  cmp rbx, 12
  jne .L448
  .L446x:
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L449
  .L448:
  cmp rbx, 11
  jne .L450
  .L448x:
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L451
  .L450:
  cmp rbx, 10
  jne .L452
  .L450x:
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L453
  .L452:
  cmp rbx, 9
  jne .L454
  .L452x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L455
  .L454:
  cmp rbx, 8
  jne .L456
  .L454x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L457
  .L456:
  cmp rbx, 7
  jne .L458
  .L456x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L459
  .L458:
  cmp rbx, 6
  jne .L460
  .L458x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L461
  .L460:
  cmp rbx, 5
  jne .L462
  .L460x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L463
  .L462:
  cmp rbx, 4
  jne .L464
  .L462x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L465
  .L464:
  cmp rbx, 3
  jne .L466
  .L464x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L467
  .L466:
  cmp rbx, 2
  jne .L468
  .L466x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L469
  .L468:
  cmp rbx, 1
  jne .L470
  .L468x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L471
  .L470:
  test rbx, rbx
  jne .L472
  .L470x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L473
  .L472:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfMachine
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfMachine:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L474:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 16
  jne .L475
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L476
  .L475:
  cmp rbx, 15
  jne .L477
  .L475x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L478
  .L477:
  cmp rbx, 14
  jne .L479
  .L477x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L480
  .L479:
  cmp rbx, 13
  jne .L481
  .L479x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L482
  .L481:
  cmp rbx, 12
  jne .L483
  .L481x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L484
  .L483:
  cmp rbx, 11
  jne .L485
  .L483x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L486
  .L485:
  cmp rbx, 10
  jne .L487
  .L485x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L488
  .L487:
  cmp rbx, 9
  jne .L489
  .L487x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L490
  .L489:
  cmp rbx, 8
  jne .L491
  .L489x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L492
  .L491:
  cmp rbx, 7
  jne .L493
  .L491x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L494
  .L493:
  cmp rbx, 6
  jne .L495
  .L493x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L496
  .L495:
  cmp rbx, 5
  jne .L497
  .L495x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L498
  .L497:
  cmp rbx, 4
  jne .L499
  .L497x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L500
  .L499:
  cmp rbx, 3
  jne .L501
  .L499x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L502
  .L501:
  cmp rbx, 2
  jne .L503
  .L501x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L504
  .L503:
  cmp rbx, 1
  jne .L505
  .L503x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L506
  .L505:
  test rbx, rbx
  jne .L507
  .L505x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L508
  .L507:
  lea rdi, [rip + .Llit_5]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L508:
  .L506:
  .L504:
  .L502:
  .L500:
  .L498:
  .L496:
  .L494:
  .L492:
  .L490:
  .L488:
  .L486:
  .L484:
  .L482:
  .L480:
  .L478:
  .L476:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOf
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L509:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L510
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfMachine
  .L510:
  test rbx, rbx
  jne .L512
  .L510x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfContract
  .L512:
  lea rdi, [rip + .Llit_6]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L513:
  .L511:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKind
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKind:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L514:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 1
  jne .L515
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOf
  .L515:
  test rbx, rbx
  jne .L517
  .L515x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L518
  .L517:
  lea rdi, [rip + .Llit_7]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L518:
  .L516:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindEnvLookup
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindEnvLookup:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-96], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L519:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L520
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-64], rax
  mov r11, rbx
  mov rdi, rax
  mov rsi, r11
  call rt_eq_int
  test rax, rax
  je .L522
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L523
  .L522:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L519
  .L523:
  jmp .L521
  .L520:
  cmp qword ptr [rbp-40], 0
  jne .L524
  .L520x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L525
  .L524:
  lea rdi, [rip + .Llit_8]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L525:
  .L521:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irDefTyNamed
vuna_Vuna_x46_Ir_x46_Kinds_x46_irDefTyNamed:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L526:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L527
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irDefName
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L529
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  .L529:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L526
  .L527:
  cmp qword ptr [rbp-40], 0
  jne .L531
  .L527x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L532
  .L531:
  lea rdi, [rip + .Llit_9]
  add rdi, 8
  mov rsi, [rbp-40]
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  call rt_trap_case
  .L532:
  .L528:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfValue
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfValue:
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L533:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 16
  jne .L534
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L535
  .L534:
  cmp rbx, 15
  jne .L536
  .L534x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L537
  .L536:
  cmp rbx, 12
  jne .L538
  .L536x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L539
  .L538:
  cmp rbx, 20
  jne .L540
  .L538x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L541
  .L540:
  cmp rbx, 19
  jne .L542
  .L540x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L543
  .L542:
  cmp rbx, 18
  jne .L544
  .L542x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rax, [rdx+40]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L545
  .L544:
  cmp rbx, 17
  jne .L546
  .L544x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-280]
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L547
  .L546:
  cmp rbx, 14
  jne .L548
  .L546x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-320]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r13, rax
  cmp r13, 1
  jne .L550
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-360]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L551
  .L550:
  test r13, r13
  jne .L552
  .L550x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-424], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L553
  .L552:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, r13
  mov rdx, [rbp-344]
  call rt_trap_case
  .L553:
  .L551:
  jmp .L549
  .L548:
  cmp rbx, 13
  jne .L554
  .L548x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L555
  .L554:
  cmp rbx, 11
  jne .L556
  .L554x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rbp-504], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L557
  .L556:
  cmp rbx, 10
  jne .L558
  .L556x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-536], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L559
  .L558:
  cmp rbx, 9
  jne .L560
  .L558x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L561
  .L560:
  cmp rbx, 8
  jne .L562
  .L560x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L563
  .L562:
  cmp rbx, 7
  jne .L564
  .L562x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-616], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-616]
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L565
  .L564:
  cmp rbx, 6
  jne .L566
  .L564x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-648]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymText
  mov qword ptr [rbp-664], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKind
  mov qword ptr [rbp-672], rax
  mov rdi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToValue
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L567
  .L566:
  cmp rbx, 5
  jne .L568
  .L566x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L569
  .L568:
  cmp rbx, 3
  jne .L570
  .L568x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L571
  .L570:
  cmp rbx, 4
  jne .L572
  .L570x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L573
  .L572:
  cmp rbx, 2
  jne .L574
  .L572x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L575
  .L574:
  cmp rbx, 1
  jne .L576
  .L574x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-888]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irDefTyNamed
  mov qword ptr [rbp-904], rax
  mov rdi, [rbp-896]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov qword ptr [rbp-912], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L577
  .L576:
  test rbx, rbx
  jne .L578
  .L576x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-928], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-936], rax
  mov rax, [rbp-928]
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-936]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTy
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-968], rax
  cmp qword ptr [rbp-968], 6
  jne .L580
  mov rax, [rbp-928]
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-984]
  mov rsi, rax
  call vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindEnvLookup
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov rax, [rdx]
  mov r12, rax
  cmp r12, 1
  jne .L582
  mov rdx, [rbp-1000]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L583
  .L582:
  test r12, r12
  jne .L584
  .L582x:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-1048], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L585
  .L584:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, r12
  mov rdx, [rbp-1000]
  call rt_trap_case
  .L585:
  .L583:
  jmp .L581
  .L580:
  mov rax, [rbp-960]
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  .L581:
  jmp .L579
  .L578:
  lea rdi, [rip + .Llit_10]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-48]
  call rt_trap_case
  .L579:
  .L577:
  .L575:
  .L573:
  .L571:
  .L569:
  .L567:
  .L565:
  .L563:
  .L561:
  .L559:
  .L557:
  .L555:
  .L549:
  .L547:
  .L545:
  .L543:
  .L541:
  .L539:
  .L537:
  .L535:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
