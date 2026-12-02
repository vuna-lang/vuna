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
  .quad 15
  .ascii "dtp_thread_join"
.Llit_34:
  .quad 16
  .ascii "dtp_thread_spawn"
.Llit_35:
  .quad 16
  .ascii "dtp_obs_span_lab"
.Llit_36:
  .quad 19
  .ascii "dtp_obs_sample_stop"
.Llit_37:
  .quad 20
  .ascii "dtp_obs_sample_start"
.Llit_38:
  .quad 16
  .ascii "dtp_obs_span_end"
.Llit_39:
  .quad 18
  .ascii "dtp_obs_span_begin"
.Llit_40:
  .quad 12
  .ascii "dtp_obs_mark"
.Llit_41:
  .quad 15
  .ascii "dtp_obs_counter"
.Llit_42:
  .quad 12
  .ascii "dtp_obs_span"
.Llit_43:
  .quad 13
  .ascii "dtp_obs_level"
.Llit_44:
  .quad 12
  .ascii "dtp_log_emit"
.Llit_45:
  .quad 10
  .ascii "dtp_log_on"
.Llit_46:
  .quad 12
  .ascii "dtp_realPath"
.Llit_47:
  .quad 17
  .ascii "(dtp_execPath ())"
.Llit_48:
  .quad 15
  .ascii "(dtp_getcwd ())"
.Llit_49:
  .quad 10
  .ascii "dtp_getenv"
.Llit_50:
  .quad 23
  .ascii "dtp_try_net_send_within"
.Llit_51:
  .quad 23
  .ascii "dtp_try_net_recv_within"
.Llit_52:
  .quad 25
  .ascii "dtp_try_net_accept_within"
.Llit_53:
  .quad 19
  .ascii "dtp_try_net_connect"
.Llit_54:
  .quad 17
  .ascii "dtp_try_net_close"
.Llit_55:
  .quad 16
  .ascii "dtp_try_net_send"
.Llit_56:
  .quad 16
  .ascii "dtp_try_net_recv"
.Llit_57:
  .quad 18
  .ascii "dtp_try_net_accept"
.Llit_58:
  .quad 16
  .ascii "dtp_try_net_port"
.Llit_59:
  .quad 18
  .ascii "dtp_try_net_listen"
.Llit_60:
  .quad 8
  .ascii "dtp_wait"
.Llit_61:
  .quad 13
  .ascii "dtp_readBytes"
.Llit_62:
  .quad 17
  .ascii "(dtp_readLine ())"
.Llit_63:
  .quad 8
  .ascii "dtp_exit"
.Llit_64:
  .quad 9
  .ascii "dtp_sleep"
.Llit_65:
  .quad 15
  .ascii "(dtp_timeUs ())"
.Llit_66:
  .quad 14
  .ascii "(dtp_isTty ())"
.Llit_67:
  .quad 23
  .ascii "dtp_tryMakeDirExclusive"
.Llit_68:
  .quad 14
  .ascii "dtp_trySymlink"
.Llit_69:
  .quad 13
  .ascii "dtp_tryRename"
.Llit_70:
  .quad 17
  .ascii "dtp_tryRemoveTree"
.Llit_71:
  .quad 17
  .ascii "dtp_tryRemoveFile"
.Llit_72:
  .quad 14
  .ascii "dtp_tryMakeDir"
.Llit_73:
  .quad 18
  .ascii "dtp_tryIsDirectory"
.Llit_74:
  .quad 22
  .ascii "dtp_tryWriteFileAtomic"
.Llit_75:
  .quad 16
  .ascii "dtp_tryWriteFile"
.Llit_76:
  .quad 20
  .ascii "dtp_tryReadFileRange"
.Llit_77:
  .quad 15
  .ascii "dtp_tryReadFile"
.Llit_78:
  .quad 19
  .ascii "(dtp_hostStatus ())"
.Llit_79:
  .quad 12
  .ascii "dtp_fileSize"
.Llit_80:
  .quad 13
  .ascii "dtp_fileMtime"
.Llit_81:
  .quad 14
  .ascii "dtp_fileExists"
.Llit_82:
  .quad 10
  .ascii "dtp_eprint"
.Llit_83:
  .quad 9
  .ascii "dtp_print"
.Llit_84:
  .quad 16
  .ascii "dtp_mbufToString"
.Llit_85:
  .quad 13
  .ascii "dtp_mbufClear"
.Llit_86:
  .quad 11
  .ascii "dtp_mbufLen"
.Llit_87:
  .quad 18
  .ascii "dtp_mbufAppendChar"
.Llit_88:
  .quad 14
  .ascii "dtp_mbufAppend"
.Llit_89:
  .quad 11
  .ascii "dtp_mbufNew"
.Llit_90:
  .quad 12
  .ascii "dtp_dynClear"
.Llit_91:
  .quad 10
  .ascii "dtp_dynLen"
.Llit_92:
  .quad 11
  .ascii "dtp_dynPush"
.Llit_93:
  .quad 10
  .ascii "dtp_dynSet"
.Llit_94:
  .quad 10
  .ascii "dtp_dynGet"
.Llit_95:
  .quad 10
  .ascii "dtp_dynNew"
.Llit_96:
  .quad 12
  .ascii "Array.length"
.Llit_97:
  .quad 33
  .ascii "(fun a i v -> Array.set a i v; 0)"
.Llit_98:
  .quad 9
  .ascii "Array.get"
.Llit_99:
  .quad 10
  .ascii "Array.make"
.Llit_100:
  .quad 22
  .ascii "(fun r v -> r := v; 0)"
.Llit_101:
  .quad 13
  .ascii "(fun r -> !r)"
.Llit_102:
  .quad 16
  .ascii "(fun x -> ref x)"
.Llit_103:
  .quad 11
  .ascii "bi_ge_float"
.Llit_104:
  .quad 11
  .ascii "bi_gt_float"
.Llit_105:
  .quad 11
  .ascii "bi_le_float"
.Llit_106:
  .quad 11
  .ascii "bi_lt_float"
.Llit_107:
  .quad 12
  .ascii "bi_neq_float"
.Llit_108:
  .quad 11
  .ascii "bi_eq_float"
.Llit_109:
  .quad 12
  .ascii "bi_div_float"
.Llit_110:
  .quad 12
  .ascii "bi_mul_float"
.Llit_111:
  .quad 12
  .ascii "bi_sub_float"
.Llit_112:
  .quad 12
  .ascii "bi_add_float"
.Llit_113:
  .quad 4
  .ascii "sqrt"
.Llit_114:
  .quad 9
  .ascii "abs_float"
.Llit_115:
  .quad 12
  .ascii "int_of_float"
.Llit_116:
  .quad 12
  .ascii "float_of_int"
.Llit_117:
  .quad 10
  .ascii "bi_ge_bool"
.Llit_118:
  .quad 10
  .ascii "bi_gt_bool"
.Llit_119:
  .quad 10
  .ascii "bi_le_bool"
.Llit_120:
  .quad 10
  .ascii "bi_lt_bool"
.Llit_121:
  .quad 9
  .ascii "bi_ge_str"
.Llit_122:
  .quad 9
  .ascii "bi_gt_str"
.Llit_123:
  .quad 9
  .ascii "bi_le_str"
.Llit_124:
  .quad 9
  .ascii "bi_lt_str"
.Llit_125:
  .quad 9
  .ascii "bi_ge_int"
.Llit_126:
  .quad 9
  .ascii "bi_gt_int"
.Llit_127:
  .quad 9
  .ascii "bi_le_int"
.Llit_128:
  .quad 9
  .ascii "bi_lt_int"
.Llit_129:
  .quad 10
  .ascii "bi_neq_str"
.Llit_130:
  .quad 9
  .ascii "bi_eq_str"
.Llit_131:
  .quad 10
  .ascii "bi_neq_int"
.Llit_132:
  .quad 9
  .ascii "bi_eq_int"
.Llit_133:
  .quad 38
  .ascii "(fun msg -> failwith (\"TODO: \" ^ msg))"
.Llit_134:
  .quad 71
  .ascii "(fun b msg x -> if b then x else failwith (\"assertion failed: \" ^ msg))"
.Llit_135:
  .quad 25
  .ascii "(fun msg -> failwith msg)"
.Llit_136:
  .quad 21
  .ascii "dtp_sched_scope_count"
.Llit_137:
  .quad 21
  .ascii "dtp_sched_scope_error"
.Llit_138:
  .quad 28
  .ascii "dtp_sched_scope_wait_timeout"
.Llit_139:
  .quad 20
  .ascii "dtp_sched_scope_wait"
.Llit_140:
  .quad 22
  .ascii "dtp_sched_cancel_scope"
.Llit_141:
  .quad 26
  .ascii "dtp_sched_cancel_task_prim"
.Llit_142:
  .quad 20
  .ascii "dtp_sched_task_error"
.Llit_143:
  .quad 46
  .ascii "(fun id -> Obj.obj (dtp_sched_task_result id))"
.Llit_144:
  .quad 15
  .ascii "dtp_sched_await"
.Llit_145:
  .quad 36
  .ascii "(fun _ -> dtp_sched_is_cancelled ())"
.Llit_146:
  .quad 29
  .ascii "(fun _ -> dtp_sched_yield ())"
.Llit_147:
  .quad 35
  .ascii "(fun sc th -> dtp_sched_fork sc th)"
.Llit_148:
  .quad 33
  .ascii "(fun _ -> dtp_sched_new_scope ())"
.Llit_149:
  .quad 15
  .ascii "dtp_cleanup_pop"
.Llit_150:
  .quad 16
  .ascii "dtp_cleanup_push"
.Llit_151:
  .quad 15
  .ascii "dtp_effect_self"
.Llit_152:
  .quad 20
  .ascii "dtp_effect_handle_id"
.Llit_153:
  .quad 96
  .ascii "(fun key name kid nid v -> Obj.obj (Effect.perform (Perform (kid, nid, key, name, Obj.repr v))))"
.Llit_154:
  .quad 12
  .ascii "dtp_arraySet"
.Llit_155:
  .quad 4
  .ascii "[||]"
.Llit_156:
  .quad 13
  .ascii "bi_natFromInt"
.Llit_157:
  .quad 11
  .ascii "bi_natToInt"
.Llit_158:
  .quad 9
  .ascii "bi_natDiv"
.Llit_159:
  .quad 9
  .ascii "bi_natMul"
.Llit_160:
  .quad 9
  .ascii "bi_natSub"
.Llit_161:
  .quad 9
  .ascii "bi_natAdd"
.Llit_162:
  .quad 7
  .ascii "Obj.obj"
.Llit_163:
  .quad 8
  .ascii "Obj.repr"
.Llit_164:
  .quad 9
  .ascii "Obj.magic"
.Llit_165:
  .quad 13
  .ascii "dtp_substring"
.Llit_166:
  .quad 9
  .ascii "dtp_strAt"
.Llit_167:
  .quad 12
  .ascii "dtp_effectId"
.Llit_168:
  .quad 11
  .ascii "dtp_strHash"
.Llit_169:
  .quad 12
  .ascii "bi_strLength"
.Llit_170:
  .quad 13
  .ascii "bi_strFromInt"
.Llit_171:
  .quad 5
  .ascii "bi_or"
.Llit_172:
  .quad 6
  .ascii "bi_and"
.Llit_173:
  .quad 9
  .ascii "bi_concat"
.Llit_174:
  .quad 9
  .ascii "bi_bitShr"
.Llit_175:
  .quad 9
  .ascii "bi_bitShl"
.Llit_176:
  .quad 9
  .ascii "bi_bitNot"
.Llit_177:
  .quad 9
  .ascii "bi_bitXor"
.Llit_178:
  .quad 8
  .ascii "bi_bitOr"
.Llit_179:
  .quad 9
  .ascii "bi_bitAnd"
.Llit_180:
  .quad 6
  .ascii "bi_div"
.Llit_181:
  .quad 6
  .ascii "bi_mul"
.Llit_182:
  .quad 6
  .ascii "bi_sub"
.Llit_183:
  .quad 6
  .ascii "bi_add"
.Llit_184:
  .quad 10
  .ascii "dtp_listOf"
.Llit_185:
  .quad 11
  .ascii "dtp_ocamlOf"
.section .text
.globl vuna_Vuna_x46_Target_x46_Ocaml_x46_Runtime_x46_ocamlRtText
vuna_Vuna_x46_Target_x46_Ocaml_x46_Runtime_x46_ocamlRtText:
  push rbp
  mov rbp, rsp
  sub rsp, 32
  mov qword ptr [rbp-8], 0
  mov qword ptr [rbp-16], rdi
  .L0:
  mov rdx, [rbp-16]
  mov rax, [rdx]
  mov qword ptr [rbp-32], rax
  cmp qword ptr [rbp-32], 203
  jne .L1
  lea rax, [rip + .Llit_0]
  jmp .L2
  .L1:
  cmp qword ptr [rbp-32], 202
  jne .L3
  .L1x:
  lea rax, [rip + .Llit_1]
  jmp .L4
  .L3:
  cmp qword ptr [rbp-32], 201
  jne .L5
  .L3x:
  lea rax, [rip + .Llit_2]
  jmp .L6
  .L5:
  cmp qword ptr [rbp-32], 200
  jne .L7
  .L5x:
  lea rax, [rip + .Llit_3]
  jmp .L8
  .L7:
  cmp qword ptr [rbp-32], 199
  jne .L9
  .L7x:
  lea rax, [rip + .Llit_3]
  jmp .L10
  .L9:
  cmp qword ptr [rbp-32], 198
  jne .L11
  .L9x:
  lea rax, [rip + .Llit_4]
  jmp .L12
  .L11:
  cmp qword ptr [rbp-32], 197
  jne .L13
  .L11x:
  lea rax, [rip + .Llit_5]
  jmp .L14
  .L13:
  cmp qword ptr [rbp-32], 196
  jne .L15
  .L13x:
  lea rax, [rip + .Llit_6]
  jmp .L16
  .L15:
  cmp qword ptr [rbp-32], 195
  jne .L17
  .L15x:
  lea rax, [rip + .Llit_6]
  jmp .L18
  .L17:
  cmp qword ptr [rbp-32], 194
  jne .L19
  .L17x:
  lea rax, [rip + .Llit_7]
  jmp .L20
  .L19:
  cmp qword ptr [rbp-32], 193
  jne .L21
  .L19x:
  lea rax, [rip + .Llit_8]
  jmp .L22
  .L21:
  cmp qword ptr [rbp-32], 192
  jne .L23
  .L21x:
  lea rax, [rip + .Llit_9]
  jmp .L24
  .L23:
  cmp qword ptr [rbp-32], 191
  jne .L25
  .L23x:
  lea rax, [rip + .Llit_6]
  jmp .L26
  .L25:
  cmp qword ptr [rbp-32], 190
  jne .L27
  .L25x:
  lea rax, [rip + .Llit_10]
  jmp .L28
  .L27:
  cmp qword ptr [rbp-32], 189
  jne .L29
  .L27x:
  lea rax, [rip + .Llit_11]
  jmp .L30
  .L29:
  cmp qword ptr [rbp-32], 188
  jne .L31
  .L29x:
  lea rax, [rip + .Llit_11]
  jmp .L32
  .L31:
  cmp qword ptr [rbp-32], 187
  jne .L33
  .L31x:
  lea rax, [rip + .Llit_12]
  jmp .L34
  .L33:
  cmp qword ptr [rbp-32], 186
  jne .L35
  .L33x:
  lea rax, [rip + .Llit_13]
  jmp .L36
  .L35:
  cmp qword ptr [rbp-32], 185
  jne .L37
  .L35x:
  lea rax, [rip + .Llit_14]
  jmp .L38
  .L37:
  cmp qword ptr [rbp-32], 184
  jne .L39
  .L37x:
  lea rax, [rip + .Llit_15]
  jmp .L40
  .L39:
  cmp qword ptr [rbp-32], 183
  jne .L41
  .L39x:
  lea rax, [rip + .Llit_16]
  jmp .L42
  .L41:
  cmp qword ptr [rbp-32], 182
  jne .L43
  .L41x:
  lea rax, [rip + .Llit_17]
  jmp .L44
  .L43:
  cmp qword ptr [rbp-32], 181
  jne .L45
  .L43x:
  lea rax, [rip + .Llit_18]
  jmp .L46
  .L45:
  cmp qword ptr [rbp-32], 180
  jne .L47
  .L45x:
  lea rax, [rip + .Llit_19]
  jmp .L48
  .L47:
  cmp qword ptr [rbp-32], 179
  jne .L49
  .L47x:
  lea rax, [rip + .Llit_20]
  jmp .L50
  .L49:
  cmp qword ptr [rbp-32], 178
  jne .L51
  .L49x:
  lea rax, [rip + .Llit_21]
  jmp .L52
  .L51:
  cmp qword ptr [rbp-32], 177
  jne .L53
  .L51x:
  lea rax, [rip + .Llit_22]
  jmp .L54
  .L53:
  cmp qword ptr [rbp-32], 176
  jne .L55
  .L53x:
  lea rax, [rip + .Llit_23]
  jmp .L56
  .L55:
  cmp qword ptr [rbp-32], 175
  jne .L57
  .L55x:
  lea rax, [rip + .Llit_24]
  jmp .L58
  .L57:
  cmp qword ptr [rbp-32], 174
  jne .L59
  .L57x:
  lea rax, [rip + .Llit_25]
  jmp .L60
  .L59:
  cmp qword ptr [rbp-32], 173
  jne .L61
  .L59x:
  lea rax, [rip + .Llit_26]
  jmp .L62
  .L61:
  cmp qword ptr [rbp-32], 172
  jne .L63
  .L61x:
  lea rax, [rip + .Llit_27]
  jmp .L64
  .L63:
  cmp qword ptr [rbp-32], 171
  jne .L65
  .L63x:
  lea rax, [rip + .Llit_28]
  jmp .L66
  .L65:
  cmp qword ptr [rbp-32], 170
  jne .L67
  .L65x:
  lea rax, [rip + .Llit_29]
  jmp .L68
  .L67:
  cmp qword ptr [rbp-32], 169
  jne .L69
  .L67x:
  lea rax, [rip + .Llit_30]
  jmp .L70
  .L69:
  cmp qword ptr [rbp-32], 168
  jne .L71
  .L69x:
  lea rax, [rip + .Llit_31]
  jmp .L72
  .L71:
  cmp qword ptr [rbp-32], 167
  jne .L73
  .L71x:
  lea rax, [rip + .Llit_32]
  jmp .L74
  .L73:
  cmp qword ptr [rbp-32], 166
  jne .L75
  .L73x:
  lea rax, [rip + .Llit_33]
  jmp .L76
  .L75:
  cmp qword ptr [rbp-32], 165
  jne .L77
  .L75x:
  lea rax, [rip + .Llit_34]
  jmp .L78
  .L77:
  cmp qword ptr [rbp-32], 164
  jne .L79
  .L77x:
  lea rax, [rip + .Llit_35]
  jmp .L80
  .L79:
  cmp qword ptr [rbp-32], 163
  jne .L81
  .L79x:
  lea rax, [rip + .Llit_36]
  jmp .L82
  .L81:
  cmp qword ptr [rbp-32], 162
  jne .L83
  .L81x:
  lea rax, [rip + .Llit_37]
  jmp .L84
  .L83:
  cmp qword ptr [rbp-32], 161
  jne .L85
  .L83x:
  lea rax, [rip + .Llit_38]
  jmp .L86
  .L85:
  cmp qword ptr [rbp-32], 160
  jne .L87
  .L85x:
  lea rax, [rip + .Llit_39]
  jmp .L88
  .L87:
  cmp qword ptr [rbp-32], 159
  jne .L89
  .L87x:
  lea rax, [rip + .Llit_40]
  jmp .L90
  .L89:
  cmp qword ptr [rbp-32], 158
  jne .L91
  .L89x:
  lea rax, [rip + .Llit_41]
  jmp .L92
  .L91:
  cmp qword ptr [rbp-32], 157
  jne .L93
  .L91x:
  lea rax, [rip + .Llit_42]
  jmp .L94
  .L93:
  cmp qword ptr [rbp-32], 156
  jne .L95
  .L93x:
  lea rax, [rip + .Llit_43]
  jmp .L96
  .L95:
  cmp qword ptr [rbp-32], 155
  jne .L97
  .L95x:
  lea rax, [rip + .Llit_44]
  jmp .L98
  .L97:
  cmp qword ptr [rbp-32], 154
  jne .L99
  .L97x:
  lea rax, [rip + .Llit_45]
  jmp .L100
  .L99:
  cmp qword ptr [rbp-32], 153
  jne .L101
  .L99x:
  lea rax, [rip + .Llit_46]
  jmp .L102
  .L101:
  cmp qword ptr [rbp-32], 152
  jne .L103
  .L101x:
  lea rax, [rip + .Llit_47]
  jmp .L104
  .L103:
  cmp qword ptr [rbp-32], 151
  jne .L105
  .L103x:
  lea rax, [rip + .Llit_48]
  jmp .L106
  .L105:
  cmp qword ptr [rbp-32], 150
  jne .L107
  .L105x:
  lea rax, [rip + .Llit_49]
  jmp .L108
  .L107:
  cmp qword ptr [rbp-32], 149
  jne .L109
  .L107x:
  lea rax, [rip + .Llit_50]
  jmp .L110
  .L109:
  cmp qword ptr [rbp-32], 148
  jne .L111
  .L109x:
  lea rax, [rip + .Llit_51]
  jmp .L112
  .L111:
  cmp qword ptr [rbp-32], 147
  jne .L113
  .L111x:
  lea rax, [rip + .Llit_52]
  jmp .L114
  .L113:
  cmp qword ptr [rbp-32], 146
  jne .L115
  .L113x:
  lea rax, [rip + .Llit_53]
  jmp .L116
  .L115:
  cmp qword ptr [rbp-32], 145
  jne .L117
  .L115x:
  lea rax, [rip + .Llit_54]
  jmp .L118
  .L117:
  cmp qword ptr [rbp-32], 144
  jne .L119
  .L117x:
  lea rax, [rip + .Llit_55]
  jmp .L120
  .L119:
  cmp qword ptr [rbp-32], 143
  jne .L121
  .L119x:
  lea rax, [rip + .Llit_56]
  jmp .L122
  .L121:
  cmp qword ptr [rbp-32], 142
  jne .L123
  .L121x:
  lea rax, [rip + .Llit_57]
  jmp .L124
  .L123:
  cmp qword ptr [rbp-32], 141
  jne .L125
  .L123x:
  lea rax, [rip + .Llit_58]
  jmp .L126
  .L125:
  cmp qword ptr [rbp-32], 140
  jne .L127
  .L125x:
  lea rax, [rip + .Llit_59]
  jmp .L128
  .L127:
  cmp qword ptr [rbp-32], 139
  jne .L129
  .L127x:
  lea rax, [rip + .Llit_60]
  jmp .L130
  .L129:
  cmp qword ptr [rbp-32], 138
  jne .L131
  .L129x:
  lea rax, [rip + .Llit_61]
  jmp .L132
  .L131:
  cmp qword ptr [rbp-32], 137
  jne .L133
  .L131x:
  lea rax, [rip + .Llit_62]
  jmp .L134
  .L133:
  cmp qword ptr [rbp-32], 136
  jne .L135
  .L133x:
  lea rax, [rip + .Llit_63]
  jmp .L136
  .L135:
  cmp qword ptr [rbp-32], 135
  jne .L137
  .L135x:
  lea rax, [rip + .Llit_63]
  jmp .L138
  .L137:
  cmp qword ptr [rbp-32], 134
  jne .L139
  .L137x:
  lea rax, [rip + .Llit_46]
  jmp .L140
  .L139:
  cmp qword ptr [rbp-32], 133
  jne .L141
  .L139x:
  lea rax, [rip + .Llit_47]
  jmp .L142
  .L141:
  cmp qword ptr [rbp-32], 132
  jne .L143
  .L141x:
  lea rax, [rip + .Llit_48]
  jmp .L144
  .L143:
  cmp qword ptr [rbp-32], 131
  jne .L145
  .L143x:
  lea rax, [rip + .Llit_49]
  jmp .L146
  .L145:
  cmp qword ptr [rbp-32], 130
  jne .L147
  .L145x:
  lea rax, [rip + .Llit_64]
  jmp .L148
  .L147:
  cmp qword ptr [rbp-32], 129
  jne .L149
  .L147x:
  lea rax, [rip + .Llit_65]
  jmp .L150
  .L149:
  cmp qword ptr [rbp-32], 128
  jne .L151
  .L149x:
  lea rax, [rip + .Llit_63]
  jmp .L152
  .L151:
  cmp qword ptr [rbp-32], 127
  jne .L153
  .L151x:
  lea rax, [rip + .Llit_66]
  jmp .L154
  .L153:
  cmp qword ptr [rbp-32], 126
  jne .L155
  .L153x:
  lea rax, [rip + .Llit_67]
  jmp .L156
  .L155:
  cmp qword ptr [rbp-32], 125
  jne .L157
  .L155x:
  lea rax, [rip + .Llit_68]
  jmp .L158
  .L157:
  cmp qword ptr [rbp-32], 124
  jne .L159
  .L157x:
  lea rax, [rip + .Llit_69]
  jmp .L160
  .L159:
  cmp qword ptr [rbp-32], 123
  jne .L161
  .L159x:
  lea rax, [rip + .Llit_70]
  jmp .L162
  .L161:
  cmp qword ptr [rbp-32], 122
  jne .L163
  .L161x:
  lea rax, [rip + .Llit_71]
  jmp .L164
  .L163:
  cmp qword ptr [rbp-32], 121
  jne .L165
  .L163x:
  lea rax, [rip + .Llit_72]
  jmp .L166
  .L165:
  cmp qword ptr [rbp-32], 120
  jne .L167
  .L165x:
  lea rax, [rip + .Llit_73]
  jmp .L168
  .L167:
  cmp qword ptr [rbp-32], 119
  jne .L169
  .L167x:
  lea rax, [rip + .Llit_74]
  jmp .L170
  .L169:
  cmp qword ptr [rbp-32], 118
  jne .L171
  .L169x:
  lea rax, [rip + .Llit_75]
  jmp .L172
  .L171:
  cmp qword ptr [rbp-32], 117
  jne .L173
  .L171x:
  lea rax, [rip + .Llit_76]
  jmp .L174
  .L173:
  cmp qword ptr [rbp-32], 116
  jne .L175
  .L173x:
  lea rax, [rip + .Llit_77]
  jmp .L176
  .L175:
  cmp qword ptr [rbp-32], 115
  jne .L177
  .L175x:
  lea rax, [rip + .Llit_78]
  jmp .L178
  .L177:
  cmp qword ptr [rbp-32], 114
  jne .L179
  .L177x:
  lea rax, [rip + .Llit_79]
  jmp .L180
  .L179:
  cmp qword ptr [rbp-32], 113
  jne .L181
  .L179x:
  lea rax, [rip + .Llit_80]
  jmp .L182
  .L181:
  cmp qword ptr [rbp-32], 112
  jne .L183
  .L181x:
  lea rax, [rip + .Llit_81]
  jmp .L184
  .L183:
  cmp qword ptr [rbp-32], 111
  jne .L185
  .L183x:
  lea rax, [rip + .Llit_61]
  jmp .L186
  .L185:
  cmp qword ptr [rbp-32], 110
  jne .L187
  .L185x:
  lea rax, [rip + .Llit_62]
  jmp .L188
  .L187:
  cmp qword ptr [rbp-32], 109
  jne .L189
  .L187x:
  lea rax, [rip + .Llit_82]
  jmp .L190
  .L189:
  cmp qword ptr [rbp-32], 108
  jne .L191
  .L189x:
  lea rax, [rip + .Llit_83]
  jmp .L192
  .L191:
  cmp qword ptr [rbp-32], 107
  jne .L193
  .L191x:
  lea rax, [rip + .Llit_83]
  jmp .L194
  .L193:
  cmp qword ptr [rbp-32], 106
  jne .L195
  .L193x:
  lea rax, [rip + .Llit_84]
  jmp .L196
  .L195:
  cmp qword ptr [rbp-32], 105
  jne .L197
  .L195x:
  lea rax, [rip + .Llit_85]
  jmp .L198
  .L197:
  cmp qword ptr [rbp-32], 104
  jne .L199
  .L197x:
  lea rax, [rip + .Llit_86]
  jmp .L200
  .L199:
  cmp qword ptr [rbp-32], 103
  jne .L201
  .L199x:
  lea rax, [rip + .Llit_87]
  jmp .L202
  .L201:
  cmp qword ptr [rbp-32], 102
  jne .L203
  .L201x:
  lea rax, [rip + .Llit_88]
  jmp .L204
  .L203:
  cmp qword ptr [rbp-32], 101
  jne .L205
  .L203x:
  lea rax, [rip + .Llit_89]
  jmp .L206
  .L205:
  cmp qword ptr [rbp-32], 100
  jne .L207
  .L205x:
  lea rax, [rip + .Llit_90]
  jmp .L208
  .L207:
  cmp qword ptr [rbp-32], 99
  jne .L209
  .L207x:
  lea rax, [rip + .Llit_91]
  jmp .L210
  .L209:
  cmp qword ptr [rbp-32], 98
  jne .L211
  .L209x:
  lea rax, [rip + .Llit_92]
  jmp .L212
  .L211:
  cmp qword ptr [rbp-32], 97
  jne .L213
  .L211x:
  lea rax, [rip + .Llit_93]
  jmp .L214
  .L213:
  cmp qword ptr [rbp-32], 96
  jne .L215
  .L213x:
  lea rax, [rip + .Llit_94]
  jmp .L216
  .L215:
  cmp qword ptr [rbp-32], 95
  jne .L217
  .L215x:
  lea rax, [rip + .Llit_95]
  jmp .L218
  .L217:
  cmp qword ptr [rbp-32], 94
  jne .L219
  .L217x:
  lea rax, [rip + .Llit_96]
  jmp .L220
  .L219:
  cmp qword ptr [rbp-32], 93
  jne .L221
  .L219x:
  lea rax, [rip + .Llit_97]
  jmp .L222
  .L221:
  cmp qword ptr [rbp-32], 92
  jne .L223
  .L221x:
  lea rax, [rip + .Llit_98]
  jmp .L224
  .L223:
  cmp qword ptr [rbp-32], 91
  jne .L225
  .L223x:
  lea rax, [rip + .Llit_99]
  jmp .L226
  .L225:
  cmp qword ptr [rbp-32], 90
  jne .L227
  .L225x:
  lea rax, [rip + .Llit_100]
  jmp .L228
  .L227:
  cmp qword ptr [rbp-32], 89
  jne .L229
  .L227x:
  lea rax, [rip + .Llit_101]
  jmp .L230
  .L229:
  cmp qword ptr [rbp-32], 88
  jne .L231
  .L229x:
  lea rax, [rip + .Llit_102]
  jmp .L232
  .L231:
  cmp qword ptr [rbp-32], 87
  jne .L233
  .L231x:
  lea rax, [rip + .Llit_64]
  jmp .L234
  .L233:
  cmp qword ptr [rbp-32], 86
  jne .L235
  .L233x:
  lea rax, [rip + .Llit_65]
  jmp .L236
  .L235:
  cmp qword ptr [rbp-32], 85
  jne .L237
  .L235x:
  lea rax, [rip + .Llit_103]
  jmp .L238
  .L237:
  cmp qword ptr [rbp-32], 84
  jne .L239
  .L237x:
  lea rax, [rip + .Llit_104]
  jmp .L240
  .L239:
  cmp qword ptr [rbp-32], 83
  jne .L241
  .L239x:
  lea rax, [rip + .Llit_105]
  jmp .L242
  .L241:
  cmp qword ptr [rbp-32], 82
  jne .L243
  .L241x:
  lea rax, [rip + .Llit_106]
  jmp .L244
  .L243:
  cmp qword ptr [rbp-32], 81
  jne .L245
  .L243x:
  lea rax, [rip + .Llit_107]
  jmp .L246
  .L245:
  cmp qword ptr [rbp-32], 80
  jne .L247
  .L245x:
  lea rax, [rip + .Llit_108]
  jmp .L248
  .L247:
  cmp qword ptr [rbp-32], 79
  jne .L249
  .L247x:
  lea rax, [rip + .Llit_109]
  jmp .L250
  .L249:
  cmp qword ptr [rbp-32], 78
  jne .L251
  .L249x:
  lea rax, [rip + .Llit_110]
  jmp .L252
  .L251:
  cmp qword ptr [rbp-32], 77
  jne .L253
  .L251x:
  lea rax, [rip + .Llit_111]
  jmp .L254
  .L253:
  cmp qword ptr [rbp-32], 76
  jne .L255
  .L253x:
  lea rax, [rip + .Llit_112]
  jmp .L256
  .L255:
  cmp qword ptr [rbp-32], 75
  jne .L257
  .L255x:
  lea rax, [rip + .Llit_113]
  jmp .L258
  .L257:
  cmp qword ptr [rbp-32], 74
  jne .L259
  .L257x:
  lea rax, [rip + .Llit_114]
  jmp .L260
  .L259:
  cmp qword ptr [rbp-32], 73
  jne .L261
  .L259x:
  lea rax, [rip + .Llit_115]
  jmp .L262
  .L261:
  cmp qword ptr [rbp-32], 72
  jne .L263
  .L261x:
  lea rax, [rip + .Llit_116]
  jmp .L264
  .L263:
  cmp qword ptr [rbp-32], 71
  jne .L265
  .L263x:
  lea rax, [rip + .Llit_1]
  jmp .L266
  .L265:
  cmp qword ptr [rbp-32], 70
  jne .L267
  .L265x:
  lea rax, [rip + .Llit_117]
  jmp .L268
  .L267:
  cmp qword ptr [rbp-32], 69
  jne .L269
  .L267x:
  lea rax, [rip + .Llit_118]
  jmp .L270
  .L269:
  cmp qword ptr [rbp-32], 68
  jne .L271
  .L269x:
  lea rax, [rip + .Llit_119]
  jmp .L272
  .L271:
  cmp qword ptr [rbp-32], 67
  jne .L273
  .L271x:
  lea rax, [rip + .Llit_120]
  jmp .L274
  .L273:
  cmp qword ptr [rbp-32], 66
  jne .L275
  .L273x:
  lea rax, [rip + .Llit_121]
  jmp .L276
  .L275:
  cmp qword ptr [rbp-32], 65
  jne .L277
  .L275x:
  lea rax, [rip + .Llit_122]
  jmp .L278
  .L277:
  cmp qword ptr [rbp-32], 64
  jne .L279
  .L277x:
  lea rax, [rip + .Llit_123]
  jmp .L280
  .L279:
  cmp qword ptr [rbp-32], 63
  jne .L281
  .L279x:
  lea rax, [rip + .Llit_124]
  jmp .L282
  .L281:
  cmp qword ptr [rbp-32], 62
  jne .L283
  .L281x:
  lea rax, [rip + .Llit_125]
  jmp .L284
  .L283:
  cmp qword ptr [rbp-32], 61
  jne .L285
  .L283x:
  lea rax, [rip + .Llit_126]
  jmp .L286
  .L285:
  cmp qword ptr [rbp-32], 60
  jne .L287
  .L285x:
  lea rax, [rip + .Llit_127]
  jmp .L288
  .L287:
  cmp qword ptr [rbp-32], 59
  jne .L289
  .L287x:
  lea rax, [rip + .Llit_128]
  jmp .L290
  .L289:
  cmp qword ptr [rbp-32], 58
  jne .L291
  .L289x:
  lea rax, [rip + .Llit_129]
  jmp .L292
  .L291:
  cmp qword ptr [rbp-32], 57
  jne .L293
  .L291x:
  lea rax, [rip + .Llit_130]
  jmp .L294
  .L293:
  cmp qword ptr [rbp-32], 56
  jne .L295
  .L293x:
  lea rax, [rip + .Llit_131]
  jmp .L296
  .L295:
  cmp qword ptr [rbp-32], 55
  jne .L297
  .L295x:
  lea rax, [rip + .Llit_132]
  jmp .L298
  .L297:
  cmp qword ptr [rbp-32], 54
  jne .L299
  .L297x:
  lea rax, [rip + .Llit_133]
  jmp .L300
  .L299:
  cmp qword ptr [rbp-32], 53
  jne .L301
  .L299x:
  lea rax, [rip + .Llit_134]
  jmp .L302
  .L301:
  cmp qword ptr [rbp-32], 52
  jne .L303
  .L301x:
  lea rax, [rip + .Llit_135]
  jmp .L304
  .L303:
  cmp qword ptr [rbp-32], 51
  jne .L305
  .L303x:
  lea rax, [rip + .Llit_136]
  jmp .L306
  .L305:
  cmp qword ptr [rbp-32], 50
  jne .L307
  .L305x:
  lea rax, [rip + .Llit_137]
  jmp .L308
  .L307:
  cmp qword ptr [rbp-32], 49
  jne .L309
  .L307x:
  lea rax, [rip + .Llit_138]
  jmp .L310
  .L309:
  cmp qword ptr [rbp-32], 48
  jne .L311
  .L309x:
  lea rax, [rip + .Llit_139]
  jmp .L312
  .L311:
  cmp qword ptr [rbp-32], 47
  jne .L313
  .L311x:
  lea rax, [rip + .Llit_140]
  jmp .L314
  .L313:
  cmp qword ptr [rbp-32], 46
  jne .L315
  .L313x:
  lea rax, [rip + .Llit_141]
  jmp .L316
  .L315:
  cmp qword ptr [rbp-32], 45
  jne .L317
  .L315x:
  lea rax, [rip + .Llit_142]
  jmp .L318
  .L317:
  cmp qword ptr [rbp-32], 44
  jne .L319
  .L317x:
  lea rax, [rip + .Llit_143]
  jmp .L320
  .L319:
  cmp qword ptr [rbp-32], 43
  jne .L321
  .L319x:
  lea rax, [rip + .Llit_144]
  jmp .L322
  .L321:
  cmp qword ptr [rbp-32], 42
  jne .L323
  .L321x:
  lea rax, [rip + .Llit_145]
  jmp .L324
  .L323:
  cmp qword ptr [rbp-32], 41
  jne .L325
  .L323x:
  lea rax, [rip + .Llit_146]
  jmp .L326
  .L325:
  cmp qword ptr [rbp-32], 40
  jne .L327
  .L325x:
  lea rax, [rip + .Llit_147]
  jmp .L328
  .L327:
  cmp qword ptr [rbp-32], 39
  jne .L329
  .L327x:
  lea rax, [rip + .Llit_148]
  jmp .L330
  .L329:
  cmp qword ptr [rbp-32], 38
  jne .L331
  .L329x:
  lea rax, [rip + .Llit_149]
  jmp .L332
  .L331:
  cmp qword ptr [rbp-32], 37
  jne .L333
  .L331x:
  lea rax, [rip + .Llit_150]
  jmp .L334
  .L333:
  cmp qword ptr [rbp-32], 36
  jne .L335
  .L333x:
  lea rax, [rip + .Llit_151]
  jmp .L336
  .L335:
  cmp qword ptr [rbp-32], 35
  jne .L337
  .L335x:
  lea rax, [rip + .Llit_152]
  jmp .L338
  .L337:
  cmp qword ptr [rbp-32], 34
  jne .L339
  .L337x:
  lea rax, [rip + .Llit_153]
  jmp .L340
  .L339:
  cmp qword ptr [rbp-32], 33
  jne .L341
  .L339x:
  lea rax, [rip + .Llit_99]
  jmp .L342
  .L341:
  cmp qword ptr [rbp-32], 32
  jne .L343
  .L341x:
  lea rax, [rip + .Llit_154]
  jmp .L344
  .L343:
  cmp qword ptr [rbp-32], 31
  jne .L345
  .L343x:
  lea rax, [rip + .Llit_98]
  jmp .L346
  .L345:
  cmp qword ptr [rbp-32], 30
  jne .L347
  .L345x:
  lea rax, [rip + .Llit_155]
  jmp .L348
  .L347:
  cmp qword ptr [rbp-32], 29
  jne .L349
  .L347x:
  lea rax, [rip + .Llit_96]
  jmp .L350
  .L349:
  cmp qword ptr [rbp-32], 28
  jne .L351
  .L349x:
  lea rax, [rip + .Llit_156]
  jmp .L352
  .L351:
  cmp qword ptr [rbp-32], 27
  jne .L353
  .L351x:
  lea rax, [rip + .Llit_157]
  jmp .L354
  .L353:
  cmp qword ptr [rbp-32], 26
  jne .L355
  .L353x:
  lea rax, [rip + .Llit_158]
  jmp .L356
  .L355:
  cmp qword ptr [rbp-32], 25
  jne .L357
  .L355x:
  lea rax, [rip + .Llit_159]
  jmp .L358
  .L357:
  cmp qword ptr [rbp-32], 24
  jne .L359
  .L357x:
  lea rax, [rip + .Llit_160]
  jmp .L360
  .L359:
  cmp qword ptr [rbp-32], 23
  jne .L361
  .L359x:
  lea rax, [rip + .Llit_161]
  jmp .L362
  .L361:
  cmp qword ptr [rbp-32], 22
  jne .L363
  .L361x:
  lea rax, [rip + .Llit_162]
  jmp .L364
  .L363:
  cmp qword ptr [rbp-32], 21
  jne .L365
  .L363x:
  lea rax, [rip + .Llit_163]
  jmp .L366
  .L365:
  cmp qword ptr [rbp-32], 20
  jne .L367
  .L365x:
  lea rax, [rip + .Llit_164]
  jmp .L368
  .L367:
  cmp qword ptr [rbp-32], 19
  jne .L369
  .L367x:
  lea rax, [rip + .Llit_2]
  jmp .L370
  .L369:
  cmp qword ptr [rbp-32], 18
  jne .L371
  .L369x:
  lea rax, [rip + .Llit_165]
  jmp .L372
  .L371:
  cmp qword ptr [rbp-32], 17
  jne .L373
  .L371x:
  lea rax, [rip + .Llit_166]
  jmp .L374
  .L373:
  cmp qword ptr [rbp-32], 16
  jne .L375
  .L373x:
  lea rax, [rip + .Llit_167]
  jmp .L376
  .L375:
  cmp qword ptr [rbp-32], 15
  jne .L377
  .L375x:
  lea rax, [rip + .Llit_168]
  jmp .L378
  .L377:
  cmp qword ptr [rbp-32], 14
  jne .L379
  .L377x:
  lea rax, [rip + .Llit_169]
  jmp .L380
  .L379:
  cmp qword ptr [rbp-32], 13
  jne .L381
  .L379x:
  lea rax, [rip + .Llit_170]
  jmp .L382
  .L381:
  cmp qword ptr [rbp-32], 12
  jne .L383
  .L381x:
  lea rax, [rip + .Llit_171]
  jmp .L384
  .L383:
  cmp qword ptr [rbp-32], 11
  jne .L385
  .L383x:
  lea rax, [rip + .Llit_172]
  jmp .L386
  .L385:
  cmp qword ptr [rbp-32], 10
  jne .L387
  .L385x:
  lea rax, [rip + .Llit_173]
  jmp .L388
  .L387:
  cmp qword ptr [rbp-32], 9
  jne .L389
  .L387x:
  lea rax, [rip + .Llit_174]
  jmp .L390
  .L389:
  cmp qword ptr [rbp-32], 8
  jne .L391
  .L389x:
  lea rax, [rip + .Llit_175]
  jmp .L392
  .L391:
  cmp qword ptr [rbp-32], 7
  jne .L393
  .L391x:
  lea rax, [rip + .Llit_176]
  jmp .L394
  .L393:
  cmp qword ptr [rbp-32], 6
  jne .L395
  .L393x:
  lea rax, [rip + .Llit_177]
  jmp .L396
  .L395:
  cmp qword ptr [rbp-32], 5
  jne .L397
  .L395x:
  lea rax, [rip + .Llit_178]
  jmp .L398
  .L397:
  cmp qword ptr [rbp-32], 4
  jne .L399
  .L397x:
  lea rax, [rip + .Llit_179]
  jmp .L400
  .L399:
  cmp qword ptr [rbp-32], 3
  jne .L401
  .L399x:
  lea rax, [rip + .Llit_180]
  jmp .L402
  .L401:
  cmp qword ptr [rbp-32], 2
  jne .L403
  .L401x:
  lea rax, [rip + .Llit_181]
  jmp .L404
  .L403:
  cmp qword ptr [rbp-32], 1
  jne .L405
  .L403x:
  lea rax, [rip + .Llit_182]
  jmp .L406
  .L405:
  cmp qword ptr [rbp-32], 0
  jne .L407
  .L405x:
  lea rax, [rip + .Llit_183]
  jmp .L408
  .L407:
  call rt_trap_impossible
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
  lea rax, [rip + .Llit_184]
  mov qword ptr [rbp-32], rax
  lea rax, [rip + .Llit_185]
  mov qword ptr [rbp-40], rax
  lea rax, [rip + .Llit_13]
  mov qword ptr [rbp-48], rax
  lea rax, [rip + .Llit_12]
  mov qword ptr [rbp-56], rax
  call rt_alloc16
  mov qword ptr [rbp-64], rax
  mov rdx, [rbp-64]
  mov qword ptr [rdx], 0
  mov rax, [rbp-64]
  mov qword ptr [rbp-72], rax
  call rt_alloc32
  mov qword ptr [rbp-80], rax
  mov rdx, [rbp-80]
  mov qword ptr [rdx], 1
  mov rax, [rbp-56]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-72]
  mov rdx, [rbp-80]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-80]
  mov qword ptr [rbp-88], rax
  call rt_alloc32
  mov qword ptr [rbp-96], rax
  mov rdx, [rbp-96]
  mov qword ptr [rdx], 1
  mov rax, [rbp-48]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-88]
  mov rdx, [rbp-96]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-96]
  mov qword ptr [rbp-104], rax
  call rt_alloc32
  mov qword ptr [rbp-112], rax
  mov rdx, [rbp-112]
  mov qword ptr [rdx], 1
  mov rax, [rbp-40]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-104]
  mov rdx, [rbp-112]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-112]
  mov qword ptr [rbp-120], rax
  call rt_alloc32
  mov qword ptr [rbp-128], rax
  mov rdx, [rbp-128]
  mov qword ptr [rdx], 1
  mov rax, [rbp-32]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-120]
  mov rdx, [rbp-128]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-128]
  mov qword ptr [rbp-136], rax
  call rt_alloc32
  mov qword ptr [rbp-144], rax
  mov rdx, [rbp-144]
  mov qword ptr [rdx], 1
  mov rax, [rbp-24]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-136]
  mov rdx, [rbp-144]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-144]
  mov qword ptr [rbp-152], rax
  call rt_alloc32
  mov qword ptr [rbp-160], rax
  mov rdx, [rbp-160]
  mov qword ptr [rdx], 1
  mov rax, [rbp-16]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+8], rax
  mov rax, [rbp-152]
  mov rdx, [rbp-160]
  mov qword ptr [rdx+16], rax
  mov rax, [rbp-160]
  mov rsp, rbp
  pop rbp
  ret
.section .note.GNU-stack,"",@progbits
