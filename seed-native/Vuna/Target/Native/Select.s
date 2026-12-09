.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 8
  .ascii "log_emit"
.Llit_1:
  .quad 6
  .ascii "log_on"
.Llit_2:
  .quad 5
  .ascii "setge"
.Llit_3:
  .quad 6
  .ascii "ge_int"
.Llit_4:
  .quad 4
  .ascii "setg"
.Llit_5:
  .quad 6
  .ascii "gt_int"
.Llit_6:
  .quad 5
  .ascii "setle"
.Llit_7:
  .quad 6
  .ascii "le_int"
.Llit_8:
  .quad 4
  .ascii "setl"
.Llit_9:
  .quad 6
  .ascii "lt_int"
.Llit_10:
  .quad 5
  .ascii "setne"
.Llit_11:
  .quad 7
  .ascii "neq_int"
.Llit_12:
  .quad 4
  .ascii "sete"
.Llit_13:
  .quad 6
  .ascii "eq_int"
.Llit_14:
  .quad 12
  .ascii "nat_from_int"
.Llit_15:
  .quad 10
  .ascii "nat_to_int"
.Llit_16:
  .quad 7
  .ascii "nat_mul"
.Llit_17:
  .quad 7
  .ascii "nat_sub"
.Llit_18:
  .quad 7
  .ascii "nat_add"
.Llit_19:
  .quad 7
  .ascii "bit_not"
.Llit_20:
  .quad 3
  .ascii "xor"
.Llit_21:
  .quad 7
  .ascii "bit_xor"
.Llit_22:
  .quad 2
  .ascii "or"
.Llit_23:
  .quad 6
  .ascii "bit_or"
.Llit_24:
  .quad 3
  .ascii "and"
.Llit_25:
  .quad 7
  .ascii "bit_and"
.Llit_26:
  .quad 4
  .ascii "imul"
.Llit_27:
  .quad 3
  .ascii "mul"
.Llit_28:
  .quad 3
  .ascii "sub"
.Llit_29:
  .quad 3
  .ascii "add"
.Llit_30:
  .quad 5
  .ascii "cmovl"
.Llit_31:
  .quad 6
  .ascii "cmovno"
.Llit_32:
  .quad 6
  .ascii "cmovle"
.Llit_33:
  .quad 5
  .ascii "cmovg"
.Llit_34:
  .quad 3
  .ascii "shl"
.Llit_35:
  .quad 3
  .ascii "sar"
.Llit_36:
  .quad 9
  .ascii "bi_eq_int"
.Llit_37:
  .quad 3
  .ascii "jne"
.Llit_38:
  .quad 10
  .ascii "bi_neq_int"
.Llit_39:
  .quad 2
  .ascii "je"
.Llit_40:
  .quad 9
  .ascii "bi_lt_int"
.Llit_41:
  .quad 3
  .ascii "jge"
.Llit_42:
  .quad 9
  .ascii "bi_le_int"
.Llit_43:
  .quad 2
  .ascii "jg"
.Llit_44:
  .quad 9
  .ascii "bi_gt_int"
.Llit_45:
  .quad 3
  .ascii "jle"
.Llit_46:
  .quad 9
  .ascii "bi_ge_int"
.Llit_47:
  .quad 2
  .ascii "jl"
.Llit_48:
  .quad 10
  .ascii "bi_eq_bool"
.Llit_49:
  .quad 11
  .ascii "bi_neq_bool"
.Llit_50:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_51:
  .quad 10
  .ascii "bi_le_bool"
.Llit_52:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_53:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_54:
  .quad 5
  .ascii "setnp"
.Llit_55:
  .quad 4
  .ascii "setp"
.Llit_56:
  .quad 11
  .ascii "bi_eq_float"
.Llit_57:
  .quad 12
  .ascii "bi_neq_float"
.Llit_58:
  .quad 11
  .ascii "bi_lt_float"
.Llit_59:
  .quad 4
  .ascii "setb"
.Llit_60:
  .quad 11
  .ascii "bi_le_float"
.Llit_61:
  .quad 5
  .ascii "setbe"
.Llit_62:
  .quad 11
  .ascii "bi_gt_float"
.Llit_63:
  .quad 4
  .ascii "seta"
.Llit_64:
  .quad 11
  .ascii "bi_ge_float"
.Llit_65:
  .quad 5
  .ascii "setae"
.Llit_66:
  .quad 2
  .ascii "jz"
.Llit_67:
  .quad 3
  .ascii "jnz"
.Llit_68:
  .quad 2
  .ascii "js"
.Llit_69:
  .quad 3
  .ascii "jns"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarPlanOf:
  mov rax, 7163
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1568
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1
  mov rdx, [rbp-24]
  mov rdx, [rdx+8]
  mov r12, [rdx]
  cmp r12, 15
  jne .L3
  lea rax, [rip + rt_zero_ctor]
  jmp .L4
  .L3:
  cmp r12, 14
  jne .L5
  .L3x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L6
  .L5:
  cmp r12, 13
  jne .L7
  .L5x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L8
  .L7:
  cmp r12, 12
  jne .L9
  .L7x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L10
  .L9:
  cmp r12, 11
  jne .L11
  .L9x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L12
  .L11:
  cmp r12, 10
  jne .L13
  .L11x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L14
  .L13:
  cmp r12, 9
  jne .L15
  .L13x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L16
  .L15:
  cmp r12, 8
  jne .L17
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L18
  .L17:
  cmp r12, 7
  jne .L19
  .L17x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  cmp r12, 6
  jne .L21
  .L19x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L22
  .L21:
  cmp r12, 5
  jne .L23
  .L21x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L24
  .L23:
  cmp r12, 4
  jne .L25
  .L23x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L26
  .L25:
  cmp r12, 3
  jne .L27
  .L25x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L28
  .L27:
  cmp r12, 2
  jne .L29
  .L27x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L30
  .L29:
  cmp r12, 1
  jne .L31
  .L29x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L32
  .L31:
  test r12, r12
  jne .L33
  .L31x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L34
  .L33:
  call rt_trap_impossible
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
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 0
  jne .L35
  .L1x:
  mov rdx, [rbp-24]
  mov rdx, [rdx+8]
  mov rbx, [rdx]
  cmp rbx, 202
  jne .L37
  lea rax, [rip + rt_zero_ctor]
  jmp .L38
  .L37:
  cmp rbx, 201
  jne .L39
  .L37x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L40
  .L39:
  cmp rbx, 200
  jne .L41
  .L39x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L42
  .L41:
  cmp rbx, 199
  jne .L43
  .L41x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L44
  .L43:
  cmp rbx, 198
  jne .L45
  .L43x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L46
  .L45:
  cmp rbx, 197
  jne .L47
  .L45x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L48
  .L47:
  cmp rbx, 196
  jne .L49
  .L47x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L50
  .L49:
  cmp rbx, 195
  jne .L51
  .L49x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L52
  .L51:
  cmp rbx, 194
  jne .L53
  .L51x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L54
  .L53:
  cmp rbx, 193
  jne .L55
  .L53x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  cmp rbx, 192
  jne .L57
  .L55x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L58
  .L57:
  cmp rbx, 191
  jne .L59
  .L57x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  cmp rbx, 190
  jne .L61
  .L59x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L62
  .L61:
  cmp rbx, 189
  jne .L63
  .L61x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L64
  .L63:
  cmp rbx, 188
  jne .L65
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L66
  .L65:
  cmp rbx, 187
  jne .L67
  .L65x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  cmp rbx, 186
  jne .L69
  .L67x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  cmp rbx, 185
  jne .L71
  .L69x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L72
  .L71:
  cmp rbx, 184
  jne .L73
  .L71x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  cmp rbx, 183
  jne .L75
  .L73x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L76
  .L75:
  cmp rbx, 182
  jne .L77
  .L75x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L78
  .L77:
  cmp rbx, 181
  jne .L79
  .L77x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L80
  .L79:
  cmp rbx, 180
  jne .L81
  .L79x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L82
  .L81:
  cmp rbx, 179
  jne .L83
  .L81x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L84
  .L83:
  cmp rbx, 178
  jne .L85
  .L83x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L86
  .L85:
  cmp rbx, 177
  jne .L87
  .L85x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L88
  .L87:
  cmp rbx, 176
  jne .L89
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  cmp rbx, 175
  jne .L91
  .L89x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L92
  .L91:
  cmp rbx, 174
  jne .L93
  .L91x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L94
  .L93:
  cmp rbx, 173
  jne .L95
  .L93x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L96
  .L95:
  cmp rbx, 172
  jne .L97
  .L95x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L98
  .L97:
  cmp rbx, 171
  jne .L99
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  cmp rbx, 170
  jne .L101
  .L99x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
  cmp rbx, 169
  jne .L103
  .L101x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L104
  .L103:
  cmp rbx, 168
  jne .L105
  .L103x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L106
  .L105:
  cmp rbx, 167
  jne .L107
  .L105x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L108
  .L107:
  cmp rbx, 166
  jne .L109
  .L107x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L110
  .L109:
  cmp rbx, 165
  jne .L111
  .L109x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L112
  .L111:
  cmp rbx, 164
  jne .L113
  .L111x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L114
  .L113:
  cmp rbx, 163
  jne .L115
  .L113x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L116
  .L115:
  cmp rbx, 162
  jne .L117
  .L115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L118
  .L117:
  cmp rbx, 161
  jne .L119
  .L117x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  cmp rbx, 160
  jne .L121
  .L119x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  cmp rbx, 159
  jne .L123
  .L121x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L124
  .L123:
  cmp rbx, 158
  jne .L125
  .L123x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L126
  .L125:
  cmp rbx, 157
  jne .L127
  .L125x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L128
  .L127:
  cmp rbx, 156
  jne .L129
  .L127x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L130
  .L129:
  cmp rbx, 155
  jne .L131
  .L129x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L132
  .L131:
  cmp rbx, 154
  jne .L133
  .L131x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L134
  .L133:
  cmp rbx, 153
  jne .L135
  .L133x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L136
  .L135:
  cmp rbx, 152
  jne .L137
  .L135x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L138
  .L137:
  cmp rbx, 151
  jne .L139
  .L137x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L140
  .L139:
  cmp rbx, 146
  jne .L141
  .L139x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L142
  .L141:
  cmp rbx, 150
  jne .L143
  .L141x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L144
  .L143:
  cmp rbx, 149
  jne .L145
  .L143x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L146
  .L145:
  cmp rbx, 148
  jne .L147
  .L145x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L148
  .L147:
  cmp rbx, 147
  jne .L149
  .L147x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L150
  .L149:
  cmp rbx, 145
  jne .L151
  .L149x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L152
  .L151:
  cmp rbx, 144
  jne .L153
  .L151x:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + .Llit_0]
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-128], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-128]
  mov qword ptr [rdx], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L154
  .L153:
  cmp rbx, 143
  jne .L155
  .L153x:
  mov rax, 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-192]
  mov qword ptr [rdx], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L156
  .L155:
  cmp rbx, 142
  jne .L157
  .L155x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L158
  .L157:
  cmp rbx, 141
  jne .L159
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  cmp rbx, 140
  jne .L161
  .L159x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp rbx, 139
  jne .L163
  .L161x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L164
  .L163:
  cmp rbx, 138
  jne .L165
  .L163x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L166
  .L165:
  cmp rbx, 137
  jne .L167
  .L165x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L168
  .L167:
  cmp rbx, 136
  jne .L169
  .L167x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L170
  .L169:
  cmp rbx, 135
  jne .L171
  .L169x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L172
  .L171:
  cmp rbx, 134
  jne .L173
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L174
  .L173:
  cmp rbx, 133
  jne .L175
  .L173x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L176
  .L175:
  cmp rbx, 132
  jne .L177
  .L175x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L178
  .L177:
  cmp rbx, 131
  jne .L179
  .L177x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L180
  .L179:
  cmp rbx, 130
  jne .L181
  .L179x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L182
  .L181:
  cmp rbx, 129
  jne .L183
  .L181x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L184
  .L183:
  cmp rbx, 128
  jne .L185
  .L183x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L186
  .L185:
  cmp rbx, 127
  jne .L187
  .L185x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L188
  .L187:
  cmp rbx, 126
  jne .L189
  .L187x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L190
  .L189:
  cmp rbx, 125
  jne .L191
  .L189x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L192
  .L191:
  cmp rbx, 124
  jne .L193
  .L191x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L194
  .L193:
  cmp rbx, 123
  jne .L195
  .L193x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L196
  .L195:
  cmp rbx, 122
  jne .L197
  .L195x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L198
  .L197:
  cmp rbx, 121
  jne .L199
  .L197x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L200
  .L199:
  cmp rbx, 120
  jne .L201
  .L199x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L202
  .L201:
  cmp rbx, 119
  jne .L203
  .L201x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L204
  .L203:
  cmp rbx, 118
  jne .L205
  .L203x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L206
  .L205:
  cmp rbx, 117
  jne .L207
  .L205x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L208
  .L207:
  cmp rbx, 116
  jne .L209
  .L207x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L210
  .L209:
  cmp rbx, 115
  jne .L211
  .L209x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L212
  .L211:
  cmp rbx, 114
  jne .L213
  .L211x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L214
  .L213:
  cmp rbx, 113
  jne .L215
  .L213x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L216
  .L215:
  cmp rbx, 112
  jne .L217
  .L215x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L218
  .L217:
  cmp rbx, 111
  jne .L219
  .L217x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L220
  .L219:
  cmp rbx, 110
  jne .L221
  .L219x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L222
  .L221:
  cmp rbx, 109
  jne .L223
  .L221x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L224
  .L223:
  cmp rbx, 108
  jne .L225
  .L223x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L226
  .L225:
  cmp rbx, 107
  jne .L227
  .L225x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L228
  .L227:
  cmp rbx, 106
  jne .L229
  .L227x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L230
  .L229:
  cmp rbx, 105
  jne .L231
  .L229x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  cmp rbx, 104
  jne .L233
  .L231x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L234
  .L233:
  cmp rbx, 103
  jne .L235
  .L233x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L236
  .L235:
  cmp rbx, 102
  jne .L237
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L238
  .L237:
  cmp rbx, 101
  jne .L239
  .L237x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L240
  .L239:
  cmp rbx, 100
  jne .L241
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L242
  .L241:
  cmp rbx, 99
  jne .L243
  .L241x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  cmp rbx, 98
  jne .L245
  .L243x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L246
  .L245:
  cmp rbx, 97
  jne .L247
  .L245x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L248
  .L247:
  cmp rbx, 96
  jne .L249
  .L247x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L250
  .L249:
  cmp rbx, 95
  jne .L251
  .L249x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L252
  .L251:
  cmp rbx, 94
  jne .L253
  .L251x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L254
  .L253:
  cmp rbx, 93
  jne .L255
  .L253x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L256
  .L255:
  cmp rbx, 92
  jne .L257
  .L255x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L258
  .L257:
  cmp rbx, 91
  jne .L259
  .L257x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L260
  .L259:
  cmp rbx, 90
  jne .L261
  .L259x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L262
  .L261:
  cmp rbx, 89
  jne .L263
  .L261x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L264
  .L263:
  cmp rbx, 88
  jne .L265
  .L263x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  cmp rbx, 87
  jne .L267
  .L265x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  cmp rbx, 86
  jne .L269
  .L267x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L270
  .L269:
  cmp rbx, 85
  jne .L271
  .L269x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L272
  .L271:
  cmp rbx, 84
  jne .L273
  .L271x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L274
  .L273:
  cmp rbx, 83
  jne .L275
  .L273x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L276
  .L275:
  cmp rbx, 82
  jne .L277
  .L275x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L278
  .L277:
  cmp rbx, 81
  jne .L279
  .L277x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L280
  .L279:
  cmp rbx, 80
  jne .L281
  .L279x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L282
  .L281:
  cmp rbx, 79
  jne .L283
  .L281x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L284
  .L283:
  cmp rbx, 78
  jne .L285
  .L283x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L286
  .L285:
  cmp rbx, 77
  jne .L287
  .L285x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L288
  .L287:
  cmp rbx, 76
  jne .L289
  .L287x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L290
  .L289:
  cmp rbx, 75
  jne .L291
  .L289x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L292
  .L291:
  cmp rbx, 74
  jne .L293
  .L291x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L294
  .L293:
  cmp rbx, 73
  jne .L295
  .L293x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L296
  .L295:
  cmp rbx, 72
  jne .L297
  .L295x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L298
  .L297:
  cmp rbx, 71
  jne .L299
  .L297x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L300
  .L299:
  cmp rbx, 70
  jne .L301
  .L299x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L302
  .L301:
  cmp rbx, 69
  jne .L303
  .L301x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L304
  .L303:
  cmp rbx, 68
  jne .L305
  .L303x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L306
  .L305:
  cmp rbx, 67
  jne .L307
  .L305x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  cmp rbx, 66
  jne .L309
  .L307x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L310
  .L309:
  cmp rbx, 65
  jne .L311
  .L309x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  cmp rbx, 64
  jne .L313
  .L311x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L314
  .L313:
  cmp rbx, 63
  jne .L315
  .L313x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L316
  .L315:
  cmp rbx, 62
  jne .L317
  .L315x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-240], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-256]
  mov qword ptr [rdx], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L318
  .L317:
  cmp rbx, 61
  jne .L319
  .L317x:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-304], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-320]
  mov qword ptr [rdx], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L320
  .L319:
  cmp rbx, 60
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-368], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-384]
  mov qword ptr [rdx], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L322
  .L321:
  cmp rbx, 59
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-424], rdx
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-432], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L324
  .L323:
  cmp rbx, 58
  jne .L325
  .L323x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L326
  .L325:
  cmp rbx, 57
  jne .L327
  .L325x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L328
  .L327:
  cmp rbx, 56
  jne .L329
  .L327x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L330
  .L329:
  cmp rbx, 55
  jne .L331
  .L329x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L332
  .L331:
  cmp rbx, 54
  jne .L333
  .L331x:
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-496], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-512]
  mov qword ptr [rdx], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L334
  .L333:
  cmp rbx, 53
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-560], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-576]
  mov qword ptr [rdx], rax
  mov rax, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L336
  .L335:
  cmp rbx, 52
  jne .L337
  .L335x:
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-624], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-616]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L338
  .L337:
  cmp rbx, 51
  jne .L339
  .L337x:
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-680], rdx
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-688], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-704]
  mov qword ptr [rdx], rax
  mov rax, [rbp-696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L340
  .L339:
  cmp rbx, 50
  jne .L341
  .L339x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L342
  .L341:
  cmp rbx, 49
  jne .L343
  .L341x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L344
  .L343:
  cmp rbx, 48
  jne .L345
  .L343x:
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-744], rdx
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-752], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-768]
  mov qword ptr [rdx], rax
  mov rax, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L346
  .L345:
  cmp rbx, 47
  jne .L347
  .L345x:
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-808], rdx
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-816], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-824], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-832]
  mov qword ptr [rdx], rax
  mov rax, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L348
  .L347:
  cmp rbx, 46
  jne .L349
  .L347x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L350
  .L349:
  cmp rbx, 45
  jne .L351
  .L349x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L352
  .L351:
  cmp rbx, 44
  jne .L353
  .L351x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L354
  .L353:
  cmp rbx, 43
  jne .L355
  .L353x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L356
  .L355:
  cmp rbx, 42
  jne .L357
  .L355x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L358
  .L357:
  cmp rbx, 41
  jne .L359
  .L357x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L360
  .L359:
  cmp rbx, 40
  jne .L361
  .L359x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L362
  .L361:
  cmp rbx, 39
  jne .L363
  .L361x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L364
  .L363:
  cmp rbx, 38
  jne .L365
  .L363x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L366
  .L365:
  cmp rbx, 37
  jne .L367
  .L365x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L368
  .L367:
  cmp rbx, 36
  jne .L369
  .L367x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L370
  .L369:
  cmp rbx, 35
  jne .L371
  .L369x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L372
  .L371:
  cmp rbx, 34
  jne .L373
  .L371x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L374
  .L373:
  cmp rbx, 33
  jne .L375
  .L373x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L376
  .L375:
  cmp rbx, 32
  jne .L377
  .L375x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L378
  .L377:
  cmp rbx, 31
  jne .L379
  .L377x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L380
  .L379:
  cmp rbx, 30
  jne .L381
  .L379x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L382
  .L381:
  cmp rbx, 29
  jne .L383
  .L381x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L384
  .L383:
  cmp rbx, 28
  jne .L385
  .L383x:
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-864], rdx
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-872], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-864]
  mov rdx, [rbp-888]
  mov qword ptr [rdx], rax
  mov rax, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-896], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L386
  .L385:
  cmp rbx, 27
  jne .L387
  .L385x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-920], rdx
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-928], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-936], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-944], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-944]
  mov qword ptr [rdx], rax
  mov rax, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-952], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L388
  .L387:
  cmp rbx, 26
  jne .L389
  .L387x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L390
  .L389:
  cmp rbx, 25
  jne .L391
  .L389x:
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-976], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-984], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-976]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx], rax
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L392
  .L391:
  cmp rbx, 24
  jne .L393
  .L391x:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-1032], rdx
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-1040], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1032]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1064], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1064]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L394
  .L393:
  cmp rbx, 23
  jne .L395
  .L393x:
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1088], rdx
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-1096], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-1088]
  mov rdx, [rbp-1112]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L396
  .L395:
  cmp rbx, 22
  jne .L397
  .L395x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L398
  .L397:
  cmp rbx, 21
  jne .L399
  .L397x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L400
  .L399:
  cmp rbx, 20
  jne .L401
  .L399x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  cmp rbx, 19
  jne .L403
  .L401x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L404
  .L403:
  cmp rbx, 18
  jne .L405
  .L403x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L406
  .L405:
  cmp rbx, 17
  jne .L407
  .L405x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L408
  .L407:
  cmp rbx, 16
  jne .L409
  .L407x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L410
  .L409:
  cmp rbx, 15
  jne .L411
  .L409x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L412
  .L411:
  cmp rbx, 14
  jne .L413
  .L411x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L414
  .L413:
  cmp rbx, 13
  jne .L415
  .L413x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L416
  .L415:
  cmp rbx, 12
  jne .L417
  .L415x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L418
  .L417:
  cmp rbx, 11
  jne .L419
  .L417x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L420
  .L419:
  cmp rbx, 10
  jne .L421
  .L419x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L422
  .L421:
  cmp rbx, 9
  jne .L423
  .L421x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L424
  .L423:
  cmp rbx, 8
  jne .L425
  .L423x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L426
  .L425:
  cmp rbx, 7
  jne .L427
  .L425x:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1144], rdx
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-1152], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1176], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L428
  .L427:
  cmp rbx, 6
  jne .L429
  .L427x:
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-1192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1208], rdx
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-1216], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L430
  .L429:
  cmp rbx, 5
  jne .L431
  .L429x:
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1272], rdx
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-1280], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-1272]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L432
  .L431:
  cmp rbx, 4
  jne .L433
  .L431x:
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-1320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1336], rdx
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-1344], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-1336]
  mov rdx, [rbp-1360]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1368], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L434
  .L433:
  cmp rbx, 3
  jne .L435
  .L433x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L436
  .L435:
  cmp rbx, 2
  jne .L437
  .L435x:
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1400], rdx
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-1408], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1416], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1424]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L438
  .L437:
  cmp rbx, 1
  jne .L439
  .L437x:
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-1448], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1464], rdx
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-1472], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rax, [rbp-1464]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L440
  .L439:
  test rbx, rbx
  jne .L441
  .L439x:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1528], rdx
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1536], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1544], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1552], rax
  mov rax, [rbp-1528]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1560], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L442
  .L441:
  call rt_trap_impossible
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
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  .L38:
  jmp .L36
  .L35:
  call rt_trap_impossible
  .L36:
  .L2:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs:
  mov rax, 7164
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L443:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 9
  jne .L444
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-88], rdx
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L445
  .L444:
  cmp rbx, 8
  jne .L446
  .L444x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-184]
  mov qword ptr [rdx], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L447
  .L446:
  cmp rbx, 7
  jne .L448
  .L446x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  mov rax, 0
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-256], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-280], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-376], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L449
  .L448:
  cmp rbx, 6
  jne .L450
  .L448x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-464], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-504], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-528], rdx
  mov rax, 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-584], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-608]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-624], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L451
  .L450:
  cmp rbx, 5
  jne .L452
  .L450x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-704], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-712], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-736], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-752], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-776], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-856], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-872], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-880], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-896], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-936], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-944]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-960], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-1008], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1016], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1040], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1008]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1040]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1056], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L453
  .L452:
  cmp rbx, 4
  jne .L454
  .L452x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1176], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1192], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1216], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1232], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1256], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-1264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1296], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1320], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1360], rdx
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1376], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1400], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1400]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1416], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1176]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L455
  .L454:
  cmp rbx, 3
  jne .L456
  .L454x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1504], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-1512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1520], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-1528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1544], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1544]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1560], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1504]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L457
  .L456:
  cmp rbx, 2
  jne .L458
  .L456x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1600], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1608], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1632], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1656], rdx
  call rt_alloc32
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1672], rdx
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1680], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1704], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L459
  .L458:
  cmp rbx, 1
  jne .L460
  .L458x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1760], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1768], rax
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1776], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1784], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1808], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1808]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1824], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1848], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L461
  .L460:
  test rbx, rbx
  jne .L462
  .L460x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1864], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1888], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1912], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1912]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1928], rdx
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1944], rax
  mov rax, 1
  mov qword ptr [rbp-1952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1968], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1968]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1984], rdx
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-1992], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2000], rax
  mov rax, 1
  mov qword ptr [rbp-2008], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2008]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2024], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2024]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2040], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2048]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2064], rdx
  call rt_alloc32
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2080], rdx
  call rt_alloc32
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2096], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L463
  .L462:
  call rt_trap_impossible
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNoWrap
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNoWrap:
  mov rax, 7165
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L464:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L465
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L466
  .L465:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
  .L466:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNormalized
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNormalized:
  mov rax, 7166
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L467:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L468
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-184], rax
  mov rax, 1
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-224], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L469
  .L468:
  cmp qword ptr [rbp-48], 1
  jne .L470
  .L468x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-376], rax
  mov rax, 1
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-416], rdx
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-424], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-432], rax
  mov rax, 1
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-472], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L471
  .L470:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
  .L471:
  .L469:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv:
  mov rax, 7167
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L472:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  call rt_div
  mov rbx, rax
  mov rax, [rbp-16]
  mov r11, rbx
  mov r10, [rbp-24]
  imul r11, r10
  sub rax, r11
  shl rax, 1
  sar rax, 1
  test rax, rax
  jne .L473
  mov rax, rbx
  jmp .L474
  .L473:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L474:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift:
  mov rax, 7168
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], rdi
  mov r15, rsi
  mov rbx, rdx
  mov r14, rcx
  mov r13, r8
  mov r12, r9
  mov rax, [rbp+64]
  mov qword ptr [rbp-64], rax
  .L475:
  mov rax, [rbp-16]
  test rax, rax
  jg .L476
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L477
  .L476:
  mov qword ptr [rbp-72], r14
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-80], rax
  mov rdi, r14
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L478
  mov rax, 1
  jmp .L479x
  .L478:
  mov qword ptr [rbp-88], r13
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-96], rax
  mov rdi, r13
  mov rsi, rax
  call rt_gt_int
  .L479:
  test rax, rax
  je .L480
  .L479x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L481
  .L480:
  mov rax, r13
  imul rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, r14
  imul rax, rbx
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, r12
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-112]
  mov rsi, rax
  call rt_add
  mov qword ptr [rbp-128], rax
  mov rdi, rax
  mov rsi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  call rt_gt_int
  test rax, rax
  je .L482
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L483
  .L482:
  mov rax, [rbp-104]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov rsi, r12
  call rt_div
  mov qword ptr [rbp-144], rax
  mov r11, r12
  mov rdi, rax
  mov rsi, r11
  call rt_mul
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_sub
  mov qword ptr [rbp-168], rax
  test rax, rax
  jne .L484
  mov rax, 0
  jmp .L485
  .L484:
  mov rax, r12
  mov r11, [rbp-168]
  mov qword ptr [rbp-168], 0
  sub rax, r11
  shl rax, 1
  sar rax, 1
  .L485:
  mov qword ptr [rbp-176], rax
  xor rax, rax
  mov r11, [rbp-176]
  mov r10, 4
  mov r8, rbx
  imul r10, r8
  shl r10, 1
  sar r10, 1
  cmp r11, r10
  setle al
  test rax, rax
  je .L486
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-16], rax
  mov rax, r15
  add rax, 1
  mov qword ptr [rbp-184], rax
  mov rax, 2
  imul rax, rbx
  shl rax, 1
  sar rax, 1
  mov rbx, rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-192], rax
  mov rax, r15
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-184]
  mov r15, rax
  jmp .L475
  .L486:
  mov rax, [rbp-16]
  sub rax, 1
  mov qword ptr [rbp-16], rax
  add r15, 1
  mov rax, 2
  imul rax, rbx
  shl rax, 1
  sar rax, 1
  mov rbx, rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], rax
  jmp .L475
  .L483:
  .L481:
  .L477:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedMagicOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedMagicOf:
  mov rax, 7169
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L488:
  cmp rbx, 5
  jge .L489
  .L488x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L490
  .L489:
  mov rdi, 4611686018427387903
  mov rsi, rbx
  call rt_div
  mov r14, rax
  mov rax, 4611686018427387903
  mov r11, r14
  imul r11, rbx
  sub rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-32], rax
  mov rax, 4
  mov r11, [rbp-32]
  imul rax, r11
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  mov rsi, rbx
  call rt_div
  mov r13, rax
  mov rax, [rbp-40]
  mov r11, r13
  imul r11, rbx
  sub rax, r11
  shl rax, 1
  sar rax, 1
  add rax, 4
  shl rax, 1
  sar rax, 1
  mov r12, rax
  cmp rax, rbx
  jl .L491
  mov rax, 4
  imul rax, r14
  add rax, r13
  add rax, 1
  shl rax, 1
  sar rax, 1
  jmp .L492
  .L491:
  mov rax, 4
  imul rax, r14
  add rax, r13
  shl rax, 1
  sar rax, 1
  .L492:
  mov qword ptr [rbp-72], rax
  cmp r12, rbx
  jl .L493
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L494
  .L493:
  mov rax, r12
  .L494:
  mov qword ptr [rbp-80], rax
  mov rax, 32
  mov qword ptr [rbp-88], rax
  mov rax, 0
  mov qword ptr [rbp-96], rax
  mov rax, 1
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-120], rax
  mov r11, rbx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  sub rsp, 8
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, r11
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift
  add rsp, 16
  .L490:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift:
  mov rax, 7170
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-16], 0
  mov r13, rdi
  mov rbx, rsi
  mov r12, rdx
  .L495:
  test r13, r13
  jg .L496
  .L495x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L497
  .L496:
  cmp rbx, 1
  jne .L498
  .L496x:
  mov rax, r12
  shl rax, 1
  sar rax, 1
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L499
  .L498:
  mov rax, rbx
  mov r11, rbx
  test r11, r11
  lea r10, [r11+1]
  cmovns r10, r11
  sar r10, 1
  lea r10, [r10+r10*1]
  sub rax, r10
  shl rax, 1
  sar rax, 1
  test rax, rax
  jne .L500
  sub r13, 1
  mov rax, rbx
  test rax, rax
  lea r11, [rax+1]
  cmovns r11, rax
  sar r11, 1
  mov rbx, r11
  add r12, 1
  jmp .L495
  .L500:
  lea rax, [rip + rt_zero_ctor]
  .L501:
  .L499:
  .L497:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_divPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_divPlanOf:
  mov rax, 7171
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L502:
  test rbx, rbx
  jne .L503
  .L502x:
  mov rax, 1
  jmp .L504x
  .L503:
  xor rax, rax
  cmp rbx, -1
  sete al
  .L504:
  test rax, rax
  je .L505
  .L504x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L506
  .L505:
  test rbx, rbx
  jge .L507
  .L505x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L508
  .L507:
  cmp rbx, 2147483647
  jle .L509
  .L507x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L510
  .L509:
  mov rdi, 64
  mov rsi, rbx
  mov rdx, 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L511
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L512
  .L511:
  cmp qword ptr [rbp-32], 0
  jne .L513
  .L511x:
  mov rdi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedMagicOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L515
  mov rdx, [rbp-80]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov qword ptr [rbp-104], rbx
  mov rdi, rax
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_firstOf
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  call vuna_Base_x46_Data_x46_Tuple_x46_Ops_x46_secondOf
  mov qword ptr [rbp-120], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov qword ptr [rdx+8], rbx
  mov rax, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L516
  .L515:
  cmp qword ptr [rbp-88], 0
  jne .L517
  .L515x:
  mov qword ptr [rbp-152], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rdx+8], rbx
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L518
  .L517:
  call rt_trap_impossible
  .L518:
  .L516:
  jmp .L514
  .L513:
  call rt_trap_impossible
  .L514:
  .L512:
  .L510:
  .L508:
  .L506:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_branchInverse
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_branchInverse:
  mov rax, 7172
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L519:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L520
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L521
  .L520:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L522
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L523
  .L522:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L524
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L525
  .L524:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L526
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L527
  .L526:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L528
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L529
  .L528:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L530
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L531
  .L530:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L532
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L533
  .L532:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L534
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L535
  .L534:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L536
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L537
  .L536:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L538
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L539
  .L538:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L540
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L541
  .L540:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L542
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L543
  .L542:
  lea rax, [rip + rt_zero_ctor]
  .L543:
  .L541:
  .L539:
  .L537:
  .L535:
  .L533:
  .L531:
  .L529:
  .L527:
  .L525:
  .L523:
  .L521:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt:
  mov rax, 7173
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L544:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 47
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov qword ptr [rbp-112], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-160], rax
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-176], rdx
  mov rax, 1
  mov qword ptr [rbp-184], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-216], rdx
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-224], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-280], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmp:
  mov rax, 7174
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L545:
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt:
  mov rax, 7175
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L546:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 47
  mov rax, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 18
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-152], rax
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-168], rdx
  mov rax, 1
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-272], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmp:
  mov rax, 7176
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov rdi, 0
  mov rsi, 1
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrsAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrsAt:
  mov rax, 7177
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L547:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L548
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-72], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L549
  .L548:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L550
  mov rdi, r12
  mov rsi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L551
  .L550:
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L552
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-160], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L553
  .L552:
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L554
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-216], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L555
  .L554:
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L556
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_63]
  mov qword ptr [rbp-272], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L557
  .L556:
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L558
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_65]
  mov qword ptr [rbp-328], rax
  mov rdi, r11
  mov rsi, r10
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L559
  .L558:
  lea rax, [rip + rt_zero_ctor]
  .L559:
  .L557:
  .L555:
  .L553:
  .L551:
  .L549:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrs:
  mov rax, 7178
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L560:
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrsAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg:
  mov rax, 7179
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L561:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L562
  mov rax, 1
  jmp .L563
  .L562:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L563:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch:
  mov rax, 7180
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L564:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L565
  mov rax, 1
  jmp .L566x
  .L565:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, rdx
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L566:
  test rax, rax
  je .L567
  .L566x:
  mov rax, 1
  jmp .L568
  .L567:
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L568:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled:
  mov rax, 7181
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L569:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 56
  jne .L570
  mov rax, 1
  jmp .L571
  .L570:
  cmp rbx, 62
  jne .L572
  .L570x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L573
  .L572:
  cmp rbx, 37
  jne .L574
  .L572x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L575
  .L574:
  cmp rbx, 36
  jne .L576
  .L574x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L577
  .L576:
  cmp rbx, 35
  jne .L578
  .L576x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L579
  .L578:
  mov rax, 0
  .L579:
  .L577:
  .L575:
  .L573:
  .L571:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg:
  mov rax, 7182
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L580:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L581
  mov rax, [rbp-24]
  jmp .L582
  .L581:
  mov rax, [rbp-32]
  .L582:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead:
  mov rax, 7183
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L583:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L584
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-56]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-96], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L585
  .L584:
  cmp rbx, 3
  jne .L586
  .L584x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-112]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-152], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L587
  .L586:
  cmp rbx, 2
  jne .L588
  .L586x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L589
  .L588:
  test rbx, rbx
  jne .L590
  .L588x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L591
  .L590:
  mov rax, [rbp-32]
  .L591:
  .L589:
  .L587:
  .L585:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg:
  mov rax, 7184
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1616
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L592:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 32
  jne .L593
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 32
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L594
  .L593:
  cmp rbx, 31
  jne .L595
  .L593x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 31
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L596
  .L595:
  cmp rbx, 30
  jne .L597
  .L595x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 30
  mov rax, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L598
  .L597:
  cmp rbx, 16
  jne .L599
  .L597x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-136]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L600
  .L599:
  cmp rbx, 15
  jne .L601
  .L599x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-184], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-192], rax
  call rt_alloc32
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L602
  .L601:
  cmp rbx, 14
  jne .L603
  .L601x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L604
  .L603:
  cmp rbx, 12
  jne .L605
  .L603x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L606
  .L605:
  cmp rbx, 11
  jne .L607
  .L605x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L608
  .L607:
  cmp rbx, 10
  jne .L609
  .L607x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L610
  .L609:
  cmp rbx, 9
  jne .L611
  .L609x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L612
  .L611:
  cmp rbx, 8
  jne .L613
  .L611x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-368]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov rax, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L614
  .L613:
  cmp rbx, 7
  jne .L615
  .L613x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-400]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-408]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-424], rax
  call rt_alloc32
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov rax, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L616
  .L615:
  cmp rbx, 6
  jne .L617
  .L615x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-440]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-448]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, [rbp-456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L618
  .L617:
  cmp rbx, 5
  jne .L619
  .L617x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-488], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-480]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-488]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L620
  .L619:
  cmp rbx, 4
  jne .L621
  .L619x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L622
  .L621:
  cmp rbx, 3
  jne .L623
  .L621x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-560]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-568]
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L624
  .L623:
  cmp rbx, 2
  jne .L625
  .L623x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-600]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-608]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L626
  .L625:
  cmp rbx, 1
  jne .L627
  .L625x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-648]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L628
  .L627:
  cmp rbx, 62
  jne .L629
  .L627x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L630
  .L629:
  cmp rbx, 40
  jne .L631
  .L629x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L632
  .L631:
  cmp rbx, 37
  jne .L633
  .L631x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 37
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L634
  .L633:
  cmp rbx, 49
  jne .L635
  .L633x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-760], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-768], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-768]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-792], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 49
  mov rax, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L636
  .L635:
  cmp rbx, 52
  jne .L637
  .L635x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-832], rax
  mov rax, [rbp-816]
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-824]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-848], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-848]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L638
  .L637:
  cmp rbx, 54
  jne .L639
  .L637x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-864]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-880], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L640
  .L639:
  cmp rbx, 55
  jne .L641
  .L639x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-920], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-912]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 55
  mov rax, [rbp-920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L642
  .L641:
  cmp rbx, 44
  jne .L643
  .L641x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-944]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-952]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 44
  mov rax, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L644
  .L643:
  cmp rbx, 43
  jne .L645
  .L643x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-984]
  mov qword ptr [rbp-1000], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-992]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L646
  .L645:
  cmp rbx, 42
  jne .L647
  .L645x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1024]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L648
  .L647:
  cmp rbx, 41
  jne .L649
  .L647x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1072], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1072]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L650
  .L649:
  cmp rbx, 58
  jne .L651
  .L649x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 58
  mov rax, [rbp-1112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L652
  .L651:
  cmp rbx, 28
  jne .L653
  .L651x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 28
  mov rax, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L654
  .L653:
  cmp rbx, 53
  jne .L655
  .L653x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L656
  .L655:
  cmp rbx, 21
  jne .L657
  .L655x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1184], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1192], rax
  mov rax, [rdx+32]
  mov qword ptr [rbp-1200], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1184]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1192]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1232], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1224]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1232]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L658
  .L657:
  cmp rbx, 20
  jne .L659
  .L657x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1256], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1264], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1256]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1288], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L660
  .L659:
  cmp rbx, 25
  jne .L661
  .L659x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1304], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1312], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1320], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1344], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1344]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L662
  .L661:
  cmp rbx, 17
  jne .L663
  .L661x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1368]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov rax, [rbp-1376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L664
  .L663:
  test rbx, rbx
  jne .L665
  .L663x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1408], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1400]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1416], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1408]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L666
  .L665:
  cmp rbx, 23
  jne .L667
  .L665x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1440], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1448], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-1456], rax
  mov rax, [rbp-1440]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1456]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1480], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1480]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L668
  .L667:
  cmp rbx, 22
  jne .L669
  .L667x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1496], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1504]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L670
  .L669:
  cmp rbx, 24
  jne .L671
  .L669x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1536], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1536]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1544]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L672
  .L671:
  cmp rbx, 26
  jne .L673
  .L671x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1576], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-1584], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1576]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1592], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1584]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1600], rax
  call rt_alloc32
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L674
  .L673:
  mov rax, [rbp-32]
  .L674:
  .L672:
  .L670:
  .L668:
  .L666:
  .L664:
  .L662:
  .L660:
  .L658:
  .L656:
  .L654:
  .L652:
  .L650:
  .L648:
  .L646:
  .L644:
  .L642:
  .L640:
  .L638:
  .L636:
  .L634:
  .L632:
  .L630:
  .L628:
  .L626:
  .L624:
  .L622:
  .L620:
  .L618:
  .L616:
  .L614:
  .L612:
  .L610:
  .L608:
  .L606:
  .L604:
  .L602:
  .L600:
  .L598:
  .L596:
  .L594:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp:
  mov rax, 7185
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L675:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 22
  jne .L676
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L678
  mov rax, 1
  jmp .L679x
  .L678:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L679:
  test rax, rax
  je .L680
  .L679x:
  mov rax, 1
  jmp .L681
  .L680:
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L681:
  jmp .L677
  .L676:
  cmp qword ptr [rbp-32], 23
  jne .L682
  .L676x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L684
  mov rax, 1
  jmp .L685x
  .L684:
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  .L685:
  test rax, rax
  je .L686
  .L685x:
  mov rax, 1
  jmp .L687
  .L686:
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L687:
  jmp .L683
  .L682:
  mov rax, 0
  .L683:
  .L677:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc:
  mov rax, 7186
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L688:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L689
  mov rax, 1
  jmp .L690x
  .L689:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L690:
  test rax, rax
  je .L691
  .L690x:
  mov rax, 1
  jmp .L692x
  .L691:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L692:
  test rax, rax
  je .L693
  .L692x:
  mov rax, 1
  jmp .L694x
  .L693:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_67]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L694:
  test rax, rax
  je .L695
  .L694x:
  mov rax, 1
  jmp .L696x
  .L695:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L696:
  test rax, rax
  je .L697
  .L696x:
  mov rax, 1
  jmp .L698
  .L697:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L698:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc:
  mov rax, 7187
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L699:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L700
  mov rax, 1
  jmp .L701x
  .L700:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L701:
  test rax, rax
  je .L702
  .L701x:
  mov rax, 1
  jmp .L703x
  .L702:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L703:
  test rax, rax
  je .L704
  .L703x:
  mov rax, 1
  jmp .L705x
  .L704:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_67]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L705:
  test rax, rax
  je .L706
  .L705x:
  mov rax, 1
  jmp .L707x
  .L706:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L707:
  test rax, rax
  je .L708
  .L707x:
  mov rax, 1
  jmp .L709x
  .L708:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L709:
  test rax, rax
  je .L710
  .L709x:
  mov rax, 1
  jmp .L711x
  .L710:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L711:
  test rax, rax
  je .L712
  .L711x:
  mov rax, 1
  jmp .L713x
  .L712:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L713:
  test rax, rax
  je .L714
  .L713x:
  mov rax, 1
  jmp .L715x
  .L714:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L715:
  test rax, rax
  je .L716
  .L715x:
  mov rax, 1
  jmp .L717
  .L716:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L717:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp:
  mov rax, 7188
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L718:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L719
  mov rax, 1
  jmp .L720x
  .L719:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L720:
  test rax, rax
  je .L721
  .L720x:
  mov rax, 1
  jmp .L722x
  .L721:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L722:
  test rax, rax
  je .L723
  .L722x:
  mov rax, 1
  jmp .L724x
  .L723:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L724:
  test rax, rax
  je .L725
  .L724x:
  mov rax, 1
  jmp .L726
  .L725:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L726:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor:
  mov rax, 7189
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L727:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 22
  jne .L728
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L730
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
  .L730:
  mov rax, 0
  .L731:
  jmp .L729
  .L728:
  cmp qword ptr [rbp-40], 23
  jne .L732
  .L728x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L734
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
  .L734:
  mov rax, 0
  .L735:
  jmp .L733
  .L732:
  mov rax, 0
  .L733:
  .L729:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe:
  mov rax, 7190
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L736:
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor
  test rax, rax
  je .L737
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp
  test rax, rax
  je .L739
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc
  jmp .L740
  .L739:
  mov rax, 0
  .L740:
  test rax, rax
  je .L741
  .L740x:
  mov rax, 1
  jmp .L742
  .L741:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc
  .L742:
  jmp .L738
  .L737:
  mov rax, 0
  .L738:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests:
  mov rax, 7191
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 752
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L743:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L744
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L746
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 26
  jne .L748
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 1
  jne .L750
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 38
  jne .L752
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L754
  mov rdi, [rbp-176]
  mov rsi, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
  jmp .L755
  .L754:
  mov rax, 0
  .L755:
  test rax, rax
  je .L756
  .L755x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-200], rax
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-208], rax
  call rt_alloc32
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-152]
  mov qword ptr [rbp-152], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L757
  .L756:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L757:
  jmp .L753
  .L752:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L753:
  jmp .L751
  .L750:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L751:
  jmp .L749
  .L748:
  cmp qword ptr [rbp-104], 35
  jne .L758
  .L748x:
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L760
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 26
  jne .L762
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-416], rax
  cmp qword ptr [rbp-416], 1
  jne .L764
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 38
  jne .L766
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L768
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-336]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Core_x46_not
  jmp .L769
  .L768:
  mov rax, 0
  .L769:
  test rax, rax
  je .L770
  .L769x:
  mov rdi, [rbp-456]
  mov rsi, [rbp-48]
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
  jmp .L771
  .L770:
  mov rax, 0
  .L771:
  test rax, rax
  je .L772
  .L771x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-480], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 35
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-496], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-520], rax
  call rt_alloc32
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-528], 0
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-432]
  mov qword ptr [rbp-432], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-552], 0
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-576], rax
  call rt_alloc32
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L773
  .L772:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L773:
  jmp .L767
  .L766:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov qword ptr [rbp-616], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L767:
  jmp .L765
  .L764:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L765:
  jmp .L763
  .L762:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-664]
  mov qword ptr [rbp-664], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L763:
  jmp .L761
  .L760:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L761:
  jmp .L759
  .L758:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L759:
  .L749:
  jmp .L747
  .L746:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov rsi, [rbp-56]
  mov qword ptr [rbp-56], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L747:
  jmp .L745
  .L744:
  cmp qword ptr [rbp-40], 0
  jne .L774
  .L744x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L775
  .L774:
  call rt_trap_impossible
  .L775:
  .L745:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable:
  mov rax, 7192
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L776:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L777
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 61
  jne .L779
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L780
  .L779:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L776
  .L780:
  jmp .L778
  .L777:
  cmp qword ptr [rbp-32], 0
  jne .L781
  .L777x:
  mov rax, 0
  jmp .L782
  .L781:
  call rt_trap_impossible
  .L782:
  .L778:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor:
  mov rax, 7193
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L783:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 23
  jne .L784
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L786
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L788
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L790
  mov rdx, [rbp-96]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L792
  mov rax, 1
  jmp .L793
  .L792:
  mov rax, 0
  .L793:
  jmp .L791
  .L790:
  mov rax, 0
  .L791:
  jmp .L789
  .L788:
  mov rax, 0
  .L789:
  jmp .L787
  .L786:
  mov rax, 0
  .L787:
  jmp .L785
  .L784:
  mov rax, 0
  .L785:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved:
  mov rax, 7194
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L794:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 11
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L795
  mov rax, 1
  jmp .L796x
  .L795:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 12
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L796:
  test rax, rax
  je .L797
  .L796x:
  mov rax, 1
  jmp .L798x
  .L797:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 13
  mov rax, rdx
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L798:
  test rax, rax
  je .L799
  .L798x:
  mov rax, 1
  jmp .L800x
  .L799:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 14
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L800:
  test rax, rax
  je .L801
  .L800x:
  mov rax, 1
  jmp .L802
  .L801:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 15
  mov rax, rdx
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L802:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk:
  mov rax, 7195
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L803:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  call rt_alloc16
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov rax, rdx
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-48], rax
  mov rdi, rax
  call vuna_Core_x46_not
  test rax, rax
  je .L804
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov rax, rdx
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-80], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L805
  .L804:
  mov rax, 0
  .L805:
  test rax, rax
  je .L806
  .L805x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov rax, rdx
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-112], rax
  mov rdi, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Core_x46_not
  .L806:
  mov rax, 0
  .L807:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy:
  mov rax, 7196
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 1312
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-440], 0
  mov qword ptr [rbp-392], 0
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-304], 0
  mov qword ptr [rbp-240], 0
  mov qword ptr [rbp-232], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-16], rdi
  .L808:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L809
  lea rax, [rip + rt_zero_ctor]
  jmp .L810
  .L809:
  cmp qword ptr [rbp-32], 1
  jne .L811
  .L809x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L813
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L815
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L817
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L819
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-160], rax
  cmp qword ptr [rbp-160], 1
  jne .L821
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 24
  jne .L823
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-208], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L825
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L827
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L829
  mov rdx, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 1
  jne .L831
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L833
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L835
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 62
  jne .L837
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 4
  jne .L839
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L841
  mov rax, [rbp-432]
  cmp rax, 8
  jne .L843
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk
  test rax, rax
  je .L845
  mov rax, [rbp-144]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-464], 0
  mov qword ptr [rbp-472], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-504], 0
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-520], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-528], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-544], rax
  mov rax, 8
  mov qword ptr [rbp-552], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-584], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rbp-584], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-600], 0
  mov qword ptr [rbp-608], rax
  call rt_alloc32
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-616], 0
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-632], 0
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L846
  .L845:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  mov qword ptr [rbp-712], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-728], 0
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-768], 0
  mov qword ptr [rbp-776], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-800], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-808], rax
  mov rax, 8
  mov qword ptr [rbp-816], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-800]
  mov qword ptr [rbp-800], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 62
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-368]
  mov qword ptr [rbp-368], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-864], 0
  mov qword ptr [rbp-872], rax
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-880], 0
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  mov qword ptr [rbp-904], rax
  call rt_alloc32
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L846:
  jmp .L844
  .L843:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-936], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-944], rax
  call rt_alloc32
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L844:
  jmp .L842
  .L841:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L842:
  jmp .L840
  .L839:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-984], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L840:
  jmp .L838
  .L837:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L838:
  jmp .L836
  .L835:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L836:
  jmp .L834
  .L833:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L834:
  jmp .L832
  .L831:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L832:
  jmp .L830
  .L829:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L830:
  jmp .L828
  .L827:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L828:
  jmp .L826
  .L825:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L826:
  jmp .L824
  .L823:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L824:
  jmp .L822
  .L821:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L822:
  jmp .L820
  .L819:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L820:
  jmp .L818
  .L817:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1248], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1256], rax
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L818:
  jmp .L816
  .L815:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L816:
  jmp .L814
  .L813:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-1304], rax
  call rt_alloc32
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L814:
  jmp .L812
  .L811:
  call rt_trap_impossible
  .L812:
  .L810:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo:
  mov rax, 7197
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L847:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L848
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 35
  jne .L850
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  je .L852
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L853
  .L852:
  mov rax, 0
  .L853:
  test rax, rax
  je .L854
  .L853x:
  mov rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L847
  .L854:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-104], rax
  mov rax, 0
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rdx, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L855:
  jmp .L851
  .L850:
  cmp qword ptr [rbp-80], 63
  jne .L856
  .L850x:
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-160], rax
  mov rdi, rbx
  mov rsi, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L857
  .L856:
  test rbx, rbx
  je .L858
  .L856x:
  mov rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L847
  .L858:
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 36
  jne .L860
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-208], rax
  mov rax, 1
  mov qword ptr [rbp-216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, rax
  mov qword ptr [rbp-232], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L861
  .L860:
  cmp qword ptr [rbp-192], 37
  jne .L862
  .L860x:
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-264], rax
  mov rax, 1
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-280], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rdx, rax
  mov qword ptr [rbp-288], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L863
  .L862:
  cmp qword ptr [rbp-192], 56
  jne .L864
  .L862x:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-312], rax
  mov rax, 1
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-328], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, rax
  mov qword ptr [rbp-336], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L865
  .L864:
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-360], rax
  mov rax, 0
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-368]
  mov rsi, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, rax
  mov qword ptr [rbp-384], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L865:
  .L863:
  .L861:
  .L859:
  .L857:
  .L851:
  jmp .L849
  .L848:
  cmp qword ptr [rbp-48], 0
  jne .L866
  .L848x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L867
  .L866:
  call rt_trap_impossible
  .L867:
  .L849:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget:
  mov rax, 7198
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L868:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 61
  jne .L869
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-56], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-48]
  mov qword ptr [rbp-72], rax
  mov rax, 1
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-56]
  mov rsi, [rbp-64]
  mov rdx, [rbp-72]
  mov rcx, [rbp-80]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L869:
  cmp rbx, 19
  jne .L871
  .L869x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-104], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-112], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rax, 1
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov rdx, [rbp-128]
  mov rcx, [rbp-136]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L871:
  cmp rbx, 38
  jne .L873
  .L871x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-168], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-160]
  mov qword ptr [rbp-184], rax
  mov rax, 1
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-168]
  mov rsi, [rbp-176]
  mov rdx, [rbp-184]
  mov rcx, [rbp-192]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L873:
  cmp rbx, 36
  jne .L875
  .L873x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rax, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov qword ptr [rbp-216], rax
  mov rax, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov qword ptr [rbp-224], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-232], rax
  mov rax, 1
  mov qword ptr [rbp-240], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-216]
  mov rsi, [rbp-224]
  mov rdx, [rbp-232]
  mov rcx, [rbp-240]
  mov r8, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Base_x46_Container_x46_HashMap_x46_insert
  .L875:
  mov rax, [rbp-24]
  .L876:
  .L874:
  .L872:
  .L870:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam878
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam878:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rdx
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets:
  mov rax, 7199
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L877:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam878_2]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Container_x46_HashMap_x46_ofNames
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-40]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Base_x46_Data_x46_List_x46_foldl
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachable
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachable:
  mov rax, 7200
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L879:
  mov rax, 0
  mov qword ptr [rbp-24], rax
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdi, [rbp-24]
  mov rsi, [rbp-32]
  mov rdx, rax
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32:
  mov rax, 7201
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L880:
  mov rax, rdi
  cmp rax, -2147483648
  jl .L881
  xor rax, rax
  cmp rdi, 2147483647
  setle al
  jmp .L882
  .L881:
  mov rax, 0
  .L882:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf:
  mov rax, 7202
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L883:
  cmp rbx, 2
  jne .L884
  .L883x:
  mov rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L885
  .L884:
  cmp rbx, 3
  jne .L886
  .L884x:
  mov rax, 2
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L887
  .L886:
  cmp rbx, 5
  jne .L888
  .L886x:
  mov rax, 4
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L889
  .L888:
  cmp rbx, 9
  jne .L890
  .L888x:
  mov rax, 8
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L891
  .L890:
  lea rax, [rip + rt_zero_ctor]
  .L891:
  .L889:
  .L887:
  .L885:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary:
  mov rax, 7203
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L892:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 56
  jne .L893
  mov rax, 1
  jmp .L894
  .L893:
  cmp rbx, 38
  jne .L895
  .L893x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L896
  .L895:
  cmp rbx, 62
  jne .L897
  .L895x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L898
  .L897:
  cmp rbx, 37
  jne .L899
  .L897x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L900
  .L899:
  cmp rbx, 36
  jne .L901
  .L899x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L902
  .L901:
  cmp rbx, 35
  jne .L903
  .L901x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L904
  .L903:
  mov rax, 0
  .L904:
  .L902:
  .L900:
  .L898:
  .L896:
  .L894:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg:
  mov rax, 7204
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L905:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L906
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L907
  .L906:
  cmp rbx, 1
  jne .L908
  .L906x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L909
  .L908:
  cmp rbx, 4
  jne .L910
  .L908x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L912
  mov rax, 1
  jmp .L913
  .L912:
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L913:
  jmp .L911
  .L910:
  cmp rbx, 3
  jne .L914
  .L910x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L916
  mov rax, 1
  jmp .L917
  .L916:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L917:
  jmp .L915
  .L914:
  cmp rbx, 2
  jne .L918
  .L914x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L918:
  test rbx, rbx
  jne .L920
  .L918x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L920:
  call rt_trap_impossible
  .L921:
  .L919:
  .L915:
  .L911:
  .L909:
  .L907:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg:
  mov rax, 7205
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 944
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L922:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 55
  jne .L923
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L923:
  cmp rbx, 43
  jne .L925
  .L923x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L925:
  cmp rbx, 42
  jne .L927
  .L925x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L927:
  cmp rbx, 53
  jne .L929
  .L927x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L929:
  cmp rbx, 49
  jne .L931
  .L929x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L931:
  cmp rbx, 52
  jne .L933
  .L931x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L933:
  cmp rbx, 41
  jne .L935
  .L933x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L935:
  cmp rbx, 58
  jne .L937
  .L935x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L937:
  cmp rbx, 40
  jne .L939
  .L937x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L939:
  cmp rbx, 62
  jne .L941
  .L939x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L941:
  cmp rbx, 37
  jne .L943
  .L941x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L943:
  cmp rbx, 34
  jne .L945
  .L943x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-200], rax
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L947
  mov rax, 1
  jmp .L948x
  .L947:
  mov rax, [rbp-16]
  mov qword ptr [rbp-224], rax
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-224]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L948:
  test rax, rax
  je .L949
  .L948x:
  mov rax, 1
  jmp .L950
  .L949:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L950:
  jmp .L946
  .L945:
  cmp rbx, 33
  jne .L951
  .L945x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-272], rax
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L953
  mov rax, 1
  jmp .L954x
  .L953:
  mov rax, [rbp-16]
  mov qword ptr [rbp-296], rax
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L954:
  test rax, rax
  je .L955
  .L954x:
  mov rax, 1
  jmp .L956
  .L955:
  mov rax, [rbp-16]
  mov qword ptr [rbp-320], rax
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-336], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L956:
  jmp .L952
  .L951:
  cmp rbx, 32
  jne .L957
  .L951x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L959
  mov rax, 1
  jmp .L960
  .L959:
  mov rax, [rbp-16]
  mov qword ptr [rbp-352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L960:
  jmp .L958
  .L957:
  cmp rbx, 31
  jne .L961
  .L957x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L963
  mov rax, 1
  jmp .L964x
  .L963:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L964:
  test rax, rax
  je .L965
  .L964x:
  mov rax, 1
  jmp .L966
  .L965:
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L966:
  jmp .L962
  .L961:
  cmp rbx, 30
  jne .L967
  .L961x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L969
  mov rax, 1
  jmp .L970x
  .L969:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L970:
  test rax, rax
  je .L971
  .L970x:
  mov rax, 1
  jmp .L972
  .L971:
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L972:
  jmp .L968
  .L967:
  cmp rbx, 29
  jne .L973
  .L967x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-464], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-472], rax
  mov rdi, [rbp-464]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L973:
  cmp rbx, 28
  jne .L975
  .L973x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L975:
  cmp rbx, 26
  jne .L977
  .L975x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L979
  mov rax, 1
  jmp .L980
  .L979:
  mov rdi, [rbp-16]
  mov rsi, [rbp-496]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L980:
  jmp .L978
  .L977:
  cmp rbx, 25
  jne .L981
  .L977x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-512]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L983
  mov rax, 1
  jmp .L984
  .L983:
  mov rdi, [rbp-16]
  mov rsi, [rbp-520]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L984:
  jmp .L982
  .L981:
  cmp rbx, 24
  jne .L985
  .L981x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L987
  mov rax, 1
  jmp .L988
  .L987:
  mov rdi, [rbp-16]
  mov rsi, [rbp-536]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L988:
  jmp .L986
  .L985:
  cmp rbx, 23
  jne .L989
  .L985x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-552]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L991
  mov rax, 1
  jmp .L992
  .L991:
  mov rdi, [rbp-16]
  mov rsi, [rbp-560]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L992:
  jmp .L990
  .L989:
  cmp rbx, 22
  jne .L993
  .L989x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rax, [rbp-16]
  mov qword ptr [rbp-584], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  mov rdi, [rbp-584]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L995
  mov rax, 1
  jmp .L996
  .L995:
  mov rdi, [rbp-16]
  mov rsi, [rbp-576]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L996:
  jmp .L994
  .L993:
  cmp rbx, 21
  jne .L997
  .L993x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-608]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L997:
  cmp rbx, 20
  jne .L999
  .L997x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-640]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L999:
  cmp rbx, 18
  jne .L1001
  .L999x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-656], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-656]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1001:
  cmp rbx, 17
  jne .L1003
  .L1001x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1003:
  cmp rbx, 16
  jne .L1005
  .L1003x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-688]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1007
  mov rax, 1
  jmp .L1008
  .L1007:
  mov rdi, [rbp-16]
  mov rsi, [rbp-696]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1008:
  jmp .L1006
  .L1005:
  cmp rbx, 15
  jne .L1009
  .L1005x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-704]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1009:
  cmp rbx, 14
  jne .L1011
  .L1009x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1011:
  cmp rbx, 12
  jne .L1013
  .L1011x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1013:
  cmp rbx, 11
  jne .L1015
  .L1013x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1015:
  cmp rbx, 10
  jne .L1017
  .L1015x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-752], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1017:
  cmp rbx, 9
  jne .L1019
  .L1017x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-760]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1019:
  cmp rbx, 8
  jne .L1021
  .L1019x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-776]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1023
  mov rax, 1
  jmp .L1024
  .L1023:
  mov rdi, [rbp-16]
  mov rsi, [rbp-784]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1024:
  jmp .L1022
  .L1021:
  cmp rbx, 7
  jne .L1025
  .L1021x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-792]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1027
  mov rax, 1
  jmp .L1028
  .L1027:
  mov rdi, [rbp-16]
  mov rsi, [rbp-800]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1028:
  jmp .L1026
  .L1025:
  cmp rbx, 6
  jne .L1029
  .L1025x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-808]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1031
  mov rax, 1
  jmp .L1032
  .L1031:
  mov rdi, [rbp-16]
  mov rsi, [rbp-816]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1032:
  jmp .L1030
  .L1029:
  cmp rbx, 5
  jne .L1033
  .L1029x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-824]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1035
  mov rax, 1
  jmp .L1036x
  .L1035:
  mov rdi, [rbp-16]
  mov rsi, [rbp-832]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1036:
  test rax, rax
  je .L1037
  .L1036x:
  mov rax, 1
  jmp .L1038
  .L1037:
  mov rax, [rbp-16]
  mov qword ptr [rbp-840], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-840]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1038:
  jmp .L1034
  .L1033:
  cmp rbx, 4
  jne .L1039
  .L1033x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-856]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1041
  mov rax, 1
  jmp .L1042x
  .L1041:
  mov rdi, [rbp-16]
  mov rsi, [rbp-864]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1042:
  test rax, rax
  je .L1043
  .L1042x:
  mov rax, 1
  jmp .L1044
  .L1043:
  mov rax, [rbp-16]
  mov qword ptr [rbp-872], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-872]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1044:
  jmp .L1040
  .L1039:
  cmp rbx, 3
  jne .L1045
  .L1039x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-888]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1045:
  cmp rbx, 2
  jne .L1047
  .L1045x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-904]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1049
  mov rax, 1
  jmp .L1050
  .L1049:
  mov rdi, [rbp-16]
  mov rsi, [rbp-912]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1050:
  jmp .L1048
  .L1047:
  cmp rbx, 1
  jne .L1051
  .L1047x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1051:
  test rbx, rbx
  jne .L1053
  .L1051x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-944], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1053:
  mov rax, 0
  .L1054:
  .L1052:
  .L1048:
  .L1046:
  .L1040:
  .L1034:
  .L1030:
  .L1026:
  .L1022:
  .L1020:
  .L1018:
  .L1016:
  .L1014:
  .L1012:
  .L1010:
  .L1006:
  .L1004:
  .L1002:
  .L1000:
  .L998:
  .L994:
  .L990:
  .L986:
  .L982:
  .L978:
  .L976:
  .L974:
  .L968:
  .L962:
  .L958:
  .L952:
  .L946:
  .L944:
  .L942:
  .L940:
  .L938:
  .L936:
  .L934:
  .L932:
  .L930:
  .L928:
  .L926:
  .L924:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg:
  mov rax, 7206
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1055:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 57
  jne .L1056
  mov rax, 1
  jmp .L1057
  .L1056:
  cmp rbx, 29
  jne .L1058
  .L1056x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-48], rax
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1058:
  cmp rbx, 31
  jne .L1060
  .L1058x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-80], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-88], rax
  mov rdi, [rbp-80]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1062
  mov rax, 1
  jmp .L1063
  .L1062:
  mov rax, [rbp-16]
  mov qword ptr [rbp-96], rax
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1063:
  jmp .L1061
  .L1060:
  cmp rbx, 30
  jne .L1064
  .L1060x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1066
  mov rax, 1
  jmp .L1067
  .L1066:
  mov rax, [rbp-16]
  mov qword ptr [rbp-144], rax
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1067:
  jmp .L1065
  .L1064:
  cmp rbx, 32
  jne .L1068
  .L1064x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rbp-16]
  mov qword ptr [rbp-176], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-176]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1070
  mov rax, 1
  jmp .L1071
  .L1070:
  mov rax, [rbp-16]
  mov qword ptr [rbp-192], rax
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-192]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1071:
  jmp .L1069
  .L1068:
  cmp rbx, 40
  jne .L1072
  .L1068x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1073
  .L1072:
  cmp rbx, 39
  jne .L1074
  .L1072x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1075
  .L1074:
  cmp rbx, 34
  jne .L1076
  .L1074x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-232], rax
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-232]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1078
  mov rax, 1
  jmp .L1079x
  .L1078:
  mov rax, [rbp-16]
  mov qword ptr [rbp-256], rax
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-272], rax
  mov rdi, [rbp-256]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1079:
  test rax, rax
  je .L1080
  .L1079x:
  mov rax, 1
  jmp .L1081
  .L1080:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1081:
  jmp .L1077
  .L1076:
  cmp rbx, 33
  jne .L1082
  .L1076x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-304], rax
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1084
  mov rax, 1
  jmp .L1085x
  .L1084:
  mov rax, [rbp-16]
  mov qword ptr [rbp-328], rax
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-328]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1085:
  test rax, rax
  je .L1086
  .L1085x:
  mov rax, 1
  jmp .L1087
  .L1086:
  mov rax, [rbp-16]
  mov qword ptr [rbp-352], rax
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, rdx
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1087:
  jmp .L1083
  .L1082:
  cmp rbx, 6
  jne .L1088
  .L1082x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1088:
  cmp rbx, 5
  jne .L1090
  .L1088x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-408], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-408]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1090:
  cmp rbx, 4
  jne .L1092
  .L1090x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-440], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-440]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1092:
  cmp rbx, 8
  jne .L1094
  .L1092x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1094:
  cmp rbx, 7
  jne .L1096
  .L1094x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1096:
  cmp rbx, 54
  jne .L1098
  .L1096x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-488]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1098:
  cmp rbx, 44
  jne .L1100
  .L1098x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-504]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1100:
  cmp rbx, 59
  jne .L1102
  .L1100x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1102:
  cmp rbx, 28
  jne .L1104
  .L1102x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1104:
  cmp rbx, 25
  jne .L1106
  .L1104x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-544], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-544]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1106:
  cmp rbx, 27
  jne .L1108
  .L1106x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1108:
  cmp rbx, 23
  jne .L1110
  .L1108x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov qword ptr [rbp-584], rax
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-584]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1110:
  cmp rbx, 22
  jne .L1112
  .L1110x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-616], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-616]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1112:
  cmp rbx, 13
  jne .L1114
  .L1112x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-632], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-632]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1114:
  cmp rbx, 18
  jne .L1116
  .L1114x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-648], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  mov rdi, [rbp-648]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1116:
  cmp rbx, 17
  jne .L1118
  .L1116x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-664]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1118:
  cmp rbx, 53
  jne .L1120
  .L1118x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1120:
  cmp rbx, 21
  jne .L1122
  .L1120x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-688]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1122:
  cmp rbx, 20
  jne .L1124
  .L1122x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-720], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-720]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1124:
  cmp rbx, 19
  jne .L1126
  .L1124x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-744]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1126:
  cmp rbx, 1
  jne .L1128
  .L1126x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-760]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1128:
  test rbx, rbx
  jne .L1130
  .L1128x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rax, [rdx+16]
  mov rax, [rbp-776]
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-800], rax
  cmp qword ptr [rbp-800], 0
  jne .L1132
  mov rdx, [rbp-792]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1132:
  mov rax, 0
  .L1133:
  jmp .L1131
  .L1130:
  mov rax, 0
  .L1131:
  .L1129:
  .L1127:
  .L1125:
  .L1123:
  .L1121:
  .L1119:
  .L1117:
  .L1115:
  .L1113:
  .L1111:
  .L1109:
  .L1107:
  .L1105:
  .L1103:
  .L1101:
  .L1099:
  .L1097:
  .L1095:
  .L1093:
  .L1091:
  .L1089:
  .L1083:
  .L1077:
  .L1075:
  .L1073:
  .L1069:
  .L1065:
  .L1061:
  .L1059:
  .L1057:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter:
  mov rax, 7207
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1134:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1135
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1137
  mov rax, 0
  jmp .L1138
  .L1137:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1139
  mov rax, 1
  jmp .L1140
  .L1139:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled
  test rax, rax
  je .L1141
  mov rax, 1
  jmp .L1142
  .L1141:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1134
  .L1142:
  .L1140:
  .L1138:
  jmp .L1136
  .L1135:
  cmp qword ptr [rbp-40], 0
  jne .L1143
  .L1135x:
  mov rax, 1
  jmp .L1144
  .L1143:
  call rt_trap_impossible
  .L1144:
  .L1136:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp:
  mov rax, 7208
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-16], rdi
  .L1145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1146
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1148
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 0
  jne .L1150
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L1152
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch
  test rax, rax
  je .L1154
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Core_x46_not
  jmp .L1155
  .L1154:
  mov rax, 0
  .L1155:
  test rax, rax
  je .L1156
  .L1155x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1158
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1160
  mov rdi, [rbp-104]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Core_x46_not
  jmp .L1161
  .L1160:
  mov rax, 0
  .L1161:
  test rax, rax
  je .L1162
  .L1161x:
  mov rdi, [rbp-128]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Core_x46_not
  jmp .L1163
  .L1162:
  mov rax, 0
  .L1163:
  test rax, rax
  je .L1164
  .L1163x:
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Core_x46_not
  jmp .L1165
  .L1164:
  mov rax, 0
  .L1165:
  test rax, rax
  je .L1166
  .L1165x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter
  jmp .L1167
  .L1166:
  mov rax, 0
  .L1167:
  test rax, rax
  je .L1168
  .L1167x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg
  mov qword ptr [rbp-200], rax
  mov rdi, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1170
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L1171
  .L1170:
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rbp-232], rax
  mov rdi, [rbp-168]
  mov qword ptr [rbp-168], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1171:
  jmp .L1169
  .L1168:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rbp-256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1169:
  jmp .L1159
  .L1158:
  cmp qword ptr [rbp-152], 0
  jne .L1172
  .L1158x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-280], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L1173
  .L1172:
  call rt_trap_impossible
  .L1173:
  .L1159:
  jmp .L1157
  .L1156:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1157:
  jmp .L1153
  .L1152:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1153:
  jmp .L1151
  .L1150:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1151:
  jmp .L1149
  .L1148:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1149:
  jmp .L1147
  .L1146:
  cmp qword ptr [rbp-32], 0
  jne .L1174
  .L1146x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1175
  .L1174:
  call rt_trap_impossible
  .L1175:
  .L1147:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter:
  mov rax, 7209
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 432
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-432], 0
  mov qword ptr [rbp-256], 0
  mov qword ptr [rbp-248], 0
  mov qword ptr [rbp-216], 0
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L1176:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1177
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 38
  jne .L1179
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1181
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rsi, rax
  mov qword ptr [rbp-128], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1183
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rsi, rax
  mov qword ptr [rbp-144], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  mov qword ptr [rbp-152], rax
  mov rdi, rax
  mov qword ptr [rbp-152], 0
  call vuna_Core_x46_not
  jmp .L1184
  .L1183:
  mov rax, 0
  .L1184:
  test rax, rax
  je .L1185
  .L1184x:
  mov rax, 1
  jmp .L1186
  .L1185:
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor
  .L1186:
  jmp .L1182
  .L1181:
  cmp qword ptr [rbp-96], 0
  jne .L1187
  .L1181x:
  mov rax, 0
  jmp .L1188
  .L1187:
  call rt_trap_impossible
  .L1188:
  .L1182:
  jmp .L1180
  .L1179:
  cmp qword ptr [rbp-64], 56
  jne .L1189
  .L1179x:
  mov rax, 0
  jmp .L1190
  .L1189:
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 23
  jne .L1191
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1193
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L1195
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1197
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L1199
  mov rax, 1
  jmp .L1200
  .L1199:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1201
  mov rax, 0
  jmp .L1202
  .L1201:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1203
  mov rax, 1
  jmp .L1204
  .L1203:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1205
  mov rax, 0
  jmp .L1206
  .L1205:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1176
  .L1206:
  .L1204:
  .L1202:
  .L1200:
  jmp .L1198
  .L1197:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1207
  mov rax, 0
  jmp .L1208
  .L1207:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1209
  mov rax, 1
  jmp .L1210
  .L1209:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1211
  mov rax, 0
  jmp .L1212
  .L1211:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1176
  .L1212:
  .L1210:
  .L1208:
  .L1198:
  jmp .L1196
  .L1195:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1213
  mov rax, 0
  jmp .L1214
  .L1213:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1215
  mov rax, 1
  jmp .L1216
  .L1215:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1217
  mov rax, 0
  jmp .L1218
  .L1217:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1176
  .L1218:
  .L1216:
  .L1214:
  .L1196:
  jmp .L1194
  .L1193:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1219
  mov rax, 0
  jmp .L1220
  .L1219:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1221
  mov rax, 1
  jmp .L1222
  .L1221:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1223
  mov rax, 0
  jmp .L1224
  .L1223:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1176
  .L1224:
  .L1222:
  .L1220:
  .L1194:
  jmp .L1192
  .L1191:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1225
  mov rax, 0
  jmp .L1226
  .L1225:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1227
  mov rax, 1
  jmp .L1228
  .L1227:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1229
  mov rax, 0
  jmp .L1230
  .L1229:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1176
  .L1230:
  .L1228:
  .L1226:
  .L1192:
  .L1190:
  .L1180:
  jmp .L1178
  .L1177:
  cmp qword ptr [rbp-32], 0
  jne .L1231
  .L1177x:
  mov rax, 1
  jmp .L1232
  .L1231:
  call rt_trap_impossible
  .L1232:
  .L1178:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce:
  mov rax, 7210
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 4352
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-4352], 0
  mov qword ptr [rbp-1968], 0
  mov qword ptr [rbp-1960], 0
  mov qword ptr [rbp-1616], 0
  mov qword ptr [rbp-1608], 0
  mov qword ptr [rbp-592], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-328], 0
  mov qword ptr [rbp-160], 0
  mov qword ptr [rbp-16], rdi
  .L1233:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1234
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1236
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 24
  jne .L1238
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-112], rax
  mov rax, [rbp-104]
  mov qword ptr [rbp-104], 0
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L1240
  mov rdx, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-136], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1242
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  test rax, rax
  jne .L1244
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-184], 0
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L1245
  .L1244:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-216], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-224], rax
  call rt_alloc32
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1245:
  jmp .L1243
  .L1242:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-240], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-248], rax
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1243:
  jmp .L1241
  .L1240:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-264], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1241:
  jmp .L1239
  .L1238:
  cmp qword ptr [rbp-96], 0
  jne .L1246
  .L1238x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L1248
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L1250
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L1252
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-376], rax
  cmp qword ptr [rbp-376], 26
  jne .L1254
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L1256
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L1258
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
  test rax, rax
  je .L1260
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  jmp .L1261
  .L1260:
  mov rax, 0
  .L1261:
  test rax, rax
  je .L1262
  .L1261x:
  mov rax, [rbp-360]
  mov qword ptr [rbp-432], rax
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-448], 0
  mov qword ptr [rbp-456], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L1263
  .L1262:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-480], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-488], rax
  call rt_alloc32
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1263:
  jmp .L1259
  .L1258:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1264
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1264:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-512], rax
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1265:
  .L1259:
  jmp .L1257
  .L1256:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1266
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1266:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1267:
  .L1257:
  jmp .L1255
  .L1254:
  cmp qword ptr [rbp-376], 24
  jne .L1268
  .L1254x:
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L1270
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 0
  jne .L1272
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 1
  jne .L1274
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
  test rax, rax
  je .L1276
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  jmp .L1277
  .L1276:
  mov rax, 0
  .L1277:
  test rax, rax
  je .L1278
  .L1277x:
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-640], 0
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-680], 0
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-688]
  mov qword ptr [rbp-688], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L1279
  .L1278:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-712], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rbp-712], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1279:
  jmp .L1275
  .L1274:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1280
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1280:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-736], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1281:
  .L1275:
  jmp .L1273
  .L1272:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1282
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1282:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-760], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-768], rax
  call rt_alloc32
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1283:
  .L1273:
  jmp .L1271
  .L1270:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1284
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1284:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-784]
  mov qword ptr [rbp-784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1285:
  .L1271:
  jmp .L1269
  .L1268:
  cmp qword ptr [rbp-376], 23
  jne .L1286
  .L1268x:
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1288
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 1
  jne .L1290
  mov rdx, [rbp-848]
  mov qword ptr [rbp-848], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-816]
  mov qword ptr [rbp-816], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-872], rax
  mov rdi, rax
  mov qword ptr [rbp-872], 0
  call vuna_Core_x46_not
  test rax, rax
  je .L1292
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-880]
  mov qword ptr [rbp-880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L1293
  .L1292:
  mov rdi, [rbp-864]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  cmp qword ptr [rbp-912], 1
  jne .L1294
  mov rdx, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-936], rax
  cmp qword ptr [rbp-936], 1
  jne .L1296
  mov rdx, [rbp-928]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-968], rax
  cmp qword ptr [rbp-968], 23
  jne .L1298
  mov rdx, [rbp-960]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov qword ptr [rbp-960], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1000], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rsi, rax
  mov qword ptr [rbp-1008], 0
  call rt_str_eq
  test rax, rax
  je .L1300
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  cmp qword ptr [rbp-1024], 1
  jne .L1302
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1304
  mov rdi, [rbp-1032]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1305
  .L1304:
  mov rax, 0
  .L1305:
  test rax, rax
  je .L1306
  .L1305x:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-1048], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1056], rax
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1064], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1072], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-952]
  mov qword ptr [rbp-952], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  jmp .L1307
  .L1306:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-1104], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-1112], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1120], rax
  mov rax, 0
  mov qword ptr [rbp-1128], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1128]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rbp-1144], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1152], rax
  call rt_alloc32
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1144]
  mov qword ptr [rbp-1144], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1307:
  jmp .L1303
  .L1302:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1184], rax
  mov rax, 0
  mov qword ptr [rbp-1192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rbp-1208], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1303:
  jmp .L1301
  .L1300:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-1232], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1248], rax
  mov rax, 0
  mov qword ptr [rbp-1256], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1264], 0
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1280], rax
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1272], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1301:
  jmp .L1299
  .L1298:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-1296], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-1304], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1312], rax
  mov rax, 0
  mov qword ptr [rbp-1320], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1320]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1299:
  jmp .L1297
  .L1296:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-1360], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-1368], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-1376], rax
  mov rax, 0
  mov qword ptr [rbp-1384], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1384]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-1392], 0
  mov qword ptr [rbp-1400], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1408], rax
  call rt_alloc32
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1400], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1297:
  jmp .L1295
  .L1294:
  cmp qword ptr [rbp-912], 0
  jne .L1308
  .L1294x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1424], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1432], rax
  call rt_alloc32
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rbp-1424], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1440], 0
  jmp .L1309
  .L1308:
  call rt_trap_impossible
  .L1309:
  .L1295:
  .L1293:
  jmp .L1291
  .L1290:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1310
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1310:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1448], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1448]
  mov qword ptr [rbp-1448], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1311:
  .L1291:
  jmp .L1289
  .L1288:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1312
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1312:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov qword ptr [rbp-1472], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1313:
  .L1289:
  jmp .L1287
  .L1286:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1314
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1314:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1496], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1504], rax
  call rt_alloc32
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1496]
  mov qword ptr [rbp-1496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1315:
  .L1287:
  .L1269:
  .L1255:
  jmp .L1253
  .L1252:
  cmp qword ptr [rbp-352], 2
  jne .L1316
  .L1252x:
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1544], rax
  cmp qword ptr [rbp-1544], 0
  jne .L1318
  mov rdx, [rbp-1536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  mov qword ptr [rbp-1536], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1552]
  mov qword ptr [rbp-1552], 0
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1576], rax
  cmp qword ptr [rbp-1576], 0
  jne .L1320
  mov rdx, [rbp-1568]
  mov qword ptr [rbp-1568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1584], rax
  mov rax, [rbp-1560]
  mov qword ptr [rbp-1560], 0
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1600], rax
  cmp qword ptr [rbp-1600], 0
  jne .L1322
  mov rdx, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1624], rax
  cmp qword ptr [rbp-1624], 0
  jne .L1324
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1640], rax
  mov rdi, [rbp-1632]
  mov qword ptr [rbp-1632], 0
  mov rsi, rax
  mov qword ptr [rbp-1640], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1326
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1648], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1656], rax
  call rt_alloc32
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1648]
  mov qword ptr [rbp-1648], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1664], 0
  jmp .L1327
  .L1326:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  test rax, rax
  je .L1328
  mov rax, [rbp-1584]
  mov qword ptr [rbp-1584], 0
  mov qword ptr [rbp-1672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1672]
  mov qword ptr [rbp-1672], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-1680], 0
  mov qword ptr [rbp-1688], rax
  mov rax, [rbp-1520]
  mov qword ptr [rbp-1520], 0
  mov qword ptr [rbp-1696], rax
  mov rax, [rbp-1528]
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1696]
  mov qword ptr [rbp-1696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1712], 0
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1688]
  mov qword ptr [rbp-1688], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1728], 0
  mov qword ptr [rbp-1736], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1744], rax
  call rt_alloc32
  mov qword ptr [rbp-1752], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1736]
  mov qword ptr [rbp-1736], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1752], 0
  jmp .L1329
  .L1328:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1760], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1760]
  mov qword ptr [rbp-1760], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1329:
  .L1327:
  jmp .L1325
  .L1324:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1784], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1792], rax
  call rt_alloc32
  mov qword ptr [rbp-1800], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1784]
  mov qword ptr [rbp-1784], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1325:
  jmp .L1323
  .L1322:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1808], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1816], rax
  call rt_alloc32
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1808]
  mov qword ptr [rbp-1808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1323:
  jmp .L1321
  .L1320:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1832], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1832]
  mov qword ptr [rbp-1832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1321:
  jmp .L1319
  .L1318:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1856], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rbp-1872], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1856]
  mov qword ptr [rbp-1856], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1319:
  jmp .L1317
  .L1316:
  cmp qword ptr [rbp-352], 1
  jne .L1330
  .L1316x:
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1880], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1896], rax
  cmp qword ptr [rbp-1896], 0
  jne .L1332
  mov rdx, [rbp-1888]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  mov qword ptr [rbp-1888], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-1912], rax
  mov rax, [rbp-1904]
  mov qword ptr [rbp-1904], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1928], rax
  cmp qword ptr [rbp-1928], 0
  jne .L1334
  mov rdx, [rbp-1920]
  mov qword ptr [rbp-1920], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-1912]
  mov qword ptr [rbp-1912], 0
  mov qword ptr [rbp-1944], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1952], rax
  cmp qword ptr [rbp-1952], 0
  jne .L1336
  mov rdx, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1976], rax
  cmp qword ptr [rbp-1976], 0
  jne .L1338
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1984], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1992], rax
  mov rdi, [rbp-1984]
  mov qword ptr [rbp-1984], 0
  mov rsi, rax
  mov qword ptr [rbp-1992], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1340
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2000], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2008], rax
  call rt_alloc32
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2000]
  mov qword ptr [rbp-2000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2016], 0
  jmp .L1341
  .L1340:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  test rax, rax
  je .L1342
  mov rax, [rbp-1936]
  mov qword ptr [rbp-1936], 0
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2024]
  mov qword ptr [rbp-2024], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2032], 0
  mov qword ptr [rbp-2040], rax
  mov rax, [rbp-1880]
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2048]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2056], 0
  mov qword ptr [rbp-2064], rax
  call rt_alloc32
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2040]
  mov qword ptr [rbp-2040], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2072], 0
  mov qword ptr [rbp-2080], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2088], rax
  call rt_alloc32
  mov qword ptr [rbp-2096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2080]
  mov qword ptr [rbp-2080], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  jmp .L1343
  .L1342:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2112], rax
  call rt_alloc32
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2104]
  mov qword ptr [rbp-2104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1343:
  .L1341:
  jmp .L1339
  .L1338:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2136], rax
  call rt_alloc32
  mov qword ptr [rbp-2144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2128]
  mov qword ptr [rbp-2128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1339:
  jmp .L1337
  .L1336:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2160], rax
  call rt_alloc32
  mov qword ptr [rbp-2168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2152]
  mov qword ptr [rbp-2152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1337:
  jmp .L1335
  .L1334:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2184], rax
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2176]
  mov qword ptr [rbp-2176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1335:
  jmp .L1333
  .L1332:
  cmp qword ptr [rbp-1896], 23
  jne .L1344
  .L1332x:
  mov rdx, [rbp-1888]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2208], rax
  mov qword ptr [rbp-1888], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call rt_str_eq
  test rax, rax
  je .L1346
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2248], rax
  cmp qword ptr [rbp-2248], 0
  jne .L1348
  mov rdx, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rdi, rax
  mov qword ptr [rbp-2256], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1350
  mov rdi, [rbp-2208]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-2264], rax
  mov rdi, rax
  mov qword ptr [rbp-2264], 0
  call vuna_Core_x46_not
  jmp .L1351
  .L1350:
  mov rax, 0
  .L1351:
  test rax, rax
  je .L1352
  .L1351x:
  xor rax, rax
  mov r11, [rbp-1880]
  mov r10, 4294967295
  cmp r11, r10
  sete al
  jmp .L1353
  .L1352:
  mov rax, 0
  .L1353:
  test rax, rax
  je .L1354
  .L1353x:
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-2280], 0
  mov qword ptr [rbp-2288], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2296], rax
  call rt_alloc32
  mov qword ptr [rbp-2304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2288]
  mov qword ptr [rbp-2288], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2304], 0
  jmp .L1355
  .L1354:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2312], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2320], rax
  call rt_alloc32
  mov qword ptr [rbp-2328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2312]
  mov qword ptr [rbp-2312], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1355:
  jmp .L1349
  .L1348:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2336], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2344], rax
  call rt_alloc32
  mov qword ptr [rbp-2352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2336]
  mov qword ptr [rbp-2336], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1349:
  jmp .L1347
  .L1346:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2360], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2368], rax
  call rt_alloc32
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2360]
  mov qword ptr [rbp-2360], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1347:
  jmp .L1345
  .L1344:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2384], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2392], rax
  call rt_alloc32
  mov qword ptr [rbp-2400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2384]
  mov qword ptr [rbp-2384], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1345:
  .L1333:
  jmp .L1331
  .L1330:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2408], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2416], rax
  call rt_alloc32
  mov qword ptr [rbp-2424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2408]
  mov qword ptr [rbp-2408], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1331:
  .L1317:
  .L1253:
  jmp .L1251
  .L1250:
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2440], rax
  cmp qword ptr [rbp-2440], 0
  jne .L1356
  mov rdx, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-2456], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2464], rax
  cmp qword ptr [rbp-2464], 23
  jne .L1358
  mov rdx, [rbp-2456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2472], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2480], rax
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2496], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-2496]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1360
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2520], rax
  cmp qword ptr [rbp-2520], 1
  jne .L1362
  mov rdx, [rbp-2512]
  mov qword ptr [rbp-2512], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2528], rax
  mov rdi, [rbp-320]
  mov rsi, [rbp-2480]
  mov qword ptr [rbp-2480], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-2536], rax
  mov rdi, rax
  mov qword ptr [rbp-2536], 0
  call vuna_Core_x46_not
  test rax, rax
  je .L1364
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-2544], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2552], rax
  call rt_alloc32
  mov qword ptr [rbp-2560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2544]
  mov qword ptr [rbp-2544], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2560], 0
  jmp .L1365
  .L1364:
  mov rdi, [rbp-2528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2576], rax
  cmp qword ptr [rbp-2576], 1
  jne .L1366
  mov rdx, [rbp-2568]
  mov qword ptr [rbp-2568], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2584], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-2592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2600], rax
  cmp qword ptr [rbp-2600], 1
  jne .L1368
  mov rdx, [rbp-2592]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2608], rax
  mov qword ptr [rbp-2592], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  cmp qword ptr [rbp-2632], 23
  jne .L1370
  mov rdx, [rbp-2624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2640], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-2648], rax
  mov qword ptr [rbp-2624], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2664], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-2672], rax
  mov rdi, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rsi, rax
  mov qword ptr [rbp-2672], 0
  call rt_str_eq
  test rax, rax
  je .L1372
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2688], rax
  cmp qword ptr [rbp-2688], 1
  jne .L1374
  mov rdx, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdi, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1376
  mov rdi, [rbp-2696]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1377
  .L1376:
  mov rax, 0
  .L1377:
  test rax, rax
  je .L1378
  .L1377x:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-2704], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2712], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2720], rax
  mov rax, [rbp-2696]
  mov qword ptr [rbp-2728], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2736], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2728]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2736], 0
  mov qword ptr [rbp-2744], rax
  mov rdi, [rbp-2616]
  mov qword ptr [rbp-2616], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2752], rax
  call rt_alloc32
  mov qword ptr [rbp-2760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2744]
  mov qword ptr [rbp-2744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  jmp .L1379
  .L1378:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-2768], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2776], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2784], rax
  mov rax, 0
  mov qword ptr [rbp-2792], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2800], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2792]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2800], 0
  mov qword ptr [rbp-2808], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2816], rax
  call rt_alloc32
  mov qword ptr [rbp-2824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2808]
  mov qword ptr [rbp-2808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1379:
  jmp .L1375
  .L1374:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-2832], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2840], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2848], rax
  mov rax, 0
  mov qword ptr [rbp-2856], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2864], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2856]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2864], 0
  mov qword ptr [rbp-2872], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2880], rax
  call rt_alloc32
  mov qword ptr [rbp-2888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2872]
  mov qword ptr [rbp-2872], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1375:
  jmp .L1373
  .L1372:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-2896], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2904], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2912], rax
  mov rax, 0
  mov qword ptr [rbp-2920], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2928], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2920]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2928], 0
  mov qword ptr [rbp-2936], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-2944], rax
  call rt_alloc32
  mov qword ptr [rbp-2952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2936]
  mov qword ptr [rbp-2936], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1373:
  jmp .L1371
  .L1370:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-2960], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-2968], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-2976], rax
  mov rax, 0
  mov qword ptr [rbp-2984], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2992], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2984]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-2992], 0
  mov qword ptr [rbp-3000], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3008], rax
  call rt_alloc32
  mov qword ptr [rbp-3016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3000]
  mov qword ptr [rbp-3000], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1371:
  jmp .L1369
  .L1368:
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-3024], rax
  mov rax, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  mov qword ptr [rbp-3032], rax
  mov rax, [rbp-2584]
  mov qword ptr [rbp-2584], 0
  mov qword ptr [rbp-3040], rax
  mov rax, 0
  mov qword ptr [rbp-3048], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3056], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3048]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3056], 0
  mov qword ptr [rbp-3064], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3072], rax
  call rt_alloc32
  mov qword ptr [rbp-3080], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3064]
  mov qword ptr [rbp-3064], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1369:
  jmp .L1367
  .L1366:
  cmp qword ptr [rbp-2576], 0
  jne .L1380
  .L1366x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3088], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3096], rax
  call rt_alloc32
  mov qword ptr [rbp-3104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3088]
  mov qword ptr [rbp-3088], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  jmp .L1381
  .L1380:
  call rt_trap_impossible
  .L1381:
  .L1367:
  .L1365:
  jmp .L1363
  .L1362:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1382
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1382:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3112], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3120], rax
  call rt_alloc32
  mov qword ptr [rbp-3128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3112]
  mov qword ptr [rbp-3112], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1383:
  .L1363:
  jmp .L1361
  .L1360:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1384
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1384:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3136], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3144], rax
  call rt_alloc32
  mov qword ptr [rbp-3152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3136]
  mov qword ptr [rbp-3136], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1385:
  .L1361:
  jmp .L1359
  .L1358:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1386
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1233
  .L1386:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3160], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3168], rax
  call rt_alloc32
  mov qword ptr [rbp-3176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3160]
  mov qword ptr [rbp-3160], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1387:
  .L1359:
  jmp .L1357
  .L1356:
  cmp qword ptr [rbp-2440], 1
  jne .L1388
  .L1356x:
  mov rdx, [rbp-2432]
  mov qword ptr [rbp-2432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3184], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-3192], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3200], rax
  cmp qword ptr [rbp-3200], 23
  jne .L1390
  mov rdx, [rbp-3192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-3216], rax
  mov qword ptr [rbp-3192], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3232], rax
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-3240], rax
  mov rdi, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rsi, rax
  mov qword ptr [rbp-3240], 0
  call rt_str_eq
  test rax, rax
  je .L1392
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3256], rax
  cmp qword ptr [rbp-3256], 0
  jne .L1394
  mov rdx, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3264], rax
  mov rdi, rax
  mov qword ptr [rbp-3264], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1396
  mov rdi, [rbp-3216]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-3272], rax
  mov rdi, rax
  mov qword ptr [rbp-3272], 0
  call vuna_Core_x46_not
  jmp .L1397
  .L1396:
  mov rax, 0
  .L1397:
  test rax, rax
  je .L1398
  .L1397x:
  xor rax, rax
  mov r11, [rbp-3184]
  mov r10, 4294967295
  cmp r11, r10
  sete al
  jmp .L1399
  .L1398:
  mov rax, 0
  .L1399:
  test rax, rax
  je .L1400
  .L1399x:
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rbp-3280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-3288], 0
  mov qword ptr [rbp-3296], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3304], rax
  call rt_alloc32
  mov qword ptr [rbp-3312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3296]
  mov qword ptr [rbp-3296], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3312], 0
  jmp .L1401
  .L1400:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3320], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3328], rax
  call rt_alloc32
  mov qword ptr [rbp-3336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3320]
  mov qword ptr [rbp-3320], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1401:
  jmp .L1395
  .L1394:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3344], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3352], rax
  call rt_alloc32
  mov qword ptr [rbp-3360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3344]
  mov qword ptr [rbp-3344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1395:
  jmp .L1393
  .L1392:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3368], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3376], rax
  call rt_alloc32
  mov qword ptr [rbp-3384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3368]
  mov qword ptr [rbp-3368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1393:
  jmp .L1391
  .L1390:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3392], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3400], rax
  call rt_alloc32
  mov qword ptr [rbp-3408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3392]
  mov qword ptr [rbp-3392], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1391:
  jmp .L1389
  .L1388:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3416], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3424], rax
  call rt_alloc32
  mov qword ptr [rbp-3432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3416]
  mov qword ptr [rbp-3416], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1389:
  .L1357:
  .L1251:
  jmp .L1249
  .L1248:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3440], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3448], rax
  call rt_alloc32
  mov qword ptr [rbp-3456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3440]
  mov qword ptr [rbp-3440], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1249:
  jmp .L1247
  .L1246:
  cmp qword ptr [rbp-96], 23
  jne .L1402
  .L1246x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3464], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-3472], rax
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3480], rax
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3488], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-3496], rax
  mov rdi, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rsi, rax
  mov qword ptr [rbp-3496], 0
  call rt_str_eq
  test rax, rax
  je .L1404
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3512], rax
  cmp qword ptr [rbp-3512], 1
  jne .L1406
  mov rdx, [rbp-3504]
  mov qword ptr [rbp-3504], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3520], rax
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-3528], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3536], rax
  cmp qword ptr [rbp-3536], 23
  jne .L1408
  mov rdx, [rbp-3528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3544], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-3552], rax
  mov qword ptr [rbp-3528], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3560], rax
  mov rax, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov qword ptr [rbp-3568], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-3576], rax
  mov rdi, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov rsi, rax
  mov qword ptr [rbp-3576], 0
  call rt_str_eq
  test rax, rax
  je .L1410
  mov rax, [rbp-3560]
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3592], rax
  cmp qword ptr [rbp-3592], 1
  jne .L1412
  mov rdx, [rbp-3584]
  mov qword ptr [rbp-3584], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3600], rax
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3616], rax
  cmp qword ptr [rbp-3616], 1
  jne .L1414
  mov rdx, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3624], rax
  mov rdi, [rbp-3472]
  mov rsi, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1416
  mov rdi, [rbp-3600]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1417
  .L1416:
  mov rax, 0
  .L1417:
  test rax, rax
  je .L1418
  .L1417x:
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3632], rax
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-3640], rax
  mov rax, [rbp-3624]
  mov qword ptr [rbp-3624], 0
  mov qword ptr [rbp-3648], rax
  mov rax, [rbp-3600]
  mov qword ptr [rbp-3656], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3664], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3656]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3664], 0
  mov qword ptr [rbp-3672], rax
  mov rdi, [rbp-80]
  mov qword ptr [rbp-80], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3680], rax
  call rt_alloc32
  mov qword ptr [rbp-3688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3672]
  mov qword ptr [rbp-3672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3680]
  mov qword ptr [rbp-3680], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3688], 0
  jmp .L1419
  .L1418:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3696], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3704], rax
  call rt_alloc32
  mov qword ptr [rbp-3712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3696]
  mov qword ptr [rbp-3696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1419:
  jmp .L1415
  .L1414:
  cmp qword ptr [rbp-3616], 0
  jne .L1420
  .L1414x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3720], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3728], rax
  call rt_alloc32
  mov qword ptr [rbp-3736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3720]
  mov qword ptr [rbp-3720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3728]
  mov qword ptr [rbp-3728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3736], 0
  jmp .L1421
  .L1420:
  call rt_trap_impossible
  .L1421:
  .L1415:
  jmp .L1413
  .L1412:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3752], rax
  cmp qword ptr [rbp-3752], 1
  jne .L1422
  mov rdx, [rbp-3744]
  mov qword ptr [rbp-3744], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3760], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3768], rax
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-3776], rax
  mov rax, [rbp-3760]
  mov qword ptr [rbp-3760], 0
  mov qword ptr [rbp-3784], rax
  mov rax, 0
  mov qword ptr [rbp-3792], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3800], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3792]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3800], 0
  mov qword ptr [rbp-3808], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3816], rax
  call rt_alloc32
  mov qword ptr [rbp-3824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3808]
  mov qword ptr [rbp-3808], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3824], 0
  jmp .L1423
  .L1422:
  cmp qword ptr [rbp-3752], 0
  jne .L1424
  .L1422x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3832], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3840], rax
  call rt_alloc32
  mov qword ptr [rbp-3848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3832]
  mov qword ptr [rbp-3832], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3848], 0
  jmp .L1425
  .L1424:
  call rt_trap_impossible
  .L1425:
  .L1423:
  .L1413:
  jmp .L1411
  .L1410:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3864], rax
  cmp qword ptr [rbp-3864], 1
  jne .L1426
  mov rdx, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3872], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3880], rax
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-3888], rax
  mov rax, [rbp-3872]
  mov qword ptr [rbp-3872], 0
  mov qword ptr [rbp-3896], rax
  mov rax, 0
  mov qword ptr [rbp-3904], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-3912], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-3880]
  mov qword ptr [rbp-3880], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3904]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-3912], 0
  mov qword ptr [rbp-3920], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3928], rax
  call rt_alloc32
  mov qword ptr [rbp-3936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3920]
  mov qword ptr [rbp-3920], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3936], 0
  jmp .L1427
  .L1426:
  cmp qword ptr [rbp-3864], 0
  jne .L1428
  .L1426x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-3944], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-3952], rax
  call rt_alloc32
  mov qword ptr [rbp-3960], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-3944]
  mov qword ptr [rbp-3944], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3960], 0
  jmp .L1429
  .L1428:
  call rt_trap_impossible
  .L1429:
  .L1427:
  .L1411:
  jmp .L1409
  .L1408:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3976], rax
  cmp qword ptr [rbp-3976], 1
  jne .L1430
  mov rdx, [rbp-3968]
  mov qword ptr [rbp-3968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3984], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3992], rax
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-4000], rax
  mov rax, [rbp-3984]
  mov qword ptr [rbp-3984], 0
  mov qword ptr [rbp-4008], rax
  mov rax, 0
  mov qword ptr [rbp-4016], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4024], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4008]
  mov qword ptr [rbp-4008], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4016]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-4024], 0
  mov qword ptr [rbp-4032], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4040], rax
  call rt_alloc32
  mov qword ptr [rbp-4048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4032]
  mov qword ptr [rbp-4032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4048], 0
  jmp .L1431
  .L1430:
  cmp qword ptr [rbp-3976], 0
  jne .L1432
  .L1430x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4056], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4064], rax
  call rt_alloc32
  mov qword ptr [rbp-4072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4056]
  mov qword ptr [rbp-4056], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4064]
  mov qword ptr [rbp-4064], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4072], 0
  jmp .L1433
  .L1432:
  call rt_trap_impossible
  .L1433:
  .L1431:
  .L1409:
  jmp .L1407
  .L1406:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4080], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4088], rax
  call rt_alloc32
  mov qword ptr [rbp-4096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4080]
  mov qword ptr [rbp-4080], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4088]
  mov qword ptr [rbp-4088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1407:
  jmp .L1405
  .L1404:
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-4104], rax
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-4104]
  mov qword ptr [rbp-4104], 0
  mov rsi, rax
  mov qword ptr [rbp-4112], 0
  call rt_str_eq
  test rax, rax
  je .L1434
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-4120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4128], rax
  cmp qword ptr [rbp-4128], 1
  jne .L1436
  mov rdx, [rbp-4120]
  mov qword ptr [rbp-4120], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-4144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4152], rax
  cmp qword ptr [rbp-4152], 1
  jne .L1438
  mov rdx, [rbp-4144]
  mov qword ptr [rbp-4144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4160], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-4168], rax
  mov qword ptr [rbp-3472], 0
  mov qword ptr [rbp-4176], rax
  mov rax, [rbp-4160]
  mov qword ptr [rbp-4160], 0
  mov qword ptr [rbp-4184], rax
  mov rax, 0
  mov qword ptr [rbp-4192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-4200], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-4168]
  mov qword ptr [rbp-4168], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4192]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  mov qword ptr [rbp-4200], 0
  mov qword ptr [rbp-4208], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4216], rax
  call rt_alloc32
  mov qword ptr [rbp-4224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4208]
  mov qword ptr [rbp-4208], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4216]
  mov qword ptr [rbp-4216], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4224], 0
  jmp .L1439
  .L1438:
  cmp qword ptr [rbp-4152], 0
  jne .L1440
  .L1438x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4232], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4240], rax
  call rt_alloc32
  mov qword ptr [rbp-4248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4232]
  mov qword ptr [rbp-4232], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4248], 0
  jmp .L1441
  .L1440:
  call rt_trap_impossible
  .L1441:
  .L1439:
  jmp .L1437
  .L1436:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4256], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4264], rax
  call rt_alloc32
  mov qword ptr [rbp-4272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4256]
  mov qword ptr [rbp-4256], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4264]
  mov qword ptr [rbp-4264], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1437:
  jmp .L1435
  .L1434:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4280], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4288], rax
  call rt_alloc32
  mov qword ptr [rbp-4296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4280]
  mov qword ptr [rbp-4280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1435:
  .L1405:
  jmp .L1403
  .L1402:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4304], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-4312], rax
  call rt_alloc32
  mov qword ptr [rbp-4320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4304]
  mov qword ptr [rbp-4304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4312]
  mov qword ptr [rbp-4312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1403:
  .L1247:
  .L1239:
  jmp .L1237
  .L1236:
  cmp qword ptr [rbp-64], 0
  jne .L1442
  .L1236x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-4328], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-4336], rax
  call rt_alloc32
  mov qword ptr [rbp-4344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-4328]
  mov qword ptr [rbp-4328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4344], 0
  jmp .L1443
  .L1442:
  call rt_trap_impossible
  .L1443:
  .L1237:
  jmp .L1235
  .L1234:
  cmp qword ptr [rbp-32], 0
  jne .L1444
  .L1234x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1445
  .L1444:
  call rt_trap_impossible
  .L1445:
  .L1235:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix:
  mov rax, 7211
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1446:
  test rbx, rbx
  jg .L1447
  .L1446x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1448
  .L1447:
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-24]
  mov qword ptr [rbp-24], 0
  call vuna_Base_x46_Data_x46_List_x46_length
  mov qword ptr [rbp-56], rax
  mov rdi, rax
  call rt_nat_to_int
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call rt_eq_int
  test rax, rax
  je .L1449
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1450
  .L1449:
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-24], rax
  jmp .L1446
  .L1450:
  .L1448:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanup
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanup:
  mov rax, 7212
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1451:
  mov rdi, 8
  mov rsi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix
  mov qword ptr [rbp-24], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
  mov qword ptr [rbp-32], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
  mov qword ptr [rbp-40], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
  mov qword ptr [rbp-64], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable
  test rax, rax
  je .L1452
  mov rax, [rbp-64]
  jmp .L1453
  .L1452:
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachable
  .L1453:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead:
  mov rax, 7213
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1454:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1455
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1457
  mov rax, 0
  jmp .L1458
  .L1457:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1459
  mov rax, 1
  jmp .L1460
  .L1459:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1461
  mov rax, 1
  jmp .L1462
  .L1461:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1454
  .L1462:
  .L1460:
  .L1458:
  jmp .L1456
  .L1455:
  cmp qword ptr [rbp-40], 0
  jne .L1463
  .L1455x:
  mov rax, 1
  jmp .L1464
  .L1463:
  call rt_trap_impossible
  .L1464:
  .L1456:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole:
  mov rax, 7214
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 1376
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-1376], 0
  mov qword ptr [rbp-968], 0
  mov qword ptr [rbp-920], 0
  mov qword ptr [rbp-912], 0
  mov qword ptr [rbp-848], 0
  mov qword ptr [rbp-840], 0
  mov qword ptr [rbp-808], 0
  mov qword ptr [rbp-584], 0
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-272], 0
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-16], rdi
  .L1465:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1466
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1468
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L1469
  .L1468:
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1470
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L1472
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1474
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 1
  jne .L1476
  mov rdx, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  mov qword ptr [rbp-208], rax
  mov rdi, rax
  mov qword ptr [rbp-208], 0
  call vuna_Core_x46_not
  test rax, rax
  je .L1478
  mov rax, 1
  jmp .L1479x
  .L1478:
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Core_x46_not
  .L1479:
  test rax, rax
  je .L1480
  .L1479x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L1481
  .L1480:
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 24
  jne .L1482
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L1484
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1486
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1487
  .L1486:
  mov rax, 0
  .L1487:
  test rax, rax
  je .L1488
  .L1487x:
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-312], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-336], 0
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-352], rax
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L1489
  .L1488:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-376], rax
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1489:
  jmp .L1485
  .L1484:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1485:
  jmp .L1483
  .L1482:
  cmp qword ptr [rbp-256], 22
  jne .L1490
  .L1482x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L1492
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1494
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1495
  .L1494:
  mov rax, 0
  .L1495:
  test rax, rax
  je .L1496
  .L1495x:
  mov rax, [rbp-416]
  mov qword ptr [rbp-416], 0
  mov qword ptr [rbp-456], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-504], rax
  call rt_alloc32
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L1497
  .L1496:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1497:
  jmp .L1493
  .L1492:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-544], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1493:
  jmp .L1491
  .L1490:
  cmp qword ptr [rbp-256], 23
  jne .L1498
  .L1490x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 0
  jne .L1500
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1502
  mov rdi, [rbp-576]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Core_x46_not
  jmp .L1503
  .L1502:
  mov rax, 0
  .L1503:
  test rax, rax
  je .L1504
  .L1503x:
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1505
  .L1504:
  mov rax, 0
  .L1505:
  test rax, rax
  je .L1506
  .L1505x:
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov qword ptr [rbp-624], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  mov qword ptr [rbp-656], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  mov rdi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  jmp .L1507
  .L1506:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-704], rax
  call rt_alloc32
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1507:
  jmp .L1501
  .L1500:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-720], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1501:
  jmp .L1499
  .L1498:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1499:
  .L1491:
  .L1483:
  .L1481:
  jmp .L1477
  .L1476:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-768], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-776], rax
  call rt_alloc32
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1477:
  jmp .L1475
  .L1474:
  cmp qword ptr [rbp-168], 2
  jne .L1508
  .L1474x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-792]
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 5
  jne .L1510
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-832], rax
  cmp qword ptr [rbp-832], 0
  jne .L1512
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 0
  jne .L1514
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 0
  jne .L1516
  mov rdx, [rbp-864]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov qword ptr [rbp-864], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-904], rax
  cmp qword ptr [rbp-904], 0
  jne .L1518
  mov rdx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  cmp qword ptr [rbp-928], 0
  jne .L1520
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 2
  jne .L1522
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-952]
  mov rax, [rdx]
  mov qword ptr [rbp-976], rax
  cmp qword ptr [rbp-976], 5
  jne .L1524
  mov rax, [rbp-800]
  cmp rax, [rbp-960]
  jne .L1526
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-984], rax
  mov rax, [rbp-120]
  mov qword ptr [rbp-120], 0
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  jmp .L1465
  .L1526:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1008]
  mov qword ptr [rbp-1008], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1527:
  jmp .L1525
  .L1524:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1040], rax
  call rt_alloc32
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov qword ptr [rbp-1032], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1525:
  jmp .L1523
  .L1522:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1056], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1523:
  jmp .L1521
  .L1520:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1080], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rbp-1080], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1521:
  jmp .L1519
  .L1518:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1104], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1519:
  jmp .L1517
  .L1516:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1128], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1136], rax
  call rt_alloc32
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1128]
  mov qword ptr [rbp-1128], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1517:
  jmp .L1515
  .L1514:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1152], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1160], rax
  call rt_alloc32
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1515:
  jmp .L1513
  .L1512:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1176], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1184], rax
  call rt_alloc32
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1513:
  jmp .L1511
  .L1510:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1200], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1200]
  mov qword ptr [rbp-1200], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1511:
  jmp .L1509
  .L1508:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1224], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1232], rax
  call rt_alloc32
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1224], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1509:
  .L1475:
  jmp .L1473
  .L1472:
  cmp qword ptr [rbp-136], 36
  jne .L1528
  .L1472x:
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1248], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1264], rax
  cmp qword ptr [rbp-1264], 35
  jne .L1530
  mov rdx, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1532
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1465
  .L1532:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1280], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1288], rax
  call rt_alloc32
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1533:
  jmp .L1531
  .L1530:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1304], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1312], rax
  call rt_alloc32
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1531:
  jmp .L1529
  .L1528:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1328], rax
  mov rdi, [rbp-48]
  mov qword ptr [rbp-48], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rbp-1328], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1529:
  .L1473:
  jmp .L1471
  .L1470:
  cmp qword ptr [rbp-104], 0
  jne .L1534
  .L1470x:
  mov rax, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov qword ptr [rbp-1352], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1352]
  mov qword ptr [rbp-1352], 0
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1368], 0
  jmp .L1535
  .L1534:
  call rt_trap_impossible
  .L1535:
  .L1471:
  .L1469:
  jmp .L1467
  .L1466:
  cmp qword ptr [rbp-32], 0
  jne .L1536
  .L1466x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1537
  .L1536:
  call rt_trap_impossible
  .L1537:
  .L1467:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
