.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 8
  .ascii "log_emit"
.Llit_1:
  .quad 6
  .ascii "log_on"
.Llit_2:
  .quad 9
  .ascii "array_get"
.Llit_3:
  .quad 5
  .ascii "setge"
.Llit_4:
  .quad 6
  .ascii "ge_int"
.Llit_5:
  .quad 4
  .ascii "setg"
.Llit_6:
  .quad 6
  .ascii "gt_int"
.Llit_7:
  .quad 5
  .ascii "setle"
.Llit_8:
  .quad 6
  .ascii "le_int"
.Llit_9:
  .quad 4
  .ascii "setl"
.Llit_10:
  .quad 6
  .ascii "lt_int"
.Llit_11:
  .quad 5
  .ascii "setne"
.Llit_12:
  .quad 7
  .ascii "neq_int"
.Llit_13:
  .quad 4
  .ascii "sete"
.Llit_14:
  .quad 6
  .ascii "eq_int"
.Llit_15:
  .quad 12
  .ascii "nat_from_int"
.Llit_16:
  .quad 10
  .ascii "nat_to_int"
.Llit_17:
  .quad 7
  .ascii "nat_mul"
.Llit_18:
  .quad 7
  .ascii "nat_sub"
.Llit_19:
  .quad 7
  .ascii "nat_add"
.Llit_20:
  .quad 7
  .ascii "bit_not"
.Llit_21:
  .quad 3
  .ascii "xor"
.Llit_22:
  .quad 7
  .ascii "bit_xor"
.Llit_23:
  .quad 2
  .ascii "or"
.Llit_24:
  .quad 6
  .ascii "bit_or"
.Llit_25:
  .quad 3
  .ascii "and"
.Llit_26:
  .quad 7
  .ascii "bit_and"
.Llit_27:
  .quad 4
  .ascii "imul"
.Llit_28:
  .quad 3
  .ascii "mul"
.Llit_29:
  .quad 3
  .ascii "sub"
.Llit_30:
  .quad 3
  .ascii "add"
.Llit_31:
  .quad 2
  .ascii "jl"
.Llit_32:
  .quad 14
  .ascii "trap_array_oob"
.Llit_33:
  .quad 3
  .ascii "jge"
.Llit_34:
  .quad 5
  .ascii "cmovl"
.Llit_35:
  .quad 6
  .ascii "cmovno"
.Llit_36:
  .quad 6
  .ascii "cmovle"
.Llit_37:
  .quad 5
  .ascii "cmovg"
.Llit_38:
  .quad 3
  .ascii "shl"
.Llit_39:
  .quad 3
  .ascii "sar"
.Llit_40:
  .quad 9
  .ascii "bi_eq_int"
.Llit_41:
  .quad 3
  .ascii "jne"
.Llit_42:
  .quad 10
  .ascii "bi_neq_int"
.Llit_43:
  .quad 2
  .ascii "je"
.Llit_44:
  .quad 9
  .ascii "bi_lt_int"
.Llit_45:
  .quad 9
  .ascii "bi_le_int"
.Llit_46:
  .quad 2
  .ascii "jg"
.Llit_47:
  .quad 9
  .ascii "bi_gt_int"
.Llit_48:
  .quad 3
  .ascii "jle"
.Llit_49:
  .quad 9
  .ascii "bi_ge_int"
.Llit_50:
  .quad 10
  .ascii "bi_eq_bool"
.Llit_51:
  .quad 11
  .ascii "bi_neq_bool"
.Llit_52:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_53:
  .quad 10
  .ascii "bi_le_bool"
.Llit_54:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_55:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_56:
  .quad 5
  .ascii "setnp"
.Llit_57:
  .quad 4
  .ascii "setp"
.Llit_58:
  .quad 11
  .ascii "bi_eq_float"
.Llit_59:
  .quad 12
  .ascii "bi_neq_float"
.Llit_60:
  .quad 11
  .ascii "bi_lt_float"
.Llit_61:
  .quad 4
  .ascii "setb"
.Llit_62:
  .quad 11
  .ascii "bi_le_float"
.Llit_63:
  .quad 5
  .ascii "setbe"
.Llit_64:
  .quad 11
  .ascii "bi_gt_float"
.Llit_65:
  .quad 4
  .ascii "seta"
.Llit_66:
  .quad 11
  .ascii "bi_ge_float"
.Llit_67:
  .quad 5
  .ascii "setae"
.Llit_68:
  .quad 2
  .ascii "jz"
.Llit_69:
  .quad 3
  .ascii "jnz"
.Llit_70:
  .quad 2
  .ascii "js"
.Llit_71:
  .quad 3
  .ascii "jns"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarPlanOf:
  mov rax, 6873
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 1744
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
  cmp r12, 16
  jne .L3
  lea rax, [rip + rt_zero_ctor]
  jmp .L4
  .L3:
  cmp r12, 15
  jne .L5
  .L3x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L6
  .L5:
  cmp r12, 14
  jne .L7
  .L5x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L8
  .L7:
  cmp r12, 13
  jne .L9
  .L7x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L10
  .L9:
  cmp r12, 12
  jne .L11
  .L9x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L12
  .L11:
  cmp r12, 11
  jne .L13
  .L11x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L14
  .L13:
  cmp r12, 10
  jne .L15
  .L13x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L16
  .L15:
  cmp r12, 9
  jne .L17
  .L15x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L18
  .L17:
  cmp r12, 8
  jne .L19
  .L17x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L20
  .L19:
  cmp r12, 7
  jne .L21
  .L19x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L22
  .L21:
  cmp r12, 6
  jne .L23
  .L21x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L24
  .L23:
  cmp r12, 5
  jne .L25
  .L23x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L26
  .L25:
  cmp r12, 4
  jne .L27
  .L25x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L28
  .L27:
  cmp r12, 3
  jne .L29
  .L27x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L30
  .L29:
  cmp r12, 2
  jne .L31
  .L29x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L32
  .L31:
  cmp r12, 1
  jne .L33
  .L31x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L34
  .L33:
  test r12, r12
  jne .L35
  .L33x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L36
  .L35:
  call rt_trap_impossible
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
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 0
  jne .L37
  .L1x:
  mov rdx, [rbp-24]
  mov rdx, [rdx+8]
  mov rbx, [rdx]
  cmp rbx, 202
  jne .L39
  lea rax, [rip + rt_zero_ctor]
  jmp .L40
  .L39:
  cmp rbx, 201
  jne .L41
  .L39x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L42
  .L41:
  cmp rbx, 200
  jne .L43
  .L41x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L44
  .L43:
  cmp rbx, 199
  jne .L45
  .L43x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L46
  .L45:
  cmp rbx, 198
  jne .L47
  .L45x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L48
  .L47:
  cmp rbx, 197
  jne .L49
  .L47x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L50
  .L49:
  cmp rbx, 196
  jne .L51
  .L49x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L52
  .L51:
  cmp rbx, 195
  jne .L53
  .L51x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L54
  .L53:
  cmp rbx, 194
  jne .L55
  .L53x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  cmp rbx, 193
  jne .L57
  .L55x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L58
  .L57:
  cmp rbx, 192
  jne .L59
  .L57x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  cmp rbx, 191
  jne .L61
  .L59x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L62
  .L61:
  cmp rbx, 190
  jne .L63
  .L61x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L64
  .L63:
  cmp rbx, 189
  jne .L65
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L66
  .L65:
  cmp rbx, 188
  jne .L67
  .L65x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  cmp rbx, 187
  jne .L69
  .L67x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  cmp rbx, 186
  jne .L71
  .L69x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L72
  .L71:
  cmp rbx, 185
  jne .L73
  .L71x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  cmp rbx, 184
  jne .L75
  .L73x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L76
  .L75:
  cmp rbx, 183
  jne .L77
  .L75x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L78
  .L77:
  cmp rbx, 182
  jne .L79
  .L77x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L80
  .L79:
  cmp rbx, 181
  jne .L81
  .L79x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L82
  .L81:
  cmp rbx, 180
  jne .L83
  .L81x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L84
  .L83:
  cmp rbx, 179
  jne .L85
  .L83x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L86
  .L85:
  cmp rbx, 178
  jne .L87
  .L85x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L88
  .L87:
  cmp rbx, 177
  jne .L89
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  cmp rbx, 176
  jne .L91
  .L89x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L92
  .L91:
  cmp rbx, 175
  jne .L93
  .L91x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L94
  .L93:
  cmp rbx, 174
  jne .L95
  .L93x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L96
  .L95:
  cmp rbx, 173
  jne .L97
  .L95x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L98
  .L97:
  cmp rbx, 172
  jne .L99
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  cmp rbx, 171
  jne .L101
  .L99x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
  cmp rbx, 170
  jne .L103
  .L101x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L104
  .L103:
  cmp rbx, 169
  jne .L105
  .L103x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L106
  .L105:
  cmp rbx, 168
  jne .L107
  .L105x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L108
  .L107:
  cmp rbx, 167
  jne .L109
  .L107x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L110
  .L109:
  cmp rbx, 166
  jne .L111
  .L109x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L112
  .L111:
  cmp rbx, 165
  jne .L113
  .L111x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L114
  .L113:
  cmp rbx, 164
  jne .L115
  .L113x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L116
  .L115:
  cmp rbx, 163
  jne .L117
  .L115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L118
  .L117:
  cmp rbx, 162
  jne .L119
  .L117x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  cmp rbx, 161
  jne .L121
  .L119x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  cmp rbx, 160
  jne .L123
  .L121x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L124
  .L123:
  cmp rbx, 159
  jne .L125
  .L123x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L126
  .L125:
  cmp rbx, 158
  jne .L127
  .L125x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L128
  .L127:
  cmp rbx, 157
  jne .L129
  .L127x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L130
  .L129:
  cmp rbx, 156
  jne .L131
  .L129x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L132
  .L131:
  cmp rbx, 155
  jne .L133
  .L131x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L134
  .L133:
  cmp rbx, 154
  jne .L135
  .L133x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L136
  .L135:
  cmp rbx, 153
  jne .L137
  .L135x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L138
  .L137:
  cmp rbx, 152
  jne .L139
  .L137x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L140
  .L139:
  cmp rbx, 151
  jne .L141
  .L139x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L142
  .L141:
  cmp rbx, 146
  jne .L143
  .L141x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L144
  .L143:
  cmp rbx, 150
  jne .L145
  .L143x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L146
  .L145:
  cmp rbx, 149
  jne .L147
  .L145x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L148
  .L147:
  cmp rbx, 148
  jne .L149
  .L147x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L150
  .L149:
  cmp rbx, 147
  jne .L151
  .L149x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L152
  .L151:
  cmp rbx, 145
  jne .L153
  .L151x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L154
  .L153:
  cmp rbx, 144
  jne .L155
  .L153x:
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
  jmp .L156
  .L155:
  cmp rbx, 143
  jne .L157
  .L155x:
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
  jmp .L158
  .L157:
  cmp rbx, 142
  jne .L159
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  cmp rbx, 141
  jne .L161
  .L159x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp rbx, 140
  jne .L163
  .L161x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L164
  .L163:
  cmp rbx, 139
  jne .L165
  .L163x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L166
  .L165:
  cmp rbx, 138
  jne .L167
  .L165x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L168
  .L167:
  cmp rbx, 137
  jne .L169
  .L167x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L170
  .L169:
  cmp rbx, 136
  jne .L171
  .L169x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L172
  .L171:
  cmp rbx, 135
  jne .L173
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L174
  .L173:
  cmp rbx, 134
  jne .L175
  .L173x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L176
  .L175:
  cmp rbx, 133
  jne .L177
  .L175x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L178
  .L177:
  cmp rbx, 132
  jne .L179
  .L177x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L180
  .L179:
  cmp rbx, 131
  jne .L181
  .L179x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L182
  .L181:
  cmp rbx, 130
  jne .L183
  .L181x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L184
  .L183:
  cmp rbx, 129
  jne .L185
  .L183x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L186
  .L185:
  cmp rbx, 128
  jne .L187
  .L185x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L188
  .L187:
  cmp rbx, 127
  jne .L189
  .L187x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L190
  .L189:
  cmp rbx, 126
  jne .L191
  .L189x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L192
  .L191:
  cmp rbx, 125
  jne .L193
  .L191x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L194
  .L193:
  cmp rbx, 124
  jne .L195
  .L193x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L196
  .L195:
  cmp rbx, 123
  jne .L197
  .L195x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L198
  .L197:
  cmp rbx, 122
  jne .L199
  .L197x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L200
  .L199:
  cmp rbx, 121
  jne .L201
  .L199x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L202
  .L201:
  cmp rbx, 120
  jne .L203
  .L201x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L204
  .L203:
  cmp rbx, 119
  jne .L205
  .L203x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L206
  .L205:
  cmp rbx, 118
  jne .L207
  .L205x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L208
  .L207:
  cmp rbx, 117
  jne .L209
  .L207x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L210
  .L209:
  cmp rbx, 116
  jne .L211
  .L209x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L212
  .L211:
  cmp rbx, 115
  jne .L213
  .L211x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L214
  .L213:
  cmp rbx, 114
  jne .L215
  .L213x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L216
  .L215:
  cmp rbx, 113
  jne .L217
  .L215x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L218
  .L217:
  cmp rbx, 112
  jne .L219
  .L217x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L220
  .L219:
  cmp rbx, 111
  jne .L221
  .L219x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L222
  .L221:
  cmp rbx, 110
  jne .L223
  .L221x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L224
  .L223:
  cmp rbx, 109
  jne .L225
  .L223x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L226
  .L225:
  cmp rbx, 108
  jne .L227
  .L225x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L228
  .L227:
  cmp rbx, 107
  jne .L229
  .L227x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L230
  .L229:
  cmp rbx, 106
  jne .L231
  .L229x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  cmp rbx, 105
  jne .L233
  .L231x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L234
  .L233:
  cmp rbx, 104
  jne .L235
  .L233x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L236
  .L235:
  cmp rbx, 103
  jne .L237
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L238
  .L237:
  cmp rbx, 102
  jne .L239
  .L237x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L240
  .L239:
  cmp rbx, 101
  jne .L241
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L242
  .L241:
  cmp rbx, 100
  jne .L243
  .L241x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  cmp rbx, 99
  jne .L245
  .L243x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L246
  .L245:
  cmp rbx, 98
  jne .L247
  .L245x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L248
  .L247:
  cmp rbx, 97
  jne .L249
  .L247x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L250
  .L249:
  cmp rbx, 96
  jne .L251
  .L249x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L252
  .L251:
  cmp rbx, 95
  jne .L253
  .L251x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L254
  .L253:
  cmp rbx, 94
  jne .L255
  .L253x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L256
  .L255:
  cmp rbx, 93
  jne .L257
  .L255x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L258
  .L257:
  cmp rbx, 92
  jne .L259
  .L257x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L260
  .L259:
  cmp rbx, 91
  jne .L261
  .L259x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L262
  .L261:
  cmp rbx, 90
  jne .L263
  .L261x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L264
  .L263:
  cmp rbx, 89
  jne .L265
  .L263x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  cmp rbx, 88
  jne .L267
  .L265x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  cmp rbx, 87
  jne .L269
  .L267x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L270
  .L269:
  cmp rbx, 86
  jne .L271
  .L269x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L272
  .L271:
  cmp rbx, 85
  jne .L273
  .L271x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L274
  .L273:
  cmp rbx, 84
  jne .L275
  .L273x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-224], rdx
  lea rax, [rip + .Llit_2]
  mov qword ptr [rbp-232], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-248], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-248]
  mov qword ptr [rdx], rax
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L276
  .L275:
  cmp rbx, 83
  jne .L277
  .L275x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L278
  .L277:
  cmp rbx, 82
  jne .L279
  .L277x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L280
  .L279:
  cmp rbx, 81
  jne .L281
  .L279x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L282
  .L281:
  cmp rbx, 80
  jne .L283
  .L281x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L284
  .L283:
  cmp rbx, 79
  jne .L285
  .L283x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L286
  .L285:
  cmp rbx, 78
  jne .L287
  .L285x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L288
  .L287:
  cmp rbx, 77
  jne .L289
  .L287x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L290
  .L289:
  cmp rbx, 76
  jne .L291
  .L289x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L292
  .L291:
  cmp rbx, 75
  jne .L293
  .L291x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L294
  .L293:
  cmp rbx, 74
  jne .L295
  .L293x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L296
  .L295:
  cmp rbx, 73
  jne .L297
  .L295x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L298
  .L297:
  cmp rbx, 72
  jne .L299
  .L297x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L300
  .L299:
  cmp rbx, 71
  jne .L301
  .L299x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L302
  .L301:
  cmp rbx, 70
  jne .L303
  .L301x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L304
  .L303:
  cmp rbx, 69
  jne .L305
  .L303x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L306
  .L305:
  cmp rbx, 68
  jne .L307
  .L305x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L308
  .L307:
  cmp rbx, 67
  jne .L309
  .L307x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L310
  .L309:
  cmp rbx, 66
  jne .L311
  .L309x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L312
  .L311:
  cmp rbx, 65
  jne .L313
  .L311x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L314
  .L313:
  cmp rbx, 64
  jne .L315
  .L313x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L316
  .L315:
  cmp rbx, 63
  jne .L317
  .L315x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L318
  .L317:
  cmp rbx, 62
  jne .L319
  .L317x:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-288], rdx
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-304], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-312], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L320
  .L319:
  cmp rbx, 61
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-352], rdx
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-360], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-368], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-376], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-376]
  mov qword ptr [rdx], rax
  mov rax, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-384], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L322
  .L321:
  cmp rbx, 60
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-416], rdx
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-424], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-432], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L324
  .L323:
  cmp rbx, 59
  jne .L325
  .L323x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-480], rdx
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-488], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L326
  .L325:
  cmp rbx, 58
  jne .L327
  .L325x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L328
  .L327:
  cmp rbx, 57
  jne .L329
  .L327x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L330
  .L329:
  cmp rbx, 56
  jne .L331
  .L329x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L332
  .L331:
  cmp rbx, 55
  jne .L333
  .L331x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L334
  .L333:
  cmp rbx, 54
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_3]
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  lea rax, [rip + .Llit_4]
  mov qword ptr [rbp-552], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-560], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-568], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-568]
  mov qword ptr [rdx], rax
  mov rax, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-576], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L336
  .L335:
  cmp rbx, 53
  jne .L337
  .L335x:
  lea rax, [rip + .Llit_5]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  lea rax, [rip + .Llit_6]
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-632], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-632]
  mov qword ptr [rdx], rax
  mov rax, [rbp-624]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-640], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L338
  .L337:
  cmp rbx, 52
  jne .L339
  .L337x:
  lea rax, [rip + .Llit_7]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  lea rax, [rip + .Llit_8]
  mov qword ptr [rbp-680], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-688], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-696], rax
  mov rax, [rbp-672]
  mov rdx, [rbp-696]
  mov qword ptr [rdx], rax
  mov rax, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-704], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L340
  .L339:
  cmp rbx, 51
  jne .L341
  .L339x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-736], rdx
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-744], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-752], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-760], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-760]
  mov qword ptr [rdx], rax
  mov rax, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-768], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L342
  .L341:
  cmp rbx, 50
  jne .L343
  .L341x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L344
  .L343:
  cmp rbx, 49
  jne .L345
  .L343x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L346
  .L345:
  cmp rbx, 48
  jne .L347
  .L345x:
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-808], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-816], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-824]
  mov qword ptr [rdx], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-832], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L348
  .L347:
  cmp rbx, 47
  jne .L349
  .L347x:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-848]
  mov qword ptr [rdx+8], rax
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
  jmp .L350
  .L349:
  cmp rbx, 46
  jne .L351
  .L349x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L352
  .L351:
  cmp rbx, 45
  jne .L353
  .L351x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L354
  .L353:
  cmp rbx, 44
  jne .L355
  .L353x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L356
  .L355:
  cmp rbx, 43
  jne .L357
  .L355x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L358
  .L357:
  cmp rbx, 42
  jne .L359
  .L357x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L360
  .L359:
  cmp rbx, 41
  jne .L361
  .L359x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L362
  .L361:
  cmp rbx, 40
  jne .L363
  .L361x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L364
  .L363:
  cmp rbx, 39
  jne .L365
  .L363x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L366
  .L365:
  cmp rbx, 38
  jne .L367
  .L365x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-920], rdx
  lea rax, [rip + .Llit_2]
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
  jmp .L368
  .L367:
  cmp rbx, 37
  jne .L369
  .L367x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L370
  .L369:
  cmp rbx, 36
  jne .L371
  .L369x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L372
  .L371:
  cmp rbx, 35
  jne .L373
  .L371x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L374
  .L373:
  cmp rbx, 34
  jne .L375
  .L373x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L376
  .L375:
  cmp rbx, 33
  jne .L377
  .L375x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L378
  .L377:
  cmp rbx, 32
  jne .L379
  .L377x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L380
  .L379:
  cmp rbx, 31
  jne .L381
  .L379x:
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 10
  mov qword ptr [rbp-976], rdx
  lea rax, [rip + .Llit_2]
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
  jmp .L382
  .L381:
  cmp rbx, 30
  jne .L383
  .L381x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L384
  .L383:
  cmp rbx, 29
  jne .L385
  .L383x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L386
  .L385:
  cmp rbx, 28
  jne .L387
  .L385x:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1032], rdx
  lea rax, [rip + .Llit_15]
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
  jmp .L388
  .L387:
  cmp rbx, 27
  jne .L389
  .L387x:
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1088], rdx
  lea rax, [rip + .Llit_16]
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
  jmp .L390
  .L389:
  cmp rbx, 26
  jne .L391
  .L389x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L392
  .L391:
  cmp rbx, 25
  jne .L393
  .L391x:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1144], rdx
  lea rax, [rip + .Llit_17]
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
  jmp .L394
  .L393:
  cmp rbx, 24
  jne .L395
  .L393x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-1200], rdx
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-1208], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1200]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1232], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L396
  .L395:
  cmp rbx, 23
  jne .L397
  .L395x:
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1256], rdx
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-1264], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1280]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L398
  .L397:
  cmp rbx, 22
  jne .L399
  .L397x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L400
  .L399:
  cmp rbx, 21
  jne .L401
  .L399x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  cmp rbx, 20
  jne .L403
  .L401x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L404
  .L403:
  cmp rbx, 19
  jne .L405
  .L403x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L406
  .L405:
  cmp rbx, 18
  jne .L407
  .L405x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L408
  .L407:
  cmp rbx, 17
  jne .L409
  .L407x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L410
  .L409:
  cmp rbx, 16
  jne .L411
  .L409x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L412
  .L411:
  cmp rbx, 15
  jne .L413
  .L411x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L414
  .L413:
  cmp rbx, 14
  jne .L415
  .L413x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L416
  .L415:
  cmp rbx, 13
  jne .L417
  .L415x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L418
  .L417:
  cmp rbx, 12
  jne .L419
  .L417x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L420
  .L419:
  cmp rbx, 11
  jne .L421
  .L419x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L422
  .L421:
  cmp rbx, 10
  jne .L423
  .L421x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L424
  .L423:
  cmp rbx, 9
  jne .L425
  .L423x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L426
  .L425:
  cmp rbx, 8
  jne .L427
  .L425x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L428
  .L427:
  cmp rbx, 7
  jne .L429
  .L427x:
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1312], rdx
  lea rax, [rip + .Llit_20]
  mov qword ptr [rbp-1320], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1336], rax
  mov rax, [rbp-1312]
  mov rdx, [rbp-1336]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L430
  .L429:
  cmp rbx, 6
  jne .L431
  .L429x:
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-1384], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1400], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1400]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1408], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L432
  .L431:
  cmp rbx, 5
  jne .L433
  .L431x:
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1440], rdx
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-1448], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L434
  .L433:
  cmp rbx, 4
  jne .L435
  .L433x:
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-1488], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1504], rdx
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-1512], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1528], rax
  mov rax, [rbp-1504]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1536], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L436
  .L435:
  cmp rbx, 3
  jne .L437
  .L435x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L438
  .L437:
  cmp rbx, 2
  jne .L439
  .L437x:
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1568], rdx
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-1576], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1584], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1568]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1584]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1600]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L440
  .L439:
  cmp rbx, 1
  jne .L441
  .L439x:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1616], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1632], rdx
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1640], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1656], rax
  mov rax, [rbp-1632]
  mov rdx, [rbp-1656]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1664], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L442
  .L441:
  test rbx, rbx
  jne .L443
  .L441x:
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-1680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1696], rdx
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-1704], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1720], rax
  mov rax, [rbp-1696]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L444
  .L443:
  call rt_trap_impossible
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
  .L50:
  .L48:
  .L46:
  .L44:
  .L42:
  .L40:
  jmp .L38
  .L37:
  call rt_trap_impossible
  .L38:
  .L2:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs:
  mov rax, 6874
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2560
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L445:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 10
  jne .L446
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-64], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-80], rdx
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-144], rax
  call rt_alloc32
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-160], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-184], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-192], rax
  mov rax, 0
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-248], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-256], rax
  call rt_alloc32
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 38
  mov rax, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-272], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-280], rax
  mov qword ptr [rbp-288], rax
  mov rax, 8
  mov qword ptr [rbp-296], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-296]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-312], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-320], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-336], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-352], rax
  mov rax, 8
  mov qword ptr [rbp-360], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov rax, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-376], rdx
  call rt_alloc32
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-392], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-448], rdx
  call rt_alloc32
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-464], rdx
  call rt_alloc32
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-480], rdx
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-504], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L447
  .L446:
  cmp rbx, 9
  jne .L448
  .L446x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-520], rax
  mov qword ptr [rbp-528], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-544], rdx
  mov rax, [rbp-512]
  mov qword ptr [rbp-552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-568], rdx
  call rt_alloc32
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-584], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-592], rax
  call rt_alloc32
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-608], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-616], rax
  mov rax, [rbp-520]
  mov rdx, [rbp-616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L449
  .L448:
  cmp rbx, 8
  jne .L450
  .L448x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-624], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-640], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-640]
  mov qword ptr [rdx], rax
  mov rax, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L451
  .L450:
  cmp rbx, 7
  jne .L452
  .L450x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-648], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-672], rdx
  mov rax, 0
  mov qword ptr [rbp-680], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-696], rdx
  call rt_alloc32
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-712], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-736], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-744], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-760], rdx
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-776], rdx
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-816], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-832], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-840], rax
  call rt_alloc32
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-856], rdx
  call rt_alloc32
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-872], rdx
  call rt_alloc32
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-888], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-896]
  mov qword ptr [rdx], rax
  mov rax, [rbp-888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L453
  .L452:
  cmp rbx, 6
  jne .L454
  .L452x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-904], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-912], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-944], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-944]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-960], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-984], rdx
  mov rax, 0
  mov qword ptr [rbp-992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1008], rdx
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-984]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1024], rdx
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1040], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1064], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1064]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1080], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1088], rax
  call rt_alloc32
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1104], rdx
  call rt_alloc32
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1120], rdx
  call rt_alloc32
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1144], rax
  mov rax, [rbp-904]
  mov rdx, [rbp-1144]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L455
  .L454:
  cmp rbx, 5
  jne .L456
  .L454x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1152], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1176]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1192], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1192]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1208], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1232], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1256], rdx
  call rt_alloc32
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1272], rdx
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1312], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1312]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1328], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1336], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1352], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-1360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1376], rdx
  call rt_alloc32
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1392], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1400], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1400]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1416], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1424]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1472], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1496], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1496]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1512], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1536], rdx
  call rt_alloc32
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1552], rdx
  call rt_alloc32
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1568], rdx
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1584]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1600], rdx
  call rt_alloc32
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1600]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1616], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1624], rax
  mov rax, [rbp-1152]
  mov rdx, [rbp-1624]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L457
  .L456:
  cmp rbx, 4
  jne .L458
  .L456x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1632], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-1640], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1648], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1656]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1672], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1648]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1672]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1688], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1712], rdx
  mov rax, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov qword ptr [rbp-1720], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1728], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1736], rdx
  call rt_alloc32
  mov qword ptr [rbp-1744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1752], rdx
  mov rax, [rbp-24]
  mov qword ptr [rbp-1760], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1776], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-1784], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1784]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1800], rdx
  call rt_alloc32
  mov qword ptr [rbp-1808], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1816], rdx
  lea rax, [rip + .Llit_37]
  mov qword ptr [rbp-1824], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1832], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-1840], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1856], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1864], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1856]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1872], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1880], rax
  call rt_alloc32
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1880]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1896], rdx
  call rt_alloc32
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1896]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1912], rdx
  call rt_alloc32
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1912]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1928], rdx
  call rt_alloc32
  mov qword ptr [rbp-1936], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1928]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1952], rax
  mov rax, [rbp-1632]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1944]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L459
  .L458:
  cmp rbx, 3
  jne .L460
  .L458x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1960], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-1968], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-1976], rax
  mov rax, 0
  sub rax, 1
  mov qword ptr [rbp-1984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1992], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1984]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2000], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2008], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2000]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2016], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2024], rax
  call rt_alloc32
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2024]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2040], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2048], rax
  mov rax, [rbp-1960]
  mov rdx, [rbp-2048]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2040]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L461
  .L460:
  cmp rbx, 2
  jne .L462
  .L460x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2056], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2064], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2088], rdx
  mov rax, [rbp-32]
  mov qword ptr [rbp-2096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2112], rdx
  call rt_alloc32
  mov qword ptr [rbp-2120], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2128], rdx
  mov rax, [rbp-2056]
  mov qword ptr [rbp-2136], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2144], rax
  call rt_alloc32
  mov qword ptr [rbp-2152], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-2136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2160], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2168], rax
  call rt_alloc32
  mov qword ptr [rbp-2176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2184], rdx
  call rt_alloc32
  mov qword ptr [rbp-2192], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2208], rax
  mov rax, [rbp-2064]
  mov rdx, [rbp-2208]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L463
  .L462:
  cmp rbx, 1
  jne .L464
  .L462x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2224], rax
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2232], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2240], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-2248], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2264], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2272], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-2232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2240]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2280], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2288], rax
  call rt_alloc32
  mov qword ptr [rbp-2296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2304], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2312], rax
  mov rax, [rbp-2224]
  mov rdx, [rbp-2312]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L465
  .L464:
  test rbx, rbx
  jne .L466
  .L464x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2320], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2328], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2336], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2344], rax
  mov rax, [rbp-32]
  mov qword ptr [rbp-2352], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2368], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2376], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-2336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2368]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2384], rdx
  lea rax, [rip + .Llit_38]
  mov qword ptr [rbp-2392], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2400], rax
  mov rax, 1
  mov qword ptr [rbp-2408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2416], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2408]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2424], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-2392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2400]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2424]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2440], rdx
  lea rax, [rip + .Llit_39]
  mov qword ptr [rbp-2448], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-2456], rax
  mov rax, 1
  mov qword ptr [rbp-2464], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2472], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2464]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2480], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2488], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-2448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2456]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2480]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2496], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2504], rax
  call rt_alloc32
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2520], rdx
  call rt_alloc32
  mov qword ptr [rbp-2528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2536], rdx
  call rt_alloc32
  mov qword ptr [rbp-2544], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2536]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2552], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2560], rax
  mov rax, [rbp-2328]
  mov rdx, [rbp-2560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2552]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L467
  .L466:
  call rt_trap_impossible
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNoWrap
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNoWrap:
  mov rax, 6875
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L468:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L469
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
  jmp .L470
  .L469:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
  .L470:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNormalized
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNormalized:
  mov rax, 6876
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L471:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L472
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_21]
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
  lea rax, [rip + .Llit_38]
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
  lea rax, [rip + .Llit_39]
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
  jmp .L473
  .L472:
  cmp qword ptr [rbp-48], 1
  jne .L474
  .L472x:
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
  lea rax, [rip + .Llit_38]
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
  lea rax, [rip + .Llit_39]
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
  jmp .L475
  .L474:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
  .L475:
  .L473:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv:
  mov rax, 6877
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L476:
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
  jne .L477
  mov rax, rbx
  jmp .L478
  .L477:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L478:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift:
  mov rax, 6878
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
  .L479:
  mov rax, [rbp-16]
  test rax, rax
  jg .L480
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L481
  .L480:
  mov qword ptr [rbp-72], r14
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-80], rax
  mov rdi, r14
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L482
  mov rax, 1
  jmp .L483x
  .L482:
  mov qword ptr [rbp-88], r13
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-96], rax
  mov rdi, r13
  mov rsi, rax
  call rt_gt_int
  .L483:
  test rax, rax
  je .L484
  .L483x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L485
  .L484:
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
  xor rax, rax
  mov r11, [rbp-128]
  mov r10, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  cmp r11, r10
  setg al
  test rax, rax
  je .L486
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L487
  .L486:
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
  jne .L488
  mov rax, 0
  jmp .L489
  .L488:
  mov rax, r12
  mov r11, [rbp-168]
  sub rax, r11
  shl rax, 1
  sar rax, 1
  .L489:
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
  je .L490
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
  jmp .L479
  .L490:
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
  jmp .L479
  .L487:
  .L485:
  .L481:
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
  mov rax, 6879
  mov [rip + rt_alloc_owner], rax
  push rbx
  push r12
  push r13
  push r14
  push r15
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L492:
  cmp rbx, 5
  jge .L493
  .L492x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L494
  .L493:
  mov rdi, 4611686018427387903
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-24], rax
  mov rax, 4611686018427387903
  mov r11, [rbp-24]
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
  mov r14, rax
  mov rax, [rbp-40]
  mov r11, r14
  imul r11, rbx
  sub rax, r11
  shl rax, 1
  sar rax, 1
  add rax, 4
  shl rax, 1
  sar rax, 1
  mov r12, rax
  cmp rax, rbx
  jl .L495
  mov rax, 4
  mov r11, [rbp-24]
  imul rax, r11
  add rax, r14
  add rax, 1
  shl rax, 1
  sar rax, 1
  jmp .L496
  .L495:
  mov rax, 4
  mov r11, [rbp-24]
  imul rax, r11
  add rax, r14
  shl rax, 1
  sar rax, 1
  .L496:
  mov qword ptr [rbp-72], rax
  cmp r12, rbx
  jl .L497
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L498
  .L497:
  mov rax, r12
  .L498:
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
  .L494:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r15
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift:
  mov rax, 6880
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
  .L499:
  test r13, r13
  jg .L500
  .L499x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L501
  .L500:
  cmp rbx, 1
  jne .L502
  .L500x:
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
  jmp .L503
  .L502:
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
  jne .L504
  sub r13, 1
  mov rax, rbx
  test rax, rax
  lea r11, [rax+1]
  cmovns r11, rax
  sar r11, 1
  mov rbx, r11
  add r12, 1
  jmp .L499
  .L504:
  lea rax, [rip + rt_zero_ctor]
  .L505:
  .L503:
  .L501:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_divPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_divPlanOf:
  mov rax, 6881
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L506:
  test rbx, rbx
  jne .L507
  .L506x:
  mov rax, 1
  jmp .L508x
  .L507:
  xor rax, rax
  cmp rbx, -1
  sete al
  .L508:
  test rax, rax
  je .L509
  .L508x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L510
  .L509:
  test rbx, rbx
  jge .L511
  .L509x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L512
  .L511:
  cmp rbx, 2147483647
  jle .L513
  .L511x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L514
  .L513:
  mov rdi, 64
  mov rsi, rbx
  mov rdx, 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L515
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
  jmp .L516
  .L515:
  cmp qword ptr [rbp-32], 0
  jne .L517
  .L515x:
  mov rdi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedMagicOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L519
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
  jmp .L520
  .L519:
  cmp qword ptr [rbp-88], 0
  jne .L521
  .L519x:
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
  jmp .L522
  .L521:
  call rt_trap_impossible
  .L522:
  .L520:
  jmp .L518
  .L517:
  call rt_trap_impossible
  .L518:
  .L516:
  .L514:
  .L512:
  .L510:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_branchInverse
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_branchInverse:
  mov rax, 6882
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L523:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_40]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L524
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L525
  .L524:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_42]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L526
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L527
  .L526:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L528
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L529
  .L528:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L530
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L531
  .L530:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L532
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L533
  .L532:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L534
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L535
  .L534:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L536
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L537
  .L536:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L538
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L539
  .L538:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L540
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L541
  .L540:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L542
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L543
  .L542:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L544
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L545
  .L544:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L546
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L547
  .L546:
  lea rax, [rip + rt_zero_ctor]
  .L547:
  .L545:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt:
  mov rax, 6883
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L548:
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
  lea rax, [rip + .Llit_56]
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
  lea rax, [rip + .Llit_25]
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
  lea rax, [rip + .Llit_25]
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
  mov rax, 6884
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L549:
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt:
  mov rax, 6885
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L550:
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
  lea rax, [rip + .Llit_11]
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
  lea rax, [rip + .Llit_57]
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
  lea rax, [rip + .Llit_25]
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
  lea rax, [rip + .Llit_23]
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
  mov rax, 6886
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
  mov rax, 6887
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
  .L551:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L552
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_13]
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
  jmp .L553
  .L552:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L554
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
  jmp .L555
  .L554:
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L556
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_61]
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
  jmp .L557
  .L556:
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L558
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_63]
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
  jmp .L559
  .L558:
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L560
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_65]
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
  jmp .L561
  .L560:
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_66]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L562
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_67]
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
  jmp .L563
  .L562:
  lea rax, [rip + rt_zero_ctor]
  .L563:
  .L561:
  .L559:
  .L557:
  .L555:
  .L553:
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrs:
  mov rax, 6888
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L564:
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrsAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg:
  mov rax, 6889
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L565:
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
  je .L566
  mov rax, 1
  jmp .L567
  .L566:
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
  .L567:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch:
  mov rax, 6890
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L568:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L569
  mov rax, 1
  jmp .L570x
  .L569:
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
  .L570:
  test rax, rax
  je .L571
  .L570x:
  mov rax, 1
  jmp .L572
  .L571:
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
  .L572:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled:
  mov rax, 6891
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L573:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 56
  jne .L574
  mov rax, 1
  jmp .L575
  .L574:
  cmp rbx, 62
  jne .L576
  .L574x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L577
  .L576:
  cmp rbx, 37
  jne .L578
  .L576x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L579
  .L578:
  cmp rbx, 36
  jne .L580
  .L578x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L581
  .L580:
  cmp rbx, 35
  jne .L582
  .L580x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L583
  .L582:
  mov rax, 0
  .L583:
  .L581:
  .L579:
  .L577:
  .L575:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg:
  mov rax, 6892
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L584:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L585
  mov rax, [rbp-24]
  jmp .L586
  .L585:
  mov rax, [rbp-32]
  .L586:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead:
  mov rax, 6893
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
  .L587:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L588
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
  jmp .L589
  .L588:
  cmp rbx, 3
  jne .L590
  .L588x:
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
  jmp .L591
  .L590:
  cmp rbx, 2
  jne .L592
  .L590x:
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
  jmp .L593
  .L592:
  test rbx, rbx
  jne .L594
  .L592x:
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
  jmp .L595
  .L594:
  mov rax, [rbp-32]
  .L595:
  .L593:
  .L591:
  .L589:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg:
  mov rax, 6894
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
  .L596:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 32
  jne .L597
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
  jmp .L598
  .L597:
  cmp rbx, 31
  jne .L599
  .L597x:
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
  jmp .L600
  .L599:
  cmp rbx, 30
  jne .L601
  .L599x:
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
  jmp .L602
  .L601:
  cmp rbx, 16
  jne .L603
  .L601x:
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
  jmp .L604
  .L603:
  cmp rbx, 15
  jne .L605
  .L603x:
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
  jmp .L606
  .L605:
  cmp rbx, 14
  jne .L607
  .L605x:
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
  jmp .L608
  .L607:
  cmp rbx, 12
  jne .L609
  .L607x:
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
  jmp .L610
  .L609:
  cmp rbx, 11
  jne .L611
  .L609x:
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
  jmp .L612
  .L611:
  cmp rbx, 10
  jne .L613
  .L611x:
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
  jmp .L614
  .L613:
  cmp rbx, 9
  jne .L615
  .L613x:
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
  jmp .L616
  .L615:
  cmp rbx, 8
  jne .L617
  .L615x:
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
  jmp .L618
  .L617:
  cmp rbx, 7
  jne .L619
  .L617x:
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
  jmp .L620
  .L619:
  cmp rbx, 6
  jne .L621
  .L619x:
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
  jmp .L622
  .L621:
  cmp rbx, 5
  jne .L623
  .L621x:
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
  jmp .L624
  .L623:
  cmp rbx, 4
  jne .L625
  .L623x:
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
  jmp .L626
  .L625:
  cmp rbx, 3
  jne .L627
  .L625x:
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
  jmp .L628
  .L627:
  cmp rbx, 2
  jne .L629
  .L627x:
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
  jmp .L630
  .L629:
  cmp rbx, 1
  jne .L631
  .L629x:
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
  jmp .L632
  .L631:
  cmp rbx, 62
  jne .L633
  .L631x:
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
  jmp .L634
  .L633:
  cmp rbx, 40
  jne .L635
  .L633x:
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
  jmp .L636
  .L635:
  cmp rbx, 37
  jne .L637
  .L635x:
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
  jmp .L638
  .L637:
  cmp rbx, 49
  jne .L639
  .L637x:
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
  jmp .L640
  .L639:
  cmp rbx, 52
  jne .L641
  .L639x:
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
  jmp .L642
  .L641:
  cmp rbx, 54
  jne .L643
  .L641x:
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
  jmp .L644
  .L643:
  cmp rbx, 55
  jne .L645
  .L643x:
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
  jmp .L646
  .L645:
  cmp rbx, 44
  jne .L647
  .L645x:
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
  jmp .L648
  .L647:
  cmp rbx, 43
  jne .L649
  .L647x:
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
  jmp .L650
  .L649:
  cmp rbx, 42
  jne .L651
  .L649x:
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
  jmp .L652
  .L651:
  cmp rbx, 41
  jne .L653
  .L651x:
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
  jmp .L654
  .L653:
  cmp rbx, 58
  jne .L655
  .L653x:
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
  jmp .L656
  .L655:
  cmp rbx, 28
  jne .L657
  .L655x:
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
  jmp .L658
  .L657:
  cmp rbx, 53
  jne .L659
  .L657x:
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
  jmp .L660
  .L659:
  cmp rbx, 21
  jne .L661
  .L659x:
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
  jmp .L662
  .L661:
  cmp rbx, 20
  jne .L663
  .L661x:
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
  jmp .L664
  .L663:
  cmp rbx, 25
  jne .L665
  .L663x:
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
  jmp .L666
  .L665:
  cmp rbx, 17
  jne .L667
  .L665x:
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
  jmp .L668
  .L667:
  test rbx, rbx
  jne .L669
  .L667x:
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
  jmp .L670
  .L669:
  cmp rbx, 23
  jne .L671
  .L669x:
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
  jmp .L672
  .L671:
  cmp rbx, 22
  jne .L673
  .L671x:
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
  jmp .L674
  .L673:
  cmp rbx, 24
  jne .L675
  .L673x:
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
  jmp .L676
  .L675:
  cmp rbx, 26
  jne .L677
  .L675x:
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
  jmp .L678
  .L677:
  mov rax, [rbp-32]
  .L678:
  .L676:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp:
  mov rax, 6895
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L679:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 22
  jne .L680
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L682
  mov rax, 1
  jmp .L683x
  .L682:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L683:
  test rax, rax
  je .L684
  .L683x:
  mov rax, 1
  jmp .L685
  .L684:
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L685:
  jmp .L681
  .L680:
  cmp qword ptr [rbp-32], 23
  jne .L686
  .L680x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rax, [rdx+16]
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L688
  mov rax, 1
  jmp .L689x
  .L688:
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  .L689:
  test rax, rax
  je .L690
  .L689x:
  mov rax, 1
  jmp .L691
  .L690:
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L691:
  jmp .L687
  .L686:
  mov rax, 0
  .L687:
  .L681:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc:
  mov rax, 6896
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L692:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L693
  mov rax, 1
  jmp .L694x
  .L693:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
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
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L696:
  test rax, rax
  je .L697
  .L696x:
  mov rax, 1
  jmp .L698x
  .L697:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L698:
  test rax, rax
  je .L699
  .L698x:
  mov rax, 1
  jmp .L700x
  .L699:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_70]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L700:
  test rax, rax
  je .L701
  .L700x:
  mov rax, 1
  jmp .L702
  .L701:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L702:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc:
  mov rax, 6897
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L703:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L704
  mov rax, 1
  jmp .L705x
  .L704:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_41]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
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
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_68]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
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
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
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
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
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
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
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
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L715:
  test rax, rax
  je .L716
  .L715x:
  mov rax, 1
  jmp .L717x
  .L716:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L717:
  test rax, rax
  je .L718
  .L717x:
  mov rax, 1
  jmp .L719x
  .L718:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_70]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L719:
  test rax, rax
  je .L720
  .L719x:
  mov rax, 1
  jmp .L721
  .L720:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L721:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp:
  mov rax, 6898
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L722:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L723
  mov rax, 1
  jmp .L724x
  .L723:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L724:
  test rax, rax
  je .L725
  .L724x:
  mov rax, 1
  jmp .L726x
  .L725:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L726:
  test rax, rax
  je .L727
  .L726x:
  mov rax, 1
  jmp .L728x
  .L727:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L728:
  test rax, rax
  je .L729
  .L728x:
  mov rax, 1
  jmp .L730
  .L729:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L730:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor:
  mov rax, 6899
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L731:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 22
  jne .L732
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
  je .L734
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
  .L734:
  mov rax, 0
  .L735:
  jmp .L733
  .L732:
  cmp qword ptr [rbp-40], 23
  jne .L736
  .L732x:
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
  je .L738
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
  .L738:
  mov rax, 0
  .L739:
  jmp .L737
  .L736:
  mov rax, 0
  .L737:
  .L733:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe:
  mov rax, 6900
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L740:
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor
  test rax, rax
  je .L741
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp
  test rax, rax
  je .L743
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc
  jmp .L744
  .L743:
  mov rax, 0
  .L744:
  test rax, rax
  je .L745
  .L744x:
  mov rax, 1
  jmp .L746
  .L745:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc
  .L746:
  jmp .L742
  .L741:
  mov rax, 0
  .L742:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests:
  mov rax, 6901
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 752
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L747:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L748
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
  jne .L750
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
  jne .L752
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
  jne .L754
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
  jne .L756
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
  je .L758
  mov rdi, [rbp-176]
  mov rsi, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
  jmp .L759
  .L758:
  mov rax, 0
  .L759:
  test rax, rax
  je .L760
  .L759x:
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
  jmp .L761
  .L760:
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
  .L761:
  jmp .L757
  .L756:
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
  .L757:
  jmp .L755
  .L754:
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
  .L755:
  jmp .L753
  .L752:
  cmp qword ptr [rbp-104], 35
  jne .L762
  .L752x:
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
  jne .L764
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
  jne .L766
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
  jne .L768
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
  jne .L770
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
  je .L772
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-336]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Core_x46_not
  jmp .L773
  .L772:
  mov rax, 0
  .L773:
  test rax, rax
  je .L774
  .L773x:
  mov rdi, [rbp-456]
  mov rsi, [rbp-48]
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
  jmp .L775
  .L774:
  mov rax, 0
  .L775:
  test rax, rax
  je .L776
  .L775x:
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
  jmp .L777
  .L776:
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
  .L777:
  jmp .L771
  .L770:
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
  .L771:
  jmp .L769
  .L768:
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
  .L769:
  jmp .L767
  .L766:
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
  .L767:
  jmp .L765
  .L764:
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
  .L765:
  jmp .L763
  .L762:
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
  .L763:
  .L753:
  jmp .L751
  .L750:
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
  .L751:
  jmp .L749
  .L748:
  cmp qword ptr [rbp-40], 0
  jne .L778
  .L748x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L779
  .L778:
  call rt_trap_impossible
  .L779:
  .L749:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable:
  mov rax, 6902
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L780:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L781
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
  jne .L783
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L784
  .L783:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L780
  .L784:
  jmp .L782
  .L781:
  cmp qword ptr [rbp-32], 0
  jne .L785
  .L781x:
  mov rax, 0
  jmp .L786
  .L785:
  call rt_trap_impossible
  .L786:
  .L782:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor:
  mov rax, 6903
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L787:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 23
  jne .L788
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L790
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L792
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L794
  mov rdx, [rbp-96]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L796
  mov rax, 1
  jmp .L797
  .L796:
  mov rax, 0
  .L797:
  jmp .L795
  .L794:
  mov rax, 0
  .L795:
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
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved:
  mov rax, 6904
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L798:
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
  je .L799
  mov rax, 1
  jmp .L800x
  .L799:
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
  .L800:
  test rax, rax
  je .L801
  .L800x:
  mov rax, 1
  jmp .L802x
  .L801:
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
  .L802:
  test rax, rax
  je .L803
  .L802x:
  mov rax, 1
  jmp .L804x
  .L803:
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
  .L804:
  test rax, rax
  je .L805
  .L804x:
  mov rax, 1
  jmp .L806
  .L805:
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
  .L806:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk:
  mov rax, 6905
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L807:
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
  je .L808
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
  jmp .L809
  .L808:
  mov rax, 0
  .L809:
  test rax, rax
  je .L810
  .L809x:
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
  .L810:
  mov rax, 0
  .L811:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy:
  mov rax, 6906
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
  .L812:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L813
  lea rax, [rip + rt_zero_ctor]
  jmp .L814
  .L813:
  cmp qword ptr [rbp-32], 1
  jne .L815
  .L813x:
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
  jne .L817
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
  jne .L819
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L821
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L823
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
  jne .L825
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
  jne .L827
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
  jne .L829
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L831
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L833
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
  jne .L835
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
  jne .L837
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
  jne .L839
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
  jne .L841
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 4
  jne .L843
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
  jne .L845
  mov rax, [rbp-432]
  cmp rax, 8
  jne .L847
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk
  test rax, rax
  je .L849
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
  jmp .L850
  .L849:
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
  .L850:
  jmp .L848
  .L847:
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
  .L848:
  jmp .L846
  .L845:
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
  .L846:
  jmp .L844
  .L843:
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
  .L844:
  jmp .L842
  .L841:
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
  .L842:
  jmp .L840
  .L839:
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
  .L840:
  jmp .L838
  .L837:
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
  .L838:
  jmp .L836
  .L835:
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
  .L836:
  jmp .L834
  .L833:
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
  .L834:
  jmp .L832
  .L831:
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
  .L832:
  jmp .L830
  .L829:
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
  .L830:
  jmp .L828
  .L827:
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
  .L828:
  jmp .L826
  .L825:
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
  .L826:
  jmp .L824
  .L823:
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
  .L824:
  jmp .L822
  .L821:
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
  .L822:
  jmp .L820
  .L819:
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
  .L820:
  jmp .L818
  .L817:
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
  .L818:
  jmp .L816
  .L815:
  call rt_trap_impossible
  .L816:
  .L814:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo:
  mov rax, 6907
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
  .L851:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L852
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
  jne .L854
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  je .L856
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L857
  .L856:
  mov rax, 0
  .L857:
  test rax, rax
  je .L858
  .L857x:
  mov rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L851
  .L858:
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
  .L859:
  jmp .L855
  .L854:
  cmp qword ptr [rbp-80], 63
  jne .L860
  .L854x:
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
  jmp .L861
  .L860:
  test rbx, rbx
  je .L862
  .L860x:
  mov rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L851
  .L862:
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 36
  jne .L864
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
  jmp .L865
  .L864:
  cmp qword ptr [rbp-192], 37
  jne .L866
  .L864x:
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
  jmp .L867
  .L866:
  cmp qword ptr [rbp-192], 56
  jne .L868
  .L866x:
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
  jmp .L869
  .L868:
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
  .L869:
  .L867:
  .L865:
  .L863:
  .L861:
  .L855:
  jmp .L853
  .L852:
  cmp qword ptr [rbp-48], 0
  jne .L870
  .L852x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L871
  .L870:
  call rt_trap_impossible
  .L871:
  .L853:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget:
  mov rax, 6908
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L872:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 61
  jne .L873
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
  .L873:
  cmp rbx, 19
  jne .L875
  .L873x:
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
  .L875:
  cmp rbx, 38
  jne .L877
  .L875x:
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
  .L877:
  cmp rbx, 36
  jne .L879
  .L877x:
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
  .L879:
  mov rax, [rbp-24]
  .L880:
  .L878:
  .L876:
  .L874:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam882
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam882:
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
  mov rax, 6909
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L881:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam882_2]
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
  mov rax, 6910
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L883:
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
  mov rax, 6911
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L884:
  mov rax, rdi
  cmp rax, -2147483648
  jl .L885
  xor rax, rax
  cmp rdi, 2147483647
  setle al
  jmp .L886
  .L885:
  mov rax, 0
  .L886:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf:
  mov rax, 6912
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L887:
  cmp rbx, 2
  jne .L888
  .L887x:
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
  jmp .L889
  .L888:
  cmp rbx, 3
  jne .L890
  .L888x:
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
  jmp .L891
  .L890:
  cmp rbx, 5
  jne .L892
  .L890x:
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
  jmp .L893
  .L892:
  cmp rbx, 9
  jne .L894
  .L892x:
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
  jmp .L895
  .L894:
  lea rax, [rip + rt_zero_ctor]
  .L895:
  .L893:
  .L891:
  .L889:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary:
  mov rax, 6913
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L896:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 56
  jne .L897
  mov rax, 1
  jmp .L898
  .L897:
  cmp rbx, 38
  jne .L899
  .L897x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L900
  .L899:
  cmp rbx, 62
  jne .L901
  .L899x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L902
  .L901:
  cmp rbx, 37
  jne .L903
  .L901x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L904
  .L903:
  cmp rbx, 36
  jne .L905
  .L903x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L906
  .L905:
  cmp rbx, 35
  jne .L907
  .L905x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L908
  .L907:
  mov rax, 0
  .L908:
  .L906:
  .L904:
  .L902:
  .L900:
  .L898:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg:
  mov rax, 6914
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L909:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L910
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L911
  .L910:
  cmp rbx, 1
  jne .L912
  .L910x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L913
  .L912:
  cmp rbx, 4
  jne .L914
  .L912x:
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
  je .L916
  mov rax, 1
  jmp .L917
  .L916:
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L917:
  jmp .L915
  .L914:
  cmp rbx, 3
  jne .L918
  .L914x:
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
  je .L920
  mov rax, 1
  jmp .L921
  .L920:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L921:
  jmp .L919
  .L918:
  cmp rbx, 2
  jne .L922
  .L918x:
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
  .L922:
  test rbx, rbx
  jne .L924
  .L922x:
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
  .L924:
  call rt_trap_impossible
  .L925:
  .L923:
  .L919:
  .L915:
  .L913:
  .L911:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg:
  mov rax, 6915
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 944
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L926:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 55
  jne .L927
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
  .L927:
  cmp rbx, 43
  jne .L929
  .L927x:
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
  .L929:
  cmp rbx, 42
  jne .L931
  .L929x:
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
  .L931:
  cmp rbx, 53
  jne .L933
  .L931x:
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
  .L933:
  cmp rbx, 49
  jne .L935
  .L933x:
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
  .L935:
  cmp rbx, 52
  jne .L937
  .L935x:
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
  .L937:
  cmp rbx, 41
  jne .L939
  .L937x:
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
  .L939:
  cmp rbx, 58
  jne .L941
  .L939x:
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
  .L941:
  cmp rbx, 40
  jne .L943
  .L941x:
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
  .L943:
  cmp rbx, 62
  jne .L945
  .L943x:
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
  .L945:
  cmp rbx, 37
  jne .L947
  .L945x:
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
  .L947:
  cmp rbx, 34
  jne .L949
  .L947x:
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
  je .L951
  mov rax, 1
  jmp .L952x
  .L951:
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
  .L952:
  test rax, rax
  je .L953
  .L952x:
  mov rax, 1
  jmp .L954
  .L953:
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
  .L954:
  jmp .L950
  .L949:
  cmp rbx, 33
  jne .L955
  .L949x:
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
  je .L957
  mov rax, 1
  jmp .L958x
  .L957:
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
  .L958:
  test rax, rax
  je .L959
  .L958x:
  mov rax, 1
  jmp .L960
  .L959:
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
  .L960:
  jmp .L956
  .L955:
  cmp rbx, 32
  jne .L961
  .L955x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L963
  mov rax, 1
  jmp .L964
  .L963:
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
  .L964:
  jmp .L962
  .L961:
  cmp rbx, 31
  jne .L965
  .L961x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L967
  mov rax, 1
  jmp .L968x
  .L967:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L968:
  test rax, rax
  je .L969
  .L968x:
  mov rax, 1
  jmp .L970
  .L969:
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
  .L970:
  jmp .L966
  .L965:
  cmp rbx, 30
  jne .L971
  .L965x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L973
  mov rax, 1
  jmp .L974x
  .L973:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L974:
  test rax, rax
  je .L975
  .L974x:
  mov rax, 1
  jmp .L976
  .L975:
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
  .L976:
  jmp .L972
  .L971:
  cmp rbx, 29
  jne .L977
  .L971x:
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
  .L977:
  cmp rbx, 28
  jne .L979
  .L977x:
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
  .L979:
  cmp rbx, 26
  jne .L981
  .L979x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L983
  mov rax, 1
  jmp .L984
  .L983:
  mov rdi, [rbp-16]
  mov rsi, [rbp-496]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L984:
  jmp .L982
  .L981:
  cmp rbx, 25
  jne .L985
  .L981x:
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
  je .L987
  mov rax, 1
  jmp .L988
  .L987:
  mov rdi, [rbp-16]
  mov rsi, [rbp-520]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L988:
  jmp .L986
  .L985:
  cmp rbx, 24
  jne .L989
  .L985x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L991
  mov rax, 1
  jmp .L992
  .L991:
  mov rdi, [rbp-16]
  mov rsi, [rbp-536]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L992:
  jmp .L990
  .L989:
  cmp rbx, 23
  jne .L993
  .L989x:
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
  je .L995
  mov rax, 1
  jmp .L996
  .L995:
  mov rdi, [rbp-16]
  mov rsi, [rbp-560]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L996:
  jmp .L994
  .L993:
  cmp rbx, 22
  jne .L997
  .L993x:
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
  je .L999
  mov rax, 1
  jmp .L1000
  .L999:
  mov rdi, [rbp-16]
  mov rsi, [rbp-576]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1000:
  jmp .L998
  .L997:
  cmp rbx, 21
  jne .L1001
  .L997x:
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
  .L1001:
  cmp rbx, 20
  jne .L1003
  .L1001x:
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
  .L1003:
  cmp rbx, 18
  jne .L1005
  .L1003x:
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
  .L1005:
  cmp rbx, 17
  jne .L1007
  .L1005x:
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
  .L1007:
  cmp rbx, 16
  jne .L1009
  .L1007x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-688]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1011
  mov rax, 1
  jmp .L1012
  .L1011:
  mov rdi, [rbp-16]
  mov rsi, [rbp-696]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1012:
  jmp .L1010
  .L1009:
  cmp rbx, 15
  jne .L1013
  .L1009x:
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
  .L1013:
  cmp rbx, 14
  jne .L1015
  .L1013x:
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
  .L1015:
  cmp rbx, 12
  jne .L1017
  .L1015x:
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
  .L1017:
  cmp rbx, 11
  jne .L1019
  .L1017x:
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
  .L1019:
  cmp rbx, 10
  jne .L1021
  .L1019x:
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
  .L1021:
  cmp rbx, 9
  jne .L1023
  .L1021x:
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
  .L1023:
  cmp rbx, 8
  jne .L1025
  .L1023x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-776]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1027
  mov rax, 1
  jmp .L1028
  .L1027:
  mov rdi, [rbp-16]
  mov rsi, [rbp-784]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1028:
  jmp .L1026
  .L1025:
  cmp rbx, 7
  jne .L1029
  .L1025x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-792]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1031
  mov rax, 1
  jmp .L1032
  .L1031:
  mov rdi, [rbp-16]
  mov rsi, [rbp-800]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1032:
  jmp .L1030
  .L1029:
  cmp rbx, 6
  jne .L1033
  .L1029x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-808]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1035
  mov rax, 1
  jmp .L1036
  .L1035:
  mov rdi, [rbp-16]
  mov rsi, [rbp-816]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1036:
  jmp .L1034
  .L1033:
  cmp rbx, 5
  jne .L1037
  .L1033x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-824]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1039
  mov rax, 1
  jmp .L1040x
  .L1039:
  mov rdi, [rbp-16]
  mov rsi, [rbp-832]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1040:
  test rax, rax
  je .L1041
  .L1040x:
  mov rax, 1
  jmp .L1042
  .L1041:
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
  .L1042:
  jmp .L1038
  .L1037:
  cmp rbx, 4
  jne .L1043
  .L1037x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-856], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-856]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1045
  mov rax, 1
  jmp .L1046x
  .L1045:
  mov rdi, [rbp-16]
  mov rsi, [rbp-864]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1046:
  test rax, rax
  je .L1047
  .L1046x:
  mov rax, 1
  jmp .L1048
  .L1047:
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
  .L1048:
  jmp .L1044
  .L1043:
  cmp rbx, 3
  jne .L1049
  .L1043x:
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
  .L1049:
  cmp rbx, 2
  jne .L1051
  .L1049x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-904]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1053
  mov rax, 1
  jmp .L1054
  .L1053:
  mov rdi, [rbp-16]
  mov rsi, [rbp-912]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1054:
  jmp .L1052
  .L1051:
  cmp rbx, 1
  jne .L1055
  .L1051x:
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
  .L1055:
  test rbx, rbx
  jne .L1057
  .L1055x:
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
  .L1057:
  mov rax, 0
  .L1058:
  .L1056:
  .L1052:
  .L1050:
  .L1044:
  .L1038:
  .L1034:
  .L1030:
  .L1026:
  .L1024:
  .L1022:
  .L1020:
  .L1018:
  .L1016:
  .L1014:
  .L1010:
  .L1008:
  .L1006:
  .L1004:
  .L1002:
  .L998:
  .L994:
  .L990:
  .L986:
  .L982:
  .L980:
  .L978:
  .L972:
  .L966:
  .L962:
  .L956:
  .L950:
  .L948:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg:
  mov rax, 6916
  mov [rip + rt_alloc_owner], rax
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 816
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1059:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 57
  jne .L1060
  mov rax, 1
  jmp .L1061
  .L1060:
  cmp rbx, 29
  jne .L1062
  .L1060x:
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
  .L1062:
  cmp rbx, 31
  jne .L1064
  .L1062x:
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
  je .L1066
  mov rax, 1
  jmp .L1067
  .L1066:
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
  .L1067:
  jmp .L1065
  .L1064:
  cmp rbx, 30
  jne .L1068
  .L1064x:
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
  je .L1070
  mov rax, 1
  jmp .L1071
  .L1070:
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
  .L1071:
  jmp .L1069
  .L1068:
  cmp rbx, 32
  jne .L1072
  .L1068x:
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
  je .L1074
  mov rax, 1
  jmp .L1075
  .L1074:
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
  .L1075:
  jmp .L1073
  .L1072:
  cmp rbx, 40
  jne .L1076
  .L1072x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1077
  .L1076:
  cmp rbx, 39
  jne .L1078
  .L1076x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1079
  .L1078:
  cmp rbx, 34
  jne .L1080
  .L1078x:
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
  je .L1082
  mov rax, 1
  jmp .L1083x
  .L1082:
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
  .L1083:
  test rax, rax
  je .L1084
  .L1083x:
  mov rax, 1
  jmp .L1085
  .L1084:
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
  .L1085:
  jmp .L1081
  .L1080:
  cmp rbx, 33
  jne .L1086
  .L1080x:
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
  je .L1088
  mov rax, 1
  jmp .L1089x
  .L1088:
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
  .L1089:
  test rax, rax
  je .L1090
  .L1089x:
  mov rax, 1
  jmp .L1091
  .L1090:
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
  .L1091:
  jmp .L1087
  .L1086:
  cmp rbx, 6
  jne .L1092
  .L1086x:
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
  .L1092:
  cmp rbx, 5
  jne .L1094
  .L1092x:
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
  .L1094:
  cmp rbx, 4
  jne .L1096
  .L1094x:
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
  .L1096:
  cmp rbx, 8
  jne .L1098
  .L1096x:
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
  .L1098:
  cmp rbx, 7
  jne .L1100
  .L1098x:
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
  .L1100:
  cmp rbx, 54
  jne .L1102
  .L1100x:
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
  .L1102:
  cmp rbx, 44
  jne .L1104
  .L1102x:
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
  .L1104:
  cmp rbx, 59
  jne .L1106
  .L1104x:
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
  .L1106:
  cmp rbx, 28
  jne .L1108
  .L1106x:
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
  .L1108:
  cmp rbx, 25
  jne .L1110
  .L1108x:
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
  .L1110:
  cmp rbx, 27
  jne .L1112
  .L1110x:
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
  .L1112:
  cmp rbx, 23
  jne .L1114
  .L1112x:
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
  .L1114:
  cmp rbx, 22
  jne .L1116
  .L1114x:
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
  .L1116:
  cmp rbx, 13
  jne .L1118
  .L1116x:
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
  .L1118:
  cmp rbx, 18
  jne .L1120
  .L1118x:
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
  .L1120:
  cmp rbx, 17
  jne .L1122
  .L1120x:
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
  .L1122:
  cmp rbx, 53
  jne .L1124
  .L1122x:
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
  .L1124:
  cmp rbx, 21
  jne .L1126
  .L1124x:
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
  .L1126:
  cmp rbx, 20
  jne .L1128
  .L1126x:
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
  .L1128:
  cmp rbx, 19
  jne .L1130
  .L1128x:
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
  .L1130:
  cmp rbx, 1
  jne .L1132
  .L1130x:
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
  .L1132:
  test rbx, rbx
  jne .L1134
  .L1132x:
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
  jne .L1136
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
  .L1136:
  mov rax, 0
  .L1137:
  jmp .L1135
  .L1134:
  mov rax, 0
  .L1135:
  .L1133:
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
  .L1087:
  .L1081:
  .L1079:
  .L1077:
  .L1073:
  .L1069:
  .L1065:
  .L1063:
  .L1061:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter:
  mov rax, 6917
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1138:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1139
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
  je .L1141
  mov rax, 0
  jmp .L1142
  .L1141:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1143
  mov rax, 1
  jmp .L1144
  .L1143:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled
  test rax, rax
  je .L1145
  mov rax, 1
  jmp .L1146
  .L1145:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1138
  .L1146:
  .L1144:
  .L1142:
  jmp .L1140
  .L1139:
  cmp qword ptr [rbp-40], 0
  jne .L1147
  .L1139x:
  mov rax, 1
  jmp .L1148
  .L1147:
  call rt_trap_impossible
  .L1148:
  .L1140:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp:
  mov rax, 6918
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-16], rdi
  .L1149:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1150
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
  jne .L1152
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
  jne .L1154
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
  jne .L1156
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch
  test rax, rax
  je .L1158
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Core_x46_not
  jmp .L1159
  .L1158:
  mov rax, 0
  .L1159:
  test rax, rax
  je .L1160
  .L1159x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1162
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
  je .L1164
  mov rdi, [rbp-104]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Core_x46_not
  jmp .L1165
  .L1164:
  mov rax, 0
  .L1165:
  test rax, rax
  je .L1166
  .L1165x:
  mov rdi, [rbp-128]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Core_x46_not
  jmp .L1167
  .L1166:
  mov rax, 0
  .L1167:
  test rax, rax
  je .L1168
  .L1167x:
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Core_x46_not
  jmp .L1169
  .L1168:
  mov rax, 0
  .L1169:
  test rax, rax
  je .L1170
  .L1169x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter
  jmp .L1171
  .L1170:
  mov rax, 0
  .L1171:
  test rax, rax
  je .L1172
  .L1171x:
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
  je .L1174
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
  jmp .L1175
  .L1174:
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
  .L1175:
  jmp .L1173
  .L1172:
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
  .L1173:
  jmp .L1163
  .L1162:
  cmp qword ptr [rbp-152], 0
  jne .L1176
  .L1162x:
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
  jmp .L1177
  .L1176:
  call rt_trap_impossible
  .L1177:
  .L1163:
  jmp .L1161
  .L1160:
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
  .L1161:
  jmp .L1157
  .L1156:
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
  .L1157:
  jmp .L1155
  .L1154:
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
  .L1155:
  jmp .L1153
  .L1152:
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
  .L1153:
  jmp .L1151
  .L1150:
  cmp qword ptr [rbp-32], 0
  jne .L1178
  .L1150x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1179
  .L1178:
  call rt_trap_impossible
  .L1179:
  .L1151:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter:
  mov rax, 6919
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
  .L1180:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1181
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
  jne .L1183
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
  jne .L1185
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
  je .L1187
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
  jmp .L1188
  .L1187:
  mov rax, 0
  .L1188:
  test rax, rax
  je .L1189
  .L1188x:
  mov rax, 1
  jmp .L1190
  .L1189:
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor
  .L1190:
  jmp .L1186
  .L1185:
  cmp qword ptr [rbp-96], 0
  jne .L1191
  .L1185x:
  mov rax, 0
  jmp .L1192
  .L1191:
  call rt_trap_impossible
  .L1192:
  .L1186:
  jmp .L1184
  .L1183:
  cmp qword ptr [rbp-64], 56
  jne .L1193
  .L1183x:
  mov rax, 0
  jmp .L1194
  .L1193:
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 23
  jne .L1195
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
  lea rax, [rip + .Llit_21]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1197
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L1199
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1201
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L1203
  mov rax, 1
  jmp .L1204
  .L1203:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1205
  mov rax, 0
  jmp .L1206
  .L1205:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1207
  mov rax, 1
  jmp .L1208
  .L1207:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1209
  mov rax, 0
  jmp .L1210
  .L1209:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1180
  .L1210:
  .L1208:
  .L1206:
  .L1204:
  jmp .L1202
  .L1201:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1211
  mov rax, 0
  jmp .L1212
  .L1211:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1213
  mov rax, 1
  jmp .L1214
  .L1213:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1215
  mov rax, 0
  jmp .L1216
  .L1215:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1180
  .L1216:
  .L1214:
  .L1212:
  .L1202:
  jmp .L1200
  .L1199:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1217
  mov rax, 0
  jmp .L1218
  .L1217:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1219
  mov rax, 1
  jmp .L1220
  .L1219:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1221
  mov rax, 0
  jmp .L1222
  .L1221:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1180
  .L1222:
  .L1220:
  .L1218:
  .L1200:
  jmp .L1198
  .L1197:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1223
  mov rax, 0
  jmp .L1224
  .L1223:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1225
  mov rax, 1
  jmp .L1226
  .L1225:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1227
  mov rax, 0
  jmp .L1228
  .L1227:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1180
  .L1228:
  .L1226:
  .L1224:
  .L1198:
  jmp .L1196
  .L1195:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1229
  mov rax, 0
  jmp .L1230
  .L1229:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1231
  mov rax, 1
  jmp .L1232
  .L1231:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1233
  mov rax, 0
  jmp .L1234
  .L1233:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1180
  .L1234:
  .L1232:
  .L1230:
  .L1196:
  .L1194:
  .L1184:
  jmp .L1182
  .L1181:
  cmp qword ptr [rbp-32], 0
  jne .L1235
  .L1181x:
  mov rax, 1
  jmp .L1236
  .L1235:
  call rt_trap_impossible
  .L1236:
  .L1182:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce:
  mov rax, 6920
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
  .L1237:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1238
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
  jne .L1240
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
  jne .L1242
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
  jne .L1244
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
  jne .L1246
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  test rax, rax
  jne .L1248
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
  jmp .L1249
  .L1248:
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
  .L1249:
  jmp .L1247
  .L1246:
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
  .L1247:
  jmp .L1245
  .L1244:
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
  .L1245:
  jmp .L1243
  .L1242:
  cmp qword ptr [rbp-96], 0
  jne .L1250
  .L1242x:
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
  jne .L1252
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L1254
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L1256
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
  jne .L1258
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
  jne .L1260
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L1262
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
  test rax, rax
  je .L1264
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  jmp .L1265
  .L1264:
  mov rax, 0
  .L1265:
  test rax, rax
  je .L1266
  .L1265x:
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
  jmp .L1267
  .L1266:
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
  .L1267:
  jmp .L1263
  .L1262:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1268
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1268:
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
  .L1269:
  .L1263:
  jmp .L1261
  .L1260:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1270
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1270:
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
  .L1271:
  .L1261:
  jmp .L1259
  .L1258:
  cmp qword ptr [rbp-376], 24
  jne .L1272
  .L1258x:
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
  jne .L1274
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 0
  jne .L1276
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 1
  jne .L1278
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
  test rax, rax
  je .L1280
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  jmp .L1281
  .L1280:
  mov rax, 0
  .L1281:
  test rax, rax
  je .L1282
  .L1281x:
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
  jmp .L1283
  .L1282:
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
  .L1283:
  jmp .L1279
  .L1278:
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
  jmp .L1237
  .L1284:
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
  .L1285:
  .L1279:
  jmp .L1277
  .L1276:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1286
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1286:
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
  .L1287:
  .L1277:
  jmp .L1275
  .L1274:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1288
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1288:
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
  .L1289:
  .L1275:
  jmp .L1273
  .L1272:
  cmp qword ptr [rbp-376], 23
  jne .L1290
  .L1272x:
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
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1292
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 1
  jne .L1294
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
  je .L1296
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
  jmp .L1297
  .L1296:
  mov rdi, [rbp-864]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  cmp qword ptr [rbp-912], 1
  jne .L1298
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
  jne .L1300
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
  jne .L1302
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
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rsi, rax
  mov qword ptr [rbp-1008], 0
  call rt_str_eq
  test rax, rax
  je .L1304
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  cmp qword ptr [rbp-1024], 1
  jne .L1306
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1308
  mov rdi, [rbp-1032]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1309
  .L1308:
  mov rax, 0
  .L1309:
  test rax, rax
  je .L1310
  .L1309x:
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
  jmp .L1311
  .L1310:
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
  .L1311:
  jmp .L1307
  .L1306:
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
  .L1307:
  jmp .L1305
  .L1304:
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
  .L1305:
  jmp .L1303
  .L1302:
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
  .L1303:
  jmp .L1301
  .L1300:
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
  .L1301:
  jmp .L1299
  .L1298:
  cmp qword ptr [rbp-912], 0
  jne .L1312
  .L1298x:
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
  jmp .L1313
  .L1312:
  call rt_trap_impossible
  .L1313:
  .L1299:
  .L1297:
  jmp .L1295
  .L1294:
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
  jmp .L1237
  .L1314:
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
  .L1315:
  .L1295:
  jmp .L1293
  .L1292:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1316
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1316:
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
  .L1317:
  .L1293:
  jmp .L1291
  .L1290:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1318
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1318:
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
  .L1319:
  .L1291:
  .L1273:
  .L1259:
  jmp .L1257
  .L1256:
  cmp qword ptr [rbp-352], 2
  jne .L1320
  .L1256x:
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
  jne .L1322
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
  jne .L1324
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
  jne .L1326
  mov rdx, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1624], rax
  cmp qword ptr [rbp-1624], 0
  jne .L1328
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
  je .L1330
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
  jmp .L1331
  .L1330:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  test rax, rax
  je .L1332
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
  jmp .L1333
  .L1332:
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
  .L1333:
  .L1331:
  jmp .L1329
  .L1328:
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
  .L1329:
  jmp .L1327
  .L1326:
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
  .L1327:
  jmp .L1325
  .L1324:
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
  .L1325:
  jmp .L1323
  .L1322:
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
  .L1323:
  jmp .L1321
  .L1320:
  cmp qword ptr [rbp-352], 1
  jne .L1334
  .L1320x:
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
  jne .L1336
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
  jne .L1338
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
  jne .L1340
  mov rdx, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1976], rax
  cmp qword ptr [rbp-1976], 0
  jne .L1342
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
  je .L1344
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
  jmp .L1345
  .L1344:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  test rax, rax
  je .L1346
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
  jmp .L1347
  .L1346:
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
  .L1347:
  .L1345:
  jmp .L1343
  .L1342:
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
  .L1343:
  jmp .L1341
  .L1340:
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
  .L1341:
  jmp .L1339
  .L1338:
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
  .L1339:
  jmp .L1337
  .L1336:
  cmp qword ptr [rbp-1896], 23
  jne .L1348
  .L1336x:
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
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call rt_str_eq
  test rax, rax
  je .L1350
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2248], rax
  cmp qword ptr [rbp-2248], 0
  jne .L1352
  mov rdx, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rdi, rax
  mov qword ptr [rbp-2256], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1354
  mov rdi, [rbp-2208]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-2264], rax
  mov rdi, rax
  mov qword ptr [rbp-2264], 0
  call vuna_Core_x46_not
  jmp .L1355
  .L1354:
  mov rax, 0
  .L1355:
  test rax, rax
  je .L1356
  .L1355x:
  xor rax, rax
  mov r11, [rbp-1880]
  mov r10, 4294967295
  cmp r11, r10
  sete al
  jmp .L1357
  .L1356:
  mov rax, 0
  .L1357:
  test rax, rax
  je .L1358
  .L1357x:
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
  jmp .L1359
  .L1358:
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
  .L1359:
  jmp .L1353
  .L1352:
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
  .L1353:
  jmp .L1351
  .L1350:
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
  .L1351:
  jmp .L1349
  .L1348:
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
  .L1349:
  .L1337:
  jmp .L1335
  .L1334:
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
  .L1335:
  .L1321:
  .L1257:
  jmp .L1255
  .L1254:
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2440], rax
  cmp qword ptr [rbp-2440], 0
  jne .L1360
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
  jne .L1362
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
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-2496]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1364
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2520], rax
  cmp qword ptr [rbp-2520], 1
  jne .L1366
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
  je .L1368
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
  jmp .L1369
  .L1368:
  mov rdi, [rbp-2528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2576], rax
  cmp qword ptr [rbp-2576], 1
  jne .L1370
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
  jne .L1372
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
  jne .L1374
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
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-2672], rax
  mov rdi, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rsi, rax
  mov qword ptr [rbp-2672], 0
  call rt_str_eq
  test rax, rax
  je .L1376
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2688], rax
  cmp qword ptr [rbp-2688], 1
  jne .L1378
  mov rdx, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdi, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1380
  mov rdi, [rbp-2696]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1381
  .L1380:
  mov rax, 0
  .L1381:
  test rax, rax
  je .L1382
  .L1381x:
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
  jmp .L1383
  .L1382:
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
  .L1383:
  jmp .L1379
  .L1378:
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
  .L1379:
  jmp .L1377
  .L1376:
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
  .L1377:
  jmp .L1375
  .L1374:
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
  .L1375:
  jmp .L1373
  .L1372:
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
  .L1373:
  jmp .L1371
  .L1370:
  cmp qword ptr [rbp-2576], 0
  jne .L1384
  .L1370x:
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
  jmp .L1385
  .L1384:
  call rt_trap_impossible
  .L1385:
  .L1371:
  .L1369:
  jmp .L1367
  .L1366:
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
  jmp .L1237
  .L1386:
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
  .L1387:
  .L1367:
  jmp .L1365
  .L1364:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1388
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1388:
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
  .L1389:
  .L1365:
  jmp .L1363
  .L1362:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1390
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1237
  .L1390:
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
  .L1391:
  .L1363:
  jmp .L1361
  .L1360:
  cmp qword ptr [rbp-2440], 1
  jne .L1392
  .L1360x:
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
  jne .L1394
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
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-3240], rax
  mov rdi, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rsi, rax
  mov qword ptr [rbp-3240], 0
  call rt_str_eq
  test rax, rax
  je .L1396
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3256], rax
  cmp qword ptr [rbp-3256], 0
  jne .L1398
  mov rdx, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3264], rax
  mov rdi, rax
  mov qword ptr [rbp-3264], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1400
  mov rdi, [rbp-3216]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-3272], rax
  mov rdi, rax
  mov qword ptr [rbp-3272], 0
  call vuna_Core_x46_not
  jmp .L1401
  .L1400:
  mov rax, 0
  .L1401:
  test rax, rax
  je .L1402
  .L1401x:
  xor rax, rax
  mov r11, [rbp-3184]
  mov r10, 4294967295
  cmp r11, r10
  sete al
  jmp .L1403
  .L1402:
  mov rax, 0
  .L1403:
  test rax, rax
  je .L1404
  .L1403x:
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
  jmp .L1405
  .L1404:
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
  .L1405:
  jmp .L1399
  .L1398:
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
  .L1399:
  jmp .L1397
  .L1396:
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
  .L1397:
  jmp .L1395
  .L1394:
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
  .L1395:
  jmp .L1393
  .L1392:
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
  .L1393:
  .L1361:
  .L1255:
  jmp .L1253
  .L1252:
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
  .L1253:
  jmp .L1251
  .L1250:
  cmp qword ptr [rbp-96], 23
  jne .L1406
  .L1250x:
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
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-3496], rax
  mov rdi, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rsi, rax
  mov qword ptr [rbp-3496], 0
  call rt_str_eq
  test rax, rax
  je .L1408
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3512], rax
  cmp qword ptr [rbp-3512], 1
  jne .L1410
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
  jne .L1412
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
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-3576], rax
  mov rdi, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov rsi, rax
  mov qword ptr [rbp-3576], 0
  call rt_str_eq
  test rax, rax
  je .L1414
  mov rax, [rbp-3560]
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3592], rax
  cmp qword ptr [rbp-3592], 1
  jne .L1416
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
  jne .L1418
  mov rdx, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3624], rax
  mov rdi, [rbp-3472]
  mov rsi, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1420
  mov rdi, [rbp-3600]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1421
  .L1420:
  mov rax, 0
  .L1421:
  test rax, rax
  je .L1422
  .L1421x:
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
  jmp .L1423
  .L1422:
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
  .L1423:
  jmp .L1419
  .L1418:
  cmp qword ptr [rbp-3616], 0
  jne .L1424
  .L1418x:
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
  jmp .L1425
  .L1424:
  call rt_trap_impossible
  .L1425:
  .L1419:
  jmp .L1417
  .L1416:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3752], rax
  cmp qword ptr [rbp-3752], 1
  jne .L1426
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
  jmp .L1427
  .L1426:
  cmp qword ptr [rbp-3752], 0
  jne .L1428
  .L1426x:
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
  jmp .L1429
  .L1428:
  call rt_trap_impossible
  .L1429:
  .L1427:
  .L1417:
  jmp .L1415
  .L1414:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3864], rax
  cmp qword ptr [rbp-3864], 1
  jne .L1430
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
  jmp .L1431
  .L1430:
  cmp qword ptr [rbp-3864], 0
  jne .L1432
  .L1430x:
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
  jmp .L1433
  .L1432:
  call rt_trap_impossible
  .L1433:
  .L1431:
  .L1415:
  jmp .L1413
  .L1412:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3976], rax
  cmp qword ptr [rbp-3976], 1
  jne .L1434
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
  jmp .L1435
  .L1434:
  cmp qword ptr [rbp-3976], 0
  jne .L1436
  .L1434x:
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
  jmp .L1437
  .L1436:
  call rt_trap_impossible
  .L1437:
  .L1435:
  .L1413:
  jmp .L1411
  .L1410:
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
  .L1411:
  jmp .L1409
  .L1408:
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-4104], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-4104]
  mov qword ptr [rbp-4104], 0
  mov rsi, rax
  mov qword ptr [rbp-4112], 0
  call rt_str_eq
  test rax, rax
  je .L1438
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-4120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4128], rax
  cmp qword ptr [rbp-4128], 1
  jne .L1440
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
  jne .L1442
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
  jmp .L1443
  .L1442:
  cmp qword ptr [rbp-4152], 0
  jne .L1444
  .L1442x:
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
  jmp .L1445
  .L1444:
  call rt_trap_impossible
  .L1445:
  .L1443:
  jmp .L1441
  .L1440:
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
  .L1441:
  jmp .L1439
  .L1438:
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
  .L1439:
  .L1409:
  jmp .L1407
  .L1406:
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
  .L1407:
  .L1251:
  .L1243:
  jmp .L1241
  .L1240:
  cmp qword ptr [rbp-64], 0
  jne .L1446
  .L1240x:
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
  jmp .L1447
  .L1446:
  call rt_trap_impossible
  .L1447:
  .L1241:
  jmp .L1239
  .L1238:
  cmp qword ptr [rbp-32], 0
  jne .L1448
  .L1238x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1449
  .L1448:
  call rt_trap_impossible
  .L1449:
  .L1239:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix:
  mov rax, 6921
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
  .L1450:
  test rbx, rbx
  jg .L1451
  .L1450x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1452
  .L1451:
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
  je .L1453
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1454
  .L1453:
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-24], rax
  jmp .L1450
  .L1454:
  .L1452:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanup
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanup:
  mov rax, 6922
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1455:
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
  je .L1456
  mov rax, [rbp-64]
  jmp .L1457
  .L1456:
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachable
  .L1457:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead:
  mov rax, 6923
  mov [rip + rt_alloc_owner], rax
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1458:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1459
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
  je .L1461
  mov rax, 0
  jmp .L1462
  .L1461:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1463
  mov rax, 1
  jmp .L1464
  .L1463:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1465
  mov rax, 1
  jmp .L1466
  .L1465:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1458
  .L1466:
  .L1464:
  .L1462:
  jmp .L1460
  .L1459:
  cmp qword ptr [rbp-40], 0
  jne .L1467
  .L1459x:
  mov rax, 1
  jmp .L1468
  .L1467:
  call rt_trap_impossible
  .L1468:
  .L1460:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole:
  mov rax, 6924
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
  .L1469:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1470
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
  jne .L1472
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
  jmp .L1473
  .L1472:
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1474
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
  jne .L1476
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
  jne .L1478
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
  jne .L1480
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
  je .L1482
  mov rax, 1
  jmp .L1483x
  .L1482:
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Core_x46_not
  .L1483:
  test rax, rax
  je .L1484
  .L1483x:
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
  jmp .L1485
  .L1484:
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 24
  jne .L1486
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
  jne .L1488
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1490
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1491
  .L1490:
  mov rax, 0
  .L1491:
  test rax, rax
  je .L1492
  .L1491x:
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
  jmp .L1493
  .L1492:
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
  .L1493:
  jmp .L1489
  .L1488:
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
  .L1489:
  jmp .L1487
  .L1486:
  cmp qword ptr [rbp-256], 22
  jne .L1494
  .L1486x:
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
  jne .L1496
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1498
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1499
  .L1498:
  mov rax, 0
  .L1499:
  test rax, rax
  je .L1500
  .L1499x:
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
  jmp .L1501
  .L1500:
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
  .L1501:
  jmp .L1497
  .L1496:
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
  .L1497:
  jmp .L1495
  .L1494:
  cmp qword ptr [rbp-256], 23
  jne .L1502
  .L1494x:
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
  jne .L1504
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1506
  mov rdi, [rbp-576]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Core_x46_not
  jmp .L1507
  .L1506:
  mov rax, 0
  .L1507:
  test rax, rax
  je .L1508
  .L1507x:
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1509
  .L1508:
  mov rax, 0
  .L1509:
  test rax, rax
  je .L1510
  .L1509x:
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
  jmp .L1511
  .L1510:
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
  .L1511:
  jmp .L1505
  .L1504:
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
  .L1505:
  jmp .L1503
  .L1502:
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
  .L1503:
  .L1495:
  .L1487:
  .L1485:
  jmp .L1481
  .L1480:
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
  .L1481:
  jmp .L1479
  .L1478:
  cmp qword ptr [rbp-168], 2
  jne .L1512
  .L1478x:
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
  jne .L1514
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-832], rax
  cmp qword ptr [rbp-832], 0
  jne .L1516
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 0
  jne .L1518
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 0
  jne .L1520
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
  jne .L1522
  mov rdx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  cmp qword ptr [rbp-928], 0
  jne .L1524
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 2
  jne .L1526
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
  jne .L1528
  mov rax, [rbp-800]
  cmp rax, [rbp-960]
  jne .L1530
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
  jmp .L1469
  .L1530:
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
  .L1531:
  jmp .L1529
  .L1528:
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
  .L1529:
  jmp .L1527
  .L1526:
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
  .L1527:
  jmp .L1525
  .L1524:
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
  .L1525:
  jmp .L1523
  .L1522:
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
  .L1523:
  jmp .L1521
  .L1520:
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
  .L1521:
  jmp .L1519
  .L1518:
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
  .L1519:
  jmp .L1517
  .L1516:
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
  .L1517:
  jmp .L1515
  .L1514:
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
  .L1515:
  jmp .L1513
  .L1512:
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
  .L1513:
  .L1479:
  jmp .L1477
  .L1476:
  cmp qword ptr [rbp-136], 36
  jne .L1532
  .L1476x:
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
  jne .L1534
  mov rdx, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1536
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1469
  .L1536:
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
  .L1537:
  jmp .L1535
  .L1534:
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
  .L1535:
  jmp .L1533
  .L1532:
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
  .L1533:
  .L1477:
  jmp .L1475
  .L1474:
  cmp qword ptr [rbp-104], 0
  jne .L1538
  .L1474x:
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
  jmp .L1539
  .L1538:
  call rt_trap_impossible
  .L1539:
  .L1475:
  .L1473:
  jmp .L1471
  .L1470:
  cmp qword ptr [rbp-32], 0
  jne .L1540
  .L1470x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1541
  .L1540:
  call rt_trap_impossible
  .L1541:
  .L1471:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
