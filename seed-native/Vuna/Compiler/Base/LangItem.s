.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 8
  .ascii "effectId"
.Llit_1:
  .quad 25
  .ascii "Base.Data.Float.fromFloat"
.Llit_2:
  .quad 25
  .ascii "Base.Data.Float.FromFloat"
.Llit_3:
  .quad 26
  .ascii "Base.Class.FromInt.fromInt"
.Llit_4:
  .quad 26
  .ascii "Base.Class.FromInt.FromInt"
.Llit_5:
  .quad 32
  .ascii "Base.Class.FromString.fromString"
.Llit_6:
  .quad 32
  .ascii "Base.Class.FromString.FromString"
.Llit_7:
  .quad 26
  .ascii "Base.Class.Template.interp"
.Llit_8:
  .quad 26
  .ascii "Base.Class.Template.Interp"
.Llit_9:
  .quad 8
  .ascii "getField"
.Llit_10:
  .quad 26
  .ascii "Base.Class.Record.getField"
.Llit_11:
  .quad 26
  .ascii "Base.Class.Record.HasField"
.Llit_12:
  .quad 22
  .ascii "Base.Class.Field.Field"
.Llit_13:
  .quad 22
  .ascii "Base.Data.List.List.::"
.Llit_14:
  .quad 23
  .ascii "Base.Data.List.List.Nil"
.Llit_15:
  .quad 19
  .ascii "Base.Data.List.List"
.Llit_16:
  .quad 26
  .ascii "Base.Data.Vec.finOfNatSucc"
.Llit_17:
  .quad 22
  .ascii "Base.Data.Fin.finToNat"
.Llit_18:
  .quad 23
  .ascii "Base.Data.Fin.Fin.FSucc"
.Llit_19:
  .quad 23
  .ascii "Base.Data.Fin.Fin.FZero"
.Llit_20:
  .quad 17
  .ascii "Base.Data.Fin.Fin"
.Llit_21:
  .quad 22
  .ascii "Base.Data.Nat.Nat.Succ"
.Llit_22:
  .quad 22
  .ascii "Base.Data.Nat.Nat.Zero"
.Llit_23:
  .quad 17
  .ascii "Base.Data.Nat.Nat"
.Llit_24:
  .quad 25
  .ascii "Base.Data.Bool.Bool.False"
.Llit_25:
  .quad 24
  .ascii "Base.Data.Bool.Bool.True"
.Llit_26:
  .quad 19
  .ascii "Base.Data.Bool.Bool"
.Llit_27:
  .quad 5
  .ascii "Float"
.Llit_28:
  .quad 6
  .ascii "String"
.Llit_29:
  .quad 3
  .ascii "Int"
.Llit_30:
  .quad 26
  .ascii "Base.Effect.Core.Eff.MkEff"
.Llit_31:
  .quad 24
  .ascii "Base.Effect.Core.EffUnit"
.Llit_32:
  .quad 23
  .ascii "Base.Effect.Host.HostOp"
.Llit_33:
  .quad 20
  .ascii "Base.Effect.Core.Eff"
.Llit_34:
  .quad 29
  .ascii "Base.Effect.Core.Member.There"
.Llit_35:
  .quad 28
  .ascii "Base.Effect.Core.Member.Here"
.Llit_36:
  .quad 23
  .ascii "Base.Effect.Core.Member"
.Llit_37:
  .quad 26
  .ascii "Base.Effect.Core.rowAppend"
.Llit_38:
  .quad 23
  .ascii "Base.Effect.Core.rowRem"
.Llit_39:
  .quad 22
  .ascii "Base.Effect.Core.Named"
.Llit_40:
  .quad 23
  .ascii "Base.Effect.Core.Row.::"
.Llit_41:
  .quad 24
  .ascii "Base.Effect.Core.Row.Nil"
.Llit_42:
  .quad 20
  .ascii "Base.Effect.Core.Row"
.Llit_43:
  .quad 4
  .ascii "todo"
.Llit_44:
  .quad 6
  .ascii "assert"
.Llit_45:
  .quad 24
  .ascii "Base.Effect.Core.runMain"
.Llit_46:
  .quad 24
  .ascii "Base.Effect.Core.runPure"
.Llit_47:
  .quad 22
  .ascii "Base.Effect.Core.raise"
.Llit_48:
  .quad 23
  .ascii "Base.Effect.Core.weaken"
.Llit_49:
  .quad 29
  .ascii "Base.Effect.Core.handleWithAt"
.Llit_50:
  .quad 27
  .ascii "Base.Effect.Core.handleWith"
.Llit_51:
  .quad 22
  .ascii "Base.Effect.Core.sigFn"
.Llit_52:
  .quad 28
  .ascii "Base.Effect.Core.performCore"
.Llit_53:
  .quad 27
  .ascii "Base.Effect.Core.sendCoreId"
.Llit_54:
  .quad 25
  .ascii "Base.Effect.Core.sendCore"
.Llit_55:
  .quad 6
  .ascii "Atomic"
.Llit_56:
  .quad 7
  .ascii "Condvar"
.Llit_57:
  .quad 5
  .ascii "Mutex"
.Llit_58:
  .quad 6
  .ascii "Thread"
.Llit_59:
  .quad 14
  .ascii "_VecFlatMarker"
.Llit_60:
  .quad 17
  .ascii "Base.Data.Vec.get"
.Llit_61:
  .quad 17
  .ascii "Base.Data.Vec.Vec"
.Llit_62:
  .quad 26
  .ascii "Base.Data.Unit.Unit.MkUnit"
.Llit_63:
  .quad 19
  .ascii "Base.Data.Unit.Unit"
.Llit_64:
  .quad 6
  .ascii "LinFun"
.Llit_65:
  .quad 5
  .ascii "Array"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_LangItem_x46_langItemText
vuna_Vuna_x46_Compiler_x46_Base_x46_LangItem_x46_langItemText:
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
  cmp rbx, 65
  jne .L1
  lea rax, [rip + .Llit_0]
  jmp .L2
  .L1:
  cmp rbx, 64
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  cmp rbx, 63
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  jmp .L6
  .L5:
  cmp rbx, 62
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_3]
  jmp .L8
  .L7:
  cmp rbx, 61
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_4]
  jmp .L10
  .L9:
  cmp rbx, 60
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_5]
  jmp .L12
  .L11:
  cmp rbx, 59
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_6]
  jmp .L14
  .L13:
  cmp rbx, 58
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_7]
  jmp .L16
  .L15:
  cmp rbx, 57
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_8]
  jmp .L18
  .L17:
  cmp rbx, 56
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_9]
  jmp .L20
  .L19:
  cmp rbx, 55
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_10]
  jmp .L22
  .L21:
  cmp rbx, 54
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_11]
  jmp .L24
  .L23:
  cmp rbx, 53
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_12]
  jmp .L26
  .L25:
  cmp rbx, 52
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_13]
  jmp .L28
  .L27:
  cmp rbx, 51
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_14]
  jmp .L30
  .L29:
  cmp rbx, 50
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_15]
  jmp .L32
  .L31:
  cmp rbx, 49
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_16]
  jmp .L34
  .L33:
  cmp rbx, 48
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_17]
  jmp .L36
  .L35:
  cmp rbx, 47
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_18]
  jmp .L38
  .L37:
  cmp rbx, 46
  jne .L39
  .L37x:
  lea rax, [rip + .Llit_19]
  jmp .L40
  .L39:
  cmp rbx, 45
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_20]
  jmp .L42
  .L41:
  cmp rbx, 44
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_21]
  jmp .L44
  .L43:
  cmp rbx, 43
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_22]
  jmp .L46
  .L45:
  cmp rbx, 42
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_23]
  jmp .L48
  .L47:
  cmp rbx, 41
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_24]
  jmp .L50
  .L49:
  cmp rbx, 40
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_25]
  jmp .L52
  .L51:
  cmp rbx, 39
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_26]
  jmp .L54
  .L53:
  cmp rbx, 38
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_27]
  jmp .L56
  .L55:
  cmp rbx, 37
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_28]
  jmp .L58
  .L57:
  cmp rbx, 36
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_29]
  jmp .L60
  .L59:
  cmp rbx, 35
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_30]
  jmp .L62
  .L61:
  cmp rbx, 34
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_31]
  jmp .L64
  .L63:
  cmp rbx, 33
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_32]
  jmp .L66
  .L65:
  cmp rbx, 32
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_33]
  jmp .L68
  .L67:
  cmp rbx, 31
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_34]
  jmp .L70
  .L69:
  cmp rbx, 30
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_35]
  jmp .L72
  .L71:
  cmp rbx, 29
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_36]
  jmp .L74
  .L73:
  cmp rbx, 28
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_37]
  jmp .L76
  .L75:
  cmp rbx, 27
  jne .L77
  .L75x:
  lea rax, [rip + .Llit_38]
  jmp .L78
  .L77:
  cmp rbx, 26
  jne .L79
  .L77x:
  lea rax, [rip + .Llit_39]
  jmp .L80
  .L79:
  cmp rbx, 25
  jne .L81
  .L79x:
  lea rax, [rip + .Llit_40]
  jmp .L82
  .L81:
  cmp rbx, 24
  jne .L83
  .L81x:
  lea rax, [rip + .Llit_41]
  jmp .L84
  .L83:
  cmp rbx, 23
  jne .L85
  .L83x:
  lea rax, [rip + .Llit_42]
  jmp .L86
  .L85:
  cmp rbx, 22
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_43]
  jmp .L88
  .L87:
  cmp rbx, 21
  jne .L89
  .L87x:
  lea rax, [rip + .Llit_44]
  jmp .L90
  .L89:
  cmp rbx, 20
  jne .L91
  .L89x:
  lea rax, [rip + .Llit_45]
  jmp .L92
  .L91:
  cmp rbx, 19
  jne .L93
  .L91x:
  lea rax, [rip + .Llit_46]
  jmp .L94
  .L93:
  cmp rbx, 18
  jne .L95
  .L93x:
  lea rax, [rip + .Llit_47]
  jmp .L96
  .L95:
  cmp rbx, 17
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_48]
  jmp .L98
  .L97:
  cmp rbx, 16
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_49]
  jmp .L100
  .L99:
  cmp rbx, 15
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_50]
  jmp .L102
  .L101:
  cmp rbx, 14
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_51]
  jmp .L104
  .L103:
  cmp rbx, 13
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_52]
  jmp .L106
  .L105:
  cmp rbx, 12
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_53]
  jmp .L108
  .L107:
  cmp rbx, 11
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_54]
  jmp .L110
  .L109:
  cmp rbx, 10
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_55]
  jmp .L112
  .L111:
  cmp rbx, 9
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_56]
  jmp .L114
  .L113:
  cmp rbx, 8
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_57]
  jmp .L116
  .L115:
  cmp rbx, 7
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_58]
  jmp .L118
  .L117:
  cmp rbx, 6
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_59]
  jmp .L120
  .L119:
  cmp rbx, 5
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_60]
  jmp .L122
  .L121:
  cmp rbx, 4
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_61]
  jmp .L124
  .L123:
  cmp rbx, 3
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_62]
  jmp .L126
  .L125:
  cmp rbx, 2
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_63]
  jmp .L128
  .L127:
  cmp rbx, 1
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_64]
  jmp .L130
  .L129:
  test rbx, rbx
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_65]
  jmp .L132
  .L131:
  call rt_trap_impossible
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
