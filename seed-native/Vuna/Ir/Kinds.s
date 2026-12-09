.intel_syntax noprefix
.section .text
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyGo
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyGo:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 272
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-184], 0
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
  cmp qword ptr [rbp-56], 6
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
  cmp qword ptr [rbp-56], 7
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
  cmp qword ptr [rbp-56], 9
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
  cmp qword ptr [rbp-56], 8
  jne .L21
  .L19x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-48], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Ir_x46_FamilyShape_x46_irDeclOf
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-200], rax
  cmp qword ptr [rbp-200], 1
  jne .L23
  mov rdx, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 2
  jne .L25
  mov rdx, [rbp-216]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-248], rax
  sub rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-248]
  call vuna_Vuna_x46_Ir_x46_Model_x46_irTySubstVars
  mov qword ptr [rbp-32], rax
  jmp .L0
  .L25:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  .L26:
  jmp .L24
  .L23:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  .L24:
  jmp .L22
  .L21:
  call rt_trap_impossible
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
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L27:
  mov rax, [rbp-16]
  test rax, rax
  jg .L28
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L29
  .L28:
  mov rax, [rbp-32]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-56], rax
  cmp qword ptr [rbp-56], 0
  jne .L30
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L31
  .L30:
  cmp qword ptr [rbp-56], 1
  jne .L32
  .L30x:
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
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyGo
  .L32:
  call rt_trap_impossible
  .L33:
  .L31:
  .L29:
  mov rsp, rbp
  pop rbp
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
  .L34:
  mov rdi, 64
  mov rsi, [rbp-16]
  mov rdx, [rbp-24]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfTyFuel
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToValue
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindToValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L35:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 6
  jne .L36
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, rdx
  jmp .L37
  .L36:
  cmp rbx, 5
  jne .L38
  .L36x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, rdx
  jmp .L39
  .L38:
  cmp rbx, 4
  jne .L40
  .L38x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L41
  .L40:
  cmp rbx, 3
  jne .L42
  .L40x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L43
  .L42:
  cmp rbx, 2
  jne .L44
  .L42x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L45
  .L44:
  cmp rbx, 1
  jne .L46
  .L44x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L47
  .L46:
  test rbx, rbx
  jne .L48
  .L46x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L49
  .L48:
  call rt_trap_impossible
  .L49:
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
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
  .L50:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 202
  jne .L51
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L52
  .L51:
  cmp rbx, 201
  jne .L53
  .L51x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L54
  .L53:
  cmp rbx, 200
  jne .L55
  .L53x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L56
  .L55:
  cmp rbx, 199
  jne .L57
  .L55x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L58
  .L57:
  cmp rbx, 198
  jne .L59
  .L57x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L60
  .L59:
  cmp rbx, 197
  jne .L61
  .L59x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L62
  .L61:
  cmp rbx, 196
  jne .L63
  .L61x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L64
  .L63:
  cmp rbx, 195
  jne .L65
  .L63x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L66
  .L65:
  cmp rbx, 194
  jne .L67
  .L65x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L68
  .L67:
  cmp rbx, 193
  jne .L69
  .L67x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L70
  .L69:
  cmp rbx, 192
  jne .L71
  .L69x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L72
  .L71:
  cmp rbx, 191
  jne .L73
  .L71x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L74
  .L73:
  cmp rbx, 190
  jne .L75
  .L73x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L76
  .L75:
  cmp rbx, 189
  jne .L77
  .L75x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L78
  .L77:
  cmp rbx, 188
  jne .L79
  .L77x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L80
  .L79:
  cmp rbx, 187
  jne .L81
  .L79x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L82
  .L81:
  cmp rbx, 186
  jne .L83
  .L81x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L84
  .L83:
  cmp rbx, 185
  jne .L85
  .L83x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L86
  .L85:
  cmp rbx, 184
  jne .L87
  .L85x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L88
  .L87:
  cmp rbx, 183
  jne .L89
  .L87x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L90
  .L89:
  cmp rbx, 182
  jne .L91
  .L89x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L92
  .L91:
  cmp rbx, 181
  jne .L93
  .L91x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L94
  .L93:
  cmp rbx, 180
  jne .L95
  .L93x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L96
  .L95:
  cmp rbx, 179
  jne .L97
  .L95x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L98
  .L97:
  cmp rbx, 178
  jne .L99
  .L97x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L100
  .L99:
  cmp rbx, 177
  jne .L101
  .L99x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L102
  .L101:
  cmp rbx, 176
  jne .L103
  .L101x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L104
  .L103:
  cmp rbx, 175
  jne .L105
  .L103x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L106
  .L105:
  cmp rbx, 174
  jne .L107
  .L105x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L108
  .L107:
  cmp rbx, 173
  jne .L109
  .L107x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L110
  .L109:
  cmp rbx, 172
  jne .L111
  .L109x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L112
  .L111:
  cmp rbx, 171
  jne .L113
  .L111x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L114
  .L113:
  cmp rbx, 170
  jne .L115
  .L113x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L116
  .L115:
  cmp rbx, 169
  jne .L117
  .L115x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L118
  .L117:
  cmp rbx, 168
  jne .L119
  .L117x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L120
  .L119:
  cmp rbx, 167
  jne .L121
  .L119x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L122
  .L121:
  cmp rbx, 166
  jne .L123
  .L121x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L124
  .L123:
  cmp rbx, 165
  jne .L125
  .L123x:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L126
  .L125:
  cmp rbx, 164
  jne .L127
  .L125x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L128
  .L127:
  cmp rbx, 163
  jne .L129
  .L127x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L130
  .L129:
  cmp rbx, 162
  jne .L131
  .L129x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L132
  .L131:
  cmp rbx, 161
  jne .L133
  .L131x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L134
  .L133:
  cmp rbx, 160
  jne .L135
  .L133x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L136
  .L135:
  cmp rbx, 159
  jne .L137
  .L135x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L138
  .L137:
  cmp rbx, 158
  jne .L139
  .L137x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L140
  .L139:
  cmp rbx, 157
  jne .L141
  .L139x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L142
  .L141:
  cmp rbx, 156
  jne .L143
  .L141x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L144
  .L143:
  cmp rbx, 155
  jne .L145
  .L143x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L146
  .L145:
  cmp rbx, 154
  jne .L147
  .L145x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L148
  .L147:
  cmp rbx, 153
  jne .L149
  .L147x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L150
  .L149:
  cmp rbx, 152
  jne .L151
  .L149x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L152
  .L151:
  cmp rbx, 151
  jne .L153
  .L151x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L154
  .L153:
  cmp rbx, 150
  jne .L155
  .L153x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L156
  .L155:
  cmp rbx, 149
  jne .L157
  .L155x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L158
  .L157:
  cmp rbx, 148
  jne .L159
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  cmp rbx, 147
  jne .L161
  .L159x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp rbx, 146
  jne .L163
  .L161x:
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L164
  .L163:
  cmp rbx, 145
  jne .L165
  .L163x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L166
  .L165:
  cmp rbx, 144
  jne .L167
  .L165x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L168
  .L167:
  cmp rbx, 143
  jne .L169
  .L167x:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L170
  .L169:
  cmp rbx, 142
  jne .L171
  .L169x:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L172
  .L171:
  cmp rbx, 141
  jne .L173
  .L171x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L174
  .L173:
  cmp rbx, 140
  jne .L175
  .L173x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L176
  .L175:
  cmp rbx, 139
  jne .L177
  .L175x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L178
  .L177:
  cmp rbx, 138
  jne .L179
  .L177x:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L180
  .L179:
  cmp rbx, 137
  jne .L181
  .L179x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L182
  .L181:
  cmp rbx, 136
  jne .L183
  .L181x:
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L184
  .L183:
  cmp rbx, 135
  jne .L185
  .L183x:
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L186
  .L185:
  cmp rbx, 134
  jne .L187
  .L185x:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L188
  .L187:
  cmp rbx, 133
  jne .L189
  .L187x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L190
  .L189:
  cmp rbx, 132
  jne .L191
  .L189x:
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L192
  .L191:
  cmp rbx, 131
  jne .L193
  .L191x:
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L194
  .L193:
  cmp rbx, 130
  jne .L195
  .L193x:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L196
  .L195:
  cmp rbx, 129
  jne .L197
  .L195x:
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L198
  .L197:
  cmp rbx, 128
  jne .L199
  .L197x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L200
  .L199:
  cmp rbx, 127
  jne .L201
  .L199x:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L202
  .L201:
  cmp rbx, 126
  jne .L203
  .L201x:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L204
  .L203:
  cmp rbx, 125
  jne .L205
  .L203x:
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L206
  .L205:
  cmp rbx, 124
  jne .L207
  .L205x:
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L208
  .L207:
  cmp rbx, 123
  jne .L209
  .L207x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L210
  .L209:
  cmp rbx, 122
  jne .L211
  .L209x:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L212
  .L211:
  cmp rbx, 121
  jne .L213
  .L211x:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L214
  .L213:
  cmp rbx, 120
  jne .L215
  .L213x:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L216
  .L215:
  cmp rbx, 119
  jne .L217
  .L215x:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L218
  .L217:
  cmp rbx, 118
  jne .L219
  .L217x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L220
  .L219:
  cmp rbx, 117
  jne .L221
  .L219x:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L222
  .L221:
  cmp rbx, 116
  jne .L223
  .L221x:
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L224
  .L223:
  cmp rbx, 115
  jne .L225
  .L223x:
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L226
  .L225:
  cmp rbx, 114
  jne .L227
  .L225x:
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L228
  .L227:
  cmp rbx, 113
  jne .L229
  .L227x:
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L230
  .L229:
  cmp rbx, 112
  jne .L231
  .L229x:
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L232
  .L231:
  cmp rbx, 111
  jne .L233
  .L231x:
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L234
  .L233:
  cmp rbx, 110
  jne .L235
  .L233x:
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L236
  .L235:
  cmp rbx, 109
  jne .L237
  .L235x:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L238
  .L237:
  cmp rbx, 108
  jne .L239
  .L237x:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L240
  .L239:
  cmp rbx, 107
  jne .L241
  .L239x:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L242
  .L241:
  cmp rbx, 106
  jne .L243
  .L241x:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L244
  .L243:
  cmp rbx, 105
  jne .L245
  .L243x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L246
  .L245:
  cmp rbx, 104
  jne .L247
  .L245x:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L248
  .L247:
  cmp rbx, 103
  jne .L249
  .L247x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L250
  .L249:
  cmp rbx, 102
  jne .L251
  .L249x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L252
  .L251:
  cmp rbx, 101
  jne .L253
  .L251x:
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L254
  .L253:
  cmp rbx, 100
  jne .L255
  .L253x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L256
  .L255:
  cmp rbx, 99
  jne .L257
  .L255x:
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L258
  .L257:
  cmp rbx, 98
  jne .L259
  .L257x:
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L260
  .L259:
  cmp rbx, 97
  jne .L261
  .L259x:
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L262
  .L261:
  cmp rbx, 96
  jne .L263
  .L261x:
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L264
  .L263:
  cmp rbx, 95
  jne .L265
  .L263x:
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L266
  .L265:
  cmp rbx, 94
  jne .L267
  .L265x:
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L268
  .L267:
  cmp rbx, 93
  jne .L269
  .L267x:
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L270
  .L269:
  cmp rbx, 92
  jne .L271
  .L269x:
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L272
  .L271:
  cmp rbx, 91
  jne .L273
  .L271x:
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L274
  .L273:
  cmp rbx, 90
  jne .L275
  .L273x:
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L276
  .L275:
  cmp rbx, 89
  jne .L277
  .L275x:
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L278
  .L277:
  cmp rbx, 88
  jne .L279
  .L277x:
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L280
  .L279:
  cmp rbx, 87
  jne .L281
  .L279x:
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L282
  .L281:
  cmp rbx, 86
  jne .L283
  .L281x:
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L284
  .L283:
  cmp rbx, 85
  jne .L285
  .L283x:
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L286
  .L285:
  cmp rbx, 84
  jne .L287
  .L285x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L288
  .L287:
  cmp rbx, 83
  jne .L289
  .L287x:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L290
  .L289:
  cmp rbx, 82
  jne .L291
  .L289x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L292
  .L291:
  cmp rbx, 81
  jne .L293
  .L291x:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L294
  .L293:
  cmp rbx, 80
  jne .L295
  .L293x:
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L296
  .L295:
  cmp rbx, 79
  jne .L297
  .L295x:
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L298
  .L297:
  cmp rbx, 78
  jne .L299
  .L297x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L300
  .L299:
  cmp rbx, 77
  jne .L301
  .L299x:
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L302
  .L301:
  cmp rbx, 76
  jne .L303
  .L301x:
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L304
  .L303:
  cmp rbx, 75
  jne .L305
  .L303x:
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L306
  .L305:
  cmp rbx, 74
  jne .L307
  .L305x:
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L308
  .L307:
  cmp rbx, 73
  jne .L309
  .L307x:
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L310
  .L309:
  cmp rbx, 72
  jne .L311
  .L309x:
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L312
  .L311:
  cmp rbx, 71
  jne .L313
  .L311x:
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L314
  .L313:
  cmp rbx, 70
  jne .L315
  .L313x:
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L316
  .L315:
  cmp rbx, 69
  jne .L317
  .L315x:
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L318
  .L317:
  cmp rbx, 68
  jne .L319
  .L317x:
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L320
  .L319:
  cmp rbx, 67
  jne .L321
  .L319x:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L322
  .L321:
  cmp rbx, 66
  jne .L323
  .L321x:
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L324
  .L323:
  cmp rbx, 65
  jne .L325
  .L323x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L326
  .L325:
  cmp rbx, 64
  jne .L327
  .L325x:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L328
  .L327:
  cmp rbx, 63
  jne .L329
  .L327x:
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L330
  .L329:
  cmp rbx, 62
  jne .L331
  .L329x:
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L332
  .L331:
  cmp rbx, 61
  jne .L333
  .L331x:
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L334
  .L333:
  cmp rbx, 60
  jne .L335
  .L333x:
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L336
  .L335:
  cmp rbx, 59
  jne .L337
  .L335x:
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L338
  .L337:
  cmp rbx, 58
  jne .L339
  .L337x:
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L340
  .L339:
  cmp rbx, 57
  jne .L341
  .L339x:
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L342
  .L341:
  cmp rbx, 56
  jne .L343
  .L341x:
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L344
  .L343:
  cmp rbx, 55
  jne .L345
  .L343x:
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L346
  .L345:
  cmp rbx, 54
  jne .L347
  .L345x:
  call rt_alloc16
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L348
  .L347:
  cmp rbx, 53
  jne .L349
  .L347x:
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L350
  .L349:
  cmp rbx, 52
  jne .L351
  .L349x:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L352
  .L351:
  cmp rbx, 51
  jne .L353
  .L351x:
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L354
  .L353:
  cmp rbx, 50
  jne .L355
  .L353x:
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L356
  .L355:
  cmp rbx, 49
  jne .L357
  .L355x:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L358
  .L357:
  cmp rbx, 48
  jne .L359
  .L357x:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L360
  .L359:
  cmp rbx, 47
  jne .L361
  .L359x:
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L362
  .L361:
  cmp rbx, 46
  jne .L363
  .L361x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L364
  .L363:
  cmp rbx, 45
  jne .L365
  .L363x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L366
  .L365:
  cmp rbx, 44
  jne .L367
  .L365x:
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L368
  .L367:
  cmp rbx, 43
  jne .L369
  .L367x:
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L370
  .L369:
  cmp rbx, 42
  jne .L371
  .L369x:
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L372
  .L371:
  cmp rbx, 41
  jne .L373
  .L371x:
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L374
  .L373:
  cmp rbx, 40
  jne .L375
  .L373x:
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L376
  .L375:
  cmp rbx, 39
  jne .L377
  .L375x:
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L378
  .L377:
  cmp rbx, 38
  jne .L379
  .L377x:
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L380
  .L379:
  cmp rbx, 37
  jne .L381
  .L379x:
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L382
  .L381:
  cmp rbx, 36
  jne .L383
  .L381x:
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L384
  .L383:
  cmp rbx, 35
  jne .L385
  .L383x:
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L386
  .L385:
  cmp rbx, 34
  jne .L387
  .L385x:
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L388
  .L387:
  cmp rbx, 33
  jne .L389
  .L387x:
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L390
  .L389:
  cmp rbx, 32
  jne .L391
  .L389x:
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L392
  .L391:
  cmp rbx, 31
  jne .L393
  .L391x:
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L394
  .L393:
  cmp rbx, 30
  jne .L395
  .L393x:
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L396
  .L395:
  cmp rbx, 29
  jne .L397
  .L395x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L398
  .L397:
  cmp rbx, 28
  jne .L399
  .L397x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L400
  .L399:
  cmp rbx, 27
  jne .L401
  .L399x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  cmp rbx, 26
  jne .L403
  .L401x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L404
  .L403:
  cmp rbx, 25
  jne .L405
  .L403x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L406
  .L405:
  cmp rbx, 24
  jne .L407
  .L405x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L408
  .L407:
  cmp rbx, 23
  jne .L409
  .L407x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L410
  .L409:
  cmp rbx, 22
  jne .L411
  .L409x:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L412
  .L411:
  cmp rbx, 21
  jne .L413
  .L411x:
  call rt_alloc16
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L414
  .L413:
  cmp rbx, 20
  jne .L415
  .L413x:
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  jmp .L416
  .L415:
  cmp rbx, 19
  jne .L417
  .L415x:
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L418
  .L417:
  cmp rbx, 18
  jne .L419
  .L417x:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L420
  .L419:
  cmp rbx, 17
  jne .L421
  .L419x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L422
  .L421:
  cmp rbx, 16
  jne .L423
  .L421x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L424
  .L423:
  cmp rbx, 15
  jne .L425
  .L423x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L426
  .L425:
  cmp rbx, 14
  jne .L427
  .L425x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L428
  .L427:
  cmp rbx, 13
  jne .L429
  .L427x:
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L430
  .L429:
  cmp rbx, 12
  jne .L431
  .L429x:
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L432
  .L431:
  cmp rbx, 11
  jne .L433
  .L431x:
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L434
  .L433:
  cmp rbx, 10
  jne .L435
  .L433x:
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L436
  .L435:
  cmp rbx, 9
  jne .L437
  .L435x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L438
  .L437:
  cmp rbx, 8
  jne .L439
  .L437x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L440
  .L439:
  cmp rbx, 7
  jne .L441
  .L439x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L442
  .L441:
  cmp rbx, 6
  jne .L443
  .L441x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L444
  .L443:
  cmp rbx, 5
  jne .L445
  .L443x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L446
  .L445:
  cmp rbx, 4
  jne .L447
  .L445x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L448
  .L447:
  cmp rbx, 3
  jne .L449
  .L447x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L450
  .L449:
  cmp rbx, 2
  jne .L451
  .L449x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L452
  .L451:
  cmp rbx, 1
  jne .L453
  .L451x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L454
  .L453:
  test rbx, rbx
  jne .L455
  .L453x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L456
  .L455:
  call rt_trap_impossible
  .L456:
  .L454:
  .L452:
  .L450:
  .L448:
  .L446:
  .L444:
  .L442:
  .L440:
  .L438:
  .L436:
  .L434:
  .L432:
  .L430:
  .L428:
  .L426:
  .L424:
  .L422:
  .L420:
  .L418:
  .L416:
  .L414:
  .L412:
  .L410:
  .L408:
  .L406:
  .L404:
  .L402:
  .L400:
  .L398:
  .L396:
  .L394:
  .L392:
  .L390:
  .L388:
  .L386:
  .L384:
  .L382:
  .L380:
  .L378:
  .L376:
  .L374:
  .L372:
  .L370:
  .L368:
  .L366:
  .L364:
  .L362:
  .L360:
  .L358:
  .L356:
  .L354:
  .L352:
  .L350:
  .L348:
  .L346:
  .L344:
  .L342:
  .L340:
  .L338:
  .L336:
  .L334:
  .L332:
  .L330:
  .L328:
  .L326:
  .L324:
  .L322:
  .L320:
  .L318:
  .L316:
  .L314:
  .L312:
  .L310:
  .L308:
  .L306:
  .L304:
  .L302:
  .L300:
  .L298:
  .L296:
  .L294:
  .L292:
  .L290:
  .L288:
  .L286:
  .L284:
  .L282:
  .L280:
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
  .L94:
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
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L457:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 15
  jne .L458
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L459
  .L458:
  cmp rbx, 14
  jne .L460
  .L458x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L461
  .L460:
  cmp rbx, 13
  jne .L462
  .L460x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L463
  .L462:
  cmp rbx, 12
  jne .L464
  .L462x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L465
  .L464:
  cmp rbx, 11
  jne .L466
  .L464x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L467
  .L466:
  cmp rbx, 10
  jne .L468
  .L466x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L469
  .L468:
  cmp rbx, 9
  jne .L470
  .L468x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L471
  .L470:
  cmp rbx, 8
  jne .L472
  .L470x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L473
  .L472:
  cmp rbx, 7
  jne .L474
  .L472x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  jmp .L475
  .L474:
  cmp rbx, 6
  jne .L476
  .L474x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L477
  .L476:
  cmp rbx, 5
  jne .L478
  .L476x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L479
  .L478:
  cmp rbx, 4
  jne .L480
  .L478x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L481
  .L480:
  cmp rbx, 3
  jne .L482
  .L480x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L483
  .L482:
  cmp rbx, 2
  jne .L484
  .L482x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L485
  .L484:
  cmp rbx, 1
  jne .L486
  .L484x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L487
  .L486:
  test rbx, rbx
  jne .L488
  .L486x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L489
  .L488:
  call rt_trap_impossible
  .L489:
  .L487:
  .L485:
  .L483:
  .L481:
  .L479:
  .L477:
  .L475:
  .L473:
  .L471:
  .L469:
  .L467:
  .L465:
  .L463:
  .L461:
  .L459:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOf
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOf:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L490:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L491
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfMachine
  .L491:
  cmp qword ptr [rbp-32], 0
  jne .L493
  .L491x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOfContract
  .L493:
  call rt_trap_impossible
  .L494:
  .L492:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKind
vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKind:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L495:
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Ir_x46_Sym_x46_irRtSymOfText
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L496
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Kinds_x46_irRtKindOf
  .L496:
  cmp qword ptr [rbp-32], 0
  jne .L498
  .L496x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  jmp .L499
  .L498:
  call rt_trap_impossible
  .L499:
  .L497:
  mov rsp, rbp
  pop rbp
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
  .L500:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L501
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
  je .L503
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
  jmp .L504
  .L503:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L500
  .L504:
  jmp .L502
  .L501:
  cmp qword ptr [rbp-40], 0
  jne .L505
  .L501x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L502:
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
  .L507:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L508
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
  je .L510
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Ir_x46_Model_x46_irDefTy
  .L510:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L507
  .L508:
  cmp qword ptr [rbp-40], 0
  jne .L512
  .L508x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L513
  .L512:
  call rt_trap_impossible
  .L513:
  .L509:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfValue
vuna_Vuna_x46_Ir_x46_Kinds_x46_irKindOfValue:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1088
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  mov qword ptr [rbp-40], rcx
  .L514:
  mov rax, [rbp-40]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 16
  jne .L515
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L516
  .L515:
  cmp rbx, 15
  jne .L517
  .L515x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  lea rax, [rip + rt_zero_ctor]
  jmp .L518
  .L517:
  cmp rbx, 12
  jne .L519
  .L517x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  lea rax, [rip + rt_zero_ctor]
  jmp .L520
  .L519:
  cmp rbx, 20
  jne .L521
  .L519x:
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
  jmp .L522
  .L521:
  cmp rbx, 19
  jne .L523
  .L521x:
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
  jmp .L524
  .L523:
  cmp rbx, 18
  jne .L525
  .L523x:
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
  jmp .L526
  .L525:
  cmp rbx, 17
  jne .L527
  .L525x:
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
  jmp .L528
  .L527:
  cmp rbx, 14
  jne .L529
  .L527x:
  mov rdx, [rbp-48]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-320]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L531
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
  jmp .L532
  .L531:
  cmp qword ptr [rbp-352], 0
  jne .L533
  .L531x:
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
  jmp .L534
  .L533:
  call rt_trap_impossible
  .L534:
  .L532:
  jmp .L530
  .L529:
  cmp rbx, 13
  jne .L535
  .L529x:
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
  jmp .L536
  .L535:
  cmp rbx, 11
  jne .L537
  .L535x:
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
  jmp .L538
  .L537:
  cmp rbx, 10
  jne .L539
  .L537x:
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
  jmp .L540
  .L539:
  cmp rbx, 9
  jne .L541
  .L539x:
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
  jmp .L542
  .L541:
  cmp rbx, 8
  jne .L543
  .L541x:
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
  jmp .L544
  .L543:
  cmp rbx, 7
  jne .L545
  .L543x:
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
  jmp .L546
  .L545:
  cmp rbx, 6
  jne .L547
  .L545x:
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
  jmp .L548
  .L547:
  cmp rbx, 5
  jne .L549
  .L547x:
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
  jmp .L550
  .L549:
  cmp rbx, 3
  jne .L551
  .L549x:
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
  jmp .L552
  .L551:
  cmp rbx, 4
  jne .L553
  .L551x:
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
  jmp .L554
  .L553:
  cmp rbx, 2
  jne .L555
  .L553x:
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
  jmp .L556
  .L555:
  cmp rbx, 1
  jne .L557
  .L555x:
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
  jmp .L558
  .L557:
  test rbx, rbx
  jne .L559
  .L557x:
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
  jne .L561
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
  mov qword ptr [rbp-1008], rax
  cmp qword ptr [rbp-1008], 1
  jne .L563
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
  jmp .L564
  .L563:
  cmp qword ptr [rbp-1008], 0
  jne .L565
  .L563x:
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
  jmp .L566
  .L565:
  call rt_trap_impossible
  .L566:
  .L564:
  jmp .L562
  .L561:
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
  .L562:
  jmp .L560
  .L559:
  call rt_trap_impossible
  .L560:
  .L558:
  .L556:
  .L554:
  .L552:
  .L550:
  .L548:
  .L546:
  .L544:
  .L542:
  .L540:
  .L538:
  .L536:
  .L530:
  .L528:
  .L526:
  .L524:
  .L522:
  .L520:
  .L518:
  .L516:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
