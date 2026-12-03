.intel_syntax noprefix
.section .rodata
.Llit_0:
  .quad 12
  .ascii "dt_show_bool"
.Llit_1:
  .quad 15
  .ascii "string_of_float"
.Llit_2:
  .quad 14
  .ascii "dt_show_string"
.Llit_3:
  .quad 13
  .ascii "string_of_int"
.Llit_4:
  .quad 10
  .ascii "bi_natSucc"
.Llit_5:
  .quad 42
  .ascii "(fun args -> dtp_spawn (dtp_ocamlOf args))"
.Llit_6:
  .quad 29
  .ascii "(dtp_listOf (dtp_getArgs ()))"
.Llit_7:
  .quad 50
  .ascii "(fun dir args -> dtp_runIn dir (dtp_ocamlOf args))"
.Llit_8:
  .quad 53
  .ascii "(fun dir args -> dtp_tryRunIn dir (dtp_ocamlOf args))"
.Llit_9:
  .quad 40
  .ascii "(fun p -> dtp_listOf (dtp_tryReadDir p))"
.Llit_10:
  .quad 39
  .ascii "(fun a -> dtp_listOf (Array.to_list a))"
.Llit_11:
  .quad 42
  .ascii "(fun xs -> Array.of_list (dtp_ocamlOf xs))"
.Llit_12:
  .quad 17
  .ascii "dtp_substTemplate"
.Llit_13:
  .quad 14
  .ascii "dtp_concatMany"
.Llit_14:
  .quad 8
  .ascii "dtp_pack"
.Llit_15:
  .quad 10
  .ascii "dtp_unpack"
.Llit_16:
  .quad 27
  .ascii "dtp_atomic_compare_exchange"
.Llit_17:
  .quad 19
  .ascii "dtp_atomic_exchange"
.Llit_18:
  .quad 20
  .ascii "dtp_atomic_fetch_add"
.Llit_19:
  .quad 16
  .ascii "dtp_atomic_store"
.Llit_20:
  .quad 15
  .ascii "dtp_atomic_load"
.Llit_21:
  .quad 14
  .ascii "dtp_atomic_new"
.Llit_22:
  .quad 21
  .ascii "dtp_condvar_broadcast"
.Llit_23:
  .quad 18
  .ascii "dtp_condvar_signal"
.Llit_24:
  .quad 16
  .ascii "dtp_condvar_wait"
.Llit_25:
  .quad 20
  .ascii "(dtp_condvar_new ())"
.Llit_26:
  .quad 16
  .ascii "dtp_mutex_unlock"
.Llit_27:
  .quad 18
  .ascii "dtp_mutex_try_lock"
.Llit_28:
  .quad 14
  .ascii "dtp_mutex_lock"
.Llit_29:
  .quad 18
  .ascii "(dtp_mutex_new ())"
.Llit_30:
  .quad 27
  .ascii "(dtp_thread_parallelism ())"
.Llit_31:
  .quad 18
  .ascii "(dtp_thread_id ())"
.Llit_32:
  .quad 21
  .ascii "(dtp_thread_yield ())"
.Llit_33:
  .quad 12
  .ascii "(fun _ -> 0)"
.Llit_34:
  .quad 15
  .ascii "dtp_thread_join"
.Llit_35:
  .quad 16
  .ascii "dtp_thread_spawn"
.Llit_36:
  .quad 16
  .ascii "dtp_obs_span_lab"
.Llit_37:
  .quad 19
  .ascii "dtp_obs_sample_stop"
.Llit_38:
  .quad 20
  .ascii "dtp_obs_sample_start"
.Llit_39:
  .quad 16
  .ascii "dtp_obs_span_end"
.Llit_40:
  .quad 18
  .ascii "dtp_obs_span_begin"
.Llit_41:
  .quad 12
  .ascii "dtp_obs_mark"
.Llit_42:
  .quad 15
  .ascii "dtp_obs_counter"
.Llit_43:
  .quad 12
  .ascii "dtp_obs_span"
.Llit_44:
  .quad 13
  .ascii "dtp_obs_level"
.Llit_45:
  .quad 12
  .ascii "dtp_log_emit"
.Llit_46:
  .quad 10
  .ascii "dtp_log_on"
.Llit_47:
  .quad 12
  .ascii "dtp_realPath"
.Llit_48:
  .quad 17
  .ascii "(dtp_execPath ())"
.Llit_49:
  .quad 15
  .ascii "(dtp_getcwd ())"
.Llit_50:
  .quad 10
  .ascii "dtp_getenv"
.Llit_51:
  .quad 23
  .ascii "dtp_try_net_send_within"
.Llit_52:
  .quad 23
  .ascii "dtp_try_net_recv_within"
.Llit_53:
  .quad 25
  .ascii "dtp_try_net_accept_within"
.Llit_54:
  .quad 19
  .ascii "dtp_try_net_connect"
.Llit_55:
  .quad 17
  .ascii "dtp_try_net_close"
.Llit_56:
  .quad 16
  .ascii "dtp_try_net_send"
.Llit_57:
  .quad 16
  .ascii "dtp_try_net_recv"
.Llit_58:
  .quad 18
  .ascii "dtp_try_net_accept"
.Llit_59:
  .quad 16
  .ascii "dtp_try_net_port"
.Llit_60:
  .quad 18
  .ascii "dtp_try_net_listen"
.Llit_61:
  .quad 8
  .ascii "dtp_wait"
.Llit_62:
  .quad 13
  .ascii "dtp_readBytes"
.Llit_63:
  .quad 17
  .ascii "(dtp_readLine ())"
.Llit_64:
  .quad 8
  .ascii "dtp_exit"
.Llit_65:
  .quad 9
  .ascii "dtp_sleep"
.Llit_66:
  .quad 15
  .ascii "(dtp_timeUs ())"
.Llit_67:
  .quad 14
  .ascii "(dtp_isTty ())"
.Llit_68:
  .quad 23
  .ascii "dtp_tryMakeDirExclusive"
.Llit_69:
  .quad 14
  .ascii "dtp_trySymlink"
.Llit_70:
  .quad 13
  .ascii "dtp_tryRename"
.Llit_71:
  .quad 17
  .ascii "dtp_tryRemoveTree"
.Llit_72:
  .quad 17
  .ascii "dtp_tryRemoveFile"
.Llit_73:
  .quad 14
  .ascii "dtp_tryMakeDir"
.Llit_74:
  .quad 18
  .ascii "dtp_tryIsDirectory"
.Llit_75:
  .quad 22
  .ascii "dtp_tryWriteFileAtomic"
.Llit_76:
  .quad 16
  .ascii "dtp_tryWriteFile"
.Llit_77:
  .quad 20
  .ascii "dtp_tryReadFileRange"
.Llit_78:
  .quad 15
  .ascii "dtp_tryReadFile"
.Llit_79:
  .quad 19
  .ascii "(dtp_hostStatus ())"
.Llit_80:
  .quad 12
  .ascii "dtp_fileSize"
.Llit_81:
  .quad 13
  .ascii "dtp_fileMtime"
.Llit_82:
  .quad 14
  .ascii "dtp_fileExists"
.Llit_83:
  .quad 10
  .ascii "dtp_eprint"
.Llit_84:
  .quad 9
  .ascii "dtp_print"
.Llit_85:
  .quad 16
  .ascii "dtp_mbufToString"
.Llit_86:
  .quad 13
  .ascii "dtp_mbufClear"
.Llit_87:
  .quad 11
  .ascii "dtp_mbufLen"
.Llit_88:
  .quad 18
  .ascii "dtp_mbufAppendChar"
.Llit_89:
  .quad 14
  .ascii "dtp_mbufAppend"
.Llit_90:
  .quad 11
  .ascii "dtp_mbufNew"
.Llit_91:
  .quad 12
  .ascii "dtp_dynClear"
.Llit_92:
  .quad 10
  .ascii "dtp_dynLen"
.Llit_93:
  .quad 11
  .ascii "dtp_dynPush"
.Llit_94:
  .quad 10
  .ascii "dtp_dynSet"
.Llit_95:
  .quad 10
  .ascii "dtp_dynGet"
.Llit_96:
  .quad 10
  .ascii "dtp_dynNew"
.Llit_97:
  .quad 12
  .ascii "Array.length"
.Llit_98:
  .quad 33
  .ascii "(fun a i v -> Array.set a i v; 0)"
.Llit_99:
  .quad 9
  .ascii "Array.get"
.Llit_100:
  .quad 10
  .ascii "Array.make"
.Llit_101:
  .quad 22
  .ascii "(fun r v -> r := v; 0)"
.Llit_102:
  .quad 13
  .ascii "(fun r -> !r)"
.Llit_103:
  .quad 16
  .ascii "(fun x -> ref x)"
.Llit_104:
  .quad 11
  .ascii "bi_ge_float"
.Llit_105:
  .quad 11
  .ascii "bi_gt_float"
.Llit_106:
  .quad 11
  .ascii "bi_le_float"
.Llit_107:
  .quad 11
  .ascii "bi_lt_float"
.Llit_108:
  .quad 12
  .ascii "bi_neq_float"
.Llit_109:
  .quad 11
  .ascii "bi_eq_float"
.Llit_110:
  .quad 12
  .ascii "bi_div_float"
.Llit_111:
  .quad 12
  .ascii "bi_mul_float"
.Llit_112:
  .quad 12
  .ascii "bi_sub_float"
.Llit_113:
  .quad 12
  .ascii "bi_add_float"
.Llit_114:
  .quad 4
  .ascii "sqrt"
.Llit_115:
  .quad 9
  .ascii "abs_float"
.Llit_116:
  .quad 12
  .ascii "int_of_float"
.Llit_117:
  .quad 12
  .ascii "float_of_int"
.Llit_118:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_119:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_120:
  .quad 10
  .ascii "bi_le_bool"
.Llit_121:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_122:
  .quad 9
  .ascii "bi_ge_str"
.Llit_123:
  .quad 9
  .ascii "bi_gt_str"
.Llit_124:
  .quad 9
  .ascii "bi_le_str"
.Llit_125:
  .quad 9
  .ascii "bi_lt_str"
.Llit_126:
  .quad 9
  .ascii "bi_ge_int"
.Llit_127:
  .quad 9
  .ascii "bi_gt_int"
.Llit_128:
  .quad 9
  .ascii "bi_le_int"
.Llit_129:
  .quad 9
  .ascii "bi_lt_int"
.Llit_130:
  .quad 10
  .ascii "bi_neq_str"
.Llit_131:
  .quad 9
  .ascii "bi_eq_str"
.Llit_132:
  .quad 10
  .ascii "bi_neq_int"
.Llit_133:
  .quad 9
  .ascii "bi_eq_int"
.Llit_134:
  .quad 38
  .ascii "(fun msg -> failwith (\"TODO: \" ^ msg))"
.Llit_135:
  .quad 71
  .ascii "(fun b msg x -> if b then x else failwith (\"assertion failed: \" ^ msg))"
.Llit_136:
  .quad 25
  .ascii "(fun msg -> failwith msg)"
.Llit_137:
  .quad 21
  .ascii "dtp_sched_scope_count"
.Llit_138:
  .quad 21
  .ascii "dtp_sched_scope_error"
.Llit_139:
  .quad 28
  .ascii "dtp_sched_scope_wait_timeout"
.Llit_140:
  .quad 20
  .ascii "dtp_sched_scope_wait"
.Llit_141:
  .quad 22
  .ascii "dtp_sched_cancel_scope"
.Llit_142:
  .quad 26
  .ascii "dtp_sched_cancel_task_prim"
.Llit_143:
  .quad 20
  .ascii "dtp_sched_task_error"
.Llit_144:
  .quad 46
  .ascii "(fun id -> Obj.obj (dtp_sched_task_result id))"
.Llit_145:
  .quad 15
  .ascii "dtp_sched_await"
.Llit_146:
  .quad 36
  .ascii "(fun _ -> dtp_sched_is_cancelled ())"
.Llit_147:
  .quad 29
  .ascii "(fun _ -> dtp_sched_yield ())"
.Llit_148:
  .quad 35
  .ascii "(fun sc th -> dtp_sched_fork sc th)"
.Llit_149:
  .quad 33
  .ascii "(fun _ -> dtp_sched_new_scope ())"
.Llit_150:
  .quad 15
  .ascii "dtp_cleanup_pop"
.Llit_151:
  .quad 16
  .ascii "dtp_cleanup_push"
.Llit_152:
  .quad 15
  .ascii "dtp_effect_self"
.Llit_153:
  .quad 20
  .ascii "dtp_effect_handle_id"
.Llit_154:
  .quad 96
  .ascii "(fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v))))"
.Llit_155:
  .quad 17
  .ascii "dtp_arrayRemoveAt"
.Llit_156:
  .quad 17
  .ascii "dtp_arrayInsertAt"
.Llit_157:
  .quad 12
  .ascii "dtp_arraySet"
.Llit_158:
  .quad 4
  .ascii "[||]"
.Llit_159:
  .quad 13
  .ascii "bi_natFromInt"
.Llit_160:
  .quad 11
  .ascii "bi_natToInt"
.Llit_161:
  .quad 9
  .ascii "bi_natDiv"
.Llit_162:
  .quad 9
  .ascii "bi_natMul"
.Llit_163:
  .quad 9
  .ascii "bi_natSub"
.Llit_164:
  .quad 9
  .ascii "bi_natAdd"
.Llit_165:
  .quad 7
  .ascii "Obj.obj"
.Llit_166:
  .quad 8
  .ascii "Obj.repr"
.Llit_167:
  .quad 9
  .ascii "Obj.magic"
.Llit_168:
  .quad 13
  .ascii "dtp_substring"
.Llit_169:
  .quad 9
  .ascii "dtp_strAt"
.Llit_170:
  .quad 12
  .ascii "dtp_effectId"
.Llit_171:
  .quad 11
  .ascii "dtp_strHash"
.Llit_172:
  .quad 12
  .ascii "bi_strLength"
.Llit_173:
  .quad 13
  .ascii "bi_strFromInt"
.Llit_174:
  .quad 5
  .ascii "bi_or"
.Llit_175:
  .quad 6
  .ascii "bi_and"
.Llit_176:
  .quad 9
  .ascii "bi_concat"
.Llit_177:
  .quad 9
  .ascii "bi_bitShr"
.Llit_178:
  .quad 9
  .ascii "bi_bitShl"
.Llit_179:
  .quad 9
  .ascii "bi_bitNot"
.Llit_180:
  .quad 9
  .ascii "bi_bitXor"
.Llit_181:
  .quad 8
  .ascii "bi_bitOr"
.Llit_182:
  .quad 9
  .ascii "bi_bitAnd"
.Llit_183:
  .quad 6
  .ascii "bi_div"
.Llit_184:
  .quad 6
  .ascii "bi_mul"
.Llit_185:
  .quad 6
  .ascii "bi_sub"
.Llit_186:
  .quad 6
  .ascii "bi_add"
.Llit_187:
  .quad 10
  .ascii "dtp_listOf"
.Llit_188:
  .quad 11
  .ascii "dtp_ocamlOf"
.section .text
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Runtime_x46_ocamlRtText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Runtime_x46_ocamlRtText:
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
  lea rax, [rip + .Llit_3]
  jmp .L10
  .L9:
  cmp rbx, 201
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_4]
  jmp .L12
  .L11:
  cmp rbx, 200
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_5]
  jmp .L14
  .L13:
  cmp rbx, 199
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_6]
  jmp .L16
  .L15:
  cmp rbx, 198
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_6]
  jmp .L18
  .L17:
  cmp rbx, 197
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_7]
  jmp .L20
  .L19:
  cmp rbx, 196
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_8]
  jmp .L22
  .L21:
  cmp rbx, 195
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_9]
  jmp .L24
  .L23:
  cmp rbx, 194
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_6]
  jmp .L26
  .L25:
  cmp rbx, 193
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_10]
  jmp .L28
  .L27:
  cmp rbx, 192
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_11]
  jmp .L30
  .L29:
  cmp rbx, 191
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_11]
  jmp .L32
  .L31:
  cmp rbx, 190
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_12]
  jmp .L34
  .L33:
  cmp rbx, 189
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_13]
  jmp .L36
  .L35:
  cmp rbx, 188
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_14]
  jmp .L38
  .L37:
  cmp rbx, 187
  jne .L39
  .L37x:
  lea rax, [rip + .Llit_15]
  jmp .L40
  .L39:
  cmp rbx, 186
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_16]
  jmp .L42
  .L41:
  cmp rbx, 185
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_17]
  jmp .L44
  .L43:
  cmp rbx, 184
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_18]
  jmp .L46
  .L45:
  cmp rbx, 183
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_19]
  jmp .L48
  .L47:
  cmp rbx, 182
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_20]
  jmp .L50
  .L49:
  cmp rbx, 181
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_21]
  jmp .L52
  .L51:
  cmp rbx, 180
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_22]
  jmp .L54
  .L53:
  cmp rbx, 179
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_23]
  jmp .L56
  .L55:
  cmp rbx, 178
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_24]
  jmp .L58
  .L57:
  cmp rbx, 177
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_25]
  jmp .L60
  .L59:
  cmp rbx, 176
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_26]
  jmp .L62
  .L61:
  cmp rbx, 175
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_27]
  jmp .L64
  .L63:
  cmp rbx, 174
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_28]
  jmp .L66
  .L65:
  cmp rbx, 173
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_29]
  jmp .L68
  .L67:
  cmp rbx, 172
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_30]
  jmp .L70
  .L69:
  cmp rbx, 171
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_31]
  jmp .L72
  .L71:
  cmp rbx, 170
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_32]
  jmp .L74
  .L73:
  cmp rbx, 169
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_33]
  jmp .L76
  .L75:
  cmp rbx, 168
  jne .L77
  .L75x:
  lea rax, [rip + .Llit_34]
  jmp .L78
  .L77:
  cmp rbx, 167
  jne .L79
  .L77x:
  lea rax, [rip + .Llit_35]
  jmp .L80
  .L79:
  cmp rbx, 166
  jne .L81
  .L79x:
  lea rax, [rip + .Llit_36]
  jmp .L82
  .L81:
  cmp rbx, 165
  jne .L83
  .L81x:
  lea rax, [rip + .Llit_37]
  jmp .L84
  .L83:
  cmp rbx, 164
  jne .L85
  .L83x:
  lea rax, [rip + .Llit_38]
  jmp .L86
  .L85:
  cmp rbx, 163
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_39]
  jmp .L88
  .L87:
  cmp rbx, 162
  jne .L89
  .L87x:
  lea rax, [rip + .Llit_40]
  jmp .L90
  .L89:
  cmp rbx, 161
  jne .L91
  .L89x:
  lea rax, [rip + .Llit_41]
  jmp .L92
  .L91:
  cmp rbx, 160
  jne .L93
  .L91x:
  lea rax, [rip + .Llit_42]
  jmp .L94
  .L93:
  cmp rbx, 159
  jne .L95
  .L93x:
  lea rax, [rip + .Llit_43]
  jmp .L96
  .L95:
  cmp rbx, 158
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_44]
  jmp .L98
  .L97:
  cmp rbx, 157
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_45]
  jmp .L100
  .L99:
  cmp rbx, 156
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_46]
  jmp .L102
  .L101:
  cmp rbx, 155
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_47]
  jmp .L104
  .L103:
  cmp rbx, 154
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_48]
  jmp .L106
  .L105:
  cmp rbx, 153
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_49]
  jmp .L108
  .L107:
  cmp rbx, 152
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_50]
  jmp .L110
  .L109:
  cmp rbx, 151
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_51]
  jmp .L112
  .L111:
  cmp rbx, 150
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_52]
  jmp .L114
  .L113:
  cmp rbx, 149
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_53]
  jmp .L116
  .L115:
  cmp rbx, 148
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_54]
  jmp .L118
  .L117:
  cmp rbx, 147
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_55]
  jmp .L120
  .L119:
  cmp rbx, 146
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_56]
  jmp .L122
  .L121:
  cmp rbx, 145
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_57]
  jmp .L124
  .L123:
  cmp rbx, 144
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_58]
  jmp .L126
  .L125:
  cmp rbx, 143
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_59]
  jmp .L128
  .L127:
  cmp rbx, 142
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_60]
  jmp .L130
  .L129:
  cmp rbx, 141
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_61]
  jmp .L132
  .L131:
  cmp rbx, 140
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_62]
  jmp .L134
  .L133:
  cmp rbx, 139
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_63]
  jmp .L136
  .L135:
  cmp rbx, 138
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_64]
  jmp .L138
  .L137:
  cmp rbx, 137
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_64]
  jmp .L140
  .L139:
  cmp rbx, 136
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_47]
  jmp .L142
  .L141:
  cmp rbx, 135
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_48]
  jmp .L144
  .L143:
  cmp rbx, 134
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_49]
  jmp .L146
  .L145:
  cmp rbx, 133
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_50]
  jmp .L148
  .L147:
  cmp rbx, 132
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_65]
  jmp .L150
  .L149:
  cmp rbx, 131
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_66]
  jmp .L152
  .L151:
  cmp rbx, 130
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_64]
  jmp .L154
  .L153:
  cmp rbx, 129
  jne .L155
  .L153x:
  lea rax, [rip + .Llit_67]
  jmp .L156
  .L155:
  cmp rbx, 128
  jne .L157
  .L155x:
  lea rax, [rip + .Llit_68]
  jmp .L158
  .L157:
  cmp rbx, 127
  jne .L159
  .L157x:
  lea rax, [rip + .Llit_69]
  jmp .L160
  .L159:
  cmp rbx, 126
  jne .L161
  .L159x:
  lea rax, [rip + .Llit_70]
  jmp .L162
  .L161:
  cmp rbx, 125
  jne .L163
  .L161x:
  lea rax, [rip + .Llit_71]
  jmp .L164
  .L163:
  cmp rbx, 124
  jne .L165
  .L163x:
  lea rax, [rip + .Llit_72]
  jmp .L166
  .L165:
  cmp rbx, 123
  jne .L167
  .L165x:
  lea rax, [rip + .Llit_73]
  jmp .L168
  .L167:
  cmp rbx, 122
  jne .L169
  .L167x:
  lea rax, [rip + .Llit_74]
  jmp .L170
  .L169:
  cmp rbx, 121
  jne .L171
  .L169x:
  lea rax, [rip + .Llit_75]
  jmp .L172
  .L171:
  cmp rbx, 120
  jne .L173
  .L171x:
  lea rax, [rip + .Llit_76]
  jmp .L174
  .L173:
  cmp rbx, 119
  jne .L175
  .L173x:
  lea rax, [rip + .Llit_77]
  jmp .L176
  .L175:
  cmp rbx, 118
  jne .L177
  .L175x:
  lea rax, [rip + .Llit_78]
  jmp .L178
  .L177:
  cmp rbx, 117
  jne .L179
  .L177x:
  lea rax, [rip + .Llit_79]
  jmp .L180
  .L179:
  cmp rbx, 116
  jne .L181
  .L179x:
  lea rax, [rip + .Llit_80]
  jmp .L182
  .L181:
  cmp rbx, 115
  jne .L183
  .L181x:
  lea rax, [rip + .Llit_81]
  jmp .L184
  .L183:
  cmp rbx, 114
  jne .L185
  .L183x:
  lea rax, [rip + .Llit_82]
  jmp .L186
  .L185:
  cmp rbx, 113
  jne .L187
  .L185x:
  lea rax, [rip + .Llit_62]
  jmp .L188
  .L187:
  cmp rbx, 112
  jne .L189
  .L187x:
  lea rax, [rip + .Llit_63]
  jmp .L190
  .L189:
  cmp rbx, 111
  jne .L191
  .L189x:
  lea rax, [rip + .Llit_83]
  jmp .L192
  .L191:
  cmp rbx, 110
  jne .L193
  .L191x:
  lea rax, [rip + .Llit_84]
  jmp .L194
  .L193:
  cmp rbx, 109
  jne .L195
  .L193x:
  lea rax, [rip + .Llit_84]
  jmp .L196
  .L195:
  cmp rbx, 108
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_85]
  jmp .L198
  .L197:
  cmp rbx, 107
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_86]
  jmp .L200
  .L199:
  cmp rbx, 106
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_87]
  jmp .L202
  .L201:
  cmp rbx, 105
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_88]
  jmp .L204
  .L203:
  cmp rbx, 104
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_89]
  jmp .L206
  .L205:
  cmp rbx, 103
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_90]
  jmp .L208
  .L207:
  cmp rbx, 102
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_91]
  jmp .L210
  .L209:
  cmp rbx, 101
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_92]
  jmp .L212
  .L211:
  cmp rbx, 100
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_93]
  jmp .L214
  .L213:
  cmp rbx, 99
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_94]
  jmp .L216
  .L215:
  cmp rbx, 98
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_95]
  jmp .L218
  .L217:
  cmp rbx, 97
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_96]
  jmp .L220
  .L219:
  cmp rbx, 96
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_97]
  jmp .L222
  .L221:
  cmp rbx, 95
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_98]
  jmp .L224
  .L223:
  cmp rbx, 94
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_99]
  jmp .L226
  .L225:
  cmp rbx, 93
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_100]
  jmp .L228
  .L227:
  cmp rbx, 92
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_101]
  jmp .L230
  .L229:
  cmp rbx, 91
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_102]
  jmp .L232
  .L231:
  cmp rbx, 90
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_103]
  jmp .L234
  .L233:
  cmp rbx, 89
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_65]
  jmp .L236
  .L235:
  cmp rbx, 88
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_66]
  jmp .L238
  .L237:
  cmp rbx, 87
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_104]
  jmp .L240
  .L239:
  cmp rbx, 86
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_105]
  jmp .L242
  .L241:
  cmp rbx, 85
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_106]
  jmp .L244
  .L243:
  cmp rbx, 84
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_107]
  jmp .L246
  .L245:
  cmp rbx, 83
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_108]
  jmp .L248
  .L247:
  cmp rbx, 82
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_109]
  jmp .L250
  .L249:
  cmp rbx, 81
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_110]
  jmp .L252
  .L251:
  cmp rbx, 80
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_111]
  jmp .L254
  .L253:
  cmp rbx, 79
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_112]
  jmp .L256
  .L255:
  cmp rbx, 78
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_113]
  jmp .L258
  .L257:
  cmp rbx, 77
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_114]
  jmp .L260
  .L259:
  cmp rbx, 76
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_115]
  jmp .L262
  .L261:
  cmp rbx, 75
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_116]
  jmp .L264
  .L263:
  cmp rbx, 74
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_117]
  jmp .L266
  .L265:
  cmp rbx, 73
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_1]
  jmp .L268
  .L267:
  cmp rbx, 72
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_118]
  jmp .L270
  .L269:
  cmp rbx, 71
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_119]
  jmp .L272
  .L271:
  cmp rbx, 70
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_120]
  jmp .L274
  .L273:
  cmp rbx, 69
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_121]
  jmp .L276
  .L275:
  cmp rbx, 68
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_122]
  jmp .L278
  .L277:
  cmp rbx, 67
  jne .L279
  .L277x:
  lea rax, [rip + .Llit_123]
  jmp .L280
  .L279:
  cmp rbx, 66
  jne .L281
  .L279x:
  lea rax, [rip + .Llit_124]
  jmp .L282
  .L281:
  cmp rbx, 65
  jne .L283
  .L281x:
  lea rax, [rip + .Llit_125]
  jmp .L284
  .L283:
  cmp rbx, 64
  jne .L285
  .L283x:
  lea rax, [rip + .Llit_126]
  jmp .L286
  .L285:
  cmp rbx, 63
  jne .L287
  .L285x:
  lea rax, [rip + .Llit_127]
  jmp .L288
  .L287:
  cmp rbx, 62
  jne .L289
  .L287x:
  lea rax, [rip + .Llit_128]
  jmp .L290
  .L289:
  cmp rbx, 61
  jne .L291
  .L289x:
  lea rax, [rip + .Llit_129]
  jmp .L292
  .L291:
  cmp rbx, 60
  jne .L293
  .L291x:
  lea rax, [rip + .Llit_130]
  jmp .L294
  .L293:
  cmp rbx, 59
  jne .L295
  .L293x:
  lea rax, [rip + .Llit_131]
  jmp .L296
  .L295:
  cmp rbx, 58
  jne .L297
  .L295x:
  lea rax, [rip + .Llit_132]
  jmp .L298
  .L297:
  cmp rbx, 57
  jne .L299
  .L297x:
  lea rax, [rip + .Llit_133]
  jmp .L300
  .L299:
  cmp rbx, 56
  jne .L301
  .L299x:
  lea rax, [rip + .Llit_134]
  jmp .L302
  .L301:
  cmp rbx, 55
  jne .L303
  .L301x:
  lea rax, [rip + .Llit_135]
  jmp .L304
  .L303:
  cmp rbx, 54
  jne .L305
  .L303x:
  lea rax, [rip + .Llit_136]
  jmp .L306
  .L305:
  cmp rbx, 53
  jne .L307
  .L305x:
  lea rax, [rip + .Llit_137]
  jmp .L308
  .L307:
  cmp rbx, 52
  jne .L309
  .L307x:
  lea rax, [rip + .Llit_138]
  jmp .L310
  .L309:
  cmp rbx, 51
  jne .L311
  .L309x:
  lea rax, [rip + .Llit_139]
  jmp .L312
  .L311:
  cmp rbx, 50
  jne .L313
  .L311x:
  lea rax, [rip + .Llit_140]
  jmp .L314
  .L313:
  cmp rbx, 49
  jne .L315
  .L313x:
  lea rax, [rip + .Llit_141]
  jmp .L316
  .L315:
  cmp rbx, 48
  jne .L317
  .L315x:
  lea rax, [rip + .Llit_142]
  jmp .L318
  .L317:
  cmp rbx, 47
  jne .L319
  .L317x:
  lea rax, [rip + .Llit_143]
  jmp .L320
  .L319:
  cmp rbx, 46
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_144]
  jmp .L322
  .L321:
  cmp rbx, 45
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_145]
  jmp .L324
  .L323:
  cmp rbx, 44
  jne .L325
  .L323x:
  lea rax, [rip + .Llit_146]
  jmp .L326
  .L325:
  cmp rbx, 43
  jne .L327
  .L325x:
  lea rax, [rip + .Llit_147]
  jmp .L328
  .L327:
  cmp rbx, 42
  jne .L329
  .L327x:
  lea rax, [rip + .Llit_148]
  jmp .L330
  .L329:
  cmp rbx, 41
  jne .L331
  .L329x:
  lea rax, [rip + .Llit_149]
  jmp .L332
  .L331:
  cmp rbx, 40
  jne .L333
  .L331x:
  lea rax, [rip + .Llit_150]
  jmp .L334
  .L333:
  cmp rbx, 39
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_151]
  jmp .L336
  .L335:
  cmp rbx, 38
  jne .L337
  .L335x:
  lea rax, [rip + .Llit_152]
  jmp .L338
  .L337:
  cmp rbx, 37
  jne .L339
  .L337x:
  lea rax, [rip + .Llit_153]
  jmp .L340
  .L339:
  cmp rbx, 36
  jne .L341
  .L339x:
  lea rax, [rip + .Llit_154]
  jmp .L342
  .L341:
  cmp rbx, 35
  jne .L343
  .L341x:
  lea rax, [rip + .Llit_100]
  jmp .L344
  .L343:
  cmp rbx, 34
  jne .L345
  .L343x:
  lea rax, [rip + .Llit_155]
  jmp .L346
  .L345:
  cmp rbx, 33
  jne .L347
  .L345x:
  lea rax, [rip + .Llit_156]
  jmp .L348
  .L347:
  cmp rbx, 32
  jne .L349
  .L347x:
  lea rax, [rip + .Llit_157]
  jmp .L350
  .L349:
  cmp rbx, 31
  jne .L351
  .L349x:
  lea rax, [rip + .Llit_99]
  jmp .L352
  .L351:
  cmp rbx, 30
  jne .L353
  .L351x:
  lea rax, [rip + .Llit_158]
  jmp .L354
  .L353:
  cmp rbx, 29
  jne .L355
  .L353x:
  lea rax, [rip + .Llit_97]
  jmp .L356
  .L355:
  cmp rbx, 28
  jne .L357
  .L355x:
  lea rax, [rip + .Llit_159]
  jmp .L358
  .L357:
  cmp rbx, 27
  jne .L359
  .L357x:
  lea rax, [rip + .Llit_160]
  jmp .L360
  .L359:
  cmp rbx, 26
  jne .L361
  .L359x:
  lea rax, [rip + .Llit_161]
  jmp .L362
  .L361:
  cmp rbx, 25
  jne .L363
  .L361x:
  lea rax, [rip + .Llit_162]
  jmp .L364
  .L363:
  cmp rbx, 24
  jne .L365
  .L363x:
  lea rax, [rip + .Llit_163]
  jmp .L366
  .L365:
  cmp rbx, 23
  jne .L367
  .L365x:
  lea rax, [rip + .Llit_164]
  jmp .L368
  .L367:
  cmp rbx, 22
  jne .L369
  .L367x:
  lea rax, [rip + .Llit_165]
  jmp .L370
  .L369:
  cmp rbx, 21
  jne .L371
  .L369x:
  lea rax, [rip + .Llit_166]
  jmp .L372
  .L371:
  cmp rbx, 20
  jne .L373
  .L371x:
  lea rax, [rip + .Llit_167]
  jmp .L374
  .L373:
  cmp rbx, 19
  jne .L375
  .L373x:
  lea rax, [rip + .Llit_2]
  jmp .L376
  .L375:
  cmp rbx, 18
  jne .L377
  .L375x:
  lea rax, [rip + .Llit_168]
  jmp .L378
  .L377:
  cmp rbx, 17
  jne .L379
  .L377x:
  lea rax, [rip + .Llit_169]
  jmp .L380
  .L379:
  cmp rbx, 16
  jne .L381
  .L379x:
  lea rax, [rip + .Llit_170]
  jmp .L382
  .L381:
  cmp rbx, 15
  jne .L383
  .L381x:
  lea rax, [rip + .Llit_171]
  jmp .L384
  .L383:
  cmp rbx, 14
  jne .L385
  .L383x:
  lea rax, [rip + .Llit_172]
  jmp .L386
  .L385:
  cmp rbx, 13
  jne .L387
  .L385x:
  lea rax, [rip + .Llit_173]
  jmp .L388
  .L387:
  cmp rbx, 12
  jne .L389
  .L387x:
  lea rax, [rip + .Llit_174]
  jmp .L390
  .L389:
  cmp rbx, 11
  jne .L391
  .L389x:
  lea rax, [rip + .Llit_175]
  jmp .L392
  .L391:
  cmp rbx, 10
  jne .L393
  .L391x:
  lea rax, [rip + .Llit_176]
  jmp .L394
  .L393:
  cmp rbx, 9
  jne .L395
  .L393x:
  lea rax, [rip + .Llit_177]
  jmp .L396
  .L395:
  cmp rbx, 8
  jne .L397
  .L395x:
  lea rax, [rip + .Llit_178]
  jmp .L398
  .L397:
  cmp rbx, 7
  jne .L399
  .L397x:
  lea rax, [rip + .Llit_179]
  jmp .L400
  .L399:
  cmp rbx, 6
  jne .L401
  .L399x:
  lea rax, [rip + .Llit_180]
  jmp .L402
  .L401:
  cmp rbx, 5
  jne .L403
  .L401x:
  lea rax, [rip + .Llit_181]
  jmp .L404
  .L403:
  cmp rbx, 4
  jne .L405
  .L403x:
  lea rax, [rip + .Llit_182]
  jmp .L406
  .L405:
  cmp rbx, 3
  jne .L407
  .L405x:
  lea rax, [rip + .Llit_183]
  jmp .L408
  .L407:
  cmp rbx, 2
  jne .L409
  .L407x:
  lea rax, [rip + .Llit_184]
  jmp .L410
  .L409:
  cmp rbx, 1
  jne .L411
  .L409x:
  lea rax, [rip + .Llit_185]
  jmp .L412
  .L411:
  test rbx, rbx
  jne .L413
  .L411x:
  lea rax, [rip + .Llit_186]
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
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Runtime_x46_ocamlRtHelperNames
vuna_Vuna_x46_Target_x46_Ocaml_x46_Runtime_x46_ocamlRtHelperNames:
  push rbp
  mov rbp, rsp
  sub rsp, 160
  mov qword ptr [rbp-8], 0
  lea rax, [rip + .Llit_15]
  mov qword ptr [rbp-16], rax
  lea rax, [rip + .Llit_14]
  mov qword ptr [rbp-24], rax
  lea rax, [rip + .Llit_187]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_188]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, rax
  mov qword ptr [rdx], 0
  mov qword ptr [rbp-72], rdx
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-88], rdx
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-104], rdx
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-120], rdx
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-136], rdx
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov qword ptr [rbp-152], rdx
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, rax
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, rdx
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
