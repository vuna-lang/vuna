.intel_syntax noprefix
.section .rodata
.p2align 3
.Lnat_max:
.quad 0x7fffffffffffffff
.Llit_0:
  .quad 33
  .ascii "Vunac.Base.LangItem.langItemText\000"
.Llit_1:
  .quad 8
  .ascii "effectId"
.Llit_2:
  .quad 6
  .ascii "Core.-"
.Llit_3:
  .quad 6
  .ascii "Core.+"
.Llit_4:
  .quad 8
  .ascii "Core.sub"
.Llit_5:
  .quad 8
  .ascii "Core.add"
.Llit_6:
  .quad 9
  .ascii "Core.Show"
.Llit_7:
  .quad 8
  .ascii "Core.Num"
.Llit_8:
  .quad 8
  .ascii "Core.Ord"
.Llit_9:
  .quad 7
  .ascii "Core.Eq"
.Llit_10:
  .quad 13
  .ascii "Core.Ordering"
.Llit_11:
  .quad 14
  .ascii "Core.fromFloat"
.Llit_12:
  .quad 14
  .ascii "Core.FromFloat"
.Llit_13:
  .quad 12
  .ascii "Core.fromInt"
.Llit_14:
  .quad 12
  .ascii "Core.FromInt"
.Llit_15:
  .quad 15
  .ascii "Core.fromString"
.Llit_16:
  .quad 15
  .ascii "Core.FromString"
.Llit_17:
  .quad 11
  .ascii "Core.interp"
.Llit_18:
  .quad 11
  .ascii "Core.Interp"
.Llit_19:
  .quad 8
  .ascii "getField"
.Llit_20:
  .quad 13
  .ascii "Core.getField"
.Llit_21:
  .quad 13
  .ascii "Core.HasField"
.Llit_22:
  .quad 15
  .ascii "Core.FieldLabel"
.Llit_23:
  .quad 12
  .ascii "Core.List.::"
.Llit_24:
  .quad 13
  .ascii "Core.List.Nil"
.Llit_25:
  .quad 9
  .ascii "Core.List"
.Llit_26:
  .quad 26
  .ascii "Base.Data.Vec.finOfNatSucc"
.Llit_27:
  .quad 13
  .ascii "Core.finToNat"
.Llit_28:
  .quad 14
  .ascii "Core.Fin.FSucc"
.Llit_29:
  .quad 14
  .ascii "Core.Fin.FZero"
.Llit_30:
  .quad 8
  .ascii "Core.Fin"
.Llit_31:
  .quad 13
  .ascii "Core.Nat.Succ"
.Llit_32:
  .quad 13
  .ascii "Core.Nat.Zero"
.Llit_33:
  .quad 8
  .ascii "Core.Nat"
.Llit_34:
  .quad 15
  .ascii "Core.Bool.False"
.Llit_35:
  .quad 14
  .ascii "Core.Bool.True"
.Llit_36:
  .quad 9
  .ascii "Core.Bool"
.Llit_37:
  .quad 10
  .ascii "Core.Float"
.Llit_38:
  .quad 11
  .ascii "Core.String"
.Llit_39:
  .quad 8
  .ascii "Core.Int"
.Llit_40:
  .quad 14
  .ascii "Core.Eff.MkEff"
.Llit_41:
  .quad 12
  .ascii "Core.EffUnit"
.Llit_42:
  .quad 11
  .ascii "Core.HostOp"
.Llit_43:
  .quad 8
  .ascii "Core.Eff"
.Llit_44:
  .quad 11
  .ascii "Core.HasEff"
.Llit_45:
  .quad 13
  .ascii "Core.EffLabel"
.Llit_46:
  .quad 17
  .ascii "Core.Member.There"
.Llit_47:
  .quad 16
  .ascii "Core.Member.Here"
.Llit_48:
  .quad 11
  .ascii "Core.Member"
.Llit_49:
  .quad 14
  .ascii "Core.rowAppend"
.Llit_50:
  .quad 11
  .ascii "Core.rowRem"
.Llit_51:
  .quad 11
  .ascii "Core.Row.::"
.Llit_52:
  .quad 12
  .ascii "Core.Row.Nil"
.Llit_53:
  .quad 8
  .ascii "Core.Row"
.Llit_54:
  .quad 4
  .ascii "todo"
.Llit_55:
  .quad 6
  .ascii "assert"
.Llit_56:
  .quad 12
  .ascii "Core.runMain"
.Llit_57:
  .quad 12
  .ascii "Core.runPure"
.Llit_58:
  .quad 10
  .ascii "Core.raise"
.Llit_59:
  .quad 11
  .ascii "Core.weaken"
.Llit_60:
  .quad 34
  .ascii "Base.Effect.Core.handleWithAtLabel"
.Llit_61:
  .quad 32
  .ascii "Base.Effect.Core.handleWithLabel"
.Llit_62:
  .quad 29
  .ascii "Base.Effect.Core.handleWithAt"
.Llit_63:
  .quad 27
  .ascii "Base.Effect.Core.handleWith"
.Llit_64:
  .quad 22
  .ascii "Base.Effect.Core.sigFn"
.Llit_65:
  .quad 33
  .ascii "Base.Effect.Core.performCoreLabel"
.Llit_66:
  .quad 28
  .ascii "Base.Effect.Core.performCore"
.Llit_67:
  .quad 15
  .ascii "Core.sendCoreId"
.Llit_68:
  .quad 25
  .ascii "Base.Effect.Core.sendCore"
.Llit_69:
  .quad 6
  .ascii "Atomic"
.Llit_70:
  .quad 7
  .ascii "Condvar"
.Llit_71:
  .quad 5
  .ascii "Mutex"
.Llit_72:
  .quad 6
  .ascii "Thread"
.Llit_73:
  .quad 19
  .ascii "Core._VecFlatMarker"
.Llit_74:
  .quad 17
  .ascii "Base.Data.Vec.get"
.Llit_75:
  .quad 8
  .ascii "Core.Vec"
.Llit_76:
  .quad 16
  .ascii "Core.Unit.MkUnit"
.Llit_77:
  .quad 9
  .ascii "Core.Unit"
.Llit_78:
  .quad 11
  .ascii "Core.LinFun"
.Llit_79:
  .quad 10
  .ascii "Core.Array"
.section .text
.globl vuna_Vunac_x46_Base_x46_LangItem_x46_langItemText
vuna_Vunac_x46_Base_x46_LangItem_x46_langItemText:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rax, [rbp-16]
  mov qword ptr [rbp-24], rax
  mov rdx, rax
  mov rbx, [rdx]
  cmp rbx, 78
  jne .L1
  lea rax, [rip + .Llit_1]
  jmp .L2
  .L1:
  cmp rbx, 77
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_2]
  jmp .L4
  .L3:
  cmp rbx, 76
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_3]
  jmp .L6
  .L5:
  cmp rbx, 75
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_4]
  jmp .L8
  .L7:
  cmp rbx, 74
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_5]
  jmp .L10
  .L9:
  cmp rbx, 73
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_6]
  jmp .L12
  .L11:
  cmp rbx, 72
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_7]
  jmp .L14
  .L13:
  cmp rbx, 71
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_8]
  jmp .L16
  .L15:
  cmp rbx, 70
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_9]
  jmp .L18
  .L17:
  cmp rbx, 69
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_10]
  jmp .L20
  .L19:
  cmp rbx, 68
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_11]
  jmp .L22
  .L21:
  cmp rbx, 67
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_12]
  jmp .L24
  .L23:
  cmp rbx, 66
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_13]
  jmp .L26
  .L25:
  cmp rbx, 65
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_14]
  jmp .L28
  .L27:
  cmp rbx, 64
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_15]
  jmp .L30
  .L29:
  cmp rbx, 63
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_16]
  jmp .L32
  .L31:
  cmp rbx, 62
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_17]
  jmp .L34
  .L33:
  cmp rbx, 61
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_18]
  jmp .L36
  .L35:
  cmp rbx, 60
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_19]
  jmp .L38
  .L37:
  cmp rbx, 59
  jne .L39
  .L37x:
  lea rax, [rip + .Llit_20]
  jmp .L40
  .L39:
  cmp rbx, 58
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_21]
  jmp .L42
  .L41:
  cmp rbx, 57
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_22]
  jmp .L44
  .L43:
  cmp rbx, 56
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_23]
  jmp .L46
  .L45:
  cmp rbx, 55
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_24]
  jmp .L48
  .L47:
  cmp rbx, 54
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_25]
  jmp .L50
  .L49:
  cmp rbx, 53
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_26]
  jmp .L52
  .L51:
  cmp rbx, 52
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_27]
  jmp .L54
  .L53:
  cmp rbx, 51
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_28]
  jmp .L56
  .L55:
  cmp rbx, 50
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_29]
  jmp .L58
  .L57:
  cmp rbx, 49
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_30]
  jmp .L60
  .L59:
  cmp rbx, 48
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_31]
  jmp .L62
  .L61:
  cmp rbx, 47
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_32]
  jmp .L64
  .L63:
  cmp rbx, 46
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_33]
  jmp .L66
  .L65:
  cmp rbx, 45
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_34]
  jmp .L68
  .L67:
  cmp rbx, 44
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_35]
  jmp .L70
  .L69:
  cmp rbx, 43
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_36]
  jmp .L72
  .L71:
  cmp rbx, 42
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_37]
  jmp .L74
  .L73:
  cmp rbx, 41
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_38]
  jmp .L76
  .L75:
  cmp rbx, 40
  jne .L77
  .L75x:
  lea rax, [rip + .Llit_39]
  jmp .L78
  .L77:
  cmp rbx, 39
  jne .L79
  .L77x:
  lea rax, [rip + .Llit_40]
  jmp .L80
  .L79:
  cmp rbx, 38
  jne .L81
  .L79x:
  lea rax, [rip + .Llit_41]
  jmp .L82
  .L81:
  cmp rbx, 37
  jne .L83
  .L81x:
  lea rax, [rip + .Llit_42]
  jmp .L84
  .L83:
  cmp rbx, 36
  jne .L85
  .L83x:
  lea rax, [rip + .Llit_43]
  jmp .L86
  .L85:
  cmp rbx, 35
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_44]
  jmp .L88
  .L87:
  cmp rbx, 34
  jne .L89
  .L87x:
  lea rax, [rip + .Llit_45]
  jmp .L90
  .L89:
  cmp rbx, 33
  jne .L91
  .L89x:
  lea rax, [rip + .Llit_46]
  jmp .L92
  .L91:
  cmp rbx, 32
  jne .L93
  .L91x:
  lea rax, [rip + .Llit_47]
  jmp .L94
  .L93:
  cmp rbx, 31
  jne .L95
  .L93x:
  lea rax, [rip + .Llit_48]
  jmp .L96
  .L95:
  cmp rbx, 30
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_49]
  jmp .L98
  .L97:
  cmp rbx, 29
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_50]
  jmp .L100
  .L99:
  cmp rbx, 28
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_51]
  jmp .L102
  .L101:
  cmp rbx, 27
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_52]
  jmp .L104
  .L103:
  cmp rbx, 26
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_53]
  jmp .L106
  .L105:
  cmp rbx, 25
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_54]
  jmp .L108
  .L107:
  cmp rbx, 24
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_55]
  jmp .L110
  .L109:
  cmp rbx, 23
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_56]
  jmp .L112
  .L111:
  cmp rbx, 22
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_57]
  jmp .L114
  .L113:
  cmp rbx, 21
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_58]
  jmp .L116
  .L115:
  cmp rbx, 20
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_59]
  jmp .L118
  .L117:
  cmp rbx, 19
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_60]
  jmp .L120
  .L119:
  cmp rbx, 18
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_61]
  jmp .L122
  .L121:
  cmp rbx, 17
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_62]
  jmp .L124
  .L123:
  cmp rbx, 16
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_63]
  jmp .L126
  .L125:
  cmp rbx, 15
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_64]
  jmp .L128
  .L127:
  cmp rbx, 14
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_65]
  jmp .L130
  .L129:
  cmp rbx, 13
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_66]
  jmp .L132
  .L131:
  cmp rbx, 12
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_67]
  jmp .L134
  .L133:
  cmp rbx, 11
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_68]
  jmp .L136
  .L135:
  cmp rbx, 10
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_69]
  jmp .L138
  .L137:
  cmp rbx, 9
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_70]
  jmp .L140
  .L139:
  cmp rbx, 8
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_71]
  jmp .L142
  .L141:
  cmp rbx, 7
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_72]
  jmp .L144
  .L143:
  cmp rbx, 6
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_73]
  jmp .L146
  .L145:
  cmp rbx, 5
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_74]
  jmp .L148
  .L147:
  cmp rbx, 4
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_75]
  jmp .L150
  .L149:
  cmp rbx, 3
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_76]
  jmp .L152
  .L151:
  cmp rbx, 2
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_77]
  jmp .L154
  .L153:
  cmp rbx, 1
  jne .L155
  .L153x:
  lea rax, [rip + .Llit_78]
  jmp .L156
  .L155:
  test rbx, rbx
  jne .L157
  .L155x:
  lea rax, [rip + .Llit_79]
  jmp .L158
  .L157:
  lea rdi, [rip + .Llit_0]
  add rdi, 8
  mov rsi, rbx
  mov rdx, [rbp-24]
  call rt_trap_case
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
  .L2:
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
