.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 39
  .ascii "Vuna.Target.Native.Model.nativeErrText\000"
.Llit_1:
  .quad 31
  .ascii "internal native backend error: "
.Llit_2:
  .quad 33
  .ascii "native target: no main definition"
.Llit_3:
  .quad 38
  .ascii "Vuna.Target.Native.Model.trapKindCode\000"
.Llit_4:
  .quad 37
  .ascii "Vuna.Target.Native.Model.trapKindTag\000"
.Llit_5:
  .quad 7
  .ascii "gc_park"
.Llit_6:
  .quad 14
  .ascii "gc_worker_wait"
.Llit_7:
  .quad 12
  .ascii "gc_free_list"
.Llit_8:
  .quad 13
  .ascii "gc_bad_header"
.Llit_9:
  .quad 4
  .ascii "fail"
.Llit_10:
  .quad 4
  .ascii "todo"
.Llit_11:
  .quad 6
  .ascii "assert"
.Llit_12:
  .quad 11
  .ascii "rmtree_deep"
.Llit_13:
  .quad 9
  .ascii "path_long"
.Llit_14:
  .quad 14
  .ascii "thread_joining"
.Llit_15:
  .quad 17
  .ascii "detach_after_join"
.Llit_16:
  .quad 17
  .ascii "join_after_detach"
.Llit_17:
  .quad 12
  .ascii "thread_table"
.Llit_18:
  .quad 12
  .ascii "thread_limit"
.Llit_19:
  .quad 9
  .ascii "unhandled"
.Llit_20:
  .quad 9
  .ascii "array_oob"
.Llit_21:
  .quad 7
  .ascii "divzero"
.Llit_22:
  .quad 9
  .ascii "mem_limit"
.Llit_23:
  .quad 3
  .ascii "oom"
.Llit_24:
  .quad 10
  .ascii "impossible"
.Llit_25:
  .quad 33
  .ascii "Vuna.Target.Native.Model.regText\000"
.Llit_26:
  .quad 3
  .ascii "r15"
.Llit_27:
  .quad 3
  .ascii "r14"
.Llit_28:
  .quad 3
  .ascii "r13"
.Llit_29:
  .quad 3
  .ascii "r12"
.Llit_30:
  .quad 3
  .ascii "rbx"
.Llit_31:
  .quad 3
  .ascii "r11"
.Llit_32:
  .quad 3
  .ascii "r10"
.Llit_33:
  .quad 2
  .ascii "r9"
.Llit_34:
  .quad 2
  .ascii "r8"
.Llit_35:
  .quad 3
  .ascii "rsp"
.Llit_36:
  .quad 3
  .ascii "rbp"
.Llit_37:
  .quad 3
  .ascii "rdi"
.Llit_38:
  .quad 3
  .ascii "rsi"
.Llit_39:
  .quad 3
  .ascii "rdx"
.Llit_40:
  .quad 3
  .ascii "rcx"
.Llit_41:
  .quad 3
  .ascii "rax"
.Llit_42:
  .quad 34
  .ascii "Vuna.Target.Native.Model.reg8Text\000"
.Llit_43:
  .quad 4
  .ascii "r15b"
.Llit_44:
  .quad 4
  .ascii "r14b"
.Llit_45:
  .quad 4
  .ascii "r13b"
.Llit_46:
  .quad 4
  .ascii "r12b"
.Llit_47:
  .quad 2
  .ascii "bl"
.Llit_48:
  .quad 4
  .ascii "r11b"
.Llit_49:
  .quad 4
  .ascii "r10b"
.Llit_50:
  .quad 3
  .ascii "r9b"
.Llit_51:
  .quad 3
  .ascii "r8b"
.Llit_52:
  .quad 3
  .ascii "spl"
.Llit_53:
  .quad 3
  .ascii "bpl"
.Llit_54:
  .quad 3
  .ascii "dil"
.Llit_55:
  .quad 3
  .ascii "sil"
.Llit_56:
  .quad 2
  .ascii "dl"
.Llit_57:
  .quad 2
  .ascii "cl"
.Llit_58:
  .quad 2
  .ascii "al"
.section .text
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_nativeErrText
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_nativeErrText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 64
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rax, [rdx]
  mov rbx, rax
  cmp rbx, 2
  jne .L1
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_1]
  mov qword ptr [rbp-48], rax
  mov rax, [rbp-40]
  mov qword ptr [rbp-56], rax
  mov rdi, [rbp-48]
  mov rsi, rax
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  jmp rt_str_concat
  .L1:
  cmp rbx, 1
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_2]
  jmp .L4
  .L3:
  test rbx, rbx
  jne .L5
  .L3x:
  mov rdx, [rbp-24]
  mov rax, [rdx+8]
  jmp .L6
  .L5:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L6:
  .L4:
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_trapKindCode
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_trapKindCode:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L7:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 19
  jne .L8
  mov rax, 19
  jmp .L9
  .L8:
  cmp rbx, 18
  jne .L10
  .L8x:
  mov rax, 18
  jmp .L11
  .L10:
  cmp rbx, 17
  jne .L12
  .L10x:
  mov rax, 17
  jmp .L13
  .L12:
  cmp rbx, 16
  jne .L14
  .L12x:
  mov rax, 16
  jmp .L15
  .L14:
  cmp rbx, 15
  jne .L16
  .L14x:
  mov rax, 15
  jmp .L17
  .L16:
  cmp rbx, 14
  jne .L18
  .L16x:
  mov rax, 14
  jmp .L19
  .L18:
  cmp rbx, 13
  jne .L20
  .L18x:
  mov rax, 13
  jmp .L21
  .L20:
  cmp rbx, 12
  jne .L22
  .L20x:
  mov rax, 12
  jmp .L23
  .L22:
  cmp rbx, 11
  jne .L24
  .L22x:
  mov rax, 11
  jmp .L25
  .L24:
  cmp rbx, 10
  jne .L26
  .L24x:
  mov rax, 10
  jmp .L27
  .L26:
  cmp rbx, 9
  jne .L28
  .L26x:
  mov rax, 9
  jmp .L29
  .L28:
  cmp rbx, 8
  jne .L30
  .L28x:
  mov rax, 8
  jmp .L31
  .L30:
  cmp rbx, 7
  jne .L32
  .L30x:
  mov rax, 7
  jmp .L33
  .L32:
  cmp rbx, 6
  jne .L34
  .L32x:
  mov rax, 6
  jmp .L35
  .L34:
  cmp rbx, 5
  jne .L36
  .L34x:
  mov rax, 5
  jmp .L37
  .L36:
  cmp rbx, 4
  jne .L38
  .L36x:
  mov rax, 4
  jmp .L39
  .L38:
  cmp rbx, 3
  jne .L40
  .L38x:
  mov rax, 3
  jmp .L41
  .L40:
  cmp rbx, 2
  jne .L42
  .L40x:
  mov rax, 2
  jmp .L43
  .L42:
  cmp rbx, 1
  jne .L44
  .L42x:
  mov rax, 1
  jmp .L45
  .L44:
  test rbx, rbx
  jne .L46
  .L44x:
  mov rax, 0
  jmp .L47
  .L46:
  lea rdi, [rip + .Llit_3]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
  .L47:
  .L45:
  .L43:
  .L41:
  .L39:
  .L37:
  .L35:
  .L33:
  .L31:
  .L29:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_trapKindTag
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_trapKindTag:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L48:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 19
  jne .L49
  lea rax, [rip + .Llit_5]
  jmp .L50
  .L49:
  cmp rbx, 18
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_6]
  jmp .L52
  .L51:
  cmp rbx, 17
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_7]
  jmp .L54
  .L53:
  cmp rbx, 16
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_8]
  jmp .L56
  .L55:
  cmp rbx, 15
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_9]
  jmp .L58
  .L57:
  cmp rbx, 14
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_10]
  jmp .L60
  .L59:
  cmp rbx, 13
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_11]
  jmp .L62
  .L61:
  cmp rbx, 12
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_12]
  jmp .L64
  .L63:
  cmp rbx, 11
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_13]
  jmp .L66
  .L65:
  cmp rbx, 10
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_14]
  jmp .L68
  .L67:
  cmp rbx, 9
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_15]
  jmp .L70
  .L69:
  cmp rbx, 8
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_16]
  jmp .L72
  .L71:
  cmp rbx, 7
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_17]
  jmp .L74
  .L73:
  cmp rbx, 6
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_18]
  jmp .L76
  .L75:
  cmp rbx, 5
  jne .L77
  .L75x:
  lea rax, [rip + .Llit_19]
  jmp .L78
  .L77:
  cmp rbx, 4
  jne .L79
  .L77x:
  lea rax, [rip + .Llit_20]
  jmp .L80
  .L79:
  cmp rbx, 3
  jne .L81
  .L79x:
  lea rax, [rip + .Llit_21]
  jmp .L82
  .L81:
  cmp rbx, 2
  jne .L83
  .L81x:
  lea rax, [rip + .Llit_22]
  jmp .L84
  .L83:
  cmp rbx, 1
  jne .L85
  .L83x:
  lea rax, [rip + .Llit_23]
  jmp .L86
  .L85:
  test rbx, rbx
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_24]
  jmp .L88
  .L87:
  lea rdi, [rip + .Llit_4]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_regText
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_regText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L89:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 15
  jne .L90
  lea rax, [rip + .Llit_26]
  jmp .L91
  .L90:
  cmp rbx, 14
  jne .L92
  .L90x:
  lea rax, [rip + .Llit_27]
  jmp .L93
  .L92:
  cmp rbx, 13
  jne .L94
  .L92x:
  lea rax, [rip + .Llit_28]
  jmp .L95
  .L94:
  cmp rbx, 12
  jne .L96
  .L94x:
  lea rax, [rip + .Llit_29]
  jmp .L97
  .L96:
  cmp rbx, 11
  jne .L98
  .L96x:
  lea rax, [rip + .Llit_30]
  jmp .L99
  .L98:
  cmp rbx, 10
  jne .L100
  .L98x:
  lea rax, [rip + .Llit_31]
  jmp .L101
  .L100:
  cmp rbx, 9
  jne .L102
  .L100x:
  lea rax, [rip + .Llit_32]
  jmp .L103
  .L102:
  cmp rbx, 8
  jne .L104
  .L102x:
  lea rax, [rip + .Llit_33]
  jmp .L105
  .L104:
  cmp rbx, 7
  jne .L106
  .L104x:
  lea rax, [rip + .Llit_34]
  jmp .L107
  .L106:
  cmp rbx, 6
  jne .L108
  .L106x:
  lea rax, [rip + .Llit_35]
  jmp .L109
  .L108:
  cmp rbx, 5
  jne .L110
  .L108x:
  lea rax, [rip + .Llit_36]
  jmp .L111
  .L110:
  cmp rbx, 4
  jne .L112
  .L110x:
  lea rax, [rip + .Llit_37]
  jmp .L113
  .L112:
  cmp rbx, 3
  jne .L114
  .L112x:
  lea rax, [rip + .Llit_38]
  jmp .L115
  .L114:
  cmp rbx, 2
  jne .L116
  .L114x:
  lea rax, [rip + .Llit_39]
  jmp .L117
  .L116:
  cmp rbx, 1
  jne .L118
  .L116x:
  lea rax, [rip + .Llit_40]
  jmp .L119
  .L118:
  test rbx, rbx
  jne .L120
  .L118x:
  lea rax, [rip + .Llit_41]
  jmp .L121
  .L120:
  lea rdi, [rip + .Llit_25]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.globl vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_reg8Text
vuna_Vuna_x46_Target_x46_Native_x46_Model_x46_reg8Text:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L122:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 15
  jne .L123
  lea rax, [rip + .Llit_43]
  jmp .L124
  .L123:
  cmp rbx, 14
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_44]
  jmp .L126
  .L125:
  cmp rbx, 13
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_45]
  jmp .L128
  .L127:
  cmp rbx, 12
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_46]
  jmp .L130
  .L129:
  cmp rbx, 11
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_47]
  jmp .L132
  .L131:
  cmp rbx, 10
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_48]
  jmp .L134
  .L133:
  cmp rbx, 9
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_49]
  jmp .L136
  .L135:
  cmp rbx, 8
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_50]
  jmp .L138
  .L137:
  cmp rbx, 7
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_51]
  jmp .L140
  .L139:
  cmp rbx, 6
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_52]
  jmp .L142
  .L141:
  cmp rbx, 5
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_53]
  jmp .L144
  .L143:
  cmp rbx, 4
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_54]
  jmp .L146
  .L145:
  cmp rbx, 3
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_55]
  jmp .L148
  .L147:
  cmp rbx, 2
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_56]
  jmp .L150
  .L149:
  cmp rbx, 1
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_57]
  jmp .L152
  .L151:
  test rbx, rbx
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_58]
  jmp .L154
  .L153:
  lea rdi, [rip + .Llit_42]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
