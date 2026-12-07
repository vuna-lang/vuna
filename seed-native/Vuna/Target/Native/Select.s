.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 15
  .ascii "obs_sample_stop"
.Llit_1:
  .quad 16
  .ascii "obs_sample_start"
.Llit_2:
  .quad 12
  .ascii "obs_span_end"
.Llit_3:
  .quad 14
  .ascii "obs_span_begin"
.Llit_4:
  .quad 8
  .ascii "obs_mark"
.Llit_5:
  .quad 11
  .ascii "obs_counter"
.Llit_6:
  .quad 9
  .ascii "obs_level"
.Llit_7:
  .quad 8
  .ascii "log_emit"
.Llit_8:
  .quad 6
  .ascii "log_on"
.Llit_9:
  .quad 5
  .ascii "setge"
.Llit_10:
  .quad 6
  .ascii "ge_int"
.Llit_11:
  .quad 4
  .ascii "setg"
.Llit_12:
  .quad 6
  .ascii "gt_int"
.Llit_13:
  .quad 5
  .ascii "setle"
.Llit_14:
  .quad 6
  .ascii "le_int"
.Llit_15:
  .quad 4
  .ascii "setl"
.Llit_16:
  .quad 6
  .ascii "lt_int"
.Llit_17:
  .quad 5
  .ascii "setne"
.Llit_18:
  .quad 7
  .ascii "neq_int"
.Llit_19:
  .quad 4
  .ascii "sete"
.Llit_20:
  .quad 6
  .ascii "eq_int"
.Llit_21:
  .quad 12
  .ascii "nat_from_int"
.Llit_22:
  .quad 10
  .ascii "nat_to_int"
.Llit_23:
  .quad 7
  .ascii "nat_mul"
.Llit_24:
  .quad 7
  .ascii "nat_sub"
.Llit_25:
  .quad 7
  .ascii "nat_add"
.Llit_26:
  .quad 7
  .ascii "bit_not"
.Llit_27:
  .quad 3
  .ascii "xor"
.Llit_28:
  .quad 7
  .ascii "bit_xor"
.Llit_29:
  .quad 2
  .ascii "or"
.Llit_30:
  .quad 6
  .ascii "bit_or"
.Llit_31:
  .quad 3
  .ascii "and"
.Llit_32:
  .quad 7
  .ascii "bit_and"
.Llit_33:
  .quad 4
  .ascii "imul"
.Llit_34:
  .quad 3
  .ascii "mul"
.Llit_35:
  .quad 3
  .ascii "sub"
.Llit_36:
  .quad 3
  .ascii "add"
.Llit_37:
  .quad 5
  .ascii "cmovl"
.Llit_38:
  .quad 6
  .ascii "cmovno"
.Llit_39:
  .quad 6
  .ascii "cmovle"
.Llit_40:
  .quad 5
  .ascii "cmovg"
.Llit_41:
  .quad 3
  .ascii "shl"
.Llit_42:
  .quad 3
  .ascii "sar"
.Llit_43:
  .quad 9
  .ascii "bi_eq_int"
.Llit_44:
  .quad 3
  .ascii "jne"
.Llit_45:
  .quad 10
  .ascii "bi_neq_int"
.Llit_46:
  .quad 2
  .ascii "je"
.Llit_47:
  .quad 9
  .ascii "bi_lt_int"
.Llit_48:
  .quad 3
  .ascii "jge"
.Llit_49:
  .quad 9
  .ascii "bi_le_int"
.Llit_50:
  .quad 2
  .ascii "jg"
.Llit_51:
  .quad 9
  .ascii "bi_gt_int"
.Llit_52:
  .quad 3
  .ascii "jle"
.Llit_53:
  .quad 9
  .ascii "bi_ge_int"
.Llit_54:
  .quad 2
  .ascii "jl"
.Llit_55:
  .quad 10
  .ascii "bi_eq_bool"
.Llit_56:
  .quad 11
  .ascii "bi_neq_bool"
.Llit_57:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_58:
  .quad 10
  .ascii "bi_le_bool"
.Llit_59:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_60:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_61:
  .quad 5
  .ascii "setnp"
.Llit_62:
  .quad 4
  .ascii "setp"
.Llit_63:
  .quad 11
  .ascii "bi_eq_float"
.Llit_64:
  .quad 12
  .ascii "bi_neq_float"
.Llit_65:
  .quad 11
  .ascii "bi_lt_float"
.Llit_66:
  .quad 4
  .ascii "setb"
.Llit_67:
  .quad 11
  .ascii "bi_le_float"
.Llit_68:
  .quad 5
  .ascii "setbe"
.Llit_69:
  .quad 11
  .ascii "bi_gt_float"
.Llit_70:
  .quad 4
  .ascii "seta"
.Llit_71:
  .quad 11
  .ascii "bi_ge_float"
.Llit_72:
  .quad 5
  .ascii "setae"
.Llit_73:
  .quad 2
  .ascii "jz"
.Llit_74:
  .quad 3
  .ascii "jnz"
.Llit_75:
  .quad 2
  .ascii "js"
.Llit_76:
  .quad 3
  .ascii "jns"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarPlanOf:
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 2016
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
  cmp rbx, 196
  jne .L37
  lea rax, [rip + rt_zero_ctor]
  jmp .L38
  .L37:
  cmp rbx, 195
  jne .L39
  .L37x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L40
  .L39:
  cmp rbx, 194
  jne .L41
  .L39x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L42
  .L41:
  cmp rbx, 193
  jne .L43
  .L41x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L44
  .L43:
  cmp rbx, 192
  jne .L45
  .L43x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L46
  .L45:
  cmp rbx, 191
  jne .L47
  .L45x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L48
  .L47:
  cmp rbx, 190
  jne .L49
  .L47x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L50
  .L49:
  cmp rbx, 189
  jne .L51
  .L49x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L52
  .L51:
  cmp rbx, 188
  jne .L53
  .L51x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L54
  .L53:
  cmp rbx, 187
  jne .L55
  .L53x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L56
  .L55:
  cmp rbx, 186
  jne .L57
  .L55x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L58
  .L57:
  cmp rbx, 185
  jne .L59
  .L57x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L60
  .L59:
  cmp rbx, 184
  jne .L61
  .L59x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L62
  .L61:
  cmp rbx, 183
  jne .L63
  .L61x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L64
  .L63:
  cmp rbx, 182
  jne .L65
  .L63x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L66
  .L65:
  cmp rbx, 181
  jne .L67
  .L65x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L68
  .L67:
  cmp rbx, 180
  jne .L69
  .L67x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L70
  .L69:
  cmp rbx, 179
  jne .L71
  .L69x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L72
  .L71:
  cmp rbx, 178
  jne .L73
  .L71x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L74
  .L73:
  cmp rbx, 177
  jne .L75
  .L73x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L76
  .L75:
  cmp rbx, 176
  jne .L77
  .L75x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L78
  .L77:
  cmp rbx, 175
  jne .L79
  .L77x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L80
  .L79:
  cmp rbx, 174
  jne .L81
  .L79x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L82
  .L81:
  cmp rbx, 173
  jne .L83
  .L81x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L84
  .L83:
  cmp rbx, 172
  jne .L85
  .L83x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L86
  .L85:
  cmp rbx, 171
  jne .L87
  .L85x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L88
  .L87:
  cmp rbx, 170
  jne .L89
  .L87x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L90
  .L89:
  cmp rbx, 169
  jne .L91
  .L89x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L92
  .L91:
  cmp rbx, 168
  jne .L93
  .L91x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L94
  .L93:
  cmp rbx, 167
  jne .L95
  .L93x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L96
  .L95:
  cmp rbx, 166
  jne .L97
  .L95x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L98
  .L97:
  cmp rbx, 165
  jne .L99
  .L97x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L100
  .L99:
  cmp rbx, 164
  jne .L101
  .L99x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L102
  .L101:
  cmp rbx, 163
  jne .L103
  .L101x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L104
  .L103:
  cmp rbx, 162
  jne .L105
  .L103x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L106
  .L105:
  cmp rbx, 161
  jne .L107
  .L105x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L108
  .L107:
  cmp rbx, 160
  jne .L109
  .L107x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L110
  .L109:
  cmp rbx, 159
  jne .L111
  .L109x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L112
  .L111:
  cmp rbx, 158
  jne .L113
  .L111x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L114
  .L113:
  cmp rbx, 157
  jne .L115
  .L113x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L116
  .L115:
  cmp rbx, 156
  jne .L117
  .L115x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L118
  .L117:
  cmp rbx, 155
  jne .L119
  .L117x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L120
  .L119:
  cmp rbx, 154
  jne .L121
  .L119x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L122
  .L121:
  cmp rbx, 153
  jne .L123
  .L121x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L124
  .L123:
  cmp rbx, 152
  jne .L125
  .L123x:
  mov rax, 0
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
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
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L126
  .L125:
  cmp rbx, 151
  jne .L127
  .L125x:
  mov rax, 0
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L128
  .L127:
  cmp rbx, 150
  jne .L129
  .L127x:
  mov rax, 0
  mov qword ptr [rbp-216], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-232], rdx
  lea rax, [rip + .Llit_2]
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L130
  .L129:
  cmp rbx, 149
  jne .L131
  .L129x:
  mov rax, 0
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-296], rdx
  lea rax, [rip + .Llit_3]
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
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L132
  .L131:
  cmp rbx, 148
  jne .L133
  .L131x:
  mov rax, 0
  mov qword ptr [rbp-344], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + .Llit_4]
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
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-392], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L134
  .L133:
  cmp rbx, 147
  jne .L135
  .L133x:
  mov rax, 0
  mov qword ptr [rbp-408], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-408]
  mov rdx, [rbp-416]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-424], rdx
  lea rax, [rip + .Llit_5]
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
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L136
  .L135:
  cmp rbx, 146
  jne .L137
  .L135x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L138
  .L137:
  cmp rbx, 145
  jne .L139
  .L137x:
  mov rax, 0
  mov qword ptr [rbp-472], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-472]
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  lea rax, [rip + .Llit_6]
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
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-520], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-520]
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L140
  .L139:
  cmp rbx, 144
  jne .L141
  .L139x:
  mov rax, 0
  mov qword ptr [rbp-536], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-536]
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  lea rax, [rip + .Llit_7]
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
  mov rdx, [rbp-576]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L142
  .L141:
  cmp rbx, 143
  jne .L143
  .L141x:
  mov rax, 0
  mov qword ptr [rbp-600], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 9
  mov rax, [rbp-600]
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-616], rdx
  lea rax, [rip + .Llit_8]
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
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L144
  .L143:
  cmp rbx, 142
  jne .L145
  .L143x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L146
  .L145:
  cmp rbx, 141
  jne .L147
  .L145x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L148
  .L147:
  cmp rbx, 140
  jne .L149
  .L147x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L150
  .L149:
  cmp rbx, 139
  jne .L151
  .L149x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L152
  .L151:
  cmp rbx, 138
  jne .L153
  .L151x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L154
  .L153:
  cmp rbx, 137
  jne .L155
  .L153x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L156
  .L155:
  cmp rbx, 136
  jne .L157
  .L155x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L158
  .L157:
  cmp rbx, 135
  jne .L159
  .L157x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L160
  .L159:
  cmp rbx, 134
  jne .L161
  .L159x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L162
  .L161:
  cmp rbx, 133
  jne .L163
  .L161x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L164
  .L163:
  cmp rbx, 132
  jne .L165
  .L163x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L166
  .L165:
  cmp rbx, 131
  jne .L167
  .L165x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L168
  .L167:
  cmp rbx, 130
  jne .L169
  .L167x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L170
  .L169:
  cmp rbx, 129
  jne .L171
  .L169x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L172
  .L171:
  cmp rbx, 128
  jne .L173
  .L171x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L174
  .L173:
  cmp rbx, 127
  jne .L175
  .L173x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L176
  .L175:
  cmp rbx, 126
  jne .L177
  .L175x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L178
  .L177:
  cmp rbx, 125
  jne .L179
  .L177x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L180
  .L179:
  cmp rbx, 124
  jne .L181
  .L179x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L182
  .L181:
  cmp rbx, 123
  jne .L183
  .L181x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L184
  .L183:
  cmp rbx, 122
  jne .L185
  .L183x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L186
  .L185:
  cmp rbx, 121
  jne .L187
  .L185x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L188
  .L187:
  cmp rbx, 120
  jne .L189
  .L187x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L190
  .L189:
  cmp rbx, 119
  jne .L191
  .L189x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L192
  .L191:
  cmp rbx, 118
  jne .L193
  .L191x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L194
  .L193:
  cmp rbx, 117
  jne .L195
  .L193x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L196
  .L195:
  cmp rbx, 116
  jne .L197
  .L195x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L198
  .L197:
  cmp rbx, 115
  jne .L199
  .L197x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L200
  .L199:
  cmp rbx, 114
  jne .L201
  .L199x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L202
  .L201:
  cmp rbx, 113
  jne .L203
  .L201x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L204
  .L203:
  cmp rbx, 112
  jne .L205
  .L203x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L206
  .L205:
  cmp rbx, 111
  jne .L207
  .L205x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L208
  .L207:
  cmp rbx, 110
  jne .L209
  .L207x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L210
  .L209:
  cmp rbx, 109
  jne .L211
  .L209x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L212
  .L211:
  cmp rbx, 108
  jne .L213
  .L211x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L214
  .L213:
  cmp rbx, 107
  jne .L215
  .L213x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L216
  .L215:
  cmp rbx, 106
  jne .L217
  .L215x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L218
  .L217:
  cmp rbx, 105
  jne .L219
  .L217x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L220
  .L219:
  cmp rbx, 104
  jne .L221
  .L219x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L222
  .L221:
  cmp rbx, 103
  jne .L223
  .L221x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L224
  .L223:
  cmp rbx, 102
  jne .L225
  .L223x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L226
  .L225:
  cmp rbx, 101
  jne .L227
  .L225x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L228
  .L227:
  cmp rbx, 100
  jne .L229
  .L227x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L230
  .L229:
  cmp rbx, 99
  jne .L231
  .L229x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L232
  .L231:
  cmp rbx, 98
  jne .L233
  .L231x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L234
  .L233:
  cmp rbx, 97
  jne .L235
  .L233x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L236
  .L235:
  cmp rbx, 96
  jne .L237
  .L235x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L238
  .L237:
  cmp rbx, 95
  jne .L239
  .L237x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L240
  .L239:
  cmp rbx, 94
  jne .L241
  .L239x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L242
  .L241:
  cmp rbx, 93
  jne .L243
  .L241x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L244
  .L243:
  cmp rbx, 92
  jne .L245
  .L243x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L246
  .L245:
  cmp rbx, 91
  jne .L247
  .L245x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L248
  .L247:
  cmp rbx, 90
  jne .L249
  .L247x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L250
  .L249:
  cmp rbx, 89
  jne .L251
  .L249x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L252
  .L251:
  cmp rbx, 88
  jne .L253
  .L251x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L254
  .L253:
  cmp rbx, 87
  jne .L255
  .L253x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L256
  .L255:
  cmp rbx, 86
  jne .L257
  .L255x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L258
  .L257:
  cmp rbx, 85
  jne .L259
  .L257x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L260
  .L259:
  cmp rbx, 84
  jne .L261
  .L259x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L262
  .L261:
  cmp rbx, 83
  jne .L263
  .L261x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L264
  .L263:
  cmp rbx, 82
  jne .L265
  .L263x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L266
  .L265:
  cmp rbx, 81
  jne .L267
  .L265x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L268
  .L267:
  cmp rbx, 80
  jne .L269
  .L267x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L270
  .L269:
  cmp rbx, 79
  jne .L271
  .L269x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L272
  .L271:
  cmp rbx, 78
  jne .L273
  .L271x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L274
  .L273:
  cmp rbx, 77
  jne .L275
  .L273x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L276
  .L275:
  cmp rbx, 76
  jne .L277
  .L275x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L278
  .L277:
  cmp rbx, 75
  jne .L279
  .L277x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L280
  .L279:
  cmp rbx, 74
  jne .L281
  .L279x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L282
  .L281:
  cmp rbx, 73
  jne .L283
  .L281x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L284
  .L283:
  cmp rbx, 72
  jne .L285
  .L283x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L286
  .L285:
  cmp rbx, 71
  jne .L287
  .L285x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L288
  .L287:
  cmp rbx, 70
  jne .L289
  .L287x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L290
  .L289:
  cmp rbx, 69
  jne .L291
  .L289x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L292
  .L291:
  cmp rbx, 68
  jne .L293
  .L291x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L294
  .L293:
  cmp rbx, 67
  jne .L295
  .L293x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L296
  .L295:
  cmp rbx, 66
  jne .L297
  .L295x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L298
  .L297:
  cmp rbx, 65
  jne .L299
  .L297x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L300
  .L299:
  cmp rbx, 64
  jne .L301
  .L299x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L302
  .L301:
  cmp rbx, 63
  jne .L303
  .L301x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L304
  .L303:
  cmp rbx, 62
  jne .L305
  .L303x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-664], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-680], rdx
  lea rax, [rip + .Llit_10]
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
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-712], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-712]
  mov rdx, [rbp-720]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L306
  .L305:
  cmp rbx, 61
  jne .L307
  .L305x:
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-728], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-728]
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-744], rdx
  lea rax, [rip + .Llit_12]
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
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-776], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-776]
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L308
  .L307:
  cmp rbx, 60
  jne .L309
  .L307x:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-792], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-792]
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-808], rdx
  lea rax, [rip + .Llit_14]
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
  mov rdx, [rbp-832]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-840], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-840]
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L310
  .L309:
  cmp rbx, 59
  jne .L311
  .L309x:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-856], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-872], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-880], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-896], rax
  mov rax, [rbp-872]
  mov rdx, [rbp-896]
  mov qword ptr [rdx], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-904], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-904]
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L312
  .L311:
  cmp rbx, 58
  jne .L313
  .L311x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L314
  .L313:
  cmp rbx, 57
  jne .L315
  .L313x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L316
  .L315:
  cmp rbx, 56
  jne .L317
  .L315x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L318
  .L317:
  cmp rbx, 55
  jne .L319
  .L317x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L320
  .L319:
  cmp rbx, 54
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_9]
  mov qword ptr [rbp-920], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-936], rdx
  lea rax, [rip + .Llit_10]
  mov qword ptr [rbp-944], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-952], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-960], rax
  mov rax, [rbp-936]
  mov rdx, [rbp-960]
  mov qword ptr [rdx], rax
  mov rax, [rbp-952]
  mov rdx, [rbp-960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-968], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L322
  .L321:
  cmp rbx, 53
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_11]
  mov qword ptr [rbp-984], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1000], rdx
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-1008], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1016], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1024], rax
  mov rax, [rbp-1000]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1032], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1032]
  mov rdx, [rbp-1040]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L324
  .L323:
  cmp rbx, 52
  jne .L325
  .L323x:
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1064], rdx
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-1072], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1080], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1088], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L326
  .L325:
  cmp rbx, 51
  jne .L327
  .L325x:
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-1112], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1128], rdx
  lea rax, [rip + .Llit_16]
  mov qword ptr [rbp-1136], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1144], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1152], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L328
  .L327:
  cmp rbx, 50
  jne .L329
  .L327x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L330
  .L329:
  cmp rbx, 49
  jne .L331
  .L329x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L332
  .L331:
  cmp rbx, 48
  jne .L333
  .L331x:
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-1176], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1176]
  mov rdx, [rbp-1184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1192], rdx
  lea rax, [rip + .Llit_18]
  mov qword ptr [rbp-1200], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1208], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1216], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1208]
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1224], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1224]
  mov rdx, [rbp-1232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L334
  .L333:
  cmp rbx, 47
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_19]
  mov qword ptr [rbp-1240], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-1240]
  mov rdx, [rbp-1248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1256], rdx
  lea rax, [rip + .Llit_20]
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
  mov rdx, [rbp-1280]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1288], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1288]
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L336
  .L335:
  cmp rbx, 46
  jne .L337
  .L335x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L338
  .L337:
  cmp rbx, 45
  jne .L339
  .L337x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L340
  .L339:
  cmp rbx, 44
  jne .L341
  .L339x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L342
  .L341:
  cmp rbx, 43
  jne .L343
  .L341x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L344
  .L343:
  cmp rbx, 42
  jne .L345
  .L343x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L346
  .L345:
  cmp rbx, 41
  jne .L347
  .L345x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L348
  .L347:
  cmp rbx, 40
  jne .L349
  .L347x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L350
  .L349:
  cmp rbx, 39
  jne .L351
  .L349x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L352
  .L351:
  cmp rbx, 38
  jne .L353
  .L351x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L354
  .L353:
  cmp rbx, 37
  jne .L355
  .L353x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L356
  .L355:
  cmp rbx, 36
  jne .L357
  .L355x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L358
  .L357:
  cmp rbx, 35
  jne .L359
  .L357x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L360
  .L359:
  cmp rbx, 34
  jne .L361
  .L359x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L362
  .L361:
  cmp rbx, 33
  jne .L363
  .L361x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L364
  .L363:
  cmp rbx, 32
  jne .L365
  .L363x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L366
  .L365:
  cmp rbx, 31
  jne .L367
  .L365x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L368
  .L367:
  cmp rbx, 30
  jne .L369
  .L367x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L370
  .L369:
  cmp rbx, 29
  jne .L371
  .L369x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L372
  .L371:
  cmp rbx, 28
  jne .L373
  .L371x:
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 7
  mov qword ptr [rbp-1312], rdx
  lea rax, [rip + .Llit_21]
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
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L374
  .L373:
  cmp rbx, 27
  jne .L375
  .L373x:
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 8
  mov qword ptr [rbp-1368], rdx
  lea rax, [rip + .Llit_22]
  mov qword ptr [rbp-1376], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1392], rax
  mov rax, [rbp-1368]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1400], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L376
  .L375:
  cmp rbx, 26
  jne .L377
  .L375x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L378
  .L377:
  cmp rbx, 25
  jne .L379
  .L377x:
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 5
  mov qword ptr [rbp-1424], rdx
  lea rax, [rip + .Llit_23]
  mov qword ptr [rbp-1432], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1440], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1448], rax
  mov rax, [rbp-1424]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L380
  .L379:
  cmp rbx, 24
  jne .L381
  .L379x:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 6
  mov qword ptr [rbp-1480], rdx
  lea rax, [rip + .Llit_24]
  mov qword ptr [rbp-1488], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1496], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1504], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1496]
  mov rdx, [rbp-1504]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1512], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1512]
  mov rdx, [rbp-1520]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L382
  .L381:
  cmp rbx, 23
  jne .L383
  .L381x:
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 4
  mov qword ptr [rbp-1536], rdx
  lea rax, [rip + .Llit_25]
  mov qword ptr [rbp-1544], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1552], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1560], rax
  mov rax, [rbp-1536]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1552]
  mov rdx, [rbp-1560]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1568], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L384
  .L383:
  cmp rbx, 22
  jne .L385
  .L383x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L386
  .L385:
  cmp rbx, 21
  jne .L387
  .L385x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L388
  .L387:
  cmp rbx, 20
  jne .L389
  .L387x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L390
  .L389:
  cmp rbx, 19
  jne .L391
  .L389x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L392
  .L391:
  cmp rbx, 18
  jne .L393
  .L391x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L394
  .L393:
  cmp rbx, 17
  jne .L395
  .L393x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L396
  .L395:
  cmp rbx, 16
  jne .L397
  .L395x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L398
  .L397:
  cmp rbx, 15
  jne .L399
  .L397x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L400
  .L399:
  cmp rbx, 14
  jne .L401
  .L399x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L402
  .L401:
  cmp rbx, 13
  jne .L403
  .L401x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L404
  .L403:
  cmp rbx, 12
  jne .L405
  .L403x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L406
  .L405:
  cmp rbx, 11
  jne .L407
  .L405x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L408
  .L407:
  cmp rbx, 10
  jne .L409
  .L407x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L410
  .L409:
  cmp rbx, 9
  jne .L411
  .L409x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L412
  .L411:
  cmp rbx, 8
  jne .L413
  .L411x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L414
  .L413:
  cmp rbx, 7
  jne .L415
  .L413x:
  call rt_alloc16
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov qword ptr [rbp-1592], rdx
  lea rax, [rip + .Llit_26]
  mov qword ptr [rbp-1600], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1608], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1616], rax
  mov rax, [rbp-1592]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1616]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1624], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1624]
  mov rdx, [rbp-1632]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L416
  .L415:
  cmp rbx, 6
  jne .L417
  .L415x:
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-1640], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1640]
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1656], rdx
  lea rax, [rip + .Llit_28]
  mov qword ptr [rbp-1664], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1680], rax
  mov rax, [rbp-1656]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1672]
  mov rdx, [rbp-1680]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1688], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L418
  .L417:
  cmp rbx, 5
  jne .L419
  .L417x:
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-1704], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1712], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1720], rdx
  lea rax, [rip + .Llit_30]
  mov qword ptr [rbp-1728], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1736], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1744], rax
  mov rax, [rbp-1720]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1736]
  mov rdx, [rbp-1744]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1752], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1760], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1752]
  mov rdx, [rbp-1760]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L420
  .L419:
  cmp rbx, 4
  jne .L421
  .L419x:
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-1768], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1776], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1768]
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1784], rdx
  lea rax, [rip + .Llit_32]
  mov qword ptr [rbp-1792], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1800], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1808], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1800]
  mov rdx, [rbp-1808]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1816], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1824], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1816]
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L422
  .L421:
  cmp rbx, 3
  jne .L423
  .L421x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L424
  .L423:
  cmp rbx, 2
  jne .L425
  .L423x:
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1848], rdx
  lea rax, [rip + .Llit_34]
  mov qword ptr [rbp-1856], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1864], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1872], rax
  mov rax, [rbp-1848]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1864]
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1880], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1888], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1880]
  mov rdx, [rbp-1888]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L426
  .L425:
  cmp rbx, 1
  jne .L427
  .L425x:
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-1896], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1896]
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1912], rdx
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-1920], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1928], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1936], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1928]
  mov rdx, [rbp-1936]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1944], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1952], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1944]
  mov rdx, [rbp-1952]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L428
  .L427:
  test rbx, rbx
  jne .L429
  .L427x:
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-1960], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1960]
  mov rdx, [rbp-1968]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1976], rdx
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-1984], rax
  mov rdi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeRtLabel
  mov qword ptr [rbp-1992], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2000], rax
  mov rax, [rbp-1976]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1992]
  mov rdx, [rbp-2000]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2008], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2016], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2008]
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L430
  .L429:
  call rt_trap_impossible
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
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 2112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L431:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 9
  jne .L432
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-112], rdx
  call rt_alloc32
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-88]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-128], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-128]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-160]
  mov qword ptr [rdx], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L433
  .L432:
  cmp rbx, 8
  jne .L434
  .L432x:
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L435
  .L434:
  cmp rbx, 7
  jne .L436
  .L434x:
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
  mov rdx, [rbp-208]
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-240], rdx
  call rt_alloc32
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-216]
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov rdx, [rbp-248]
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
  mov rdx, [rbp-272]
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
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-280]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  lea rax, [rip + .Llit_37]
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
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-360], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-328]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-376], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  call rt_alloc32
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-400], rdx
  call rt_alloc32
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-320]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-416], rdx
  call rt_alloc32
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-256]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-416]
  mov rdx, [rbp-424]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-432], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-440], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-440]
  mov qword ptr [rdx], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-440]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L437
  .L436:
  cmp rbx, 6
  jne .L438
  .L436x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-448], rax
  lea rax, [rip + .Llit_35]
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
  mov rdx, [rbp-480]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-488], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-456]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-488]
  mov rdx, [rbp-496]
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
  mov rdx, [rbp-520]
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
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-552], rdx
  call rt_alloc32
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-528]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-568], rdx
  lea rax, [rip + .Llit_37]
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
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-608], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-576]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-608]
  mov rdx, [rbp-616]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-624], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-632], rax
  call rt_alloc32
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-624]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov rdx, [rbp-640]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-648], rdx
  call rt_alloc32
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-568]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-664], rdx
  call rt_alloc32
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-504]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-664]
  mov rdx, [rbp-672]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-680], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-688], rax
  mov rax, [rbp-448]
  mov rdx, [rbp-688]
  mov qword ptr [rdx], rax
  mov rax, [rbp-680]
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L439
  .L438:
  cmp rbx, 5
  jne .L440
  .L438x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-696], rax
  lea rax, [rip + .Llit_33]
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
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-736], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-704]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-712]
  mov rdx, [rbp-744]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-736]
  mov rdx, [rbp-744]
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
  mov rdx, [rbp-768]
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
  mov rdx, [rbp-792]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-800], rdx
  call rt_alloc32
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-776]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-808]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-816], rdx
  lea rax, [rip + .Llit_38]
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
  mov rdx, [rbp-848]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-856], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-824]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-832]
  mov rdx, [rbp-864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-856]
  mov rdx, [rbp-864]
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
  mov rdx, [rbp-888]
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
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-920], rdx
  call rt_alloc32
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-896]
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov rdx, [rbp-928]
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
  mov rdx, [rbp-952]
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
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-984], rdx
  call rt_alloc32
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-960]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-984]
  mov rdx, [rbp-992]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1000], rdx
  lea rax, [rip + .Llit_39]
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
  mov rdx, [rbp-1032]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1040], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1008]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1040]
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1056], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1064], rax
  call rt_alloc32
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1056]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1080], rdx
  call rt_alloc32
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1000]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1080]
  mov rdx, [rbp-1088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1096], rdx
  call rt_alloc32
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-936]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1112], rdx
  call rt_alloc32
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-872]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1128], rdx
  call rt_alloc32
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-816]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1144], rdx
  call rt_alloc32
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-752]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1144]
  mov rdx, [rbp-1152]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1160], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1168], rax
  mov rax, [rbp-696]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1160]
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L441
  .L440:
  cmp rbx, 4
  jne .L442
  .L440x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1176], rax
  lea rax, [rip + .Llit_36]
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
  mov rdx, [rbp-1208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1216], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1184]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1216]
  mov rdx, [rbp-1224]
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
  mov rdx, [rbp-1248]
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
  mov rdx, [rbp-1272]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1280], rdx
  call rt_alloc32
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1256]
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov rdx, [rbp-1288]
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
  mov rdx, [rbp-1312]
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
  mov rdx, [rbp-1336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1344], rdx
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1320]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1360], rdx
  lea rax, [rip + .Llit_40]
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
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1400], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1368]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1376]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1400]
  mov rdx, [rbp-1408]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1416], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1424], rax
  call rt_alloc32
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1416]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1424]
  mov rdx, [rbp-1432]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1440], rdx
  call rt_alloc32
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1360]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1456], rdx
  call rt_alloc32
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1296]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1472], rdx
  call rt_alloc32
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1232]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1472]
  mov rdx, [rbp-1480]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1488], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1496], rax
  mov rax, [rbp-1176]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1488]
  mov rdx, [rbp-1496]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L443
  .L442:
  cmp rbx, 3
  jne .L444
  .L442x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-1504], rax
  lea rax, [rip + .Llit_27]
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
  mov rdx, [rbp-1536]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1544], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1512]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1544]
  mov rdx, [rbp-1552]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1560], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1568], rax
  call rt_alloc32
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1560]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1568]
  mov rdx, [rbp-1576]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1584], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1592], rax
  mov rax, [rbp-1504]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1584]
  mov rdx, [rbp-1592]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L445
  .L444:
  cmp rbx, 2
  jne .L446
  .L444x:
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
  mov rdx, [rbp-1624]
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
  mov rdx, [rbp-1648]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1656], rdx
  call rt_alloc32
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1632]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1672], rdx
  mov rax, [rbp-1600]
  mov qword ptr [rbp-1680], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1688], rax
  call rt_alloc32
  mov qword ptr [rbp-1696], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-1680]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1688]
  mov rdx, [rbp-1696]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1704], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1712], rax
  call rt_alloc32
  mov qword ptr [rbp-1720], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1704]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1712]
  mov rdx, [rbp-1720]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1728], rdx
  call rt_alloc32
  mov qword ptr [rbp-1736], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1672]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1728]
  mov rdx, [rbp-1736]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1744], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1752], rax
  mov rax, [rbp-1608]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1744]
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L447
  .L446:
  cmp rbx, 1
  jne .L448
  .L446x:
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
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1808], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1816], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1776]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1784]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1808]
  mov rdx, [rbp-1816]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1824], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-1832], rax
  call rt_alloc32
  mov qword ptr [rbp-1840], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1824]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1832]
  mov rdx, [rbp-1840]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-1848], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1856], rax
  mov rax, [rbp-1768]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx], rax
  mov rax, [rbp-1848]
  mov rdx, [rbp-1856]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L449
  .L448:
  test rbx, rbx
  jne .L450
  .L448x:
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
  mov rdx, [rbp-1904]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1912], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1920], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1880]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1888]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1912]
  mov rdx, [rbp-1920]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1928], rdx
  lea rax, [rip + .Llit_41]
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
  mov rdx, [rbp-1960]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-1968], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1976], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1936]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1944]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1968]
  mov rdx, [rbp-1976]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-1984], rdx
  lea rax, [rip + .Llit_42]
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
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-2024], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-2032], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1992]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2000]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2024]
  mov rdx, [rbp-2032]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-2040], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-2048], rax
  call rt_alloc32
  mov qword ptr [rbp-2056], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-2040]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2048]
  mov rdx, [rbp-2056]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2064], rdx
  call rt_alloc32
  mov qword ptr [rbp-2072], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1984]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2080], rdx
  call rt_alloc32
  mov qword ptr [rbp-2088], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-1928]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2080]
  mov rdx, [rbp-2088]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-2096], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2104], rax
  mov rax, [rbp-1872]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx], rax
  mov rax, [rbp-2096]
  mov rdx, [rbp-2104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L451
  .L450:
  call rt_trap_impossible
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNoWrap
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNoWrap:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L452:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 0
  jne .L453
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
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-104], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-72]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-120], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-128], rax
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-120]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-64]
  mov rdx, [rbp-152]
  mov qword ptr [rdx], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-152]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L454
  .L453:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
  .L454:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNormalized
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrsNormalized:
  push rbp
  mov rbp, rsp
  sub rsp, 544
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L455:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 3
  jne .L456
  mov rax, [rbp-24]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_27]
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-96], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-64]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-112], rdx
  lea rax, [rip + .Llit_41]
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-152], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-120]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-168], rdx
  lea rax, [rip + .Llit_42]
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
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-208], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-176]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-184]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-208]
  mov rdx, [rbp-216]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-224], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-248], rdx
  call rt_alloc32
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-264], rdx
  call rt_alloc32
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-280], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-56]
  mov rdx, [rbp-288]
  mov qword ptr [rdx], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L457
  .L456:
  cmp qword ptr [rbp-48], 1
  jne .L458
  .L456x:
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
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-344], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-312]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-360], rdx
  lea rax, [rip + .Llit_41]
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
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-400], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-368]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-400]
  mov rdx, [rbp-408]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-416], rdx
  lea rax, [rip + .Llit_42]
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
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-456], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-424]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-432]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-456]
  mov rdx, [rbp-464]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-472], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-472]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov rdx, [rbp-488]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-496], rdx
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-416]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov rdx, [rbp-504]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-512], rdx
  call rt_alloc32
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-528], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-536]
  mov qword ptr [rdx], rax
  mov rax, [rbp-528]
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L459
  .L458:
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-32]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scalarInstrs
  .L459:
  .L457:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_ceilDiv:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L460:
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
  jne .L461
  mov rax, rbx
  jmp .L462
  .L461:
  mov rax, rbx
  add rax, 1
  shl rax, 1
  sar rax, 1
  .L462:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift:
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
  .L463:
  mov rax, [rbp-16]
  test rax, rax
  jg .L464
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L465
  .L464:
  mov qword ptr [rbp-72], r14
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-80], rax
  mov rdi, r14
  mov rsi, rax
  call rt_gt_int
  test rax, rax
  je .L466
  mov rax, 1
  jmp .L467x
  .L466:
  mov qword ptr [rbp-88], r13
  mov rdi, [rip + rt_caf_Vuna_x46_Target_x46_Native_x46_Abi_x46_nativeMaxInt]
  mov rsi, rbx
  call rt_div
  mov qword ptr [rbp-96], rax
  mov rdi, r13
  mov rsi, rax
  call rt_gt_int
  .L467:
  test rax, rax
  je .L468
  .L467x:
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L469
  .L468:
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
  je .L470
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  jmp .L471
  .L470:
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
  jne .L472
  mov rax, 0
  jmp .L473
  .L472:
  mov rax, r12
  mov r11, [rbp-168]
  mov qword ptr [rbp-168], 0
  sub rax, r11
  shl rax, 1
  sar rax, 1
  .L473:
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
  je .L474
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
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-216], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  mov rax, [rbp-184]
  mov r15, rax
  jmp .L463
  .L474:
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
  jmp .L463
  .L471:
  .L469:
  .L465:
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
  push rbx
  push r12
  push r13
  push r14
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L476:
  cmp rbx, 5
  jge .L477
  .L476x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L478
  .L477:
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
  jl .L479
  mov rax, 4
  imul rax, r14
  add rax, r13
  add rax, 1
  shl rax, 1
  sar rax, 1
  jmp .L480
  .L479:
  mov rax, 4
  imul rax, r14
  add rax, r13
  shl rax, 1
  sar rax, 1
  .L480:
  mov qword ptr [rbp-72], rax
  cmp r12, rbx
  jl .L481
  mov rax, r12
  sub rax, rbx
  shl rax, 1
  sar rax, 1
  jmp .L482
  .L481:
  mov rax, r12
  .L482:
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
  mov rax, [rbp-136]
  push rax
  mov rdi, [rbp-88]
  mov rsi, [rbp-96]
  mov rdx, [rbp-104]
  mov rcx, [rbp-112]
  mov r8, [rbp-120]
  mov r9, r11
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pickMagicShift
  add rsp, 16
  .L478:
  mov rsp, rbp
  pop rbp
  pop r14
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift:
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
  .L483:
  test r13, r13
  jg .L484
  .L483x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L485
  .L484:
  cmp rbx, 1
  jne .L486
  .L484x:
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
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-48], 0
  jmp .L487
  .L486:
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
  jne .L488
  sub r13, 1
  mov rax, rbx
  test rax, rax
  lea r11, [rax+1]
  cmovns r11, rax
  sar r11, 1
  mov rbx, r11
  add r12, 1
  jmp .L483
  .L488:
  lea rax, [rip + rt_zero_ctor]
  .L489:
  .L487:
  .L485:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop r13
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_divPlanOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_divPlanOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L490:
  test rbx, rbx
  jne .L491
  .L490x:
  mov rax, 1
  jmp .L492x
  .L491:
  xor rax, rax
  cmp rbx, -1
  sete al
  .L492:
  test rax, rax
  je .L493
  .L492x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L494
  .L493:
  test rbx, rbx
  jge .L495
  .L493x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L496
  .L495:
  cmp rbx, 2147483647
  jle .L497
  .L495x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L498
  .L497:
  mov rdi, 64
  mov rsi, rbx
  mov rdx, 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_pow2Shift
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L499
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-64], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L500
  .L499:
  cmp qword ptr [rbp-32], 0
  jne .L501
  .L499x:
  mov rdi, rbx
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedMagicOf
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 1
  jne .L503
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
  mov rax, rbx
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-112]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L504
  .L503:
  cmp qword ptr [rbp-88], 0
  jne .L505
  .L503x:
  mov qword ptr [rbp-152], rbx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rbx
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-168], rdx
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L506
  .L505:
  call rt_trap_impossible
  .L506:
  .L504:
  jmp .L502
  .L501:
  call rt_trap_impossible
  .L502:
  .L500:
  .L498:
  .L496:
  .L494:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_branchInverse
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_branchInverse:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L507:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_43]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L508
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L509
  .L508:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_45]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L510
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L511
  .L510:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_47]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L512
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L513
  .L512:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_49]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L514
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L515
  .L514:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_51]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L516
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-168], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-168]
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L517
  .L516:
  mov rax, [rbp-16]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_53]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L518
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-200], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L519
  .L518:
  mov rax, [rbp-16]
  mov qword ptr [rbp-216], rax
  lea rax, [rip + .Llit_55]
  mov qword ptr [rbp-224], rax
  mov rdi, [rbp-216]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L520
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-232], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L521
  .L520:
  mov rax, [rbp-16]
  mov qword ptr [rbp-248], rax
  lea rax, [rip + .Llit_56]
  mov qword ptr [rbp-256], rax
  mov rdi, [rbp-248]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L522
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-264], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L523
  .L522:
  mov rax, [rbp-16]
  mov qword ptr [rbp-280], rax
  lea rax, [rip + .Llit_57]
  mov qword ptr [rbp-288], rax
  mov rdi, [rbp-280]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L524
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-296], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L525
  .L524:
  mov rax, [rbp-16]
  mov qword ptr [rbp-312], rax
  lea rax, [rip + .Llit_58]
  mov qword ptr [rbp-320], rax
  mov rdi, [rbp-312]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L526
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L527
  .L526:
  mov rax, [rbp-16]
  mov qword ptr [rbp-344], rax
  lea rax, [rip + .Llit_59]
  mov qword ptr [rbp-352], rax
  mov rdi, [rbp-344]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L528
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-360], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L529
  .L528:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + .Llit_60]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L530
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-392], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-392]
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L531
  .L530:
  lea rax, [rip + rt_zero_ctor]
  .L531:
  .L529:
  .L527:
  .L525:
  .L523:
  .L521:
  .L519:
  .L517:
  .L515:
  .L513:
  .L511:
  .L509:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt:
  push rbp
  mov rbp, rsp
  sub rsp, 384
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L532:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-48], rax
  call rt_alloc32
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov rax, [rbp-40]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-48]
  mov rdx, [rbp-56]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-64], rdx
  lea rax, [rip + .Llit_61]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-80], rax
  call rt_alloc32
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-72]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-96], rdx
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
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
  mov qword ptr [rdx], 26
  mov rax, [rbp-120]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  lea rax, [rip + .Llit_31]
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
  mov rdx, [rbp-192]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-200], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-160]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-200]
  mov rdx, [rbp-208]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-216], rdx
  lea rax, [rip + .Llit_31]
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-264], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-224]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-264]
  mov rdx, [rbp-272]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-280], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  call rt_alloc32
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-280]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-304], rdx
  call rt_alloc32
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-216]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-320], rdx
  call rt_alloc32
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-152]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-336], rdx
  call rt_alloc32
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-112]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-352], rdx
  call rt_alloc32
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-96]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-368], rdx
  call rt_alloc32
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-64]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-368]
  mov rdx, [rbp-376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmp:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L533:
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatOrderedCmpAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmpAt:
  push rbp
  mov rbp, rsp
  sub rsp, 368
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L534:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rax, [rbp-24]
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 46
  mov rax, [rbp-32]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-56], rdx
  lea rax, [rip + .Llit_17]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-64]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 17
  mov qword ptr [rbp-104], rdx
  lea rax, [rip + .Llit_62]
  mov qword ptr [rbp-112], rax
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov qword ptr [rbp-128], rdx
  call rt_alloc32
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 26
  mov rax, [rbp-112]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-128]
  mov rdx, [rbp-136]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-144], rdx
  lea rax, [rip + .Llit_31]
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
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-192], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-152]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-208], rdx
  lea rax, [rip + .Llit_29]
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
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov qword ptr [rbp-256], rdx
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-216]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+24], rax
  mov qword ptr [rbp-272], rdx
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-280], rax
  call rt_alloc32
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-272]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-296], rdx
  call rt_alloc32
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-208]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-312], rdx
  call rt_alloc32
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-144]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-328], rdx
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-104]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov rdx, [rbp-336]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-344], rdx
  call rt_alloc32
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-88]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-360], rdx
  call rt_alloc32
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatNeqCmp:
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
  push rbx
  push r12
  push rbp
  mov rbp, rsp
  sub rsp, 352
  mov qword ptr [rbp-8], 0
  mov r12, rdi
  mov rbx, rsi
  mov qword ptr [rbp-32], rdx
  .L535:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_63]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L536
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_19]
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L537
  .L536:
  mov rax, [rbp-32]
  mov qword ptr [rbp-96], rax
  lea rax, [rip + .Llit_64]
  mov qword ptr [rbp-104], rax
  mov rdi, [rbp-96]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L538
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
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L539
  .L538:
  mov rax, [rbp-32]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_65]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L540
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_66]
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L541
  .L540:
  mov rax, [rbp-32]
  mov qword ptr [rbp-184], rax
  lea rax, [rip + .Llit_67]
  mov qword ptr [rbp-192], rax
  mov rdi, [rbp-184]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L542
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_68]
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L543
  .L542:
  mov rax, [rbp-32]
  mov qword ptr [rbp-240], rax
  lea rax, [rip + .Llit_69]
  mov qword ptr [rbp-248], rax
  mov rdi, [rbp-240]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L544
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_70]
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
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L545
  .L544:
  mov rax, [rbp-32]
  mov qword ptr [rbp-296], rax
  lea rax, [rip + .Llit_71]
  mov qword ptr [rbp-304], rax
  mov rdi, [rbp-296]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L546
  mov r11, r12
  mov r10, rbx
  lea rax, [rip + .Llit_72]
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
  mov rdx, [rbp-344]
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
  mov rsp, rbp
  pop rbp
  pop r12
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrs
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrs:
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L548:
  mov rdi, 0
  mov rsi, 1
  mov rdx, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_floatCompareInstrsAt
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L549:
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
  je .L550
  mov rax, 1
  jmp .L551
  .L550:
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
  .L551:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L552:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L553
  mov rax, 1
  jmp .L554x
  .L553:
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
  .L554:
  test rax, rax
  je .L555
  .L554x:
  mov rax, 1
  jmp .L556
  .L555:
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
  .L556:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L557:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 55
  jne .L558
  mov rax, 1
  jmp .L559
  .L558:
  cmp rbx, 61
  jne .L560
  .L558x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L561
  .L560:
  cmp rbx, 36
  jne .L562
  .L560x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L563
  .L562:
  cmp rbx, 35
  jne .L564
  .L562x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L565
  .L564:
  cmp rbx, 34
  jne .L566
  .L564x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L567
  .L566:
  mov rax, 0
  .L567:
  .L565:
  .L563:
  .L561:
  .L559:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .p2align 4
  .L568:
  mov rdi, [rbp-16]
  mov rsi, [rbp-32]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L569
  mov rax, [rbp-24]
  jmp .L570
  .L569:
  mov rax, [rbp-32]
  .L570:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 224
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L571:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 4
  jne .L572
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov rdx, [rbp-104]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L573
  .L572:
  cmp rbx, 3
  jne .L574
  .L572x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L575
  .L574:
  cmp rbx, 2
  jne .L576
  .L574x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-40]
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
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L577
  .L576:
  test rbx, rbx
  jne .L578
  .L576x:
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
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L579
  .L578:
  mov rax, [rbp-32]
  .L579:
  .L577:
  .L575:
  .L573:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_replaceReadReg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1568
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L580:
  mov rax, [rbp-32]
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 31
  jne .L581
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
  mov qword ptr [rdx], 31
  mov rax, [rbp-64]
  mov rdx, [rbp-72]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L582
  .L581:
  cmp rbx, 30
  jne .L583
  .L581x:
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
  mov qword ptr [rdx], 30
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L584
  .L583:
  cmp rbx, 29
  jne .L585
  .L583x:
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
  mov qword ptr [rdx], 29
  mov rax, [rbp-112]
  mov rdx, [rbp-120]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L586
  .L585:
  cmp rbx, 15
  jne .L587
  .L585x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 15
  mov rax, [rbp-144]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L588
  .L587:
  cmp rbx, 14
  jne .L589
  .L587x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 14
  mov rax, [rbp-184]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-192]
  mov rdx, [rbp-200]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L590
  .L589:
  cmp rbx, 13
  jne .L591
  .L589x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-208], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 13
  mov rax, [rbp-224]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L592
  .L591:
  cmp rbx, 11
  jne .L593
  .L591x:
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
  mov qword ptr [rdx], 11
  mov rax, [rbp-256]
  mov rdx, [rbp-264]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L594
  .L593:
  cmp rbx, 10
  jne .L595
  .L593x:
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
  mov qword ptr [rdx], 10
  mov rax, [rbp-280]
  mov rdx, [rbp-288]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L596
  .L595:
  cmp rbx, 9
  jne .L597
  .L595x:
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
  mov qword ptr [rdx], 9
  mov rax, [rbp-304]
  mov rdx, [rbp-312]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L598
  .L597:
  cmp rbx, 8
  jne .L599
  .L597x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 8
  mov rax, [rbp-336]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L600
  .L599:
  cmp rbx, 7
  jne .L601
  .L599x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 7
  mov rax, [rbp-376]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L602
  .L601:
  cmp rbx, 6
  jne .L603
  .L601x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 6
  mov rax, [rbp-416]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-424]
  mov rdx, [rbp-432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L604
  .L603:
  cmp rbx, 5
  jne .L605
  .L603x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-440], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 5
  mov rax, [rbp-456]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L606
  .L605:
  cmp rbx, 4
  jne .L607
  .L605x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-480], rax
  mov rdx, [rbp-40]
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
  mov qword ptr [rdx], 4
  mov rax, [rbp-496]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L608
  .L607:
  cmp rbx, 3
  jne .L609
  .L607x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-520], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-536], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-544], rax
  call rt_alloc32
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, [rbp-536]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov rdx, [rbp-552]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L610
  .L609:
  cmp rbx, 2
  jne .L611
  .L609x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-560], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-560]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-576], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-568]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-584], rax
  call rt_alloc32
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, [rbp-576]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-584]
  mov rdx, [rbp-592]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L612
  .L611:
  cmp rbx, 1
  jne .L613
  .L611x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-600], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-616], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-608]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-624], rax
  call rt_alloc32
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-616]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L614
  .L613:
  cmp rbx, 61
  jne .L615
  .L613x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-648], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, [rbp-648]
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L616
  .L615:
  cmp rbx, 39
  jne .L617
  .L615x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 39
  mov rax, [rbp-672]
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L618
  .L617:
  cmp rbx, 36
  jne .L619
  .L617x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-696], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 36
  mov rax, [rbp-696]
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L620
  .L619:
  cmp rbx, 48
  jne .L621
  .L619x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-712], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-720], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-728], rax
  mov rax, [rbp-712]
  mov qword ptr [rbp-736], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-744], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-728]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-752], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 48
  mov rax, [rbp-736]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-752]
  mov rdx, [rbp-760]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L622
  .L621:
  cmp rbx, 51
  jne .L623
  .L621x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-768], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-784], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-792], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-784]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-808], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 51
  mov rax, [rbp-792]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-800]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-808]
  mov rdx, [rbp-816]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L624
  .L623:
  cmp rbx, 53
  jne .L625
  .L623x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-824], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-824]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-840], rax
  mov rax, [rbp-832]
  mov qword ptr [rbp-848], rax
  call rt_alloc32
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 53
  mov rax, [rbp-840]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-848]
  mov rdx, [rbp-856]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L626
  .L625:
  cmp rbx, 54
  jne .L627
  .L625x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-864], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-872], rax
  mov rax, [rbp-864]
  mov qword ptr [rbp-880], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-872]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-888], rax
  call rt_alloc32
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 54
  mov rax, [rbp-880]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L628
  .L627:
  cmp rbx, 43
  jne .L629
  .L627x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-904], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-904]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-920], rax
  mov rax, [rbp-912]
  mov qword ptr [rbp-928], rax
  call rt_alloc32
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 43
  mov rax, [rbp-920]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-928]
  mov rdx, [rbp-936]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L630
  .L629:
  cmp rbx, 42
  jne .L631
  .L629x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-960], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-952]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-968], rax
  call rt_alloc32
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 42
  mov rax, [rbp-960]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L632
  .L631:
  cmp rbx, 41
  jne .L633
  .L631x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-992], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-984]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1000], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-1008], rax
  call rt_alloc32
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 41
  mov rax, [rbp-1000]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1008]
  mov rdx, [rbp-1016]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L634
  .L633:
  cmp rbx, 40
  jne .L635
  .L633x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1024], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1032], rax
  mov rax, [rbp-1024]
  mov qword ptr [rbp-1040], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1032]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1048], rax
  call rt_alloc32
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 40
  mov rax, [rbp-1040]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov rdx, [rbp-1056]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L636
  .L635:
  cmp rbx, 57
  jne .L637
  .L635x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1064], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1072], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 57
  mov rax, [rbp-1072]
  mov rdx, [rbp-1080]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L638
  .L637:
  cmp rbx, 27
  jne .L639
  .L637x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1088], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1096], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 27
  mov rax, [rbp-1096]
  mov rdx, [rbp-1104]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L640
  .L639:
  cmp rbx, 52
  jne .L641
  .L639x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1112], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1120], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-1120]
  mov rdx, [rbp-1128]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L642
  .L641:
  cmp rbx, 20
  jne .L643
  .L641x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1136], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1144], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1152], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+32]
  mov qword ptr [rbp-1160], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1168], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1176], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1184], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1192], rax
  mov rdi, 40
  call rt_alloc_fast
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 20
  mov rax, [rbp-1168]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1184]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+32], rax
  mov rax, rdx
  jmp .L644
  .L643:
  cmp rbx, 19
  jne .L645
  .L643x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1208], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1216], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1224], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1232], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1216]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1240], rax
  mov rax, [rbp-1224]
  mov qword ptr [rbp-1248], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 19
  mov rax, [rbp-1232]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov rdx, [rbp-1256]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L646
  .L645:
  cmp rbx, 24
  jne .L647
  .L645x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1264], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1272], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1280], rax
  mov rax, [rbp-1264]
  mov qword ptr [rbp-1288], rax
  mov rax, [rbp-1272]
  mov qword ptr [rbp-1296], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1280]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1304], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 24
  mov rax, [rbp-1288]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1296]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1304]
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L648
  .L647:
  cmp rbx, 16
  jne .L649
  .L647x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1320], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1328], rax
  mov rax, [rbp-1320]
  mov qword ptr [rbp-1336], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1328]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1344], rax
  call rt_alloc32
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 16
  mov rax, [rbp-1336]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L650
  .L649:
  test rbx, rbx
  jne .L651
  .L649x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1360], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1368], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1376], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1368]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1384], rax
  call rt_alloc32
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-1376]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L652
  .L651:
  cmp rbx, 22
  jne .L653
  .L651x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1400], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1408], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+24]
  mov qword ptr [rbp-1416], rax
  mov rax, [rbp-1400]
  mov qword ptr [rbp-1424], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1432], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1416]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1440], rax
  mov rdi, 32
  call rt_alloc_fast
  mov qword ptr [rax+32], 0
  mov qword ptr [rax+40], 0
  mov qword ptr [rax+48], 0
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 22
  mov rax, [rbp-1424]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1440]
  mov rdx, [rbp-1448]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  jmp .L654
  .L653:
  cmp rbx, 21
  jne .L655
  .L653x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1456], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1464], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1472], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1464]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1480], rax
  call rt_alloc32
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-1472]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L656
  .L655:
  cmp rbx, 23
  jne .L657
  .L655x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1496], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1504], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1496]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1512], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1504]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substOpRead
  mov qword ptr [rbp-1520], rax
  call rt_alloc32
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-1512]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1520]
  mov rdx, [rbp-1528]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L658
  .L657:
  cmp rbx, 25
  jne .L659
  .L657x:
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1536], rax
  mov rdx, [rbp-40]
  mov rax, [rdx+16]
  mov qword ptr [rbp-1544], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1536]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1552], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-24]
  mov rdx, [rbp-1544]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_substReadReg
  mov qword ptr [rbp-1560], rax
  call rt_alloc32
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-1552]
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1560]
  mov rdx, [rbp-1568]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  jmp .L660
  .L659:
  mov rax, [rbp-32]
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
  .L592:
  .L590:
  .L588:
  .L586:
  .L584:
  .L582:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L661:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 21
  jne .L662
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L664
  mov rax, 1
  jmp .L665x
  .L664:
  mov rax, [rbp-40]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L665:
  test rax, rax
  je .L666
  .L665x:
  mov rax, 1
  jmp .L667
  .L666:
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L667:
  jmp .L663
  .L662:
  cmp qword ptr [rbp-32], 22
  jne .L668
  .L662x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov rax, [rbp-104]
  mov qword ptr [rbp-128], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-136], rax
  mov rdi, [rbp-128]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L670
  mov rax, 1
  jmp .L671x
  .L670:
  mov rax, [rbp-104]
  mov qword ptr [rbp-144], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-152], rax
  mov rdi, [rbp-144]
  mov rsi, rax
  call rt_str_eq
  .L671:
  test rax, rax
  je .L672
  .L671x:
  mov rax, 1
  jmp .L673
  .L672:
  mov rax, [rbp-104]
  mov qword ptr [rbp-160], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-160]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L673:
  jmp .L669
  .L668:
  mov rax, 0
  .L669:
  .L663:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L674:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L675
  mov rax, 1
  jmp .L676x
  .L675:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L676:
  test rax, rax
  je .L677
  .L676x:
  mov rax, 1
  jmp .L678x
  .L677:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_73]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L678:
  test rax, rax
  je .L679
  .L678x:
  mov rax, 1
  jmp .L680x
  .L679:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L680:
  test rax, rax
  je .L681
  .L680x:
  mov rax, 1
  jmp .L682x
  .L681:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_75]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L682:
  test rax, rax
  je .L683
  .L682x:
  mov rax, 1
  jmp .L684
  .L683:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_76]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L684:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc:
  push rbp
  mov rbp, rsp
  sub rsp, 176
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L685:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_46]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L686
  mov rax, 1
  jmp .L687x
  .L686:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_44]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L687:
  test rax, rax
  je .L688
  .L687x:
  mov rax, 1
  jmp .L689x
  .L688:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_73]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L689:
  test rax, rax
  je .L690
  .L689x:
  mov rax, 1
  jmp .L691x
  .L690:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_74]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L691:
  test rax, rax
  je .L692
  .L691x:
  mov rax, 1
  jmp .L693x
  .L692:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_50]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  call rt_str_eq
  .L693:
  test rax, rax
  je .L694
  .L693x:
  mov rax, 1
  jmp .L695x
  .L694:
  mov rax, [rbp-16]
  mov qword ptr [rbp-104], rax
  lea rax, [rip + .Llit_48]
  mov qword ptr [rbp-112], rax
  mov rdi, [rbp-104]
  mov rsi, rax
  call rt_str_eq
  .L695:
  test rax, rax
  je .L696
  .L695x:
  mov rax, 1
  jmp .L697x
  .L696:
  mov rax, [rbp-16]
  mov qword ptr [rbp-120], rax
  lea rax, [rip + .Llit_54]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-120]
  mov rsi, rax
  call rt_str_eq
  .L697:
  test rax, rax
  je .L698
  .L697x:
  mov rax, 1
  jmp .L699x
  .L698:
  mov rax, [rbp-16]
  mov qword ptr [rbp-136], rax
  lea rax, [rip + .Llit_52]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-136]
  mov rsi, rax
  call rt_str_eq
  .L699:
  test rax, rax
  je .L700
  .L699x:
  mov rax, 1
  jmp .L701x
  .L700:
  mov rax, [rbp-16]
  mov qword ptr [rbp-152], rax
  lea rax, [rip + .Llit_75]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-152]
  mov rsi, rax
  call rt_str_eq
  .L701:
  test rax, rax
  je .L702
  .L701x:
  mov rax, 1
  jmp .L703
  .L702:
  mov rax, [rbp-16]
  mov qword ptr [rbp-168], rax
  lea rax, [rip + .Llit_76]
  mov qword ptr [rbp-176], rax
  mov rdi, [rbp-168]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L703:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L704:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-32], rax
  mov rdi, [rbp-24]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L705
  mov rax, 1
  jmp .L706x
  .L705:
  mov rax, [rbp-16]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_35]
  mov qword ptr [rbp-48], rax
  mov rdi, [rbp-40]
  mov rsi, rax
  call rt_str_eq
  .L706:
  test rax, rax
  je .L707
  .L706x:
  mov rax, 1
  jmp .L708x
  .L707:
  mov rax, [rbp-16]
  mov qword ptr [rbp-56], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-64], rax
  mov rdi, [rbp-56]
  mov rsi, rax
  call rt_str_eq
  .L708:
  test rax, rax
  je .L709
  .L708x:
  mov rax, 1
  jmp .L710x
  .L709:
  mov rax, [rbp-16]
  mov qword ptr [rbp-72], rax
  lea rax, [rip + .Llit_29]
  mov qword ptr [rbp-80], rax
  mov rdi, [rbp-72]
  mov rsi, rax
  call rt_str_eq
  .L710:
  test rax, rax
  je .L711
  .L710x:
  mov rax, 1
  jmp .L712
  .L711:
  mov rax, [rbp-16]
  mov qword ptr [rbp-88], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-96], rax
  mov rdi, [rbp-88]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  jmp rt_str_eq
  .L712:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor:
  push rbp
  mov rbp, rsp
  sub rsp, 96
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L713:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 21
  jne .L714
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L716
  mov rdi, [rbp-48]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
  .L716:
  mov rax, 0
  .L717:
  jmp .L715
  .L714:
  cmp qword ptr [rbp-40], 22
  jne .L718
  .L714x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L720
  mov rdi, [rbp-80]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagOp
  .L720:
  mov rax, 0
  .L721:
  jmp .L719
  .L718:
  mov rax, 0
  .L719:
  .L715:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  mov qword ptr [rbp-32], rdx
  .L722:
  mov rdi, [rbp-32]
  mov rsi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_setsFlagsFor
  test rax, rax
  je .L723
  mov rdi, [rbp-24]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isLogicOp
  test rax, rax
  je .L725
  mov rdi, [rbp-16]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_signedJcc
  jmp .L726
  .L725:
  mov rax, 0
  .L726:
  test rax, rax
  je .L727
  .L726x:
  mov rax, 1
  jmp .L728
  .L727:
  mov rdi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_zfSfJcc
  .L728:
  jmp .L724
  .L723:
  mov rax, 0
  .L724:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropRedundantTests:
  push rbp
  mov rbp, rsp
  sub rsp, 752
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L729:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L730
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-72], rax
  cmp qword ptr [rbp-72], 1
  jne .L732
  mov rdx, [rbp-64]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-88], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 25
  jne .L734
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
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
  jne .L736
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 37
  jne .L738
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdi, [rbp-112]
  mov rsi, [rbp-120]
  mov qword ptr [rbp-120], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L740
  mov rdi, [rbp-176]
  mov rsi, [rbp-48]
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
  jmp .L741
  .L740:
  mov rax, 0
  .L741:
  test rax, rax
  je .L742
  .L741x:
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
  mov qword ptr [rdx], 37
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov rdx, [rbp-216]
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
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-256], 0
  jmp .L743
  .L742:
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
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L743:
  jmp .L739
  .L738:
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
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L739:
  jmp .L737
  .L736:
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
  mov rdx, [rbp-328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rdx, [rbp-328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L737:
  jmp .L735
  .L734:
  cmp qword ptr [rbp-104], 34
  jne .L744
  .L734x:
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
  jne .L746
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 25
  jne .L748
  mov rdx, [rbp-376]
  mov rax, [rdx+8]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-376]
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
  jne .L750
  mov rdx, [rbp-408]
  mov rax, [rdx+8]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-408]
  mov qword ptr [rbp-408], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 37
  jne .L752
  mov rdx, [rbp-440]
  mov rax, [rdx+8]
  mov qword ptr [rbp-456], rax
  mov rdx, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-392]
  mov rsi, [rbp-400]
  mov qword ptr [rbp-400], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L754
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, [rbp-336]
  mov rcx, [rbp-16]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-472], rax
  mov rdi, rax
  mov qword ptr [rbp-472], 0
  call vuna_Core_x46_not
  jmp .L755
  .L754:
  mov rax, 0
  .L755:
  test rax, rax
  je .L756
  .L755x:
  mov rdi, [rbp-456]
  mov rsi, [rbp-48]
  mov rdx, [rbp-392]
  mov qword ptr [rbp-392], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_flagReuseSafe
  jmp .L757
  .L756:
  mov rax, 0
  .L757:
  test rax, rax
  je .L758
  .L757x:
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
  mov qword ptr [rdx], 34
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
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
  mov qword ptr [rdx], 37
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-528]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-520]
  mov qword ptr [rbp-520], 0
  mov rdx, [rbp-528]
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
  mov rdx, [rbp-552]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-552]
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
  mov rdx, [rbp-568]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov rdx, [rbp-568]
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
  mov rdx, [rbp-584]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-576]
  mov qword ptr [rbp-576], 0
  mov rdx, [rbp-584]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-584], 0
  jmp .L759
  .L758:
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
  mov rdx, [rbp-608]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-600]
  mov qword ptr [rbp-600], 0
  mov rdx, [rbp-608]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L759:
  jmp .L753
  .L752:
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
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L753:
  jmp .L751
  .L750:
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
  mov rdx, [rbp-656]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-656]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L751:
  jmp .L749
  .L748:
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
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L749:
  jmp .L747
  .L746:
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
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L747:
  jmp .L745
  .L744:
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
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L745:
  .L735:
  jmp .L733
  .L732:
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
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L733:
  jmp .L731
  .L730:
  cmp qword ptr [rbp-40], 0
  jne .L760
  .L730x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L761
  .L760:
  call rt_trap_impossible
  .L761:
  .L731:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_hasJumpTable:
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-72], 0
  mov qword ptr [rbp-16], rdi
  .L762:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L763
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 60
  jne .L765
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L766
  .L765:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L762
  .L766:
  jmp .L764
  .L763:
  cmp qword ptr [rbp-32], 0
  jne .L767
  .L763x:
  mov rax, 0
  jmp .L768
  .L767:
  call rt_trap_impossible
  .L768:
  .L764:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor:
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L769:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 22
  jne .L770
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-24]
  mov rax, [rdx+24]
  mov qword ptr [rbp-56], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-64], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-64]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L772
  mov rdx, [rbp-48]
  mov rax, [rdx]
  mov qword ptr [rbp-88], rax
  cmp qword ptr [rbp-88], 0
  jne .L774
  mov rax, [rbp-56]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 0
  jne .L776
  mov rdx, [rbp-96]
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-128], rax
  cmp qword ptr [rbp-128], 0
  jne .L778
  mov rax, 1
  jmp .L779
  .L778:
  mov rax, 0
  .L779:
  jmp .L777
  .L776:
  mov rax, 0
  .L777:
  jmp .L775
  .L774:
  mov rax, 0
  .L775:
  jmp .L773
  .L772:
  mov rax, 0
  .L773:
  jmp .L771
  .L770:
  mov rax, 0
  .L771:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved:
  push rbp
  mov rbp, rsp
  sub rsp, 144
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L780:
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
  je .L781
  mov rax, 1
  jmp .L782x
  .L781:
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
  .L782:
  test rax, rax
  je .L783
  .L782x:
  mov rax, 1
  jmp .L784x
  .L783:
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
  .L784:
  test rax, rax
  je .L785
  .L784x:
  mov rax, 1
  jmp .L786x
  .L785:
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
  .L786:
  test rax, rax
  je .L787
  .L786x:
  mov rax, 1
  jmp .L788
  .L787:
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
  .L788:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk:
  push rbp
  mov rbp, rsp
  sub rsp, 112
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L789:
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
  je .L790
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
  jmp .L791
  .L790:
  mov rax, 0
  .L791:
  test rax, rax
  je .L792
  .L791x:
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
  .L792:
  mov rax, 0
  .L793:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchCopy:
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
  .L794:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 0
  jne .L795
  lea rax, [rip + rt_zero_ctor]
  jmp .L796
  .L795:
  cmp qword ptr [rbp-32], 1
  jne .L797
  .L795x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L799
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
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
  jne .L801
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-120], rax
  cmp qword ptr [rbp-120], 0
  jne .L803
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L805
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
  jne .L807
  mov rdx, [rbp-152]
  mov rax, [rdx+8]
  mov qword ptr [rbp-168], rax
  mov rdx, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-176], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 23
  jne .L809
  mov rdx, [rbp-184]
  mov rax, [rdx+8]
  mov qword ptr [rbp-200], rax
  mov rdx, [rbp-184]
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
  jne .L811
  mov rdx, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-248], rax
  cmp qword ptr [rbp-248], 0
  jne .L813
  mov rax, [rbp-208]
  mov qword ptr [rbp-208], 0
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 1
  jne .L815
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
  jne .L817
  mov rdx, [rbp-280]
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-320], rax
  cmp qword ptr [rbp-320], 1
  jne .L819
  mov rdx, [rbp-312]
  mov rax, [rdx+8]
  mov qword ptr [rbp-328], rax
  mov rdx, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 1
  jne .L821
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-360], rax
  mov rdx, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-384], rax
  cmp qword ptr [rbp-384], 61
  jne .L823
  mov rdx, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 4
  jne .L825
  mov rdx, [rbp-400]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-400]
  mov rax, [rdx+16]
  mov qword ptr [rbp-424], rax
  mov rdx, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-424]
  mov qword ptr [rbp-424], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-448], rax
  cmp qword ptr [rbp-448], 0
  jne .L827
  mov rax, [rbp-432]
  cmp rax, 8
  jne .L829
  mov rdi, [rbp-144]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_switchIndexOk
  test rax, rax
  je .L831
  mov rax, [rbp-144]
  mov qword ptr [rbp-456], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-464]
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
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-488], 0
  mov qword ptr [rbp-496], rax
  call rt_alloc32
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-472]
  mov qword ptr [rbp-472], 0
  mov rdx, [rbp-504]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-496]
  mov qword ptr [rbp-496], 0
  mov rdx, [rbp-504]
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
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-544]
  mov qword ptr [rbp-544], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-552]
  mov rdx, [rbp-560]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-568], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rbp-576]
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
  mov rdx, [rbp-600]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rdx, [rbp-600]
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
  mov rdx, [rbp-616]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rdx, [rbp-616]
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
  mov rdx, [rbp-632]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-632]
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
  mov rdx, [rbp-648]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-640]
  mov qword ptr [rbp-640], 0
  mov rdx, [rbp-648]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-648], 0
  jmp .L832
  .L831:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-656], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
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
  mov rdx, [rbp-688]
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
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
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
  mov rdx, [rbp-728]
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
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-752], 0
  mov qword ptr [rbp-760], rax
  call rt_alloc32
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-736]
  mov qword ptr [rbp-736], 0
  mov rdx, [rbp-768]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-760]
  mov qword ptr [rbp-760], 0
  mov rdx, [rbp-768]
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
  mov rdx, [rbp-824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-808], 0
  mov rdx, [rbp-824]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-816]
  mov rdx, [rbp-824]
  mov qword ptr [rdx+24], rax
  mov rax, rdx
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-832], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 61
  mov rax, [rbp-832]
  mov qword ptr [rbp-832], 0
  mov rdx, [rbp-840]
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
  mov rdx, [rbp-864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-856]
  mov qword ptr [rbp-856], 0
  mov rdx, [rbp-864]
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
  mov rdx, [rbp-880]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-872]
  mov qword ptr [rbp-872], 0
  mov rdx, [rbp-880]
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
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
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
  mov rdx, [rbp-912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-904]
  mov qword ptr [rbp-904], 0
  mov rdx, [rbp-912]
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
  mov rdx, [rbp-928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-920]
  mov qword ptr [rbp-920], 0
  mov rdx, [rbp-928]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L832:
  jmp .L830
  .L829:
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
  mov rdx, [rbp-952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov rdx, [rbp-952]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L830:
  jmp .L828
  .L827:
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
  mov rdx, [rbp-976]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-968]
  mov qword ptr [rbp-968], 0
  mov rdx, [rbp-976]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L828:
  jmp .L826
  .L825:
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
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L826:
  jmp .L824
  .L823:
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
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L824:
  jmp .L822
  .L821:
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
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L822:
  jmp .L820
  .L819:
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
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L820:
  jmp .L818
  .L817:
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
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L818:
  jmp .L816
  .L815:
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
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L816:
  jmp .L814
  .L813:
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
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L814:
  jmp .L812
  .L811:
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
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L812:
  jmp .L810
  .L809:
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
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L810:
  jmp .L808
  .L807:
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
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L808:
  jmp .L806
  .L805:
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
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L806:
  jmp .L804
  .L803:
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
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L804:
  jmp .L802
  .L801:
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
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L802:
  jmp .L800
  .L799:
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
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L800:
  jmp .L798
  .L797:
  call rt_trap_impossible
  .L798:
  .L796:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachableGo:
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
  .L833:
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-48], rax
  cmp qword ptr [rbp-48], 1
  jne .L834
  mov rdx, [rbp-40]
  mov rax, [rdx+8]
  mov qword ptr [rbp-56], rax
  mov rdx, [rbp-40]
  mov qword ptr [rbp-40], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-64], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-80], rax
  cmp qword ptr [rbp-80], 34
  jne .L836
  mov rdx, [rbp-72]
  mov qword ptr [rbp-72], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  test rbx, rbx
  je .L838
  mov rdi, [rip + rt_caf_Hashable_6a959e8f52297980_Core_x36_46_x36_String]
  mov rsi, [rip + rt_caf_Eq_e3b81211eb806eeb_Core_x36_46_x36_String]
  mov rdx, rax
  mov qword ptr [rbp-88], 0
  mov rcx, [rbp-24]
  call vuna_Base_x46_Container_x46_HashMap_x46_member
  mov qword ptr [rbp-96], rax
  mov rdi, rax
  call vuna_Core_x46_not
  jmp .L839
  .L838:
  mov rax, 0
  .L839:
  test rax, rax
  je .L840
  .L839x:
  mov rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L833
  .L840:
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
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L841:
  jmp .L837
  .L836:
  cmp qword ptr [rbp-80], 62
  jne .L842
  .L836x:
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
  mov rdx, [rbp-176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-176], 0
  jmp .L843
  .L842:
  test rbx, rbx
  je .L844
  .L842x:
  mov rbx, 1
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], rax
  mov rax, [rbp-64]
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-32], rax
  jmp .L833
  .L844:
  mov rax, [rbp-56]
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-192], rax
  cmp qword ptr [rbp-192], 35
  jne .L846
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
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-248], 0
  jmp .L847
  .L846:
  cmp qword ptr [rbp-192], 36
  jne .L848
  .L846x:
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
  mov rdx, [rbp-304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov rdx, [rbp-304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-304], 0
  jmp .L849
  .L848:
  cmp qword ptr [rbp-192], 55
  jne .L850
  .L848x:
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
  mov rdx, [rbp-352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-344]
  mov qword ptr [rbp-344], 0
  mov rdx, [rbp-352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-352], 0
  jmp .L851
  .L850:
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
  mov rdx, [rbp-400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, [rbp-400]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L851:
  .L849:
  .L847:
  .L845:
  .L843:
  .L837:
  jmp .L835
  .L834:
  cmp qword ptr [rbp-48], 0
  jne .L852
  .L834x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L853
  .L852:
  call rt_trap_impossible
  .L853:
  .L835:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 256
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L854:
  mov rax, [rbp-16]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 60
  jne .L855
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
  .L855:
  cmp rbx, 18
  jne .L857
  .L855x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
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
  .L857:
  cmp rbx, 37
  jne .L859
  .L857x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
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
  .L859:
  cmp rbx, 35
  jne .L861
  .L859x:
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
  .L861:
  mov rax, [rbp-24]
  .L862:
  .L860:
  .L858:
  .L856:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam864
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam864:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-32], 0
  mov qword ptr [rbp-16], rsi
  mov qword ptr [rbp-24], rdx
  mov rdi, rdx
  mov rsi, [rbp-16]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_addJumpTarget
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets:
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L863:
  lea rax, [rip + vuna_static_vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_jumpTargets_lam864_2]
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
  push rbp
  mov rbp, rsp
  sub rsp, 48
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .p2align 4
  .L865:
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
  push rbp
  mov rbp, rsp
  sub rsp, 16
  mov qword ptr [rbp-8], 0
  .p2align 4
  .L866:
  mov rax, rdi
  cmp rax, -2147483648
  jl .L867
  xor rax, rax
  cmp rdi, 2147483647
  setle al
  jmp .L868
  .L867:
  mov rax, 0
  .L868:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov rbx, rdi
  .L869:
  cmp rbx, 2
  jne .L870
  .L869x:
  mov rax, 1
  mov qword ptr [rbp-24], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-32]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L871
  .L870:
  cmp rbx, 3
  jne .L872
  .L870x:
  mov rax, 2
  mov qword ptr [rbp-40], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-48]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L873
  .L872:
  cmp rbx, 5
  jne .L874
  .L872x:
  mov rax, 4
  mov qword ptr [rbp-56], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-64]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L875
  .L874:
  cmp rbx, 9
  jne .L876
  .L874x:
  mov rax, 8
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  jmp .L877
  .L876:
  lea rax, [rip + rt_zero_ctor]
  .L877:
  .L875:
  .L873:
  .L871:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 80
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L878:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 55
  jne .L879
  mov rax, 1
  jmp .L880
  .L879:
  cmp rbx, 37
  jne .L881
  .L879x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rdx, [rbp-24]
  mov rax, [rdx+16]
  mov rax, 1
  jmp .L882
  .L881:
  cmp rbx, 61
  jne .L883
  .L881x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L884
  .L883:
  cmp rbx, 36
  jne .L885
  .L883x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L886
  .L885:
  cmp rbx, 35
  jne .L887
  .L885x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L888
  .L887:
  cmp rbx, 34
  jne .L889
  .L887x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L890
  .L889:
  mov rax, 0
  .L890:
  .L888:
  .L886:
  .L884:
  .L882:
  .L880:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 128
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L891:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 5
  jne .L892
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L893
  .L892:
  cmp rbx, 1
  jne .L894
  .L892x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 0
  jmp .L895
  .L894:
  cmp rbx, 4
  jne .L896
  .L894x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-64]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L898
  mov rax, 1
  jmp .L899
  .L898:
  mov rdi, [rbp-16]
  mov rsi, [rbp-72]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L899:
  jmp .L897
  .L896:
  cmp rbx, 3
  jne .L900
  .L896x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-88], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-88]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L902
  mov rax, 1
  jmp .L903
  .L902:
  mov rdi, [rbp-16]
  mov rsi, [rbp-96]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L903:
  jmp .L901
  .L900:
  cmp rbx, 2
  jne .L904
  .L900x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-112]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L904:
  test rbx, rbx
  jne .L906
  .L904x:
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
  .L906:
  call rt_trap_impossible
  .L907:
  .L905:
  .L901:
  .L897:
  .L895:
  .L893:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 928
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L908:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 54
  jne .L909
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L909:
  cmp rbx, 42
  jne .L911
  .L909x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-72], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L911:
  cmp rbx, 41
  jne .L913
  .L911x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-80]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L913:
  cmp rbx, 52
  jne .L915
  .L913x:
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
  .L915:
  cmp rbx, 48
  jne .L917
  .L915x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-120], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L917:
  cmp rbx, 51
  jne .L919
  .L917x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-144], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L919:
  cmp rbx, 40
  jne .L921
  .L919x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-160], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L921:
  cmp rbx, 57
  jne .L923
  .L921x:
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
  .L923:
  cmp rbx, 39
  jne .L925
  .L923x:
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
  .L925:
  cmp rbx, 61
  jne .L927
  .L925x:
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
  .L927:
  cmp rbx, 36
  jne .L929
  .L927x:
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
  .L929:
  cmp rbx, 33
  jne .L931
  .L929x:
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
  je .L933
  mov rax, 1
  jmp .L934x
  .L933:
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
  .L934:
  test rax, rax
  je .L935
  .L934x:
  mov rax, 1
  jmp .L936
  .L935:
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
  .L936:
  jmp .L932
  .L931:
  cmp rbx, 32
  jne .L937
  .L931x:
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
  je .L939
  mov rax, 1
  jmp .L940x
  .L939:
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
  .L940:
  test rax, rax
  je .L941
  .L940x:
  mov rax, 1
  jmp .L942
  .L941:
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
  .L942:
  jmp .L938
  .L937:
  cmp rbx, 31
  jne .L943
  .L937x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L945
  mov rax, 1
  jmp .L946
  .L945:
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
  .L946:
  jmp .L944
  .L943:
  cmp rbx, 30
  jne .L947
  .L943x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-368], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L949
  mov rax, 1
  jmp .L950x
  .L949:
  mov rax, [rbp-16]
  mov qword ptr [rbp-376], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rdi, [rbp-376]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L950:
  test rax, rax
  je .L951
  .L950x:
  mov rax, 1
  jmp .L952
  .L951:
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
  .L952:
  jmp .L948
  .L947:
  cmp rbx, 29
  jne .L953
  .L947x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L955
  mov rax, 1
  jmp .L956x
  .L955:
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L956:
  test rax, rax
  je .L957
  .L956x:
  mov rax, 1
  jmp .L958
  .L957:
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
  .L958:
  jmp .L954
  .L953:
  cmp rbx, 28
  jne .L959
  .L953x:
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
  .L959:
  cmp rbx, 27
  jne .L961
  .L959x:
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
  .L961:
  cmp rbx, 25
  jne .L963
  .L961x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-496], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-488]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L965
  mov rax, 1
  jmp .L966
  .L965:
  mov rdi, [rbp-16]
  mov rsi, [rbp-496]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L966:
  jmp .L964
  .L963:
  cmp rbx, 24
  jne .L967
  .L963x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-512], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-520], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-512]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L969
  mov rax, 1
  jmp .L970
  .L969:
  mov rdi, [rbp-16]
  mov rsi, [rbp-520]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L970:
  jmp .L968
  .L967:
  cmp rbx, 23
  jne .L971
  .L967x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-536], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L973
  mov rax, 1
  jmp .L974
  .L973:
  mov rdi, [rbp-16]
  mov rsi, [rbp-536]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L974:
  jmp .L972
  .L971:
  cmp rbx, 22
  jne .L975
  .L971x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov qword ptr [rbp-560], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-552]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L977
  mov rax, 1
  jmp .L978
  .L977:
  mov rdi, [rbp-16]
  mov rsi, [rbp-560]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L978:
  jmp .L976
  .L975:
  cmp rbx, 21
  jne .L979
  .L975x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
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
  je .L981
  mov rax, 1
  jmp .L982
  .L981:
  mov rdi, [rbp-16]
  mov rsi, [rbp-576]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L982:
  jmp .L980
  .L979:
  cmp rbx, 20
  jne .L983
  .L979x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-608], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-608]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L983:
  cmp rbx, 19
  jne .L985
  .L983x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-640], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-640]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L985:
  cmp rbx, 17
  jne .L987
  .L985x:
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
  .L987:
  cmp rbx, 16
  jne .L989
  .L987x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-680], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L989:
  cmp rbx, 15
  jne .L991
  .L989x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-688], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-696], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-688]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L993
  mov rax, 1
  jmp .L994
  .L993:
  mov rdi, [rbp-16]
  mov rsi, [rbp-696]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L994:
  jmp .L992
  .L991:
  cmp rbx, 14
  jne .L995
  .L991x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-704]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L995:
  cmp rbx, 13
  jne .L997
  .L995x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-728], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L997:
  cmp rbx, 11
  jne .L999
  .L997x:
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
  .L999:
  cmp rbx, 10
  jne .L1001
  .L999x:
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
  .L1001:
  cmp rbx, 9
  jne .L1003
  .L1001x:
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
  .L1003:
  cmp rbx, 8
  jne .L1005
  .L1003x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-760]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1005:
  cmp rbx, 7
  jne .L1007
  .L1005x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-776], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-784], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-776]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1009
  mov rax, 1
  jmp .L1010
  .L1009:
  mov rdi, [rbp-16]
  mov rsi, [rbp-784]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1010:
  jmp .L1008
  .L1007:
  cmp rbx, 6
  jne .L1011
  .L1007x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-792]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1013
  mov rax, 1
  jmp .L1014
  .L1013:
  mov rdi, [rbp-16]
  mov rsi, [rbp-800]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1014:
  jmp .L1012
  .L1011:
  cmp rbx, 5
  jne .L1015
  .L1011x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-808]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1017
  mov rax, 1
  jmp .L1018x
  .L1017:
  mov rdi, [rbp-16]
  mov rsi, [rbp-816]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1018:
  test rax, rax
  je .L1019
  .L1018x:
  mov rax, 1
  jmp .L1020
  .L1019:
  mov rax, [rbp-16]
  mov qword ptr [rbp-824], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-832], rax
  mov rdi, [rbp-824]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1020:
  jmp .L1016
  .L1015:
  cmp rbx, 4
  jne .L1021
  .L1015x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-840], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-848], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-840]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1023
  mov rax, 1
  jmp .L1024x
  .L1023:
  mov rdi, [rbp-16]
  mov rsi, [rbp-848]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1024:
  test rax, rax
  je .L1025
  .L1024x:
  mov rax, 1
  jmp .L1026
  .L1025:
  mov rax, [rbp-16]
  mov qword ptr [rbp-856], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-864], rax
  mov rdi, [rbp-856]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1026:
  jmp .L1022
  .L1021:
  cmp rbx, 3
  jne .L1027
  .L1021x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-872], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-872]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1027:
  cmp rbx, 2
  jne .L1029
  .L1027x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-888], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-896], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-888]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  test rax, rax
  je .L1031
  mov rax, 1
  jmp .L1032
  .L1031:
  mov rdi, [rbp-16]
  mov rsi, [rbp-896]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1032:
  jmp .L1030
  .L1029:
  cmp rbx, 1
  jne .L1033
  .L1029x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-912], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1033:
  test rbx, rbx
  jne .L1035
  .L1033x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-928], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_operandReadsReg
  .L1035:
  mov rax, 0
  .L1036:
  .L1034:
  .L1030:
  .L1028:
  .L1022:
  .L1016:
  .L1012:
  .L1008:
  .L1006:
  .L1004:
  .L1002:
  .L1000:
  .L998:
  .L996:
  .L992:
  .L990:
  .L988:
  .L986:
  .L984:
  .L980:
  .L976:
  .L972:
  .L968:
  .L964:
  .L962:
  .L960:
  .L954:
  .L948:
  .L944:
  .L938:
  .L932:
  .L930:
  .L928:
  .L926:
  .L924:
  .L922:
  .L920:
  .L918:
  .L916:
  .L914:
  .L912:
  .L910:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 800
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1037:
  mov rax, [rbp-24]
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 56
  jne .L1038
  mov rax, 1
  jmp .L1039
  .L1038:
  cmp rbx, 28
  jne .L1040
  .L1038x:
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
  .L1040:
  cmp rbx, 30
  jne .L1042
  .L1040x:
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
  je .L1044
  mov rax, 1
  jmp .L1045
  .L1044:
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
  .L1045:
  jmp .L1043
  .L1042:
  cmp rbx, 29
  jne .L1046
  .L1042x:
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
  je .L1048
  mov rax, 1
  jmp .L1049
  .L1048:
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
  .L1049:
  jmp .L1047
  .L1046:
  cmp rbx, 31
  jne .L1050
  .L1046x:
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
  je .L1052
  mov rax, 1
  jmp .L1053
  .L1052:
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
  .L1053:
  jmp .L1051
  .L1050:
  cmp rbx, 39
  jne .L1054
  .L1050x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1055
  .L1054:
  cmp rbx, 38
  jne .L1056
  .L1054x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rax, 1
  jmp .L1057
  .L1056:
  cmp rbx, 33
  jne .L1058
  .L1056x:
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
  je .L1060
  mov rax, 1
  jmp .L1061x
  .L1060:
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
  .L1061:
  test rax, rax
  je .L1062
  .L1061x:
  mov rax, 1
  jmp .L1063
  .L1062:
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
  .L1063:
  jmp .L1059
  .L1058:
  cmp rbx, 32
  jne .L1064
  .L1058x:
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
  je .L1066
  mov rax, 1
  jmp .L1067x
  .L1066:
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
  .L1067:
  test rax, rax
  je .L1068
  .L1067x:
  mov rax, 1
  jmp .L1069
  .L1068:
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
  .L1069:
  jmp .L1065
  .L1064:
  cmp rbx, 5
  jne .L1070
  .L1064x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-392], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  mov rdi, [rbp-392]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1070:
  cmp rbx, 4
  jne .L1072
  .L1070x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-424], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-432], rax
  mov rdi, [rbp-424]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1072:
  cmp rbx, 7
  jne .L1074
  .L1072x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-448], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1074:
  cmp rbx, 6
  jne .L1076
  .L1074x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-464], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1076:
  cmp rbx, 53
  jne .L1078
  .L1076x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-472], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-472]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1078:
  cmp rbx, 43
  jne .L1080
  .L1078x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-488], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-488]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1080:
  cmp rbx, 58
  jne .L1082
  .L1080x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-504], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1082:
  cmp rbx, 27
  jne .L1084
  .L1082x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-512], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1084:
  cmp rbx, 24
  jne .L1086
  .L1084x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-528], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-528]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1086:
  cmp rbx, 26
  jne .L1088
  .L1086x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-552], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1088:
  cmp rbx, 22
  jne .L1090
  .L1088x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-568]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1090:
  cmp rbx, 21
  jne .L1092
  .L1090x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-16]
  mov qword ptr [rbp-600], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-608], rax
  mov rdi, [rbp-600]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1092:
  cmp rbx, 12
  jne .L1094
  .L1092x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-616], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-616]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1094:
  cmp rbx, 17
  jne .L1096
  .L1094x:
  mov rax, [rbp-16]
  mov qword ptr [rbp-632], rax
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-640], rax
  mov rdi, [rbp-632]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1096:
  cmp rbx, 16
  jne .L1098
  .L1096x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-648], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-648]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1098:
  cmp rbx, 52
  jne .L1100
  .L1098x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-664], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1100:
  cmp rbx, 20
  jne .L1102
  .L1100x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-672], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdx, [rbp-32]
  mov rax, [rdx+32]
  mov rdi, [rbp-16]
  mov rsi, [rbp-672]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1102:
  cmp rbx, 19
  jne .L1104
  .L1102x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-704], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdx, [rbp-32]
  mov rax, [rdx+24]
  mov rdi, [rbp-16]
  mov rsi, [rbp-704]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1104:
  cmp rbx, 18
  jne .L1106
  .L1104x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-728], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-728]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1106:
  cmp rbx, 1
  jne .L1108
  .L1106x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-744], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rdi, [rbp-16]
  mov rsi, [rbp-744]
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1108:
  test rbx, rbx
  jne .L1110
  .L1108x:
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-760], rax
  mov rdx, [rbp-32]
  mov rax, [rdx+16]
  mov rax, [rbp-760]
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-784], rax
  cmp qword ptr [rbp-784], 0
  jne .L1112
  mov rdx, [rbp-776]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdi, [rbp-16]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  .L1112:
  mov rax, 0
  .L1113:
  jmp .L1111
  .L1110:
  mov rax, 0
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
  .L1087:
  .L1085:
  .L1083:
  .L1081:
  .L1079:
  .L1077:
  .L1075:
  .L1073:
  .L1071:
  .L1065:
  .L1059:
  .L1057:
  .L1055:
  .L1051:
  .L1047:
  .L1043:
  .L1041:
  .L1039:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1114:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1115
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1117
  mov rax, 0
  jmp .L1118
  .L1117:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1119
  mov rax, 1
  jmp .L1120
  .L1119:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_scratchKilled
  test rax, rax
  je .L1121
  mov rax, 1
  jmp .L1122
  .L1121:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1114
  .L1122:
  .L1120:
  .L1118:
  jmp .L1116
  .L1115:
  cmp qword ptr [rbp-40], 0
  jne .L1123
  .L1115x:
  mov rax, 1
  jmp .L1124
  .L1123:
  call rt_trap_impossible
  .L1124:
  .L1116:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_copyProp:
  push rbp
  mov rbp, rsp
  sub rsp, 400
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-400], 0
  mov qword ptr [rbp-16], rdi
  .L1125:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1126
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1128
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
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
  jne .L1130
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
  jne .L1132
  mov rdx, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-128], rax
  mov rdi, [rbp-104]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCopyScratch
  test rax, rax
  je .L1134
  mov rdi, [rbp-104]
  mov rsi, [rbp-128]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-136], rax
  mov rdi, rax
  mov qword ptr [rbp-136], 0
  call vuna_Core_x46_not
  jmp .L1135
  .L1134:
  mov rax, 0
  .L1135:
  test rax, rax
  je .L1136
  .L1135x:
  mov rax, [rbp-48]
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-152], rax
  cmp qword ptr [rbp-152], 1
  jne .L1138
  mov rdx, [rbp-144]
  mov rax, [rdx+8]
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-168], rax
  mov rdi, [rbp-104]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1140
  mov rdi, [rbp-104]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-176], rax
  mov rdi, rax
  mov qword ptr [rbp-176], 0
  call vuna_Core_x46_not
  jmp .L1141
  .L1140:
  mov rax, 0
  .L1141:
  test rax, rax
  je .L1142
  .L1141x:
  mov rdi, [rbp-128]
  mov rsi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  mov qword ptr [rbp-184], rax
  mov rdi, rax
  mov qword ptr [rbp-184], 0
  call vuna_Core_x46_not
  jmp .L1143
  .L1142:
  mov rax, 0
  .L1143:
  test rax, rax
  je .L1144
  .L1143x:
  mov rdi, [rbp-160]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  mov qword ptr [rbp-192], rax
  mov rdi, rax
  mov qword ptr [rbp-192], 0
  call vuna_Core_x46_not
  jmp .L1145
  .L1144:
  mov rax, 0
  .L1145:
  test rax, rax
  je .L1146
  .L1145x:
  mov rdi, [rbp-104]
  mov rsi, [rbp-168]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regDeadAfter
  jmp .L1147
  .L1146:
  mov rax, 0
  .L1147:
  test rax, rax
  je .L1148
  .L1147x:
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
  je .L1150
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
  mov rdx, [rbp-224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-216]
  mov qword ptr [rbp-216], 0
  mov rdx, [rbp-224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-224], 0
  jmp .L1151
  .L1150:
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
  mov rdx, [rbp-248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-240]
  mov qword ptr [rbp-240], 0
  mov rdx, [rbp-248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1151:
  jmp .L1149
  .L1148:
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
  mov rdx, [rbp-272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-264]
  mov qword ptr [rbp-264], 0
  mov rdx, [rbp-272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1149:
  jmp .L1139
  .L1138:
  cmp qword ptr [rbp-152], 0
  jne .L1152
  .L1138x:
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
  mov rdx, [rbp-296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-288], 0
  mov rdx, [rbp-296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-296], 0
  jmp .L1153
  .L1152:
  call rt_trap_impossible
  .L1153:
  .L1139:
  jmp .L1137
  .L1136:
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
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-312]
  mov qword ptr [rbp-312], 0
  mov rdx, [rbp-320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1137:
  jmp .L1133
  .L1132:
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
  mov rdx, [rbp-344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-336]
  mov qword ptr [rbp-336], 0
  mov rdx, [rbp-344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1133:
  jmp .L1131
  .L1130:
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
  mov rdx, [rbp-368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov rdx, [rbp-368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1131:
  jmp .L1129
  .L1128:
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
  mov rdx, [rbp-392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-384]
  mov qword ptr [rbp-384], 0
  mov rdx, [rbp-392]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1129:
  jmp .L1127
  .L1126:
  cmp qword ptr [rbp-32], 0
  jne .L1154
  .L1126x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1155
  .L1154:
  call rt_trap_impossible
  .L1155:
  .L1127:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter:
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
  .L1156:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1157
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 37
  jne .L1159
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 1
  jne .L1161
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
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
  je .L1163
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
  jmp .L1164
  .L1163:
  mov rax, 0
  .L1164:
  test rax, rax
  je .L1165
  .L1164x:
  mov rax, 1
  jmp .L1166
  .L1165:
  mov rdi, [rbp-104]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isSelfXor
  .L1166:
  jmp .L1162
  .L1161:
  cmp qword ptr [rbp-96], 0
  jne .L1167
  .L1161x:
  mov rax, 0
  jmp .L1168
  .L1167:
  call rt_trap_impossible
  .L1168:
  .L1162:
  jmp .L1160
  .L1159:
  cmp qword ptr [rbp-64], 55
  jne .L1169
  .L1159x:
  mov rax, 0
  jmp .L1170
  .L1169:
  mov rax, [rbp-40]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 22
  jne .L1171
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-176], rax
  mov rdx, [rbp-160]
  mov rax, [rdx+16]
  mov qword ptr [rbp-184], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-192], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-200], rax
  lea rax, [rip + .Llit_27]
  mov qword ptr [rbp-208], rax
  mov rdi, [rbp-200]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1173
  mov rax, [rbp-184]
  mov qword ptr [rbp-184], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-224], rax
  cmp qword ptr [rbp-224], 0
  jne .L1175
  mov rax, [rbp-192]
  mov qword ptr [rbp-192], 0
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-240], rax
  cmp qword ptr [rbp-240], 0
  jne .L1177
  mov rdx, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-264], rax
  cmp qword ptr [rbp-264], 0
  jne .L1179
  mov rax, 1
  jmp .L1180
  .L1179:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-272], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-280], rax
  mov rdi, [rbp-272]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1181
  mov rax, 0
  jmp .L1182
  .L1181:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-288], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-296], rax
  mov rdi, [rbp-288]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1183
  mov rax, 1
  jmp .L1184
  .L1183:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1185
  mov rax, 0
  jmp .L1186
  .L1185:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1156
  .L1186:
  .L1184:
  .L1182:
  .L1180:
  jmp .L1178
  .L1177:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-304], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-312], rax
  mov rdi, [rbp-304]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1187
  mov rax, 0
  jmp .L1188
  .L1187:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-320], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-328], rax
  mov rdi, [rbp-320]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1189
  mov rax, 1
  jmp .L1190
  .L1189:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1191
  mov rax, 0
  jmp .L1192
  .L1191:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1156
  .L1192:
  .L1190:
  .L1188:
  .L1178:
  jmp .L1176
  .L1175:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-336], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-344], rax
  mov rdi, [rbp-336]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1193
  mov rax, 0
  jmp .L1194
  .L1193:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-352], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-360], rax
  mov rdi, [rbp-352]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1195
  mov rax, 1
  jmp .L1196
  .L1195:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1197
  mov rax, 0
  jmp .L1198
  .L1197:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1156
  .L1198:
  .L1196:
  .L1194:
  .L1176:
  jmp .L1174
  .L1173:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-368], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-376], rax
  mov rdi, [rbp-368]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1199
  mov rax, 0
  jmp .L1200
  .L1199:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-384], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-392], rax
  mov rdi, [rbp-384]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1201
  mov rax, 1
  jmp .L1202
  .L1201:
  mov rdi, [rbp-40]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1203
  mov rax, 0
  jmp .L1204
  .L1203:
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1156
  .L1204:
  .L1202:
  .L1200:
  .L1174:
  jmp .L1172
  .L1171:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-400], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-408], rax
  mov rdi, [rbp-400]
  mov rsi, rax
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1205
  mov rax, 0
  jmp .L1206
  .L1205:
  lea rax, [rip + rt_zero_ctor]
  mov qword ptr [rbp-416], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-424], rax
  mov rdi, [rbp-416]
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
  jmp .L1156
  .L1210:
  .L1208:
  .L1206:
  .L1172:
  .L1170:
  .L1160:
  jmp .L1158
  .L1157:
  cmp qword ptr [rbp-32], 0
  jne .L1211
  .L1157x:
  mov rax, 1
  jmp .L1212
  .L1211:
  call rt_trap_impossible
  .L1212:
  .L1158:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupOnce:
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
  .L1213:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1214
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 1
  jne .L1216
  mov rdx, [rbp-56]
  mov rax, [rdx+8]
  mov qword ptr [rbp-72], rax
  mov rdx, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-80], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-96], rax
  cmp qword ptr [rbp-96], 23
  jne .L1218
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-104], rax
  mov rdx, [rbp-88]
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
  jne .L1220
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
  jne .L1222
  mov rdx, [rbp-144]
  mov qword ptr [rbp-144], 0
  mov rax, [rdx+8]
  test rax, rax
  jne .L1224
  mov rax, [rbp-136]
  mov qword ptr [rbp-168], rax
  mov rax, [rbp-136]
  mov qword ptr [rbp-136], 0
  mov qword ptr [rbp-176], rax
  call rt_alloc32
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-168]
  mov qword ptr [rbp-168], 0
  mov rdx, [rbp-184]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rdx, [rbp-184]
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
  mov rdx, [rbp-208]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-200]
  mov qword ptr [rbp-200], 0
  mov rdx, [rbp-208]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-208], 0
  jmp .L1225
  .L1224:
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
  mov rdx, [rbp-232]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-224]
  mov qword ptr [rbp-224], 0
  mov rdx, [rbp-232]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1225:
  jmp .L1223
  .L1222:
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
  mov rdx, [rbp-256]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rdx, [rbp-256]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1223:
  jmp .L1221
  .L1220:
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
  mov rdx, [rbp-280]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-272]
  mov qword ptr [rbp-272], 0
  mov rdx, [rbp-280]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1221:
  jmp .L1219
  .L1218:
  cmp qword ptr [rbp-96], 0
  jne .L1226
  .L1218x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-288], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-296], rax
  mov rax, [rbp-288]
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-312], rax
  cmp qword ptr [rbp-312], 0
  jne .L1228
  mov rdx, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-336], rax
  cmp qword ptr [rbp-336], 0
  jne .L1230
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-352], rax
  cmp qword ptr [rbp-352], 0
  jne .L1232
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
  cmp qword ptr [rbp-376], 25
  jne .L1234
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-384], rax
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-392], rax
  mov rdx, [rbp-384]
  mov rax, [rdx]
  mov qword ptr [rbp-408], rax
  cmp qword ptr [rbp-408], 0
  jne .L1236
  mov rax, [rbp-392]
  mov qword ptr [rbp-392], 0
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-424], rax
  cmp qword ptr [rbp-424], 0
  jne .L1238
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
  test rax, rax
  je .L1240
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  jmp .L1241
  .L1240:
  mov rax, 0
  .L1241:
  test rax, rax
  je .L1242
  .L1241x:
  mov rax, [rbp-360]
  mov qword ptr [rbp-432], rax
  mov rax, [rbp-360]
  mov qword ptr [rbp-360], 0
  mov qword ptr [rbp-440], rax
  call rt_alloc32
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 25
  mov rax, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rdx, [rbp-448]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-440]
  mov qword ptr [rbp-440], 0
  mov rdx, [rbp-448]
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
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-464]
  mov qword ptr [rbp-464], 0
  mov rdx, [rbp-472]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  jmp .L1243
  .L1242:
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
  mov rdx, [rbp-496]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-488]
  mov qword ptr [rbp-488], 0
  mov rdx, [rbp-496]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1243:
  jmp .L1239
  .L1238:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1244
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1244:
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
  mov rdx, [rbp-520]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-512]
  mov qword ptr [rbp-512], 0
  mov rdx, [rbp-520]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1245:
  .L1239:
  jmp .L1237
  .L1236:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1246
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1246:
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
  mov rdx, [rbp-544]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-536]
  mov qword ptr [rbp-536], 0
  mov rdx, [rbp-544]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1247:
  .L1237:
  jmp .L1235
  .L1234:
  cmp qword ptr [rbp-376], 23
  jne .L1248
  .L1234x:
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-552], rax
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-560], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-576], rax
  cmp qword ptr [rbp-576], 0
  jne .L1250
  mov rdx, [rbp-568]
  mov qword ptr [rbp-568], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 0
  jne .L1252
  mov rax, [rbp-560]
  mov qword ptr [rbp-560], 0
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-616], rax
  cmp qword ptr [rbp-616], 1
  jne .L1254
  mov rdx, [rbp-608]
  mov qword ptr [rbp-608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-624], rax
  mov rdi, [rbp-360]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isCalleeSaved
  test rax, rax
  je .L1256
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  jmp .L1257
  .L1256:
  mov rax, 0
  .L1257:
  test rax, rax
  je .L1258
  .L1257x:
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
  mov rdx, [rbp-640]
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
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-664], 0
  mov qword ptr [rbp-672], rax
  call rt_alloc32
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-648]
  mov qword ptr [rbp-648], 0
  mov rdx, [rbp-680]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-672]
  mov qword ptr [rbp-672], 0
  mov rdx, [rbp-680]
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
  mov rdx, [rbp-704]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-696]
  mov qword ptr [rbp-696], 0
  mov rdx, [rbp-704]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-704], 0
  jmp .L1259
  .L1258:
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
  mov rdx, [rbp-728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-720]
  mov qword ptr [rbp-720], 0
  mov rdx, [rbp-728]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1259:
  jmp .L1255
  .L1254:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1260
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1260:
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
  mov rdx, [rbp-752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-744]
  mov qword ptr [rbp-744], 0
  mov rdx, [rbp-752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1261:
  .L1255:
  jmp .L1253
  .L1252:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1262
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1262:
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
  mov rdx, [rbp-776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-768]
  mov qword ptr [rbp-768], 0
  mov rdx, [rbp-776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1263:
  .L1253:
  jmp .L1251
  .L1250:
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
  jmp .L1213
  .L1264:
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
  mov rdx, [rbp-800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-792]
  mov qword ptr [rbp-792], 0
  mov rdx, [rbp-800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1265:
  .L1251:
  jmp .L1249
  .L1248:
  cmp qword ptr [rbp-376], 22
  jne .L1266
  .L1248x:
  mov rdx, [rbp-368]
  mov rax, [rdx+8]
  mov qword ptr [rbp-808], rax
  mov rdx, [rbp-368]
  mov rax, [rdx+16]
  mov qword ptr [rbp-816], rax
  mov rdx, [rbp-368]
  mov qword ptr [rbp-368], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-824], rax
  mov rax, [rbp-808]
  mov qword ptr [rbp-832], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-840], rax
  mov rdi, [rbp-832]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1268
  mov rax, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 1
  jne .L1270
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
  je .L1272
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
  mov rdx, [rbp-896]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov rdx, [rbp-896]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-896], 0
  jmp .L1273
  .L1272:
  mov rdi, [rbp-864]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-912], rax
  cmp qword ptr [rbp-912], 1
  jne .L1274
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
  jne .L1276
  mov rdx, [rbp-928]
  mov rax, [rdx+8]
  mov qword ptr [rbp-944], rax
  mov rdx, [rbp-928]
  mov qword ptr [rbp-928], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-952], rax
  mov rax, [rbp-944]
  mov qword ptr [rbp-944], 0
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-968], rax
  cmp qword ptr [rbp-968], 22
  jne .L1278
  mov rdx, [rbp-960]
  mov rax, [rdx+8]
  mov qword ptr [rbp-976], rax
  mov rdx, [rbp-960]
  mov rax, [rdx+16]
  mov qword ptr [rbp-984], rax
  mov rdx, [rbp-960]
  mov qword ptr [rbp-960], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-992], rax
  mov rax, [rbp-976]
  mov qword ptr [rbp-976], 0
  mov qword ptr [rbp-1000], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-1008], rax
  mov rdi, [rbp-1000]
  mov qword ptr [rbp-1000], 0
  mov rsi, rax
  mov qword ptr [rbp-1008], 0
  call rt_str_eq
  test rax, rax
  je .L1280
  mov rax, [rbp-992]
  mov qword ptr [rbp-992], 0
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-1024], rax
  cmp qword ptr [rbp-1024], 1
  jne .L1282
  mov rdx, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1032], rax
  mov rdi, [rbp-984]
  mov qword ptr [rbp-984], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1284
  mov rdi, [rbp-1032]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1285
  .L1284:
  mov rax, 0
  .L1285:
  test rax, rax
  je .L1286
  .L1285x:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1048]
  mov qword ptr [rbp-1048], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1056]
  mov qword ptr [rbp-1056], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1064]
  mov rdx, [rbp-1072]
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
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1096], 0
  jmp .L1287
  .L1286:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-1104]
  mov qword ptr [rbp-1104], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1120]
  mov qword ptr [rbp-1120], 0
  mov rdx, [rbp-1136]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1128]
  mov rdx, [rbp-1136]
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
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1152]
  mov qword ptr [rbp-1152], 0
  mov rdx, [rbp-1160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1287:
  jmp .L1283
  .L1282:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-1168]
  mov qword ptr [rbp-1168], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1176]
  mov qword ptr [rbp-1176], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1192]
  mov rdx, [rbp-1200]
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
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1216]
  mov qword ptr [rbp-1216], 0
  mov rdx, [rbp-1224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1283:
  jmp .L1281
  .L1280:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1240]
  mov qword ptr [rbp-1240], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rdx, [rbp-1264]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1256]
  mov rdx, [rbp-1264]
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
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1280]
  mov qword ptr [rbp-1280], 0
  mov rdx, [rbp-1288]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1281:
  jmp .L1279
  .L1278:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-1296]
  mov qword ptr [rbp-1296], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1304]
  mov qword ptr [rbp-1304], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1328]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1320]
  mov rdx, [rbp-1328]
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
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1344]
  mov qword ptr [rbp-1344], 0
  mov rdx, [rbp-1352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1279:
  jmp .L1277
  .L1276:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1368]
  mov qword ptr [rbp-1368], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-1376]
  mov qword ptr [rbp-1376], 0
  mov rdx, [rbp-1392]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-1384]
  mov rdx, [rbp-1392]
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
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1408]
  mov qword ptr [rbp-1408], 0
  mov rdx, [rbp-1416]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1277:
  jmp .L1275
  .L1274:
  cmp qword ptr [rbp-912], 0
  jne .L1288
  .L1274x:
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
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1432]
  mov qword ptr [rbp-1432], 0
  mov rdx, [rbp-1440]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1440], 0
  jmp .L1289
  .L1288:
  call rt_trap_impossible
  .L1289:
  .L1275:
  .L1273:
  jmp .L1271
  .L1270:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1290
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1290:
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
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1456]
  mov qword ptr [rbp-1456], 0
  mov rdx, [rbp-1464]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1291:
  .L1271:
  jmp .L1269
  .L1268:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1292
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1292:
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
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1480]
  mov qword ptr [rbp-1480], 0
  mov rdx, [rbp-1488]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1293:
  .L1269:
  jmp .L1267
  .L1266:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-360]
  mov qword ptr [rbp-360], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1294
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1294:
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
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1504]
  mov qword ptr [rbp-1504], 0
  mov rdx, [rbp-1512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1295:
  .L1267:
  .L1249:
  .L1235:
  jmp .L1233
  .L1232:
  cmp qword ptr [rbp-352], 2
  jne .L1296
  .L1232x:
  mov rdx, [rbp-344]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1520], rax
  mov rdx, [rbp-344]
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
  jne .L1298
  mov rdx, [rbp-1536]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1552], rax
  mov rdx, [rbp-1536]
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
  jne .L1300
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
  jne .L1302
  mov rdx, [rbp-1592]
  mov qword ptr [rbp-1592], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1624], rax
  cmp qword ptr [rbp-1624], 0
  jne .L1304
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
  je .L1306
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
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1656]
  mov qword ptr [rbp-1656], 0
  mov rdx, [rbp-1664]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1664], 0
  jmp .L1307
  .L1306:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  test rax, rax
  je .L1308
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
  mov rdx, [rbp-1680]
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
  mov rdx, [rbp-1712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1704]
  mov rdx, [rbp-1712]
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
  mov rdx, [rbp-1728]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1720]
  mov qword ptr [rbp-1720], 0
  mov rdx, [rbp-1728]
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
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1744]
  mov qword ptr [rbp-1744], 0
  mov rdx, [rbp-1752]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1752], 0
  jmp .L1309
  .L1308:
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
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1768]
  mov qword ptr [rbp-1768], 0
  mov rdx, [rbp-1776]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1309:
  .L1307:
  jmp .L1305
  .L1304:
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
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1792]
  mov qword ptr [rbp-1792], 0
  mov rdx, [rbp-1800]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1305:
  jmp .L1303
  .L1302:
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
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1816]
  mov qword ptr [rbp-1816], 0
  mov rdx, [rbp-1824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1303:
  jmp .L1301
  .L1300:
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
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1840]
  mov qword ptr [rbp-1840], 0
  mov rdx, [rbp-1848]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1301:
  jmp .L1299
  .L1298:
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
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1864]
  mov qword ptr [rbp-1864], 0
  mov rdx, [rbp-1872]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1299:
  jmp .L1297
  .L1296:
  cmp qword ptr [rbp-352], 1
  jne .L1310
  .L1296x:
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
  jne .L1312
  mov rdx, [rbp-1888]
  mov rax, [rdx+8]
  mov qword ptr [rbp-1904], rax
  mov rdx, [rbp-1888]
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
  jne .L1314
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
  jne .L1316
  mov rdx, [rbp-1944]
  mov qword ptr [rbp-1944], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-1976], rax
  cmp qword ptr [rbp-1976], 0
  jne .L1318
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
  je .L1320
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
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2008]
  mov qword ptr [rbp-2008], 0
  mov rdx, [rbp-2016]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2016], 0
  jmp .L1321
  .L1320:
  mov rdi, [rbp-80]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_raxSafeAfter
  test rax, rax
  je .L1322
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
  mov rdx, [rbp-2032]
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
  mov rdx, [rbp-2056]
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
  mov rdx, [rbp-2072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2064]
  mov qword ptr [rbp-2064], 0
  mov rdx, [rbp-2072]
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
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2088]
  mov qword ptr [rbp-2088], 0
  mov rdx, [rbp-2096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2096], 0
  jmp .L1323
  .L1322:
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
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2112]
  mov qword ptr [rbp-2112], 0
  mov rdx, [rbp-2120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1323:
  .L1321:
  jmp .L1319
  .L1318:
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
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2136]
  mov qword ptr [rbp-2136], 0
  mov rdx, [rbp-2144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1319:
  jmp .L1317
  .L1316:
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
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2160]
  mov qword ptr [rbp-2160], 0
  mov rdx, [rbp-2168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1317:
  jmp .L1315
  .L1314:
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
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2184]
  mov qword ptr [rbp-2184], 0
  mov rdx, [rbp-2192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1315:
  jmp .L1313
  .L1312:
  cmp qword ptr [rbp-1896], 22
  jne .L1324
  .L1312x:
  mov rdx, [rbp-1888]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2200], rax
  mov rdx, [rbp-1888]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2208], rax
  mov rdx, [rbp-1888]
  mov qword ptr [rbp-1888], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2216], rax
  mov rax, [rbp-2200]
  mov qword ptr [rbp-2200], 0
  mov qword ptr [rbp-2224], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-2232], rax
  mov rdi, [rbp-2224]
  mov qword ptr [rbp-2224], 0
  mov rsi, rax
  mov qword ptr [rbp-2232], 0
  call rt_str_eq
  test rax, rax
  je .L1326
  mov rax, [rbp-2216]
  mov qword ptr [rbp-2216], 0
  mov qword ptr [rbp-2240], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2248], rax
  cmp qword ptr [rbp-2248], 0
  jne .L1328
  mov rdx, [rbp-2240]
  mov qword ptr [rbp-2240], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2256], rax
  mov rdi, rax
  mov qword ptr [rbp-2256], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1330
  mov rdi, [rbp-2208]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-2264], rax
  mov rdi, rax
  mov qword ptr [rbp-2264], 0
  call vuna_Core_x46_not
  jmp .L1331
  .L1330:
  mov rax, 0
  .L1331:
  test rax, rax
  je .L1332
  .L1331x:
  xor rax, rax
  mov r11, [rbp-1880]
  mov r10, 4294967295
  cmp r11, r10
  sete al
  jmp .L1333
  .L1332:
  mov rax, 0
  .L1333:
  test rax, rax
  je .L1334
  .L1333x:
  mov rax, [rbp-2208]
  mov qword ptr [rbp-2208], 0
  mov qword ptr [rbp-2272], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-2280], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-2272]
  mov qword ptr [rbp-2272], 0
  mov rdx, [rbp-2280]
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
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2296]
  mov qword ptr [rbp-2296], 0
  mov rdx, [rbp-2304]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2304], 0
  jmp .L1335
  .L1334:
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
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2320]
  mov qword ptr [rbp-2320], 0
  mov rdx, [rbp-2328]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1335:
  jmp .L1329
  .L1328:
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
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2344]
  mov qword ptr [rbp-2344], 0
  mov rdx, [rbp-2352]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1329:
  jmp .L1327
  .L1326:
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
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2368]
  mov qword ptr [rbp-2368], 0
  mov rdx, [rbp-2376]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1327:
  jmp .L1325
  .L1324:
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
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2392]
  mov qword ptr [rbp-2392], 0
  mov rdx, [rbp-2400]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1325:
  .L1313:
  jmp .L1311
  .L1310:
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
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2416]
  mov qword ptr [rbp-2416], 0
  mov rdx, [rbp-2424]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1311:
  .L1297:
  .L1233:
  jmp .L1231
  .L1230:
  mov rax, [rbp-296]
  mov qword ptr [rbp-296], 0
  mov qword ptr [rbp-2432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2440], rax
  cmp qword ptr [rbp-2440], 0
  jne .L1336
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
  cmp qword ptr [rbp-2464], 22
  jne .L1338
  mov rdx, [rbp-2456]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2472], rax
  mov rdx, [rbp-2456]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2480], rax
  mov rdx, [rbp-2456]
  mov qword ptr [rbp-2456], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2488], rax
  mov rax, [rbp-2472]
  mov qword ptr [rbp-2496], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-2504], rax
  mov rdi, [rbp-2496]
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1340
  mov rax, [rbp-2488]
  mov qword ptr [rbp-2488], 0
  mov qword ptr [rbp-2512], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2520], rax
  cmp qword ptr [rbp-2520], 1
  jne .L1342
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
  je .L1344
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
  mov rdx, [rbp-2560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2552]
  mov qword ptr [rbp-2552], 0
  mov rdx, [rbp-2560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2560], 0
  jmp .L1345
  .L1344:
  mov rdi, [rbp-2528]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-2568], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2576], rax
  cmp qword ptr [rbp-2576], 1
  jne .L1346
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
  jne .L1348
  mov rdx, [rbp-2592]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2608], rax
  mov rdx, [rbp-2592]
  mov qword ptr [rbp-2592], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-2616], rax
  mov rax, [rbp-2608]
  mov qword ptr [rbp-2608], 0
  mov qword ptr [rbp-2624], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2632], rax
  cmp qword ptr [rbp-2632], 22
  jne .L1350
  mov rdx, [rbp-2624]
  mov rax, [rdx+8]
  mov qword ptr [rbp-2640], rax
  mov rdx, [rbp-2624]
  mov rax, [rdx+16]
  mov qword ptr [rbp-2648], rax
  mov rdx, [rbp-2624]
  mov qword ptr [rbp-2624], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-2656], rax
  mov rax, [rbp-2640]
  mov qword ptr [rbp-2640], 0
  mov qword ptr [rbp-2664], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-2672], rax
  mov rdi, [rbp-2664]
  mov qword ptr [rbp-2664], 0
  mov rsi, rax
  mov qword ptr [rbp-2672], 0
  call rt_str_eq
  test rax, rax
  je .L1352
  mov rax, [rbp-2656]
  mov qword ptr [rbp-2656], 0
  mov qword ptr [rbp-2680], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-2688], rax
  cmp qword ptr [rbp-2688], 1
  jne .L1354
  mov rdx, [rbp-2680]
  mov qword ptr [rbp-2680], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-2696], rax
  mov rdi, [rbp-2648]
  mov qword ptr [rbp-2648], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1356
  mov rdi, [rbp-2696]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1357
  .L1356:
  mov rax, 0
  .L1357:
  test rax, rax
  je .L1358
  .L1357x:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-2704]
  mov qword ptr [rbp-2704], 0
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2712]
  mov qword ptr [rbp-2712], 0
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2720]
  mov qword ptr [rbp-2720], 0
  mov rdx, [rbp-2736]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2728]
  mov rdx, [rbp-2736]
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
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2752]
  mov qword ptr [rbp-2752], 0
  mov rdx, [rbp-2760]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-2760], 0
  jmp .L1359
  .L1358:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-2768]
  mov qword ptr [rbp-2768], 0
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2776]
  mov qword ptr [rbp-2776], 0
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2784]
  mov qword ptr [rbp-2784], 0
  mov rdx, [rbp-2800]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2792]
  mov rdx, [rbp-2800]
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
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2816]
  mov qword ptr [rbp-2816], 0
  mov rdx, [rbp-2824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1359:
  jmp .L1355
  .L1354:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-2832]
  mov qword ptr [rbp-2832], 0
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2840]
  mov qword ptr [rbp-2840], 0
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2848]
  mov qword ptr [rbp-2848], 0
  mov rdx, [rbp-2864]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2856]
  mov rdx, [rbp-2864]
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
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2880]
  mov qword ptr [rbp-2880], 0
  mov rdx, [rbp-2888]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1355:
  jmp .L1353
  .L1352:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-2896]
  mov qword ptr [rbp-2896], 0
  mov rdx, [rbp-2928]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2904]
  mov qword ptr [rbp-2904], 0
  mov rdx, [rbp-2928]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2912]
  mov qword ptr [rbp-2912], 0
  mov rdx, [rbp-2928]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2920]
  mov rdx, [rbp-2928]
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
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2944]
  mov qword ptr [rbp-2944], 0
  mov rdx, [rbp-2952]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1353:
  jmp .L1351
  .L1350:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-2960]
  mov qword ptr [rbp-2960], 0
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-2968]
  mov qword ptr [rbp-2968], 0
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-2976]
  mov qword ptr [rbp-2976], 0
  mov rdx, [rbp-2992]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-2984]
  mov rdx, [rbp-2992]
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
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3008]
  mov qword ptr [rbp-3008], 0
  mov rdx, [rbp-3016]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1351:
  jmp .L1349
  .L1348:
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-3024]
  mov qword ptr [rbp-3024], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3032]
  mov qword ptr [rbp-3032], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3040]
  mov qword ptr [rbp-3040], 0
  mov rdx, [rbp-3056]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3048]
  mov rdx, [rbp-3056]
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
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3072]
  mov qword ptr [rbp-3072], 0
  mov rdx, [rbp-3080]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1349:
  jmp .L1347
  .L1346:
  cmp qword ptr [rbp-2576], 0
  jne .L1360
  .L1346x:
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
  mov rdx, [rbp-3104]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3096]
  mov qword ptr [rbp-3096], 0
  mov rdx, [rbp-3104]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3104], 0
  jmp .L1361
  .L1360:
  call rt_trap_impossible
  .L1361:
  .L1347:
  .L1345:
  jmp .L1343
  .L1342:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1362
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1362:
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
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3120]
  mov qword ptr [rbp-3120], 0
  mov rdx, [rbp-3128]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1363:
  .L1343:
  jmp .L1341
  .L1340:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1364
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1364:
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
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3144]
  mov qword ptr [rbp-3144], 0
  mov rdx, [rbp-3152]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1365:
  .L1341:
  jmp .L1339
  .L1338:
  mov rdi, [rbp-320]
  mov qword ptr [rbp-320], 0
  mov rsi, [rbp-2448]
  mov qword ptr [rbp-2448], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1366
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1213
  .L1366:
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
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3168]
  mov qword ptr [rbp-3168], 0
  mov rdx, [rbp-3176]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1367:
  .L1339:
  jmp .L1337
  .L1336:
  cmp qword ptr [rbp-2440], 1
  jne .L1368
  .L1336x:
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
  cmp qword ptr [rbp-3200], 22
  jne .L1370
  mov rdx, [rbp-3192]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3208], rax
  mov rdx, [rbp-3192]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3216], rax
  mov rdx, [rbp-3192]
  mov qword ptr [rbp-3192], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3224], rax
  mov rax, [rbp-3208]
  mov qword ptr [rbp-3208], 0
  mov qword ptr [rbp-3232], rax
  lea rax, [rip + .Llit_31]
  mov qword ptr [rbp-3240], rax
  mov rdi, [rbp-3232]
  mov qword ptr [rbp-3232], 0
  mov rsi, rax
  mov qword ptr [rbp-3240], 0
  call rt_str_eq
  test rax, rax
  je .L1372
  mov rax, [rbp-3224]
  mov qword ptr [rbp-3224], 0
  mov qword ptr [rbp-3248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3256], rax
  cmp qword ptr [rbp-3256], 0
  jne .L1374
  mov rdx, [rbp-3248]
  mov qword ptr [rbp-3248], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3264], rax
  mov rdi, rax
  mov qword ptr [rbp-3264], 0
  mov rsi, [rbp-320]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1376
  mov rdi, [rbp-3216]
  mov rsi, [rbp-320]
  mov qword ptr [rbp-320], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-3272], rax
  mov rdi, rax
  mov qword ptr [rbp-3272], 0
  call vuna_Core_x46_not
  jmp .L1377
  .L1376:
  mov rax, 0
  .L1377:
  test rax, rax
  je .L1378
  .L1377x:
  xor rax, rax
  mov r11, [rbp-3184]
  mov r10, 4294967295
  cmp r11, r10
  sete al
  jmp .L1379
  .L1378:
  mov rax, 0
  .L1379:
  test rax, rax
  je .L1380
  .L1379x:
  mov rax, [rbp-3216]
  mov qword ptr [rbp-3216], 0
  mov qword ptr [rbp-3280], rax
  call rt_alloc32
  mov qword ptr [rax+16], 0
  mov qword ptr [rbp-3288], rax
  mov rdx, rax
  mov qword ptr [rdx], 52
  mov rax, [rbp-3280]
  mov qword ptr [rbp-3280], 0
  mov rdx, [rbp-3288]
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
  mov rdx, [rbp-3312]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3304]
  mov qword ptr [rbp-3304], 0
  mov rdx, [rbp-3312]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3312], 0
  jmp .L1381
  .L1380:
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
  mov rdx, [rbp-3336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3328]
  mov qword ptr [rbp-3328], 0
  mov rdx, [rbp-3336]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1381:
  jmp .L1375
  .L1374:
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
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3352]
  mov qword ptr [rbp-3352], 0
  mov rdx, [rbp-3360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1375:
  jmp .L1373
  .L1372:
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
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3376]
  mov qword ptr [rbp-3376], 0
  mov rdx, [rbp-3384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1373:
  jmp .L1371
  .L1370:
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
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3400]
  mov qword ptr [rbp-3400], 0
  mov rdx, [rbp-3408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1371:
  jmp .L1369
  .L1368:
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
  mov rdx, [rbp-3432]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3424]
  mov qword ptr [rbp-3424], 0
  mov rdx, [rbp-3432]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1369:
  .L1337:
  .L1231:
  jmp .L1229
  .L1228:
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
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3448]
  mov qword ptr [rbp-3448], 0
  mov rdx, [rbp-3456]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1229:
  jmp .L1227
  .L1226:
  cmp qword ptr [rbp-96], 22
  jne .L1382
  .L1226x:
  mov rdx, [rbp-88]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3464], rax
  mov rdx, [rbp-88]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3472], rax
  mov rdx, [rbp-88]
  mov qword ptr [rbp-88], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3480], rax
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3488], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-3496], rax
  mov rdi, [rbp-3488]
  mov qword ptr [rbp-3488], 0
  mov rsi, rax
  mov qword ptr [rbp-3496], 0
  call rt_str_eq
  test rax, rax
  je .L1384
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-3504], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3512], rax
  cmp qword ptr [rbp-3512], 1
  jne .L1386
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
  cmp qword ptr [rbp-3536], 22
  jne .L1388
  mov rdx, [rbp-3528]
  mov rax, [rdx+8]
  mov qword ptr [rbp-3544], rax
  mov rdx, [rbp-3528]
  mov rax, [rdx+16]
  mov qword ptr [rbp-3552], rax
  mov rdx, [rbp-3528]
  mov qword ptr [rbp-3528], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-3560], rax
  mov rax, [rbp-3544]
  mov qword ptr [rbp-3544], 0
  mov qword ptr [rbp-3568], rax
  lea rax, [rip + .Llit_36]
  mov qword ptr [rbp-3576], rax
  mov rdi, [rbp-3568]
  mov qword ptr [rbp-3568], 0
  mov rsi, rax
  mov qword ptr [rbp-3576], 0
  call rt_str_eq
  test rax, rax
  je .L1390
  mov rax, [rbp-3560]
  mov qword ptr [rbp-3560], 0
  mov qword ptr [rbp-3584], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3592], rax
  cmp qword ptr [rbp-3592], 1
  jne .L1392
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
  jne .L1394
  mov rdx, [rbp-3608]
  mov qword ptr [rbp-3608], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3624], rax
  mov rdi, [rbp-3472]
  mov rsi, [rbp-3552]
  mov qword ptr [rbp-3552], 0
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1396
  mov rdi, [rbp-3600]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_immFits32
  jmp .L1397
  .L1396:
  mov rax, 0
  .L1397:
  test rax, rax
  je .L1398
  .L1397x:
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3632], rax
  mov rax, [rbp-3472]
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-3632]
  mov qword ptr [rbp-3632], 0
  mov rdx, [rbp-3664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3640]
  mov qword ptr [rbp-3640], 0
  mov rdx, [rbp-3664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3648]
  mov qword ptr [rbp-3648], 0
  mov rdx, [rbp-3664]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3656]
  mov rdx, [rbp-3664]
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
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3680]
  mov qword ptr [rbp-3680], 0
  mov rdx, [rbp-3688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3688], 0
  jmp .L1399
  .L1398:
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
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3704]
  mov qword ptr [rbp-3704], 0
  mov rdx, [rbp-3712]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1399:
  jmp .L1395
  .L1394:
  cmp qword ptr [rbp-3616], 0
  jne .L1400
  .L1394x:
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
  mov rdx, [rbp-3736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3728]
  mov qword ptr [rbp-3728], 0
  mov rdx, [rbp-3736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3736], 0
  jmp .L1401
  .L1400:
  call rt_trap_impossible
  .L1401:
  .L1395:
  jmp .L1393
  .L1392:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3744], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3752], rax
  cmp qword ptr [rbp-3752], 1
  jne .L1402
  mov rdx, [rbp-3744]
  mov qword ptr [rbp-3744], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3760], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3768], rax
  mov rax, [rbp-3472]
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-3768]
  mov qword ptr [rbp-3768], 0
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3776]
  mov qword ptr [rbp-3776], 0
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3784]
  mov qword ptr [rbp-3784], 0
  mov rdx, [rbp-3800]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3792]
  mov rdx, [rbp-3800]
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
  mov rdx, [rbp-3824]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3816]
  mov qword ptr [rbp-3816], 0
  mov rdx, [rbp-3824]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3824], 0
  jmp .L1403
  .L1402:
  cmp qword ptr [rbp-3752], 0
  jne .L1404
  .L1402x:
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
  mov rdx, [rbp-3848]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3840]
  mov qword ptr [rbp-3840], 0
  mov rdx, [rbp-3848]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3848], 0
  jmp .L1405
  .L1404:
  call rt_trap_impossible
  .L1405:
  .L1403:
  .L1393:
  jmp .L1391
  .L1390:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3856], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3864], rax
  cmp qword ptr [rbp-3864], 1
  jne .L1406
  mov rdx, [rbp-3856]
  mov qword ptr [rbp-3856], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3872], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3880], rax
  mov rax, [rbp-3472]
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-3880]
  mov qword ptr [rbp-3880], 0
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3888]
  mov qword ptr [rbp-3888], 0
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-3896]
  mov qword ptr [rbp-3896], 0
  mov rdx, [rbp-3912]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-3904]
  mov rdx, [rbp-3912]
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
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3928]
  mov qword ptr [rbp-3928], 0
  mov rdx, [rbp-3936]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3936], 0
  jmp .L1407
  .L1406:
  cmp qword ptr [rbp-3864], 0
  jne .L1408
  .L1406x:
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
  mov rdx, [rbp-3960]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-3952]
  mov qword ptr [rbp-3952], 0
  mov rdx, [rbp-3960]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-3960], 0
  jmp .L1409
  .L1408:
  call rt_trap_impossible
  .L1409:
  .L1407:
  .L1391:
  jmp .L1389
  .L1388:
  mov rdi, [rbp-3520]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_leaScaleOf
  mov qword ptr [rbp-3968], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-3976], rax
  cmp qword ptr [rbp-3976], 1
  jne .L1410
  mov rdx, [rbp-3968]
  mov qword ptr [rbp-3968], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-3984], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-3992], rax
  mov rax, [rbp-3472]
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-3992]
  mov qword ptr [rbp-3992], 0
  mov rdx, [rbp-4024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4000]
  mov qword ptr [rbp-4000], 0
  mov rdx, [rbp-4024]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4008]
  mov qword ptr [rbp-4008], 0
  mov rdx, [rbp-4024]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4016]
  mov rdx, [rbp-4024]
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
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4040]
  mov qword ptr [rbp-4040], 0
  mov rdx, [rbp-4048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4048], 0
  jmp .L1411
  .L1410:
  cmp qword ptr [rbp-3976], 0
  jne .L1412
  .L1410x:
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
  mov rdx, [rbp-4072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4064]
  mov qword ptr [rbp-4064], 0
  mov rdx, [rbp-4072]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4072], 0
  jmp .L1413
  .L1412:
  call rt_trap_impossible
  .L1413:
  .L1411:
  .L1389:
  jmp .L1387
  .L1386:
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
  mov rdx, [rbp-4096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4088]
  mov qword ptr [rbp-4088], 0
  mov rdx, [rbp-4096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1387:
  jmp .L1385
  .L1384:
  mov rax, [rbp-3464]
  mov qword ptr [rbp-3464], 0
  mov qword ptr [rbp-4104], rax
  lea rax, [rip + .Llit_33]
  mov qword ptr [rbp-4112], rax
  mov rdi, [rbp-4104]
  mov qword ptr [rbp-4104], 0
  mov rsi, rax
  mov qword ptr [rbp-4112], 0
  call rt_str_eq
  test rax, rax
  je .L1414
  mov rax, [rbp-3480]
  mov qword ptr [rbp-3480], 0
  mov qword ptr [rbp-4120], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-4128], rax
  cmp qword ptr [rbp-4128], 1
  jne .L1416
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
  jne .L1418
  mov rdx, [rbp-4144]
  mov qword ptr [rbp-4144], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-4160], rax
  mov rax, [rbp-3472]
  mov qword ptr [rbp-4168], rax
  mov rax, [rbp-3472]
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
  mov qword ptr [rdx], 20
  mov rax, [rbp-4168]
  mov qword ptr [rbp-4168], 0
  mov rdx, [rbp-4200]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4176]
  mov qword ptr [rbp-4176], 0
  mov rdx, [rbp-4200]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-4184]
  mov qword ptr [rbp-4184], 0
  mov rdx, [rbp-4200]
  mov qword ptr [rdx+24], rax
  mov rax, [rbp-4192]
  mov rdx, [rbp-4200]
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
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4216]
  mov qword ptr [rbp-4216], 0
  mov rdx, [rbp-4224]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4224], 0
  jmp .L1419
  .L1418:
  cmp qword ptr [rbp-4152], 0
  jne .L1420
  .L1418x:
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
  mov rdx, [rbp-4248]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4240]
  mov qword ptr [rbp-4240], 0
  mov rdx, [rbp-4248]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4248], 0
  jmp .L1421
  .L1420:
  call rt_trap_impossible
  .L1421:
  .L1419:
  jmp .L1417
  .L1416:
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
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4264]
  mov qword ptr [rbp-4264], 0
  mov rdx, [rbp-4272]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1417:
  jmp .L1415
  .L1414:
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
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4288]
  mov qword ptr [rbp-4288], 0
  mov rdx, [rbp-4296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1415:
  .L1385:
  jmp .L1383
  .L1382:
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
  mov rdx, [rbp-4320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4312]
  mov qword ptr [rbp-4312], 0
  mov rdx, [rbp-4320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1383:
  .L1227:
  .L1219:
  jmp .L1217
  .L1216:
  cmp qword ptr [rbp-64], 0
  jne .L1422
  .L1216x:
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
  mov rdx, [rbp-4344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-4336]
  mov qword ptr [rbp-4336], 0
  mov rdx, [rbp-4344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-4344], 0
  jmp .L1423
  .L1422:
  call rt_trap_impossible
  .L1423:
  .L1217:
  jmp .L1215
  .L1214:
  cmp qword ptr [rbp-32], 0
  jne .L1424
  .L1214x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1425
  .L1424:
  call rt_trap_impossible
  .L1425:
  .L1215:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanupFix:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], 0
  mov rbx, rdi
  mov qword ptr [rbp-24], rsi
  .L1426:
  test rbx, rbx
  jg .L1427
  .L1426x:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  jmp .L1428
  .L1427:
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
  je .L1429
  mov rax, [rbp-32]
  mov qword ptr [rbp-32], 0
  jmp .L1430
  .L1429:
  sub rbx, 1
  mov rax, [rbp-32]
  mov qword ptr [rbp-24], rax
  jmp .L1426
  .L1430:
  .L1428:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanup
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_cleanup:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L1431:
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
  je .L1432
  mov rax, [rbp-64]
  jmp .L1433
  .L1432:
  mov rdi, [rbp-64]
  mov rsp, rbp
  pop rbp
  jmp vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_dropUnreachable
  .L1433:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead:
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-64], 0
  mov qword ptr [rbp-16], rdi
  mov qword ptr [rbp-24], rsi
  .L1434:
  mov rax, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov qword ptr [rbp-32], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-40], rax
  cmp qword ptr [rbp-40], 1
  jne .L1435
  mov rdx, [rbp-32]
  mov rax, [rdx+8]
  mov qword ptr [rbp-48], rax
  mov rdx, [rbp-32]
  mov qword ptr [rbp-32], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrReadsReg
  test rax, rax
  je .L1437
  mov rax, 0
  jmp .L1438
  .L1437:
  mov rdi, [rbp-16]
  mov rsi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_instrWritesReg
  test rax, rax
  je .L1439
  mov rax, 1
  jmp .L1440
  .L1439:
  mov rdi, [rbp-48]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isBlockBoundary
  test rax, rax
  je .L1441
  mov rax, 1
  jmp .L1442
  .L1441:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], rax
  mov rax, [rbp-56]
  mov qword ptr [rbp-56], 0
  mov qword ptr [rbp-24], rax
  jmp .L1434
  .L1442:
  .L1440:
  .L1438:
  jmp .L1436
  .L1435:
  cmp qword ptr [rbp-40], 0
  jne .L1443
  .L1435x:
  mov rax, 1
  jmp .L1444
  .L1443:
  call rt_trap_impossible
  .L1444:
  .L1436:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole
vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_peephole:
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
  .L1445:
  mov rax, [rbp-16]
  mov qword ptr [rbp-16], 0
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 1
  jne .L1446
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  mov rdx, [rbp-24]
  mov qword ptr [rbp-24], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-64], rax
  cmp qword ptr [rbp-64], 0
  jne .L1448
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
  mov rdx, [rbp-88]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-80], 0
  mov rdx, [rbp-88]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-88], 0
  jmp .L1449
  .L1448:
  mov rax, [rbp-48]
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-104], rax
  cmp qword ptr [rbp-104], 1
  jne .L1450
  mov rdx, [rbp-96]
  mov rax, [rdx+8]
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-96]
  mov qword ptr [rbp-96], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-120], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-136], rax
  cmp qword ptr [rbp-136], 0
  jne .L1452
  mov rdx, [rbp-128]
  mov rax, [rdx+8]
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-128]
  mov qword ptr [rbp-128], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-152], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-168], rax
  cmp qword ptr [rbp-168], 0
  jne .L1454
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
  jne .L1456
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
  je .L1458
  mov rax, 1
  jmp .L1459x
  .L1458:
  mov rdi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_isScratchReg
  mov qword ptr [rbp-216], rax
  mov rdi, rax
  mov qword ptr [rbp-216], 0
  call vuna_Core_x46_not
  .L1459:
  test rax, rax
  je .L1460
  .L1459x:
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
  mov rdx, [rbp-240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-232]
  mov qword ptr [rbp-232], 0
  mov rdx, [rbp-240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-240], 0
  jmp .L1461
  .L1460:
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-256], rax
  cmp qword ptr [rbp-256], 23
  jne .L1462
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-264], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-288], rax
  cmp qword ptr [rbp-288], 0
  jne .L1464
  mov rdx, [rbp-280]
  mov qword ptr [rbp-280], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-296], rax
  mov rdi, rax
  mov qword ptr [rbp-296], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1466
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1467
  .L1466:
  mov rax, 0
  .L1467:
  test rax, rax
  je .L1468
  .L1467x:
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
  mov rdx, [rbp-320]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-320], 0
  mov qword ptr [rbp-328], rax
  call rt_alloc32
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 23
  mov rax, [rbp-304]
  mov qword ptr [rbp-304], 0
  mov rdx, [rbp-336]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-328]
  mov qword ptr [rbp-328], 0
  mov rdx, [rbp-336]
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
  mov rdx, [rbp-360]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-352]
  mov qword ptr [rbp-352], 0
  mov rdx, [rbp-360]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-360], 0
  jmp .L1469
  .L1468:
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
  mov rdx, [rbp-384]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-376]
  mov qword ptr [rbp-376], 0
  mov rdx, [rbp-384]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1469:
  jmp .L1465
  .L1464:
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
  mov rdx, [rbp-408]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-400]
  mov qword ptr [rbp-400], 0
  mov rdx, [rbp-408]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1465:
  jmp .L1463
  .L1462:
  cmp qword ptr [rbp-256], 21
  jne .L1470
  .L1462x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-416], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-440], rax
  cmp qword ptr [rbp-440], 0
  jne .L1472
  mov rdx, [rbp-432]
  mov qword ptr [rbp-432], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-448], rax
  mov rdi, rax
  mov qword ptr [rbp-448], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1474
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1475
  .L1474:
  mov rax, 0
  .L1475:
  test rax, rax
  je .L1476
  .L1475x:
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
  mov rdx, [rbp-472]
  mov qword ptr [rdx+8], rax
  mov rax, rdx
  mov qword ptr [rbp-472], 0
  mov qword ptr [rbp-480], rax
  call rt_alloc32
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 21
  mov rax, [rbp-456]
  mov qword ptr [rbp-456], 0
  mov rdx, [rbp-488]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-480]
  mov qword ptr [rbp-480], 0
  mov rdx, [rbp-488]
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
  mov rdx, [rbp-512]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-504]
  mov qword ptr [rbp-504], 0
  mov rdx, [rbp-512]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-512], 0
  jmp .L1477
  .L1476:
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
  mov rdx, [rbp-536]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-528]
  mov qword ptr [rbp-528], 0
  mov rdx, [rbp-536]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1477:
  jmp .L1473
  .L1472:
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
  mov rdx, [rbp-560]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-552]
  mov qword ptr [rbp-552], 0
  mov rdx, [rbp-560]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1473:
  jmp .L1471
  .L1470:
  cmp qword ptr [rbp-256], 22
  jne .L1478
  .L1470x:
  mov rdx, [rbp-248]
  mov rax, [rdx+8]
  mov qword ptr [rbp-568], rax
  mov rdx, [rbp-248]
  mov rax, [rdx+16]
  mov qword ptr [rbp-576], rax
  mov rdx, [rbp-248]
  mov qword ptr [rbp-248], 0
  mov rax, [rdx+24]
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-600], rax
  cmp qword ptr [rbp-600], 0
  jne .L1480
  mov rdx, [rbp-592]
  mov qword ptr [rbp-592], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-608], rax
  mov rdi, rax
  mov qword ptr [rbp-608], 0
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  test rax, rax
  je .L1482
  mov rdi, [rbp-576]
  mov rsi, [rbp-176]
  call vuna_Vuna_x46_Target_x46_Native_x46_Abi_x46_sameReg
  mov qword ptr [rbp-616], rax
  mov rdi, rax
  mov qword ptr [rbp-616], 0
  call vuna_Core_x46_not
  jmp .L1483
  .L1482:
  mov rax, 0
  .L1483:
  test rax, rax
  je .L1484
  .L1483x:
  mov rdi, [rbp-176]
  mov qword ptr [rbp-176], 0
  mov rsi, [rbp-120]
  call vuna_Vuna_x46_Target_x46_Native_x46_Select_x46_regFreeAhead
  jmp .L1485
  .L1484:
  mov rax, 0
  .L1485:
  test rax, rax
  je .L1486
  .L1485x:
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
  mov rdx, [rbp-648]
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
  mov qword ptr [rdx], 22
  mov rax, [rbp-624]
  mov qword ptr [rbp-624], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-632]
  mov qword ptr [rbp-632], 0
  mov rdx, [rbp-664]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-656]
  mov qword ptr [rbp-656], 0
  mov rdx, [rbp-664]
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
  mov rdx, [rbp-688]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-680]
  mov qword ptr [rbp-680], 0
  mov rdx, [rbp-688]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-688], 0
  jmp .L1487
  .L1486:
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
  mov rdx, [rbp-712]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-704]
  mov qword ptr [rbp-704], 0
  mov rdx, [rbp-712]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1487:
  jmp .L1481
  .L1480:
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
  mov rdx, [rbp-736]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-728]
  mov qword ptr [rbp-728], 0
  mov rdx, [rbp-736]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1481:
  jmp .L1479
  .L1478:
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
  mov rdx, [rbp-760]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-752]
  mov qword ptr [rbp-752], 0
  mov rdx, [rbp-760]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1479:
  .L1471:
  .L1463:
  .L1461:
  jmp .L1457
  .L1456:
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
  mov rdx, [rbp-784]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-776]
  mov qword ptr [rbp-776], 0
  mov rdx, [rbp-784]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1457:
  jmp .L1455
  .L1454:
  cmp qword ptr [rbp-168], 2
  jne .L1488
  .L1454x:
  mov rdx, [rbp-160]
  mov rax, [rdx+8]
  mov qword ptr [rbp-792], rax
  mov rdx, [rbp-160]
  mov qword ptr [rbp-160], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-800], rax
  mov rdx, [rbp-792]
  mov rax, [rdx]
  mov qword ptr [rbp-816], rax
  cmp qword ptr [rbp-816], 5
  jne .L1490
  mov rax, [rbp-152]
  mov qword ptr [rbp-152], 0
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-832], rax
  cmp qword ptr [rbp-832], 0
  jne .L1492
  mov rdx, [rbp-824]
  mov qword ptr [rbp-824], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-856], rax
  cmp qword ptr [rbp-856], 0
  jne .L1494
  mov rax, [rbp-112]
  mov qword ptr [rbp-112], 0
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-872], rax
  cmp qword ptr [rbp-872], 0
  jne .L1496
  mov rdx, [rbp-864]
  mov rax, [rdx+8]
  mov qword ptr [rbp-880], rax
  mov rdx, [rbp-864]
  mov qword ptr [rbp-864], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-888], rax
  mov rax, [rbp-880]
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-904], rax
  cmp qword ptr [rbp-904], 0
  jne .L1498
  mov rdx, [rbp-896]
  mov qword ptr [rbp-896], 0
  mov rdx, [rdx+8]
  mov rax, [rdx]
  mov qword ptr [rbp-928], rax
  cmp qword ptr [rbp-928], 0
  jne .L1500
  mov rax, [rbp-888]
  mov qword ptr [rbp-888], 0
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-944], rax
  cmp qword ptr [rbp-944], 2
  jne .L1502
  mov rdx, [rbp-936]
  mov rax, [rdx+8]
  mov qword ptr [rbp-952], rax
  mov rdx, [rbp-936]
  mov qword ptr [rbp-936], 0
  mov rax, [rdx+16]
  mov qword ptr [rbp-960], rax
  mov rdx, [rbp-952]
  mov rax, [rdx]
  mov qword ptr [rbp-976], rax
  cmp qword ptr [rbp-976], 5
  jne .L1504
  mov rax, [rbp-800]
  cmp rax, [rbp-960]
  jne .L1506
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
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-992]
  mov rdx, [rbp-1000]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-16], rdx
  jmp .L1445
  .L1506:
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
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1016]
  mov qword ptr [rbp-1016], 0
  mov rdx, [rbp-1024]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1507:
  jmp .L1505
  .L1504:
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
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1040]
  mov qword ptr [rbp-1040], 0
  mov rdx, [rbp-1048]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1505:
  jmp .L1503
  .L1502:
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
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1064]
  mov qword ptr [rbp-1064], 0
  mov rdx, [rbp-1072]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1503:
  jmp .L1501
  .L1500:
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
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1088]
  mov qword ptr [rbp-1088], 0
  mov rdx, [rbp-1096]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1501:
  jmp .L1499
  .L1498:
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
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1112]
  mov qword ptr [rbp-1112], 0
  mov rdx, [rbp-1120]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1499:
  jmp .L1497
  .L1496:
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
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1136]
  mov qword ptr [rbp-1136], 0
  mov rdx, [rbp-1144]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1497:
  jmp .L1495
  .L1494:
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
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1160]
  mov qword ptr [rbp-1160], 0
  mov rdx, [rbp-1168]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1495:
  jmp .L1493
  .L1492:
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
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1184]
  mov qword ptr [rbp-1184], 0
  mov rdx, [rbp-1192]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1493:
  jmp .L1491
  .L1490:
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
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1208]
  mov qword ptr [rbp-1208], 0
  mov rdx, [rbp-1216]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1491:
  jmp .L1489
  .L1488:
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
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1232]
  mov qword ptr [rbp-1232], 0
  mov rdx, [rbp-1240]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1489:
  .L1455:
  jmp .L1453
  .L1452:
  cmp qword ptr [rbp-136], 35
  jne .L1508
  .L1452x:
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
  cmp qword ptr [rbp-1264], 34
  jne .L1510
  mov rdx, [rbp-1256]
  mov qword ptr [rbp-1256], 0
  mov rax, [rdx+8]
  mov qword ptr [rbp-1272], rax
  mov rdi, [rbp-1248]
  mov qword ptr [rbp-1248], 0
  mov rsi, rax
  call rt_str_eq
  test rax, rax
  je .L1512
  mov rax, [rbp-48]
  mov qword ptr [rbp-48], 0
  mov qword ptr [rbp-16], rax
  jmp .L1445
  .L1512:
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
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1288]
  mov qword ptr [rbp-1288], 0
  mov rdx, [rbp-1296]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1513:
  jmp .L1511
  .L1510:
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
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1312]
  mov qword ptr [rbp-1312], 0
  mov rdx, [rbp-1320]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1511:
  jmp .L1509
  .L1508:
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
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1336]
  mov qword ptr [rbp-1336], 0
  mov rdx, [rbp-1344]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  .L1509:
  .L1453:
  jmp .L1451
  .L1450:
  cmp qword ptr [rbp-104], 0
  jne .L1514
  .L1450x:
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
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-1360]
  mov qword ptr [rbp-1360], 0
  mov rdx, [rbp-1368]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov qword ptr [rbp-1368], 0
  jmp .L1515
  .L1514:
  call rt_trap_impossible
  .L1515:
  .L1451:
  .L1449:
  jmp .L1447
  .L1446:
  cmp qword ptr [rbp-32], 0
  jne .L1516
  .L1446x:
  lea rax, [rip + rt_zero_ctor]
  jmp .L1517
  .L1516:
  call rt_trap_impossible
  .L1517:
  .L1447:
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
