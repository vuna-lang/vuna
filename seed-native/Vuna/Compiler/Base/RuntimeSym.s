.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 12
  .ascii "@ir@showBool"
.Llit_1:
  .quad 13
  .ascii "@ir@showFloat"
.Llit_2:
  .quad 11
  .ascii "@ir@showStr"
.Llit_3:
  .quad 11
  .ascii "@ir@showNat"
.Llit_4:
  .quad 11
  .ascii "@ir@showInt"
.Llit_5:
  .quad 6
  .ascii "@ir@at"
.Llit_6:
  .quad 11
  .ascii "@ir@natSucc"
.Llit_7:
  .quad 20
  .ascii "@vuna@prim_eff_spawn"
.Llit_8:
  .quad 18
  .ascii "@vuna@host@getArgs"
.Llit_9:
  .quad 35
  .ascii "@vuna@prim_eff_getArgs_process_host"
.Llit_10:
  .quad 20
  .ascii "@vuna@prim_eff_runIn"
.Llit_11:
  .quad 19
  .ascii "@vuna@host@tryRunIn"
.Llit_12:
  .quad 21
  .ascii "@vuna@host@tryReadDir"
.Llit_13:
  .quad 22
  .ascii "@vuna@prim_eff_getArgs"
.Llit_14:
  .quad 11
  .ascii "arrayToList"
.Llit_15:
  .quad 22
  .ascii "@vuna@prim_marrToArray"
.Llit_16:
  .quad 24
  .ascii "@vuna@prim_marrFromArray"
.Llit_17:
  .quad 23
  .ascii "@vuna@prim_marrFromList"
.Llit_18:
  .quad 13
  .ascii "arrayFromList"
.Llit_19:
  .quad 16
  .ascii "strSubstTemplate"
.Llit_20:
  .quad 13
  .ascii "strConcatMany"
.Llit_21:
  .quad 7
  .ascii "strPack"
.Llit_22:
  .quad 9
  .ascii "strUnpack"
.Llit_23:
  .quad 36
  .ascii "@vuna@prim_eff_atomicCompareExchange"
.Llit_24:
  .quad 29
  .ascii "@vuna@prim_eff_atomicExchange"
.Llit_25:
  .quad 29
  .ascii "@vuna@prim_eff_atomicFetchAdd"
.Llit_26:
  .quad 26
  .ascii "@vuna@prim_eff_atomicStore"
.Llit_27:
  .quad 25
  .ascii "@vuna@prim_eff_atomicLoad"
.Llit_28:
  .quad 24
  .ascii "@vuna@prim_eff_atomicNew"
.Llit_29:
  .quad 31
  .ascii "@vuna@prim_eff_condvarBroadcast"
.Llit_30:
  .quad 28
  .ascii "@vuna@prim_eff_condvarSignal"
.Llit_31:
  .quad 26
  .ascii "@vuna@prim_eff_condvarWait"
.Llit_32:
  .quad 25
  .ascii "@vuna@prim_eff_condvarNew"
.Llit_33:
  .quad 26
  .ascii "@vuna@prim_eff_mutexUnlock"
.Llit_34:
  .quad 27
  .ascii "@vuna@prim_eff_mutexTryLock"
.Llit_35:
  .quad 24
  .ascii "@vuna@prim_eff_mutexLock"
.Llit_36:
  .quad 23
  .ascii "@vuna@prim_eff_mutexNew"
.Llit_37:
  .quad 32
  .ascii "@vuna@prim_eff_threadParallelism"
.Llit_38:
  .quad 23
  .ascii "@vuna@prim_eff_threadId"
.Llit_39:
  .quad 26
  .ascii "@vuna@prim_eff_threadYield"
.Llit_40:
  .quad 27
  .ascii "@vuna@prim_eff_threadDetach"
.Llit_41:
  .quad 25
  .ascii "@vuna@prim_eff_threadJoin"
.Llit_42:
  .quad 26
  .ascii "@vuna@prim_eff_threadSpawn"
.Llit_43:
  .quad 17
  .ascii "@vuna@obs@spanLab"
.Llit_44:
  .quad 20
  .ascii "@vuna@obs@sampleStop"
.Llit_45:
  .quad 21
  .ascii "@vuna@obs@sampleStart"
.Llit_46:
  .quad 17
  .ascii "@vuna@obs@spanEnd"
.Llit_47:
  .quad 19
  .ascii "@vuna@obs@spanBegin"
.Llit_48:
  .quad 14
  .ascii "@vuna@obs@mark"
.Llit_49:
  .quad 17
  .ascii "@vuna@obs@counter"
.Llit_50:
  .quad 14
  .ascii "@vuna@obs@span"
.Llit_51:
  .quad 15
  .ascii "@vuna@obs@level"
.Llit_52:
  .quad 14
  .ascii "@vuna@log@emit"
.Llit_53:
  .quad 12
  .ascii "@vuna@log@on"
.Llit_54:
  .quad 23
  .ascii "@vuna@prim_eff_realPath"
.Llit_55:
  .quad 23
  .ascii "@vuna@prim_eff_execPath"
.Llit_56:
  .quad 21
  .ascii "@vuna@prim_eff_getcwd"
.Llit_57:
  .quad 21
  .ascii "@vuna@prim_eff_getenv"
.Llit_58:
  .quad 27
  .ascii "@vuna@host@tryNetSendWithin"
.Llit_59:
  .quad 27
  .ascii "@vuna@host@tryNetRecvWithin"
.Llit_60:
  .quad 29
  .ascii "@vuna@host@tryNetAcceptWithin"
.Llit_61:
  .quad 24
  .ascii "@vuna@host@tryNetConnect"
.Llit_62:
  .quad 22
  .ascii "@vuna@host@tryNetClose"
.Llit_63:
  .quad 21
  .ascii "@vuna@host@tryNetSend"
.Llit_64:
  .quad 21
  .ascii "@vuna@host@tryNetRecv"
.Llit_65:
  .quad 23
  .ascii "@vuna@host@tryNetAccept"
.Llit_66:
  .quad 21
  .ascii "@vuna@host@tryNetPort"
.Llit_67:
  .quad 23
  .ascii "@vuna@host@tryNetListen"
.Llit_68:
  .quad 19
  .ascii "@vuna@prim_eff_wait"
.Llit_69:
  .quad 20
  .ascii "@vuna@host@readBytes"
.Llit_70:
  .quad 19
  .ascii "@vuna@host@readLine"
.Llit_71:
  .quad 17
  .ascii "@vuna@host@exitOp"
.Llit_72:
  .quad 32
  .ascii "@vuna@prim_eff_exit_process_host"
.Llit_73:
  .quad 19
  .ascii "@vuna@host@realPath"
.Llit_74:
  .quad 19
  .ascii "@vuna@host@execPath"
.Llit_75:
  .quad 17
  .ascii "@vuna@host@getcwd"
.Llit_76:
  .quad 17
  .ascii "@vuna@host@getenv"
.Llit_77:
  .quad 16
  .ascii "@vuna@host@sleep"
.Llit_78:
  .quad 14
  .ascii "effTimeUs_host"
.Llit_79:
  .quad 19
  .ascii "@vuna@prim_eff_exit"
.Llit_80:
  .quad 16
  .ascii "@vuna@host@isTty"
.Llit_81:
  .quad 30
  .ascii "@vuna@host@tryMakeDirExclusive"
.Llit_82:
  .quad 21
  .ascii "@vuna@host@trySymlink"
.Llit_83:
  .quad 20
  .ascii "@vuna@host@tryRename"
.Llit_84:
  .quad 24
  .ascii "@vuna@host@tryRemoveTree"
.Llit_85:
  .quad 24
  .ascii "@vuna@host@tryRemoveFile"
.Llit_86:
  .quad 21
  .ascii "@vuna@host@tryMakeDir"
.Llit_87:
  .quad 25
  .ascii "@vuna@host@tryIsDirectory"
.Llit_88:
  .quad 29
  .ascii "@vuna@host@tryWriteFileAtomic"
.Llit_89:
  .quad 23
  .ascii "@vuna@host@tryWriteFile"
.Llit_90:
  .quad 27
  .ascii "@vuna@host@tryReadFileRange"
.Llit_91:
  .quad 22
  .ascii "@vuna@host@tryReadFile"
.Llit_92:
  .quad 25
  .ascii "@vuna@prim_eff_hostStatus"
.Llit_93:
  .quad 19
  .ascii "@vuna@host@fileSize"
.Llit_94:
  .quad 20
  .ascii "@vuna@host@fileMtime"
.Llit_95:
  .quad 21
  .ascii "@vuna@host@fileExists"
.Llit_96:
  .quad 24
  .ascii "@vuna@prim_eff_readBytes"
.Llit_97:
  .quad 23
  .ascii "@vuna@prim_eff_readLine"
.Llit_98:
  .quad 21
  .ascii "@vuna@prim_eff_eprint"
.Llit_99:
  .quad 16
  .ascii "@vuna@host@print"
.Llit_100:
  .quad 20
  .ascii "@vuna@prim_eff_print"
.Llit_101:
  .quad 24
  .ascii "@vuna@prim_regionRelease"
.Llit_102:
  .quad 23
  .ascii "@vuna@prim_regionFinish"
.Llit_103:
  .quad 20
  .ascii "@vuna@prim_regionNew"
.Llit_104:
  .quad 22
  .ascii "@vuna@prim_regionClear"
.Llit_105:
  .quad 27
  .ascii "@vuna@prim_regionAppendChar"
.Llit_106:
  .quad 23
  .ascii "@vuna@prim_regionAppend"
.Llit_107:
  .quad 23
  .ascii "@vuna@prim_mbufToString"
.Llit_108:
  .quad 20
  .ascii "@vuna@prim_mbufClear"
.Llit_109:
  .quad 18
  .ascii "@vuna@prim_mbufLen"
.Llit_110:
  .quad 25
  .ascii "@vuna@prim_mbufAppendChar"
.Llit_111:
  .quad 21
  .ascii "@vuna@prim_mbufAppend"
.Llit_112:
  .quad 18
  .ascii "@vuna@prim_mbufNew"
.Llit_113:
  .quad 21
  .ascii "@vuna@prim_dynToArray"
.Llit_114:
  .quad 19
  .ascii "@vuna@prim_dynClear"
.Llit_115:
  .quad 17
  .ascii "@vuna@prim_dynLen"
.Llit_116:
  .quad 18
  .ascii "@vuna@prim_dynPush"
.Llit_117:
  .quad 17
  .ascii "@vuna@prim_dynSet"
.Llit_118:
  .quad 17
  .ascii "@vuna@prim_dynGet"
.Llit_119:
  .quad 17
  .ascii "@vuna@prim_dynNew"
.Llit_120:
  .quad 18
  .ascii "@vuna@prim_marrLen"
.Llit_121:
  .quad 18
  .ascii "@vuna@prim_marrSet"
.Llit_122:
  .quad 18
  .ascii "@vuna@prim_marrGet"
.Llit_123:
  .quad 18
  .ascii "@vuna@prim_marrNew"
.Llit_124:
  .quad 20
  .ascii "@vuna@prim_mrefWrite"
.Llit_125:
  .quad 19
  .ascii "@vuna@prim_mrefRead"
.Llit_126:
  .quad 18
  .ascii "@vuna@prim_mrefNew"
.Llit_127:
  .quad 20
  .ascii "@vuna@prim_eff_sleep"
.Llit_128:
  .quad 9
  .ascii "effTimeUs"
.Llit_129:
  .quad 11
  .ascii "bi_ge_float"
.Llit_130:
  .quad 11
  .ascii "bi_gt_float"
.Llit_131:
  .quad 11
  .ascii "bi_le_float"
.Llit_132:
  .quad 11
  .ascii "bi_lt_float"
.Llit_133:
  .quad 12
  .ascii "bi_neq_float"
.Llit_134:
  .quad 11
  .ascii "bi_eq_float"
.Llit_135:
  .quad 12
  .ascii "bi_div_float"
.Llit_136:
  .quad 12
  .ascii "bi_mul_float"
.Llit_137:
  .quad 12
  .ascii "bi_sub_float"
.Llit_138:
  .quad 12
  .ascii "bi_add_float"
.Llit_139:
  .quad 9
  .ascii "floatSqrt"
.Llit_140:
  .quad 8
  .ascii "floatAbs"
.Llit_141:
  .quad 12
  .ascii "intFromFloat"
.Llit_142:
  .quad 12
  .ascii "floatFromInt"
.Llit_143:
  .quad 12
  .ascii "strFromFloat"
.Llit_144:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_145:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_146:
  .quad 10
  .ascii "bi_le_bool"
.Llit_147:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_148:
  .quad 9
  .ascii "bi_ge_str"
.Llit_149:
  .quad 9
  .ascii "bi_gt_str"
.Llit_150:
  .quad 9
  .ascii "bi_le_str"
.Llit_151:
  .quad 9
  .ascii "bi_lt_str"
.Llit_152:
  .quad 9
  .ascii "bi_ge_int"
.Llit_153:
  .quad 9
  .ascii "bi_gt_int"
.Llit_154:
  .quad 9
  .ascii "bi_le_int"
.Llit_155:
  .quad 9
  .ascii "bi_lt_int"
.Llit_156:
  .quad 10
  .ascii "bi_neq_str"
.Llit_157:
  .quad 9
  .ascii "bi_eq_str"
.Llit_158:
  .quad 10
  .ascii "bi_neq_int"
.Llit_159:
  .quad 9
  .ascii "bi_eq_int"
.Llit_160:
  .quad 4
  .ascii "todo"
.Llit_161:
  .quad 6
  .ascii "assert"
.Llit_162:
  .quad 9
  .ascii "prim_fail"
.Llit_163:
  .quad 15
  .ascii "prim_cleanupPop"
.Llit_164:
  .quad 16
  .ascii "prim_cleanupPush"
.Llit_165:
  .quad 15
  .ascii "prim_effectSelf"
.Llit_166:
  .quad 19
  .ascii "prim_effectHandleId"
.Llit_167:
  .quad 20
  .ascii "prim_effectPerformId"
.Llit_168:
  .quad 17
  .ascii "@vuna@prim_vecGet"
.Llit_169:
  .quad 23
  .ascii "@vuna@prim_vecFromArray"
.Llit_170:
  .quad 21
  .ascii "@vuna@prim_vecToArray"
.Llit_171:
  .quad 9
  .ascii "arrayMake"
.Llit_172:
  .quad 13
  .ascii "arrayRemoveAt"
.Llit_173:
  .quad 13
  .ascii "arrayInsertAt"
.Llit_174:
  .quad 8
  .ascii "arraySet"
.Llit_175:
  .quad 8
  .ascii "arrayGet"
.Llit_176:
  .quad 10
  .ascii "arrayEmpty"
.Llit_177:
  .quad 11
  .ascii "arrayLength"
.Llit_178:
  .quad 10
  .ascii "natFromInt"
.Llit_179:
  .quad 8
  .ascii "natToInt"
.Llit_180:
  .quad 6
  .ascii "natDiv"
.Llit_181:
  .quad 6
  .ascii "natMul"
.Llit_182:
  .quad 6
  .ascii "natSub"
.Llit_183:
  .quad 6
  .ascii "natAdd"
.Llit_184:
  .quad 18
  .ascii "@vuna@prim@fromObj"
.Llit_185:
  .quad 16
  .ascii "@vuna@prim@toObj"
.Llit_186:
  .quad 10
  .ascii "prim_erase"
.Llit_187:
  .quad 7
  .ascii "strShow"
.Llit_188:
  .quad 12
  .ascii "strSubstring"
.Llit_189:
  .quad 5
  .ascii "strAt"
.Llit_190:
  .quad 8
  .ascii "effectId"
.Llit_191:
  .quad 7
  .ascii "strHash"
.Llit_192:
  .quad 9
  .ascii "strLength"
.Llit_193:
  .quad 10
  .ascii "strFromInt"
.Llit_194:
  .quad 2
  .ascii "||"
.Llit_195:
  .quad 2
  .ascii "&&"
.Llit_196:
  .quad 2
  .ascii "++"
.Llit_197:
  .quad 6
  .ascii "bitShr"
.Llit_198:
  .quad 6
  .ascii "bitShl"
.Llit_199:
  .quad 6
  .ascii "bitNot"
.Llit_200:
  .quad 6
  .ascii "bitXor"
.Llit_201:
  .quad 5
  .ascii "bitOr"
.Llit_202:
  .quad 6
  .ascii "bitAnd"
.Llit_203:
  .quad 1
  .ascii "/"
.Llit_204:
  .quad 1
  .ascii "*"
.Llit_205:
  .quad 1
  .ascii "-"
.Llit_206:
  .quad 1
  .ascii "+"
.section .text
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractSymText
vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractSymText:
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
  cmp rbx, 206
  jne .L1
  lea rax, [rip + .Llit_0]
  jmp .L2
  .L1:
  cmp rbx, 205
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  cmp rbx, 204
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  jmp .L6
  .L5:
  cmp rbx, 203
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_3]
  jmp .L8
  .L7:
  cmp rbx, 202
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_4]
  jmp .L10
  .L9:
  cmp rbx, 201
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_5]
  jmp .L12
  .L11:
  cmp rbx, 200
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_6]
  jmp .L14
  .L13:
  cmp rbx, 199
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_7]
  jmp .L16
  .L15:
  cmp rbx, 198
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_8]
  jmp .L18
  .L17:
  cmp rbx, 197
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_9]
  jmp .L20
  .L19:
  cmp rbx, 196
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_10]
  jmp .L22
  .L21:
  cmp rbx, 195
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_11]
  jmp .L24
  .L23:
  cmp rbx, 194
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_12]
  jmp .L26
  .L25:
  cmp rbx, 193
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_13]
  jmp .L28
  .L27:
  cmp rbx, 192
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_14]
  jmp .L30
  .L29:
  cmp rbx, 191
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_15]
  jmp .L32
  .L31:
  cmp rbx, 190
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_16]
  jmp .L34
  .L33:
  cmp rbx, 189
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_17]
  jmp .L36
  .L35:
  cmp rbx, 188
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_18]
  jmp .L38
  .L37:
  cmp rbx, 187
  jne .L39
  .L37x:
  lea rax, [rip + .Llit_19]
  jmp .L40
  .L39:
  cmp rbx, 186
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_20]
  jmp .L42
  .L41:
  cmp rbx, 185
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_21]
  jmp .L44
  .L43:
  cmp rbx, 184
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_22]
  jmp .L46
  .L45:
  cmp rbx, 183
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_23]
  jmp .L48
  .L47:
  cmp rbx, 182
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_24]
  jmp .L50
  .L49:
  cmp rbx, 181
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_25]
  jmp .L52
  .L51:
  cmp rbx, 180
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_26]
  jmp .L54
  .L53:
  cmp rbx, 179
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_27]
  jmp .L56
  .L55:
  cmp rbx, 178
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_28]
  jmp .L58
  .L57:
  cmp rbx, 177
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_29]
  jmp .L60
  .L59:
  cmp rbx, 176
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_30]
  jmp .L62
  .L61:
  cmp rbx, 175
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_31]
  jmp .L64
  .L63:
  cmp rbx, 174
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_32]
  jmp .L66
  .L65:
  cmp rbx, 173
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_33]
  jmp .L68
  .L67:
  cmp rbx, 172
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_34]
  jmp .L70
  .L69:
  cmp rbx, 171
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_35]
  jmp .L72
  .L71:
  cmp rbx, 170
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_36]
  jmp .L74
  .L73:
  cmp rbx, 169
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_37]
  jmp .L76
  .L75:
  cmp rbx, 168
  jne .L77
  .L75x:
  lea rax, [rip + .Llit_38]
  jmp .L78
  .L77:
  cmp rbx, 167
  jne .L79
  .L77x:
  lea rax, [rip + .Llit_39]
  jmp .L80
  .L79:
  cmp rbx, 166
  jne .L81
  .L79x:
  lea rax, [rip + .Llit_40]
  jmp .L82
  .L81:
  cmp rbx, 165
  jne .L83
  .L81x:
  lea rax, [rip + .Llit_41]
  jmp .L84
  .L83:
  cmp rbx, 164
  jne .L85
  .L83x:
  lea rax, [rip + .Llit_42]
  jmp .L86
  .L85:
  cmp rbx, 163
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_43]
  jmp .L88
  .L87:
  cmp rbx, 162
  jne .L89
  .L87x:
  lea rax, [rip + .Llit_44]
  jmp .L90
  .L89:
  cmp rbx, 161
  jne .L91
  .L89x:
  lea rax, [rip + .Llit_45]
  jmp .L92
  .L91:
  cmp rbx, 160
  jne .L93
  .L91x:
  lea rax, [rip + .Llit_46]
  jmp .L94
  .L93:
  cmp rbx, 159
  jne .L95
  .L93x:
  lea rax, [rip + .Llit_47]
  jmp .L96
  .L95:
  cmp rbx, 158
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_48]
  jmp .L98
  .L97:
  cmp rbx, 157
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_49]
  jmp .L100
  .L99:
  cmp rbx, 156
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_50]
  jmp .L102
  .L101:
  cmp rbx, 155
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_51]
  jmp .L104
  .L103:
  cmp rbx, 154
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_52]
  jmp .L106
  .L105:
  cmp rbx, 153
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_53]
  jmp .L108
  .L107:
  cmp rbx, 152
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_54]
  jmp .L110
  .L109:
  cmp rbx, 151
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_55]
  jmp .L112
  .L111:
  cmp rbx, 150
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_56]
  jmp .L114
  .L113:
  cmp rbx, 149
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_57]
  jmp .L116
  .L115:
  cmp rbx, 148
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_58]
  jmp .L118
  .L117:
  cmp rbx, 147
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_59]
  jmp .L120
  .L119:
  cmp rbx, 146
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_60]
  jmp .L122
  .L121:
  cmp rbx, 145
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_61]
  jmp .L124
  .L123:
  cmp rbx, 144
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_62]
  jmp .L126
  .L125:
  cmp rbx, 143
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_63]
  jmp .L128
  .L127:
  cmp rbx, 142
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_64]
  jmp .L130
  .L129:
  cmp rbx, 141
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_65]
  jmp .L132
  .L131:
  cmp rbx, 140
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_66]
  jmp .L134
  .L133:
  cmp rbx, 139
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_67]
  jmp .L136
  .L135:
  cmp rbx, 138
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_68]
  jmp .L138
  .L137:
  cmp rbx, 137
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_69]
  jmp .L140
  .L139:
  cmp rbx, 136
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_70]
  jmp .L142
  .L141:
  cmp rbx, 135
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_71]
  jmp .L144
  .L143:
  cmp rbx, 134
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_72]
  jmp .L146
  .L145:
  cmp rbx, 133
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_73]
  jmp .L148
  .L147:
  cmp rbx, 132
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_74]
  jmp .L150
  .L149:
  cmp rbx, 131
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_75]
  jmp .L152
  .L151:
  cmp rbx, 130
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_76]
  jmp .L154
  .L153:
  cmp rbx, 129
  jne .L155
  .L153x:
  lea rax, [rip + .Llit_77]
  jmp .L156
  .L155:
  cmp rbx, 128
  jne .L157
  .L155x:
  lea rax, [rip + .Llit_78]
  jmp .L158
  .L157:
  cmp rbx, 127
  jne .L159
  .L157x:
  lea rax, [rip + .Llit_79]
  jmp .L160
  .L159:
  cmp rbx, 126
  jne .L161
  .L159x:
  lea rax, [rip + .Llit_80]
  jmp .L162
  .L161:
  cmp rbx, 125
  jne .L163
  .L161x:
  lea rax, [rip + .Llit_81]
  jmp .L164
  .L163:
  cmp rbx, 124
  jne .L165
  .L163x:
  lea rax, [rip + .Llit_82]
  jmp .L166
  .L165:
  cmp rbx, 123
  jne .L167
  .L165x:
  lea rax, [rip + .Llit_83]
  jmp .L168
  .L167:
  cmp rbx, 122
  jne .L169
  .L167x:
  lea rax, [rip + .Llit_84]
  jmp .L170
  .L169:
  cmp rbx, 121
  jne .L171
  .L169x:
  lea rax, [rip + .Llit_85]
  jmp .L172
  .L171:
  cmp rbx, 120
  jne .L173
  .L171x:
  lea rax, [rip + .Llit_86]
  jmp .L174
  .L173:
  cmp rbx, 119
  jne .L175
  .L173x:
  lea rax, [rip + .Llit_87]
  jmp .L176
  .L175:
  cmp rbx, 118
  jne .L177
  .L175x:
  lea rax, [rip + .Llit_88]
  jmp .L178
  .L177:
  cmp rbx, 117
  jne .L179
  .L177x:
  lea rax, [rip + .Llit_89]
  jmp .L180
  .L179:
  cmp rbx, 116
  jne .L181
  .L179x:
  lea rax, [rip + .Llit_90]
  jmp .L182
  .L181:
  cmp rbx, 115
  jne .L183
  .L181x:
  lea rax, [rip + .Llit_91]
  jmp .L184
  .L183:
  cmp rbx, 114
  jne .L185
  .L183x:
  lea rax, [rip + .Llit_92]
  jmp .L186
  .L185:
  cmp rbx, 113
  jne .L187
  .L185x:
  lea rax, [rip + .Llit_93]
  jmp .L188
  .L187:
  cmp rbx, 112
  jne .L189
  .L187x:
  lea rax, [rip + .Llit_94]
  jmp .L190
  .L189:
  cmp rbx, 111
  jne .L191
  .L189x:
  lea rax, [rip + .Llit_95]
  jmp .L192
  .L191:
  cmp rbx, 110
  jne .L193
  .L191x:
  lea rax, [rip + .Llit_96]
  jmp .L194
  .L193:
  cmp rbx, 109
  jne .L195
  .L193x:
  lea rax, [rip + .Llit_97]
  jmp .L196
  .L195:
  cmp rbx, 108
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_98]
  jmp .L198
  .L197:
  cmp rbx, 107
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_99]
  jmp .L200
  .L199:
  cmp rbx, 106
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_100]
  jmp .L202
  .L201:
  cmp rbx, 105
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_101]
  jmp .L204
  .L203:
  cmp rbx, 104
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_102]
  jmp .L206
  .L205:
  cmp rbx, 103
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_103]
  jmp .L208
  .L207:
  cmp rbx, 102
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_104]
  jmp .L210
  .L209:
  cmp rbx, 101
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_105]
  jmp .L212
  .L211:
  cmp rbx, 100
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_106]
  jmp .L214
  .L213:
  cmp rbx, 99
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_107]
  jmp .L216
  .L215:
  cmp rbx, 98
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_108]
  jmp .L218
  .L217:
  cmp rbx, 97
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_109]
  jmp .L220
  .L219:
  cmp rbx, 96
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_110]
  jmp .L222
  .L221:
  cmp rbx, 95
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_111]
  jmp .L224
  .L223:
  cmp rbx, 94
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_112]
  jmp .L226
  .L225:
  cmp rbx, 93
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_113]
  jmp .L228
  .L227:
  cmp rbx, 92
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_114]
  jmp .L230
  .L229:
  cmp rbx, 91
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_115]
  jmp .L232
  .L231:
  cmp rbx, 90
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_116]
  jmp .L234
  .L233:
  cmp rbx, 89
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_117]
  jmp .L236
  .L235:
  cmp rbx, 88
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_118]
  jmp .L238
  .L237:
  cmp rbx, 87
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_119]
  jmp .L240
  .L239:
  cmp rbx, 86
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_120]
  jmp .L242
  .L241:
  cmp rbx, 85
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_121]
  jmp .L244
  .L243:
  cmp rbx, 84
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_122]
  jmp .L246
  .L245:
  cmp rbx, 83
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_123]
  jmp .L248
  .L247:
  cmp rbx, 82
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_124]
  jmp .L250
  .L249:
  cmp rbx, 81
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_125]
  jmp .L252
  .L251:
  cmp rbx, 80
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_126]
  jmp .L254
  .L253:
  cmp rbx, 79
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_127]
  jmp .L256
  .L255:
  cmp rbx, 78
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_128]
  jmp .L258
  .L257:
  cmp rbx, 77
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_129]
  jmp .L260
  .L259:
  cmp rbx, 76
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_130]
  jmp .L262
  .L261:
  cmp rbx, 75
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_131]
  jmp .L264
  .L263:
  cmp rbx, 74
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_132]
  jmp .L266
  .L265:
  cmp rbx, 73
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_133]
  jmp .L268
  .L267:
  cmp rbx, 72
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_134]
  jmp .L270
  .L269:
  cmp rbx, 71
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_135]
  jmp .L272
  .L271:
  cmp rbx, 70
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_136]
  jmp .L274
  .L273:
  cmp rbx, 69
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_137]
  jmp .L276
  .L275:
  cmp rbx, 68
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_138]
  jmp .L278
  .L277:
  cmp rbx, 67
  jne .L279
  .L277x:
  lea rax, [rip + .Llit_139]
  jmp .L280
  .L279:
  cmp rbx, 66
  jne .L281
  .L279x:
  lea rax, [rip + .Llit_140]
  jmp .L282
  .L281:
  cmp rbx, 65
  jne .L283
  .L281x:
  lea rax, [rip + .Llit_141]
  jmp .L284
  .L283:
  cmp rbx, 64
  jne .L285
  .L283x:
  lea rax, [rip + .Llit_142]
  jmp .L286
  .L285:
  cmp rbx, 63
  jne .L287
  .L285x:
  lea rax, [rip + .Llit_143]
  jmp .L288
  .L287:
  cmp rbx, 62
  jne .L289
  .L287x:
  lea rax, [rip + .Llit_144]
  jmp .L290
  .L289:
  cmp rbx, 61
  jne .L291
  .L289x:
  lea rax, [rip + .Llit_145]
  jmp .L292
  .L291:
  cmp rbx, 60
  jne .L293
  .L291x:
  lea rax, [rip + .Llit_146]
  jmp .L294
  .L293:
  cmp rbx, 59
  jne .L295
  .L293x:
  lea rax, [rip + .Llit_147]
  jmp .L296
  .L295:
  cmp rbx, 58
  jne .L297
  .L295x:
  lea rax, [rip + .Llit_148]
  jmp .L298
  .L297:
  cmp rbx, 57
  jne .L299
  .L297x:
  lea rax, [rip + .Llit_149]
  jmp .L300
  .L299:
  cmp rbx, 56
  jne .L301
  .L299x:
  lea rax, [rip + .Llit_150]
  jmp .L302
  .L301:
  cmp rbx, 55
  jne .L303
  .L301x:
  lea rax, [rip + .Llit_151]
  jmp .L304
  .L303:
  cmp rbx, 54
  jne .L305
  .L303x:
  lea rax, [rip + .Llit_152]
  jmp .L306
  .L305:
  cmp rbx, 53
  jne .L307
  .L305x:
  lea rax, [rip + .Llit_153]
  jmp .L308
  .L307:
  cmp rbx, 52
  jne .L309
  .L307x:
  lea rax, [rip + .Llit_154]
  jmp .L310
  .L309:
  cmp rbx, 51
  jne .L311
  .L309x:
  lea rax, [rip + .Llit_155]
  jmp .L312
  .L311:
  cmp rbx, 50
  jne .L313
  .L311x:
  lea rax, [rip + .Llit_156]
  jmp .L314
  .L313:
  cmp rbx, 49
  jne .L315
  .L313x:
  lea rax, [rip + .Llit_157]
  jmp .L316
  .L315:
  cmp rbx, 48
  jne .L317
  .L315x:
  lea rax, [rip + .Llit_158]
  jmp .L318
  .L317:
  cmp rbx, 47
  jne .L319
  .L317x:
  lea rax, [rip + .Llit_159]
  jmp .L320
  .L319:
  cmp rbx, 46
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_160]
  jmp .L322
  .L321:
  cmp rbx, 45
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_161]
  jmp .L324
  .L323:
  cmp rbx, 44
  jne .L325
  .L323x:
  lea rax, [rip + .Llit_162]
  jmp .L326
  .L325:
  cmp rbx, 43
  jne .L327
  .L325x:
  lea rax, [rip + .Llit_163]
  jmp .L328
  .L327:
  cmp rbx, 42
  jne .L329
  .L327x:
  lea rax, [rip + .Llit_164]
  jmp .L330
  .L329:
  cmp rbx, 41
  jne .L331
  .L329x:
  lea rax, [rip + .Llit_165]
  jmp .L332
  .L331:
  cmp rbx, 40
  jne .L333
  .L331x:
  lea rax, [rip + .Llit_166]
  jmp .L334
  .L333:
  cmp rbx, 39
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_167]
  jmp .L336
  .L335:
  cmp rbx, 38
  jne .L337
  .L335x:
  lea rax, [rip + .Llit_168]
  jmp .L338
  .L337:
  cmp rbx, 37
  jne .L339
  .L337x:
  lea rax, [rip + .Llit_169]
  jmp .L340
  .L339:
  cmp rbx, 36
  jne .L341
  .L339x:
  lea rax, [rip + .Llit_170]
  jmp .L342
  .L341:
  cmp rbx, 35
  jne .L343
  .L341x:
  lea rax, [rip + .Llit_171]
  jmp .L344
  .L343:
  cmp rbx, 34
  jne .L345
  .L343x:
  lea rax, [rip + .Llit_172]
  jmp .L346
  .L345:
  cmp rbx, 33
  jne .L347
  .L345x:
  lea rax, [rip + .Llit_173]
  jmp .L348
  .L347:
  cmp rbx, 32
  jne .L349
  .L347x:
  lea rax, [rip + .Llit_174]
  jmp .L350
  .L349:
  cmp rbx, 31
  jne .L351
  .L349x:
  lea rax, [rip + .Llit_175]
  jmp .L352
  .L351:
  cmp rbx, 30
  jne .L353
  .L351x:
  lea rax, [rip + .Llit_176]
  jmp .L354
  .L353:
  cmp rbx, 29
  jne .L355
  .L353x:
  lea rax, [rip + .Llit_177]
  jmp .L356
  .L355:
  cmp rbx, 28
  jne .L357
  .L355x:
  lea rax, [rip + .Llit_178]
  jmp .L358
  .L357:
  cmp rbx, 27
  jne .L359
  .L357x:
  lea rax, [rip + .Llit_179]
  jmp .L360
  .L359:
  cmp rbx, 26
  jne .L361
  .L359x:
  lea rax, [rip + .Llit_180]
  jmp .L362
  .L361:
  cmp rbx, 25
  jne .L363
  .L361x:
  lea rax, [rip + .Llit_181]
  jmp .L364
  .L363:
  cmp rbx, 24
  jne .L365
  .L363x:
  lea rax, [rip + .Llit_182]
  jmp .L366
  .L365:
  cmp rbx, 23
  jne .L367
  .L365x:
  lea rax, [rip + .Llit_183]
  jmp .L368
  .L367:
  cmp rbx, 22
  jne .L369
  .L367x:
  lea rax, [rip + .Llit_184]
  jmp .L370
  .L369:
  cmp rbx, 21
  jne .L371
  .L369x:
  lea rax, [rip + .Llit_185]
  jmp .L372
  .L371:
  cmp rbx, 20
  jne .L373
  .L371x:
  lea rax, [rip + .Llit_186]
  jmp .L374
  .L373:
  cmp rbx, 19
  jne .L375
  .L373x:
  lea rax, [rip + .Llit_187]
  jmp .L376
  .L375:
  cmp rbx, 18
  jne .L377
  .L375x:
  lea rax, [rip + .Llit_188]
  jmp .L378
  .L377:
  cmp rbx, 17
  jne .L379
  .L377x:
  lea rax, [rip + .Llit_189]
  jmp .L380
  .L379:
  cmp rbx, 16
  jne .L381
  .L379x:
  lea rax, [rip + .Llit_190]
  jmp .L382
  .L381:
  cmp rbx, 15
  jne .L383
  .L381x:
  lea rax, [rip + .Llit_191]
  jmp .L384
  .L383:
  cmp rbx, 14
  jne .L385
  .L383x:
  lea rax, [rip + .Llit_192]
  jmp .L386
  .L385:
  cmp rbx, 13
  jne .L387
  .L385x:
  lea rax, [rip + .Llit_193]
  jmp .L388
  .L387:
  cmp rbx, 12
  jne .L389
  .L387x:
  lea rax, [rip + .Llit_194]
  jmp .L390
  .L389:
  cmp rbx, 11
  jne .L391
  .L389x:
  lea rax, [rip + .Llit_195]
  jmp .L392
  .L391:
  cmp rbx, 10
  jne .L393
  .L391x:
  lea rax, [rip + .Llit_196]
  jmp .L394
  .L393:
  cmp rbx, 9
  jne .L395
  .L393x:
  lea rax, [rip + .Llit_197]
  jmp .L396
  .L395:
  cmp rbx, 8
  jne .L397
  .L395x:
  lea rax, [rip + .Llit_198]
  jmp .L398
  .L397:
  cmp rbx, 7
  jne .L399
  .L397x:
  lea rax, [rip + .Llit_199]
  jmp .L400
  .L399:
  cmp rbx, 6
  jne .L401
  .L399x:
  lea rax, [rip + .Llit_200]
  jmp .L402
  .L401:
  cmp rbx, 5
  jne .L403
  .L401x:
  lea rax, [rip + .Llit_201]
  jmp .L404
  .L403:
  cmp rbx, 4
  jne .L405
  .L403x:
  lea rax, [rip + .Llit_202]
  jmp .L406
  .L405:
  cmp rbx, 3
  jne .L407
  .L405x:
  lea rax, [rip + .Llit_203]
  jmp .L408
  .L407:
  cmp rbx, 2
  jne .L409
  .L407x:
  lea rax, [rip + .Llit_204]
  jmp .L410
  .L409:
  cmp rbx, 1
  jne .L411
  .L409x:
  lea rax, [rip + .Llit_205]
  jmp .L412
  .L411:
  test rbx, rbx
  jne .L413
  .L411x:
  lea rax, [rip + .Llit_206]
  jmp .L414
  .L413:
  call rt_trap_impossible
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
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractAllSyms
vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_irRtContractAllSyms:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov rax, [rip + rt_caf_Enumerate_6f4d383ea39441f9_Vuna_x36_46_x36_Compiler_x36_46_x36_Base_x36_46_x36_RuntimeSym_x36_46_x36_IrRtContractSym]
  mov qword ptr [rbp-16], rax
  mov rdx, rax
  mov rax, [rdx]
  mov qword ptr [rbp-24], rax
  cmp qword ptr [rbp-24], 0
  jne .L415
  mov rdx, [rbp-16]
  mov rax, [rdx+8]
  jmp .L416
  .L415:
  call rt_trap_impossible
  .L416:
  mov rsp, rbp
  pop rbp
  ret
.globl vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_rtTargetSupportOf
vuna_Vuna_x46_Compiler_x46_Base_x46_RuntimeSym_x46_rtTargetSupportOf:
  push rbx
  sub rsp, 8
  push rbp
  mov rbp, rsp
  sub rsp, 1696
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L417:
  mov rdx, [rbp-16]
  mov rbx, [rdx]
  cmp rbx, 206
  jne .L418
  call rt_alloc16
  mov qword ptr [rbp-40], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L419
  .L418:
  cmp rbx, 205
  jne .L420
  .L418x:
  call rt_alloc16
  mov qword ptr [rbp-48], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L421
  .L420:
  cmp rbx, 204
  jne .L422
  .L420x:
  call rt_alloc16
  mov qword ptr [rbp-56], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L423
  .L422:
  cmp rbx, 203
  jne .L424
  .L422x:
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L425
  .L424:
  cmp rbx, 202
  jne .L426
  .L424x:
  call rt_alloc16
  mov qword ptr [rbp-72], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L427
  .L426:
  cmp rbx, 201
  jne .L428
  .L426x:
  call rt_alloc16
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L429
  .L428:
  cmp rbx, 200
  jne .L430
  .L428x:
  call rt_alloc16
  mov qword ptr [rbp-88], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L431
  .L430:
  cmp rbx, 199
  jne .L432
  .L430x:
  call rt_alloc16
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L433
  .L432:
  cmp rbx, 198
  jne .L434
  .L432x:
  call rt_alloc16
  mov qword ptr [rbp-104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L435
  .L434:
  cmp rbx, 197
  jne .L436
  .L434x:
  call rt_alloc16
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L437
  .L436:
  cmp rbx, 196
  jne .L438
  .L436x:
  call rt_alloc16
  mov qword ptr [rbp-120], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L439
  .L438:
  cmp rbx, 195
  jne .L440
  .L438x:
  call rt_alloc16
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L441
  .L440:
  cmp rbx, 194
  jne .L442
  .L440x:
  call rt_alloc16
  mov qword ptr [rbp-136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L443
  .L442:
  cmp rbx, 193
  jne .L444
  .L442x:
  call rt_alloc16
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L445
  .L444:
  cmp rbx, 192
  jne .L446
  .L444x:
  call rt_alloc16
  mov qword ptr [rbp-152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L447
  .L446:
  cmp rbx, 191
  jne .L448
  .L446x:
  call rt_alloc16
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L449
  .L448:
  cmp rbx, 190
  jne .L450
  .L448x:
  call rt_alloc16
  mov qword ptr [rbp-168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L451
  .L450:
  cmp rbx, 189
  jne .L452
  .L450x:
  call rt_alloc16
  mov qword ptr [rbp-176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L453
  .L452:
  cmp rbx, 188
  jne .L454
  .L452x:
  call rt_alloc16
  mov qword ptr [rbp-184], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L455
  .L454:
  cmp rbx, 187
  jne .L456
  .L454x:
  call rt_alloc16
  mov qword ptr [rbp-192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L457
  .L456:
  cmp rbx, 186
  jne .L458
  .L456x:
  call rt_alloc16
  mov qword ptr [rbp-200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L459
  .L458:
  cmp rbx, 185
  jne .L460
  .L458x:
  call rt_alloc16
  mov qword ptr [rbp-208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L461
  .L460:
  cmp rbx, 184
  jne .L462
  .L460x:
  call rt_alloc16
  mov qword ptr [rbp-216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L463
  .L462:
  cmp rbx, 183
  jne .L464
  .L462x:
  call rt_alloc16
  mov qword ptr [rbp-224], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L465
  .L464:
  cmp rbx, 182
  jne .L466
  .L464x:
  call rt_alloc16
  mov qword ptr [rbp-232], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L467
  .L466:
  cmp rbx, 181
  jne .L468
  .L466x:
  call rt_alloc16
  mov qword ptr [rbp-240], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L469
  .L468:
  cmp rbx, 180
  jne .L470
  .L468x:
  call rt_alloc16
  mov qword ptr [rbp-248], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L471
  .L470:
  cmp rbx, 179
  jne .L472
  .L470x:
  call rt_alloc16
  mov qword ptr [rbp-256], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L473
  .L472:
  cmp rbx, 178
  jne .L474
  .L472x:
  call rt_alloc16
  mov qword ptr [rbp-264], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L475
  .L474:
  cmp rbx, 177
  jne .L476
  .L474x:
  call rt_alloc16
  mov qword ptr [rbp-272], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L477
  .L476:
  cmp rbx, 176
  jne .L478
  .L476x:
  call rt_alloc16
  mov qword ptr [rbp-280], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L479
  .L478:
  cmp rbx, 175
  jne .L480
  .L478x:
  call rt_alloc16
  mov qword ptr [rbp-288], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L481
  .L480:
  cmp rbx, 174
  jne .L482
  .L480x:
  call rt_alloc16
  mov qword ptr [rbp-296], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L483
  .L482:
  cmp rbx, 173
  jne .L484
  .L482x:
  call rt_alloc16
  mov qword ptr [rbp-304], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L485
  .L484:
  cmp rbx, 172
  jne .L486
  .L484x:
  call rt_alloc16
  mov qword ptr [rbp-312], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L487
  .L486:
  cmp rbx, 171
  jne .L488
  .L486x:
  call rt_alloc16
  mov qword ptr [rbp-320], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L489
  .L488:
  cmp rbx, 170
  jne .L490
  .L488x:
  call rt_alloc16
  mov qword ptr [rbp-328], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L491
  .L490:
  cmp rbx, 169
  jne .L492
  .L490x:
  call rt_alloc16
  mov qword ptr [rbp-336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L493
  .L492:
  cmp rbx, 168
  jne .L494
  .L492x:
  call rt_alloc16
  mov qword ptr [rbp-344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L495
  .L494:
  cmp rbx, 167
  jne .L496
  .L494x:
  call rt_alloc16
  mov qword ptr [rbp-352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L497
  .L496:
  cmp rbx, 166
  jne .L498
  .L496x:
  call rt_alloc16
  mov qword ptr [rbp-360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L499
  .L498:
  cmp rbx, 165
  jne .L500
  .L498x:
  call rt_alloc16
  mov qword ptr [rbp-368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L501
  .L500:
  cmp rbx, 164
  jne .L502
  .L500x:
  call rt_alloc16
  mov qword ptr [rbp-376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L503
  .L502:
  cmp rbx, 163
  jne .L504
  .L502x:
  call rt_alloc16
  mov qword ptr [rbp-384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L505
  .L504:
  cmp rbx, 162
  jne .L506
  .L504x:
  call rt_alloc16
  mov qword ptr [rbp-392], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L507
  .L506:
  cmp rbx, 161
  jne .L508
  .L506x:
  call rt_alloc16
  mov qword ptr [rbp-400], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L509
  .L508:
  cmp rbx, 160
  jne .L510
  .L508x:
  call rt_alloc16
  mov qword ptr [rbp-408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L511
  .L510:
  cmp rbx, 159
  jne .L512
  .L510x:
  call rt_alloc16
  mov qword ptr [rbp-416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L513
  .L512:
  cmp rbx, 158
  jne .L514
  .L512x:
  call rt_alloc16
  mov qword ptr [rbp-424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L515
  .L514:
  cmp rbx, 157
  jne .L516
  .L514x:
  call rt_alloc16
  mov qword ptr [rbp-432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L517
  .L516:
  cmp rbx, 156
  jne .L518
  .L516x:
  call rt_alloc16
  mov qword ptr [rbp-440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L519
  .L518:
  cmp rbx, 155
  jne .L520
  .L518x:
  call rt_alloc16
  mov qword ptr [rbp-448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L521
  .L520:
  cmp rbx, 154
  jne .L522
  .L520x:
  call rt_alloc16
  mov qword ptr [rbp-456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L523
  .L522:
  cmp rbx, 153
  jne .L524
  .L522x:
  call rt_alloc16
  mov qword ptr [rbp-464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L525
  .L524:
  cmp rbx, 152
  jne .L526
  .L524x:
  call rt_alloc16
  mov qword ptr [rbp-472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L527
  .L526:
  cmp rbx, 151
  jne .L528
  .L526x:
  call rt_alloc16
  mov qword ptr [rbp-480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L529
  .L528:
  cmp rbx, 150
  jne .L530
  .L528x:
  call rt_alloc16
  mov qword ptr [rbp-488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L531
  .L530:
  cmp rbx, 149
  jne .L532
  .L530x:
  call rt_alloc16
  mov qword ptr [rbp-496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L533
  .L532:
  cmp rbx, 148
  jne .L534
  .L532x:
  call rt_alloc16
  mov qword ptr [rbp-504], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L535
  .L534:
  cmp rbx, 147
  jne .L536
  .L534x:
  call rt_alloc16
  mov qword ptr [rbp-512], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L537
  .L536:
  cmp rbx, 146
  jne .L538
  .L536x:
  call rt_alloc16
  mov qword ptr [rbp-520], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L539
  .L538:
  cmp rbx, 145
  jne .L540
  .L538x:
  call rt_alloc16
  mov qword ptr [rbp-528], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L541
  .L540:
  cmp rbx, 144
  jne .L542
  .L540x:
  call rt_alloc16
  mov qword ptr [rbp-536], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L543
  .L542:
  cmp rbx, 143
  jne .L544
  .L542x:
  call rt_alloc16
  mov qword ptr [rbp-544], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L545
  .L544:
  cmp rbx, 142
  jne .L546
  .L544x:
  call rt_alloc16
  mov qword ptr [rbp-552], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L547
  .L546:
  cmp rbx, 141
  jne .L548
  .L546x:
  call rt_alloc16
  mov qword ptr [rbp-560], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L549
  .L548:
  cmp rbx, 140
  jne .L550
  .L548x:
  call rt_alloc16
  mov qword ptr [rbp-568], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L551
  .L550:
  cmp rbx, 139
  jne .L552
  .L550x:
  call rt_alloc16
  mov qword ptr [rbp-576], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L553
  .L552:
  cmp rbx, 138
  jne .L554
  .L552x:
  call rt_alloc16
  mov qword ptr [rbp-584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L555
  .L554:
  cmp rbx, 137
  jne .L556
  .L554x:
  call rt_alloc16
  mov qword ptr [rbp-592], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L557
  .L556:
  cmp rbx, 136
  jne .L558
  .L556x:
  call rt_alloc16
  mov qword ptr [rbp-600], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L559
  .L558:
  cmp rbx, 135
  jne .L560
  .L558x:
  call rt_alloc16
  mov qword ptr [rbp-608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L561
  .L560:
  cmp rbx, 134
  jne .L562
  .L560x:
  call rt_alloc16
  mov qword ptr [rbp-616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L563
  .L562:
  cmp rbx, 133
  jne .L564
  .L562x:
  call rt_alloc16
  mov qword ptr [rbp-624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L565
  .L564:
  cmp rbx, 132
  jne .L566
  .L564x:
  call rt_alloc16
  mov qword ptr [rbp-632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L567
  .L566:
  cmp rbx, 131
  jne .L568
  .L566x:
  call rt_alloc16
  mov qword ptr [rbp-640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L569
  .L568:
  cmp rbx, 130
  jne .L570
  .L568x:
  call rt_alloc16
  mov qword ptr [rbp-648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L571
  .L570:
  cmp rbx, 129
  jne .L572
  .L570x:
  call rt_alloc16
  mov qword ptr [rbp-656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L573
  .L572:
  cmp rbx, 128
  jne .L574
  .L572x:
  call rt_alloc16
  mov qword ptr [rbp-664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L575
  .L574:
  cmp rbx, 127
  jne .L576
  .L574x:
  call rt_alloc16
  mov qword ptr [rbp-672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L577
  .L576:
  cmp rbx, 126
  jne .L578
  .L576x:
  call rt_alloc16
  mov qword ptr [rbp-680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L579
  .L578:
  cmp rbx, 125
  jne .L580
  .L578x:
  call rt_alloc16
  mov qword ptr [rbp-688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L581
  .L580:
  cmp rbx, 124
  jne .L582
  .L580x:
  call rt_alloc16
  mov qword ptr [rbp-696], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L583
  .L582:
  cmp rbx, 123
  jne .L584
  .L582x:
  call rt_alloc16
  mov qword ptr [rbp-704], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L585
  .L584:
  cmp rbx, 122
  jne .L586
  .L584x:
  call rt_alloc16
  mov qword ptr [rbp-712], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L587
  .L586:
  cmp rbx, 121
  jne .L588
  .L586x:
  call rt_alloc16
  mov qword ptr [rbp-720], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L589
  .L588:
  cmp rbx, 120
  jne .L590
  .L588x:
  call rt_alloc16
  mov qword ptr [rbp-728], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L591
  .L590:
  cmp rbx, 119
  jne .L592
  .L590x:
  call rt_alloc16
  mov qword ptr [rbp-736], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L593
  .L592:
  cmp rbx, 118
  jne .L594
  .L592x:
  call rt_alloc16
  mov qword ptr [rbp-744], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L595
  .L594:
  cmp rbx, 117
  jne .L596
  .L594x:
  call rt_alloc16
  mov qword ptr [rbp-752], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L597
  .L596:
  cmp rbx, 116
  jne .L598
  .L596x:
  call rt_alloc16
  mov qword ptr [rbp-760], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L599
  .L598:
  cmp rbx, 115
  jne .L600
  .L598x:
  call rt_alloc16
  mov qword ptr [rbp-768], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L601
  .L600:
  cmp rbx, 114
  jne .L602
  .L600x:
  call rt_alloc16
  mov qword ptr [rbp-776], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L603
  .L602:
  cmp rbx, 113
  jne .L604
  .L602x:
  call rt_alloc16
  mov qword ptr [rbp-784], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L605
  .L604:
  cmp rbx, 112
  jne .L606
  .L604x:
  call rt_alloc16
  mov qword ptr [rbp-792], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L607
  .L606:
  cmp rbx, 111
  jne .L608
  .L606x:
  call rt_alloc16
  mov qword ptr [rbp-800], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L609
  .L608:
  cmp rbx, 110
  jne .L610
  .L608x:
  call rt_alloc16
  mov qword ptr [rbp-808], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L611
  .L610:
  cmp rbx, 109
  jne .L612
  .L610x:
  call rt_alloc16
  mov qword ptr [rbp-816], rax
  mov rdx, rax
  mov qword ptr [rdx], 2
  mov rax, rdx
  jmp .L613
  .L612:
  cmp rbx, 108
  jne .L614
  .L612x:
  call rt_alloc16
  mov qword ptr [rbp-824], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L615
  .L614:
  cmp rbx, 107
  jne .L616
  .L614x:
  call rt_alloc16
  mov qword ptr [rbp-832], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L617
  .L616:
  cmp rbx, 106
  jne .L618
  .L616x:
  call rt_alloc16
  mov qword ptr [rbp-840], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L619
  .L618:
  cmp rbx, 105
  jne .L620
  .L618x:
  call rt_alloc16
  mov qword ptr [rbp-848], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L621
  .L620:
  cmp rbx, 104
  jne .L622
  .L620x:
  call rt_alloc16
  mov qword ptr [rbp-856], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L623
  .L622:
  cmp rbx, 103
  jne .L624
  .L622x:
  call rt_alloc16
  mov qword ptr [rbp-864], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L625
  .L624:
  cmp rbx, 102
  jne .L626
  .L624x:
  call rt_alloc16
  mov qword ptr [rbp-872], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L627
  .L626:
  cmp rbx, 101
  jne .L628
  .L626x:
  call rt_alloc16
  mov qword ptr [rbp-880], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L629
  .L628:
  cmp rbx, 100
  jne .L630
  .L628x:
  call rt_alloc16
  mov qword ptr [rbp-888], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L631
  .L630:
  cmp rbx, 99
  jne .L632
  .L630x:
  call rt_alloc16
  mov qword ptr [rbp-896], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L633
  .L632:
  cmp rbx, 98
  jne .L634
  .L632x:
  call rt_alloc16
  mov qword ptr [rbp-904], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L635
  .L634:
  cmp rbx, 97
  jne .L636
  .L634x:
  call rt_alloc16
  mov qword ptr [rbp-912], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L637
  .L636:
  cmp rbx, 96
  jne .L638
  .L636x:
  call rt_alloc16
  mov qword ptr [rbp-920], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L639
  .L638:
  cmp rbx, 95
  jne .L640
  .L638x:
  call rt_alloc16
  mov qword ptr [rbp-928], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L641
  .L640:
  cmp rbx, 94
  jne .L642
  .L640x:
  call rt_alloc16
  mov qword ptr [rbp-936], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L643
  .L642:
  cmp rbx, 93
  jne .L644
  .L642x:
  call rt_alloc16
  mov qword ptr [rbp-944], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L645
  .L644:
  cmp rbx, 92
  jne .L646
  .L644x:
  call rt_alloc16
  mov qword ptr [rbp-952], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L647
  .L646:
  cmp rbx, 91
  jne .L648
  .L646x:
  call rt_alloc16
  mov qword ptr [rbp-960], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L649
  .L648:
  cmp rbx, 90
  jne .L650
  .L648x:
  call rt_alloc16
  mov qword ptr [rbp-968], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L651
  .L650:
  cmp rbx, 89
  jne .L652
  .L650x:
  call rt_alloc16
  mov qword ptr [rbp-976], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L653
  .L652:
  cmp rbx, 88
  jne .L654
  .L652x:
  call rt_alloc16
  mov qword ptr [rbp-984], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L655
  .L654:
  cmp rbx, 87
  jne .L656
  .L654x:
  call rt_alloc16
  mov qword ptr [rbp-992], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L657
  .L656:
  cmp rbx, 86
  jne .L658
  .L656x:
  call rt_alloc16
  mov qword ptr [rbp-1000], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L659
  .L658:
  cmp rbx, 85
  jne .L660
  .L658x:
  call rt_alloc16
  mov qword ptr [rbp-1008], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L661
  .L660:
  cmp rbx, 84
  jne .L662
  .L660x:
  call rt_alloc16
  mov qword ptr [rbp-1016], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L663
  .L662:
  cmp rbx, 83
  jne .L664
  .L662x:
  call rt_alloc16
  mov qword ptr [rbp-1024], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L665
  .L664:
  cmp rbx, 82
  jne .L666
  .L664x:
  call rt_alloc16
  mov qword ptr [rbp-1032], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L667
  .L666:
  cmp rbx, 81
  jne .L668
  .L666x:
  call rt_alloc16
  mov qword ptr [rbp-1040], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L669
  .L668:
  cmp rbx, 80
  jne .L670
  .L668x:
  call rt_alloc16
  mov qword ptr [rbp-1048], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L671
  .L670:
  cmp rbx, 79
  jne .L672
  .L670x:
  call rt_alloc16
  mov qword ptr [rbp-1056], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L673
  .L672:
  cmp rbx, 78
  jne .L674
  .L672x:
  call rt_alloc16
  mov qword ptr [rbp-1064], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, rdx
  jmp .L675
  .L674:
  cmp rbx, 77
  jne .L676
  .L674x:
  call rt_alloc16
  mov qword ptr [rbp-1072], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L677
  .L676:
  cmp rbx, 76
  jne .L678
  .L676x:
  call rt_alloc16
  mov qword ptr [rbp-1080], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L679
  .L678:
  cmp rbx, 75
  jne .L680
  .L678x:
  call rt_alloc16
  mov qword ptr [rbp-1088], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L681
  .L680:
  cmp rbx, 74
  jne .L682
  .L680x:
  call rt_alloc16
  mov qword ptr [rbp-1096], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L683
  .L682:
  cmp rbx, 73
  jne .L684
  .L682x:
  call rt_alloc16
  mov qword ptr [rbp-1104], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L685
  .L684:
  cmp rbx, 72
  jne .L686
  .L684x:
  call rt_alloc16
  mov qword ptr [rbp-1112], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L687
  .L686:
  cmp rbx, 71
  jne .L688
  .L686x:
  call rt_alloc16
  mov qword ptr [rbp-1120], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L689
  .L688:
  cmp rbx, 70
  jne .L690
  .L688x:
  call rt_alloc16
  mov qword ptr [rbp-1128], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L691
  .L690:
  cmp rbx, 69
  jne .L692
  .L690x:
  call rt_alloc16
  mov qword ptr [rbp-1136], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L693
  .L692:
  cmp rbx, 68
  jne .L694
  .L692x:
  call rt_alloc16
  mov qword ptr [rbp-1144], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L695
  .L694:
  cmp rbx, 67
  jne .L696
  .L694x:
  call rt_alloc16
  mov qword ptr [rbp-1152], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L697
  .L696:
  cmp rbx, 66
  jne .L698
  .L696x:
  call rt_alloc16
  mov qword ptr [rbp-1160], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L699
  .L698:
  cmp rbx, 65
  jne .L700
  .L698x:
  call rt_alloc16
  mov qword ptr [rbp-1168], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L701
  .L700:
  cmp rbx, 64
  jne .L702
  .L700x:
  call rt_alloc16
  mov qword ptr [rbp-1176], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L703
  .L702:
  cmp rbx, 63
  jne .L704
  .L702x:
  call rt_alloc16
  mov qword ptr [rbp-1184], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L705
  .L704:
  cmp rbx, 62
  jne .L706
  .L704x:
  call rt_alloc16
  mov qword ptr [rbp-1192], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L707
  .L706:
  cmp rbx, 61
  jne .L708
  .L706x:
  call rt_alloc16
  mov qword ptr [rbp-1200], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L709
  .L708:
  cmp rbx, 60
  jne .L710
  .L708x:
  call rt_alloc16
  mov qword ptr [rbp-1208], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L711
  .L710:
  cmp rbx, 59
  jne .L712
  .L710x:
  call rt_alloc16
  mov qword ptr [rbp-1216], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L713
  .L712:
  cmp rbx, 58
  jne .L714
  .L712x:
  call rt_alloc16
  mov qword ptr [rbp-1224], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L715
  .L714:
  cmp rbx, 57
  jne .L716
  .L714x:
  call rt_alloc16
  mov qword ptr [rbp-1232], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L717
  .L716:
  cmp rbx, 56
  jne .L718
  .L716x:
  call rt_alloc16
  mov qword ptr [rbp-1240], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L719
  .L718:
  cmp rbx, 55
  jne .L720
  .L718x:
  call rt_alloc16
  mov qword ptr [rbp-1248], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L721
  .L720:
  cmp rbx, 54
  jne .L722
  .L720x:
  call rt_alloc16
  mov qword ptr [rbp-1256], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L723
  .L722:
  cmp rbx, 53
  jne .L724
  .L722x:
  call rt_alloc16
  mov qword ptr [rbp-1264], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L725
  .L724:
  cmp rbx, 52
  jne .L726
  .L724x:
  call rt_alloc16
  mov qword ptr [rbp-1272], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L727
  .L726:
  cmp rbx, 51
  jne .L728
  .L726x:
  call rt_alloc16
  mov qword ptr [rbp-1280], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L729
  .L728:
  cmp rbx, 50
  jne .L730
  .L728x:
  call rt_alloc16
  mov qword ptr [rbp-1288], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L731
  .L730:
  cmp rbx, 49
  jne .L732
  .L730x:
  call rt_alloc16
  mov qword ptr [rbp-1296], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L733
  .L732:
  cmp rbx, 48
  jne .L734
  .L732x:
  call rt_alloc16
  mov qword ptr [rbp-1304], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L735
  .L734:
  cmp rbx, 47
  jne .L736
  .L734x:
  call rt_alloc16
  mov qword ptr [rbp-1312], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L737
  .L736:
  cmp rbx, 46
  jne .L738
  .L736x:
  call rt_alloc16
  mov qword ptr [rbp-1320], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L739
  .L738:
  cmp rbx, 45
  jne .L740
  .L738x:
  call rt_alloc16
  mov qword ptr [rbp-1328], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L741
  .L740:
  cmp rbx, 44
  jne .L742
  .L740x:
  call rt_alloc16
  mov qword ptr [rbp-1336], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L743
  .L742:
  cmp rbx, 43
  jne .L744
  .L742x:
  call rt_alloc16
  mov qword ptr [rbp-1344], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L745
  .L744:
  cmp rbx, 42
  jne .L746
  .L744x:
  call rt_alloc16
  mov qword ptr [rbp-1352], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L747
  .L746:
  cmp rbx, 41
  jne .L748
  .L746x:
  call rt_alloc16
  mov qword ptr [rbp-1360], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L749
  .L748:
  cmp rbx, 40
  jne .L750
  .L748x:
  call rt_alloc16
  mov qword ptr [rbp-1368], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L751
  .L750:
  cmp rbx, 39
  jne .L752
  .L750x:
  call rt_alloc16
  mov qword ptr [rbp-1376], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L753
  .L752:
  cmp rbx, 38
  jne .L754
  .L752x:
  call rt_alloc16
  mov qword ptr [rbp-1384], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L755
  .L754:
  cmp rbx, 37
  jne .L756
  .L754x:
  call rt_alloc16
  mov qword ptr [rbp-1392], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L757
  .L756:
  cmp rbx, 36
  jne .L758
  .L756x:
  call rt_alloc16
  mov qword ptr [rbp-1400], rax
  mov rdx, rax
  mov qword ptr [rdx], 3
  mov rax, rdx
  jmp .L759
  .L758:
  cmp rbx, 35
  jne .L760
  .L758x:
  call rt_alloc16
  mov qword ptr [rbp-1408], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L761
  .L760:
  cmp rbx, 34
  jne .L762
  .L760x:
  call rt_alloc16
  mov qword ptr [rbp-1416], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L763
  .L762:
  cmp rbx, 33
  jne .L764
  .L762x:
  call rt_alloc16
  mov qword ptr [rbp-1424], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L765
  .L764:
  cmp rbx, 32
  jne .L766
  .L764x:
  call rt_alloc16
  mov qword ptr [rbp-1432], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L767
  .L766:
  cmp rbx, 31
  jne .L768
  .L766x:
  call rt_alloc16
  mov qword ptr [rbp-1440], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L769
  .L768:
  cmp rbx, 30
  jne .L770
  .L768x:
  call rt_alloc16
  mov qword ptr [rbp-1448], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L771
  .L770:
  cmp rbx, 29
  jne .L772
  .L770x:
  call rt_alloc16
  mov qword ptr [rbp-1456], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L773
  .L772:
  cmp rbx, 28
  jne .L774
  .L772x:
  call rt_alloc16
  mov qword ptr [rbp-1464], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L775
  .L774:
  cmp rbx, 27
  jne .L776
  .L774x:
  call rt_alloc16
  mov qword ptr [rbp-1472], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L777
  .L776:
  cmp rbx, 26
  jne .L778
  .L776x:
  call rt_alloc16
  mov qword ptr [rbp-1480], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L779
  .L778:
  cmp rbx, 25
  jne .L780
  .L778x:
  call rt_alloc16
  mov qword ptr [rbp-1488], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L781
  .L780:
  cmp rbx, 24
  jne .L782
  .L780x:
  call rt_alloc16
  mov qword ptr [rbp-1496], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L783
  .L782:
  cmp rbx, 23
  jne .L784
  .L782x:
  call rt_alloc16
  mov qword ptr [rbp-1504], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L785
  .L784:
  cmp rbx, 22
  jne .L786
  .L784x:
  call rt_alloc16
  mov qword ptr [rbp-1512], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L787
  .L786:
  cmp rbx, 21
  jne .L788
  .L786x:
  call rt_alloc16
  mov qword ptr [rbp-1520], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L789
  .L788:
  cmp rbx, 20
  jne .L790
  .L788x:
  call rt_alloc16
  mov qword ptr [rbp-1528], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L791
  .L790:
  cmp rbx, 19
  jne .L792
  .L790x:
  call rt_alloc16
  mov qword ptr [rbp-1536], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L793
  .L792:
  cmp rbx, 18
  jne .L794
  .L792x:
  call rt_alloc16
  mov qword ptr [rbp-1544], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L795
  .L794:
  cmp rbx, 17
  jne .L796
  .L794x:
  call rt_alloc16
  mov qword ptr [rbp-1552], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L797
  .L796:
  cmp rbx, 16
  jne .L798
  .L796x:
  call rt_alloc16
  mov qword ptr [rbp-1560], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L799
  .L798:
  cmp rbx, 15
  jne .L800
  .L798x:
  call rt_alloc16
  mov qword ptr [rbp-1568], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L801
  .L800:
  cmp rbx, 14
  jne .L802
  .L800x:
  call rt_alloc16
  mov qword ptr [rbp-1576], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L803
  .L802:
  cmp rbx, 13
  jne .L804
  .L802x:
  call rt_alloc16
  mov qword ptr [rbp-1584], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L805
  .L804:
  cmp rbx, 12
  jne .L806
  .L804x:
  call rt_alloc16
  mov qword ptr [rbp-1592], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L807
  .L806:
  cmp rbx, 11
  jne .L808
  .L806x:
  call rt_alloc16
  mov qword ptr [rbp-1600], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L809
  .L808:
  cmp rbx, 10
  jne .L810
  .L808x:
  call rt_alloc16
  mov qword ptr [rbp-1608], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L811
  .L810:
  cmp rbx, 9
  jne .L812
  .L810x:
  call rt_alloc16
  mov qword ptr [rbp-1616], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L813
  .L812:
  cmp rbx, 8
  jne .L814
  .L812x:
  call rt_alloc16
  mov qword ptr [rbp-1624], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L815
  .L814:
  cmp rbx, 7
  jne .L816
  .L814x:
  call rt_alloc16
  mov qword ptr [rbp-1632], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L817
  .L816:
  cmp rbx, 6
  jne .L818
  .L816x:
  call rt_alloc16
  mov qword ptr [rbp-1640], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L819
  .L818:
  cmp rbx, 5
  jne .L820
  .L818x:
  call rt_alloc16
  mov qword ptr [rbp-1648], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L821
  .L820:
  cmp rbx, 4
  jne .L822
  .L820x:
  call rt_alloc16
  mov qword ptr [rbp-1656], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L823
  .L822:
  cmp rbx, 3
  jne .L824
  .L822x:
  call rt_alloc16
  mov qword ptr [rbp-1664], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L825
  .L824:
  cmp rbx, 2
  jne .L826
  .L824x:
  call rt_alloc16
  mov qword ptr [rbp-1672], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L827
  .L826:
  cmp rbx, 1
  jne .L828
  .L826x:
  call rt_alloc16
  mov qword ptr [rbp-1680], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L829
  .L828:
  test rbx, rbx
  jne .L830
  .L828x:
  call rt_alloc16
  mov qword ptr [rbp-1688], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov rax, rdx
  jmp .L831
  .L830:
  call rt_trap_impossible
  .L831:
  .L829:
  .L827:
  .L825:
  .L823:
  .L821:
  .L819:
  .L817:
  .L815:
  .L813:
  .L811:
  .L809:
  .L807:
  .L805:
  .L803:
  .L801:
  .L799:
  .L797:
  .L795:
  .L793:
  .L791:
  .L789:
  .L787:
  .L785:
  .L783:
  .L781:
  .L779:
  .L777:
  .L775:
  .L773:
  .L771:
  .L769:
  .L767:
  .L765:
  .L763:
  .L761:
  .L759:
  .L757:
  .L755:
  .L753:
  .L751:
  .L749:
  .L747:
  .L745:
  .L743:
  .L741:
  .L739:
  .L737:
  .L735:
  .L733:
  .L731:
  .L729:
  .L727:
  .L725:
  .L723:
  .L721:
  .L719:
  .L717:
  .L715:
  .L713:
  .L711:
  .L709:
  .L707:
  .L705:
  .L703:
  .L701:
  .L699:
  .L697:
  .L695:
  .L693:
  .L691:
  .L689:
  .L687:
  .L685:
  .L683:
  .L681:
  .L679:
  .L677:
  .L675:
  .L673:
  .L671:
  .L669:
  .L667:
  .L665:
  .L663:
  .L661:
  .L659:
  .L657:
  .L655:
  .L653:
  .L651:
  .L649:
  .L647:
  .L645:
  .L643:
  .L641:
  .L639:
  .L637:
  .L635:
  .L633:
  .L631:
  .L629:
  .L627:
  .L625:
  .L623:
  .L621:
  .L619:
  .L617:
  .L615:
  .L613:
  .L611:
  .L609:
  .L607:
  .L605:
  .L603:
  .L601:
  .L599:
  .L597:
  .L595:
  .L593:
  .L591:
  .L589:
  .L587:
  .L585:
  .L583:
  .L581:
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
  .L553:
  .L551:
  .L549:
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
  .L523:
  .L521:
  .L519:
  .L517:
  .L515:
  .L513:
  .L511:
  .L509:
  .L507:
  .L505:
  .L503:
  .L501:
  .L499:
  .L497:
  .L495:
  .L493:
  .L491:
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
  mov rsp, rbp
  pop rbp
  add rsp, 8
  pop rbx
  ret
.section .note.GNU-stack,"",@progbits
